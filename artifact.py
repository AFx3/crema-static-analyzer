#!/usr/bin/env python3
"""Run or report the explicitly enumerated CREMA/CQPL publication evaluation."""
import argparse
import copy
import json
import os
import platform
import shutil
import subprocess
import sys
import tempfile
import traceback
from datetime import datetime, timezone
from pathlib import Path
from time import perf_counter_ns

from evaluation import baselines_run, cqpl_run, extension_compatibility, external_run, prepare_inputs, reporting, workspace
from evaluation import dataset_extension as dataset
from evaluation import safeffi_inputs, safeffi_workflow
from evaluation.run_io import ROOT, FROZEN, LEGACY_TIMING_PROTOCOL, TIMING_PROTOCOL, Blocked, archive_path, check_manifest, command, git, load, save, seal, sha, utc

QUESTIONS = ("rq1", "rq2", "rq3")
BENCHMARK_QUESTIONS = ("rq1", "rq2")
BASELINES = (*reporting.TOOLS, "rusty-external")


def selected_questions(args):
    if args.compatibility or args.rq == "rq1-rq2" or (
            args.rq == "all" and getattr(args, "dataset", None) == safeffi_inputs.ID):
        return BENCHMARK_QUESTIONS
    return QUESTIONS if args.rq == "all" else (args.rq,)


def positive(value):
    number = int(value)
    if number < 1:
        raise argparse.ArgumentTypeError("expected a positive integer")
    return number


def selected_rq3_projects(projects, explicit, pilot, all_projects=False):
    if explicit:
        return list(explicit)
    if all_projects:
        return cqpl_run.pilot_targets(projects, pilot)
    paper = [p["project"] for p in load(reporting.SCHEMA)["rq3_paper_projects"]]
    return cqpl_run.pilot_targets([name for name in paper if name in projects], pilot)


def execution_plan(questions, references, targets, rq3_projects, args):
    rq1_names = cqpl_run.pilot_targets(targets, args.pilot) if "rq1" in questions else []
    by_baseline = {name: cqpl_run.pilot_targets(sorted({r["target_id"] for r in cells}), args.pilot)
                   for name, cells in references.items()}
    union = sorted(set(rq1_names).union(*map(set, by_baseline.values())))
    rq3_names = (selected_rq3_projects(rq3_projects, args.rq3_project, args.pilot, args.rq3_all_projects)
                 if "rq3" in questions else [])
    return rq1_names, by_baseline, union, rq3_names


def selected_baselines(args, questions):
    allowed = dataset.TOOLS if args.dataset != dataset.HISTORICAL else BASELINES
    return tuple(n for n in allowed if not args.baseline or n in args.baseline) if "rq2" in questions else ()


