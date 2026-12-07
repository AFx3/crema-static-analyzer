"""Researcher-run preparation, selective compatibility and aggregation for extension-v2."""
import argparse
import hashlib
import os
import re
import shutil
import tempfile
from collections import Counter
from pathlib import Path
from types import SimpleNamespace

from evaluation import baselines_run as baseline, cqpl_run as cqpl, dataset_extension as v1
from evaluation import extension_compatibility as compatibility, extension_dependencies as deps
from evaluation import safeffi_evidence as evidence, safeffi_inputs as v2, safeffi_locks as locks
from evaluation.portable_cargo import copy_inputs
from evaluation.run_io import ROOT, Blocked, check_manifest, command, load, save, seal, sha

DEFAULT = Path("/mnt/dara/cqpl-dataset-extension-validation")
REGRESSION_REFERENCE = Path("paper-evaluation-210/results/20261203T162027540298Z-rq1-rq2-0sf6yuzm")
REGRESSION_REFERENCE_SHA = "3b4498e604047c5fbdcc0f24a2bca87f2dfbec8fc5b347cdfc86fa2bc31a8ae9"
PHASES = ("verify", "materialize", "plan", "prepare", "preflight", "native", "recover-caches", "probe-caches",
          "baselines", "review-mirilli", "aggregate", "revise-locks", "native-repair",
          "consolidate-native", "baseline-preflight")


def verified(directory, required):
    if not (directory / "SHA256SUMS").is_file():
        raise Blocked(f"incomplete {directory.name} phase at {directory}: missing SHA256SUMS")
    manifest = check_manifest(directory, directory / "SHA256SUMS")
    inventory = {p.relative_to(directory).as_posix() for p in directory.rglob("*")
                 if p.is_file() and p != directory / "SHA256SUMS"}
    if not set(required) <= manifest.keys() or inventory != manifest.keys():
        raise Blocked(f"unsealed phase receipt or extra files: {directory}")
    return manifest


def configuration(provenance, workspace):
    data = provenance["configuration"]
    args = SimpleNamespace(compatibility=False, timeout=data["timeout"], dataset=v2.ID,
                           work_root=workspace, cargo_homes=data["cargo_homes"])
    for key in ("prefix", "rusty_upstream", "ffichecker_upstream", "rusty_cache", "pincer_cache", "mirilli_cache"):
        setattr(args, key, Path(data[key]) if data[key] else None)
    for name in ("RUSTUP_HOME", "CREMA_CLANG"):
        value = provenance["tool_environment"].get(name)
        if value:
            if os.environ.get(name, value) != value:
                raise Blocked(f"{name} differs from the original verified configuration")
            os.environ[name] = value
    return args


def archive_checks(safeffi_zip, review_zip):
    result = {}
    for path, digest in ((safeffi_zip, v2.ARCHIVE), (review_zip, v2.REVIEW_ARCHIVE)):
        if path and path.is_file():
            if sha(path) != digest:
                raise Blocked(f"archive digest differs: {path}")
            result[str(path)] = digest
    return result


def cache_arguments(args, directory):
    manifest = verified(directory, {"prepared.json"})
    prepared = load(directory / "prepared.json")
    if prepared["dataset_sha256"] != sha(v2.DIRECTORY / "SHA256SUMS"):
        raise Blocked("prepared inputs identify a different v2 dataset")
    caches = {}
    for tool, name in prepared["caches"].items():
        path = (directory / name).resolve()
        if not path.is_relative_to(directory.resolve()):
            raise Blocked(f"invalid prepared cache path: {name}")
        if path.is_file() and name not in manifest:
            raise Blocked(f"unsealed prepared cache {tool}")
        if path.is_dir() and not any(p.startswith(name + "/") for p in manifest):
            raise Blocked(f"empty sealed cache {tool}")
        caches[tool] = path
    home = directory / "native-cargo"
    if not home.is_dir() or not all(p.is_relative_to(directory) for p in caches.values()):
        raise Blocked("incomplete v2 prepared dependencies")
    args.extension_blocked = {tool: {} for tool in caches}
    plan = load(directory / "plan.json")
    for tool, names in plan["attempt_baselines"].items():
        for name in names:
            relative = f"{tool}/cases/{name}/receipt.json"
            if relative not in manifest:
                raise Blocked(f"unsealed dependency receipt {tool}/{name}")
            status = load(directory / relative)["status"]
            if status in {"FEATURE_MISMATCH", "REGISTRY_CHECKSUM_UNAVAILABLE"}:
                args.extension_blocked[tool][name] = status
    args.extension_caches = caches
    args.cargo_homes = dict(args.cargo_homes, benchmark=str(home))
    args.extension_annotation_path = directory / "annotations.csv"
    return prepared


def baseline_inputs(args, session, plan_sha):
    original = session / "prepare"
    prepared = cache_arguments(args, original)
    check = session / "preflight"
    verified(check, {"preflight.json"})
    preflight = load(check / "preflight.json")
    if (prepared["plan_sha256"] != plan_sha or preflight["plan_sha256"] != plan_sha
            or prepared["packages_sha256"] != sha(session / "packages/SHA256SUMS")
            or preflight["prepared_sha256"] != sha(original / "SHA256SUMS")
            or preflight["images"] != prepared["images"]):
        raise Blocked("preflight scope or prepared receipt differs")
    return {"plan_sha256": plan_sha, "prepared_sha256": preflight["prepared_sha256"],
            "packages_sha256": prepared["packages_sha256"], "images": prepared["images"],
            "preflight_sha256": sha(check / "SHA256SUMS")}


def recovered_caches(directory, binding):
    manifest = verified(directory, {"recovered.json"})
    receipt = load(directory / "recovered.json")
    if receipt["inputs"] != binding or set(receipt["caches"]) != set(v1.TOOLS):
        raise Blocked("recovered caches do not match the original preparation and preflight")
    paths = {}
    for tool, name in receipt["caches"].items():
        path = directory / name
        if not path.resolve().is_relative_to(directory.resolve()) or not (
                name in manifest or any(p.startswith(name + "/") for p in manifest)):
            raise Blocked(f"unsealed recovered cache for {tool}")
        paths[tool] = path
    return paths


def recover_caches(session, out, prepared_caches, binding, plan):
    original = session / "prepare"
    paths, coverage = {}, {}
    for tool, cases in plan["attempt_baselines"].items():
        source = prepared_caches[tool]
        if source.is_file():
            # Use the exact archives actually supplied to the historical adapter.
            source = out / tool / "tar-source"
            deps.extract_cache(prepared_caches[tool], source)
        else:
            (out / tool).mkdir()
        cache, registry = deps.portable_cache(tool, source, out / tool)
        paths[tool] = cache.relative_to(out).as_posix()
        coverage[tool] = {}
        retained = registry.parent if tool == "mirilli" else registry
        for path in retained.rglob("*"):
            if path.is_file() and sha(path) != sha(source / path.relative_to(retained)):
                raise Blocked(f"retained Cargo input differs: {path}")
        for name in cases:
            old = load(original / tool / "cases" / name / "receipt.json")
            actual = deps.verify_crates(registry, old["lock"], require_all=False)
            if actual != old["registry"]:
                raise Blocked(f"recovered registry inventory differs for {tool}/{name}")
            coverage[tool][name] = {
                "status": old["status"], "lock_sha256": old["lock"]["lock"],
                "target_registry": old["target_registry"],
            }
        if prepared_caches[tool].is_file():
            shutil.rmtree(source)
            shutil.rmtree(registry)
    save(out / "recovered.json", {"inputs": binding, "caches": paths, "coverage": coverage})


