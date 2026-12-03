"""Explicit acquisition and cache preparation for the frozen AE-3 inputs."""
import os
import shlex
import shutil
import subprocess
import sys
import tempfile
import urllib.request
from pathlib import Path

from evaluation import baselines_run as baseline, cqpl_run as cqpl, external_run as external, dataset_extension as dataset
from evaluation.run_io import ROOT, FROZEN, Blocked, archive_path, check_manifest, command, frozen_blob, load, save, sha

RUSTY_URL = "https://zenodo.org/records/16677331/files/rusty-master.zip"


def require_ok(result, remedy):
    if result["status"] != "OK":
        raise Blocked(f"{result['status']} (exit {result['exit_code']}); {remedy}")


def recovery(args, component):
    base = ["python3", "artifact.py", "--rq", args.rq, "--prepare", "--scratch-root", str(args.scratch_root),
            "--output-root", str(args.output_root)]
    if args.baseline:
        base += [word for b in args.baseline for word in ("--baseline", b)]
    failing_option = {"rusty_inputs": "rusty_cache", "rusty_registry": "rusty_cache",
                      "mirilli_inputs": "mirilli_cache", "pincer_inputs": "pincer_cache"}.get(component, component)
    for key in ("rq3_archive", "rusty_paired_archive", "rusty_upstream", "rusty_cache", "pincer_cache",
                "mirilli_cache"):
        if key != failing_option and getattr(args, key):
            base += ["--" + key.replace("_", "-"), str(getattr(args, key))]
    prepare = shlex.join(base)
    if component == "installation":
        return 'Follow scripts/BUILD.md, then run bash scripts/verify.sh "$CQPL_PREFIX"'
    if component == "native_cargo":
        return f"{prepare} --fetch-cargo; pass the resulting --cargo-home"
    if component in ("rq3_archive", "rusty_paired_archive"):
        option = "--rq3-archive" if component == "rq3_archive" else "--rusty-paired-archive"
        return f"Request the exact authorized archive from the artifact maintainer, then pass {option} /path/to/archive"
    if component == "rusty_upstream":
        return f"{prepare}; pass the resulting --rusty-upstream, or supply a checksum-identical ZIP"
    if component == "literal_fixture_clang":
        return "Provide the receipt-matching executable at /usr/bin/clang-14; see scripts/BUILD.md"
    if component.endswith("_image") or component in ("rusty_inputs", "mirilli_inputs", "pincer_inputs",
                                                     "rusty_registry", "mirilli_cache"):
        return f"{prepare}; use the argument values listed in prepared.json"
    return "Restore the exact inputs or Git object listed in reference-results/SOURCES.json"


def ensure_image(name, log, args):
    if os.getuid() == 0 or not shutil.which("docker"):
        raise Blocked("install Docker and enable daemon access for the non-root evaluator account")
    try:
        return baseline.local_image(name)
    except Blocked:
        result = command(["docker", "pull", "--platform=linux/amd64", baseline.image(name)],
                         log, f"{name}-pull", ROOT, os.environ.copy(), args.timeout)
        require_ok(result, f"see logs/prepare/{name}-pull.stderr for the pinned Docker Hub image")
        return baseline.local_image(name)


def download_rusty(path, expected):
    partial = path.with_suffix(".download")
    with urllib.request.urlopen(RUSTY_URL, timeout=120) as response, partial.open("xb") as stream:
        data = response.read(8 * 1024 ** 2 + 1)
        if len(data) > 8 * 1024 ** 2:
            raise Blocked("Zenodo response exceeds the size of the frozen archive")
        stream.write(data)
    if sha(partial) != expected:
        raise Blocked("Zenodo ZIP checksum differs; supply the exact archive through --rusty-upstream")
    partial.replace(path)
    return path


