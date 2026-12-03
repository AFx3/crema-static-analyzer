"""Non-measurement compatibility checks for the approved extension inputs."""
import os
import shutil
from pathlib import Path

from evaluation import baselines_run as baseline, cqpl_run as cqpl, dataset_extension as dataset
from evaluation.external_run import reachable
from evaluation.safeffi_inputs import cargo_build_args, config_for, configured_plan_matches
from evaluation.run_io import ROOT, command, load, save, sha, unique


def file_hashes(directory):
    return {p.relative_to(directory).as_posix(): sha(p) for p in directory.rglob("*") if p.is_file()}


def c_root_evidence(staged, output, args, cargo_home):
    original = staged / "original" / dataset.C_ROOT
    work = staged.parent / "c-root-original-build"
    shutil.copytree(original, work)
    env = cqpl.execution_env(staged.parent / "c-root-environment", cargo_home)
    # This builds the original C executable for a toolchain check. It never runs it.
    build = command(["make"], output, "c-root-original-build", work, env, args.timeout)
    probe_work = staged.parent / "c-root-producer-probe"
    shutil.copytree(original, probe_work)
    flags = load(cqpl.PROFILE)["crema_flags"]
    argv = [args.prefix / "bin/crema", probe_work, *flags]
    for flag, name in cqpl.RQ3_OUTPUTS.items():
        argv.extend((flag, output / name))
    probe = command(argv, output, "c-root-producer-probe", probe_work, env, args.timeout)
    expected_failure = (probe["status"] == "FAILED" and "is not a Cargo manifest root" in
                        (output / "c-root-producer-probe.stderr").read_text(errors="replace"))
    return {
        "target_id": dataset.C_ROOT,
        "status": "UNSUPPORTED_ORIGINAL_C_ENTRY" if expected_failure else "REVIEW_C_ROOT_PROBE",
        "producer": probe,
        "original_build": build, "original_files": file_hashes(original),
        "cargo_manifest_present": (original / "Cargo.toml").is_file(),
        "entry": "src/main.c:main",
        "implementation": [
            "crema/src/cargo_project.rs: Cargo target planning calls cargo metadata",
            "crema/src/cargo_project.rs: library --api-root is a rustc-def-path",
            "crema/src/main.rs: production root loop starts from the selected Rust target and normalizes a Rust root before export",
        ],
        "source_sha256": {p: sha(ROOT / p) for p in ("crema/src/cargo_project.rs", "crema/src/main.rs")},
        "reason": "The original Makefile links a C main with a Rust static library. No Cargo target represents that "
                  "program and the producer does not start its pipeline from a native C main. Selecting the Rust "
                  "callee would change the entry point.",
    }


def model_receipt(output, configured=None):
    files = ("graph.json", "identity.json", "coverage.json", "cargo-plan.json",
             "analysis/analysis_manifest.json")
    hashes = {}
    try:
        model, identity, coverage, plan, manifest = (load(output / f) for f in files)
        hashes = {f: sha(output / f) for f in files}
        nodes = unique(model["nodes"], lambda n: n["id"])
        seen = reachable(nodes, [model["entry"]])
        c_nodes = sorted(n for n in seen if (nodes[n].get("source_provenance") or {}).get("language") == "c")
        complete = (isinstance(identity, dict) and bool(identity) and isinstance(coverage, dict)
                    and plan["analysis_roots"] == ["main"]
                    and manifest["analysis_status"] == "complete"
                    and manifest["cqpl_export_complete_roots"] == 1
                    and manifest["artifacts"][0]["selected_entry"] == model["entry"])
        if configured:
            complete = complete and configured_plan_matches(configured, plan)
        return {"valid": complete, "artifact_sha256": hashes, "entry": model["entry"],
                "rustc_version": plan.get("rustc_version_verbose"), "cargo_version": plan.get("cargo_version"),
                "analysis_roots": plan["analysis_roots"], "selected_target": plan["selected_target"],
                "reachable_c_nodes": c_nodes}
    except (OSError, ValueError, KeyError, TypeError) as error:
        return {"valid": False, "artifact_sha256": hashes, "error": str(error)}


