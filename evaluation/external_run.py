"""External RUSTY author cases and qualitative paired diagnostics."""
import hashlib
import json
import os
import re
import shutil
import sys
import zipfile
from pathlib import Path
from time import perf_counter_ns

from evaluation.baselines_run import historical_package, replace
from evaluation.cqpl_run import PROFILE, RQ3_OUTPUTS, analysis_timing, evaluate_query, execution_env, pilot_targets
from evaluation.rq1.scripts.protocol import QUERIES, source_tree_sha
from evaluation.reporting import PROPERTIES, binary, external_annotations
from evaluation.run_io import ROOT, FROZEN, Blocked, command, load, rows, save, sha, unique

EXTERNAL = ROOT / "evaluation/rq2/rusty-external"
MANIFEST = EXTERNAL / "metadata/RUSTY_MICROBENCH_MANIFEST.tsv"
C_CASES = {"df-04", "uaf-02"}
HARNESS = 'include!("rs.rs");\nextern "C" { fn foo(); }\npub fn main() { unsafe { foo(); } }\n'


def checked_sources(path):
    expected = load(FROZEN / "SOURCES.json")["rusty_upstream_sha256"]
    if not path or not path.is_file() or sha(path) != expected:
        raise Blocked("external RUSTY replay requires --rusty-upstream with the original DOI ZIP")
    cases = unique(rows(MANIFEST), lambda row: row["case_id"])
    if len(cases) != 12:
        raise Blocked("external RUSTY cohort differs")
    sources = {}
    with zipfile.ZipFile(path) as archive:
        for case, entry in cases.items():
            sources[case] = {}
            for lang, name in (("rust", "rs.rs"), ("c", "c.c")):
                archive_name = f"rusty-master/tests/{case}/{name}"
                data = archive.read(archive_name)
                if (archive.namelist().count(archive_name) != 1 or entry[f"{lang}_path"] != archive_name
                        or hashlib.sha256(data).hexdigest() != entry[f"{lang}_sha256"]):
                    raise Blocked(f"external RUSTY source mismatch: {case}/{name}")
                sources[case][f"src/{name}"] = data
    return sources


def prepare(case, work, source):
    subject = work / case
    (subject / "src").mkdir(parents=True)
    for name, raw in source.items():
        (subject / name).write_bytes(raw)
    for name in ("Cargo.toml", "Cargo.lock", "build.rs"):
        shutil.copy2(EXTERNAL / "build_inputs" / case / name, subject / name)
    if case in C_CASES:
        path = subject / "Cargo.toml"
        contents = path.read_text()
        if contents.count('path = "src/rs.rs"') != 1:
            raise Blocked(f"unexpected C-root harness manifest: {case}")
        path.write_text(contents.replace('path = "src/rs.rs"', 'path = "src/harness.rs"', 1))
        (subject / "src/harness.rs").write_text(HARNESS)
    reference = {}
    for item in load(FROZEN / "rq2/rusty-external/paired/cqpl/INPUT_SHA256SUMS.json"):
        if item["case_id"] == case:
            relative = item["path"].split(f"/subjects/{case}/", 1)[1]
            reference[relative] = item["sha256"]
    actual = {p.relative_to(subject).as_posix(): sha(p) for p in subject.rglob("*") if p.is_file()}
    if actual != reference:
        raise Blocked(f"external RUSTY prepared inputs differ: {case}")
    return subject


def reachable(nodes, starts):
    seen, pending = set(), list(starts)
    while pending:
        node = pending.pop()
        if node not in seen:
            seen.add(node)
            pending.extend(nodes[node]["successors"])
    return seen


def graph_audit(case, out, subject, profile):
    graph = load(out / "graph.json")
    plan = load(out / "cargo-plan.json")
    manifest = load(out / "analysis/analysis_manifest.json")
    selected = subject / "src" / ("harness.rs" if case in C_CASES else "rs.rs")
    if (plan["analysis_mode"] != "library" or plan["analysis_roots"] != ["main"]
            or plan["selected_target"]["kind"] != "lib"
            or Path(plan["selected_target"]["src_path"]).resolve() != selected.resolve()
            or manifest["analysis_status"] != "complete" or manifest["cqpl_export_complete_roots"] != 1
            or manifest["artifacts"][0]["selected_entry"] != graph["entry"]
            or not set(profile["required_capabilities"]) <= set(graph["capabilities"])
            or not (out / "identity.json").is_file()):
        raise ValueError("external RUSTY producer contract mismatch")
    nodes = unique(graph["nodes"], lambda node: node["id"])
    seen = reachable(nodes, [graph["entry"]])
    c_nodes = {n for n in seen if (nodes[n].get("source_provenance") or {}).get("language") == "c"}
    if not c_nodes:
        raise ValueError("no reachable C nodes")
    audit = {"entry": graph["entry"], "reachable_c_nodes": sorted(c_nodes)}
    if case in C_CASES:
        rust = {n for n in seen if (nodes[n].get("source_provenance") or {}).get("language") == "rust"
                and any(re.search(r"(^|[/\\ ])rs\.rs:", anchor.get("raw_span") or "")
                        for anchor in nodes[n]["source_provenance"].get("anchors", []))}
        after_c = reachable(nodes, c_nodes) & rust
        audit.update(rust_after_c=sorted(after_c), c_after_rust=sorted(reachable(nodes, after_c) & c_nodes))
        audit["c_root_path_candidate"] = bool(audit["rust_after_c"] and audit["c_after_rust"])
    save(out / "graph-audit.json", audit)
    return audit


