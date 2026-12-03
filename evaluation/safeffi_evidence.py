"""Compatibility evidence reuse with links into the immutable v1 run."""
from pathlib import Path
from types import ModuleType

from evaluation import baselines_run as baseline, cqpl_run as cqpl, dataset_extension as v1, safeffi_inputs as v2
from evaluation.extension_dependencies import dependencies, verify_crates
from evaluation.run_io import FROZEN, ROOT, Blocked, check_manifest, frozen_blob, load, sha


def prior(work):
    run = Path((work / "COMPATIBILITY_RUN_LATEST.txt").read_text().strip()).resolve()
    verified = check_manifest(run, run / "SHA256SUMS")
    summary = load(v2.REVIEW / "SUMMARY.json")
    if sha(run / "SHA256SUMS") != summary["compatibility_manifest_sha256"]:
        raise Blocked("latest compatibility receipt differs from the SafeFFI review")
    if not {"provenance.json", "raw/compatibility.json", "preflight.json"} <= verified.keys():
        raise Blocked("v1 compatibility source is missing sealed records")
    provenance = load(run / "provenance.json")
    if (provenance["mode"] != "compatibility" or provenance["status"] != "completed"
            or provenance["dataset"] != {"id": v1.EXTENSION, "protocol": v1.PROTOCOL,
                                         "candidate_sha256": summary["candidate_sha256"], "freeze_sha256": None}):
        raise Blocked("incompatible v1 source provenance")
    prep = Path(provenance["configuration"]["prepared"])
    if not {"prepared.json", "provenance.json"} <= check_manifest(prep.parent, prep.parent / "SHA256SUMS").keys():
        raise Blocked("original preparation receipt is unsealed")
    preparation = load(prep.parent / "provenance.json")
    v1.require_identity(provenance["dataset"], preparation)
    if preparation["mode"] != "prepare" or preparation["status"] != "completed":
        raise Blocked("original preparation did not complete")
    return run, verified, provenance


def ref(run, verified, file):
    digest = verified.get(file)
    if not digest:
        raise Blocked(f"unsealed compatibility artifact {file}")
    return {"path": str(run / file), "sha256": digest}


def review_mirilli(run, verified):
    prefix = "raw/compatibility/mirilli/"
    classifier_file = prefix + "classifier.py"
    ref(run, verified, classifier_file)
    pinned = frozen_blob("cqpl/artifact/rq3_mirilli/scripts/generate_mirilli_rq3_operations.py")
    if (run / classifier_file).read_bytes() != pinned:
        raise Blocked("sealed MiriLLI classifier differs from the frozen mapping")
    classifier = ModuleType("safeffi_prior_mirilli")
    exec(compile(pinned, str(run / classifier_file), "exec"), classifier.__dict__)
    archive = classifier.Archive(run / prefix)
    result = {}
    normalized_file = prefix + "normalized.json"
    ref(run, verified, normalized_file)
    normalized = load(run / normalized_file)["targets"]
    for name in sorted(n for n in normalized if "/rusty_" in n):
        case = f"cases/{name}"
        stderr = prefix + case + "/mirilli.stderr.log"
        snapshot = prefix + case + "/input_original.tar.gz"
        saved = prefix + case + "/ae3-diagnostics.json"
        receipts = [ref(run, verified, file) for file in (stderr, snapshot, saved)]
        # snapshot() resolves the real original/adapted archive using the
        # historical operation classifier's own fallback rules.
        _, sources = classifier.snapshot(archive, case, "adapted")
        diagnostics, _ = classifier.diagnostic_records(name, (run / stderr).read_text(errors="replace"), sources)
        raw = normalized[name]["raw"]
        if diagnostics != load(run / saved) or len(diagnostics) != int(raw["raw_ml"]) + int(raw["raw_ub"]):
            raise Blocked(f"MiriLLI diagnostic evidence disagrees for {name}")
        mapped = {d["decision"] for d in diagnostics}
        predictions = ({p: p in mapped for p in ("ML", "DF", "UAF", "AM")}
                       if None not in mapped and "" not in mapped else {})
        if predictions != normalized[name]["predictions"]:
            raise Blocked(f"MiriLLI diagnostic mapping disagrees for {name}")
        result[name] = {"status": normalized[name]["status"], "exit_code": raw["exit_code"],
                        "diagnostics": diagnostics, "predictions": predictions, "references": receipts}
    if len(result) != 9:
        raise Blocked("expected nine prior RUSTY MiriLLI records")
    return result


def cache_identity(tool, old, args):
    current = baseline.preflight_inputs(tool, args)
    if current != old:
        raise Blocked(f"{tool} historical input or cache identity differs")
    return current


