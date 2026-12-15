#!/usr/bin/env python3
"""Verify the sealed companion and optionally check a fresh reproduction."""
import argparse
from pathlib import Path
import re
import sys

sys.dont_write_bytecode = True
from reproduce import ROOT, PROFILE, REPO, MIR_FILTER, read, sha

EXPECTED_FIGURES = (
    "Call Ret1 Ret2 CallFFI CallFFIUB",
    "New NewMV DrpOwn",
    "Goto Seq SwitchInt RdS RdH",
    "IntoRaw FromRaw FromRawUb1 FromRawUb2 FromRawUb3 DropRaw DropMove DropErr",
    "ReadRaw ReadUB1 ReadUB2 ReadUB3 WriteStack WriteHeapMutBox WriteStackRaw WriteHeapRaw WriteRawUB",
)
HEADINGS = ("Rule", "Rust example", "MIR correspondence", "Concrete pre-state", "Premises",
            "Concrete transition", "Concrete post-state", "Official Rust documentation", "Reproduction")
FIGURE = re.compile(r"\\begin\{mathpar\}(.*?)\\end\{mathpar\}.*?\\label\{(fig:operational_semantics_\d)\}", re.S)
RULE = re.compile(r"\\inferrule\b(?:(?!\\inferrule).)*?\[\\textsc\{(\w+)\}\]", re.S)


def require(condition, message):
    if not condition:
        raise ValueError(message)


def verify_files(root, files):
    for name, digest in files.items():
        path = root / name
        require(not Path(name).is_absolute() and path.resolve().is_relative_to(root.resolve())
                and not path.is_symlink() and path.is_file() and sha(path) == digest,
                f"{root.name}: missing or changed {name}")


def verify_seal():
    seal = ROOT / "SHA256SUMS"
    excluded = {seal, ROOT / "README.md"}
    files = {}
    for line in seal.read_text().splitlines():
        digest, name = line.split("  ", 1)
        require(name not in files and Path(name).as_posix() == name, f"duplicate or noncanonical path {name}")
        files[name] = digest
    actual = {p.relative_to(ROOT).as_posix() for p in ROOT.rglob("*") if p not in excluded and p.is_file()}
    require(actual == files.keys(), "SHA256SUMS inventory differs from the distributed files")
    verify_files(ROOT, files)


def formal_inventory(manifest):
    source = manifest["specification"]
    verify_files(ROOT, {source["path"]: source["sha256"]})
    figures = FIGURE.findall((ROOT / source["path"]).read_text())
    require(len(figures) == len(EXPECTED_FIGURES), "expected five original figures")
    inventory = {}
    for i, ((body, label), expected) in enumerate(zip(figures, EXPECTED_FIGURES), 1):
        rules = list(RULE.finditer(body))
        require(label == f"fig:operational_semantics_{i}" and [r[1] for r in rules] == expected.split(),
                f"unexpected explicit rules in Figure {i}")
        for rule in rules:
            inventory[rule[1]] = (label, rule[0])
    require([row["name"] for row in manifest["rules"]] == list(inventory)
            and {p.name for p in ROOT.iterdir() if p.is_dir()} == inventory.keys(),
            "companion rule order or directory inventory differs from the paper")
    index = (ROOT / "RULE_INDEX.md").read_text()
    require(re.findall(r"(?m)^\| \[(\w+)\]\(\w+/README\.md\)", index) == list(inventory),
            "primary rule index is incomplete, duplicated or out of order")
    return inventory


def verify_location(path, evidence, loc):
    function, block = loc["function"], loc["block"]
    dump = (path / "mir" / f"{function}.mir").read_text()
    body = re.search(rf"(?ms)^    {re.escape(block)}:[^\n]*\n(.*?)^    \}}", dump)
    require(body and loc["instruction"] in [line.strip() for line in body[1].splitlines()],
            f"{path.name}: missing MIR instruction {function}::{block}")
    node = evidence[function]["blocks"][block]
    require(node["block_id"] == int(block[2:]), f"{path.name}: CREMA block id differs")
    if loc["kind"] == "statement":
        place, value = loc["instruction"].removesuffix(";").split(" = ", 1)
        detail = f"Assign(({place}, {value}))"
        matched = sum(row["details"] == detail for row in node["statements"]) == 1
    else:
        require(loc["kind"] == "terminator", f"{path.name}: unknown instruction kind")
        detail = loc["instruction"].removesuffix(";")
        matched = f"kind: {detail} }}" in node["terminator"]["details"]
    require(matched and detail == loc["crema_detail"], f"{path.name}: the CREMA record differs from the MIR")


