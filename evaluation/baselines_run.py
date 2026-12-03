"""Replay the immutable baseline runners with installed-CQPL comparison inputs.

Only orchestration changes are applied to temporary copies: local image use,
cohort restriction, timing receipts and handoff to the unified reporter.
"""
import json
import os
import stat
import shutil
import subprocess
import sys
import tarfile
from collections import defaultdict
from pathlib import Path
from statistics import median

from evaluation.portable_cargo import copy_inputs
from evaluation.reporting import binary, cell, frozen_baseline, TOOLS
from evaluation.run_io import ROOT, FROZEN, REFERENCE, TIMING_PROTOCOL, Blocked, command, frozen_blob, git, load, rows, save, sha, unique

PACKAGES = {"ffichecker": "rq3", "rusty": "rq3_rusty", "pincer": "rq3_pincer", "mirilli": "rq3_mirilli"}
MIRILLI_SOURCE_REVISION = "35f791f21658e1648070abeae67083cd0e23f922"


def check_mirilli_cache(cache):
    def fail(error):
        raise Blocked(f"MiriLLI cache inaccessible: {error}; prepare a new cache with --prepare")

    try:
        for root, directories, files in os.walk(cache, followlinks=False, onerror=fail):
            for name in directories + files:
                path = Path(root) / name
                mode = path.lstat().st_mode
                if stat.S_ISLNK(mode):
                    if not path.resolve(strict=True).is_relative_to(cache.resolve()):
                        raise Blocked(f"MiriLLI cache symlink escapes cache: {path}")
                elif stat.S_ISDIR(mode):
                    with os.scandir(path):
                        pass
                elif stat.S_ISREG(mode):
                    with path.open("rb") as stream:
                        stream.read(1)
                else:
                    raise Blocked(f"unsupported MiriLLI cache entry: {path}")
    except OSError as error:
        fail(error)


def image(name):
    directory = ROOT / "baselines" / name
    return (directory / ("image.txt" if name == "ffichecker" else "DOCKERHUB_IMAGE.txt")).read_text().strip()


def local_image(name):
    if os.getuid() == 0:
        raise Blocked(f"{name} replay requires a non-root Docker user")
    if not shutil.which("docker"):
        raise Blocked(f"{name} requires Docker and the local immutable image {image(name)}")
    reference = image(name)
    result = subprocess.run(["docker", "image", "inspect", reference, "--format", "{{json .}}"],
                            capture_output=True, text=True, timeout=30)
    if result.returncode:
        raise Blocked(f"{name}: acquire or load {reference} before evaluation: {result.stderr.strip()}")
    metadata = json.loads(result.stdout)
    if reference not in (metadata.get("RepoDigests") or []) or metadata.get("Os") != "linux" or metadata.get("Architecture") != "amd64":
        raise Blocked(f"{name} local image does not attest the pinned linux/amd64 repository digest")
    expected = metadata["Id"]
    if name == "mirilli":
        expected = load(ROOT / "baselines/mirilli/DOCKERHUB_MANIFEST.json")["config"]["digest"]
    elif name in ("rusty", "pincer"):
        expected = (ROOT / f"baselines/{name}/DOCKER_IMAGE_ID.txt").read_text().strip()
    if metadata["Id"] != expected:
        raise Blocked(f"{name} local image ID differs from the frozen image")
    return {"image": reference, "image_id": expected, "platform": "linux/amd64"}