def probe_caches(args, session, out, root, packages, plan, binding):
    """Recheck locked metadata with each pinned Cargo client, without building."""
    scratch_root = root / "scratch"
    scratch_root.mkdir(parents=True, exist_ok=True)
    results = {}
    for tool, cases in plan["attempt_baselines"].items():
        if not cases:
            results[tool] = {}
            continue
        work = Path(tempfile.mkdtemp(prefix=f"probe-{tool}-", dir=scratch_root))
        cache = work / {"ffichecker": "ffichecker-cargo", "mirilli": "mirilli-cache"}.get(tool, "cargo-home")
        seed = args.extension_caches[tool]
        if seed.is_file():
            deps.extract_cache(seed, cache)
        else:
            copy_inputs(seed, cache, mirilli=tool == "mirilli")
        cargo = cache / "cargo-home" if tool == "mirilli" else cache
        results[tool] = {}
        for name in cases:
            old = session / "prepare" / tool / "cases" / name
            expected = load(old / "receipt.json")
            dest = out / tool / "cases" / name
            dest.mkdir(parents=True)
            argv = deps.cargo_container(
                tool, packages / tool / name, cargo, binding["images"][tool]["image"], False,
                "metadata", "--locked", "--offline", "--format-version", "1",
                "--filter-platform", "x86_64-unknown-linux-gnu", readonly_project=True)
            result = command(argv, dest, "metadata", work, os.environ, args.timeout)
            compare = expected["metadata"]["status"] == "OK"
            matched = None
            if compare:
                matched = result["status"] == "OK"
                if matched:
                    old_metadata = load(old / "metadata-offline.stdout")
                    new_metadata = load(dest / "metadata.stdout")
                    # Cargo reports absolute input paths in IDs of local packages.
                    # The pinned external package IDs and root features can be compared directly.
                    def registry_and_features(metadata):
                        resolve = metadata["resolve"]
                        node = next(n for n in resolve["nodes"] if n["id"] == resolve["root"])
                        return ({p["id"] for p in metadata["packages"] if p["source"]}, set(node["features"]))
                    matched = registry_and_features(old_metadata) == registry_and_features(new_metadata)
                    matched = matched and deps.selected_features(dest / "metadata.stdout", v2.config_for(packages, name))
            results[tool][name] = {"status": result["status"], "matches_original": matched}
        try:
            if tool in ("ffichecker", "mirilli"):
                baseline.clean_disposable_cache(tool, work, out / tool)
            shutil.rmtree(work)
        except (Blocked, OSError) as exc:
            save(out / tool / "cache-cleanup-issue.json", {"scratch": str(work), "error": str(exc)})
    save(out / "probe.json", {"inputs": binding, "results": results})


def verify_probe(directory, binding, plan):
    verified(directory, {"probe.json"})
    probe = load(directory / "probe.json")
    if (probe["inputs"] != binding or set(probe["results"]) != set(plan["attempt_baselines"])
            or any(set(probe["results"][tool]) != set(cases)
                   for tool, cases in plan["attempt_baselines"].items())):
        raise Blocked("offline cache probe does not match the selective plan")
    failures = [f"{tool}/{name}" for tool, cases in probe["results"].items() for name, row in cases.items()
                if row["matches_original"] is False]
    if failures:
        raise Blocked(f"offline resolution differs from preparation in {directory}: {', '.join(failures)}")


def revise_locks(args, session, packages, out, binding):
    dest = out / "packages"
    changes = locks.package_revision(packages, dest)
    native = locks.audit_native(packages, dest, Path(args.cargo_homes["benchmark"]),
                                out / "native-metadata", args.timeout)
    baseline_audit = locks.audit_baselines(session, packages, dest)
    save(out / "lock-audit.json", {"native": native, "interrupted_baselines": baseline_audit})
    save(out / "revision.json", {"revision": locks.REVISION, "inputs": binding, "changes": changes})


def verify_revision(directory, binding):
    verified(directory, {"revision.json", "lock-audit.json", "packages/sources.json", "packages/safeffi-targets.json"})
    receipt = load(directory / "revision.json")
    if receipt["revision"] != locks.REVISION or receipt["inputs"] != binding:
        raise Blocked(f"lock revision does not match the verified preparation: {directory}")
    return {"path": str(directory), "manifest_sha256": sha(directory / "SHA256SUMS")}


def repair_native(args, out, root, packages, linkage):
    # Keep raw paths stable for the receipt and use a disposable native Cargo home.
    scratch_root = root / "scratch"
    scratch_root.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(prefix="native-repair-", dir=scratch_root) as tmp:
        scratch = Path(tmp)
        home = scratch / "cargo-home"
        shutil.copytree(args.cargo_homes["benchmark"], home, symlinks=True)
        args.cargo_homes["benchmark"] = str(home)
        records = compatibility.native_records(args, out, scratch, packages, [locks.SIMPLE])
    save(out / "attempts.json", {"inputs": linkage, "results": records})


def simple_repair_result(path, linkage):
    stem = "raw/compatibility/" + locks.SIMPLE.replace("/", "__") + "/analysis"
    verified(path, {"attempts.json", stem + "/source-integrity.json"})
    receipt = load(path / "attempts.json")
    if receipt["inputs"] != linkage or set(receipt["results"]) != {locks.SIMPLE}:
        raise Blocked(f"native repair does not match the lock revision: {path}")
    record = receipt["results"][locks.SIMPLE]
    if simple_repair_complete(record):
        integrity = load(path / stem / "source-integrity.json")
        packages = Path(linkage["inputs"]["lock_revision"]["path"]) / "packages"
        expected = locks.inventory(packages / "native" / locks.SIMPLE)
        if (integrity["before"] != expected or integrity["after"] != expected or integrity["changed"]
                or integrity["tree_before"] != integrity["tree_after"]):
            raise Blocked("simple-sanitizer-uaf repair did not preserve the sealed source inventory")
    return record


def simple_repair_complete(record):
    expected = {"ML", "DF_NORMAL", "UAF", "ALLOC_MISMATCH", "DF_FULL"}
    return (record["status"] == "COMPATIBLE" and record["model"]["valid"]
            and record["model"]["selected_target"]["kind"] == "example"
            and record["model"]["selected_target"]["name"] == "use-after-free"
            and set(record["queries"]) == expected and set(record["queries"].values()) == {"OK"})


def publish_phase(out, build):
    """Keep interrupted output, and publish only completed, sealed phases."""
    out.parent.mkdir(parents=True, exist_ok=True)
    if not out.exists():
        ready = [p for p in out.parent.glob(f".{out.name}-*") if (p / "SHA256SUMS").is_file()]
        if len(ready) > 1:
            raise Blocked(f"multiple sealed attempts for {out}: {ready}")
        staging = ready[0] if ready else Path(tempfile.mkdtemp(prefix=f".{out.name}-", dir=out.parent))
        if not ready:
            build(staging)
            seal(staging)
        staging.rename(out)
    return out


