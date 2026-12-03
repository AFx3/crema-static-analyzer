"""Verified SafeFFI source inventories and configuration-only packaging."""
import ast
import difflib
import hashlib
import json
import re
from collections import defaultdict
from pathlib import Path, PurePosixPath

from evaluation.run_io import ROOT, Blocked, check_manifest, load, rows, save, sha, unique

ID = "extension-v2"
PROTOCOL = "extension-pair-observed-v2"
DIRECTORY = ROOT / "evaluation/datasets" / ID
REVIEW = DIRECTORY / "review"
ARCHIVE = "8c229e8d600d0ef81c9bba4c18f150b66808792f2fc931a62a540ca96eabbda5"
REVIEW_ARCHIVE = "6131cbe1a99618c5dab700152efb2c442336d18c342bbc6f5892beb30b592252"
EXCLUDED = "a-code_c_ffi/ffichecker_function-pointer-test"
BASE = "SafeFFIArtifact/SafeFFI/"
CC_CHECKSUM = "22a9137b95ea06864e018375b72adfb7db6e6f68cfc8df5a04d00288050485ee"


def digest(data):
    return hashlib.sha256(data).hexdigest()


def reviewed_rows():
    return rows(REVIEW / "SAFEFFI_CANDIDATES.tsv")


def source_root(path):
    if path is None:
        raise Blocked("pass the extracted SafeFFI directory with --safeffi-root")
    for root in (path, path / BASE, path / "SafeFFI"):
        if (root / "playground/safeffi-systematic-tests/Cargo.toml").is_file():
            return root.resolve()
    raise Blocked(f"cannot find the extracted SafeFFI source root under {path}")


def verify(path, review=REVIEW):
    manifest = check_manifest(review, review / "SHA256SUMS")
    entries = {p.name for p in review.iterdir()}
    if entries != manifest.keys() | {"SHA256SUMS"} or len(manifest) != 9:
        raise Blocked("SafeFFI review file inventory differs")
    root = source_root(path)
    groups = defaultdict(dict)
    for row in rows(review / "SOURCE_FILES_SHA256.tsv"):
        member = row["archive_member"]
        relative = member.removeprefix(BASE)
        file = root / relative
        if not member.startswith(BASE) or not file.resolve().is_relative_to(root) or file.is_symlink():
            raise Blocked(f"invalid SafeFFI source path {member}")
        if sha(file) != row["sha256"] or member in groups[row["source_group"]]:
            raise Blocked(f"SafeFFI source inventory differs for {member}")
        groups[row["source_group"]][member] = file.read_bytes()
    candidates = rows(review / "SAFEFFI_CANDIDATES.tsv")
    if len(candidates) != 59 or set(groups) != {r["source_group"] for r in candidates}:
        raise Blocked("SafeFFI source groups differ from reviewed inventory")
    for row in candidates:
        files = groups[row["source_group"]]
        identity = digest("".join(f"{digest(blob)}  {name}\n" for name, blob in sorted(files.items())).encode())
        if row["source_set_sha256"] != identity or row["archive_sha256"] != ARCHIVE:
            raise Blocked(f"SafeFFI reviewed source identity differs for {row['case']}")
    systematic = next(raw for name, raw in groups["systematic"].items() if name.endswith("/generation.py"))
    observed = {tuple(r["features"].split(",")) for r in candidates if r["group"] == "systematic"}
    if observed != generator_inventory(systematic) or len(observed) != 46:
        raise Blocked("reviewed inventory differs from the original generator's 46 configurations")
    return groups


def generator_inventory(script):
    """Read the generator's literal dimensions, then apply its two stack filters."""
    fields = {"rust_pointer_types", "flows", "creations", "invalidations"}
    values = {}
    for item in ast.parse(script).body:
        if isinstance(item, ast.Assign) and len(item.targets) == 1 and isinstance(item.targets[0], ast.Name):
            key = item.targets[0].id
            if key in fields:
                values[key] = ast.literal_eval(item.value)
    result = set()
    for pointer in values["rust_pointer_types"]:
        for flow in values["flows"]:
            if flow != "flow_creationInvalidation":
                result.add((pointer, flow))
                continue
            for creation in values["creations"]:
                for invalidation in values["invalidations"]:
                    if invalidation == "stack_dealloc_rust" and creation != "creation_rust_stack":
                        continue
                    if invalidation == "stack_dealloc_c" and creation != "creation_c_stack":
                        continue
                    result.add((pointer, flow, creation, invalidation))
    return result