def rusty_registry(path, log, args, expected):
    if shutil.disk_usage(path.parent).free < 1024 ** 3:
        raise Blocked("RUSTY registry preparation requires at least 1 GiB free in --scratch-root")
    partial = path.with_suffix(".partial")
    argv = ["docker", "run", "--rm", "--pull=never", "--network", "none", "--entrypoint", "/bin/bash",
            baseline.image("ffichecker"), "-c", "tar -C /root/.cargo -cf - registry"]
    save(log / "rusty-registry.command.json", argv)
    with partial.open("xb") as stream, (log / "rusty-registry.stderr").open("wb") as stderr:
        result = subprocess.run(argv, stdout=stream, stderr=stderr, timeout=args.timeout)
    if result.returncode or sha(partial) != expected:
        raise Blocked("derived RUSTY registry failed or differs; request SHA-256 " + expected + " via --rusty-cache")
    partial.replace(path)
    return path


def mirilli_cache(work, log, args):
    package_dir = work / "mirilli-bootstrap"
    package_dir.mkdir()
    relative = "cqpl/artifact/rq3_mirilli/scripts/"
    runner = "run_mirilli_all175_v2.py"
    (package_dir / runner).write_bytes(frozen_blob(relative + runner))
    original = frozen_blob(relative + "bootstrap_mirilli_cache.py").decode()
    script = baseline.replace(original, "    runner.require(os.path.ismount(a.workspace),'Workspace must be a mounted filesystem')",
                              "    runner.require(a.workspace.is_dir(),'Workspace must be an existing disposable directory')")
    script = baseline.replace(script, "oracle=a.root/'cqpl/artifact/RQ1_ORACLE_175.csv'",
                              "oracle=a.root/'evaluation/oracles/RQ1_ORACLE_175.csv'")
    start = script.index("    tracked=")
    end = script.index("    runner.require(sp.check_output", start)
    # The caller verifies the relocated frozen manifest and all 175 source trees.
    # The recovered runner itself archives subjects and the shared fixture from its pinned REF.
    script = script[:start] + script[end:]
    adapted = package_dir / "ae3_bootstrap_mirilli_cache.py"
    adapted.write_text(script)
    shutil.copy2(adapted, log / adapted.name)
    base = log / "mirilli-cache"
    space = work / "mirilli"
    space.mkdir()
    result = command([sys.executable, adapted, "--root", ROOT, "--base", base, "--workspace", space],
                     log, "mirilli-cache-bootstrap", ROOT, os.environ.copy(), 175 * 1260 + 900)
    require_ok(result, "see logs/prepare/mirilli-cache-bootstrap.stderr and the per-fixture fetch logs")
    original_cache = Path((base / "metadata/SMOKE_V2_WORKSPACE.txt").read_text().strip())
    portable = space / "portable-cache"
    portable.mkdir()
    argv = ["docker", "run", "--rm", "--pull=never", "--network", "none", "--user", "0:0",
            "--cap-drop", "ALL", "--cap-add", "DAC_OVERRIDE", "--security-opt", "no-new-privileges",
            "--mount", f"type=bind,source={original_cache},target=/cache,readonly",
            "--entrypoint", "tar", baseline.image("mirilli"), "-C", "/cache", "-cf", "-", "."]
    save(log / "mirilli-cache-copy.command.json", argv)
    with (log / "mirilli-cache-copy.stderr").open("wb") as errors:
        producer = subprocess.Popen(argv, stdout=subprocess.PIPE, stderr=errors)
        try:
            consumer = subprocess.run(["tar", "-xf", "-", "-C", str(portable), "--no-same-owner",
                                       "--same-permissions", "--mode=u+rX"],
                                      stdin=producer.stdout, stderr=errors, timeout=3600)
        finally:
            producer.stdout.close()
            try:
                producer.wait(timeout=30)
            except subprocess.TimeoutExpired:
                producer.kill()
                producer.wait()
    if consumer.returncode or producer.returncode:
        raise Blocked(f"MiriLLI cache transfer failed; see {log / 'mirilli-cache-copy.stderr'}")
    baseline.check_mirilli_cache(portable)
    return portable