def preflight_inputs(name, args):
    relative = f"cqpl/artifact/{PACKAGES[name]}"
    expected_tree = load(FROZEN / "SOURCES.json")["git_packages"][name]["tree"]
    if git("rev-parse", f"{REFERENCE}:{relative}").decode().strip() != expected_tree:
        raise Blocked(f"{name} historical replay package differs from the frozen Git tree")
    receipt = {"historical_package": relative, "tree": expected_tree, "reference": REFERENCE}
    if name == "mirilli":
        git("cat-file", "-e", f"{MIRILLI_SOURCE_REVISION}:tests_and_target_repos")
        receipt["source_revision"] = MIRILLI_SOURCE_REVISION
        cache = args.mirilli_cache
        if not cache or not all((cache / part).is_dir() for part in ("cargo-home/registry", "cache/miri", "tmp")):
            raise Blocked("MiriLLI requires --mirilli-cache with the prepared cargo-home, cache and tmp")
        check_mirilli_cache(cache)
        receipt["cache"] = str(cache)
    elif name == "rusty":
        digest = load(FROZEN / "SOURCES.json")["verified_rusty_registry_sha256"]
        if not args.rusty_cache or not args.rusty_cache.is_file() or sha(args.rusty_cache) != digest:
            raise Blocked("RUSTY requires --rusty-cache with the checksum-pinned registry.tar")
        receipt.update(cache=str(args.rusty_cache), cache_sha256=digest)
    elif name == "pincer":
        digest = (FROZEN / "rq2/pincer/CARGO_CACHE_SHA256.txt").read_text().strip()
        if args.pincer_cache:
            if not args.pincer_cache.is_file() or sha(args.pincer_cache) != digest:
                raise Blocked("Pincer cache differs from the frozen cache checksum")
        receipt.update(cache=str(args.pincer_cache) if args.pincer_cache else "bundled in reference Git tree",
                       cache_sha256=digest)
    return receipt


def historical_package(name, scratch):
    relative = "cqpl/artifact/" + PACKAGES[name]
    directory = scratch / "reference"
    directory.mkdir()
    # Extract the immutable Git tree without checking out a branch or writing to Git metadata.
    proc = subprocess.Popen(["git", "-C", str(ROOT), "archive", REFERENCE, relative], stdout=subprocess.PIPE)
    try:
        with proc.stdout, tarfile.open(fileobj=proc.stdout, mode="r|") as stream:
            for item in stream:
                path = directory / item.name
                if not path.resolve().is_relative_to(directory) or not (item.isreg() or item.isdir()):
                    raise Blocked(f"unexpected Git archive entry: {item.name}")
                if item.isdir():
                    path.mkdir(parents=True, exist_ok=True)
                else:
                    path.parent.mkdir(parents=True, exist_ok=True)
                    with stream.extractfile(item) as source, path.open("wb") as target:
                        shutil.copyfileobj(source, target)
    finally:
        proc.stdout.close()
        code = proc.wait()
    if code:
        raise Blocked(f"cannot recover historical Git package {relative}")
    return directory / relative


def replace(source, old, new, count=1):
    if source.count(old) != count:
        raise Blocked(f"historical baseline adapter anchor changed: {old[:100]!r}")
    return source.replace(old, new)


