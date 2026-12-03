"""Verify the approved extension-v2 inputs and the restored native qualification."""

import hashlib
from pathlib import Path
import re

from evaluation import cqpl_run as cqpl, crema_trait_validation as trait
from evaluation import extension_compatibility, safeffi_inputs as v2
from evaluation.external_run import reachable
from evaluation import extension_dependencies as deps, publication_cargo as cargo
from evaluation import publication_recovery as publication, safeffi_locks as locks
from evaluation.rq1.scripts.report_rq1_tables import COUNT_FOR
from evaluation.run_io import ROOT, TIMING_PROTOCOL, Blocked, git, load, sha

APPROVAL_SHA = "bc53cf54892a3dfe0dd8e999330e45f455d8f379c08f424a43689d54597c98d0"
INSTALLATION_SHA = "0edc4c288fccce7bbd31b04df1d474ecf236f659ed778d7f9c580de26490a795"
INSTALLATION_SOURCE_CHECKPOINT = "835b6313a48e5eda8deccae863f3c5ac8c5fde42"
QUALIFICATION_SHA = "77eece9ff93f57cb90afe7f5bb9cf216b39ff82d5427b8c3aaa9a9f9b5687122"
PUBLICATION_RUN_SHA = "23ff4840f99fb103a3cfdf0b035805a1594e1c4e534300ecb8701076af7d8ed0"
REFERENCE_SHA = "8d82326a3f9f7aaea38c9a04454de70905485ab47a489a02ce5ee88d00d81fd4"
REFERENCE = Path("/mnt/dara/cqpl-publication-evaluation/results/20261201T064301422739Z-all-wm7rze1g")
NATIVE_STAGES = {"representative": 2, "remaining": 12, "standalone": 2, "rusty-ffichecker-native": 19}


def reference(path, digest):
    return {"path": str(path), "manifest_sha256": digest}


def member(root, files, relative):
    return publication.member(root, files, relative)


def scientific_approval(work, packages, candidates, names, truth):
    path = work / "approvals/safeffi-scientific-approval-v1.json"
    if sha(path) != APPROVAL_SHA:
        raise Blocked("scientific approval digest differs from researcher authorization")
    approval = load(path)
    if (approval["schema"] != "cqpl-safeffi-scientific-approval-v1" or approval["dataset"] != v2.ID
            or approval["status"] != "SCIENTIFIC_ANNOTATIONS_APPROVED_NOT_DATASET_FREEZE"
            or approval["policy"]["id"] != "intended-temporal-patterns-v1"
            or approval["candidate_manifest_sha256_reported"] != sha(v2.DIRECTORY / "SHA256SUMS")
            or approval["review_archive_sha256"] != sha(work / "safeffi-oracle-review.tar.gz")):
        raise Blocked("scientific approval identifies different candidate or review inputs")
    cited = {
        str(cqpl.ORACLE.relative_to(ROOT)): cqpl.ORACLE,
        **{str((v2.DIRECTORY / name).relative_to(ROOT)): v2.DIRECTORY / name for name in (
            "APPROVED_ANNOTATIONS.csv", "PROPOSED_ANNOTATIONS.csv", "ORACLE_210_CANDIDATE.csv",
            "TARGETS.txt", "review/SAFEFFI_CANDIDATES.tsv", "review/SOURCE_FILES_SHA256.tsv")},
        "packages/safeffi-targets.json": packages / "safeffi-targets.json",
    }
    if approval["source_file_sha256"] != {key: sha(file) for key, file in cited.items()}:
        raise Blocked("scientific approval source, oracle or revised Cargo configuration differs")
    expected = {name: row for name, row in candidates.items() if row["source_dataset"] == "SafeFFI"}
    configs = load(packages / "safeffi-targets.json")
    if set(approval["decisions"]) != configs.keys() or configs.keys() != expected.keys():
        raise Blocked("scientific approval must cover every SafeFFI configuration exactly once")
    for name, row in expected.items():
        decision = approval["decisions"][name]
        config = configs[name]
        if (decision["scientific_status"] != "RESEARCHER_APPROVED"
                or decision["confirmed_counts"] != {prop: int(row[col]) for prop, col in COUNT_FOR.items()}
                or decision["confirmed_family"] != row["family"]
                or decision["confirmed_family"] != config["benchmark_family"]
                or any(decision[key] != config[key] for key in ("source_set_sha256", "packaging_sha256",
                    "lockfile_sha256", "cargo_target_kind", "cargo_target_name", "cargo_features"))):
            raise Blocked(f"scientific approval differs from the versioned candidate: {name}")
    counts = {"projects": len(names), "primary_cells": len(truth), "positive_cells": sum(truth.values()),
              "negative_cells": len(truth) - sum(truth.values()), "safeffi_projects": len(expected),
              "safeffi_positive_by_property": {p: sum(truth[n, p] for n in expected) for p in COUNT_FOR}}
    if approval["counts"] != counts:
        raise Blocked("scientific approval counts differ from the candidate oracle")
    return {"path": str(path), "sha256": APPROVAL_SHA, "policy": approval["policy"]["id"], "counts": counts}


