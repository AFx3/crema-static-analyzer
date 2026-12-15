#!/usr/bin/env python3
"""Build standalone examples through the qualified CREMA Cargo wrapper."""
import argparse
import hashlib
import json
import os
from pathlib import Path
import re
import shutil
import stat
import subprocess
import sys
import tempfile

ROOT = Path(__file__).resolve().parent
REPO = ROOT.parent
PROFILE = "cqpl/analysis_profiles/full_memory_safety_v1.json"
MIR_FILTER = "-Zdump-mir=nll|runtime-optimized"


def sha(path):
    digest = hashlib.sha256()
    with path.open("rb") as stream:
        for chunk in iter(lambda: stream.read(1024 * 1024), b""):
            digest.update(chunk)
    return digest.hexdigest()


def read(path):
    return json.loads(path.read_text())


def save(path, data):
    path.write_text(json.dumps(data, indent=2, sort_keys=True) + "\n")


def only(items, label):
    values = list(items)
    if len(values) != 1:
        raise ValueError(f"{label}: expected one artifact, found {len(values)}")
    return values[0]


def validate_environment(prefix, manifest, log):
    qualified = manifest["qualified"]
    identities = {
        "libexec/crema": qualified["crema_sha256"],
        "bin/cqpl_checker": qualified["checker_sha256"],
        "share/cqpl/SHA256SUMS": qualified["installation_manifest_sha256"],
    }
    for path, digest in identities.items():
        if sha(prefix / path) != digest:
            raise ValueError(f"qualified installation fingerprint mismatch for {path}")
    if sha(REPO / PROFILE) != qualified["profile_sha256"]:
        raise ValueError("the measured CREMA profile has changed")
    env = os.environ.copy()
    for key in list(env):
        if ((key.startswith("CREMA_") and key != "CREMA_CLANG") or key.startswith("CARGO_") or
                key in {"RUSTC", "RUSTFLAGS", "RUSTC_WRAPPER", "RUSTC_WORKSPACE_WRAPPER",
                        "RUSTC_BOOTSTRAP", "RUSTUP_TOOLCHAIN", "LD_PRELOAD", "LD_LIBRARY_PATH", "LD_AUDIT",
                        "RUSTUP_AUTO_INSTALL"}):
            env.pop(key)
    env.update(RUSTUP_TOOLCHAIN=qualified["toolchain"], RUSTUP_AUTO_INSTALL="0",
               LC_ALL="C", CARGO_NET_OFFLINE="true")
    installed = subprocess.check_output(["rustup", "toolchain", "list"], env=env, text=True, timeout=30)
    if f"{qualified['toolchain']}-x86_64-unknown-linux-gnu" not in {line.split()[0] for line in installed.splitlines() if line}:
        raise ValueError(f"qualified toolchain is missing: {qualified['toolchain']}")
    rustc = Path(subprocess.check_output(
        ["rustup", "which", "rustc", "--toolchain", qualified["toolchain"]], env=env, text=True).strip())
    version = subprocess.check_output([rustc, "-vV"], env=env, text=True)
    if (f"commit-hash: {qualified['rustc_revision']}\n" not in version
            or sha(rustc) != qualified["rustc_sha256"]):
        raise ValueError("rustc differs from the measured toolchain")
    env["PATH"] = os.pathsep.join((str(rustc.parent), env.get("PATH", "")))
    command = ["bash", str(REPO / "scripts/verify.sh"), str(prefix)]
    subprocess.run(command, cwd=REPO, env=env, stdout=log, stderr=subprocess.STDOUT, check=True, timeout=60)
    return env, version


def prepare_ffi_installation(prefix, private_prefix):
    shutil.copytree(prefix, private_prefix)
    # SVF creates or updates extapi.pre.bc beside the copied extapi.bc.
    directory = private_prefix / "share/cqpl"
    directory.chmod(stat.S_IMODE(directory.stat().st_mode) | stat.S_IWUSR | stat.S_IXUSR)
    intermediate = directory / "extapi.pre.bc"
    if intermediate.exists():
        intermediate.chmod(0o600)