def fetch_native(args, work, log, targets, archive, sources, offline=False, staged=None):
    if not shutil.which("rustup"):
        raise Blocked("install rustup and the nightly/toolchain components in scripts/BUILD.md")
    cargo_home = args.cargo_home
    if offline and not cargo_home.is_dir():
        raise Blocked(f"offline Cargo home is missing: {cargo_home}")
    cargo_home.mkdir(parents=True, exist_ok=True)
    env = dict(getattr(args, "base_env", os.environ), CARGO_HOME=str(cargo_home), CARGO_NET_OFFLINE=str(offline).lower(),
               RUSTUP_TOOLCHAIN="nightly-2024-11-21")
    env.pop("CARGO_TARGET_DIR", None)
    receipts = []
    projects = [("rq1", name, None) for name in targets]
    if archive:
        projects.extend(("rq3", p["project"], p) for p in load(cqpl.RQ3_INPUTS)["projects"])
    projects.extend(("rusty-external", name, src) for name, src in (sources or {}).items())
    for scope, name, details in projects:
        destination = log / scope / name.replace("/", "__")
        destination.mkdir(parents=True)
        with tempfile.TemporaryDirectory(prefix="locked-fetch-", dir=work) as transient:
            copy = Path(transient)
            if scope == "rq1":
                subject, _ = cqpl.rq1_prepare(name, copy, copy, "crema", staged)
            elif scope == "rq3":
                subject, _ = cqpl.rq3_prepare(details, archive, copy, copy, "crema")
            else:
                subject = external.prepare(name, copy, details)
            if not (subject / "Cargo.lock").is_file():
                raise Blocked(f"no frozen Cargo.lock for {scope}/{name}")
            before = cqpl.source_tree_sha(subject)
            result = command(["rustup", "run", "nightly-2024-11-21", "cargo", "fetch", "--locked",
                              "--target", "x86_64-unknown-linux-gnu", *(["--offline"] if offline else [])],
                             destination, "cargo", subject, env, args.timeout)
            if cqpl.source_tree_sha(subject) != before:
                raise Blocked(f"locked fetch changed the snapshot for {scope}/{name}")
            receipts.append({"scope": scope, "target_id": name, **result})
    save(log / "native-cargo.json", receipts)
    failed = [f"{r['scope']}/{r['target_id']}" for r in receipts if r["status"] != "OK"]
    if failed and not staged:
        raise Blocked(f"locked Cargo fetch failed for {', '.join(failed)}; see {log}")
    result = {"path": str(cargo_home), "verified_projects": len(receipts) - len(failed), "offline": offline}
    if staged:
        result["unavailable_projects"] = failed
    return result