def arguments(argv=None):
    parser = argparse.ArgumentParser(description=__doc__,
                                     epilog="For the frozen ML-only comparison, see artifact.py rcanary --help.")
    parser.add_argument("--dataset", choices=(dataset.HISTORICAL, dataset.EXTENSION, safeffi_inputs.ID), default=dataset.HISTORICAL)
    parser.add_argument("--v2-session", type=Path, help="sealed extension-v2 compatibility/preparation workspace")
    parser.add_argument("--dataset-freeze", type=Path, help="researcher-approved extension membership receipt")
    parser.add_argument("--regression-measurement", action="store_true", default=argparse.SUPPRESS,
                        help="measure the frozen extension-v2 RQ1/RQ2 cohort with a different verified --prefix")
    parser.add_argument("--compatibility", action="store_true", help="validate only the new extension candidates")
    parser.add_argument("--ffichecker-upstream", type=Path, help="original checksum-pinned FFIChecker ZIP")
    parser.add_argument("--prepared", type=Path, help="reuse verified path arguments from a preparation receipt")
    parser.add_argument("--rq", choices=(*QUESTIONS, "rq1-rq2", "all"))
    parser.add_argument("--configure", action="store_true", help="configure this workspace and register sealed preparations")
    parser.add_argument("--register", type=Path, action="append", default=[], metavar="PREPARED_JSON")
    parser.add_argument("--clear-registrations", action="store_true", help="replace registered receipts during configuration")
    parser.add_argument("--rustup-home", type=Path, help="Rustup installation directory for --configure")
    parser.add_argument("--crema-clang", type=Path, help="pinned Clang executable for --configure")
    parser.add_argument("--prefix", type=Path,
                        help="verified AE-2 installation (default CQPL_PREFIX)")
    parser.add_argument("--work-root", type=Path)
    parser.add_argument("--output-root", type=Path)
    parser.add_argument("--scratch-root", type=Path)
    parser.add_argument("--pilot", type=positive, metavar="N", help="up to N deterministically selected projects per cohort")
    parser.add_argument("--repetitions", type=positive, help="default 3 for pilots and 1 for full execution")
    parser.add_argument("--timeout", type=positive, default=1800, metavar="SECONDS",
                        help="native timeout per build, producer or query (default 1800); baseline limits stay frozen")
    parser.add_argument("--baseline", action="append", choices=BASELINES, help="repeat to select RQ2 comparisons")
    parser.add_argument("--rq3-project", action="append", metavar="PROJECT",
                        help="repeat to select explicit RQ3 projects for execution")
    parser.add_argument("--rq3-all-projects", action="store_true", help="execute the original nine-project RQ3 cohort")
    parser.add_argument("--rq3-archive", type=Path, help="authorized checksum-identical RQ3 source/evidence tarball")
    parser.add_argument("--rusty-paired-archive", type=Path, help="authorized paired raw evidence for frozen external reports")
    parser.add_argument("--rusty-upstream", type=Path, help="original checksum-pinned twelve-case RUSTY ZIP for execution")
    parser.add_argument("--rusty-cache", type=Path, help="checksum-pinned Cargo registry.tar for internal and external RUSTY")
    parser.add_argument("--pincer-cache", type=Path, help="optional checksum-identical replacement for the frozen Pincer cache")
    parser.add_argument("--mirilli-cache", type=Path, help="prepared historical MiriLLI cargo-home, cache and tmp directories")
    parser.add_argument("--cargo-home", type=Path, help="native Cargo cache (default CARGO_HOME or ~/.cargo)")
    parser.add_argument("--fetch-cargo", action="store_true", help="with --prepare, hydrate the native locked dependencies")
    parser.add_argument("--check-cargo", action="store_true",
                        help="with --preflight, check the selected native lockfiles offline without building")
    group = parser.add_mutually_exclusive_group()
    group.add_argument("--report-only", action="store_true", help="render from frozen records or a sealed completed run")
    group.add_argument("--preflight", action="store_true", help="check execution prerequisites without launching any analyzers")
    group.add_argument("--prepare", action="store_true", help="explicitly acquire and verify selected frozen inputs and caches")
    source = parser.add_mutually_exclusive_group()
    source.add_argument("--frozen", action="store_true", help="explicitly select the frozen reference records")
    source.add_argument("--from-run", type=Path, help="explicitly select a sealed completed run")
    args = parser.parse_args(argv)
    if getattr(args, "regression_measurement", False) and (
            args.dataset != safeffi_inputs.ID or args.rq not in ("rq1", "rq1-rq2", "all")
            or not args.prefix or not args.dataset_freeze or args.pilot or args.report_only
            or (args.baseline and set(args.baseline) != set(dataset.TOOLS))):
        parser.error("--regression-measurement requires an explicit --prefix and --dataset-freeze "
                     "for full extension-v2 RQ1 or combined RQ1/RQ2 measurement or preflight")
    if args.dataset != safeffi_inputs.ID and args.prefix is None and os.environ.get("CQPL_PREFIX"):
        args.prefix = Path(os.environ["CQPL_PREFIX"])
    if args.dataset == safeffi_inputs.ID:
        if args.compatibility or args.prepare or args.prepared:
            parser.error("use python3 -m evaluation.safeffi_workflow for v2 preparation and compatibility")
        if args.rq3_project or args.rq3_all_projects or args.rq3_archive:
            parser.error("use the separate --rq rq3 launcher for the real-world cohort")
    elif args.v2_session:
        parser.error("--v2-session applies only to extension-v2")
    if args.dataset != dataset.HISTORICAL:
        if args.configure or args.rq not in (*BENCHMARK_QUESTIONS, "rq1-rq2", "all") or args.frozen:
            parser.error("extensions apply to RQ1/RQ2 or all, with no historical --frozen replay")
        if args.baseline and "rusty-external" in args.baseline:
            parser.error("extensions have no separate RUSTY external comparison")
    elif args.compatibility or args.dataset_freeze or args.ffichecker_upstream:
        parser.error("extension options require --dataset extension-v1")
    if args.compatibility and (args.rq != "all" or args.report_only or args.dataset_freeze
                               or args.pilot or args.repetitions or args.baseline
                               or args.rq3_project or args.rq3_all_projects):
        parser.error("--compatibility requires --rq all and selects all 20 new cases and four baselines")
    if not args.rq and not args.configure:
        parser.error("--rq is required unless --configure is used")
    if (args.register or args.clear_registrations or args.rustup_home or args.crema_clang) and not args.configure:
        parser.error("--register, --clear-registrations, --rustup-home and --crema-clang require --configure")
    if args.work_root is None:
        if workspace.POINTER.is_file():
            args.work_root = Path(load(workspace.POINTER)["work_root"])
        else:
            args.work_root = ROOT / "cqpl-evaluation"
    args.work_root = args.work_root.resolve()
    if not args.configure and not args.report_only:
        try:
            config = workspace.read(args.work_root)
            workspace.apply_environment(config)
            if not args.prefix and args.dataset != safeffi_inputs.ID and config["environment"].get("CQPL_PREFIX"):
                args.prefix = Path(config["environment"]["CQPL_PREFIX"])
        except (Blocked, OSError, ValueError, KeyError) as error:
            parser.error(str(error))
    if args.prepared:
        try:
            receipt = load(args.prepared)
            run = args.prepared.resolve().parent
            verified = check_manifest(run, run / "SHA256SUMS")
            if args.prepared.resolve() != run / "prepared.json" or not {"prepared.json", "provenance.json"} <= verified.keys():
                raise ValueError("receipt and provenance must be sealed in their preparation run")
            provenance = load(run / "provenance.json")
            if provenance.get("mode") != "prepare" or provenance.get("status") != "completed":
                raise ValueError("preparation run is not completed")
            dataset.require_identity(dataset.fingerprint(args), provenance)
            if args.compatibility != provenance.get("compatibility_preparation", False):
                raise ValueError("preparation compatibility scope differs")
            questions = set(selected_questions(args))
            if not questions <= set(provenance["questions"]):
                raise ValueError("preparation does not cover the selected research questions")
            selected = set(selected_baselines(args, questions))
            if not selected <= set(provenance["baselines"]):
                raise ValueError("preparation does not cover the selected baselines")
            if not isinstance(receipt, dict) or not isinstance(receipt.get("blockers"), list) or receipt["blockers"]:
                raise ValueError("preparation receipt has blockers or an invalid schema")
            reuse = receipt.get("reuse_argv")
            allowed = workspace.ALLOWED
            if (not isinstance(reuse, list) or len(reuse) % 2
                    or any(not isinstance(x, str) for x in reuse)
                    or any(reuse[i] not in allowed for i in range(0, len(reuse), 2))
                    or len(set(reuse[::2])) != len(reuse[::2])):
                raise ValueError("invalid prepared input arguments")
            for key, value in zip(reuse[::2], reuse[1::2]):
                attr = key[2:].replace("-", "_")
                existing = getattr(args, attr)
                if existing is not None and existing.resolve() != Path(value).resolve():
                    raise ValueError(f"explicit {key} conflicts with preparation receipt")
                setattr(args, attr, Path(value))
        except (OSError, ValueError, KeyError, TypeError, Blocked) as error:
            parser.error(f"invalid --prepared receipt: {error}")
    if args.report_only != bool(args.frozen or args.from_run):
        parser.error("--report-only requires exactly one of --frozen and --from-run")
    if args.report_only and (args.pilot or args.repetitions):
        parser.error("--pilot and --repetitions apply to execution")
    if args.baseline and "rq2" not in selected_questions(args):
        parser.error("--baseline applies only to RQ2")
    if args.rq3_project:
        if args.rq not in ("rq3", "all") or args.report_only or args.prepare:
            parser.error("--rq3-project applies to RQ3 execution or preflight")
        if args.pilot:
            parser.error("--rq3-project cannot be combined with --pilot")
        available = {p["project"] for p in load(cqpl_run.RQ3_INPUTS)["projects"]}
        if len(args.rq3_project) != len(set(args.rq3_project)):
            parser.error("duplicate --rq3-project")
        unknown = set(args.rq3_project) - available
        if unknown:
            parser.error("unknown RQ3 project(s): " + ", ".join(sorted(unknown)))
    if args.rq3_all_projects and (args.rq not in ("rq3", "all") or args.rq3_project or args.pilot
                                   or args.report_only or args.prepare):
        parser.error("--rq3-all-projects applies to full RQ3 execution or preflight")
    if args.fetch_cargo and not args.prepare:
        parser.error("--fetch-cargo requires --prepare")
    if args.check_cargo and not args.preflight:
        parser.error("--check-cargo requires --preflight")
    if args.prepare and (args.pilot or args.repetitions):
        parser.error("preparation hydrates the entire selected cohort")
    if args.prepare:
        args.fetch_cargo = True
    args.output_root = args.output_root or args.work_root / "results"
    args.scratch_root = args.scratch_root or args.work_root / "scratch"
    args.explicit_cargo_home = args.cargo_home is not None
    args.cargo_home = args.cargo_home or Path(os.environ.get("CARGO_HOME") or Path.home() / ".cargo")
    args.repetitions = args.repetitions or (3 if args.pilot else 1)
    for key, value in vars(args).items():
        if isinstance(value, Path):
            setattr(args, key, value.resolve())
    args.cargo_homes = {scope: str(args.cargo_home) for scope in ("benchmark", "rq3", "rusty-external")}
    args.preparation_receipts = []
    if not (args.configure or args.report_only or args.prepare or args.prepared or args.dataset == safeffi_inputs.ID):
        try:
            questions = selected_questions(args)
            selected = selected_baselines(args, questions)
            workspace.resolve(args, config, questions, selected)
            if (config["environment"] or config["receipts"]) and not args.compatibility:
                args.check_cargo = True
        except (Blocked, OSError, ValueError, KeyError) as error:
            parser.error(str(error))
    return args


