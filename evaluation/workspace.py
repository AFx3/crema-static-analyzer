"""Workspace-local tool configuration and sealed preparation registration."""
import os
from pathlib import Path

from evaluation import dataset_extension as dataset
from evaluation.run_io import ROOT, Blocked, check_manifest, load, save, sha

POINTER = ROOT / ".cqpl-workspace.json"
ALLOWED = {"--rq3-archive", "--rusty-paired-archive", "--rusty-upstream", "--rusty-cache",
           "--pincer-cache", "--mirilli-cache", "--cargo-home", "--ffichecker-upstream"}


def receipt(path):
    path = Path(path).resolve()
    run = path.parent
    verified = check_manifest(run, run / "SHA256SUMS")
    if path.name != "prepared.json" or not {"prepared.json", "provenance.json"} <= verified.keys():
        raise Blocked(f"unsealed preparation receipt: {path}")
    metadata = load(run / "provenance.json")
    data = load(path)
    if metadata.get("mode") != "prepare" or metadata.get("status") != "completed":
        raise Blocked(f"preparation did not complete: {path}")
    if not isinstance(data.get("blockers"), list) or data["blockers"]:
        raise Blocked(f"preparation has blockers: {path}")
    values = data.get("reuse_argv")
    if (not isinstance(values, list) or len(values) % 2 or any(not isinstance(v, str) for v in values)
            or any(v not in ALLOWED for v in values[::2]) or len(set(values[::2])) != len(values[::2])):
        raise Blocked(f"malformed preparation arguments: {path}")
    questions = metadata.get("questions")
    baselines = metadata.get("baselines")
    if not isinstance(questions, list) or not isinstance(baselines, list):
        raise Blocked(f"missing preparation scope: {path}")
    return {"path": str(path), "manifest_sha256": sha(run / "SHA256SUMS"),
            "questions": questions, "baselines": baselines,
            "dataset": metadata.get("dataset", {"id": dataset.HISTORICAL}),
            "compatibility_preparation": metadata.get("compatibility_preparation", False), "values": dict(zip(values[::2], values[1::2]))}


def read(root):
    path = root / "configuration.json"
    if not path.exists():
        return {"version": 1, "environment": {}, "receipts": []}
    data = load(path)
    if data.get("version") != 1 or not isinstance(data.get("receipts"), list) or not isinstance(data.get("environment"), dict):
        raise Blocked(f"invalid workspace configuration: {path}")
    return data


def write(root, data):
    root.mkdir(parents=True, exist_ok=True)
    save(root / "configuration.json", data)


def register(root, paths, environment=None, clear=False):
    data = read(root)
    existing = {} if clear else {r["path"]: r for r in data["receipts"]}
    for path in paths:
        entry = receipt(path)
        # Keep distinct receipts for conflict detection and provenance.
        existing[entry["path"]] = {key: entry[key] for key in ("path", "manifest_sha256", "questions", "baselines", "dataset", "compatibility_preparation")}
    data["receipts"] = list(existing.values())
    if environment:
        data["environment"].update(environment)
    write(root, data)
    return data


def apply_environment(data):
    for name in ("RUSTUP_HOME", "CARGO_HOME", "CREMA_CLANG"):
        value = data["environment"].get(name)
        if value and not os.environ.get(name):
            if not Path(value).exists():
                raise Blocked(f"configured {name} is unavailable: {value}; rerun --configure")
            os.environ[name] = value


def resolve(args, data, questions, selected):
    requested = set(questions)
    selected = set(selected)
    entries = []
    identity = dataset.fingerprint(args)
    compatibility = getattr(args, "compatibility", False)
    for stored in data["receipts"]:
        if (stored.get("dataset", {"id": dataset.HISTORICAL}) != identity or
                stored.get("compatibility_preparation", False) != compatibility):
            continue
        relevant = bool(requested.intersection(stored.get("questions", ())) - {"rq2"})
        relevant |= "rq2" in requested and bool(selected.intersection(stored.get("baselines", ())))
        if not relevant:
            continue
        try:
            item = receipt(stored["path"])
        except (OSError, ValueError, KeyError) as error:
            raise Blocked(f"registered preparation is unavailable: {stored['path']}: {error}") from error
        if item["manifest_sha256"] != stored["manifest_sha256"]:
            raise Blocked(f"registered preparation changed: {stored['path']}")
        if (item["questions"] != stored["questions"] or item["baselines"] != stored["baselines"] or
                item["dataset"] != identity or item["compatibility_preparation"] != compatibility):
            raise Blocked(f"registered preparation scope changed: {stored['path']}")
        entries.append(item)
    if data["environment"] or data["receipts"]:
        for baseline in selected:
            if not any(baseline in item["baselines"] for item in entries):
                raise Blocked(f"missing {baseline} preparation; run python3 artifact.py --rq rq2 --baseline {baseline} --prepare")
        if "rq3" in requested and not any("rq3" in item["questions"] for item in entries) and not args.rq3_archive:
            raise Blocked("missing RQ3 preparation; run python3 artifact.py --rq rq3 --prepare")
    scopes = {"benchmark": [], "rq3": [], "rusty-external": []}
    candidates = {}
    for entry in entries:
        values = entry["values"]
        for flag, value in values.items():
            if flag == "--cargo-home":
                if "rq1" in entry["questions"] or any(b != "rusty-external" for b in entry["baselines"]):
                    scopes["benchmark"].append(value)
                if "rq3" in entry["questions"]:
                    scopes["rq3"].append(value)
                if "rusty-external" in entry["baselines"]:
                    scopes["rusty-external"].append(value)
            else:
                candidates.setdefault(flag, set()).add(value)
    for flag, choices in candidates.items():
        attr = flag[2:].replace("-", "_")
        explicit = getattr(args, attr)
        if explicit is not None:
            continue
        if len(choices) > 1:
            raise Blocked(f"conflicting prepared {flag} paths: {', '.join(sorted(choices))}; select with {flag}")
        setattr(args, attr, Path(next(iter(choices))))
    homes = {}
    for scope, choices in scopes.items():
        if args.explicit_cargo_home:
            homes[scope] = str(args.cargo_home)
        else:
            distinct = set(choices)
            if len(distinct) > 1:
                raise Blocked(f"conflicting prepared Cargo homes for {scope}: {', '.join(sorted(distinct))}; use --cargo-home")
            homes[scope] = next(iter(distinct), str(args.cargo_home))
    args.cargo_homes = homes
    args.preparation_receipts = [{"path": x["path"], "manifest_sha256": x["manifest_sha256"],
                                  "questions": x["questions"], "baselines": x["baselines"]} for x in entries]
    required = set()
    if "rq1" in requested or any(b != "rusty-external" for b in selected):
        required.add("benchmark")
    if "rq3" in requested:
        required.add("rq3")
    if "rusty-external" in selected:
        required.add("rusty-external")
    for scope in required:
        path = homes[scope]
        if not Path(path).is_dir():
            raise Blocked(f"Cargo home for {scope} is unavailable: {path}; run python3 artifact.py --rq all --prepare --fetch-cargo")