def prepare(args, questions, selected, out):
    log = out / "logs/prepare"
    log.mkdir()
    args.scratch_root.mkdir(parents=True, exist_ok=True)
    work = Path(tempfile.mkdtemp(prefix=f"{out.name}-inputs-", dir=args.scratch_root))
    index = load(FROZEN / "SOURCES.json")
    receipts, options, blockers = {}, {}, []

    def stage(label, operation):
        try:
            result = operation()
            receipts[label] = result
            return result
        except (Blocked, KeyError, ValueError, OSError, subprocess.SubprocessError) as error:
            blockers.append({"component": label, "reason": str(error), "recovery": recovery(args, label)})
            return None

    def configurable(option, resolve, expected=None):
        path = resolve()
        options["--" + option.replace("_", "-")] = str(path)
        setattr(args, option, path)
        return {"path": str(path), **({"sha256": expected} if expected else {})}

    stage("worktree_inputs", lambda: len(check_manifest(ROOT, FROZEN / "INPUTS_SHA256SUMS")))
    stage("frozen_records", lambda: len(check_manifest(FROZEN, FROZEN / "SHA256SUMS")))
    tools = {("rusty" if n == "rusty-external" else n) for n in selected}
    needs_corpus = "rq1" in questions or any(n in baseline.PACKAGES for n in selected)
    if needs_corpus:
        stage("rq1_corpus", lambda: len(cqpl.validate_corpus(cqpl.rq1_targets())))
    staged = None
    prepared_targets = cqpl.rq1_targets() if needs_corpus and "rq1_corpus" in receipts else []
    if args.dataset == dataset.EXTENSION:
        prepared_targets = dataset.active_targets(args)
        staged = work / "extension-inputs"

        def extension_inputs():
            sources = dataset.sources_for(args)
            records = dataset.stage_sources(args, staged, prepared_targets, sources)
            for option in ("rusty_upstream", "ffichecker_upstream"):
                options["--" + option.replace("_", "-")] = str(getattr(args, option))
            return records

        stage("extension_sources", extension_inputs)
    if "rq3" in questions:
        stage("rq3_archive", lambda: configurable("rq3_archive", lambda: archive_path("rq3", args.rq3_archive),
                                                  index["off_git_archives"]["rq3"]["sha256"]))
    if "rusty-external" in selected:
        def zip_input():
            path = args.rusty_upstream or download_rusty(work / "rusty-master.zip", index["rusty_upstream_sha256"])
            sources = external.checked_sources(path)
            external.verify_rusty_adapter_inputs(sources)
            for case, inputs in sources.items():
                with tempfile.TemporaryDirectory(prefix="rusty-adapt-", dir=work) as transient:
                    external.prepare(case, Path(transient), inputs)
            return path
        stage("rusty_upstream", lambda: configurable("rusty_upstream", zip_input, index["rusty_upstream_sha256"]))
        paired = index["off_git_archives"]["rusty_paired"]
        if args.rusty_paired_archive or (ROOT / paired["path"]).is_file():
            stage("rusty_paired_archive", lambda: configurable("rusty_paired_archive",
                  lambda: archive_path("rusty_paired", args.rusty_paired_archive), paired["sha256"]))
        else:
            receipts["rusty_paired_archive"] = {"status": "unavailable_for_frozen_reporting", "sha256": paired["sha256"],
                                                 "recovery": recovery(args, "rusty_paired_archive")}
    for name in sorted(tools | ({"ffichecker"} if "rusty" in tools and args.rusty_cache is None else set())):
        stage(f"{name}_image", lambda name=name: ensure_image(name, log, args))
    if "rusty" in tools:
        expected = index["verified_rusty_registry_sha256"]
        if args.rusty_cache or "ffichecker_image" in receipts:
            def registry_input():
                path = args.rusty_cache or rusty_registry(work / "registry.tar", log, args, expected)
                if not path.is_file() or sha(path) != expected:
                    raise Blocked(f"RUSTY registry checksum differs: expected {expected}")
                return path

            stage("rusty_registry", lambda: configurable("rusty_cache",
                  registry_input, expected))
    if "mirilli" in tools and (args.mirilli_cache or
            {"mirilli_image", "rq1_corpus", "worktree_inputs"} <= receipts.keys()):
        stage("mirilli_cache", lambda: configurable("mirilli_cache",
              lambda: args.mirilli_cache or mirilli_cache(work, log, args)))
    if "pincer" in tools and args.pincer_cache:
        options["--pincer-cache"] = str(args.pincer_cache)
    for name in sorted(tools):
        stage(f"{name}_inputs", lambda name=name: baseline.preflight_inputs(name, args))
    if args.fetch_cargo and (staged is None or "extension_sources" in receipts):
        if not args.explicit_cargo_home:
            args.cargo_home = work / "cargo-home"
        native = stage("native_cargo", lambda: fetch_native(
            args, work, log, prepared_targets,
            args.rq3_archive if "rq3_archive" in receipts else None,
            external.checked_sources(args.rusty_upstream) if "rusty_upstream" in receipts else None, staged=staged))
        if native:
            options["--cargo-home"] = native["path"]
    reuse = [word for option, value in options.items() for word in (option, value)]
    save(out / "prepared.json", {"scratch": str(work), "inputs": receipts, "blockers": blockers, "reuse_argv": reuse})
    if reuse:
        print("Prepared input arguments:", shlex.join(reuse), flush=True)
    return blockers