def feature_definitions(manifest):
    body = manifest.decode().split("[features]\n", 1)[1]
    result = {}
    for line in body.splitlines():
        content = line.split("#", 1)[0].strip()
        if content:
            name, deps = content.split("=", 1)
            result[name.strip()] = ast.literal_eval(deps.strip())
    if "default" in result:
        raise Blocked("unexpected upstream default features")
    return result


def feature_closure(definitions, features):
    reached = set()
    pending = list(features)
    while pending:
        name = pending.pop()
        if name not in reached:
            if name not in definitions:
                raise Blocked(f"unknown SafeFFI feature {name}")
            reached.add(name)
            pending.extend(definitions[name])
    return sorted(reached)


def dependency_lock(name, uses_cc):
    # Deterministic format 3, accepted by the oldest client. The only possible
    # dependency stanza is the existing reviewed artifact's cc 1.0.72 pin.
    prefix = b"# Deterministic CQPL packaging lock (no dependency resolution changes)\nversion = 3\n\n"
    cc = (f'[[package]]\nname = "cc"\nversion = "1.0.72"\n'
          f'source = "registry+https://github.com/rust-lang/crates.io-index"\n'
          f'checksum = "{CC_CHECKSUM}"\n\n').encode() if uses_cc else b""
    root = f'[[package]]\nname = "{name}"\nversion = "0.1.0"\n'.encode()
    return prefix + cc + root + (b'dependencies = ["cc"]\n' if uses_cc else b"")


def package(row, members):
    parent = next(PurePosixPath(n).parent for n in members if n.endswith("/Cargo.toml"))
    original = {PurePosixPath(n).relative_to(parent).as_posix(): b for n, b in members.items()}
    files = dict(original)
    features = row["features"].split(",") if row["features"] else []
    config = {"source_dataset": "SafeFFI", "upstream_path": str(parent),
              "source_set_sha256": row["source_set_sha256"], "target_id": row["target_id"],
              "benchmark_family": row["family"], "cargo_features": features,
              "default_features_policy": "explicit-native; exact equivalent defaults for baseline",
              "entry_point": "main", "oracle_review_status": "PROPOSED_NOT_APPROVED",
              "technical_eligibility": "UNVALIDATED"}
    alternate = None
    if row["group"] == "systematic":
        defs = feature_definitions(files["Cargo.toml"])
        closure = feature_closure(defs, features)
        if (len(features) != 4 or len(set(features)) != 4 or
                len({"raw_ptr", "reference"} & set(features)) != 1 or
                "flow_creationInvalidation" not in features or
                len({"creation_global", "creation_rust_heap", "creation_c_heap"} & set(features)) != 1 or
                len({"heap_dealloc_c", "heap_dealloc_rust", "no_invalidation"} & set(features)) != 1):
            raise Blocked(f"unexpected reviewed SafeFFI selector: {features}")
        has_ffi = bool({"creation_c_heap", "heap_dealloc_c"} & set(closure))
        if has_ffi != (row["family"] != "a-code_full_rust"):
            raise Blocked("SafeFFI source feature and family mismatch")
        if has_ffi:
            files["Cargo.toml"] += b'\n[build-dependencies]\ncc = "=1.0.72"\n'
            files["build.rs"] = (b'fn main() {\n    cc::Build::new().file("c_library/lib.c")'
                                 b'.include("c_library").compile("mylib");\n'
                                 b'    println!("cargo:rerun-if-changed=c_library/lib.c");\n'
                                 b'    println!("cargo:rerun-if-changed=c_library/lib.h");\n}\n')
        else:
            files["build.rs"] = b"fn main() {}\n"
        files["Cargo.lock"] = dependency_lock("safeffi-simple-tests", has_ffi)
        alternate = {**files, "Cargo.toml": files["Cargo.toml"].replace(
            b"[features]\n", ("[features]\ndefault = " + json.dumps(features) + "\n").encode(), 1)}
        config.update(cargo_target_kind="bin", cargo_target_name="safeffi-simple-tests",
                      resolved_features=closure, expects_c_body=has_ffi,
                      build_configuration="cc 1.0.72 original C; pinned wrapper" if has_ffi else
                      "no native link; selected branches contain no subject-level FFI")
    elif row["source_group"] == "simple-sanitizer-uaf":
        files["Cargo.lock"] = dependency_lock("asan", False)
        alternate = {**files, "Cargo.toml": files["Cargo.toml"].replace(
            b"[package]\n", b"[package]\nautoexamples = false\n", 1) +
                     b'\n\n[[bin]]\nname = "use-after-free"\npath = "examples/use-after-free.rs"\n'}
        if alternate.pop("src/lib.rs") != b"":
            raise Blocked("the baseline example package would suppress a nonempty library target")
        alternate["upstream_auxiliary/lib.rs"] = b""
        config.update(cargo_target_kind="example", cargo_target_name="use-after-free",
                      resolved_features=[], expects_c_body=False,
                      build_configuration="native original example; baseline binary points at original example")
    else:
        config.update(cargo_target_kind="bin", cargo_target_name="minimal_working_example",
                      resolved_features=[], expects_c_body=True, build_configuration="upstream locked cc 1.0.72")
    return original, files, alternate or files, config