def run(args, out, scratch, sources, selected, targets):
    staged = scratch / "extension-inputs"
    evidence = {"dataset": dataset.fingerprint(args), "source_integrity": "VERIFIED",
                "sources": dataset.stage_sources(args, staged, targets, sources),
                "native": {}, "baselines": {}}
    raw = out / "raw"
    home = Path(args.cargo_homes["benchmark"])
    evidence["native"] = native_records(args, out, scratch, staged, targets)
    c_root_dir = raw / "compatibility" / "c-root"
    c_root_dir.mkdir(parents=True)
    evidence["c_root"] = c_root_evidence(staged, c_root_dir, args, home)
    for tool in selected:
        work = scratch / tool
        work.mkdir()
        package = baseline.historical_package(tool, work) if tool != "mirilli" else None
        dest = raw / "compatibility" / tool
        results, status = baseline.baseline_attempt(tool, package, dest, work, targets, args, staged=staged)
        evidence["baselines"][tool] = {n: {"status": r["status"], "runner_status": status,
                                            "native_status": (r.get("raw") or {}).get("status"),
                                            "failed_stage": (r.get("raw") or {}).get("failed_stage") or
                                                            (r.get("raw") or {}).get("stage"),
                                            "exit_code": (r.get("raw") or {}).get("exit_code")}
                                      for n, r in results.items()}
    save(raw / "compatibility.json", evidence)


def native_records(args, out, scratch, staged, targets):
    raw = out / "raw"
    home = Path(args.cargo_homes["benchmark"])
    records = {}
    for name in targets:
        slug = name.replace("/", "__")
        work = scratch / slug
        work.mkdir()
        dest = raw / "compatibility" / slug
        build_out = dest / "build"
        build_out.mkdir(parents=True)
        build_work = work / "standalone"
        build_work.mkdir()
        env = cqpl.execution_env(build_work, home)
        subject, _ = cqpl.rq1_prepare(name, build_work, build_out, args.prefix / "bin/crema", staged)
        env.update(CARGO_TARGET_DIR=str(build_work / "target"), CC=os.environ.get("CQPL_CC", "gcc-11"),
                   CXX=os.environ.get("CQPL_CXX", "g++-11"))
        configured = config_for(staged, name)
        before = cqpl.source_tree_sha(subject)
        fetch = command(["rustup", "run", "nightly-2024-11-21", "cargo", "fetch", "--locked", "--offline",
                         "--target", "x86_64-unknown-linux-gnu"], build_out, "fetch", subject, env, args.timeout)
        build = command(["rustup", "run", "nightly-2024-11-21", "cargo", "build", "--locked", "--offline", *cargo_build_args(configured)],
                        build_out, "build", subject, env, args.timeout) if fetch["status"] == "OK" else None
        unchanged = cqpl.source_tree_sha(subject) == before
        # The producer runs on a separate fresh copy and cannot see the diagnostic build.
        analysis_work = work / "analysis"
        analysis_work.mkdir()
        analysis_out = dest / "analysis"
        queries, timing = cqpl.execute_attempt(name, 1, analysis_out, analysis_work,
                                               args.prefix, args.timeout, cargo_home=home, staged=staged)
        model = model_receipt(analysis_out, configured)
        scope = {"ML", "DF_NORMAL", "UAF", "ALLOC_MISMATCH"}
        ok = {q["query_id"] for q in queries if q["primary"] and q["execution_status"] == "OK"}
        has_native_sources = any(p.suffix == ".c" for p in (staged / "native" / name).rglob("*"))
        ffi_status = ("REPRESENTED_C_REACHABLE" if model.get("reachable_c_nodes") else
                      "REVIEW_NO_REACHABLE_C" if has_native_sources else "NO_LOCAL_C_SOURCE")
        if configured:
            ffi_status = ("REPRESENTED_C_REACHABLE" if model.get("reachable_c_nodes") else "REVIEW_NO_REACHABLE_C"
                          ) if configured["expects_c_body"] else (
                          "REVIEW_UNEXPECTED_C" if model.get("reachable_c_nodes") else "CONFIGURED_PURE_RUST")
        if not unchanged:
            status = "INPUT_CHANGED"
        elif fetch["status"] != "OK":
            status = "DEPENDENCY_FAILURE"
        elif build["status"] != "OK":
            status = "BUILD_FAILURE"
        elif timing["producer"]["status"] != "OK":
            status = "PRODUCER_" + timing["producer"]["status"]
        elif not model["valid"]:
            status = "MODEL_REVIEW_REQUIRED"
        elif ffi_status.startswith("REVIEW_"):
            status = "FFI_COVERAGE_REVIEW_REQUIRED"
        elif ok != scope:
            status = "PRIMARY_QUERY_INCOMPLETE"
        else:
            status = "COMPATIBLE"
        records[name] = {"status": status, "fetch": fetch, "build": build,
                                    "build_source_unchanged": unchanged, "producer": timing["producer"],
                                    "model": model, "ffi_status": ffi_status, "queries": {
                                        q["query_id"]: q["execution_status"] for q in queries}}
    return records