def read_baseline_tool(directory, tool, cases, binding):
    verified(directory, {"attempts.json", "raw/normalized.json"})
    receipt = load(directory / "attempts.json")
    normalized = load(directory / "raw/normalized.json")
    status = (normalized["process"] or {}).get("status", "PREPARATION_BLOCKED")
    rows = {n: dict(r, runner_status=status) for n, r in normalized["targets"].items()}
    if (receipt["inputs"] != binding or receipt["tool"] != tool or set(rows) != set(cases)
            or receipt["results"] != rows or status not in {"OK", "PREPARATION_BLOCKED"}
            or any(row["status"] == "MISSING_BASELINE_RECORD" for row in rows.values())):
        raise Blocked(f"incomplete or mismatched {tool} baseline checkpoint: {directory}")
    return rows


def run_baselines(args, root, packages, plan, binding):
    tool_root = root / "baseline-tools"
    scratch_root = root / "scratch"
    scratch_root.mkdir(parents=True, exist_ok=True)
    results, checkpoints = {}, {}
    for tool, names in plan["attempt_baselines"].items():
        def attempt(dest):
            scratch = Path(tempfile.mkdtemp(prefix=tool + "-", dir=scratch_root))
            package = baseline.historical_package(tool, scratch) if tool != "mirilli" else None
            raw = dest / "raw"
            records, status = baseline.baseline_attempt(tool, package, raw, scratch, names, args, staged=packages)
            if (set(records) != set(names) or status not in {"OK", "PREPARATION_BLOCKED"}
                    or any(row["status"] == "MISSING_BASELINE_RECORD" for row in records.values())):
                raise Blocked(f"{tool} baseline phase interrupted. Logs at {raw}. Resume baselines.")
            save(dest / "attempts.json", {"inputs": binding, "tool": tool,
                                          "results": {n: dict(r, runner_status=status) for n, r in records.items()}})
            if not (raw / "cache-cleanup-issue.json").is_file():
                try:
                    shutil.rmtree(scratch)
                except OSError as exc:
                    save(dest / "scratch-cleanup-issue.json", {"scratch": str(scratch), "error": str(exc)})

        tool_root.mkdir(parents=True, exist_ok=True)
        ready = [p for p in tool_root.glob(f"{tool}-*") if (p / "SHA256SUMS").is_file()]
        if len(ready) > 1:
            raise Blocked(f"multiple sealed baseline attempts for {tool}: {ready}")
        if ready:
            checkpoint = ready[0]
        else:
            checkpoint = Path(tempfile.mkdtemp(prefix=tool + "-", dir=tool_root))
            attempt(checkpoint)
            seal(checkpoint)
        results[tool] = read_baseline_tool(checkpoint, tool, names, binding)
        checkpoints[tool] = {"path": str(checkpoint), "manifest_sha256": sha(checkpoint / "SHA256SUMS")}

    def finish(dest):
        save(dest / "plan.json", plan)
        save(dest / "attempts.json", {"plan_sha256": binding["plan_sha256"], "results": results,
                                     "inputs": binding, "checkpoints": checkpoints})

    out = publish_phase(root / "baselines", finish)
    verified(out, {"attempts.json"})
    if load(out / "attempts.json") != {"plan_sha256": binding["plan_sha256"], "results": results,
                                      "inputs": binding, "checkpoints": checkpoints}:
        raise Blocked(f"baseline phase differs from its tool checkpoints: {out}")
    return out


def execution_phase(args, phase, session, root, packages, plan, membership=None):
    original_plan = session / "prepare/plan.json"
    if load(original_plan) != plan:
        raise Blocked("the current plan differs from the original prepared compatibility scope")
    plan_sha = sha(original_plan)
    if phase == "aggregate":
        baseline_root = root / "baselines"
        if not (baseline_root / "SHA256SUMS").is_file():
            if root == session and baseline_root.exists():
                hint = "Use a new --recovery name for recover-caches, probe-caches, then baselines."
            else:
                hint = "Resume the baselines phase with the same session and recovery options."
            raise Blocked(f"baseline phase incomplete at {baseline_root}. {hint}")
    binding = baseline_inputs(args, session, plan_sha)
    plan, scope = locks.execution_scope(plan, membership, load(packages / "safeffi-targets.json"))
    recovered = root != session
    revision = root / "lock-revision"
    if phase == "revise-locks":
        out = publish_phase(revision, lambda dest: revise_locks(args, session, packages, dest, binding))
        verify_revision(out, binding)
        return out
    if revision.is_dir():
        binding["lock_revision"] = verify_revision(revision, binding)
        packages = revision / "packages"
    if phase == "native-repair":
        if "lock_revision" not in binding:
            raise Blocked("native-repair requires a finished revise-locks phase")
        verified(session / "native", {"attempts.json"})
        linkage = {"inputs": binding, "original_native_sha256": sha(session / "native/SHA256SUMS")}
        out = publish_phase(root / phase, lambda dest: repair_native(args, dest, root, packages, linkage))
        if not simple_repair_complete(simple_repair_result(out, linkage)):
            raise Blocked(f"simple-sanitizer-uaf repair is incomplete; inspect sealed attempt at {out}")
        return out
    if scope is not None:
        binding["compatibility_scope"] = scope
    recovered_root = root / "caches"
    if phase == "recover-caches":
        out = publish_phase(recovered_root, lambda dest: recover_caches(
            session, dest, args.extension_caches, binding, plan))
        recovered_caches(out, binding)
        return out
    if recovered:
        args.extension_caches = recovered_caches(recovered_root, binding)
        binding["cache_recovery"] = {"path": str(recovered_root),
                                     "manifest_sha256": sha(recovered_root / "SHA256SUMS")}
    if phase in ("probe-caches", "baselines"):
        if {tool: baseline.local_image(tool) for tool in v1.TOOLS} != binding["images"]:
            raise Blocked("local analyzer image differs from the verified preparation")
    if phase == "probe-caches":
        out = publish_phase(root / phase, lambda dest: probe_caches(
            args, session, dest, root, packages, plan, binding))
        verify_probe(out, binding, plan)
        return out
    if recovered:
        probe = root / "probe-caches"
        verify_probe(probe, binding, plan)
        binding["cache_probe"] = {"path": str(probe), "manifest_sha256": sha(probe / "SHA256SUMS")}
    if phase == "baselines":
        if (root / "baselines").exists() and not (root / "baselines/SHA256SUMS").is_file():
            raise Blocked("interrupted baseline output is preserved. Resume with a new --recovery name.")
        return run_baselines(args, root, packages, plan, binding)
    verified(session / "review-mirilli", {"review.json"})
    existing = (root / "aggregate/SHA256SUMS").is_file()
    out = publish_phase(root / "aggregate", lambda dest: collect(
        session, dest, plan, plan_sha, baselines_root=root / "baselines", binding=binding))
    verified(out, {"compatibility.json", "technical-coverage.md"})
    if existing:
        v2.validate_lineage(load(out / "compatibility.json"))
    return out


