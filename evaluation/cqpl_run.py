"""Installed CQPL adapter for the RQ1 corpus and the frozen RQ3 snapshots."""
import hashlib
import os
import re
import shlex
import shutil
import tarfile
from pathlib import Path
from time import perf_counter_ns

from evaluation.run_io import ROOT, FROZEN, Blocked, TIMING_PROTOCOL, command, git, load, member, save, sha
from evaluation.rq1.scripts.protocol import GROUPS, QUERIES, detection, source_tree_sha, target_capabilities

PROFILE = ROOT / "cqpl/analysis_profiles/full_memory_safety_v1.json"
ORACLE = ROOT / "evaluation/oracles/RQ1_ORACLE_175.csv"
CAPABILITIES = ROOT / "evaluation/config/A3_TARGET_CAPABILITIES.tsv"
ENTRY = ROOT / "cqpl/regression/reference/entry_overrides.json"
TARGETS = ROOT / "evaluation/config/TARGET_ANALYSIS_CONFIG.tsv"
MANIFEST = ROOT / "cqpl/evaluation_manifests/full_memory_safety_v1/dataset_targets_196.txt"
RQ3_INPUTS = ROOT / "evaluation/rq3/inputs.json"
RQ3_OUTPUTS = {"--annotated-icfg-out": "graph.json", "--allocation-identity-out": "identity.json",
               "--analysis-out-dir": "analysis", "--semantic-coverage-out": "coverage.json",
               "--cargo-plan-out": "cargo-plan.json"}


def rq1_targets():
    names = [line for line in MANIFEST.read_text().splitlines() if line.startswith(tuple(GROUPS))]
    if len(set(names)) != 175 or len(names) != 175 or any(sum(n.startswith(k) for n in names) != v for k, v in GROUPS.items()):
        raise Blocked("RQ1 target manifest differs from the frozen 175-project cohort")
    return names


def pilot_targets(names, count):
    return sorted(names, key=lambda name: (hashlib.sha256(name.encode()).hexdigest(), name))[:count] if count else list(names)


def validate_corpus(names):
    reference = load(FROZEN / "rq1/campaign/PROVENANCE.json")["target_source_tree_sha256"]
    if set(reference) != set(names):
        raise Blocked("subject manifest and frozen source digests disagree")
    for name in names:
        if source_tree_sha(ROOT / "tests_and_target_repos" / name) != reference[name]:
            raise Blocked(f"benchmark source drift: {name}")
    return reference


def rq1_prepare(name, work, output, executable, staged=None):
    subject = work / "checkout" / "tests_and_target_repos" / name
    candidate = staged / "native" / name if staged else None
    original = candidate if candidate and candidate.is_dir() else ROOT / "tests_and_target_repos" / name
    shutil.copytree(original, subject, ignore=shutil.ignore_patterns("target", ".git"))
    # Four predeclared build scripts include this fixture using a repository-relative path.
    shared = Path("cqpl/fixtures/ene1_external_library")
    shutil.copytree(ROOT / shared, work / "checkout" / shared)
    profile = load(PROFILE)
    flags = profile["crema_flags"]
    if candidate == original and (staged / "original" / name / "rs.rs").is_file():
        # The verified historical RUSTY package is a library with a Rust function main.
        flags[flags.index("--analysis-mode") + 1] = "library"
        flags += ["--api-root", "main"]
    from evaluation.safeffi_inputs import config_for
    configured = config_for(staged, name)
    if configured:
        flags += ["--cargo-kind", configured["cargo_target_kind"], "--cargo-target",
                  configured["cargo_target_name"], "--no-default-features"]
        if configured["cargo_features"]:
            flags += ["--features", ",".join(configured["cargo_features"])]
    argv = [executable, subject, *flags]
    entry = load(ENTRY).get(name)
    if entry:
        argv += ["--entry", entry]
    for line in TARGETS.read_text().splitlines():
        if line and not line.lstrip().startswith("#"):
            target, selection, _ = line.split("\t", 2)
            if target == name and selection != "-":
                argv += ["--cargo-target", selection]
    if "a3_bodyless_enum_constructor_callback_v1" in target_capabilities(CAPABILITIES).get(name, ()):
        argv += ["--a3-bodyless-enum-constructor-callback-v1"]
    for flag, path in RQ3_OUTPUTS.items():
        argv += [flag, output / path]
    return subject, argv