def stage(sources, destination, selected):
    from evaluation.dataset_extension import TOOLS, write_files
    records, configs = {}, {}
    for row in reviewed_rows():
        target = row["target_id"]
        if row["status"] != "PROPOSED" or target not in selected:
            continue
        original, native, container, conf = package(row, sources[row["source_group"]])
        write_files(destination / "original" / target, original)
        variants = {}
        for role, files in (("native", native), *((t, container) for t in TOOLS)):
            write_files(destination / role / target, files)
            changes = sorted(k for k in files.keys() | original.keys() if files.get(k) != original.get(k))
            patch = "".join(line for k in changes for line in difflib.unified_diff(
                original.get(k, b"").decode().splitlines(keepends=True),
                files.get(k, b"").decode().splitlines(keepends=True), "upstream/" + k, role + "/" + k))
            if "upstream_auxiliary/lib.rs" in files:
                patch += ("diff --git a/src/lib.rs b/upstream_auxiliary/lib.rs\nsimilarity index 100%\n"
                          "rename from src/lib.rs\nrename to upstream_auxiliary/lib.rs\n")
            variants[role] = {"sha256": {k: digest(v) for k, v in sorted(files.items())}, "patch": patch,
                              "lockfile_sha256": digest(files["Cargo.lock"]),
                              "cargo_target_kind": conf["cargo_target_kind"] if role == "native" else "bin",
                              "cargo_target_name": conf["cargo_target_name"]}
        identity = digest(json.dumps(variants, sort_keys=True, separators=(",", ":")).encode())
        conf.update(packaging_sha256=identity, lockfile_sha256=variants["native"]["lockfile_sha256"])
        configs[target] = conf
        records[target] = {"origin": "SafeFFI", "configuration": conf, "packages": variants,
                           "original_sha256": {k: digest(v) for k, v in sorted(original.items())}}
    save(destination / "safeffi-targets.json", configs)
    return records


def config_for(staged, name):
    config = staged / "safeffi-targets.json" if staged else None
    return load(config).get(name) if config and config.is_file() else None


def cargo_build_args(conf):
    if not conf:
        return []
    flags = ["--" + conf["cargo_target_kind"], conf["cargo_target_name"], "--no-default-features"]
    if conf["cargo_features"]:
        flags += ["--features", ",".join(conf["cargo_features"])]
    return flags