def analyzer_source_receipt(prefix, *, checkpoint=None):
    paths = (git("ls-tree", "-r", "--name-only", "-z", checkpoint, "--", *trait.ANALYZER_BUILD_INPUTS)
             if checkpoint else git("ls-files", "-z", "--", *trait.ANALYZER_BUILD_INPUTS))
    expected = set(paths.decode().split("\0")) - {""}
    sources = {}
    for line in (prefix / "share/cqpl/configuration.txt").read_text().splitlines():
        digest, _, name = line.partition("  ")
        if name in expected:
            if name in sources or not re.fullmatch(r"[a-f0-9]{64}", digest):
                raise Blocked(f"invalid or ambiguous installation source receipt: {name}")
            sources[name] = digest
    if not expected or sources.keys() != expected:
        raise Blocked("installation receipt is missing analyzer source digests")
    if checkpoint:
        for name, digest in sources.items():
            if hashlib.sha256(git("show", f"{checkpoint}:{name}")).hexdigest() != digest:
                raise Blocked(f"historical installation source differs from its checkpoint: {name}")
    return sources


def installation(work, *, historical=False):
    prefix = work / "assessment-restored-v1/install"
    if historical:
        files = trait.installation_files(prefix, current_source=False)
        installed = {"prefix_manifest_sha256": sha(prefix / "share/cqpl/SHA256SUMS"),
                     "crema_sha256": files["libexec/crema"], "checker_sha256": files["bin/cqpl_checker"]}
    else:
        installed = publication.live_installation(prefix)
    if installed["prefix_manifest_sha256"] != INSTALLATION_SHA:
        raise Blocked("extension-v2 requires the qualified assessment-restored-v1 installation")
    if historical:
        analyzer_source_receipt(prefix, checkpoint=INSTALLATION_SOURCE_CHECKPOINT)
    return prefix, installed


def qualifications(work, installed, frozen):
    root = work / "assessment-restored-v1"
    _, digest = cargo.sealed(root / "qualification", {"crema-tests.log", "smoke.log",
                                "svf.log", "svf-equivalence/equivalence.json"}, QUALIFICATION_SHA)
    qual = root / "qualification"
    svf = load(qual / "svf-equivalence/equivalence.json")
    tests = re.findall(r"test result: ok\. (\d+) passed; 0 failed", (qual / "crema-tests.log").read_text())
    if (not tests or sum(map(int, tests)) < 1
            or not any(line.startswith("PASS bounded smoke ") for line in (qual / "smoke.log").read_text().splitlines())
            or len(svf["operational"]) != 37 or len(svf["case_status"]) != 12
            or any(svf["case_status"].values())
            or not all(row["match"] and row["actual"] == row["expected"] for row in svf["operational"])):
        raise Blocked("native tool qualification does not establish the recorded smoke and SVF checks")
    fixture = root / "fixtures"
    _, fixture_digest = cargo.sealed(fixture, {"inputs.json", "validation.json"})
    inputs = load(fixture / "inputs.json")
    result = load(fixture / "validation.json")
    identity = inputs["identity"]
    require_fields(identity, {**installed, **frozen}, "qualified fixture installation")
    if (result["identity"] != identity or result["complete"] is not True or result["problems"]
            or set(result["records"]) != set(trait.FIXTURE_NAMES)
            or any(record["status"] != "COMPATIBLE" or record["queries"] != dict.fromkeys(cqpl.QUERIES, "OK")
                   for record in result["records"].values())):
        raise Blocked("qualified installation fixture receipt is incomplete")
    return reference(qual, digest), reference(fixture, fixture_digest), identity


