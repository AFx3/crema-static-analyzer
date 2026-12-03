"""Portable, locked Cargo inputs for publication validation."""

import json
import os
import re
import shutil
import stat
import tempfile
from pathlib import Path

from evaluation import cqpl_run as cqpl
from evaluation.extension_dependencies import dependencies
from evaluation.portable_cargo import copy_inputs
from evaluation.rq1.scripts.protocol import source_tree_sha
from evaluation.run_io import ROOT, Blocked, check_manifest, command, load, save, seal, sha

REGISTRY = "index.crates.io-6f17d22bba15001f"
PLATFORM = "x86_64-unknown-linux-gnu"
TOOLCHAIN = f"nightly-2024-11-21-{PLATFORM}"
CARGO_VERSION = "cargo 1.84.0-nightly (66221abde 2024-11-19)"
RUSTC_COMMIT = "3fee0f12e4f595948f8f54f57c8b7a7a58127124"
SEED_SCHEMA = "publication-cargo-seed-v1"
PREFLIGHT_SCHEMA = "publication-cargo-preflight-v1"
PRIVATE_HOME = "cargo"


def sealed(directory, required, expected=None, *, exact=False):
    manifest = directory / "SHA256SUMS"
    files = check_manifest(directory, manifest)
    digest = sha(manifest)
    if expected is not None and digest != expected:
        raise Blocked(f"unexpected manifest identity: {directory}")
    if not set(required) <= files.keys():
        raise Blocked(f"required evidence missing from manifest: {directory}")
    if exact:
        actual = set()
        for path in directory.rglob("*"):
            if path.is_symlink() or not (path.is_dir() or path.is_file()):
                raise Blocked(f"unsupported entry in sealed directory: {path}")
            if path.is_file() and path != manifest:
                actual.add(path.relative_to(directory).as_posix())
        if actual != files.keys():
            raise Blocked(f"sealed file inventory differs: {directory}")
    return files, digest


def publication_inputs():
    from evaluation.crema_trait_validation import frozen_inputs
    names = cqpl.rq1_targets()
    sources = cqpl.validate_corpus(names)
    manifests = {name: dependencies(ROOT / "tests_and_target_repos" / name / "Cargo.lock") for name in names}
    return {**frozen_inputs(), "dataset": "publication-175", "oracle_sha256": sha(cqpl.ORACLE),
            "source_tree_sha256": sources, "lockfiles": manifests}


def locked_packages(inputs):
    packages = {}
    for lock in inputs["lockfiles"].values():
        for package in lock["registry"]:
            name, version, checksum = (package[key] for key in ("name", "version", "checksum"))
            if not re.fullmatch(r"[a-z0-9_-]+", name) or not re.fullmatch(r"[0-9A-Za-z.+-]+", version):
                raise Blocked(f"unsupported registry package key: {name} {version}")
            if packages.setdefault((name, version), checksum) != checksum:
                raise Blocked(f"conflicting locked checksums: {name} {version}")
    return packages


def index_path(name):
    if len(name) < 3:
        return Path(str(len(name)), name)
    if len(name) == 3:
        return Path("3", name[0], name)
    return Path(name[:2], name[2:4], name)


def regular(home, relative):
    path = home / relative
    if (home.is_symlink() or any(parent.is_symlink() for parent in path.parents if parent.is_relative_to(home))
            or path.is_symlink() or not path.is_file() or not stat.S_ISREG(path.stat().st_mode)):
        raise Blocked(f"missing regular Cargo cache input: {relative}")
    return path