def ffi_adapter(package, out, targets, staged=None, cache=None):
    source = (package / "scripts/run_rq3_v5.py").read_text()
    source = replace(source, 'rows.sort(key=lambda r: r["test_name"])',
                     'rows = [r for r in rows if r["test_name"] in set(json.loads(os.environ["AE3_TARGETS"]))]\n'
                     'rows.sort(key=lambda r: r["test_name"])')
    source = replace(source, "import os\n", "import os\nimport json\n")
    source = replace(source, '"docker", "run", "--rm",', '"docker", "run", "--rm", "--pull=never",', 2)
    source = replace(source, "        name = row", "        ae3_started = time.perf_counter_ns()\n        name = row")
    source = replace(source, "        out.flush()\n        counts", """        out.flush()
        (case_dir / "ae3-time.json").write_text(json.dumps({"elapsed_ns": time.perf_counter_ns() - ae3_started}))
        counts""")
    source = replace(source, '            start = time.monotonic()',
                     '            (case_dir / "ae3-adaptation-complete").touch()\n            start = time.monotonic()')
    source = replace(source, "            start = time.monotonic()", """            start = time.monotonic()
            launch_ns = time.perf_counter_ns()""")
    source = replace(source, "            rc = result.returncode", """            (case_dir / "analysis-time.json").write_text(json.dumps({
                "elapsed_ns": time.perf_counter_ns() - launch_ns, "exit_code": result.returncode}))
            rc = result.returncode""")
    if staged:
        source = replace(source, "            rc = result.returncode",
                         '            (case_dir / "docker.command.json").write_text(json.dumps(result.args))\n'
                         '            rc = result.returncode')
        source = replace(source, 'rows.sort(key=lambda r: r["test_name"])',
                         'with open(os.environ["AE3_APPROVED_ANNOTATIONS"]) as approved:\n'
                         '    rows.extend(r for r in csv.DictReader(approved) if r["test_name"] '
                         'in json.loads(os.environ["AE3_NEW_TARGETS"]))\n'
                         'rows.sort(key=lambda r: r["test_name"])')
        source = replace(source, "        src = DATASET / name",
                         "        new_case = name in json.loads(os.environ['AE3_NEW_TARGETS'])\n"
                         "        src = (Path(os.environ['AE3_NEW_SOURCE_ROOT']) if new_case else DATASET) / name")
        source = replace(source, """            cc_changed, adaptations = adapt_project(
                src, dst, case_dir
            )""", """            if new_case:
                shutil.copytree(src, dst)
                (case_dir / "compatibility.patch").write_text("")
                cc_changed, adaptations = False, []
            else:
                cc_changed, adaptations = adapt_project(src, dst, case_dir)""")
    if cache:
        source = replace(source, 'export CARGO_NET_OFFLINE=true',
                         'export CARGO_NET_OFFLINE=true\n'
                         'if [ -d /extension-cargo ]; then\n'
                         '    export CARGO_HOME=/extension-cargo\n'
                         '    export CARGO_REGISTRIES_CRATES_IO_PROTOCOL=git\n'
                         'fi')
        source = replace(source, 'f"type=bind,src={dst},dst=/input,readonly",',
                         'f"type=bind,src={dst},dst=/input,readonly",\n'
                         '                        "--mount", "type=bind,src=" + '
                         'os.environ["AE3_FFICHECKER_CACHE"] + ",dst=/extension-cargo",')
    script = out / "adapter.py"
    script.write_text(source)
    env = {"ROOT": str(ROOT), "DATASET": str(ROOT / "tests_and_target_repos"),
           "ORACLE": str(ROOT / "evaluation/oracles/RQ1_ORACLE_175.csv"),
           "RQ3": str(out), "IMAGE": image("ffichecker"), "AE3_TARGETS": json.dumps(targets)}
    return [sys.executable, script, "all"], env