def plan(args, run, verified, provenance, source_records, staged, images=None, *, reuse_native=True):
    """Reuse the old invocation's inputs. Cache extensions apply to fresh cases only."""
    summary = load(run / "raw/compatibility.json")
    old_inputs = load(run / "preflight.json")["inputs"]
    if reuse_native:
        found = check_manifest(args.prefix, args.prefix / "share/cqpl/SHA256SUMS")
        if found != old_inputs["installation"]["verified_files"]:
            raise Blocked("installed CREMA/CQPL files differ from prior compatibility")
    frozen = check_manifest(ROOT, FROZEN / "INPUTS_SHA256SUMS")
    if frozen.get(cqpl.PROFILE.relative_to(ROOT).as_posix()) != sha(cqpl.PROFILE):
        raise Blocked("analysis profile is outside the frozen input set")
    native_home = Path(args.cargo_homes["benchmark"])
    if reuse_native and str(native_home) != provenance["configuration"]["cargo_homes"]["benchmark"]:
        raise Blocked("original native compatibility Cargo home changed")
    old_clang = provenance["tool_environment"].get("CREMA_CLANG")
    old_rustup = provenance["tool_environment"].get("RUSTUP_HOME")
    if reuse_native and old_clang and sha(Path(old_clang)) != (args.prefix / "share/cqpl/clang.sha256").read_text().strip():
        raise Blocked("prior Clang path differs from installed compiler pin")
    if reuse_native and (not old_rustup or not Path(old_rustup).is_dir()):
        raise Blocked("original Rustup home unavailable for native reuse")
    c_root_file = "raw/compatibility/c-root/c-root-producer-probe.stderr"
    c_root = summary["c_root"]
    if (c_root["original_build"]["status"] != "OK" or c_root["cargo_manifest_present"]
            or "is not a valid Cargo project" not in (run / c_root_file).read_text()):
        raise Blocked("original C-root result differs from the reviewed outcome")
    exclusions = load(v2.DIRECTORY / "EXCLUSIONS.json")
    exclusions[v1.C_ROOT]["evidence"] = ref(run, verified, c_root_file)
    ffi_index = "raw/compatibility/" + v2.EXCLUDED.replace("/", "__") + "/analysis/ffi_functions.json"
    exclusions[v2.EXCLUDED]["evidence"] = [ref(run, verified, file) for file in ("raw/compatibility.json", ffi_index)]
    indirect = summary["native"][v2.EXCLUDED]
    if (indirect["producer"]["status"] != "OK" or indirect["status"] != "FFI_COVERAGE_REVIEW_REQUIRED"
            or indirect["model"]["reachable_c_nodes"] or
            "c_func" not in load(run / ffi_index)["ffi_functions"]):
        raise Blocked("function-pointer-test representation evidence differs")
    native, pending_native = {}, []
    baselines = {tool: {} for tool in v1.TOOLS}
    attempts = {tool: [] for tool in v1.TOOLS}
    retries = {role: {} for role in ("native", *v1.TOOLS)}
    mirilli = review_mirilli(run, verified)
    old_cache = {tool: cache_identity(tool, old_inputs[tool + "_inputs"], args) for tool in v1.TOOLS}
    for name, materialized in source_records.items():
        new = materialized["origin"] == "SafeFFI"
        if not reuse_native:
            if not new and materialized != summary["sources"][name]:
                raise Blocked(f"original and packaged source identities differ for {name}")
        elif new:
            pending_native.append(name)
        else:
            if materialized != summary["sources"][name]:
                raise Blocked(f"original and packaged source identities differ for {name}")
            try:
                old = summary["native"][name]
                if old["status"] != "COMPATIBLE":
                    raise Blocked(f"native status differs for retained candidate {name}")
                rel = "raw/compatibility/" + name.replace("/", "__") + "/analysis/"
                record = load(run / (rel + "attempt.json"))
                for query in record["queries"]:
                    query_id = query["query_id"]
                    relative = cqpl.QUERIES[query_id][0]
                    checker_file = rel + f"{query_id}.command.json"
                    ref(run, verified, checker_file)
                    checker_argv = load(run / checker_file)["argv"]
                    if (query["query_sha256"] != sha(ROOT / relative) or checker_argv[2] != str(ROOT / relative)
                            or Path(checker_argv[0]) != args.prefix / "bin/cqpl_checker"):
                        raise Blocked(f"query or checker input differs for {name}")
                producer_file = rel + "producer.command.json"
                producer = load(run / producer_file)
                argv = producer["argv"]
                if Path(argv[0]) != args.prefix / "bin/crema":
                    raise Blocked(f"original producer invocation differs for {name}")
                expected = load(cqpl.PROFILE)["crema_flags"]
                if materialized["origin"] == "RUSTY":
                    expected[expected.index("--analysis-mode") + 1] = "library"
                    expected += ["--api-root", "main"]
                if argv[2:2 + len(expected)] != expected or old["model"]["analysis_roots"] != ["main"]:
                    raise Blocked(f"original native target selection differs for {name}")
                lock = dependencies(staged / "native" / name / "Cargo.lock")
                registry = verify_crates(native_home, lock, require_all=True)
                if not registry["all_present"]:
                    raise Blocked(f"retained native lock cache incomplete for {name}")
                native[name] = {"status": old["status"], "ffi_status": old["ffi_status"],
                                "package": materialized["packages"]["native"]["sha256"],
                                "method": "reused-v1", "registry": registry,
                                "references": [ref(run, verified, rel + f) for f in
                                               ("attempt.json", "producer.command.json", "cargo-plan.json")]}
            except (Blocked, KeyError, OSError, ValueError) as error:
                pending_native.append(name)
                retries["native"][name] = str(error)
        for tool in v1.TOOLS:
            if tool in ("ffichecker", "rusty") and name.startswith("a-code_full_rust/"):
                continue
            if (new or (materialized["origin"] == "FFIChecker" and not name.endswith("/ffichecker_ffi-simplest"))):
                attempts[tool].append(name)
                continue
            try:
                rel = f"raw/compatibility/{tool}/normalized.json"
                record = load(run / rel)["targets"][name]
                status = record["status"]
                if status not in {"COMPLETED", "DIAGNOSTIC_REVIEW", "EXIT_ZERO"}:
                    raise Blocked(f"baseline status differs for {tool}/{name}")
                expected_image = old_inputs[tool + "_image"]
                current_image = images[tool] if images else expected_image
                if (current_image != expected_image or baseline.image(tool) != expected_image["image"]):
                    raise Blocked(f"baseline image identity differs for {tool}/{name}")
                package = materialized["packages"][tool]["sha256"]
                relroot = f"raw/compatibility/{tool}/"
                if tool == "ffichecker":
                    commands = [k for k in verified if k.startswith(relroot + "runs/") and
                                k.endswith(f"/cases/{name}/docker.command.json")]
                    if record["adaptation"]["observed_adapted"] != package:
                        raise Blocked(f"FFIChecker actual package differs for {name}")
                elif tool == "rusty":
                    commands = [relroot + f"native/cases/{name}/docker.command.json"]
                    for file, digest in package.items():
                        ref(run, verified, relroot + f"native/cases/{name}/input/{file}")
                        if verified[relroot + f"native/cases/{name}/input/{file}"] != digest:
                            raise Blocked(f"RUSTY actual package differs for {name}")
                elif tool == "pincer":
                    commands = [relroot + f"native/cases/{name}/output/analysis.command.json"]
                    for file, digest in package.items():
                        if verified.get(relroot + f"native/cases/{name}/input/tests_and_target_repos/{name}/{file}") != digest:
                            raise Blocked(f"Pincer actual package differs for {name}")
                else:
                    if record["raw"]["input_integrity"] != "OK":
                        raise Blocked(f"MiriLLI input integrity was not established for {name}")
                    relevant_lock = dependencies(staged / tool / name / "Cargo.lock")
                    registry = verify_crates(args.mirilli_cache / "cargo-home", relevant_lock, require_all=True)
                    if not registry["all_present"]:
                        raise Blocked(f"original MiriLLI lock cache incomplete for {name}")
                    commands = [relroot + f"cases/{name}/mirilli.command.json"]
                    snapshot = relroot + f"cases/{name}/input_original.json"
                    ref(run, verified, snapshot)
                    observed = load(run / snapshot)
                    for file, digest in package.items():
                        if observed.get(f"tests_and_target_repos/{name}/{file}", {}).get("sha256") != digest:
                            raise Blocked(f"MiriLLI actual package differs for {name}")
                if len(commands) != 1:
                    raise Blocked(f"missing historical invocation for {tool}/{name}")
                invoked = load(run / commands[0])
                if "none" not in invoked or not {expected_image["image"], expected_image["image_id"]}.intersection(invoked):
                    raise Blocked(f"historical image or offline invocation differs for {tool}/{name}")
                if not reuse_native and (invoked[:2] != ["docker", "run"] or
                        invoked[invoked.index("--network") + 1] != "none" or
                        not all(type(value) is bool for value in record["predictions"].values())):
                    raise Blocked(f"historical offline execution or predictions differ for {tool}/{name}")
                baselines[tool][name] = {
                    "status": status, "predictions": record["predictions"], "method": "reused-v1",
                    "package": package, "image": expected_image["image_id"], "base_cache": old_cache[tool],
                    "prior_diagnostic": mirilli.get(name) if tool == "mirilli" else None,
                    "registry": registry if tool == "mirilli" else None,
                    "references": [ref(run, verified, rel), ref(run, verified, commands[0])]}
            except (Blocked, KeyError, OSError, ValueError) as error:
                attempts[tool].append(name)
                retries[tool][name] = str(error)

    return {"source_run": str(run), "source_manifest_sha256": sha(run / "SHA256SUMS"),
            "package_identity": sha(v2.DIRECTORY / "SHA256SUMS"), "native": native,
            "baselines": baselines, "attempt_native": pending_native, "attempt_baselines": attempts,
            "exclusions": exclusions, "reuse_unavailable": retries}