def metadata():
    from evaluation import dataset_extension as v1
    from evaluation.rq1.scripts.report_rq1_tables import COUNT_FOR
    verified = check_manifest(DIRECTORY, DIRECTORY / "SHA256SUMS")
    spec = load(DIRECTORY / "dataset.json")
    if spec != {"dataset": ID, "protocol": PROTOCOL, "status": "CANDIDATE_NOT_FROZEN"}:
        raise Blocked("unexpected extension-v2 configuration")
    manifest, old, _, original_truth, _ = v1.metadata()
    kept = {n: r for n, r in old.items() if n != EXCLUDED}
    proposals = rows(DIRECTORY / "PROPOSED_ANNOTATIONS.csv", ",")
    if proposals != rows(REVIEW / "SAFEFFI_ORACLE_DRAFT.csv", ","):
        raise Blocked("SafeFFI proposal differs from its reviewed draft")
    approved = rows(DIRECTORY / "APPROVED_ANNOTATIONS.csv", ",")
    if approved != [r for r in rows(v1.DIRECTORY / "APPROVED_ANNOTATIONS.csv", ",") if r["test_name"] != EXCLUDED]:
        raise Blocked("retained approved oracle differs from v1")
    safe = unique((r for r in reviewed_rows() if r["status"] == "PROPOSED"), lambda r: r["target_id"])
    if len(safe) != 16 or len(kept) != 19 or safe.keys() != {r["test_name"] for r in proposals}:
        raise Blocked("incorrect SafeFFI candidate count")
    for row in proposals:
        name = row["test_name"]
        if (row["review_status"] != "PROPOSED_NOT_APPROVED" or name.split("/")[0] != safe[name]["family"]
                or any(row[col] != safe[name][col] for col in COUNT_FOR.values())):
            raise Blocked(f"reviewed SafeFFI annotations differ for {name}")
    candidates = {**kept, **{n: dict(r, source_dataset="SafeFFI") for n, r in safe.items()}}
    from evaluation.cqpl_run import rq1_targets, ORACLE
    names = (DIRECTORY / "TARGETS.txt").read_text().splitlines()
    if (len(names) != 210 or len(set(names)) != 210 or set(names) != set(rq1_targets()) | candidates.keys()
            or not (DIRECTORY / "ORACLE_210_CANDIDATE.csv").read_bytes().startswith(ORACLE.read_bytes())
            or rows(DIRECTORY / "ORACLE_210_CANDIDATE.csv", ",") != rows(ORACLE, ",") + approved + proposals):
        raise Blocked("incorrect v2 preview membership or oracle")
    truth = {key: value for key, value in original_truth.items() if key[0] != EXCLUDED}
    for r in proposals:
        truth.update({(r["test_name"], p): int(r[col]) > 0 for p, col in COUNT_FOR.items()})
    return manifest + reviewed_rows(), candidates, names, truth, verified



def configured_plan_matches(config, plan):
    target = plan["selected_target"]
    return (target["kind"] == config["cargo_target_kind"]
            and target["name"] == config["cargo_target_name"]
            and (config["cargo_target_kind"] != "example"
                 or target["src_path"].endswith("/examples/use-after-free.rs"))
            and plan["analysis_roots"] == [config["entry_point"]]
            and plan["requested_features"] == sorted(config["cargo_features"])
            and plan["resolved_package_features"] == config["resolved_features"]
            and plan["no_default_features"] and not plan["all_features"])

