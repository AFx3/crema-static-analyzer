"""Populate isolated, sealed Cargo caches with the pinned clients."""
import json
import os
import re
import shutil
import tarfile
from pathlib import Path, PurePosixPath

from evaluation import baselines_run as baseline, cqpl_run as cqpl
from evaluation.portable_cargo import copy_inputs
from evaluation.safeffi_inputs import config_for, cargo_build_args
from evaluation.run_io import ROOT, Blocked, command, frozen_blob, load, save, sha

TOOL_CARGO = {"ffichecker": ("cargo",), "rusty": (
    "/opt/rustup/toolchains/nightly-2023-07-27-x86_64-unknown-linux-gnu/bin/cargo",),
    "pincer": ("cargo",), "mirilli": ("cargo", "+mirilli")}
RUSTY_BIN = "/opt/rustup/toolchains/nightly-2023-07-27-x86_64-unknown-linux-gnu/bin"


def dependencies(lock):
    """Registry package closure pinned by a Cargo lock (including inactive platform entries)."""
    text = lock.read_text()
    fmt = re.search(r"(?m)^version = ([0-9]+)$", text)
    result = []
    for block in text.split("[[package]]")[1:]:
        data = dict(re.findall(r'^([a-z]+) = "([^"]+)"$', block, re.M))
        if "source" in data:
            if (data["source"] != "registry+https://github.com/rust-lang/crates.io-index"
                    or not re.fullmatch(r"[a-f0-9]{64}", data.get("checksum", ""))):
                raise Blocked(f"unverified registry source or checksum in {lock}")
            result.append({k: data[k] for k in ("name", "version", "source", "checksum")})
    return {"lock": sha(lock), "format": int(fmt[1]) if fmt else 1, "registry": result}


def extract_cache(path, destination):
    destination.mkdir(parents=True, exist_ok=True)
    with tarfile.open(path) as archive:
        for item in archive:
            parts = PurePosixPath(item.name).parts
            if (not parts or parts[0] not in ("registry", "git") or ".." in parts
                    or not (item.isfile() or item.isdir())):
                raise Blocked(f"invalid Cargo seed archive member {item.name}")
            dest = destination.joinpath(*parts)
            if item.isdir():
                dest.mkdir(parents=True, exist_ok=True)
            else:
                dest.parent.mkdir(parents=True, exist_ok=True)
                with archive.extractfile(item) as source, dest.open("wb") as target:
                    shutil.copyfileobj(source, target)


def tar_cache(directory, path):
    with tarfile.open(path, "w") as archive:
        if any((directory / name).exists() for name in ("config", "config.toml")):
            raise Blocked("the baseline tar runner does not consume Cargo configuration files")
        for name in ("registry", "git"):
            tree = directory / name
            if tree.is_dir():
                archive.add(tree, arcname=name)


def cargo_container(tool, project, cache, image, online, *cargo_args, readonly_project=False):
    protocol = "git" if tool == "ffichecker" or (tool == "rusty" and not any(
        p.name.startswith("index.crates.io-") for p in (cache / "registry/index").glob("*"))) else None
    argv = ["docker", "run", "--rm", "--pull=never", "--network", "bridge" if online else "none",
            "--user", f"{os.getuid()}:{os.getgid()}", "--cap-drop", "ALL",
            "--security-opt", "no-new-privileges", "-e", "HOME=/tmp", "-e", "CARGO_HOME=/cache",
            "-e", "CARGO_TARGET_DIR=/tmp/cargo-target", "-e", "CARGO_BUILD_JOBS=2",
            "-e", f"CARGO_NET_OFFLINE={'false' if online else 'true'}",
            "--mount", f"type=bind,src={project},dst=/input" + (",readonly" if readonly_project else ""),
            "--mount", f"type=bind,src={cache},dst=/cache",
            "--workdir", "/input"]
    if protocol:
        argv += ["-e", "CARGO_REGISTRIES_CRATES_IO_PROTOCOL=" + protocol]
    if tool in ("ffichecker", "mirilli"):
        # Both registered toolchains live under the image's root-owned Rustup
        # configuration. These commands only fetch, inspect or compile.
        argv[argv.index("--user") + 1] = "0:0"
        argv += ["--cap-add", "DAC_OVERRIDE", "-e", "RUSTUP_HOME=/root/.rustup"]
    if tool == "rusty":
        argv += ["-e", f"PATH={RUSTY_BIN}:/usr/bin:/bin"]
    return argv + ["--entrypoint", TOOL_CARGO[tool][0], image, *TOOL_CARGO[tool][1:], *cargo_args]


def verify_crates(cache, exact, require_all):
    cached = {}
    for item in exact["registry"]:
        filename = f"{item['name']}-{item['version']}.crate"
        archives = sorted((cache / "registry/cache").glob("*/" + filename))
        for archive in archives:
            if sha(archive) != item["checksum"]:
                raise Blocked(f"registry archive checksum differs: {archive}")
        cached[filename] = [p.relative_to(cache).as_posix() for p in archives]
    return {"archives": cached, "missing": [n for n, paths in cached.items() if not paths],
            "all_present": all(cached.values()) if require_all else None}