def read_text(path):
    try:
        return Path(path).read_text().strip()
    except OSError:
        return None


def environment():
    cpu = read_text("/proc/cpuinfo") or ""
    memory = read_text("/proc/meminfo") or ""
    files = {
        "cpu_model": next((line.split(":", 1)[1].strip() for line in cpu.splitlines() if line.startswith("model name")), None),
        "cpu_online": read_text("/sys/devices/system/cpu/online"),
        "cpu_affinity": sorted(os.sched_getaffinity(0)) if hasattr(os, "sched_getaffinity") else None,
        "cpu_topology": {p.parent.parent.name: {"package": read_text(p),
                                               "core": read_text(p.parent / "core_id"),
                                               "threads": read_text(p.parent / "thread_siblings_list")}
                         for p in sorted(Path("/sys/devices/system/cpu").glob("cpu[0-9]*/topology/physical_package_id"))},
        "governors": {p.parent.name: read_text(p) for p in
                      sorted(Path("/sys/devices/system/cpu/cpufreq").glob("policy*/scaling_governor"))},
        "intel_no_turbo": read_text("/sys/devices/system/cpu/intel_pstate/no_turbo"),
        "cpufreq_boost": read_text("/sys/devices/system/cpu/cpufreq/boost"),
        "memory": dict(line.split(":", 1) for line in memory.splitlines()
                       if line.split(":", 1)[0] in ("MemTotal", "MemAvailable", "SwapTotal", "SwapFree")),
        "swap_devices": read_text("/proc/swaps"),
    }
    return {"os": platform.system(), "kernel": platform.release(), "machine": platform.machine(),
            "distribution": read_text("/etc/os-release"), "python": platform.python_version(), **files}