def run_phase(args, phase, session, local, run, manifest, provenance):
    if phase == "review-mirilli":
        out = session / phase
        out.mkdir(parents=True)
        save(out / "review.json", evidence.review_mirilli(run, manifest))
        seal(out)
        return out
    packages = session / "packages"
    if phase == "materialize":
        sources = v2.verify(local.safeffi_root, local.review_root)
        identity = archive_checks(local.safeffi_zip, local.review_zip)
        out = packages
        out.mkdir(parents=True)
        records = v1.stage_sources(args, out, list(v2.metadata()[1]), v1.sources_for(args))
        new = v2.stage(sources, out, v2.metadata()[1])
        if new != load(v2.DIRECTORY / "PACKAGING_PROVENANCE.json"):
            raise Blocked("SafeFFI materialization differs from the reviewed packaging identities")
        records.update(new)
        covered = {n for n, data in records.items() if not data.get("c_root")}
        if covered != v2.metadata()[1].keys():
            raise Blocked("unexpected staged candidate inventory")
        save(out / "sources.json", records)
        save(out / "verification.json", {"archives": identity, "case_sources": len(sources),
                                          "v1_manifest_sha256": sha(run / "SHA256SUMS")})
        seal(out)
        return out

    verified(packages, {"sources.json", "safeffi-targets.json"})
    plan = evidence.plan(args, run, manifest, provenance, load(packages / "sources.json"), packages)
    if phase == "plan":
        scoped, _ = locks.execution_scope(plan, getattr(local, "membership", None), load(packages / "safeffi-targets.json"))
        print(summary_plan(scoped))
        return packages
    if phase in ("recover-caches", "probe-caches", "baselines", "aggregate", "revise-locks", "native-repair"):
        recovery = getattr(local, "recovery", None)
        root = session / "recovery" / recovery if recovery else session
        return execution_phase(args, phase, session, root, packages, plan, getattr(local, "membership", None))
    out = session / phase
    out.mkdir(parents=True)
    save(out / "plan.json", plan)
    plan_sha = sha(out / "plan.json")
    if phase == "prepare":
        images = {tool: baseline.local_image(tool) for tool in v1.TOOLS}
        evidence.plan(args, run, manifest, provenance, load(packages / "sources.json"), packages, images)
        # Baseline Cargo receives disposable copies only. Subject binaries are
        # never launched during this phase.
        with tempfile.TemporaryDirectory(prefix="v2-prepare-", dir=session) as tmp:
            work = Path(tmp)
            stage = work / "packages"
            shutil.copytree(packages, stage, ignore=shutil.ignore_patterns("original", "historical-rusty-packaging"))
            caches = deps.prepare(args, out, stage, plan["attempt_baselines"], images)
            native = out / "native-cargo"
            shutil.copytree(args.cargo_homes["benchmark"], native, symlinks=True)
            data = SimpleNamespace(cargo_home=native, timeout=args.timeout)
            from evaluation.prepare_inputs import fetch_native
            with tempfile.TemporaryDirectory(dir=work) as fetch_work:
                fetch = fetch_native(data, Path(fetch_work), out, plan["attempt_native"], None, None, staged=stage)
            annotations = v2.DIRECTORY / "ORACLE_210_CANDIDATE.csv"
            shutil.copyfile(annotations, out / "annotations.csv")
        save(out / "prepared.json", {"dataset_sha256": plan["package_identity"], "plan_sha256": plan_sha,
                                     "caches": caches, "images": images, "native_fetch": fetch,
                                     "packages_sha256": sha(packages / "SHA256SUMS")})
    elif phase == "preflight":
        prepared = cache_arguments(args, session / "prepare")
        if prepared["plan_sha256"] != plan_sha or prepared["packages_sha256"] != sha(packages / "SHA256SUMS"):
            raise Blocked("cache preparation is for a different selective plan")
        images = {t: baseline.local_image(t) for t in v1.TOOLS}
        if images != prepared["images"]:
            raise Blocked("prepared cache image identities changed")
        result = command(["bash", ROOT / "scripts/verify.sh", args.prefix], out, "installation",
                         ROOT, os.environ, args.timeout)
        if result["status"] != "OK":
            raise Blocked("native installation verification failed")
        compiler_versions = {}
        for compiler in ("gcc-11", "g++-11"):
            receipt = command([compiler, "-dumpfullversion"], out, compiler, ROOT, os.environ, args.timeout)
            version = (out / f"{compiler}.stdout").read_text().strip()
            if receipt["status"] != "OK" or version != "11.4.0":
                raise Blocked(f"expected original {compiler} 11.4.0")
            compiler_versions[compiler] = version
        save(out / "preflight.json", {"plan_sha256": plan_sha, "images": images,
                                      "compiler_versions": compiler_versions,
                                      "prepared_sha256": sha(session / "prepare/SHA256SUMS")})
    elif phase == "native":
        baseline_inputs(args, session, plan_sha)
        (out / "raw").mkdir()
        with tempfile.TemporaryDirectory(prefix=phase + "-", dir=session) as tmp:
            scratch = Path(tmp)
            # Cargo may create a lock for its registry. Make a private copy
            # of the sealed home and preserve the original receipt.
            native = scratch / "cargo-home"
            shutil.copytree(args.cargo_homes["benchmark"], native, symlinks=True)
            args.cargo_homes["benchmark"] = str(native)
            results = compatibility.native_records(args, out, scratch, packages, plan["attempt_native"])
        save(out / "attempts.json", {"plan_sha256": plan_sha, "results": results})
    seal(out)
    return out


def summary_plan(plan):
    return {"reuse_native": len(plan["native"]), "attempt_native": len(plan["attempt_native"]),
            "reuse_baselines": {t: len(v) for t, v in plan["baselines"].items()},
            "attempt_baselines": {t: len(v) for t, v in plan["attempt_baselines"].items()},
            "exclusions": len(plan["exclusions"]), "reuse_unavailable": plan["reuse_unavailable"]}


def relative_report(evidence, sources, receipts):
    rows = ["| Target | Source | Oracle | Native | Tool | Baseline coverage |", "|---|---|---|---|---|---|"]
    counts = Counter()
    omitted = evidence.get("compatibility_scope", {}).get("excluded", {})
    for name, result in sorted(evidence["native"].items()):
        origin = sources[name]["origin"]
        oracle = "proposed_oracle" if origin == "SafeFFI" and "scientific_approval" not in evidence else "approved_oracle"
        native = ("native_compatible" if result["status"] == "COMPATIBLE" else
                  "native_coverage_review" if "COVERAGE" in result["status"] else result["status"])
        counts.update((oracle, native))
        if name in omitted:
            counts.update(("omitted_from_baseline_scope",))
            reason = omitted[name].replace("|", r"\|").replace("\n", " ")
            rows.append(f"| {name} | {origin} | {oracle} | {native} | — | Omitted by compatibility scope ({reason}) |")
        for tool, targets in evidence["baselines"].items():
            if name not in targets:
                continue
            row = targets[name]
            dependency = receipts.get((tool, name), {})
            labels = []
            if dependency.get("status") in {"DEPENDENCY_FAILURE", "LOCK_FORMAT_INCOMPATIBLE"} or row["status"] == "DEPENDENCY_FAILURE":
                labels.append("baseline_dependency_failure")
            if row["status"] in {"DIAGNOSTIC_REVIEW", "SEMANTIC_REVIEW_REQUIRED"}:
                labels.append("baseline_diagnostic_review")
            if any(value is not None for value in row.get("predictions", {}).values()):
                labels.append("baseline_usable_prediction")
            if not labels:
                labels.append("baseline_execution_failure")
            counts.update(labels)
            rows.append(f"| {name} | {origin} | {oracle} | {native} | {tool} | {', '.join(labels)} ({row['status']}) |")
    for name, item in evidence["exclusions"].items():
        rows.append(f"| {name} | FFIChecker | retained | technically_excluded ({item['reason']}) | — | — |")
    for r in v1.metadata()[0]:
        if r["inclusion_status"] not in ("CANDIDATE", "PENDING_C_ROOT"):
            status = {"EXCLUDED_DUPLICATE": "duplicate", "EXCLUDED_SCOPE": "out_of_scope",
                      "SUSPENDED_ORACLE": "suspended_oracle", "EXCLUDED_TECHNICAL": "technically_excluded"}[r["inclusion_status"]]
            rows.append(f"| {r['upstream_case']} | {r['source_dataset']} | {status} | — | — | — |")
    for r in v2.reviewed_rows():
        if r["status"] != "PROPOSED":
            status = "out_of_scope" if r["status"] == "EXCLUDED_OUT_OF_SCOPE" else "suspended_oracle"
            rows.append(f"| {r['case']} | SafeFFI | {status} ({r['status']}) | — | — | — |")
    overview = ["# Extension-v2 technical coverage", "",
                "Counts are targets for oracle/native status and attempts for baseline status.", "",
                "| Category | Count |", "|---|---:|",
                *[f"| {label} | {value} |" for label, value in sorted(counts.items())], ""]
    return "\n".join(overview + rows) + "\n"