def rusty_adapter(package, out, targets, cache, staged=None, cache_sha=None):
    source = (package / "replay_rusty_rq3.py").read_text()
    source = replace(source, "    sp.run(['docker','pull',image], check=True)\n", "")
    source = replace(source, "        sp.run(['docker','pull',prov['cache_image']], check=True)\n", "")
    source = replace(source, "'docker','run','--rm',", "'docker','run','--rm','--pull=never',", 2)
    source = replace(source, "targets = (a/'cohort.txt').read_text().splitlines()",
                     "targets = [n for n in (a/'cohort.txt').read_text().splitlines() if n in json.loads(os.environ['AE3_TARGETS'])]")
    source = replace(source, "            src=a/'cases'/n", "            ae3_started=time.perf_counter_ns()\n            src=a/'cases'/n")
    source = replace(source, "writer.writerow(row); f.flush(); rows.append(row)", """writer.writerow(row); f.flush(); rows.append(row)
            jsonfile(case/'ae3-time.json',{'elapsed_ns':time.perf_counter_ns()-ae3_started})""")
    # The historical postcondition compares to the complete historical run.
    # AE-3 compares every selected case independently after the same runner returns.
    start, end = "    runner.evaluate(out,rows,oracle,refs,ff)", "\ndef main():"
    a, b = source.index(start), source.index(end)
    source = source[:a] + source[b:]
    source = replace(source, "                proc=sp.run(cmd,stdout=log,stderr=sp.STDOUT)", """
                launch_ns=time.perf_counter_ns()
                proc=sp.run(cmd,stdout=log,stderr=sp.STDOUT)
                elapsed_ns=time.perf_counter_ns()-launch_ns
            jsonfile(case/'analysis-time.json',{'elapsed_ns':elapsed_ns,'exit_code':proc.returncode})""".lstrip("\n"))
    if staged:
        source = replace(source, "            jsonfile(case/'analysis-time.json'",
                         "            jsonfile(case/'docker.command.json',cmd)\n"
                         "            jsonfile(case/'analysis-time.json'")
        source = replace(source, "    rows=[]\n    with (out/'results.tsv')",
                         "    targets = json.loads(os.environ['AE3_TARGETS'])\n    rows=[]\n    with (out/'results.tsv')")
        source = replace(source, "            shutil.copytree(src/'input',inp)",
                         "            new_case = n in json.loads(os.environ['AE3_NEW_TARGETS'])\n"
                         "            shutil.copytree(Path(os.environ['AE3_NEW_SOURCE_ROOT'])/n if new_case else src/'input',inp)")
        source = replace(source, "for p in src.iterdir():", "for p in (() if new_case else src.iterdir()):")
        source = replace(source, "flags=ff[n]", "flags=[] if new_case else ff[n]")
        source = replace(source, "adaptations=original[n]['adaptations']",
                         "adaptations='' if new_case else original[n]['adaptations']")
        source = replace(source, """            require(proc.returncode==0 and (output/'result.json').is_file(),
                    'Container/runner infrastructure failure: '+n+'; inspect '+str(case/'container.log'))""",
                         """            if proc.returncode != 0 or not (output/'result.json').is_file():
                jsonfile(output/'result.json', {'status':'RUNNER_FAILURE','exit_code':proc.returncode})""")
    if cache_sha:
        source = replace(source, "pub.sha(cache)==prov['cache_sha256']",
                         "pub.sha(cache)==os.environ['AE3_EXTENSION_CACHE_SHA']")
    script = out / "adapter.py"
    script.write_text(source)
    return [sys.executable, script, "--artifact", package / "published_run", "--image", image("rusty"),
            "--output", out / "native", "--cache", cache], {"AE3_TARGETS": json.dumps(targets)}


def pincer_adapter(package, out, work, targets, cache, staged=None, cache_sha=None):
    source = (package / "publish_pincer_rq3.py").read_text()
    source = replace(source, "'docker','run','--rm',", "'docker','run','--rm','--pull=never',", 2)
    source = replace(source, "cache=output/'cargo-cache'", "cache=Path(os.environ['AE3_PINCER_CACHE'])")
    source = replace(source, "    for i,n in enumerate(names,1):\n        start=time.monotonic();", """    names=[n for n in names if n in json.loads(os.environ['AE3_TARGETS'])]
    for i,n in enumerate(names,1):
        ae3_started=time.perf_counter_ns()
        start=time.monotonic();""")
    source = replace(source, "        print(f'[{i}/175] {n}: {status}", """        dump(case/'ae3-time.json',{'elapsed_ns':time.perf_counter_ns()-ae3_started})
        print(f'[{i}/175] {n}: {status}""")
    start, end = "    differences=[{'test_name':", "\ndef publish_image"
    a, b = source.index(start), source.index(end, source.index(start))
    source = source[:a] + source[b:]
    source = replace(source, "            return m.stage(cmd,label,out,300,cname)", """            launch_ns=time.perf_counter_ns()
            rc,timeout=m.stage(cmd,label,out,300,cname)
            dump(case/(label+'-time.json'),{'elapsed_ns':time.perf_counter_ns()-launch_ns,
                                         'exit_code':rc,'timeout':timeout})
            return rc,timeout""")
    if staged:
        source = replace(source, "    names=[n for n in names if n in json.loads(os.environ['AE3_TARGETS'])]",
                         "    names=json.loads(os.environ['AE3_TARGETS'])")
        source = replace(source, "shutil.copytree(pub/'cases'/n/'input',inp)",
                         "new_case=n in json.loads(os.environ['AE3_NEW_TARGETS']); "
                         "shutil.copytree(Path(os.environ['AE3_NEW_SOURCE_ROOT'])/n if new_case else "
                         "pub/'cases'/n/'input', inp/'tests_and_target_repos'/n if new_case else inp)")
        source = replace(source, "row=dict(old[n])", "row=dict(old.get(n, {k:'' for k in m.FIELDS})); "
                         "row.update(test_name=n, family=n.split('/')[0])")
    if cache_sha:
        source = replace(source, "sha(cachefile)==(pub/'CARGO_CACHE_SHA256.txt').read_text().strip()",
                         "sha(cachefile)==os.environ['AE3_EXTENSION_CACHE_SHA']")
    script = out / "adapter.py"
    script.write_text(source)
    return [sys.executable, script, "replay", "--artifact", package, "--image", image("pincer"),
            "--output", out / "native", "--cache", cache or package / "cargo-cache.tar.gz"], {
                "AE3_TARGETS": json.dumps(targets), "AE3_PINCER_CACHE": str(work / "cargo-cache")}