def verify_acquisition(path, manifest, row, distributed):
    receipt = read(path / "provenance.json")
    specification = manifest["specification"]
    # Distributed dumps retain the specification binding from acquisition.
    expected_specification = specification["previous_snapshot_sha256" if distributed else "sha256"]
    require(receipt["status"] == row["status"] == "acquired" and receipt["execution"] == "compilation-only"
            and receipt["qualified"] == manifest["qualified"]
            and receipt["specification_sha256"] == expected_specification
            and receipt["source_sha256"] == row["source_sha256"]
            and receipt["figure"] == row["figure"] and receipt["name"] == row["name"],
            f"{path.name}: incompatible acquisition receipt")
    version = receipt["rustc_version"]
    require(f"commit-hash: {manifest['qualified']['rustc_revision']}\n" in version
            and "host: x86_64-unknown-linux-gnu\n" in version
            and "--locked" in receipt["cargo_lock_check_command"] and "--offline" in receipt["cargo_lock_check_command"],
            f"{path.name}: incompatible compiler or Cargo receipt")
    flags = manifest["extraction"]["crema_flags"]
    require(receipt["crema_command"][2:2 + len(flags)] == flags,
            f"{path.name}: CREMA profile arguments differ from the manifest")
    argv = receipt["phase_b_rustc_argv"]
    require("src/main.rs" in argv and row["package"] in argv and "-Zalways-encode-mir=yes" in argv
            and all(flag in argv for flag in receipt["compiler_flags"]) and MIR_FILTER in argv,
            f"{path.name}: expected qualified Phase B MIR dump command")
    recorded = receipt["artifacts_sha256"]
    require(row["artifacts_sha256"].keys() == recorded.keys(), f"{path.name}: MIR artifact inventory differs")
    verify_files(path, {**recorded, "extraction.log": receipt["extraction_log_sha256"]})
    if distributed:
        require(recorded == row["artifacts_sha256"] and receipt["extraction_log_sha256"] == row["extraction_log_sha256"]
                and receipt["locations"] == row["locations"] and receipt["evidence_level"] == row["evidence_level"],
                f"{path.name}: manifest/provenance disagreement")
    evidence = read(path / "mir/crema-blocks.json")
    require(evidence.keys() == set(row["functions"]), f"{path.name}: CREMA body inventory differs")
    for function in row["functions"]:
        body = evidence[function]["body_status"]
        require(body["diagnostic_name"] == function and body["mir_query"] == "optimized_mir"
                and body["local"] is True and body["body_status"] == "represented_body",
                f"{path.name}: unexpected CREMA body provider for {function}")
        for suffix, phase in ((".mir", "after runtime-optimized"), (".nll.mir", "0 nll")):
            relative = f"mir/{function}{suffix}"
            dump = (path / relative).read_text()
            require(dump.startswith(f"// MIR for `{function}` {phase}\n")
                    and re.search(rf"(?m)^fn {re.escape(function)}\(", dump)
                    and recorded[relative] == row["artifacts_sha256"][relative],
                    f"{path.name}: compiler body or phase differs for {relative}")
    for loc in row["locations"]:
        verify_location(path, evidence, loc)
    if "build.rs" in row["source_sha256"]:
        require("store_value" in read(path / "mir/ffi_functions.json")["ffi_functions"],
                f"{path.name}: missing CREMA foreign declaration")
        llvm = (path / "mir/ffi.ll").read_text()
        require(re.search(r"define [^\n]*@store_value\(", llvm) and
                "store i32 9," in llvm and "ret i32 3" in llvm,
                f"{path.name}: C evidence lacks the store and return")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--reproduced", type=Path, help="check the rule outputs in this reproduction directory")
    args = parser.parse_args()
    try:
        verify_seal()
        manifest = read(ROOT / "manifest.json")
        inventory = formal_inventory(manifest)
        require(sha(REPO / PROFILE) == manifest["qualified"]["profile_sha256"], "qualified profile differs")
        fresh = set()
        if args.reproduced:
            fresh = {p.name for p in args.reproduced.iterdir() if p.is_dir()}
            require(fresh and fresh <= inventory.keys(), "missing or unknown reproduced rule directory")
        for row in manifest["rules"]:
            name = row["name"]
            path = ROOT / name
            label, formal = inventory[name]
            fragment = (path / "rule.tex").read_text()
            require(row["figure"] == label and label in fragment
                    and fragment[fragment.index(r"\inferrule"):].rstrip() == formal,
                    f"{name}: rule excerpt differs from the paper snapshot")
            verify_files(path, row["source_sha256"])
            text = (path / "README.md").read_text()
            require(all(f"## {heading}\n" in text for heading in HEADINGS)
                    and all(loc["instruction"] in text for loc in row["locations"]),
                    f"{name}: missing rule documentation or instruction")
            verify_acquisition(path, manifest, row, distributed=True)
            if name in fresh:
                verify_acquisition(args.reproduced / name, manifest, row, distributed=False)
        bodies = sum(len(row["functions"]) for row in manifest["rules"])
        print(f"Verified {len(inventory)} rules, {bodies} runtime MIR bodies and {bodies} NLL dumps; "
              f"{len(fresh)} fresh reproductions checked.")
        return 0
    except (OSError, ValueError, KeyError) as error:
        parser.exit(1, f"Verification failed: {error}\n")


if __name__ == "__main__":
    sys.exit(main())