def cqpl_external(case, work, out, args, source, repetition):
    work.mkdir(parents=True)
    out.mkdir(parents=True)
    env = execution_env(work, Path(args.cargo_homes["rusty-external"]))
    start = perf_counter_ns()
    subject = prepare(case, work, source)
    preparation_ns = perf_counter_ns() - start
    expected = source_tree_sha(subject)
    save(out / "prepared-inputs.json", {p.relative_to(subject).as_posix(): sha(p)
                                         for p in sorted(subject.rglob("*")) if p.is_file()})
    profile = load(PROFILE)
    flags = profile["crema_flags"].copy()
    flags[flags.index("--analysis-mode") + 1] = "library"
    flags += ["--api-root", "main"]
    build_env = dict(env, CARGO_TARGET_DIR=str(work / "prebuild"))
    build_env.update(CC=os.environ.get("CQPL_CC", "gcc-11"), CXX=os.environ.get("CQPL_CXX", "g++-11"))
    build = command(["rustup", "run", "nightly-2024-11-21", "cargo", "build", "--lib", "--locked", "--offline"],
                    out, "subject-build", subject, build_env, args.timeout)
    if build["status"] != "OK":
        save(out / "analysis-timing.json", analysis_timing(
            case, repetition, {"status": "PREBUILD_" + build["status"], "elapsed_ns": None},
            [], preparation_ns, build))
        return [], [], "PREBUILD_" + build["status"]
    argv = [args.prefix / "bin/crema", subject, *flags]
    for flag, filename in RQ3_OUTPUTS.items():
        argv += [flag, out / filename]
    producer = command(argv, out, "producer", work, env, args.timeout)
    save(out / "producer-timing.json", producer)
    timing_path = out / "analysis-timing.json"
    save(timing_path, analysis_timing(case, repetition, producer, [], preparation_ns, build))
    if source_tree_sha(subject) != expected:
        return [], [], "INPUT_CHANGED"
    if producer["status"] != "OK":
        return [], [], "PRODUCER_" + producer["status"]
    try:
        audit = graph_audit(case, out, subject, profile)
    except (OSError, ValueError, KeyError, TypeError) as error:
        save(out / "graph-audit-error.json", {"error": str(error)})
        return [], [], "INVALID_MODEL"
    if case in C_CASES:
        return [], [], "C_ROOT_REVIEW_REQUIRED" if audit["c_root_path_candidate"] else "C_ROOT_PATH_NOT_ESTABLISHED"
    graph = out / "graph.json"
    model_sha = sha(graph)
    records, diagnostics = [], []
    for query, (relative, primary) in QUERIES.items():
        row = evaluate_query(case, repetition, query, ROOT / relative, primary, graph, model_sha, audit["entry"],
                             producer, [], out, work, args.prefix, env, args.timeout, False)
        records.append(row)
        if row["execution_status"] == "OK":
            for i, finding in enumerate(load(out / f"{query}.explain.json").get("supporting_findings", []), 1):
                diagnostics.append([case, "CQPL", f"{query}/{i}", query, PROPERTIES[query],
                                    finding["summary"], f"cqpl/{case}/{query}.explain.json#supporting_findings/{i-1}"])
    save(timing_path, analysis_timing(case, repetition, producer, records, preparation_ns, build))
    status = "PASS" if all(r["execution_status"] == "OK" for r in records) else "QUERY_INCOMPLETE"
    return records, diagnostics, status


def verify_rusty_adapter_inputs(sources):
    reference = load(FROZEN / "rq2/rusty-external/paired/rusty/INPUT_SHA256SUMS.json")
    templates = {name: sha(EXTERNAL / "comparison" / f"{name}.rusty")
                 for name in ("Cargo.toml", "Cargo.lock", "build.rs")}
    for case, inputs in sources.items():
        expected = {r["relative_path"]: r["sha256"] for r in reference if r["case_id"] == case}
        actual = {**templates, **{name: hashlib.sha256(data).hexdigest() for name, data in inputs.items()}}
        if actual != expected:
            raise Blocked(f"external RUSTY baseline build inputs differ: {case}")