def collect(session, out, plan, plan_sha, *, baselines_root, binding):
    fresh = {}
    lineage = {}
    for phase in ("native", "baselines"):
        root = session / phase if phase == "native" else baselines_root
        verified(root, {"attempts.json"})
        receipt = load(root / "attempts.json")
        if receipt["plan_sha256"] != plan_sha:
            raise Blocked(f"{phase} changed between compatibility phases")
        fresh[phase] = receipt["results"]
        lineage[phase] = {"path": str(root), "manifest_sha256": sha(root / "SHA256SUMS")}
        if phase == "baselines":
            checkpoints = receipt["checkpoints"]
            if receipt["inputs"] != binding or set(checkpoints) != set(v1.TOOLS):
                raise Blocked("baseline checkpoints do not match the selective plan and caches")
            for tool, checkpoint in checkpoints.items():
                tool_path = Path(checkpoint["path"])
                rows = read_baseline_tool(tool_path, tool, plan["attempt_baselines"][tool], binding)
                if sha(tool_path / "SHA256SUMS") != checkpoint["manifest_sha256"] or rows != fresh[phase][tool]:
                    raise Blocked(f"baseline checkpoint changed for {tool}")
    if set(fresh["native"]) != set(plan["attempt_native"]) or any(
            set(fresh["baselines"][t]) != set(plan["attempt_baselines"][t]) for t in v1.TOOLS):
        raise Blocked("a selective compatibility attempt is missing")
    native = dict(plan["native"], **fresh["native"])
    baselines = {t: dict(plan["baselines"][t], **fresh["baselines"][t]) for t in v1.TOOLS}
    packages = session / "packages"
    verified(packages, {"sources.json"})
    sources = load(packages / "sources.json")
    prepared = session / "prepare"
    verified(prepared, {"prepared.json"})
    receipts = {(tool, name): load(prepared / tool / "cases" / name / "receipt.json")
                for tool, names in plan["attempt_baselines"].items() for name in names}
    aggregate = {"dataset": v2.ID, "protocol": v2.PROTOCOL, "candidate_sha256": plan["package_identity"],
                 "mode": "compatibility", "prior_run": plan["source_run"],
                 "prior_manifest_sha256": plan["source_manifest_sha256"], "phases": lineage,
                 "native": native, "baselines": baselines, "exclusions": plan["exclusions"],
                 "sources": sources, "prepared": str(prepared),
                 "prepared_manifest_sha256": sha(prepared / "SHA256SUMS")}
    if "cache_recovery" in binding:
        aggregate["cache_recovery"] = binding["cache_recovery"]
        aggregate["cache_probe"] = binding["cache_probe"]
    if "compatibility_scope" in binding:
        aggregate["compatibility_scope"] = binding["compatibility_scope"]
    if "lock_revision" in binding:
        aggregate["lock_revision"] = binding["lock_revision"]
        repair = baselines_root.parent / "native-repair"
        if (repair / "SHA256SUMS").is_file():
            native_binding = {k: v for k, v in binding.items() if k not in (
                "compatibility_scope", "cache_recovery", "cache_probe")}
            linkage = {"inputs": native_binding, "original_native_sha256": lineage["native"]["manifest_sha256"]}
            record = simple_repair_result(repair, linkage)
            if simple_repair_complete(record):
                native[locks.SIMPLE] = record
                aggregate["native_repair"] = {"path": str(repair), "manifest_sha256": sha(repair / "SHA256SUMS")}
    save(out / "compatibility.json", aggregate)
    (out / "technical-coverage.md").write_text(relative_report(aggregate, sources, receipts))



def qualified_context(work, session):
    from evaluation import safeffi_qualification as qualification

    prior, manifest, provenance = evidence.prior(work)
    args = configuration(provenance, work)
    original = session / "packages"
    prepared = session / "prepare"
    verified(original, {"sources.json", "safeffi-targets.json"})
    original_plan = load(prepared / "plan.json")
    binding = baseline_inputs(args, session, sha(prepared / "plan.json"))
    revision = session / "recovery/native-locks-v1/lock-revision"
    binding_revision = verify_revision(revision, binding)
    packages = revision / "packages"
    changes = load(revision / "revision.json")["changes"]
    sources = load(original / "sources.json")
    if load(packages / "sources.json") != sources or set(sources) != v2.metadata()[1].keys():
        raise Blocked("lock revision changes the candidate source inventory")
    pinned = {**load(v1.DIRECTORY / "PACKAGING_PROVENANCE.json"),
              **load(v2.DIRECTORY / "PACKAGING_PROVENANCE.json")}
    for name, record in sources.items():
        upstream = locks.inventory(packages / "original" / name)
        if record != pinned[name] or (
                upstream != record["original_sha256"] if record["origin"] == "SafeFFI" else
                hashlib.sha256("".join(f"{digest}  {path}\n" for path, digest
                                       in sorted(upstream.items())).encode()).hexdigest() != record["source_sha256"]):
            raise Blocked(f"reviewed source provenance or original package differs: {name}")
        for tool in ("native", *v1.TOOLS):
            qualification.package_files(packages, name, tool, sources, changes)
    for name, updates in changes.items():
        for tool, change in updates.items():
            lock = original / tool / name / "Cargo.lock"
            revised = packages / tool / name / "Cargo.lock"
            if (locks.serializations(lock.read_bytes(), name)[tool] != revised.read_bytes()
                    or deps.dependencies(lock)["registry"] != deps.dependencies(revised)["registry"]
                    or deps.dependencies(revised)["registry"] != change["registry"]):
                raise Blocked(f"lock revision changes dependency resolution: {tool}/{name}")
    native_home = Path(args.cargo_homes["benchmark"])
    recovery = session / "recovery/portable-cargo-v1"
    args.extension_caches = recovered_caches(recovery / "caches", binding)
    coverage = load(recovery / "caches/recovered.json")["coverage"]
    if set(coverage) != set(v1.TOOLS):
        raise Blocked("recovered caches have incomplete tool coverage")
    for tool, names in original_plan["attempt_baselines"].items():
        if set(coverage[tool]) != set(names):
            raise Blocked(f"recovered cache target inventory differs: {tool}")
        for name in names:
            receipt = load(prepared / tool / "cases" / name / "receipt.json")
            closure = deps.dependencies(original / tool / name / "Cargo.lock")
            expected = {"status": receipt["status"], "lock_sha256": closure["lock"],
                        "target_registry": receipt["target_registry"]}
            if receipt["lock"] != closure or coverage[tool][name] != expected:
                raise Blocked(f"recovered cache does not bind the prepared lock: {tool}/{name}")
    old_probe = recovery / "probe-caches"
    cache = qualification.reference(recovery / "caches", sha(recovery / "caches/SHA256SUMS"))
    verify_probe(old_probe, dict(binding, cache_recovery=cache), original_plan)
    review = session / "review-mirilli"
    verified(review, {"review.json"})
    binding.update(lock_revision=binding_revision, cache_recovery=cache,
                   cache_probe=qualification.reference(old_probe, sha(old_probe / "SHA256SUMS")))
    return args, packages, sources, changes, native_home, binding, original_plan, (prior, manifest, provenance)