def require_fields(actual, expected, label):
    if any(actual.get(key) != value for key, value in expected.items()):
        raise Blocked(f"{label} identifies different inputs")


def publication_binding(work, installed):
    inputs = cargo.publication_inputs()
    _, _, _, historical = publication.publication_reference(REFERENCE, inputs, REFERENCE_SHA)
    root = work / "assessment-restored-v1/publication-175"
    run = Path((root / "result-directory.txt").read_text().strip()).resolve()
    if not run.is_relative_to(root / "workspace/results"):
        raise Blocked("publication regression pointer is outside its qualified workspace")
    files, manifest, provenance, reported = publication.publication_reference(run, inputs, PUBLICATION_RUN_SHA)
    if (reported["libexec/crema"] != installed["crema_sha256"]
            or reported["bin/cqpl_checker"] != installed["checker_sha256"]
            or historical["libexec/crema"] == reported["libexec/crema"]):
        raise Blocked("publication regression analyzer identity differs")
    expected_names = set(inputs["lockfiles"])
    execution = load(member(run, files, "execution-plan.json"))
    if (set(execution["rq1"]) != expected_names or set(execution["shared_cqpl_targets"]) != expected_names
            or len(execution["rq1"]) != len(expected_names) or execution["repetitions"] != 1
            or execution["rq3"] or provenance["timing"]["protocol"] != TIMING_PROTOCOL):
        raise Blocked("publication regression has a different native cohort or protocol")
    rows = load(run / "raw/rq1/records.json")["queries"]
    index = publication.query_index(rows, expected_names)
    for name in expected_names:
        slot = f"raw/cqpl-benchmark/rep-001/{publication.evidence_path(name)}"
        attempt = load(member(run, files, slot + "/attempt.json"))
        for (_, query), row in publication.attempt_rows(run, files, slot, name, attempt["queries"],
                                                        attempt["timing"], inputs).items():
            original = index[name, query]
            if (row["execution_status"] != "OK" or not attempt["timing"]["complete"]
                    or any(original[key] != row[key] for key in trait.QUERY_FIELDS)):
                raise Blocked(f"publication regression has incomplete native evidence for {name}/{query}")
    seed = work / "projected-store-sound-v1/publication-cargo-seed-v1"
    preflight = seed.with_name("publication-cargo-preflight-v1")
    binding, env = cargo.evaluation_binding(seed, preflight, inputs, expected_names, REFERENCE_SHA)
    return {"regression": reference(run, manifest), "historical_manifest_sha256": REFERENCE_SHA,
            "seed": str(seed), "preflight": str(preflight), "cargo": binding}, env


def native_inventory(candidates, configs):
    safe = set(configs)
    # The reviewed generator has a shared systematic source group. Standalone
    # targets instead have independently reviewed upstream paths.
    standalone = {name for name in safe if "safeffi-systematic-tests" not in configs[name]["upstream_path"]}
    representative = set(trait.REPRESENTATIVES)
    groups = {"representative": representative, "remaining": safe - standalone - representative,
              "standalone": standalone, "rusty-ffichecker-native": candidates.keys() - safe}
    if {stage: len(names) for stage, names in groups.items()} != NATIVE_STAGES:
        raise Blocked("qualified native cohort does not match the reviewed 2/12/2/19 inventory")
    return groups