def registry_inputs(home, packages):
    """Require both the exact archive and its version/checksum in Cargo's pinned sparse index."""
    index = Path("registry/index") / REGISTRY
    config = index / "config.json"
    if load(regular(home, config)) != {"dl": "https://static.crates.io/crates", "api": "https://crates.io"}:
        raise Blocked("unexpected crates.io registry configuration")
    verified = {config}
    for (name, version), checksum in sorted(packages.items()):
        relative = index / ".cache" / index_path(name)
        entry = regular(home, relative)
        records = [json.loads(part) for part in entry.read_bytes().split(b"\0") if part.startswith(b"{")]
        matched = [item for item in records if item["name"] == name and item["vers"] == version]
        if len(matched) != 1 or matched[0]["cksum"] != checksum:
            raise Blocked(f"missing or incompatible Cargo index version: {name} {version}")
        archive = Path("registry/cache") / REGISTRY / f"{name}-{version}.crate"
        if sha(regular(home, archive)) != checksum:
            raise Blocked(f"locked Cargo archive checksum mismatch: {name} {version}")
        verified.update((relative, archive))
    return verified


def toolchain_identity(rustup_home):
    sysroot = rustup_home / "toolchains" / TOOLCHAIN
    return {"toolchain": TOOLCHAIN, "platform": PLATFORM, "rustup_home": str(rustup_home),
            **{name + "_sha256": sha(sysroot / "bin" / name) for name in ("cargo", "rustc")}}


def new_directory(out, *inputs):
    if any(out.is_relative_to(path.resolve()) for path in inputs) or out.exists():
        raise Blocked(f"output must be a new directory outside input evidence: {out}")
    out.mkdir(parents=True)


def prepare_seed(source, rustup_home, out):
    inputs = publication_inputs()
    packages = locked_packages(inputs)
    selected = registry_inputs(source, packages)
    toolchain = toolchain_identity(rustup_home)
    new_directory(out, source, rustup_home, ROOT / "tests_and_target_repos")
    home = out / "cargo-home"
    for relative in sorted(selected):
        dest = home / relative
        dest.parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(source / relative, dest)
    registry_inputs(home, packages)
    save(out / "seed.json", {"schema": SEED_SCHEMA, "inputs": inputs, "toolchain": toolchain,
                            "registry": REGISTRY, "workstation_cache": str(source),
                            "locked_archive_count": len(packages)})
    seal(out)


def seed_binding(seed, inputs):
    files, digest = sealed(seed, {"seed.json"}, exact=True)
    receipt = load(seed / "seed.json")
    toolchain = receipt["toolchain"]
    if (receipt["schema"] != SEED_SCHEMA or receipt["inputs"] != inputs or receipt["registry"] != REGISTRY
            or toolchain != toolchain_identity(Path(toolchain["rustup_home"]))):
        raise Blocked("publication Cargo seed does not bind this corpus and pinned toolchain")
    paths = registry_inputs(seed / "cargo-home", locked_packages(inputs))
    if files.keys() != {"seed.json", *(f"cargo-home/{p.as_posix()}" for p in paths)}:
        raise Blocked("publication Cargo seed contains non-registry or unbound inputs")
    return {"seed_manifest_sha256": digest, "toolchain": toolchain, "private_cargo_layout": PRIVATE_HOME,
            "adapter_sha256": sha(Path(cqpl.__file__)), "preflight_implementation_sha256": sha(Path(__file__))}


def cargo_environment(binding):
    tools = binding["toolchain"]
    sysroot = Path(tools["rustup_home"]) / "toolchains" / TOOLCHAIN
    rustup = shutil.which("rustup")
    if not rustup:
        raise Blocked("rustup launcher is required on PATH")
    rustup = Path(rustup).absolute()
    # The installed wrapper also pins RUSTC, CARGO, the sysroot and native compilers.
    # No caller Cargo configuration, target override or registry replacement is inherited.
    env = {key: value for key, value in os.environ.items()
           if not key.startswith(("CARGO", "RUST", "CREMA_", "CQPL_", "LD_"))}
    env.update(RUSTUP_HOME=tools["rustup_home"],
               PATH=os.pathsep.join(map(str, (sysroot / "bin", rustup.parent, "/usr/bin", "/bin"))),
               CREMA_CLANG="/usr/bin/clang-14", LC_ALL="C")
    identity = {"rustup_launcher": str(rustup), "rustup_sha256": sha(rustup), "path": env["PATH"],
                "clang_sha256": sha(Path(env["CREMA_CLANG"]))}
    for compiler in ("gcc-11", "g++-11"):
        path = shutil.which(compiler, path=env["PATH"])
        if not path:
            raise Blocked(f"pinned native compiler is unavailable: {compiler}")
        identity[compiler] = {"path": path, "sha256": sha(Path(path))}
    return env, identity


