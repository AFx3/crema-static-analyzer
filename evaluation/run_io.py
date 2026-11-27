"""Artifact receipts, integrity checks, and subprocess execution."""
import csv
import hashlib
import json
import os
import signal
import subprocess
from datetime import datetime, timezone
from pathlib import Path
from time import perf_counter_ns

ROOT = Path(__file__).resolve().parent.parent
FROZEN = ROOT / "reference-results"
REFERENCE = "efae4b998f2c9e5afa8084d83b97a561fe30c50c"


class Blocked(Exception):
    """A required input or compatible execution protocol is unavailable."""


def utc():
    return datetime.now(timezone.utc).isoformat()


def sha(path):
    digest = hashlib.sha256()
    with path.open("rb") as stream:
        for block in iter(lambda: stream.read(1024 * 1024), b""):
            digest.update(block)
    return digest.hexdigest()


def load(path):
    return json.loads(path.read_text(encoding="utf-8"))


def save(path, data):
    tmp = path.with_suffix(path.suffix + ".tmp")
    tmp.write_text(json.dumps(data, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    tmp.replace(path)


def rows(path, delimiter="\t"):
    with path.open(newline="", encoding="utf-8-sig") as stream:
        return list(csv.DictReader(stream, delimiter=delimiter))


def git(*args):
    return subprocess.check_output(["git", "-C", str(ROOT), *args])


def frozen_blob(path):
    return git("show", f"{REFERENCE}:{path}")


def unique(items, key):
    index = {}
    for item in items:
        value = key(item)
        if value in index:
            raise ValueError(f"duplicate record: {value}")
        index[value] = item
    return index


def check_manifest(directory, manifest):
    verified = {}
    for line in manifest.read_text().splitlines():
        digest, name = line.split("  ", 1)
        path = directory / name
        if (name in verified or Path(name).is_absolute() or not path.resolve().is_relative_to(directory.resolve())
                or not path.is_file() or sha(path) != digest):
            raise Blocked(f"checksum mismatch or missing input: {path}")
        verified[name] = digest
    if not verified:
        raise Blocked(f"empty checksum manifest: {manifest}")
    return verified


def seal(directory):
    items = [(p.relative_to(directory).as_posix(), sha(p)) for p in sorted(directory.rglob("*"))
             if p.is_file() and p != directory / "SHA256SUMS"]
    manifest = directory / "SHA256SUMS"
    staging = manifest.with_suffix(".tmp")
    staging.write_text("".join(f"{digest}  {name}\n" for name, digest in items), encoding="utf-8")
    staging.replace(manifest)


def archive_path(kind, override):
    entry = load(FROZEN / "SOURCES.json")["off_git_archives"][kind]
    path = override or ROOT / entry["path"]
    if not path.is_file() or sha(path) != entry["sha256"]:
        raise Blocked(f"missing or mismatched {kind} archive: {path}")
    return path


def member(tar, name):
    item = tar.getmember(name)
    if not item.isfile():
        raise Blocked(f"expected a regular archive member: {name}")
    with tar.extractfile(item) as stream:
        return stream.read()


TIMING_PROTOCOL = "ae-3.1-subprocess-v2"
LEGACY_TIMING_PROTOCOL = "ae-3-runner-v1"


def command(argv, directory, label, cwd, env, timeout):
    argv = list(map(str, argv))
    save(directory / f"{label}.command.json", {"argv": argv, "cwd": str(cwd), "timeout_s": timeout,
                                             "scratch": env.get("CREMA_SCRATCH_DIR")})
    status, code = "LAUNCH_FAILURE", None
    with (directory / f"{label}.stdout").open("wb") as stdout, (directory / f"{label}.stderr").open("wb") as stderr:
        started = perf_counter_ns()
        try:
            proc = subprocess.Popen(argv, cwd=cwd, env=env, stdout=stdout, stderr=stderr, start_new_session=True)
            try:
                code = proc.wait(timeout=timeout)
                status = "OK" if code == 0 else "FAILED"
            except (subprocess.TimeoutExpired, KeyboardInterrupt) as error:
                os.killpg(proc.pid, signal.SIGTERM)
                try:
                    proc.wait(timeout=10)
                except subprocess.TimeoutExpired:
                    os.killpg(proc.pid, signal.SIGKILL)
                    proc.wait()
                if isinstance(error, KeyboardInterrupt):
                    raise
                status, code = "TIMEOUT", proc.returncode
        except OSError as error:
            stderr.write(f"{error}\n".encode())
        elapsed_ns = perf_counter_ns() - started
    receipt = {"status": status, "exit_code": code, "elapsed_ns": elapsed_ns,
               "timing_protocol": TIMING_PROTOCOL}
    save(directory / f"{label}.status.json", receipt)
    return receipt