def validate_stage_inventory(stage, inputs, result, names, identity, revision):
    for receipt in (inputs, result):
        require_fields(receipt, {"identity": identity, "lock_revision": revision}, stage)
    requested = result["requested_targets"]
    if (len(requested) != len(names) or set(requested) != names or set(result["records"]) != names
            or ("requested_targets" in inputs and inputs["requested_targets"] != requested)
            or result["stage"] != stage):
        raise Blocked(f"missing, duplicate or unexpected native targets at {stage}")


def package_files(packages, name, role, sources, changes):
    expected = dict(sources[name]["packages"][role]["sha256"])
    lock = changes.get(name, {}).get(role)
    if lock:
        if expected["Cargo.lock"] != lock["before_sha256"]:
            raise Blocked(f"lock revision does not start from the verified {role}/{name} package")
        expected["Cargo.lock"] = lock["after_sha256"]
    path = packages / role / name
    if locks.inventory(path) != expected:
        raise Blocked(f"effective package bytes differ: {role}/{name}")
    return expected


def native_attempt(path, files, stage, name, record, packages, sources, changes, configs, installed_home, frozen):
    slot = f"raw/compatibility/{publication.evidence_path(name)}"
    analysis = slot + "/analysis"
    expected_package = package_files(packages, name, "native", sources, changes)
    configuration = configs.get(name)
    status_fields = ("status", "exit_code")
    for key in ("fetch", "build"):
        saved = load(member(path, files, f"{slot}/build/{key}.status.json"))
        if any(saved[field] != record[key][field] for field in status_fields) or saved["status"] != "OK" or saved["exit_code"] != 0:
            raise Blocked(f"native {key} evidence failed or differs for {name}")
    fetch = load(member(path, files, slot + "/build/fetch.command.json"))["argv"]
    build = load(member(path, files, slot + "/build/build.command.json"))["argv"]
    if (fetch != [*locks.NATIVE_CARGO, "fetch", "--locked", "--offline", "--target", locks.TRIPLE]
            or build != [*locks.NATIVE_CARGO, "build", "--locked", "--offline", *v2.cargo_build_args(configuration)]):
        raise Blocked(f"native diagnostic Cargo configuration differs: {name}")

    attempt = load(member(path, files, f"{analysis}/attempt.json"))
    timing = attempt["timing"]
    index = publication.attempt_rows(path, files, analysis, name, attempt["queries"], timing, frozen)
    producer = timing["producer"]
    if (record["status"] != "COMPATIBLE" or record["build_source_unchanged"] is not True
            or record["producer"] != producer or producer["status"] != "OK" or producer["exit_code"] != 0
            or not timing["complete"] or record["queries"] != dict.fromkeys(cqpl.QUERIES, "OK")
            or any(row["execution_status"] != "OK" for row in index.values())):
        raise Blocked(f"native compatibility is incomplete: {name}")

    argv = load(member(path, files, analysis + "/producer.command.json"))["argv"]
    binary = Path(argv[0])
    flags = load(cqpl.PROFILE)["crema_flags"]
    if sources[name]["origin"] == "RUSTY":
        flags[flags.index("--analysis-mode") + 1] = "library"
        flags += ["--api-root", "main"]
    if configuration:
        flags += ["--cargo-kind", configuration["cargo_target_kind"], "--cargo-target",
                  configuration["cargo_target_name"], "--no-default-features"]
        if configuration["cargo_features"]:
            flags += ["--features", ",".join(configuration["cargo_features"])]
    output_flags = argv[2 + len(flags):]
    if (binary.name != "crema" or binary.parent.name != "bin" or binary.parent.parent.name != "install"
            or not binary.is_relative_to(installed_home)
            or not Path(argv[1]).as_posix().endswith("/tests_and_target_repos/" + name)
            or argv[2:2 + len(flags)] != flags or len(output_flags) != 2 * len(cqpl.RQ3_OUTPUTS)
            or dict(zip(output_flags[::2], map(lambda p: Path(p).name, output_flags[1::2]))) !=
               {flag: Path(filename).name for flag, filename in cqpl.RQ3_OUTPUTS.items()}):
        raise Blocked(f"producer invocation differs from the qualified configuration: {name}")
    for query, (query_path, _) in cqpl.QUERIES.items():
        checked = load(member(path, files, f"{analysis}/{query}.command.json"))["argv"]
        if (Path(checked[0]) != binary.with_name("cqpl_checker") or checked[1] not in argv
                or Path(checked[1]).name != "graph.json" or not Path(checked[2]).as_posix().endswith("/" + str(query_path))):
            raise Blocked(f"query invocation differs from the qualified configuration: {name}/{query}")
    if not set(record["model"]["artifact_sha256"]) <= {
            file.removeprefix(analysis + "/") for file in files if file.startswith(analysis + "/")}:
        raise Blocked(f"incomplete model artifact seal: {name}")
    model = extension_compatibility.model_receipt(path / analysis, configuration)
    graph = load(path / analysis / "graph.json")
    trait.graph_endpoints(graph)
    plan = load(path / analysis / "cargo-plan.json")
    src = Path(plan["selected_target"]["src_path"]).relative_to(plan["package_root"]).as_posix()
    manifest = (packages / "native" / name / "Cargo.toml").read_text()
    package_table = manifest.split("[package]", 1)[-1].split("\n[", 1)[0]
    package_names = re.findall(r'(?m)^name\s*=\s*"([^"]+)"$', package_table)
    if (not model["valid"] or model != record["model"] or src not in expected_package
            or package_names != [plan["package_name"]] or plan["analysis_roots"] != ["main"]
            or plan["cargo_version"] != cargo.CARGO_VERSION or plan["rustup_toolchain_env"] != cargo.TOOLCHAIN
            or f"commit-hash: {cargo.RUSTC_COMMIT}" not in plan["rustc_version_verbose"]
            or not set(load(cqpl.PROFILE)["required_capabilities"]) <= set(graph["capabilities"])
            or (not configuration and (plan["requested_features"] or plan["no_default_features"]
                or plan["all_features"] or plan["selected_target"]["kind"] != ("lib" if sources[name]["origin"] == "RUSTY" else "bin")))):
        raise Blocked(f"native model, source target or compiler identity differs: {name}")

    integrity_path = f"{analysis}/source-integrity.json"
    if configuration:
        integrity = load(member(path, files, integrity_path))
        if (integrity["before"] != expected_package or integrity["after"] != expected_package
                or integrity["changed"] or not integrity["tree_before"]
                or integrity["tree_before"] != integrity["tree_after"]):
            raise Blocked(f"SafeFFI source inventory changed: {name}")
        integrity_basis = "sealed-source-inventory-and-tree-guard"
    else:
        # execute_attempt always checks the producer's before/after source hash;
        # only configured packages export the per-file receipt. Its INPUT_CHANGED
        # status would prevent successful queries. Do not invent the two hashes.
        integrity_basis = "sealed-success-after-unconditional-producer-tree-guard"
    has_c = configuration["expects_c_body"] if configuration else any(p.endswith(".c") for p in expected_package)
    ffi_status = ("REPRESENTED_C_REACHABLE" if has_c else
                  "CONFIGURED_PURE_RUST" if configuration else "NO_LOCAL_C_SOURCE")
    if record["ffi_status"] != ffi_status or bool(model["reachable_c_nodes"]) != has_c:
        raise Blocked(f"native C-body coverage differs from actual package configuration: {name}")
    external = []
    if name.startswith("a-code_c_ffi_bodyless_gate/") and not has_c:
        ffi = load(member(path, files, f"{analysis}/ffi_functions.json"))["ffi_functions"]
        icfg = load(member(path, files, f"{analysis}/global_icfg.json"))
        active = reachable({node["id"]: node for node in graph["nodes"]}, [graph["entry"]])
        for node, entry in icfg["ordered_nodes"]:
            if node not in active or entry["node_type"] != "Mir":
                continue
            call = entry["node_data"].get("terminator") or {}
            if call.get("kind") == "Call" and (call["function_called"] in ffi or call.get("instance_dispatch_external")):
                external.append(call["function_called"])
        if not external:
            raise Blocked(f"missing bodyless external-call provenance: {name}")
        ffi_status = "BODYLESS_EXTERNAL_CALL_NO_LOCAL_C_REQUIRED"
    return {"status": "COMPATIBLE", "method": "verified-qualified-native", "ffi_status": ffi_status,
            "bodyless_external_calls": sorted(set(external)),
            "source_integrity": integrity_basis, "package": expected_package,
            "stage": stage, "attempt": {"path": str(path / analysis / "attempt.json"),
                                       "sha256": files[f"{analysis}/attempt.json"]}}


