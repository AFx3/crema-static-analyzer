"""Build host-owned Cargo cache seeds from the inputs Cargo can reconstruct."""

import os
import shutil
import stat
from pathlib import Path

from evaluation.run_io import Blocked


CARGO_INPUTS = ("registry/cache", "registry/index", "git", "config", "config.toml")


def copy_inputs(source, destination, *, mirilli=False, archive=False):
    """Copy bytes without inheriting owners, ACLs, modes or extended attributes.

    Cargo unpacks registry/src from the verified archives. The source tree can
    contain build outputs, including from dependency builds launched by a tool.
    """
    entries = ([f"cargo-home/{name}" for name in CARGO_INPUTS] + ["cache"]
               if mirilli else list(CARGO_INPUTS))
    selected = {}

    def inventory(path):
        relative = path.relative_to(source)
        mode = path.lstat().st_mode
        selected[relative] = mode
        if stat.S_ISDIR(mode):
            for child in sorted(path.iterdir()):
                inventory(child)
        elif not (stat.S_ISREG(mode) or stat.S_ISLNK(mode)):
            raise Blocked(f"unsupported Cargo cache entry: {path}")

    if source.is_symlink() or not source.is_dir():
        raise Blocked(f"invalid Cargo cache root: {source}")
    for name in entries:
        path = source / name
        if any(parent.is_symlink() for parent in path.parents if parent.is_relative_to(source)):
            raise Blocked(f"symlink in Cargo cache input path: {path}")
        if path.exists() or path.is_symlink():
            inventory(path)
    if not any(path.parts[-2:] == ("registry", "index") for path in selected):
        raise Blocked(f"Cargo registry index missing: {source}")
    if mirilli and Path("cache/miri") not in selected:
        raise Blocked(f"MiriLLI sysroot cache missing: {source}")
    for relative, mode in selected.items():
        if not stat.S_ISLNK(mode):
            continue
        path = source / relative
        link = Path(os.readlink(path))
        try:
            target = path.resolve(strict=True).relative_to(source.resolve())
        except (OSError, RuntimeError, ValueError):
            raise Blocked(f"invalid Cargo cache symlink: {path}") from None
        if archive or link.is_absolute() or target not in selected or ".." in link.parts:
            raise Blocked(f"unsupported Cargo cache symlink: {path}")

    destination.mkdir(mode=0o700)
    if mirilli:
        (destination / "tmp").mkdir(mode=0o700)
    for relative, mode in selected.items():
        output = destination / relative
        output.parent.mkdir(mode=0o700, parents=True, exist_ok=True)
        if stat.S_ISDIR(mode):
            output.mkdir(mode=0o700, exist_ok=True)
        elif stat.S_ISLNK(mode):
            output.symlink_to(os.readlink(source / relative))
        else:
            shutil.copyfile(source / relative, output)
            output.chmod(0o600 | (mode & 0o100))