def qualified_baseline_plan(args, session, packages, sources, changes, original_plan, prior, images):
    from evaluation import safeffi_qualification as qualification

    original = session / "packages"
    reused = evidence.plan(args, *prior, sources, original, images, reuse_native=False)
    if load(session / "review-mirilli/review.json") != evidence.review_mirilli(prior[0], prior[1]):
        raise Blocked("MiriLLI review does not recompute from sealed diagnostics")
    for tool in v1.TOOLS:
        for name, record in reused["baselines"][tool].items():
            if record["package"] != qualification.package_files(packages, name, tool, sources, changes):
                raise Blocked(f"baseline reuse package or lock differs: {tool}/{name}")
    # The validated preparation scopes the available caches. A failed
    # historical reuse needs its own recorded preparation before retry.
    differences = {tool: {"prepared": len(original_plan["attempt_baselines"][tool]),
                          "verified": len(reused["attempt_baselines"][tool]),
                          "unavailable_reuse": reused["reuse_unavailable"][tool]}
                   for tool in v1.TOOLS if (set(reused["attempt_baselines"][tool])
                                            != set(original_plan["attempt_baselines"][tool])
                       or reused["baselines"][tool] != original_plan["baselines"][tool])}
    if differences:
        raise Blocked(f"recomputed baseline reuse differs from prepared scope: {differences}")
    return reused


def qualified_fresh(path, plan, binding):
    verified(path, {"plan.json", "attempts.json"})
    attempts = load(path / "attempts.json")
    if (load(path / "plan.json") != plan or attempts["inputs"] != binding
            or attempts["plan_sha256"] != binding["plan_sha256"]
            or set(attempts["checkpoints"]) != set(v1.TOOLS) or set(attempts["results"]) != set(v1.TOOLS)):
        raise Blocked("qualified baseline phase does not match the preflight or checkpoint inventory")
    for tool, ref in attempts["checkpoints"].items():
        checkpoint = Path(ref["path"])
        if (sha(checkpoint / "SHA256SUMS") != ref["manifest_sha256"]
                or read_baseline_tool(checkpoint, tool, plan["attempt_baselines"][tool], binding)
                    != attempts["results"][tool]):
            raise Blocked(f"qualified baseline checkpoint differs: {tool}")
    return attempts["results"]


def qualified_probe_plan(plan, changes):
    return dict(plan, attempt_baselines={tool: [name for name in names if tool in changes.get(name, {})]
                for tool, names in plan["attempt_baselines"].items()})


def verify_qualified_probe(preflight, receipt, plan, changes, binding):
    selected = qualified_probe_plan(plan, changes)
    if receipt["revised_locks"] != selected["attempt_baselines"]:
        raise Blocked("qualified cache probe does not cover the revised lock inventory")
    verify_probe(preflight, binding, selected)
    for records in load(preflight / "probe.json")["results"].values():
        if any(row["status"] != "OK" or row["matches_original"] is not True for row in records.values()):
            raise Blocked("revised locks did not preserve the prepared offline resolution")


def qualified_phases(phase, work, session, out):
    from evaluation import safeffi_qualification as qualification

    args, packages, sources, changes, home, binding, original_plan, prior = qualified_context(work, session)
    native_path = out / "native"
    required = {"qualification.json"}
    if phase == "consolidate-native":
        def consolidate(dest):
            save(dest / "qualification.json", qualification.qualified_native(
                work, packages, binding["lock_revision"], sources, changes, home, binding["prepared_sha256"]))
        result = publish_phase(native_path, consolidate)
        verified(result, required)
        return result

    verified(native_path, required)
    native = load(native_path / "qualification.json")
    _, installed = qualification.installation(work)
    qualification.require_fields(native["installation"], installed, "consolidated installation")
    _, candidates, names, truth, _ = v2.metadata()
    if (native["lock_revision"] != binding["lock_revision"]
            or native["approval"] != qualification.scientific_approval(work, packages, candidates, names, truth)
            or set(native["native"]) != candidates.keys()
            or any(row["status"] != "COMPATIBLE" for row in native["native"].values())
            or set(native["stages"]) != set(qualification.NATIVE_STAGES)
            or any(sha(Path(entry["path"]) / "SHA256SUMS") != entry["manifest_sha256"]
                   for entry in native["stages"].values())):
        raise Blocked("native consolidation differs from the approved candidates or sealed inputs")
    binding["qualification"] = qualification.reference(native_path, sha(native_path / "SHA256SUMS"))
    preflight = out / "baseline-preflight"
    if phase == "baseline-preflight":
        images = {tool: baseline.local_image(tool) for tool in v1.TOOLS}
        if images != binding["images"]:
            raise Blocked("local analyzer image differs from the verified preparation")
        def verify_baselines(dest):
            plan = qualified_baseline_plan(args, session, packages, sources, changes, original_plan, prior, images)
            save(dest / "plan.json", plan)
            changed_plan = qualified_probe_plan(plan, changes)
            probe_caches(args, session, dest, out, packages, changed_plan, binding)
            probe = load(dest / "probe.json")
            if any(row["status"] != "OK" or row["matches_original"] is not True
                   for records in probe["results"].values() for row in records.values()):
                raise Blocked(f"revised locks did not preserve the prepared offline resolution: {dest}")
            save(dest / "preflight.json", {"inputs": binding, "plan_sha256": sha(dest / "plan.json"),
                                          "revised_locks": changed_plan["attempt_baselines"]})
            print(summary_plan(plan))
        publish_phase(preflight, verify_baselines)

    verified(preflight, {"preflight.json", "plan.json", "probe.json"})
    receipt = load(preflight / "preflight.json")
    plan = load(preflight / "plan.json")
    if receipt["inputs"] != binding or receipt["plan_sha256"] != sha(preflight / "plan.json"):
        raise Blocked("qualified baseline preflight uses different inputs")
    verify_qualified_probe(preflight, receipt, plan, changes, binding)
    binding["qualified_baseline_preflight"] = qualification.reference(preflight, sha(preflight / "SHA256SUMS"))
    binding["plan_sha256"] = receipt["plan_sha256"]
    if phase == "baseline-preflight":
        return preflight
    if phase == "baselines":
        if {tool: baseline.local_image(tool) for tool in v1.TOOLS} != binding["images"]:
            raise Blocked("baseline image changed after qualified preflight")
        return run_baselines(args, out, packages, plan, binding)
    if phase != "aggregate":
        raise Blocked(f"unsupported qualified phase: {phase}")
    baselines_root = out / "baselines"
    fresh = qualified_fresh(baselines_root, plan, binding)
    attempt_receipts = {(tool, name): load(session / "prepare" / tool / "cases" / name / "receipt.json")
                        for tool, targets in plan["attempt_baselines"].items() for name in targets}
    aggregate = {"dataset": v2.ID, "protocol": v2.PROTOCOL, "mode": "compatibility",
                 "candidate_sha256": plan["package_identity"], "native": native["native"], "sources": sources,
                 "baselines": {tool: dict(plan["baselines"][tool], **fresh[tool]) for tool in v1.TOOLS},
                 "exclusions": plan["exclusions"], "scientific_approval": native["approval"],
                 "qualified_lineage": {"work": str(work), "session": str(session), "inputs": binding,
                    "baselines": qualification.reference(baselines_root, sha(baselines_root / "SHA256SUMS"))}}
    def collect_qualified(dest):
        save(dest / "compatibility.json", aggregate)
        (dest / "technical-coverage.md").write_text(relative_report(aggregate, sources, attempt_receipts))
    result = publish_phase(out / "aggregate", collect_qualified)
    verified(result, {"compatibility.json", "technical-coverage.md"})
    if load(result / "compatibility.json") != aggregate:
        raise Blocked("qualified aggregate differs from the sealed attempts")
    return result