def qualified_native(work, packages, revision, sources, changes, native_home, prepared_sha, *, historical=False):
    root = work / "assessment-restored-v1"
    prefix, installed = installation(work, historical=historical)
    frozen = trait.frozen_inputs()
    _, candidates, names, truth, _ = v2.metadata()
    approval = scientific_approval(work, packages, candidates, names, truth)
    qualification, fixtures, identity = qualifications(work, installed, frozen)
    require_fields(identity, {"validation_sha256": sha(Path(trait.__file__)),
                              "native_cargo_preparation_sha256": prepared_sha}, "qualification evaluator and native cache")
    publication_evidence, _ = publication_binding(work, installed)
    configs = load(packages / "safeffi-targets.json")
    groups = native_inventory(candidates, configs)
    stages, records, native_locks = {}, {}, {}
    for stage, selected in groups.items():
        path = root / stage
        files, manifest = cargo.sealed(path, {"inputs.json", "validation.json"}, exact=True)
        inputs, result = (load(path / name) for name in ("inputs.json", "validation.json"))
        validate_stage_inventory(stage, inputs, result, selected, identity, revision)
        if stage == "standalone":
            require_fields(inputs, {"configurations": {n: configs[n] for n in selected},
                                    "previous_receipt_sha256": stages["remaining"]["manifest_sha256"]}, stage)
        if stage in ("standalone", "rusty-ffichecker-native"):
            require_fields(inputs, {"compatibility_source_sha256": sha(Path(extension_compatibility.__file__))}, stage)
        if stage == "rusty-ffichecker-native":
            require_fields(inputs, {"previous_receipts": {name: ref["manifest_sha256"]
                                                          for name, ref in stages.items()}}, stage)
            expected_problems = {name: (["FFI coverage review required"] if name.startswith(
                "a-code_c_ffi_bodyless_gate/") else []) + ["Missing source integrity receipt"] for name in selected}
            if (result["complete"] is not False or result["problems"] != expected_problems
                    or set(inputs["native_cache_receipts"]) != selected):
                raise Blocked("STEP 15A reports problems beyond the audited wrapper checks")
        elif result["complete"] is not True or result["problems"]:
            raise Blocked(f"incomplete qualified native phase: {stage}")
        for name, record in result["records"].items():
            records[name] = native_attempt(path, files, stage, name, record, packages, sources, changes,
                                           configs, root, frozen)
            native_locks[name] = deps.dependencies(packages / "native" / name / "Cargo.lock")
            if stage == "rusty-ffichecker-native" and inputs["native_cache_receipts"][name] != deps.verify_crates(
                    native_home, native_locks[name], require_all=True):
                raise Blocked(f"native preparation registry differs from STEP 15A: {name}")
        stages[stage] = reference(path, manifest)
    cargo.registry_inputs(native_home, cargo.locked_packages({"lockfiles": native_locks}))
    return {"installation": {"prefix": str(prefix), **installed}, "inputs": frozen, "approval": approval,
            "qualification": qualification, "fixtures": fixtures, "publication": publication_evidence,
            "stages": stages, "lock_revision": revision, "native": records,
            "step_15a_original_problems": expected_problems}