MIRILLI_WRAPPER = """
import csv
import importlib.util
import json
import shutil
import sys
from pathlib import Path
from types import SimpleNamespace

def load_module(name, file):
    spec = importlib.util.spec_from_file_location(name, file)
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod

runner_path, classifier_path, root, out, scratch, cache = map(Path, sys.argv[1:7])
names = json.loads(sys.argv[7])
runner = load_module('pinned_mirilli', runner_path)
classifier = load_module('pinned_operations', classifier_path)
a = SimpleNamespace(root=root, workspace=scratch, offline_only=True)
campaign = runner.Campaign(a, out, cache)
a_out = classifier.Archive(out)
with (out/'results.tsv').open('w',newline='') as stream:
    writer = csv.DictWriter(stream, fieldnames=runner.FIELDS, delimiter='\\t')
    writer.writeheader()
    for name in names:
        runner.require(shutil.disk_usage('/').free >= 3*runner.GIB
                       and shutil.disk_usage(scratch).free >= 5*runner.GIB
                       and shutil.disk_usage(out).free >= 2*runner.GIB,
                       'Storage guard: campaign stopped')
        row = campaign.one(name)
        writer.writerow(row)
        stream.flush()
        case = 'cases/' + name
        diagnostics = []
        if row['input_integrity']=='OK' and row['status'] in classifier.USEFUL:
            _, sources = classifier.snapshot(a_out, case, 'adapted')
            error = (out/case/'mirilli.stderr.log').read_text(errors='replace')
            diagnostics, _ = classifier.diagnostic_records(name, error, sources)
            if len(diagnostics) != row['raw_ml'] + row['raw_ub']:
                raise ValueError('MiriLLI diagnostic count mismatch: ' + name)
        (out/case/'ae3-diagnostics.json').write_text(json.dumps(diagnostics))
"""


def mirilli_adapter(out, scratch, targets, cache, staged=None, portable=False):
    script = out / "adapter.py"
    script.write_text(MIRILLI_WRAPPER)
    relative = "cqpl/artifact/rq3_mirilli/scripts/"
    runner = frozen_blob(relative + "run_mirilli_all175_v2.py").decode()
    runner = replace(runner, "        row=dict.fromkeys(FIELDS,'');",
                     "        ae3_started=time.perf_counter_ns()\n        row=dict.fromkeys(FIELDS,'');")
    runner = replace(runner, "            dump(out/'result.json',row)\n            self.cleanup",
                     "            dump(out/'result.json',row)\n            dump(out/'ae3-time.json',{'elapsed_ns':time.perf_counter_ns()-ae3_started})\n            self.cleanup")
    runner = replace(runner, "        start=time.monotonic(); host_timeout=False", """        start=time.monotonic(); host_timeout=False
        launch_ns=time.perf_counter_ns()""")
    runner = replace(runner, "        (out/(label+'.exit_code.txt')).write_text(str(rc)+'\\n')",
                     """        dump(out/(label+'-time.json'),{'elapsed_ns':time.perf_counter_ns()-launch_ns,
                                         'exit_code':rc,'timeout':host_timeout or rc==124})
        (out/(label+'.exit_code.txt')).write_text(str(rc)+'\\n')""")
    if staged:
        runner = replace(runner, "            archive(self.a.root,[rel,FIXTURE],work)",
                         """            if name in json.loads(os.environ['AE3_NEW_TARGETS']):
                shutil.copytree(Path(os.environ['AE3_NEW_SOURCE_ROOT'])/name, proj)
                archive(self.a.root, [FIXTURE], work)
            else:
                archive(self.a.root, [rel,FIXTURE], work)""")
    source = out / "runner.py"
    source.write_text(runner)
    classifier = out / "classifier.py"
    classifier.write_bytes(frozen_blob(relative + "generate_mirilli_rq3_operations.py"))
    isolated_cache = scratch / "mirilli-cache"
    # Preserve the approved dependency cache and keep mutable mounts private.
    if portable:
        copy_inputs(cache, isolated_cache, mirilli=True)
    else:
        shutil.copytree(cache, isolated_cache, symlinks=True)
    return [sys.executable, script, source, classifier, ROOT, out, scratch, isolated_cache, json.dumps(targets)], {}