def no_external_config(directory):
    for parent in (directory, *directory.parents):
        for name in ("config", "config.toml"):
            path = parent / ".cargo" / name
            if path.exists() or path.is_symlink():
                raise Blocked(f"unbound Cargo configuration: {path}")


def private_home(seed, scratch):
    no_external_config(scratch)
    home = scratch / PRIVATE_HOME
    copy_inputs(seed / "cargo-home", home)
    return home


def options(argv, flag):
    return [str(argv[i + 1]) for i, arg in enumerate(argv) if arg == flag]


def resolve_target(metadata, subject, plan):
    if metadata["version"] != 1:
        raise Blocked("unsupported Cargo metadata version")
    package, = [pkg for pkg in metadata["packages"] if Path(pkg["manifest_path"]) == subject / "Cargo.toml"
                and pkg["id"] in metadata["workspace_members"]]
    selected = plan["selected_target"]
    expected_source = Path(selected["src_path"]).relative_to(plan["package_root"])
    target, = [target for target in package["targets"] if target["name"] == selected["name"]
               and selected["kind"] in target["kind"] and Path(target["src_path"]) == subject / expected_source]
    resolved, = [node for node in metadata["resolve"]["nodes"] if node["id"] == package["id"]]
    features = sorted(resolved["features"])
    if (package["name"] != plan["package_name"] or package["version"] != plan["package_version"]
            or features != sorted(plan["resolved_package_features"])
            or not set(selected["required_features"]) <= set(features)
            or not set(target.get("required-features", ())) <= set(features)):
        raise Blocked("locked metadata differs from the publication package or feature plan")
    return {"package": package["name"], "version": package["version"], "cargo_kind": selected["kind"],
            "cargo_target": selected["name"], "source": expected_source.as_posix(), "features": features,
            "requested_features": plan["requested_features"], "no_default_features": plan["no_default_features"],
            "all_features": plan["all_features"], "platform": PLATFORM}


def target_preflight(name, raw, work, home, env, inputs, plan, timeout):
    subject, argv = cqpl.rq1_prepare(name, work, raw, "crema")
    no_external_config(subject)
    command_env = cqpl.execution_env(work, home, base_env=env)
    command_env["RUSTUP_TOOLCHAIN"] = TOOLCHAIN
    manifest = subject / "Cargo.toml"
    if (source_tree_sha(subject) != inputs["source_tree_sha256"][name]
            or sha(subject / "Cargo.lock") != inputs["lockfiles"][name]["lock"]
            or plan["target_triple"] not in (None, PLATFORM)
            or options(argv, "--target") not in ([], [PLATFORM])
            or options(argv, "--cargo-target") not in ([], [plan["selected_target"]["name"]])
            or options(argv, "--cargo-kind") not in ([], [plan["selected_target"]["kind"]])
            or ("--no-default-features" in argv) != plan["no_default_features"]
            or ("--all-features" in argv) != plan["all_features"]
            or sorted(f for value in options(argv, "--features") for f in value.split(",")) != sorted(plan["requested_features"])):
        raise Blocked(f"publication producer configuration differs from the sealed plan: {name}")
    features = [flag for flag in ("--all-features", "--no-default-features") if flag in argv]
    for value in options(argv, "--features"):
        features.extend(("--features", value))
    run = command(["cargo", "metadata", "--locked", "--offline", "--format-version", "1",
                   "--filter-platform", PLATFORM, "--manifest-path", manifest, *features],
                  raw, "metadata", subject, command_env, timeout)
    if run["status"] != "OK":
        raise Blocked(f"locked offline Cargo resolution failed: {name} (see {raw / 'metadata.stderr'})")
    if source_tree_sha(subject) != inputs["source_tree_sha256"][name]:
        raise Blocked(f"locked Cargo preflight changed inputs: {name}")
    return {**resolve_target(load(raw / "metadata.stdout"), subject, plan),
            "lock_sha256": inputs["lockfiles"][name]["lock"]}