def safe_relative(name):
    path = Path(name)
    if path.is_absolute() or ".." in path.parts or not path.parts:
        raise Blocked(f"invalid frozen relative path: {name}")
    return path


def rq3_prepare(project, archive, work, output, executable):
    subject = work / "subject"
    with tarfile.open(archive, "r:gz") as source:
        for name, expected in project["snapshot_files_sha256"].items():
            data = member(source, project["source_archive_member_prefix"] + name)
            if hashlib.sha256(data).hexdigest() != expected:
                raise Blocked(f"RQ3 source checksum mismatch: {project['project']}/{name}")
            path = subject / safe_relative(name)
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_bytes(data)
        raw = member(source, project["crema_command_archive_member"])
        if hashlib.sha256(raw).hexdigest() != project["crema_command_sha256"]:
            raise Blocked(f"RQ3 command checksum mismatch: {project['project']}")
        argv = shlex.split(raw.decode())
    if len(project["query_entries"].values()) != 5 or len(set(project["query_entries"].values())) != 1:
        raise Blocked(f"unrecognized RQ3 entry protocol: {project['project']}")
    argv[:2] = [executable, subject]
    for flag, path in RQ3_OUTPUTS.items():
        argv[argv.index(flag) + 1] = output / path
    return subject, argv


def execution_env(work, cargo_home=None, *, base_env=None):
    tmp = work / "tmp"
    tmp.mkdir(parents=True)
    env = dict(os.environ if base_env is None else base_env,
               CREMA_SCRATCH_DIR=str(work / "private"), TMPDIR=str(tmp),
               CARGO_NET_OFFLINE="true", CARGO_INCREMENTAL="0", CARGO_BUILD_JOBS="2")
    env.pop("CARGO_TARGET_DIR", None)
    if cargo_home:
        env["CARGO_HOME"] = str(cargo_home)
    env["RUSTUP_TOOLCHAIN"] = "nightly-2024-11-21"
    return env


def evaluate_query(name, number, query_id, query, primary, graph, graph_sha, graph_entry,
                   producer, entry, output, work, prefix, env, timeout, apply_detection):
    record = {"target_id": name, "query_id": query_id, "primary": primary, "repetition": number,
              "query_sha256": sha(query), "artifact_sha256": graph_sha, "execution_status": "PRODUCER_" + producer["status"],
              "result": None, "subresult": None, "direction": None, "strength": None, "finding_count": None,
              "operational_detection": None, "detection_reason": None, "elapsed_ns": None, "exit_code": None}
    if producer["status"] == "OK":
        explanation = output / f"{query_id}.explain.json"
        stage = command([prefix / "bin/cqpl_checker", graph, query, *entry, "--json",
                         "--explain-json", explanation, "--explain-max-witnesses", "128"],
                        output, query_id, work, env, timeout)
        record.update(execution_status=stage["status"], elapsed_ns=stage["elapsed_ns"], exit_code=stage["exit_code"])
        if stage["status"] == "OK":
            try:
                result, explain = load(output / f"{query_id}.stdout"), load(explanation)
                findings = explain.get("supporting_findings", [])
                expected_entry = entry[1] if entry else graph_entry
                if (explain["schema"] != "cqpl_explanation_v1" or result["entry"] != expected_entry
                        or explain["entry"] != expected_entry or explain["result"] != result["result"]
                        or result["assessment"] != explain["assessment"]
                        or not isinstance(findings, list) or any(not isinstance(f, dict) for f in findings)
                        or result["result"] not in ("tt", "ff", "unk")):
                    raise ValueError("invalid CQPL explanation or result")
                assessment = result["assessment"]
                record.update(result=result["result"], subresult=assessment["subresult"], direction=assessment.get("direction"),
                              strength=assessment.get("strength"), finding_count=len(findings))
                if apply_detection:
                    record["operational_detection"], record["detection_reason"] = detection(
                        record["result"], record["subresult"], len(findings))
            except (OSError, ValueError, KeyError, TypeError, AttributeError) as error:
                record.update(execution_status="INVALID_QUERY_RECORD", detail=str(error))
    return record