def active_targets(args):
    """Gate measurement on explicit scientific and technical decisions."""
    if not args.dataset_freeze:
        raise Blocked("extension-v2 requires a researcher-approved freeze; use the selective compatibility workflow")
    freeze = load(args.dataset_freeze)
    _, candidates, names, _, _ = metadata()
    for key, value in (("dataset", ID), ("protocol", PROTOCOL), ("eligibility_policy", "prospective-observed-v1"),
                       ("candidate_sha256", sha(DIRECTORY / "SHA256SUMS"))):
        if freeze.get(key) != value:
            raise Blocked(f"freeze identifies an incompatible v2 {key}")
    if not isinstance(freeze.get("approved_by"), str) or not freeze["approved_by"].strip():
        raise Blocked("freeze requires explicit researcher authorization")
    path = Path(freeze["compatibility_run"]).resolve()
    verified = check_manifest(path, path / "SHA256SUMS")
    if (freeze.get("compatibility_manifest_sha256") != sha(path / "SHA256SUMS")
            or "compatibility.json" not in verified):
        raise Blocked("freeze must point to a sealed v2 compatibility aggregation")
    evidence = load(path / "compatibility.json")
    if (evidence["mode"] != "compatibility" or evidence["dataset"] != ID or evidence["protocol"] != PROTOCOL
            or evidence["candidate_sha256"] != freeze["candidate_sha256"]
            or set(evidence["native"]) != candidates.keys() or set(evidence["sources"]) != candidates.keys()
            or "qualified_lineage" not in evidence):
        raise Blocked("incomplete v2 compatibility evidence")
    if freeze.get("scientific_approval_sha256") != evidence["scientific_approval"]["sha256"]:
        raise Blocked("freeze must bind the verified scientific approval independently of admission")
    historical = getattr(args, "regression_measurement", False)
    validation = (freeze["compatibility_manifest_sha256"], historical)
    if getattr(args, "_validated_v2_aggregate", None) != validation:
        validate_lineage(evidence, historical=historical)
        args._validated_v2_aggregate = validation
    from evaluation.dataset_extension import TOOLS
    from evaluation.rq1.scripts.report_rq1_tables import COUNT_FOR
    decisions = freeze.get("decisions", {})
    if set(decisions) != candidates.keys():
        raise Blocked("freeze must decide all 35 candidate records")
    omitted = evidence.get("compatibility_scope", {}).get("excluded", {})
    if any(n not in candidates or candidates[n]["source_dataset"] != "SafeFFI"
           or decisions[n].get("status") == "ADMITTED" for n in omitted):
        raise Blocked("freeze admits a SafeFFI target omitted from baseline compatibility")
    for tool in TOOLS:
        applicable = {name for name in candidates if tool not in ("ffichecker", "rusty")
                      or not name.startswith("a-code_full_rust/")} - omitted.keys()
        if set(evidence["baselines"].get(tool, {})) != applicable:
            raise Blocked(f"freeze lacks applicable {tool} attempts")
    for name, row in candidates.items():
        decision = decisions[name]
        status = decision.get("status")
        if not str(decision.get("reason", "")).strip():
            raise Blocked(f"missing membership rationale for {name}")
        if status == "ADMITTED":
            if evidence["native"][name]["status"] != "COMPATIBLE":
                raise Blocked(f"native compatibility not established for {name}")
            if row["source_dataset"] == "SafeFFI":
                expected = {p: int(row[col]) for p, col in COUNT_FOR.items()}
                if decision.get("confirmed_counts") != expected or decision.get("confirmed_family") != row["family"]:
                    raise Blocked(f"SafeFFI oracle or family has not been explicitly confirmed for {name}")
        elif status == "TECHNICALLY_EXCLUDED":
            if evidence["native"][name]["status"] == "COMPATIBLE":
                # Baseline unavailability alone is not a membership condition.
                if not str(decision.get("native_or_structural_evidence", "")).strip():
                    raise Blocked(f"missing native or structural exclusion evidence for {name}")
        else:
            raise Blocked(f"unsupported freeze decision for {name}")
    return [n for n in names if n not in decisions or decisions[n]["status"] == "ADMITTED"]


