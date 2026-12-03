"""Approved extension inputs and explicit, evidence-bound dataset activation."""
import difflib
import hashlib
import zipfile
from collections import Counter, defaultdict
from pathlib import Path, PurePosixPath

from evaluation import cqpl_run as cqpl
from evaluation.rq1.scripts.report_rq1_tables import COUNT_FOR, load_oracle
from evaluation.run_io import ROOT, Blocked, check_manifest, load, rows, sha, unique

HISTORICAL = "publication-175"
EXTENSION = "extension-v1"
DIRECTORY = ROOT / "evaluation/datasets" / EXTENSION
TOOLS = ("ffichecker", "rusty", "pincer", "mirilli")
PROTOCOL = "extension-pair-observed-v1"
ARCHIVES = {
    "RUSTY": ("rusty-master.zip", "4a897837d6e0ec61704c715af95568ef4d8f9ef56a25132cebcbe0ed2fa2283b"),
    "FFIChecker": ("rust-ffi-checker-master.zip", "a3977c28a1df1112b51b1bc6db64f66ec5ab3650986179c506684e0b61e96c88"),
    "MiriLLI": ("demo.zip", "78931e318c6fd14c300a31471b910f9a313230f69bcbd120dc4bf26bd4a7f025"),
}
ORACLE_SHA = "6a191f753d74fa49ed48418e5af81f70bfaf89408782473f1a25f7147af2854a"
C_ROOT = "a-code_c_to_rust_alloc/ffichecker_rust-in-c-uaf"


def metadata(dataset_id=EXTENSION):
    from evaluation import safeffi_inputs
    if dataset_id == safeffi_inputs.ID:
        return safeffi_inputs.metadata()
    config = load(DIRECTORY / "dataset.json")
    verified = check_manifest(DIRECTORY, DIRECTORY / "SHA256SUMS")
    if config != {"dataset": EXTENSION, "protocol": PROTOCOL, "status": "CANDIDATE_NOT_FROZEN"}:
        raise Blocked("unexpected extension configuration")
    manifest = rows(DIRECTORY / "CANDIDATE_MANIFEST.tsv")
    candidates = unique((r for r in manifest if r["inclusion_status"] == "CANDIDATE"),
                        lambda r: r["target_id"])
    approved = unique(rows(DIRECTORY / "APPROVED_ANNOTATIONS.csv", ","), lambda r: r["test_name"])
    eligibility = unique(load(DIRECTORY / "TECHNICAL_ELIGIBILITY.json"), lambda r: r["target_id"])
    if (len(manifest) != 31 or len(candidates) != 20 or candidates.keys() != approved.keys()
            or candidates.keys() != eligibility.keys() or
            any(r["status"] != "UNVALIDATED" for r in eligibility.values())):
        raise Blocked("extension approval or eligibility inventory differs")
    base = cqpl.rq1_targets()
    targets = (DIRECTORY / "TARGETS.txt").read_text().splitlines()
    if len(targets) != 195 or len(set(targets)) != 195 or set(targets) != set(base) | candidates.keys():
        raise Blocked("extension target inventory differs")
    if sha(cqpl.ORACLE) != ORACLE_SHA:
        raise Blocked("historical oracle bytes differ")
    base_bytes = cqpl.ORACLE.read_bytes()
    additions = (DIRECTORY / "APPROVED_ANNOTATIONS.csv").read_bytes().split(b"\n", 1)[1]
    if (DIRECTORY / "ORACLE_195_CANDIDATE.csv").read_bytes() != base_bytes + additions:
        raise Blocked("extended oracle is not the historical oracle plus approved records")
    truth = load_oracle(cqpl.ORACLE)
    for target, row in approved.items():
        candidate = candidates[target]
        if (row["review_status"] != "RESEARCHER_APPROVED" or
                any(row[col] != candidate[col] for col in COUNT_FOR.values())):
            raise Blocked(f"approval differs from the draft inventory for {target}")
        truth.update({(target, prop): int(row[col]) > 0 for prop, col in COUNT_FOR.items()})
    return manifest, candidates, targets, truth, verified


def fingerprint(args):
    if getattr(args, "dataset", HISTORICAL) == HISTORICAL:
        return {"id": HISTORICAL}
    from evaluation import safeffi_inputs
    if args.dataset == safeffi_inputs.ID:
        return {"id": args.dataset, "protocol": safeffi_inputs.PROTOCOL,
                "candidate_sha256": sha(safeffi_inputs.DIRECTORY / "SHA256SUMS"),
                "freeze_sha256": sha(args.dataset_freeze) if args.dataset_freeze else None}
    return {"id": EXTENSION, "protocol": PROTOCOL,
            "candidate_sha256": sha(DIRECTORY / "SHA256SUMS"),
            "freeze_sha256": sha(args.dataset_freeze) if args.dataset_freeze else None}