def clean_disposable_cache(name, work, out):
    """Remove generated files with the container identity that can own them."""
    cache = work / {"ffichecker": "ffichecker-cargo", "mirilli": "mirilli-cache"}[name]
    if cache.is_symlink() or cache.resolve().parent != work.resolve() or cache.stat().st_uid != os.getuid():
        raise Blocked(f"unsafe disposable cache cleanup path: {cache}")
    # As in the pinned MiriLLI case cleanup, find never follows symlinks.
    # Only the private cache is mounted, after the analyzer timing has ended.
    result = command(["docker", "run", "--rm", "--pull=never", "--network", "none",
                      "--user", "0:0", "--cap-drop", "ALL", "--cap-add", "DAC_OVERRIDE",
                      "--security-opt", "no-new-privileges",
                      "--mount", f"type=bind,src={cache},dst=/cache",
                      "--entrypoint", "/usr/bin/find", image(name), "/cache", "-mindepth", "1", "-delete"],
                     out, "cache-cleanup", work, os.environ, 120)
    if result["status"] != "OK" or any(cache.iterdir()):
        raise Blocked(f"{name} disposable cache cleanup incomplete; preserved {cache}, see {out}/cache-cleanup.stderr")


def baseline_attempt(name, package, out, work, targets, args, staged=None):
    out.mkdir(parents=True)
    invalid = getattr(args, "extension_blocked", {}).get(name, {})
    blocked = {n: {"status": invalid[n], "predictions": {}, "elapsed_ns": None, "analysis": None}
               for n in targets if n in invalid}
    targets = [n for n in targets if n not in blocked]
    if not targets:
        save(out / "normalized.json", {"process": None, "targets": blocked})
        return blocked, "PREPARATION_BLOCKED"
    new_targets = {n for n in targets if staged and (staged / name / n).is_dir()}
    extension_cache = getattr(args, "extension_caches", {}).get(name)
    extension_sha = sha(extension_cache) if extension_cache and extension_cache.is_file() else None
    if name == "ffichecker":
        argv, env = ffi_adapter(package, out, targets, new_targets, extension_cache)
        if extension_cache:
            isolated_cache = work / "ffichecker-cargo"
            copy_inputs(extension_cache, isolated_cache)
            env["AE3_FFICHECKER_CACHE"] = str(isolated_cache)
    elif name == "rusty":
        argv, env = rusty_adapter(package, out, targets, extension_cache or args.rusty_cache,
                                  staged is not None, extension_sha)
    elif name == "pincer":
        argv, env = pincer_adapter(package, out, work, targets, extension_cache or args.pincer_cache,
                                   new_targets, extension_sha)
    else:
        argv, env = mirilli_adapter(out, work, targets, extension_cache or args.mirilli_cache, new_targets,
                                   portable=extension_cache is not None)
    if extension_sha:
        env["AE3_EXTENSION_CACHE_SHA"] = extension_sha
    if staged is not None:
        from evaluation.dataset_extension import DIRECTORY
        env.update(AE3_NEW_TARGETS=json.dumps(sorted(new_targets)),
                   AE3_NEW_SOURCE_ROOT=str(staged / name),
                   AE3_APPROVED_ANNOTATIONS=str(getattr(args, "extension_annotation_path",
                                                      DIRECTORY / "APPROVED_ANNOTATIONS.csv")))
    run = command(argv, out, "baseline", work, dict(os.environ, PYTHONDONTWRITEBYTECODE="1", **env), None)
    if name == "ffichecker":
        outputs = list(out.glob("runs/*/results.tsv"))
        native = outputs[0].parent if len(outputs) == 1 else out
    else:
        native = out if name == "mirilli" else out / "native"
    result_file = native / "results.tsv"
    cases = unique(rows(result_file), lambda row: row["test_name"]) if result_file.is_file() else {}
    records = dict(blocked)
    for target in targets:
        case = native / "cases" / target
        raw = cases.get(target)
        analysis_file = case / ("mirilli-time.json" if name == "mirilli" else "analysis-time.json")
        analysis = load(analysis_file) if analysis_file.is_file() else None
        if raw is None:
            records[target] = {"status": "MISSING_BASELINE_RECORD", "predictions": {}, "elapsed_ns": None,
                               "analysis": analysis}
            continue
        status = raw["status"]
        timing = case / "ae3-time.json"
        diagnostics = []
        predictions = {}
        adaptation = None
        if name == "ffichecker":
            original = ROOT / "tests_and_target_repos" / target
            frozen = package / "published_run/cases" / target / "input"

            def file_hashes(root):
                return {p.relative_to(root).as_posix(): sha(p) for p in sorted(root.rglob("*")) if p.is_file()
                        and not {"target", ".git"}.intersection(p.relative_to(root).parts)}

            if target in new_targets:
                original = staged / "original" / target
                frozen = staged / name / target
            adaptation = {"original": file_hashes(original), "expected_adapted": file_hashes(frozen),
                          "observed_adapted": file_hashes(case / "input"), "rules": raw["adaptations"]}
            if not (case / "ae3-adaptation-complete").is_file():
                status = "PREPARATION_FAILURE"
            elif adaptation["expected_adapted"] != adaptation["observed_adapted"]:
                status = "ADAPTATION_DRIFT"
        if name == "mirilli":
            evidence = case / "ae3-diagnostics.json"
            diagnostics = load(evidence) if evidence.is_file() else []
            if not evidence.is_file() or any(not d["decision"] for d in diagnostics):
                status = "SEMANTIC_REVIEW_REQUIRED"
            elif status in ("EXIT_ZERO", "DIAGNOSTIC_REVIEW") and raw["input_integrity"] == "OK":
                resolved = {d["decision"] for d in diagnostics}
                predictions = {prop: prop in resolved for prop in ("ML", "DF", "UAF", "AM")}
        elif status == "COMPLETED":
            if name == "pincer":
                predictions = {prop: int(raw[f"raw_{prop.lower()}"]) > 0 for prop in ("DF", "UAF")}
            else:
                mapping = {"ML": "pred_ml", "DF": "pred_df"}
                mapping.update({"UAF": "pred_uaf", "AM": "pred_am"} if name == "rusty" else {"UAF/AM": "pred_uaf"})
                predictions = {prop: binary(raw[col]) for prop, col in mapping.items()}
        records[target] = {"status": status, "predictions": predictions, "raw": raw, "diagnostics": diagnostics,
                           "adaptation": adaptation,
                           "elapsed_ns": analysis["elapsed_ns"] if analysis else None,
                           "analysis": analysis,
                           "case_envelope_ns": load(timing)["elapsed_ns"] if timing.is_file() else None,
                           "timing_boundary": "docker-invocation-v2"}
    save(out / "normalized.json", {"process": run, "targets": records})
    if extension_cache and name in ("ffichecker", "mirilli"):
        try:
            clean_disposable_cache(name, work, out)
        except (Blocked, OSError) as exc:
            # Normalized analysis and its timing are independently complete.
            # Keep the scratch for inspection instead of hiding those records.
            save(out / "cache-cleanup-issue.json", {"scratch": str(work), "error": str(exc)})
    return records, run["status"]


