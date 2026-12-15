"""Receipt-backed, ML-only rCanary comparison for extension-v2."""
import argparse
import subprocess
from collections import Counter
from pathlib import Path

from evaluation import baselines_run, dataset_extension, rcanary_runner, reporting
from evaluation.rq1.scripts.protocol import QUERIES, detection, source_tree_sha
from evaluation.run_io import ROOT, Blocked, check_manifest, load, save, seal, sha, unique

IMAGE = "sha256:3f243282f24e97803d85c459accd28b76de20c69be418a790b10ed9ed828edfd"
UPSTREAM = "ab40b8133303068654284623f0b6693ab82760fb"
DATASET = "extension-v2"
DATASET_SHA = "2d6848554cf1d93c7a9b20bf83459e48ce7737b5fd586d2f3ec88311ad002a53"
ML_SHA = "3976464a37e9f87b52fb0e4280cc317ccc5cc87dc1e278938206feb4706b3594"
COHORT_SHA = "878ea40f55b93f10b07b3438243fdf6828835e4c3e289a907eabfbec3393a88d"
PREFLIGHT_SHA = "6c3da27aecea411e45c6c676c44eccbfea88dc78d4f387be57f791b4046ab83f"
CACHE_TREE_SHA = "d1355c644f798bf981f03fecb3a93f743b823f951272d634d4424ce222d4df59"
CREMA_SHA = "cb41b90bad2e905471ec92c4dbb1563dd42e53ee93c8a3aed205ee459b68d894"
CHECKER_SHA = "57abc8e0d462f907d564e5b334cd0f6b0ddd85b01348d1053e6fcfd853434aba"
FAMILY = "a-code_full_rust/"
PROTOCOL = {
    "dataset": DATASET, "property": "ML", "rcanary_commit": UPSTREAM, "image_id": IMAGE,
    "toolchain": "nightly-2024-10-12", "solver": "Z3 4.8.12", "timeout_seconds": rcanary_runner.TIMEOUT,
    "repetitions": 1, "parallel_projects": 1, "network": "none",
    "RAP_LOG": "trace", "RAP_CLEAN": "true", "RAP_RECURSIVE": "none",
    "positive_diagnostic": "RCanary: Leak Function: Unsat",
}


def require(condition, message):
    if not condition:
        raise Blocked(message)


def verify(directory, digest, required=()):
    manifest = directory / "SHA256SUMS"
    require(sha(manifest) == digest, f"manifest digest mismatch at {directory}")
    raw = check_manifest(directory, manifest)
    entries = {Path(name).as_posix(): digest for name, digest in raw.items()}
    require(len(entries) == len(raw), f"duplicate manifest path at {directory}")
    require(set(required) <= entries.keys(), f"unsealed required files at {directory}")
    return entries


def cohort(path):
    require(sha(path) == COHORT_SHA, "incompatible rCanary cohort manifest")
    require(sha(ROOT / QUERIES["ML"][0]) == ML_SHA, "local ML query differs from the frozen fingerprint")
    subjects = unique(load(path), lambda row: row["target_id"])
    _, _, targets, truth, _ = dataset_extension.metadata(DATASET)
    require(subjects.keys() == {name for name in targets if name.startswith(FAMILY)},
            "incompatible pure Rust cohort")
    for name, row in subjects.items():
        require(reporting.binary(row["expected_ml"]) is truth[name, "ML"], f"frozen oracle mismatch for {name}")
    return subjects


def select_ml(rows, subjects):
    selected = unique((r for r in rows if r["target_id"].startswith(FAMILY)
                       and r["query_id"] == "ML" and r["repetition"] == 1), lambda row: row["target_id"])
    require(selected.keys() == subjects.keys(), "missing or unexpected CQPL ML observations")
    for name, row in selected.items():
        require(row["primary"] is True and row["property"] == "ML" and row["query_sha256"] == ML_SHA,
                f"incompatible CQPL ML query for {name}")
        require(row["ground_truth"] is reporting.binary(subjects[name]["expected_ml"]),
                f"ground-truth mismatch for {name}")
        require(row["execution_status"] == "OK" and type(row["operational_detection"]) is bool
                and detection(row["result"], row["subresult"], row["finding_count"])[0] is row["operational_detection"],
                f"unavailable or inconsistent CQPL ML observation for {name}")
    return selected