def require_identity(expected, provenance):
    if provenance.get("dataset", {"id": HISTORICAL}) != expected:
        raise Blocked("dataset identity differs from sealed receipt")


def active_targets(args):
    from evaluation import safeffi_inputs
    if getattr(args, "dataset", EXTENSION) == safeffi_inputs.ID:
        return safeffi_inputs.active_targets(args)
    _, candidates, targets, _, _ = metadata()
    if args.compatibility:
        return list(candidates)
    if not args.dataset_freeze:
        raise Blocked("extension is not frozen; use --compatibility for candidate validation")
    freeze = load(args.dataset_freeze)
    if (freeze.get("dataset") != EXTENSION or freeze.get("protocol") != PROTOCOL
            or freeze.get("candidate_sha256") != sha(DIRECTORY / "SHA256SUMS")
            or freeze.get("eligibility_policy") != "prospective-observed-v1"
            or not str(freeze.get("approved_by", "")).strip()):
        raise Blocked("extension freeze lacks explicit approval, dataset identity or eligibility policy")
    decisions = freeze["decisions"]
    if set(decisions) != candidates.keys():
        raise Blocked("freeze must explicitly decide every approved candidate")
    receipt = Path(freeze["compatibility_run"]).resolve()
    verified = check_manifest(receipt, receipt / "SHA256SUMS")
    if (freeze["compatibility_manifest_sha256"] != sha(receipt / "SHA256SUMS")
            or not {"raw/compatibility.json", "provenance.json"} <= verified.keys()):
        raise Blocked("freeze must identify sealed compatibility evidence")
    provenance = load(receipt / "provenance.json")
    require_identity(dict(fingerprint(args), freeze_sha256=None), provenance)
    evidence = load(receipt / "raw/compatibility.json")
    if (provenance.get("mode") != "compatibility" or provenance.get("status") != "completed"
            or set(evidence["native"]) != candidates.keys() or
            any(set(evidence["baselines"].get(tool, {})) != candidates.keys() for tool in TOOLS)):
        raise Blocked("freeze requires compatibility evidence for all approved candidates and tools")
    for name, decision in decisions.items():
        if decision.get("status") not in {"ADMITTED", "TECHNICALLY_EXCLUDED"} or not decision.get("reason"):
            raise Blocked(f"freeze lacks a technical decision or reason for {name}")
        measured = evidence["native"][name].get("status")
        if ((decision["status"] == "ADMITTED") != (measured == "COMPATIBLE")
                and not (measured == "COMPATIBLE" and decision["status"] == "TECHNICALLY_EXCLUDED"
                         and decision.get("additional_technical_evidence"))):
            raise Blocked(f"freeze decision inconsistent with technical evidence for {name}")
    return [n for n in targets if n not in decisions or decisions[n]["status"] == "ADMITTED"]


def verified_sources(archives):
    manifest, _, _, _, _ = metadata()
    inventory = defaultdict(dict)
    for row in rows(DIRECTORY / "SOURCE_FILES_SHA256.tsv"):
        key = row["source_dataset"], row["upstream_case"]
        rel = row["relative_path"]
        if rel in inventory[key] or PurePosixPath(rel).is_absolute() or ".." in PurePosixPath(rel).parts:
            raise Blocked(f"invalid source inventory path: {key}/{rel}")
        inventory[key][rel] = row
    if set(inventory) != {(r["source_dataset"], r["upstream_case"]) for r in manifest}:
        raise Blocked("source inventory differs from the candidate manifest")
    result = {}
    for origin, (filename, expected) in ARCHIVES.items():
        path = archives.get(origin)
        if path is None and origin == "MiriLLI":
            continue  # Excluded variants are never staged for execution.
        if not path or sha(path) != expected:
            raise Blocked(f"provide the checksum-pinned {filename}")
        with zipfile.ZipFile(path) as archive:
            members = [item.filename for item in archive.infolist() if not item.is_dir()]
            if len(members) != len(set(members)):
                raise Blocked(f"duplicate ZIP members in {filename}")
            for row in (r for r in manifest if r["source_dataset"] == origin):
                key = origin, row["upstream_case"]
                prefix = row["source_path"]
                files = inventory[key]
                actual = {member for member in members if member.startswith(prefix)}
                if (row["archive_sha256"] != expected or row["source_archive"] != filename
                        or actual != {prefix + rel for rel in files}):
                    raise Blocked(f"archive inventory differs: {key}")
                data = {}
                for rel, item in files.items():
                    raw = archive.read(prefix + rel)
                    if item["archive_member"] != prefix + rel or hashlib.sha256(raw).hexdigest() != item["sha256"]:
                        raise Blocked(f"source digest differs: {key}/{rel}")
                    data[rel] = raw
                digest = hashlib.sha256("".join(f"{files[p]['sha256']}  {p}\n" for p in sorted(files)).encode()).hexdigest()
                if digest != row["source_sha256"]:
                    raise Blocked(f"candidate tree digest differs: {key}")
                result[key] = data
    return result