def preflight(seed, reference, reference_files, reference_digest, out, timeout):
    inputs = publication_inputs()
    binding = seed_binding(seed, inputs)
    env, execution = cargo_environment(binding)
    new_directory(out, seed, reference)
    records, problems = {}, {}
    with tempfile.TemporaryDirectory(prefix="publication-preflight-", dir=out.parent) as tmp:
        scratch = Path(tmp)
        home = private_home(seed, scratch)
        check_env = cqpl.execution_env(scratch / "version", home, base_env=env)
        for label, args, expected in (("cargo", ["--version"], CARGO_VERSION),
                                       ("rustc", ["-vV"], f"commit-hash: {RUSTC_COMMIT}")):
            result = command([label, *args], out, label, scratch, check_env, timeout)
            lines = (out / f"{label}.stdout").read_text().splitlines()
            if (result["status"] != "OK" or expected not in lines
                    or (label == "rustc" and f"host: {PLATFORM}" not in lines)):
                raise Blocked(f"unexpected pinned {label} executable or platform")
        for name in inputs["lockfiles"]:
            tag = name.replace("/", "__")
            raw = out / "raw" / tag
            raw.mkdir(parents=True)
            plan = f"raw/cqpl-benchmark/rep-001/{tag}/cargo-plan.json"
            try:
                if plan not in reference_files:
                    raise Blocked(f"missing sealed Cargo plan: {name}")
                records[name] = target_preflight(name, raw, scratch / tag, home, env,
                                                 inputs, load(reference / plan), timeout)
                records[name]["reference_plan_sha256"] = reference_files[plan]
            except (Blocked, ValueError, TypeError, KeyError, OSError) as exc:
                problems[name] = str(exc)
    save(out / "preflight.json", {"schema": PREFLIGHT_SCHEMA, "binding": binding,
                                 "execution": execution, "reference_manifest_sha256": reference_digest,
                                 "records": records, "problems": problems})
    seal(out)
    return not problems


def evaluation_binding(seed, preflight_dir, inputs, names, reference_digest):
    binding = seed_binding(seed, inputs)
    files, digest = sealed(preflight_dir, {"preflight.json"}, exact=True)
    receipt = load(preflight_dir / "preflight.json")
    env, execution = cargo_environment(binding)
    records = receipt["records"]
    if (receipt["schema"] != PREFLIGHT_SCHEMA or receipt["binding"] != binding or receipt["execution"] != execution
            or receipt["reference_manifest_sha256"] != reference_digest or receipt["problems"]
            or records.keys() != inputs["lockfiles"].keys() or not set(names) <= records.keys()):
        raise Blocked("preflight does not certify this publication cache, configuration and inventory")
    for name in names:
        tag = name.replace("/", "__")
        prefix = f"raw/{tag}/metadata"
        result = records[name]
        if (not {prefix + ext for ext in (".status.json", ".command.json", ".stdout", ".stderr")} <= files.keys()
                or load(preflight_dir / (prefix + ".status.json"))["status"] != "OK"
                or result["platform"] != PLATFORM or result["lock_sha256"] != inputs["lockfiles"][name]["lock"]):
            raise Blocked(f"missing successful locked Cargo preflight: {name}")
        argv = load(preflight_dir / (prefix + ".command.json"))["argv"]
        if (argv[:8] != ["cargo", "metadata", "--locked", "--offline", "--format-version", "1",
                         "--filter-platform", PLATFORM]
                or [Path(path).name for path in options(argv, "--manifest-path")] != ["Cargo.toml"]):
            raise Blocked(f"preflight invocation is not the locked, offline metadata check: {name}")
    return {**binding, "execution": execution, "preflight_manifest_sha256": digest}, env