def seed(tool, directory, args, image):
    directory.mkdir()
    cargo = directory / "cargo-home"
    if tool == "ffichecker":
        result = command(["docker", "run", "--rm", "--network", "none", "--pull=never",
                          "--entrypoint", "/bin/sh", image, "-c", "tar -C /root/.cargo -cf - registry"],
                         directory, "seed-ffichecker", directory, os.environ, args.timeout)
        if result["status"] != "OK":
            raise Blocked("could not export FFIChecker registry seed")
        extract_cache(directory / "seed-ffichecker.stdout", cargo)
    elif tool == "rusty":
        extract_cache(args.rusty_cache, cargo)
    elif tool == "pincer":
        seed_tar = directory / "original.tar"
        seed_tar.write_bytes(frozen_blob("cqpl/artifact/rq3_pincer/cargo-cache.tar.gz"))
        extract_cache(seed_tar, cargo)
    else:
        shutil.copytree(args.mirilli_cache, directory / "portable", symlinks=True)
        cargo = directory / "portable/cargo-home"
    return cargo


def selected_features(metadata_path, target_config):
    if not target_config:
        return True
    payload = load(metadata_path)
    root = payload["resolve"]["root"]
    node = next(r for r in payload["resolve"]["nodes"] if r["id"] == root)
    package = next(p for p in payload["packages"] if p["id"] == root)
    kinds = [t for t in package["targets"] if "bin" in t["kind"] and t["name"] == target_config["cargo_target_name"]]
    return len(kinds) == 1 and set(node["features"]) - {"default"} == set(target_config["resolved_features"])


def prepare(args, root, staged, plan, images):
    results = {}
    for tool, names in plan.items():
        directory = root / tool
        image = images[tool]["image"]
        cache = seed(tool, directory, args, image)
        version = command(cargo_container(tool, staged / tool / names[0], cache, image, False, "-Vv"),
                          directory, "cargo-version", directory, os.environ, args.timeout)
        if version["status"] != "OK":
            raise Blocked(f"could not identify the pinned {tool} Cargo client")
        for name in names:
            project = staged / tool / name
            dest = directory / "cases" / name
            dest.mkdir(parents=True)
            lock = dependencies(project / "Cargo.lock")
            before = cqpl.source_tree_sha(project)
            save(dest / "closure.json", lock)
            def run(label, online, *args_for_cargo):
                return command(cargo_container(tool, project, cache, image, online, *args_for_cargo),
                               dest, label, directory, os.environ, args.timeout)
            fetch = run("fetch-online", True, "fetch", "--locked", "--target", "x86_64-unknown-linux-gnu")
            offline = run("metadata-offline", False, "metadata", "--locked", "--offline",
                          "--format-version", "1", "--filter-platform", "x86_64-unknown-linux-gnu")
            # This probe compiles a disposable binary. It never invokes a subject.
            feature_ok = offline["status"] == "OK" and selected_features(
                dest / "metadata-offline.stdout", config_for(staged, name))
            build = run("build-offline", False, "build", "--locked", "--offline") if feature_ok else None
            if cqpl.source_tree_sha(project) != before:
                raise Blocked(f"locked preparation modified the source package {tool}/{name}")
            registry = verify_crates(cache, lock, require_all=False)
            active_registry = None
            if offline["status"] == "OK":
                resolved = load(dest / "metadata-offline.stdout")
                active = {(p["name"], p["version"]) for p in resolved["packages"] if p["source"]}
                resolved_lock = {"registry": [p for p in lock["registry"] if (p["name"], p["version"]) in active]}
                if active != {(p["name"], p["version"]) for p in resolved_lock["registry"]}:
                    raise Blocked(f"{tool}/{name} resolved a crate absent from the pinned lock")
                active_registry = verify_crates(cache, resolved_lock, require_all=True)
            error = (dest / "metadata-offline.stderr").read_text(errors="replace").lower()
            status = ("LOCK_FORMAT_INCOMPATIBLE" if "lock file version" in error or "lockfile version" in error else
                      "DEPENDENCY_FAILURE" if offline["status"] != "OK" else
                      "REGISTRY_CHECKSUM_UNAVAILABLE" if not active_registry["all_present"] else
                      "FEATURE_MISMATCH" if not feature_ok else
                      "BUILD_FAILURE" if build["status"] != "OK" else "OFFLINE_BUILD_OK")
            save(dest / "receipt.json", {"lock": lock, "fetch": fetch, "metadata": offline, "build": build,
                                         "status": status, "registry": registry,
                                         "target_registry": active_registry})
        path, _ = portable_cache(tool, cache.parent if tool == "mirilli" else cache, directory)
        results[tool] = str(path.relative_to(root))
    return results


def portable_cache(tool, source, directory):
    """Return the cache the adapter consumes and its directory for verification."""
    bundle = directory / "portable-inputs"
    tar = tool in ("rusty", "pincer")
    copy_inputs(source, bundle, mirilli=tool == "mirilli", archive=tar)
    if tar:
        path = directory / "portable-inputs.tar"
        tar_cache(bundle, path)
    else:
        path = bundle
    return path, bundle / "cargo-home" if tool == "mirilli" else bundle