def sources_for(args):
    return verified_sources({"RUSTY": args.rusty_upstream, "FFIChecker": args.ffichecker_upstream})


def stage_sources(args, destination, selected, sources=None):
    """Materialize verified originals and tool-specific packaging outside the checkout."""
    from evaluation import external_run
    sources = sources_for(args) if sources is None else sources
    _, candidates, _, _, _ = metadata()
    provenance = {}
    for target in selected:
        row = candidates.get(target)
        if row is None:
            continue
        origin, case = row["source_dataset"], row["upstream_case"]
        raw = sources[origin, case]
        original = destination / "original" / target
        write_files(original, raw)
        variants = {}
        common = raw
        if origin == "RUSTY":
            relocated = {"src/" + k: v for k, v in raw.items()}
            native = external_run.prepare(case, destination / "historical-rusty-packaging", relocated)
            common = {p.relative_to(native).as_posix(): p.read_bytes() for p in native.rglob("*") if p.is_file()}
            # Historical RUSTY adapter inputs are also checked in their entirety.
            legacy = dict(relocated)
            for name in ("Cargo.toml", "Cargo.lock", "build.rs"):
                legacy[name] = (external_run.EXTERNAL / "comparison" / (name + ".rusty")).read_bytes()
            expected = {r["relative_path"]: r["sha256"] for r in load(
                ROOT / "reference-results/rq2/rusty-external/paired/rusty/INPUT_SHA256SUMS.json")
                if r["case_id"] == case}
            if {k: hashlib.sha256(v).hexdigest() for k, v in legacy.items()} != expected:
                raise Blocked(f"historical RUSTY packaging differs for {case}")
            if common["Cargo.toml"].count(b"[lib]") != 1:
                raise Blocked(f"expected a single RUSTY library target for {case}")
            binary = {**common, "Cargo.toml": common["Cargo.toml"].replace(b"[lib]", b"[[bin]]", 1)}
            variants = {"rusty": legacy, "ffichecker": legacy, "mirilli": binary, "pincer": binary}
        packages = {}
        for tool, files in {"native": common, **{t: variants.get(t, common) for t in TOOLS}}.items():
            write_files(destination / tool / target, files)
            packages[tool] = {"sha256": {p: hashlib.sha256(b).hexdigest() for p, b in files.items()},
                              "patch": packaging_diff(raw, files, tool) if origin == "RUSTY" else ""}
        provenance[target] = {"origin": origin, "case": case, "archive_sha256": row["archive_sha256"],
                              "source_path": row["source_path"], "source_sha256": row["source_sha256"],
                              "packages": packages}
    expected = load(DIRECTORY / "PACKAGING_PROVENANCE.json")
    if any(record != expected[target] for target, record in provenance.items()):
        raise Blocked("extension packaging differs from the verified source and adaptation inventory")
    if args.compatibility:
        write_files(destination / "original" / C_ROOT, sources["FFIChecker", "rust-in-c-uaf"])
    return provenance



def packaging_diff(original, files, tool):
    moves = ["diff --git a/{0} b/src/{0}\nsimilarity index 100%\nrename from {0}\nrename to src/{0}\n"
             .format(name) for name, raw in sorted(original.items()) if files.get("src/" + name) == raw]
    added = [line for name in ("Cargo.toml", "Cargo.lock", "build.rs")
             for line in difflib.unified_diff([], files[name].decode().splitlines(keepends=True),
                                             fromfile="/dev/null", tofile=tool + "/" + name)]
    return "".join(moves + added)

def write_files(root, files):
    root.mkdir(parents=True)
    for name, raw in files.items():
        path = root / name
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_bytes(raw)


def baseline_references(targets, truth, schema, selected):
    result = {}
    for tool in selected:
        result[tool] = []
        for name in targets:
            if tool in ("rusty", "ffichecker") and name.startswith("a-code_full_rust/"):
                continue
            for prop in schema["property_order_by_baseline"][tool]:
                if prop == "Overall":
                    continue
                props = ("UAF", "ALLOC_MISMATCH") if prop == "UAF/AM" else (
                    "ALLOC_MISMATCH" if prop == "AM" else prop,)
                result[tool].append({"target_id": name, "property": prop,
                                     "ground_truth": any(truth[name, p] for p in props)})
    return result