def preflight(args, questions, selected, out):
    blockers, data = [], {}

    def inspect(label, check):
        try:
            data[label] = check()
        except (Blocked, ValueError, OSError, KeyError, subprocess.SubprocessError, SystemExit) as error:
            blockers.append({"component": label, "reason": str(error), "recovery": prepare_inputs.recovery(args, label)})

    def installation():
        if not args.prefix:
            raise Blocked("supply --prefix or set CQPL_PREFIX to a verified AE-2 installation")
        result = command(["bash", ROOT / "scripts/verify.sh", args.prefix], out / "logs", "installation",
                         ROOT, os.environ.copy(), 60)
        if result["status"] != "OK":
            raise Blocked("installation verification failed; see logs/installation.stderr")
        manifest = args.prefix / "share/cqpl/SHA256SUMS"
        digests = check_manifest(args.prefix, manifest)
        receipt = args.prefix / "share/cqpl/configuration.txt"
        # Match the installed analyzer source content where the build receipt
        # has it. Evaluation-only Git changes do not invalidate the installation.
        source_prefixes = ("crema/src/", "crema/ffi_extraction/src/", "cqpl/cqpl_checker/src/",
                           "SVF-example/src/svf-ex.cpp")
        covered = 0
        for line in receipt.read_text().splitlines():
            if "  " not in line:
                continue
            digest, name = line.split("  ", 1)
            if name.startswith(source_prefixes):
                covered += 1
                if sha(ROOT / name) != digest:
                    raise Blocked(f"installed analysis source differs: {name}")
        if not covered:
            raise Blocked("installation receipt is missing analyzer source digests")
        shutil.copy2(receipt, out / "logs/installed-configuration.txt")
        return {"prefix": str(args.prefix), "verified_files": digests, "receipt_sha256": sha(receipt)}

    inspect("installation", installation)
    if "rq1" in questions or ("rq2" in questions and any(n in reporting.TOOLS for n in selected)):
        inspect("rq1_corpus", lambda: cqpl_run.validate_corpus(cqpl_run.rq1_targets()))
    if args.dataset == dataset.EXTENSION:
        inspect("extension_sources", lambda: dataset.sources_for(args))
    if args.dataset == safeffi_inputs.ID:
        inspect("extension_v2_prepared", lambda: safeffi_workflow.measurement_inputs(
            args, baseline_execution="rq2" in questions or not getattr(args, "regression_measurement", False)))
    if "rq3" in questions:
        inspect("rq3_archive", lambda: archive_path("rq3", args.rq3_archive))
    if "rq2" in questions:
        for name in sorted({("rusty" if n == "rusty-external" else n) for n in selected}):
            inspect(f"{name}_image", lambda name=name: baselines_run.local_image(name))
            inspect(f"{name}_inputs", lambda name=name: baselines_run.preflight_inputs(name, args))
        if "rusty-external" in selected:
            inspect("rusty_upstream", lambda: external_run.checked_sources(args.rusty_upstream))
    selected_targets = set()
    if "rq1_corpus" in data:
        if args.dataset != dataset.HISTORICAL:
            targets = dataset.active_targets(args)
            if args.compatibility:
                selected_targets.update(targets)
            else:
                references = dataset.baseline_references(targets, dataset.metadata(args.dataset)[3], load(reporting.SCHEMA), selected)
                _, _, selected_targets, _ = execution_plan(questions, references, targets, {}, args)
        elif "rq1" in questions:
            selected_targets.update(cqpl_run.pilot_targets(cqpl_run.rq1_targets(), args.pilot))
        for name in selected:
            if name in reporting.TOOLS and args.dataset == dataset.HISTORICAL:
                names = sorted({r["target_id"] for r in reporting.frozen_baseline(name)})
                selected_targets.update(cqpl_run.pilot_targets(names, args.pilot))
        fixed_clang = sorted(n for n in selected_targets
            if "/usr/bin/clang-14" in (read_text(ROOT / "tests_and_target_repos" / n / "build.rs") or ""))
        if fixed_clang:
            def clang_at_fixture_path():
                fixed = Path("/usr/bin/clang-14")
                if ("installation" not in data or not fixed.is_file() or
                        sha(fixed) != (args.prefix / "share/cqpl/clang.sha256").read_text().strip()):
                    raise Blocked(f"the frozen build scripts require the installed Clang at /usr/bin/clang-14: {', '.join(fixed_clang)}")
                return {"path": str(fixed), "sha256": sha(fixed), "projects": fixed_clang}
            inspect("literal_fixture_clang", clang_at_fixture_path)
    def native_cargo():
        if not shutil.which("rustup") or not shutil.which("cargo"):
            raise Blocked("native rustup, Cargo and a prepared Cargo home are required")
        if args.check_cargo:
            args.scratch_root.mkdir(parents=True, exist_ok=True)
            directory = out / "logs/native-dependencies"
            directory.mkdir()
            with tempfile.TemporaryDirectory(prefix=f"{out.name}-fetch-", dir=args.scratch_root) as work:
                receipts = {}
                staged = None
                if args.dataset != dataset.HISTORICAL and "extension_sources" in data:
                    staged = Path(work) / "extension-inputs"
                    dataset.stage_sources(args, staged, selected_targets, data["extension_sources"])
                for scope, targets, archive, sources in (
                    ("benchmark", sorted(selected_targets), None, None),
                    ("rq3", [], data.get("rq3_archive"), None),
                    ("rusty-external", [], None, data.get("rusty_upstream")),
                ):
                    if not (targets or archive or sources):
                        continue
                    scope_args = copy.copy(args)
                    scope_args.cargo_home = Path(args.cargo_homes[scope])
                    scope_log = directory / scope
                    if scope == "benchmark" and args.dataset == safeffi_inputs.ID:
                        from evaluation.portable_cargo import copy_inputs
                        staged = args.v2_effective_packages
                        private_cargo = Path(work) / "native-cargo"
                        copy_inputs(scope_args.cargo_home, private_cargo)
                        scope_args.cargo_home = private_cargo
                        scope_args.base_env = args.v2_native_env
                        # The publication cohort already has its own verified
                        # target-specific locked offline metadata preflight.
                        targets = [name for name in targets if (staged / "native" / name).is_dir()]
                    scope_log.mkdir()
                    receipts[scope] = prepare_inputs.fetch_native(scope_args, Path(work), scope_log, targets,
                                                                   archive, sources, offline=True, staged=staged)
                    if args.dataset == safeffi_inputs.ID and receipts[scope].get("unavailable_projects"):
                        raise Blocked(f"locked extension dependencies failed; see {scope_log}")
                return receipts
        return {"paths": args.cargo_homes, "offline_lockfiles_verified": False}

    inspect("native_cargo", native_cargo)
    inspect("worktree_inputs", lambda: check_manifest(ROOT, FROZEN / "INPUTS_SHA256SUMS"))
    inspect("frozen_records", lambda: check_manifest(FROZEN, FROZEN / "SHA256SUMS"))
    safe = dict(data)
    if "extension_sources" in safe:
        safe["extension_sources"] = {f"{origin}/{case}": len(files)
                                     for (origin, case), files in data["extension_sources"].items()}
    if "rusty_upstream" in safe:
        safe["rusty_upstream"] = {"path": str(args.rusty_upstream), "sha256": sha(args.rusty_upstream)}
    if "rq3_archive" in safe:
        safe["rq3_archive"] = {"path": str(data["rq3_archive"]), "sha256": sha(data["rq3_archive"])}
    save(out / "preflight.json", {"blockers": blockers, "inputs": safe})
    return data, blockers