def bind(run, digest, revision, subjects):
    verify(run, digest, ("dataset-freeze.json", "provenance.json", "preflight.json", "raw/rq1/records.json"))
    require(sha(run / "dataset-freeze.json") == DATASET_SHA, "incompatible dataset freeze")
    provenance = load(run / "provenance.json")
    require(provenance["status"] == "completed" and provenance["git_revision"] == revision
            and provenance["configuration"]["dataset"] == DATASET and not provenance["git_status_porcelain"],
            "incompatible CQPL campaign provenance")
    binaries = load(run / "preflight.json")["inputs"]["installation"]["verified_files"]
    require(binaries["libexec/crema"] == CREMA_SHA and binaries["bin/cqpl_checker"] == CHECKER_SHA,
            "incompatible CQPL installation")
    return select_ml(load(run / "raw/rq1/records.json")["queries"], subjects)


def subject_path(preflight, row):
    subject = preflight / "subjects" / row["target_id"].replace("/", "__")
    if (not subject.resolve().is_relative_to(preflight.resolve())
            or source_tree_sha(subject) != row["source_tree_sha256"]
            or sha(subject / "Cargo.toml") != row["cargo_manifest_sha256"]
            or sha(subject / "Cargo.lock") != row["cargo_lock_sha256"]):
        raise ValueError(f"source or lockfile drift for {row['target_id']}")
    return subject


def check_inputs(preflight, subjects):
    verify(preflight, PREFLIGHT_SHA, ("ready-manifest.json", "preflight-summary.json", "cached-crates.sha256"))
    receipt = load(preflight / "preflight-summary.json")
    require(receipt["ready"] == len(subjects) and receipt["blocked"] == 0 and receipt["image_id"] == IMAGE
            and receipt["execution_manifest_sha256"] == COHORT_SHA, "incompatible preflight receipt")
    cache = preflight / "cargo-home"
    check_manifest(cache, preflight / "cached-crates.sha256")
    require(source_tree_sha(cache) == CACHE_TREE_SHA, "offline Cargo cache drift")
    ready = unique(load(preflight / "ready-manifest.json"), lambda row: row["target_id"])
    require(ready.keys() == subjects.keys(), "preflight cohort mismatch")
    for name, row in ready.items():
        original = subjects[name]
        require(row["status"] == "READY" and all(row[k] == original[k] for k in (
            "cargo_plan_sha256", "cargo_args", "resolved_features", "cargo_target", "cargo_kind",
            "source_tree_sha256", "cargo_lock_sha256", "expected_ml")), f"Cargo plan mismatch for {name}")
        metadata = preflight / "raw" / name.replace("/", "__") / "metadata.stdout"
        require(sha(metadata) == row["metadata_sha256"], f"Cargo metadata mismatch for {name}")
        subject_path(preflight, original)
    return list(ready.values())


def verify_image(reference):
    actual = subprocess.check_output(
        ["docker", "image", "inspect", "--format", "{{.Id}} {{.Os}}/{{.Architecture}}", reference], text=True).strip()
    require(actual == f"{IMAGE} linux/amd64", "rCanary image identity or platform mismatch")
    return IMAGE