def external_attempt(out, work, args, sources, repetition):
    targets = pilot_targets(sources, args.pilot)
    verify_rusty_adapter_inputs(sources)
    package = historical_package("rusty", work)
    artifact = work / "external"
    shutil.copytree(EXTERNAL / "metadata", artifact / "metadata")
    comparison = artifact / "comparison"
    comparison.mkdir()
    for name in ("Cargo.toml.rusty", "Cargo.lock.rusty", "build.rs.rusty"):
        shutil.copy2(EXTERNAL / "comparison" / name, comparison / name)
    source = (EXTERNAL / "comparison/run_rusty_baseline.py").read_text()
    source = replace(source, "'docker','run','--rm',", "'docker','run','--rm','--pull=never',")
    source = replace(source, "    input_records=[]\n    for c in CASES:",
                     "    cases_to_run=json.loads(os.environ['AE3_TARGETS'])\n    input_records=[]\n    for c in cases_to_run:")
    source = replace(source, "'cases':list(CASES)", "'cases':cases_to_run")
    source = replace(source, "for i,c in enumerate(CASES,1):", "for i,c in enumerate(cases_to_run,1):")
    source = replace(source, "                rc=sp.run(cmd,stdout=log,stderr=sp.STDOUT).returncode",
                     """                launch_ns=time.perf_counter_ns()
                rc=sp.run(cmd,stdout=log,stderr=sp.STDOUT).returncode
                elapsed_ns=time.perf_counter_ns()-launch_ns
            dump(case/'analysis-time.json',{'elapsed_ns':elapsed_ns,'exit_code':rc})""")
    runner = comparison / "run_rusty_baseline.py"
    runner.write_text(source)
    out.mkdir(parents=True)
    (out / "adapter.py").write_text(source)
    baseline = command([sys.executable, runner, "--repository", package.parents[2],
                        "--archive", args.rusty_upstream, "--cache", args.rusty_cache,
                        "--out", out / "rusty"], out, "rusty", work,
                       dict(os.environ, AE3_TARGETS=json.dumps(targets)), None)
    baseline_results = out / "rusty/RESULTS.tsv"
    seen = unique(rows(baseline_results), lambda row: row["case_id"]) if baseline_results.is_file() else {}
    diagnostics, coverage, queries, timings = [], [], [], []
    for case in sorted(targets):
        case_work = work / "cqpl" / case
        records, findings, cqpl_status = cqpl_external(case, case_work, out / "cqpl" / case, args,
                                                       sources[case], repetition)
        queries.extend(records)
        diagnostics.extend(findings)
        status = seen.get(case, {}).get("status", "MISSING_BASELINE_RECORD")
        complete = status == "COMPLETED"
        paired = complete and cqpl_status == "PASS" and all(
            binary(seen[case][f"pred_{p}"]) is not None for p in ("ml", "df", "uaf", "am"))
        coverage.append([case, cqpl_status, cqpl_status == "PASS", status, complete, paired])
        native_timing = load(out / "cqpl" / case / "analysis-timing.json")
        docker_receipt = out / "rusty/cases" / case / "analysis-time.json"
        baseline_timing = load(docker_receipt) if docker_receipt.is_file() else None
        timings.append({"target_id": case, "repetition": repetition, "cqpl_status": cqpl_status,
                        "baseline_status": status, "cqpl": native_timing, "baseline": baseline_timing,
                        "timing_candidate": bool(paired and native_timing["primary_complete"] and baseline_timing),
                        "directly_comparable": False})
        warnings = out / "rusty/cases" / case / "output/warnings.txt"
        if warnings.is_file():
            for i, text in enumerate(warnings.read_text(errors="replace").splitlines(), 1):
                if text.strip():
                    diagnostics.append([case, "RUSTY", str(i), None, None, text, f"{warnings.relative_to(out)}:{i}"])
        # Preserve generated analysis evidence, release only the disposable build tree.
        private = case_work / "private"
        if private.is_dir():
            for run in private.iterdir():
                for name in ("ffi_functions.json", "global_icfg.json"):
                    if (run / name).is_file():
                        shutil.copy2(run / name, out / "cqpl" / case / name)
                native = run / "target/crema-svf"
                if native.is_dir():
                    shutil.copytree(native, out / "cqpl" / case / "svf")
        shutil.rmtree(case_work)
    report = {"annotations": external_annotations(set(targets)), "diagnostics": diagnostics, "coverage": coverage}
    save(out / "external-records.json", {"tables": report, "queries": queries, "baseline_process": baseline})
    completed = baseline["status"] == "OK" and all(
        c[1] in ("PASS", "C_ROOT_REVIEW_REQUIRED", "C_ROOT_PATH_NOT_ESTABLISHED") and c[4] for c in coverage)
    return report, completed, timings