def validate_qualified_lineage(aggregate, *, historical=False):
    from evaluation import safeffi_qualification as qualification

    lineage = aggregate["qualified_lineage"]
    work, session = (Path(lineage[k]) for k in ("work", "session"))
    args, packages, sources, changes, home, binding, original_plan, prior = qualified_context(work, session)
    sealed = lineage["inputs"]
    native = Path(sealed["qualification"]["path"])
    verified(native, {"qualification.json"})
    if (sha(native / "SHA256SUMS") != sealed["qualification"]["manifest_sha256"]
            or load(native / "qualification.json") != qualification.qualified_native(
                work, packages, binding["lock_revision"], sources, changes, home, binding["prepared_sha256"],
                historical=historical)):
        raise Blocked("qualified native consolidation differs from sealed source evidence")
    consolidated = load(native / "qualification.json")
    if (aggregate["native"] != consolidated["native"] or aggregate["scientific_approval"] != consolidated["approval"]
            or aggregate["sources"] != sources):
        raise Blocked("qualified aggregate differs from the native consolidation")
    binding["qualification"] = sealed["qualification"]
    preflight = Path(sealed["qualified_baseline_preflight"]["path"])
    verified(preflight, {"preflight.json", "plan.json", "probe.json"})
    receipt, plan = (load(preflight / name) for name in ("preflight.json", "plan.json"))
    if (sha(preflight / "SHA256SUMS") != sealed["qualified_baseline_preflight"]["manifest_sha256"]
            or receipt["inputs"] != binding or receipt["plan_sha256"] != sha(preflight / "plan.json")
            or plan != qualified_baseline_plan(args, session, packages, sources, changes, original_plan, prior, binding["images"])):
        raise Blocked("qualified baseline preflight or reused inputs differ")
    verify_qualified_probe(preflight, receipt, plan, changes, binding)
    binding["plan_sha256"] = receipt["plan_sha256"]
    binding["qualified_baseline_preflight"] = sealed["qualified_baseline_preflight"]
    if sealed != binding:
        raise Blocked("qualified aggregate mixes baseline or native identities")
    baseline_root = Path(lineage["baselines"]["path"])
    fresh = qualified_fresh(baseline_root, plan, binding)
    if (sha(baseline_root / "SHA256SUMS") != lineage["baselines"]["manifest_sha256"]
            or aggregate["exclusions"] != plan["exclusions"]
            or aggregate["baselines"] != {t: dict(plan["baselines"][t], **fresh[t]) for t in v1.TOOLS}):
        raise Blocked("qualified aggregate differs from recorded attempts")
    return consolidated


def main(argv=None):
    original = Path.home() / "Scaricati"
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("phase", choices=PHASES)
    parser.add_argument("--work-root", type=Path, default=DEFAULT)
    parser.add_argument("--session", type=Path)
    parser.add_argument("--qualified-root", type=Path, help="separate output for the approved native and baseline phases")
    parser.add_argument("--recovery", help="write baseline recovery results beside the original session")
    parser.add_argument("--membership", type=Path, help="reviewer-supplied JSON omitting specific SafeFFI targets from baseline checks")
    parser.add_argument("--safeffi-root", type=Path, default=original / "2026-03-10_usenix_artefact_eval")
    parser.add_argument("--review-root", type=Path, default=original / "CQPL_SAFEFFI_EXTENSION_REVIEW")
    parser.add_argument("--safeffi-zip", type=Path, default=original / "2026-03-10_usenix_artefact_eval.zip")
    parser.add_argument("--review-zip", type=Path, default=original / "CQPL_SAFEFFI_EXTENSION_REVIEW.zip")
    local = parser.parse_args(argv)
    recovery_phases = ("recover-caches", "probe-caches", "baselines", "aggregate", "revise-locks", "native-repair")
    if local.recovery and (not re.fullmatch(r"[a-zA-Z0-9][a-zA-Z0-9_-]*", local.recovery)
                           or local.phase not in recovery_phases):
        parser.error("--recovery requires a single identifier and a recovery phase")
    if local.phase in ("recover-caches", "probe-caches", "revise-locks", "native-repair") and not local.recovery:
        parser.error(f"{local.phase} requires --recovery")
    if local.membership and local.phase != "plan" and not (
            local.recovery and local.phase in ("recover-caches", "probe-caches", "baselines", "aggregate")):
        parser.error("--membership applies to plan or the named baseline recovery phases")
    workspace = local.work_root.resolve()
    session = (local.session or workspace / "extension-v2").resolve()
    if local.qualified_root:
        if (local.phase not in ("consolidate-native", "baseline-preflight", "baselines", "aggregate")
                or local.recovery or local.membership):
            parser.error("--qualified-root requires a qualified phase without --recovery or --membership")
        out = local.qualified_root.resolve()
        if out.is_relative_to(session) or session.is_relative_to(out):
            parser.error("--qualified-root must be separate from the sealed original session")
    elif local.phase in ("consolidate-native", "baseline-preflight"):
        parser.error(f"{local.phase} requires --qualified-root")
    try:
        if local.qualified_root:
            print(qualified_phases(local.phase, workspace, session, out))
            return 0
        run, manifest, provenance = evidence.prior(workspace)
        if local.phase == "verify":
            groups = v2.verify(local.safeffi_root, local.review_root)
            archives = archive_checks(local.safeffi_zip, local.review_zip)
            print(f"Verified {sum(map(len, groups.values()))} reviewed source members and "
                  f"{len(archives)} original ZIP hashes, plus the sealed v1 run and preparation.")
            return 0
        args = configuration(provenance, workspace)
        out = run_phase(args, local.phase, session, local, run, manifest, provenance)
        print(out)
        return 0
    except (Blocked, KeyError, ValueError, OSError) as exc:
        parser.exit(2, f"{exc}\n")