def analysis_timing(name, number, producer, records, preparation_ns, subject_build=None):
    """Sum disjoint subprocess receipts; compilation within CREMA is charged once."""
    timing = {"target_id": name, "repetition": number, "timing_protocol": TIMING_PROTOCOL,
              "producer": producer, "subject_build": subject_build, "input_preparation_ns": preparation_ns}
    for label, scope in (("primary", [r for r in records if r["primary"]]), ("complete", records)):
        stages = [producer["elapsed_ns"], *(r["elapsed_ns"] for r in scope)]
        timing[f"{label}_elapsed_ns"] = sum(n for n in stages if n is not None) if any(
            n is not None for n in stages) else None
        timing["primary_complete" if label == "primary" else "complete"] = (
            bool(scope) and producer["status"] == "OK" and all(
                r["execution_status"] == "OK" and r["elapsed_ns"] is not None for r in scope))
    return timing


def execute_attempt(name, number, output, work, prefix, timeout, project=None, archive=None,
                    cargo_home=None, staged=None, *, base_env=None):
    output.mkdir(parents=True)
    env = execution_env(work, cargo_home, base_env=base_env)
    required = load(PROFILE)["required_capabilities"] if project is None else []
    profile = load(RQ3_INPUTS) if project else None
    queries = ({q: (p, q != "DF_FULL") for q, p in profile["query_paths"].items()} if project else QUERIES)
    start = perf_counter_ns()
    if project:
        subject, argv = rq3_prepare(project, archive, work, output, prefix / "bin/crema")
    else:
        subject, argv = rq1_prepare(name, work, output, prefix / "bin/crema", staged)
    preparation_ns = perf_counter_ns() - start
    from evaluation.safeffi_inputs import config_for, configured_plan_matches
    configured = config_for(staged, name) if project is None else None
    if configured:
        from evaluation.safeffi_locks import inventory, changed
        files_before = inventory(subject)
    source_before = source_tree_sha(subject)
    producer = command(argv, output, "producer", work, env, timeout)
    source_after = source_tree_sha(subject)
    if configured:
        files_after = inventory(subject)
        save(output / "source-integrity.json", {"tree_before": source_before, "tree_after": source_after,
                                                "before": files_before, "after": files_after,
                                                "changed": changed(files_before, files_after)})
    if source_after != source_before:
        producer.update(status="INPUT_CHANGED", detail="subject files changed outside target trees")
    records = []
    graph = output / "graph.json"
    graph_sha = sha(graph) if graph.is_file() else None
    graph_entry = None
    if producer["status"] == "OK":
        try:
            model = load(graph)
            graph_entry = model["entry"]
            if not isinstance(graph_entry, str) or not graph_entry or not set(required) <= set(model["capabilities"]):
                raise ValueError("missing exported entry or required analysis capabilities")
            if configured and not configured_plan_matches(configured, load(output / "cargo-plan.json")):
                raise ValueError("exported Cargo target or feature closure differs from SafeFFI configuration")
        except (OSError, ValueError, KeyError, TypeError) as error:
            producer.update(status="INVALID_MODEL", detail=str(error))
    for query_id, (relative, primary) in sorted(queries.items(), key=lambda item: not item[1][1]):
        query = ROOT / relative
        # All 45 historical RQ3 query entries equal their producer-selected entry.
        # Preserve the selected root via the frozen CREMA flags, allowing the new
        # export to carry its own contextual node ID after relocation.
        entry = []
        record = evaluate_query(name, number, query_id, query, primary, graph, graph_sha, graph_entry,
                                producer, entry, output, work, prefix, env, timeout, project is None)
        records.append(record)
    timing = analysis_timing(name, number, producer, records, preparation_ns)
    save(output / "attempt.json", {"queries": records, "timing": timing})
    # Preserve private analysis evidence, while leaving compiler/build caches in scratch.
    if (work / "private").is_dir():
        for private in (work / "private").iterdir():
            for name_to_copy in ("ffi_functions.json", "global_icfg.json", "target/crema-svf"):
                source = private / name_to_copy
                if source.is_file():
                    shutil.copy2(source, output / source.name)
                elif source.is_dir():
                    shutil.copytree(source, output / "svf")
    return records, timing