def run_frozen(args, questions, selected):
    check_manifest(FROZEN, FROZEN / "SHA256SUMS")
    check_manifest(ROOT, FROZEN / "INPUTS_SHA256SUMS")
    bundles = {}
    for rq in questions:
        if rq == "rq1":
            bundles[rq] = {"queries": reporting.frozen_rq1(), "timings": [], "timing_protocol": "unmeasured"}
        elif rq == "rq2":
            baselines = {name: reporting.frozen_baseline(name) for name in selected if name in reporting.TOOLS}
            bundle = {"baselines": baselines, "paired_times": {}}
            if "rusty-external" in selected:
                archive = archive_path("rusty_paired", args.rusty_paired_archive)
                bundle["external"] = reporting.frozen_external(archive)
                bundle["external_queries"] = reporting.frozen_external_queries()
                bundle["external_lineage"] = {"sha256": sha(archive), "path": str(archive)}
            bundles[rq] = bundle
        else:
            archive = archive_path("rq3", args.rq3_archive)
            bundles[rq] = reporting.frozen_rq3(archive)
            bundles[rq]["source_archive"] = {"sha256": sha(archive), "path": str(archive)}
    return bundles


def read_completed(args, questions, selected):
    source = args.from_run
    previous = load(source / "provenance.json")
    dataset.require_identity(dataset.fingerprint(args), previous)
    partial_extension = (args.dataset != dataset.HISTORICAL and previous["status"] == "incomplete"
                         and previous.get("mode") == "execute")
    if ((previous["status"] != "completed" and not partial_extension) or previous["contract_version"] != 2
            or previous.get("mode") == "compatibility"):
        raise Blocked("source run must be a sealed AE-3 report or measurement")
    verified = check_manifest(source, source / "SHA256SUMS")
    if "provenance.json" not in verified:
        raise Blocked("source-run provenance is outside its checksum manifest")
    bundles = {}
    for rq in questions:
        name = f"raw/{rq}/records.json"
        if name not in verified:
            raise Blocked(f"source run has no sealed {rq} bundle")
        bundles[rq] = load(source / name)
        if args.dataset != dataset.HISTORICAL and rq != "rq3":
            if bundles[rq].get("dataset") != dataset.fingerprint(args):
                raise Blocked("canonical bundle dataset differs from run provenance")
            if rq == "rq2" and "external" in bundles[rq]:
                raise Blocked("extension bundle contains a historical external comparison")
        if rq == "rq3":
            bundles[rq].pop("loc", None)
            for timing in bundles[rq].get("timings", []):
                timing.pop("loc", None)
            def reviewed_explanation(row):
                name = row["explanation_path"]
                if name not in verified:
                    raise Blocked(f"unsealed RQ3 explanation: {name}")
                return (source / name).read_bytes()
            bundles[rq]["reviews"] = reporting.match_rq3_reviews(
                bundles[rq]["queries"], reviewed_explanation)
        bundles[rq].setdefault("timing_protocol", previous["timing"].get("protocol", LEGACY_TIMING_PROTOCOL)
                               if "timing" in previous else LEGACY_TIMING_PROTOCOL)
    if "rq2" in bundles and args.baseline:
        bundle = bundles["rq2"]
        present = set(bundle["baselines"]) | ({"rusty-external"} if "external" in bundle else set())
        if not set(selected) <= present:
            raise Blocked("selected baseline absent from completed run")
        bundle["baselines"] = {n: data for n, data in bundle["baselines"].items() if n in selected}
        for key in ("paired_times", "timing_execution_counts"):
            if key in bundle:
                bundle[key] = {n: data for n, data in bundle[key].items() if n in selected}
        if "rusty-external" not in selected:
            for key in ("external", "external_queries", "external_timings", "external_repetitions"):
                bundle.pop(key, None)
    if "rq2" in bundles and "external" in bundles["rq2"] and "external_queries" not in bundles["rq2"]:
        name = "raw/rq2/rusty-external/rep-001/external-records.json"
        if name not in verified:
            raise Blocked("source run has no sealed external query records")
        bundles["rq2"]["external_queries"] = load(source / name)["queries"]
    return bundles