def acquire(prefix, base_env, version, manifest, rule, output):
    name = rule["name"]
    src = ROOT / name
    output.mkdir()
    with tempfile.TemporaryDirectory(prefix=f"cqpl-concrete-{name}-") as private:
        work = Path(private)
        subject = work / "subject"
        subject.mkdir()
        for relative, expected in rule["source_sha256"].items():
            source = src / relative
            if sha(source) != expected:
                raise ValueError(f"unexpected source bytes: {source}")
            target = subject / relative
            target.parent.mkdir(parents=True, exist_ok=True)
            shutil.copyfile(source, target)
        (subject / "Cargo.lock").chmod(0o444)
        run_prefix = prefix
        if "build.rs" in rule["source_sha256"]:
            run_prefix = work / "install"
            prepare_ffi_installation(prefix, run_prefix)
        for directory in ("scratch", "dump", "cargo-home"):
            (work / directory).mkdir()
        env = dict(base_env, CARGO_HOME=str(work / "cargo-home"), CREMA_SCRATCH_DIR=str(work / "scratch"),
                   CARGO_INCREMENTAL="0",
                   CARGO_ENCODED_RUSTFLAGS="\x1f".join((MIR_FILTER, f"-Zdump-mir-dir={work / 'dump'}")))
        lock_command = ["cargo", "metadata", "--locked", "--offline", "--format-version", "1"]
        flags = read(REPO / PROFILE)["crema_flags"]
        command = [str(run_prefix / "bin/crema"), str(subject), *flags,
                   "--cargo-kind", "bin", "--cargo-target", rule["package"],
                   "--annotated-icfg-out", str(work / "annotated.json")]
        receipt = {"name": name, "figure": rule["figure"], "source_sha256": rule["source_sha256"],
                   "qualified": manifest["qualified"], "specification_sha256": manifest["specification"]["sha256"],
                   "status": "incomplete", "cwd": str(subject), "crema_command": command,
                   "cargo_lock_check_command": lock_command, "rustc_version": version,
                   "compiler_flags": env["CARGO_ENCODED_RUSTFLAGS"].split("\x1f"), "execution": "compilation-only"}
        save(output / "provenance.json", receipt)
        with (output / "extraction.log").open("w") as log:
            subprocess.run(lock_command, env=env, cwd=subject, stdout=log, stderr=subprocess.STDOUT,
                           check=True, timeout=60)
            subprocess.run(command, env=env, cwd=subject, stdout=log, stderr=subprocess.STDOUT,
                           check=True, timeout=180)
        for relative, expected in rule["source_sha256"].items():
            if sha(subject / relative) != expected:
                raise ValueError(f"CREMA build changed {relative}")
        phases = only((work / "scratch").rglob("dep1-cargo-phases"), "CREMA Cargo phase directory")
        phase_a = phases / "phase-a-cargo.stderr"
        phase_b = phases / "phase-b-cargo.stderr"
        wrapper_log = phases / "phase-b-rustc-argv.jsonl"
        invocation = only((row for line in wrapper_log.read_text().splitlines()
                           if (row := json.loads(line))["phase"] == "phase_b"
                           and "src/main.rs" in row["argv"]), "Phase B selected Rust target")
        if not all(flag in invocation["argv"] for flag in receipt["compiler_flags"]):
            raise ValueError("diagnostic settings absent from the Phase B target invocation")
        graph_path = phases.parent / "global_icfg--main.json"
        graph = read(graph_path)
        dep = graph["dependency_body_ingestion_v1"]
        nodes = dict(graph["ordered_nodes"])
        context_states = dep["context_execution_graph_v1"]["states"]
        evidence = {}
        mir_dir = output / "mir"
        mir_dir.mkdir()
        for function in rule["functions"]:
            candidates = [row for row in dep["body_statuses"] if row.get("local")
                          and row.get("diagnostic_name") == function and row["mir_query"] == "optimized_mir"]
            body = only(candidates, f"qualified CREMA body for {function}")
            states = [state for state in context_states if state["concrete_instance_id"] == body["instance_id"]]
            blocks = {f"bb{state['basic_block']}": nodes[state["execution_node"]]["node_data"]
                      for state in states if nodes[state["execution_node"]]["node_type"] == "Mir"}
            if not blocks:
                raise ValueError(f"no CREMA blocks for {function}")
            evidence[function] = {"body_status": body, "blocks": blocks}
            for suffix, destination in ((".*.runtime-optimized.after.mir", f"{function}.mir"),
                                        (".-------.nll.0.mir", f"{function}.nll.mir")):
                dump = only((work / "dump").glob(f"{rule['package']}.{function}{suffix}"), destination)
                if not phase_a.stat().st_mtime_ns <= dump.stat().st_mtime_ns <= phase_b.stat().st_mtime_ns:
                    raise ValueError(f"dump was not written during CREMA Cargo Phase B: {dump.name}")
                shutil.copyfile(dump, mir_dir / destination)
        save(mir_dir / "crema-blocks.json", evidence)
        if "build.rs" in rule["source_sha256"]:
            ffi = only((work / "scratch").rglob("ffi_functions.json"), "CREMA FFI declarations")
            if "store_value" not in read(ffi)["ffi_functions"]:
                raise ValueError("foreign declaration absent from CREMA output")
            shutil.copyfile(ffi, mir_dir / "ffi_functions.json")
            native = only((work / "scratch").rglob("ffi.ll"), "CREMA native LLVM input")
            shutil.copyfile(native, mir_dir / "ffi.ll")
        receipt.update(status="acquired", phase_b_rustc_argv=invocation["argv"],
                       crema_graph_sha256=sha(graph_path), extraction_log_sha256=sha(output / "extraction.log"),
                       artifacts_sha256={f"mir/{p.name}": sha(p) for p in sorted(mir_dir.iterdir())})
        save(output / "provenance.json", receipt)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    mode = parser.add_mutually_exclusive_group(required=True)
    mode.add_argument("--list", action="store_true", help="list explicit paper rules")
    mode.add_argument("--rule", help="reproduce one exact rule name")
    mode.add_argument("--all", action="store_true", help="reproduce all rules")
    parser.add_argument("--prefix", type=Path, help="qualified CREMA/CQPL installation")
    parser.add_argument("--output", type=Path, help="directory for fresh evidence and logs")
    args = parser.parse_args()
    manifest = read(ROOT / "manifest.json")
    rules = {row["name"]: row for row in manifest["rules"]}
    if args.list:
        print("\n".join(rules))
        return 0
    if not args.prefix or not args.output:
        parser.error("--prefix and --output are required for reproduction")
    if args.rule and args.rule not in rules:
        parser.error(f"unknown rule {args.rule!r}")
    output = args.output.resolve()
    if output.is_relative_to(ROOT):
        parser.error("--output must be outside the companion evidence directory")
    selected = list(rules.values()) if args.all else [rules[args.rule]]
    output.mkdir(parents=True, exist_ok=True)
    if any(output.iterdir()):
        parser.error("--output must be an empty directory")
    prefix = args.prefix.resolve()
    try:
        with (output / "installation.log").open("x") as log:
            env, version = validate_environment(prefix, manifest, log)
    except (OSError, ValueError, subprocess.SubprocessError) as error:
        parser.exit(2, f"Qualified environment verification failed: {error}\n")
    failed = []
    for row in selected:
        name = row["name"]
        try:
            acquire(prefix, env, version, manifest, row, output / name)
            print(f"{name}: compiled and acquired", flush=True)
        except (OSError, ValueError, KeyError, subprocess.SubprocessError) as error:
            failed.append(name)
            print(f"{name}: acquisition failed: {error}. See {output / name}", file=sys.stderr, flush=True)
    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(main())