def validate_lineage(aggregate, *, historical=False):
    """Recheck the sealed compatibility phases and source evidence before measurement."""
    if "qualified_lineage" in aggregate:
        from evaluation.safeffi_workflow import validate_qualified_lineage
        return validate_qualified_lineage(aggregate, historical=historical)
    if historical:
        raise Blocked("regression measurement requires sealed qualified extension-v2 lineage")
    old = Path(aggregate["prior_run"])
    old_manifest = check_manifest(old, old / "SHA256SUMS")
    expected = load(REVIEW / "SUMMARY.json")["compatibility_manifest_sha256"]
    if (aggregate["prior_manifest_sha256"] != expected or sha(old / "SHA256SUMS") != expected
            or "raw/compatibility.json" not in old_manifest):
        raise Blocked("v2 aggregate has an unverified v1 source")
    for section in ("native", "baselines"):
        lineage = aggregate["phases"][section]
        path = Path(lineage["path"])
        files = check_manifest(path, path / "SHA256SUMS")
        if "attempts.json" not in files or sha(path / "SHA256SUMS") != lineage["manifest_sha256"]:
            raise Blocked(f"unverified {section} phase")
        fresh = load(path / "attempts.json")["results"]
        if section == "native":
            expected_records = {n: row for n, row in aggregate[section].items()
                                if row.get("method") != "reused-v1"}
            if "native_repair" in aggregate:
                from evaluation.safeffi_locks import SIMPLE
                expected_records[SIMPLE] = fresh[SIMPLE]
        else:
            expected_records = {t: {n: row for n, row in records.items() if row.get("method") != "reused-v1"}
                                for t, records in aggregate[section].items()}
        if fresh != expected_records:
            raise Blocked(f"{section} aggregate differs from sealed attempts")
    prepared = Path(aggregate["prepared"])
    if ("prepared.json" not in check_manifest(prepared, prepared / "SHA256SUMS")
            or sha(prepared / "SHA256SUMS") != aggregate["prepared_manifest_sha256"]):
        raise Blocked("unverified v2 prepared dependencies")
    if "cache_recovery" in aggregate:
        from evaluation.safeffi_workflow import (read_baseline_tool, recovered_caches, simple_repair_complete,
                                                simple_repair_result, verify_probe, verify_revision)
        root = Path(aggregate["phases"]["baselines"]["path"])
        receipt = load(root / "attempts.json")
        binding = dict(receipt["inputs"])
        plan = load(root / "plan.json")
        recovery_record = binding.get("cache_recovery")
        probe_record = binding.pop("cache_probe", None)
        if (recovery_record != aggregate["cache_recovery"] or probe_record != aggregate["cache_probe"]
                or binding["prepared_sha256"] != aggregate["prepared_manifest_sha256"]
                or binding.get("compatibility_scope") != aggregate.get("compatibility_scope")
                or binding.get("lock_revision") != aggregate.get("lock_revision")):
            raise Blocked("unverified recovery inputs in v2 aggregate")
        recovered = dict(binding)
        del recovered["cache_recovery"]
        cache_root = Path(recovery_record["path"])
        probe_root = Path(probe_record["path"])
        recovered_caches(cache_root, recovered)
        verify_probe(probe_root, binding, plan)
        if (sha(cache_root / "SHA256SUMS") != recovery_record["manifest_sha256"]
                or sha(probe_root / "SHA256SUMS") != probe_record["manifest_sha256"]
                or set(receipt["checkpoints"]) != set(plan["attempt_baselines"])):
            raise Blocked("recovery receipts differ from the sealed compatibility phases")
        for tool, ref in receipt["checkpoints"].items():
            path = Path(ref["path"])
            records = read_baseline_tool(path, tool, plan["attempt_baselines"][tool], receipt["inputs"])
            if sha(path / "SHA256SUMS") != ref["manifest_sha256"] or records != receipt["results"][tool]:
                raise Blocked(f"unverified {tool} recovery checkpoint")
        if "lock_revision" in aggregate:
            revision = aggregate["lock_revision"]
            original = {k: v for k, v in recovered.items() if k not in ("lock_revision", "compatibility_scope")}
            if verify_revision(Path(revision["path"]), original) != revision:
                raise Blocked("lock revision differs from the compatibility aggregate")
            repair = aggregate.get("native_repair")
            if repair:
                from evaluation.safeffi_locks import SIMPLE
                path = Path(repair["path"])
                linkage = {"inputs": dict(original, lock_revision=revision),
                           "original_native_sha256": aggregate["phases"]["native"]["manifest_sha256"]}
                record = simple_repair_result(path, linkage)
                if (sha(path / "SHA256SUMS") != repair["manifest_sha256"] or not simple_repair_complete(record)
                        or record != aggregate["native"][SIMPLE]):
                    raise Blocked("unverified selective native repair")
    elif any(key in aggregate for key in ("native_repair", "lock_revision", "compatibility_scope")):
        raise Blocked("selective compatibility requires sealed recovery lineage")
    # The SafeFFI source/configuration records, including tool-specific lock
    # hashes, are themselves part of the versioned candidate inputs.
    pinned = load(DIRECTORY / "PACKAGING_PROVENANCE.json")
    if any(aggregate["sources"].get(name) != record for name, record in pinned.items()):
        raise Blocked("SafeFFI source or package receipt differs from the versioned inventory")