def write_report(out, records, subjects, cqpl):
    by_name = unique(records, lambda row: row["target_id"])
    require(by_name.keys() == subjects.keys(), "missing or unexpected rCanary observations")
    cells = []
    for name, record in by_name.items():
        frozen = subjects[name]
        truth = reporting.binary(frozen["expected_ml"])
        predicted = record["rcanary_prediction"]
        ok = record["status"] == "OK"
        require(reporting.binary(record["expected_ml"]) is truth, f"rCanary oracle mismatch for {name}")
        require((ok and type(predicted) is bool) or (not ok and predicted is None),
                f"invalid rCanary prediction availability for {name}")
        cells.append(reporting.cell(name, "ML", truth, cqpl[name]["operational_detection"], predicted,
                                    ok, record["status"]))
    reporting.render_table(out, "rq2_rcanary_projects", list(cells[0]), [list(c.values()) for c in cells])
    paired = [r for r in cells if r["paired"]]
    metrics = [["ML", label, *reporting.metrics(r[f"{role}_classification"] for r in paired)]
               for role, label in (("cqpl", "CQPL"), ("baseline", "rCanary"))]
    reporting.render_table(out, "rq2_rcanary_by_property",
                           ["Property", "Tool", "TP", "FP", "TN", "FN", "Precision", "Recall", "Accuracy", "F1"], metrics)
    save(out / "rq2_rcanary_coverage.json", {
        "eligible_projects": len(cells), "paired_projects": len(paired),
        "status_counts": dict(Counter(r["baseline_status"] for r in cells)),
        "unavailable": [r["target_id"] for r in cells if not r["paired"]],
    })


def replay(campaign, digest, subjects, cqpl, binding):
    entries = verify(campaign, digest)
    prefix = "results/" if "results/protocol.json" in entries else ""
    require({prefix + "protocol.json", prefix + "records.json"} <= entries.keys(), "unsealed campaign records")
    protocol = load(campaign / (prefix + "protocol.json"))
    require(all(protocol.get(k) == v for k, v in PROTOCOL.items()) and protocol["status"] == "COMPLETED"
            and protocol["crema_commit"] == binding["crema_commit"], "incompatible rCanary execution protocol")
    records = load(campaign / (prefix + "records.json"))
    require(protocol["record_count"] == len(records), "rCanary receipt record count mismatch")
    if prefix:
        required = ["binding/" + name for name in
                    ("SHA256SUMS", "freeze-provenance.json", "paper-crema-ml-records.json", "execution-manifest.json")]
        require(set(required) <= entries.keys(), "unsealed historical rCanary binding")
        verify(campaign / "binding", protocol["freeze_manifest_sha256"], [p.split("/")[-1] for p in required[1:]])
        historical = load(campaign / required[1])
        require(historical["reference_campaign_manifest_sha256"] == binding["cqpl_manifest_sha256"]
                and historical["dataset_freeze_sha256"] == DATASET_SHA and historical["ml_query_sha256"] == ML_SHA
                and historical["paper_evaluation_records_sha256"] == binding["cqpl_records_sha256"]
                and entries[required[3]] == COHORT_SHA and protocol["preflight_manifest_sha256"] == PREFLIGHT_SHA
                and entries[required[2]] == protocol["crema_records_sha256"]
                and load(campaign / required[2]) == cqpl, "historical rCanary binding mismatch")
    else:
        require(all(protocol.get(k) == v for k, v in binding.items()), "rCanary campaign binding mismatch")
    for record in records:
        name = record["target_id"]
        original = subjects[name]
        tag = name.replace("/", "__")
        log_name = f"{prefix}raw/{tag}/output.log"
        require(entries.get(log_name) == record["raw_log_sha256"], f"unsealed raw log for {name}")
        require(all(record.get(k) == original[k] for k in ("source_tree_sha256", "cargo_lock_sha256",
                    "cargo_plan_sha256", "origin")), f"source binding mismatch for {name}")
        if prefix:
            require(record["crema_prediction"] is cqpl[name]["operational_detection"],
                    f"historical CQPL prediction mismatch for {name}")
        text = (campaign / log_name).read_text(errors="replace")
        checked, _ = rcanary_runner.interpret(text, original, record["exit_code"],
                                              record.get("watchdog_timeout", False), record["input_integrity"])
        require(all(record.get(k) == v for k, v in checked.items()), f"raw log disagrees with record for {name}")
    return records