def execute(args, questions, selected, out, scratch, preflight_data):
    raw = out / "raw"
    repetitions = range(1, args.repetitions + 1)
    extended = args.dataset != dataset.HISTORICAL
    if extended:
        targets = dataset.active_targets(args)
        _, candidates, _, truth, _ = dataset.metadata(args.dataset)
        references = dataset.baseline_references(targets, truth, load(reporting.SCHEMA), selected)
        origins = {name: candidates[name]["source_dataset"] if name in candidates else "Publication-175"
                   for name in targets}
    else:
        references = {name: reporting.frozen_baseline(name) for name in selected if name in reporting.TOOLS}
        targets = cqpl_run.rq1_targets() if "rq1" in questions or references else []
        truth = origins = None
    r3 = {p["project"]: p for p in load(cqpl_run.RQ3_INPUTS)["projects"]} if "rq3" in questions else {}
    rq1_names, by_baseline, union, rq3_names = execution_plan(questions, references, targets, r3, args)
    save(out / "execution-plan.json", {"rq1": rq1_names, "rq2": by_baseline, "rq3": rq3_names,
                                      "shared_cqpl_targets": union, "repetitions": args.repetitions})
    bundles, incomplete, union_rows, union_times = {}, [], [], []
    staged = scratch / "extension-inputs" if extended else None
    if args.dataset == safeffi_inputs.ID:
        from evaluation import publication_cargo
        from evaluation.portable_cargo import copy_inputs
        staged = args.v2_effective_packages
        lock_changes = getattr(args, "v2_lock_changes", {})
        source_records = {n: dict(r, lock_revision=lock_changes[n]) if n in lock_changes else r
                          for n, r in load(staged / "sources.json").items() if n in union}
        private_native = scratch / "extension-cargo"
        copy_inputs(Path(args.cargo_homes["benchmark"]), private_native)
        publication_home = publication_cargo.private_home(args.v2_publication_seed, scratch)
    elif staged:
        source_records = dataset.stage_sources(args, staged, union, preflight_data["extension_sources"])
    if staged:
        save(raw / "extension-source-provenance.json", source_records)

    def native_attempt(name, repetition, base, project=None):
        tag = name.replace("/", "__")
        dest = base / f"rep-{repetition:03d}" / tag
        work = scratch / base.name / f"rep-{repetition:03d}" / tag
        work.mkdir(parents=True)
        print(f"{base.name} {name} repetition {repetition}", flush=True)
        home = Path(args.cargo_homes["rq3" if project else "benchmark"])
        env = None
        if args.dataset == safeffi_inputs.ID:
            home = private_native if name in candidates else publication_home
            env = args.v2_native_env
        observations, timing = cqpl_run.execute_attempt(name, repetition, dest, work, args.prefix,
                                                        args.timeout, project, preflight_data.get("rq3_archive"),
                                                        home, staged=staged, base_env=env)
        for row in observations:
            stem = row["query_id"]
            row["result_path"] = (dest / f"{stem}.stdout").relative_to(out).as_posix()
            row["explanation_path"] = (dest / f"{stem}.explain.json").relative_to(out).as_posix()
        save(dest / "attempt.json", {"queries": observations, "timing": timing})
        if timing["complete"]:
            shutil.rmtree(work)
        elif not extended or project:
            incomplete.append({"target": name, "repetition": repetition, "evidence": str(dest), "scratch": str(work)})
        return observations, timing

    if union:
        for repetition in repetitions:
            for name in union:
                observations, timing = native_attempt(name, repetition, raw / "cqpl-benchmark")
                union_rows.extend(observations)
                union_times.append(timing)
        reporting.annotate_rq1(union_rows, truth)
        save(raw / "cqpl-benchmark" / "records.json", {"queries": union_rows, "timings": union_times})

    if "rq1" in questions:
        selected_rows = [r for r in union_rows if r["target_id"] in rq1_names]
        selected_times = [t for t in union_times if t["target_id"] in rq1_names]
        bundles["rq1"] = {"queries": selected_rows, "timings": selected_times}
        if not extended:
            comparison = reporting.compare_queries(selected_rows, reporting.frozen_rq1())
            bundles["rq1"]["comparison"] = comparison
            save(raw / "rq1/comparison.json", comparison)

    if "rq2" in questions:
        bundle = {"baselines": {}, "paired_times": {}, "status_differences": {},
                  "timing_execution_counts": {}}
        for name, names in by_baseline.items():
            root = scratch / name
            root.mkdir()
            package = baselines_run.historical_package(name, root) if name != "mirilli" else None
            records, measured = [], []
            for repetition in repetitions:
                work = root / f"rep-{repetition:03d}"
                work.mkdir()
                dest = raw / "rq2" / name / work.name
                native_rows, status = baselines_run.baseline_attempt(name, package, dest, work, names, args, staged=staged)
                measured.append(native_rows)
                cohort = [r for r in union_rows if r["primary"] and r["repetition"] == repetition]
                records.extend(baselines_run.evaluated_cells(name, references[name], native_rows, cohort, repetition, prospective=extended))
                if status != "OK":
                    incomplete.append({"baseline": name, "repetition": repetition, "evidence": str(dest)})
                elif name in ("mirilli", "pincer") and not (dest / "cache-cleanup-issue.json").is_file():
                    shutil.rmtree(work / ("mirilli-cache" if name == "mirilli" else "cargo-cache"))
            counts = {}
            for run in measured:
                for item in run.values():
                    status = item["status"]
                    counts[status] = counts.get(status, 0) + 1
            bundle["timing_execution_counts"][name] = counts
            bundle["baselines"][name] = records
            bundle["paired_times"][name] = baselines_run.paired_times(
                records, union_rows, union_times, measured, args.repetitions,
                set(load(reporting.SCHEMA)["property_order_by_baseline"][name]) - {"Overall"})
            if not extended:
                bundle["status_differences"][name] = [
                    r for r in records if r["paired"] != r["frozen_paired"]
                    or r["baseline_status"] != r["frozen_baseline_status"]
                    or (r["paired"] and (r["baseline_prediction"] != r["frozen_baseline_prediction"]
                                         or r["cqpl_prediction"] != r["frozen_cqpl_prediction"]))]
                if any(r["frozen_paired"] and not r["paired"] for r in records):
                    incomplete.append({"baseline": name, "reason": "missing evaluable cells in the frozen paired cohort"})
            if package:
                shutil.rmtree(root / "reference")
        if "rusty-external" in selected:
            external_runs, external_times = [], []
            for repetition in repetitions:
                work = scratch / "external" / f"rep-{repetition:03d}"
                work.mkdir(parents=True)
                dest = raw / "rq2/rusty-external" / work.name
                report, complete, timings = external_run.external_attempt(
                    dest, work, args, preflight_data["rusty_upstream"], repetition)
                external_runs.append(report)
                external_times.extend(timings)
                if not complete:
                    incomplete.append({"baseline": "rusty-external", "repetition": repetition, "evidence": str(dest)})
                else:
                    shutil.rmtree(work)
            bundle["external"] = external_runs[0]
            bundle["external_queries"] = load(raw / "rq2/rusty-external/rep-001/external-records.json")["queries"]
            bundle["external_repetitions"] = external_runs
            bundle["external_timings"] = external_times
        bundles["rq2"] = bundle

    if "rq3" in questions:
        records, timings = [], []
        for repetition in repetitions:
            for name in rq3_names:
                observations, timing = native_attempt(name, repetition, raw / "rq3/cqpl", r3[name])
                records.extend(observations)
                timings.append(timing)
        frozen = reporting.frozen_rq3(None)
        comparisons = reporting.compare_rq3(records, frozen["queries"])
        reviews = reporting.match_rq3_reviews(records, lambda row: (out / row["explanation_path"]).read_bytes())
        bundles["rq3"] = {"queries": records, "timings": timings, "reviews": reviews,
                          "review_lineage": frozen["review_lineage"], "comparison": comparisons}
    if extended:
        for rq in ("rq1", "rq2"):
            if rq in bundles:
                bundles[rq].update(dataset=dataset.fingerprint(args), origins=origins)
    return bundles, incomplete