def evaluated_cells(name, reference, baseline, cqpl, repetition, prospective=False):
    index = unique((r for r in cqpl if r.get("primary", True)), lambda row: (row["target_id"], row["property"]))
    result = []
    for old in reference:
        target, prop = old["target_id"], old["property"]
        if target not in baseline and not prospective:
            continue
        properties = ("UAF", "AM") if prop == "UAF/AM" else (prop,)
        cqpl_rows = [index.get((target, key)) for key in properties]
        observed = None
        if all(row is not None and row["execution_status"] == "OK" and row["operational_detection"] is not None
               for row in cqpl_rows):
            observed = any(row["operational_detection"] for row in cqpl_rows)
            if any(row["ground_truth"] for row in cqpl_rows) != old["ground_truth"]:
                raise Blocked(f"{name} oracle mapping mismatch for {target}/{prop}")
        raw = baseline.get(target, {"status": "MISSING_BASELINE_RECORD", "predictions": {}})
        predicted = raw["predictions"].get(prop)
        eligible = prospective or old["paired"]
        paired = eligible and observed is not None and predicted is not None
        item = cell(target, prop, old["ground_truth"], observed, predicted, paired, raw["status"])
        item["repetition"] = repetition
        if prospective:
            item["eligible"] = eligible
            item["cqpl_statuses"] = [row["execution_status"] if row else "MISSING_QUERY_RECORD"
                                     for row in cqpl_rows]
            item["unpaired_reasons"] = ([] if paired else
                (["CQPL_UNAVAILABLE"] if observed is None else []) +
                (["BASELINE_UNAVAILABLE"] if predicted is None else []))
        else:
            item.update(frozen_paired=old["paired"], frozen_baseline_status=old["baseline_status"],
                        frozen_baseline_prediction=old["baseline_prediction"], frozen_cqpl_prediction=old["cqpl_prediction"])
        result.append(item)
    return result