def configure_measurement(args):
    if not args.v2_session:
        raise Blocked("pass the matching --v2-session for sealed v2 preparation")
    _, _, provenance = evidence.prior(args.work_root)
    base = configuration(provenance, args.work_root)
    from evaluation.safeffi_qualification import installation
    regression = getattr(args, "regression_measurement", False)
    expected_prefix, _ = installation(args.work_root, historical=regression)
    if regression:
        if args.prefix is None or args.prefix == expected_prefix:
            raise Blocked("regression measurement requires an explicit installation separate from historical qualification")
    else:
        if args.prefix is not None and args.prefix != expected_prefix:
            raise Blocked("extension-v2 --prefix differs from the qualified installation")
        args.prefix = expected_prefix
    for name in ("rusty_upstream", "ffichecker_upstream", "rusty_cache", "pincer_cache", "mirilli_cache"):
        supplied = getattr(args, name)
        expected = getattr(base, name)
        if supplied is not None and supplied != expected:
            raise Blocked(f"v2 measurement option {name} differs from the verified original configuration")
        setattr(args, name, expected)
    args.rustup_home = Path(os.environ["RUSTUP_HOME"])


def regression_installations(args, native, qualification_ref):
    """Bind the frozen reference and the actual execution installation independently."""
    from evaluation import crema_trait_validation as trait, safeffi_qualification as qualification

    reference = args.work_root / REGRESSION_REFERENCE
    manifest = reference / "SHA256SUMS"
    if sha(manifest) != REGRESSION_REFERENCE_SHA:
        raise Blocked("regression reference campaign manifest differs")
    # This pinned manifest already identifies the immutable campaign. Read
    # and verify only the archived inputs used for this provenance binding.
    digests = {name: digest for digest, name in
               (line.split("  ", 1) for line in manifest.read_text().splitlines())}
    for name in ("dataset-freeze.json", "provenance.json", "preflight.json"):
        if sha(reference / name) != digests.get(name):
            raise Blocked(f"unverified regression reference member: {name}")
    identity = v1.fingerprint(args)
    if identity["freeze_sha256"] != digests["dataset-freeze.json"]:
        raise Blocked("regression measurement requires the original frozen membership receipt")
    provenance = load(reference / "provenance.json")
    v1.require_identity(identity, provenance)
    if (provenance["mode"] != "execute" or provenance["status"] != "completed"
            or provenance["questions"] != ["rq1", "rq2"] or set(provenance["baselines"]) != set(v1.TOOLS)
            or provenance["configuration"]["pilot"] is not None
            or provenance["input_manifest_sha256"] != native["inputs"]["input_manifest_sha256"]
            or provenance["extension_v2_prepared"]["qualification"] != qualification_ref
            or provenance["extension_v2_prepared"]["approval"] != native["approval"]):
        raise Blocked("regression reference does not identify the frozen RQ1/RQ2 qualification and inputs")
    prior = load(reference / "preflight.json")["inputs"]["installation"]
    historical = native["installation"]
    historical_manifest = Path(historical["prefix"]) / "share/cqpl/SHA256SUMS"
    if (prior["prefix"] != historical["prefix"]
            or sha(historical_manifest) != historical["prefix_manifest_sha256"]
            or prior["verified_files"] != {name: digest for digest, name in
                (line.split("  ", 1) for line in historical_manifest.read_text().splitlines())}):
        raise Blocked("regression reference does not bind the historical installation")

    prefix = args.prefix
    if prefix is None or prefix.resolve() == Path(historical["prefix"]).resolve():
        raise Blocked("regression measurement requires a distinct execution installation")
    files = trait.installation_files(prefix, current_source=True)
    # The qualified launcher uses its own prefix to resolve libexec/crema.
    # Preserve that routing and the pinned runtime setup in the new prefix.
    if (prefix / "bin/crema").resolve() != prefix.resolve() / "bin/crema":
        raise Blocked("regression CREMA launcher must resolve from the selected installation's bin directory")
    for name in ("bin/crema", "share/cqpl/runtime.sh", "share/cqpl/toolchain.env"):
        if name not in files or files[name] != prior["verified_files"].get(name):
            raise Blocked(f"regression installation has a different or unsealed launcher input: {name}")
    return {"reference": qualification.reference(reference, REGRESSION_REFERENCE_SHA),
            "historical_installation": {**historical, "source_checkpoint": qualification.INSTALLATION_SOURCE_CHECKPOINT},
            "execution_installation": {
                "prefix": str(prefix),
                "prefix_manifest_sha256": sha(prefix / "share/cqpl/SHA256SUMS"),
                "crema_wrapper_sha256": files["bin/crema"],
                "crema_sha256": files["libexec/crema"],
                "checker_sha256": files["bin/cqpl_checker"],
                "analyzer_source_sha256": qualification.analyzer_source_receipt(prefix),
            }}


def measurement_inputs(args, *, baseline_execution=True):
    session = args.v2_session
    prepared = cache_arguments(args, session / "prepare")
    freeze = load(args.dataset_freeze)
    aggregate = load(Path(freeze["compatibility_run"]) / "compatibility.json")
    from evaluation import publication_cargo
    lineage = aggregate["qualified_lineage"]
    binding = lineage["inputs"]
    if (Path(lineage["work"]) != args.work_root or Path(lineage["session"]) != session
            or prepared["packages_sha256"] != binding["packages_sha256"]
            or sha(session / "prepare/SHA256SUMS") != binding["prepared_sha256"]):
        raise Blocked("measurement packages or caches differ from qualified compatibility evidence")
    recovered, revision = (binding[key] for key in ("cache_recovery", "lock_revision"))
    if baseline_execution:
        original = baseline_inputs(args, session, prepared["plan_sha256"])
        args.extension_caches = recovered_caches(Path(recovered["path"]), original)
    args.v2_effective_packages = Path(revision["path"]) / "packages"
    args.v2_lock_changes = load(Path(revision["path"]) / "revision.json")["changes"]
    native = load(Path(binding["qualification"]["path"]) / "qualification.json")
    regression = getattr(args, "regression_measurement", False)
    if not regression and Path(native["installation"]["prefix"]) != args.prefix:
        raise Blocked("measurement uses a different qualified installation")
    args.v2_publication_seed = Path(native["publication"]["seed"])
    args.v2_native_env, execution = publication_cargo.cargo_environment(native["publication"]["cargo"])
    if execution != native["publication"]["cargo"]["execution"]:
        raise Blocked("measurement toolchain environment differs from the publication Cargo preflight")
    if baseline_execution and {t: baseline.local_image(t) for t in args.extension_caches} != prepared["images"]:
        raise Blocked("measurement image identities differ from prepared caches")
    inputs = {"prepared_manifest_sha256": binding["prepared_sha256"],
            "packages_manifest_sha256": prepared["packages_sha256"], "images": prepared["images"],
            "cache_recovery_manifest_sha256": recovered["manifest_sha256"], "lock_revision": revision,
            "qualification": binding["qualification"], "publication_cargo": native["publication"],
            "approval": native["approval"]}
    if regression:
        inputs["regression_measurement"] = regression_installations(args, native, binding["qualification"])
    return inputs


if __name__ == "__main__":
    raise SystemExit(main())