def main(argv=None):
    argv = sys.argv[1:] if argv is None else list(argv)
    if argv[:1] == ["rcanary"]:
        from evaluation import rcanary

        return rcanary.main(argv[1:])
    started = perf_counter_ns()
    args = arguments(argv)
    if args.configure:
        try:
            environment_config = {}
            for name, value in (("CQPL_PREFIX", args.prefix),
                                ("RUSTUP_HOME", args.rustup_home or os.environ.get("RUSTUP_HOME")),
                                ("CARGO_HOME", args.cargo_home),
                                ("CREMA_CLANG", args.crema_clang or os.environ.get("CREMA_CLANG"))):
                if value:
                    path = Path(value).resolve()
                    if not path.exists():
                        raise Blocked(f"{name} path does not exist: {path}")
                    environment_config[name] = str(path)
            workspace.register(args.work_root, args.register, environment_config, args.clear_registrations)
            save(workspace.POINTER, {"work_root": str(args.work_root)})
            print(f"Configured workspace: {args.work_root}")
            return 0
        except (Blocked, OSError, ValueError, KeyError) as error:
            print(f"Configuration failed: {error}", file=sys.stderr)
            return 2
    if args.from_run and args.output_root.resolve().is_relative_to(args.from_run.resolve()):
        raise SystemExit("Report output must be outside the sealed source run")
    questions = selected_questions(args)
    selected = selected_baselines(args, questions)
    revision = git("rev-parse", "HEAD").decode().strip()
    dirty = git("status", "--porcelain", "--untracked-files=all").decode().splitlines()
    args.output_root.mkdir(parents=True, exist_ok=True)
    args.scratch_root.mkdir(parents=True, exist_ok=True)
    stamp = datetime.now(timezone.utc).strftime("%Y%m%dT%H%M%S%fZ")
    out = Path(tempfile.mkdtemp(prefix=f"{stamp}-{args.rq}-", dir=args.output_root))
    for directory in ("logs", "raw", "tables", *(f"raw/{rq}" for rq in questions)):
        (out / directory).mkdir(parents=True, exist_ok=True)
    mode = ("frozen" if args.frozen else "report-from-run" if args.from_run else
            "preflight" if args.preflight else "prepare" if args.prepare else
            "compatibility" if args.compatibility else "execute")
    provenance = {"contract_version": 2, "run_id": out.name, "started_utc": utc(),
                  "git_revision": revision, "git_status_porcelain": dirty, "status": "running",
                  "mode": mode, "questions": list(questions), "baselines": list(selected),
                  "tool_environment": {key: os.environ.get(key) for key in ("RUSTUP_HOME", "CARGO_HOME", "CREMA_CLANG")},
                  "configuration": {k: str(v) if isinstance(v, Path) else v for k, v in vars(args).items()},
                  "invocation": sys.argv, "schema_sha256": sha(reporting.SCHEMA),
                  "source_digests": {str(p.relative_to(ROOT)): sha(p) for p in [ROOT / "artifact.py", *sorted(
                      p for p in (ROOT / "evaluation").rglob("*.py") if "__pycache__" not in p.parts)]},
                  "timing": {"clock": "perf_counter_ns", "native_stage_timeout_s": args.timeout,
                             "projects_parallel": 1, "native_cargo_jobs": 2,
                             "protocol": "unmeasured" if args.report_only else TIMING_PROTOCOL,
                             "primary": "CREMA plus primary CQPL subprocess receipts",
                             "complete": "primary plus DF_FULL subprocess receipt",
                             "total_boundary": "main entry through reporting, before final provenance write and seal",
                             "default_repetitions": {"pilot": 3, "full": 1}},
                  "frozen_index_sha256": sha(FROZEN / "SOURCES.json"),
                  "rq3_manual_reviews_sha256": sha(ROOT / "evaluation/rq3/manual-reviews.json"),
                  "input_manifest_sha256": sha(FROZEN / "INPUTS_SHA256SUMS"),
                  "evidence_manifest_sha256": sha(FROZEN / "SHA256SUMS")}
    save(out / "provenance.json", provenance)
    save(out / "environment.json", environment())
    print(f"Run directory: {out}", flush=True)
    answer = 0
    try:
        provenance["dataset"] = dataset.fingerprint(args)
        provenance["compatibility_preparation"] = args.compatibility and args.prepare
        if args.dataset != dataset.HISTORICAL:
            dataset.active_targets(args)
            if args.dataset_freeze:
                shutil.copyfile(args.dataset_freeze, out / "dataset-freeze.json")
        if args.report_only:
            bundles = run_frozen(args, questions, selected) if args.frozen else read_completed(args, questions, selected)
            if args.from_run:
                provenance["timing"] = dict(load(args.from_run / "provenance.json").get("timing", {}))
                provenance["timing"].setdefault("protocol", LEGACY_TIMING_PROTOCOL)
                provenance["source_run_manifest_sha256"] = sha(args.from_run / "SHA256SUMS")
                if args.dataset != dataset.HISTORICAL:
                    provenance["source_run_status"] = load(args.from_run / "provenance.json")["status"]
        elif args.prepare:
            blockers = prepare_inputs.prepare(args, questions, selected, out)
            if blockers:
                raise Blocked("\n".join(f"{r['component']}: {r['reason']}\n  {r['recovery']}" for r in blockers))
            bundles = {}
        else:
            if args.dataset == safeffi_inputs.ID:
                safeffi_workflow.configure_measurement(args)
            data, blockers = preflight(args, questions, selected, out)
            if blockers:
                raise Blocked("\n".join(f"{r['component']}: {r['reason']}\n  {r['recovery']}" for r in blockers))
            if args.dataset == safeffi_inputs.ID:
                provenance["configuration"]["prefix"] = str(args.prefix)
                provenance["extension_v2_prepared"] = data["extension_v2_prepared"]
            if args.preflight:
                bundles = {}
            else:
                args.scratch_root.mkdir(parents=True, exist_ok=True)
                scratch = Path(tempfile.mkdtemp(prefix=f"{out.name}-", dir=args.scratch_root))
                provenance["scratch"] = str(scratch)
                if args.compatibility:
                    extension_compatibility.run(args, out, scratch, data["extension_sources"],
                                                selected, dataset.active_targets(args))
                    bundles, incomplete = {}, []
                else:
                    bundles, incomplete = execute(args, questions, selected, out, scratch, data)
                if incomplete:
                    provenance["incomplete"] = incomplete
                    answer = 1
                else:
                    shutil.rmtree(scratch)
        for rq, bundle in bundles.items():
            bundle.setdefault("timing_protocol", provenance["timing"]["protocol"])
            save(out / "raw" / rq / "records.json", bundle)
        reporting.render(out / "tables", bundles)
        provenance["status"] = "incomplete" if answer else "completed"
    except Blocked as error:
        provenance.update(status="blocked", error=str(error))
        answer = 2
        print(error, file=sys.stderr)
    except KeyboardInterrupt:
        provenance.update(status="interrupted")
        answer = 130
    except (Exception, SystemExit) as error:
        provenance.update(status="failed", error=str(error))
        (out / "logs/error.log").write_text(traceback.format_exc())
        print(f"Evaluation failed: {error}; see {out / 'logs/error.log'}", file=sys.stderr)
        answer = 1
    finally:
        provenance["finished_utc"] = utc()
        if mode == "execute":
            provenance["timing"]["total_experimental_runtime_ns"] = perf_counter_ns() - started
        save(out / "provenance.json", provenance)
        seal(out)
        if args.prepare and provenance["status"] == "completed":
            try:
                workspace.register(args.work_root, [out / "prepared.json"])
            except (Blocked, OSError, ValueError, KeyError) as error:
                print(f"Preparation completed but registration failed: {error}", file=sys.stderr)
                answer = 1
    print(f"Status: {provenance['status']}", flush=True)
    return answer


if __name__ == "__main__":
    sys.exit(main())