def paired_times(cells, cqpl, times, baseline_runs, repetitions, required_scope):
    by_project = defaultdict(list)
    for row in cells:
        if row.get("eligible", row.get("frozen_paired")):
            by_project[row["target_id"]].append(row)
    durations = {(r["target_id"], r["repetition"], r["property"]): r["elapsed_ns"]
                 for r in cqpl if r["primary"] and r["execution_status"] == "OK"}
    producer = {(t["target_id"], t["repetition"]): t["producer"]["elapsed_ns"]
                for t in times if t.get("timing_protocol") == TIMING_PROTOCOL
                and t["producer"]["status"] == "OK"}
    result = []
    for target, cohort in by_project.items():
        if len({r["repetition"] for r in cohort}) != repetitions or not all(r["paired"] for r in cohort):
            continue
        samples, comparator = [], []
        for number, run in enumerate(baseline_runs, 1):
            props = {p for r in cohort if r["repetition"] == number
                     for p in (("UAF", "AM") if r["property"] == "UAF/AM" else (r["property"],))}
            scope = {r["property"] for r in cohort if r["repetition"] == number}
            baseline_ns = run[target]["elapsed_ns"]
            if (scope != required_scope or baseline_ns is None or (target, number) not in producer
                    or producer[target, number] is None
                    or any(durations.get((target, number, p)) is None for p in props)):
                break
            samples.append(producer[target, number] + sum(durations[target, number, p] for p in props))
            comparator.append(baseline_ns)
        if len(samples) == repetitions:
            result.append({"target_id": target, "cqpl_ns": median(samples), "baseline_ns": median(comparator),
                           "cqpl_repetitions_ns": samples, "baseline_repetitions_ns": comparator,
                           "cqpl_timing_protocol": TIMING_PROTOCOL, "properties": sorted(required_scope),
                           "baseline_timing_boundary": "docker-invocation-v2",
                           "directly_comparable": False})
    return result