def implementation_receipt():
    def git(*args):
        return subprocess.check_output(["git", "-C", str(ROOT), *args], text=True,
                                       stderr=subprocess.DEVNULL).splitlines()

    try:
        revision = git("rev-parse", "HEAD")[0]
        dirty = git("status", "--porcelain")
    except (OSError, subprocess.SubprocessError):
        revision, dirty = None, None
    return {"artifact_revision": revision, "artifact_git_status": dirty,
            "artifact_sources": {name: sha(ROOT / name) for name in
                                 ("artifact.py", "evaluation/rcanary.py", "evaluation/rcanary_runner.py")}}


def main(argv):
    parser = argparse.ArgumentParser(prog="artifact.py rcanary", description=__doc__)
    parser.add_argument("mode", choices=("prepare", "preflight", "execute", "report"))
    parser.add_argument("--cohort", type=Path, required=True, help="frozen execution-manifest.json")
    parser.add_argument("--preflight", type=Path, help="unpacked historical preflight bundle")
    parser.add_argument("--image", default=baselines_run.image("rcanary"),
                        help="local image reference (default: %(default)s)")
    parser.add_argument("--cqpl-run", type=Path)
    parser.add_argument("--cqpl-manifest-sha256")
    parser.add_argument("--scientific-revision")
    parser.add_argument("--campaign", type=Path)
    parser.add_argument("--campaign-manifest-sha256")
    parser.add_argument("--output", type=Path)
    args = parser.parse_args(argv)
    if args.mode != "report" and not args.preflight:
        parser.error("--preflight is required")
    if args.mode != "prepare" and not all((args.cqpl_run, args.cqpl_manifest_sha256, args.scientific_revision)):
        parser.error("CQPL run, manifest digest and scientific revision are required")
    if args.mode in ("execute", "report") and not args.output:
        parser.error("--output is required")
    if args.mode == "report" and not all((args.campaign, args.campaign_manifest_sha256)):
        parser.error("campaign and campaign manifest digest are required")
    try:
        subjects = cohort(args.cohort)
        if args.mode != "report":
            preflight = args.preflight.resolve()
            ready = check_inputs(preflight, subjects)
        if args.mode == "prepare":
            print(f"Verified offline inputs for {len(ready)} rCanary projects")
            return 0
        cqpl = bind(args.cqpl_run, args.cqpl_manifest_sha256, args.scientific_revision, subjects)
        binding = dict(crema_commit=args.scientific_revision, cqpl_manifest_sha256=args.cqpl_manifest_sha256,
                       dataset_freeze_sha256=DATASET_SHA, query_sha256=ML_SHA, cohort_sha256=COHORT_SHA,
                       cqpl_records_sha256=sha(args.cqpl_run / "raw/rq1/records.json"),
                       preflight_manifest_sha256=PREFLIGHT_SHA)
        if args.mode == "report":
            records = replay(args.campaign, args.campaign_manifest_sha256, subjects, cqpl, binding)
        else:
            image = verify_image(args.image)
            if args.mode == "preflight":
                print(f"Verified CQPL binding, local image and offline inputs for {len(ready)} projects")
                return 0
        out = args.output.resolve()
        out.mkdir()
        if args.mode == "execute":
            protocol = dict(PROTOCOL, **binding, **implementation_receipt(),
                            image_reference=args.image, status="RUNNING")
            save(out / "protocol.json", protocol)
            try:
                records = rcanary_runner.execute(out, ready, subjects, preflight / "cargo-home", image,
                                                lambda row: subject_path(preflight, row))
            except BaseException:
                save(out / "protocol.json", dict(protocol, status="INCOMPLETE"))
                seal(out)
                raise
            save(out / "protocol.json", dict(protocol, status="COMPLETED", record_count=len(records)))
        else:
            save(out / "provenance.json", dict(binding, **implementation_receipt(),
                                              campaign_manifest_sha256=args.campaign_manifest_sha256))
        write_report(out, records, subjects, cqpl)
        seal(out)
        check_manifest(out, out / "SHA256SUMS")
        print(out)
        return 0
    except (Blocked, OSError, ValueError, KeyError, subprocess.SubprocessError) as error:
        parser.exit(2, f"rCanary: {error}\n")
