"""Installed CQPL adapter for the RQ1 corpus and the frozen RQ3 snapshots."""
import hashlib
import os
import re
import shlex
import shutil
import tarfile
from pathlib import Path
from time import perf_counter_ns

from evaluation.run_io import ROOT, FROZEN, Blocked, command, git, load, member, save, sha
from evaluation.rq1.scripts.protocol import GROUPS, QUERIES, detection, source_tree_sha, target_capabilities

PROFILE = ROOT / "cqpl/analysis_profiles/full_memory_safety_v1.json"
ORACLE = ROOT / "evaluation/oracles/RQ1_ORACLE_175.csv"
CAPABILITIES = ROOT / "evaluation/config/A3_TARGET_CAPABILITIES.tsv"
ENTRY = ROOT / "cqpl/regression/reference/entry_overrides.json"
TARGETS = ROOT / "evaluation/config/TARGET_ANALYSIS_CONFIG.tsv"
MANIFEST = ROOT / "cqpl/evaluation_manifests/full_memory_safety_v1/dataset_targets_196.txt"
RQ3_INPUTS = ROOT / "evaluation/rq3/inputs.json"
RQ3_OUTPUTS = {"--annotated-icfg-out": "graph.json", "--allocation-identity-out": "identity.json",
               "--analysis-out-dir": "analysis", "--semantic-coverage-out": "coverage.json",
               "--cargo-plan-out": "cargo-plan.json"}


def rq1_targets():
    names = [line for line in MANIFEST.read_text().splitlines() if line.startswith(tuple(GROUPS))]
    if len(set(names)) != 175 or len(names) != 175 or any(sum(n.startswith(k) for n in names) != v for k, v in GROUPS.items()):
        raise Blocked("RQ1 target manifest differs from the frozen 175-project cohort")
    return names


def pilot_targets(names, count):
    return sorted(names, key=lambda name: (hashlib.sha256(name.encode()).hexdigest(), name))[:count] if count else list(names)


def validate_corpus(names):
    reference = load(FROZEN / "rq1/campaign/PROVENANCE.json")["target_source_tree_sha256"]
    if set(reference) != set(names):
        raise Blocked("subject manifest and frozen source digests disagree")
    for name in names:
        if source_tree_sha(ROOT / "tests_and_target_repos" / name) != reference[name]:
            raise Blocked(f"benchmark source drift: {name}")
    return reference


def rq1_prepare(name, work, output, executable):
    subject = work / "checkout" / "tests_and_target_repos" / name
    shutil.copytree(ROOT / "tests_and_target_repos" / name, subject, ignore=shutil.ignore_patterns("target", ".git"))
    # Four predeclared build scripts include this fixture using a repository-relative path.
    shared = Path("cqpl/fixtures/ene1_external_library")
    shutil.copytree(ROOT / shared, work / "checkout" / shared)
    profile = load(PROFILE)
    argv = [executable, subject, *profile["crema_flags"]]
    entry = load(ENTRY).get(name)
    if entry:
        argv += ["--entry", entry]
    for line in TARGETS.read_text().splitlines():
        if line and not line.lstrip().startswith("#"):
            target, selection, _ = line.split("\t", 2)
            if target == name and selection != "-":
                argv += ["--cargo-target", selection]
    if "a3_bodyless_enum_constructor_callback_v1" in target_capabilities(CAPABILITIES).get(name, ()):
        argv += ["--a3-bodyless-enum-constructor-callback-v1"]
    for flag, path in RQ3_OUTPUTS.items():
        argv += [flag, output / path]
    return subject, argv


def safe_relative(name):
    path = Path(name)
    if path.is_absolute() or ".." in path.parts or not path.parts:
        raise Blocked(f"invalid frozen relative path: {name}")
    return path


def rq3_prepare(project, archive, work, output, executable):
    subject = work / "subject"
    with tarfile.open(archive, "r:gz") as source:
        for name, expected in project["snapshot_files_sha256"].items():
            data = member(source, project["source_archive_member_prefix"] + name)
            if hashlib.sha256(data).hexdigest() != expected:
                raise Blocked(f"RQ3 source checksum mismatch: {project['project']}/{name}")
            path = subject / safe_relative(name)
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_bytes(data)
        raw = member(source, project["crema_command_archive_member"])
        if hashlib.sha256(raw).hexdigest() != project["crema_command_sha256"]:
            raise Blocked(f"RQ3 command checksum mismatch: {project['project']}")
        argv = shlex.split(raw.decode())
    if len(project["query_entries"].values()) != 5 or len(set(project["query_entries"].values())) != 1:
        raise Blocked(f"unrecognized RQ3 entry protocol: {project['project']}")
    argv[:2] = [executable, subject]
    for flag, path in RQ3_OUTPUTS.items():
        argv[argv.index(flag) + 1] = output / path
    return subject, argv


# Count physical nonblank/noncomment lines. Strings (including multiline Rust
# raw strings) remain source. Rust block comments nest; C block comments do not.
LEXEMES = re.compile(r'/\*|\*/|//|(?:br|r)(\#*)"|["\']|\\.|\n|[^\s]', re.S)


def authored_lines(text, rust):
    end, depth, quote, code, count = 0, 0, "", False, 0
    for match in LEXEMES.finditer(text):
        token = match.group()
        if match.start() < end:
            continue
        if token == "\n":
            count += code
            code = bool(quote)
        elif depth:
            if token == "*/":
                depth -= 1
            elif token == "/*" and rust:
                depth += 1
        elif quote:
            code = True
            if text.startswith(quote, match.start()):
                end = match.start() + len(quote)
                quote = ""
        elif token == "//":
            end = text.find("\n", match.end())
            if end < 0:
                break
        elif token == "/*":
            depth = 1
        else:
            code = True
            if token == '"' or match.group(1) is not None:
                quote = '"' + (match.group(1) or "")
            elif token == "'" and (not rust or re.match(r"'(?:\\.|[^'\\\n])'", text[match.start():])):
                quote = "'"
    return int(count + code)


def loc(project, subject):
    files = []
    for name in sorted(project["snapshot_files_sha256"]):
        path = Path(name)
        if path.suffix not in (".rs", ".c", ".h") or not (name == "build.rs" or path.parts[0] == "src"):
            continue
        language = "rust" if path.suffix == ".rs" else "c"
        files.append({"path": name, "language": language, "sha256": sha(subject / path),
                      "loc": authored_lines((subject / path).read_text(encoding="utf-8"), language == "rust")})
    return {"method": "physical-authored-lines-v1", "files": files,
            **{language: sum(f["loc"] for f in files if f["language"] == language) for language in ("rust", "c")}}


def execution_env(work, cargo_home=None):
    tmp = work / "tmp"
    tmp.mkdir(parents=True)
    env = dict(os.environ, CREMA_SCRATCH_DIR=str(work / "private"), TMPDIR=str(tmp),
               CARGO_NET_OFFLINE="true", CARGO_INCREMENTAL="0", CARGO_BUILD_JOBS="2")
    env.pop("CARGO_TARGET_DIR", None)
    if cargo_home:
        env["CARGO_HOME"] = str(cargo_home)
    env["RUSTUP_TOOLCHAIN"] = "nightly-2024-11-21"
    return env


def evaluate_query(name, number, query_id, query, primary, graph, graph_sha, graph_entry,
                   producer, entry, output, work, prefix, env, timeout, apply_detection):
    record = {"target_id": name, "query_id": query_id, "primary": primary, "repetition": number,
              "query_sha256": sha(query), "artifact_sha256": graph_sha, "execution_status": "PRODUCER_" + producer["status"],
              "result": None, "subresult": None, "direction": None, "strength": None, "finding_count": None,
              "operational_detection": None, "detection_reason": None, "elapsed_ns": None, "exit_code": None}
    if producer["status"] == "OK":
        explanation = output / f"{query_id}.explain.json"
        stage = command([prefix / "bin/cqpl_checker", graph, query, *entry, "--json",
                         "--explain-json", explanation, "--explain-max-witnesses", "128"],
                        output, query_id, work, env, timeout)
        record.update(execution_status=stage["status"], elapsed_ns=stage["elapsed_ns"], exit_code=stage["exit_code"])
        if stage["status"] == "OK":
            try:
                result, explain = load(output / f"{query_id}.stdout"), load(explanation)
                findings = explain.get("supporting_findings", [])
                expected_entry = entry[1] if entry else graph_entry
                if (explain["schema"] != "cqpl_explanation_v1" or result["entry"] != expected_entry
                        or explain["entry"] != expected_entry or explain["result"] != result["result"]
                        or result["assessment"] != explain["assessment"]
                        or not isinstance(findings, list) or any(not isinstance(f, dict) for f in findings)
                        or result["result"] not in ("tt", "ff", "unk")):
                    raise ValueError("invalid CQPL explanation or result")
                assessment = result["assessment"]
                record.update(result=result["result"], subresult=assessment["subresult"], direction=assessment.get("direction"),
                              strength=assessment.get("strength"), finding_count=len(findings))
                if apply_detection:
                    record["operational_detection"], record["detection_reason"] = detection(
                        record["result"], record["subresult"], len(findings))
            except (OSError, ValueError, KeyError, TypeError, AttributeError) as error:
                record.update(execution_status="INVALID_QUERY_RECORD", detail=str(error))
    return record


def execute_attempt(name, number, output, work, prefix, timeout, project=None, archive=None, cargo_home=None):
    output.mkdir(parents=True)
    env = execution_env(work, cargo_home)
    required = load(PROFILE)["required_capabilities"] if project is None else []
    profile = load(RQ3_INPUTS) if project else None
    queries = ({q: (p, q != "DF_FULL") for q, p in profile["query_paths"].items()} if project else QUERIES)
    start = perf_counter_ns()
    if project:
        subject, argv = rq3_prepare(project, archive, work, output, prefix / "bin/crema")
    else:
        subject, argv = rq1_prepare(name, work, output, prefix / "bin/crema")
    source_before = source_tree_sha(subject)
    preparation = None
    if project is None:
        build_env = dict(env, CARGO_TARGET_DIR=str(work / "prebuild-target"))
        build_env.update(CC=os.environ.get("CQPL_CC", "gcc-11"), CXX=os.environ.get("CQPL_CXX", "g++-11"))
        build = ["rustup", "run", "nightly-2024-11-21", "cargo", "build",
                 "--manifest-path", subject / "Cargo.toml"]
        if (subject / "Cargo.lock").is_file():
            build.append("--locked")
        preparation = command(build, output, "subject-build", subject, build_env, timeout)
    if preparation is not None and preparation["status"] != "OK":
        producer = {"status": "PREBUILD_" + preparation["status"], "elapsed_ns": None,
                    "exit_code": None}
    else:
        producer = command(argv, output, "producer", work, env, timeout)
    if source_tree_sha(subject) != source_before:
        producer.update(status="INPUT_CHANGED", detail="subject files changed outside target trees")
    producer["including_preparation_ns"] = perf_counter_ns() - start
    records = []
    graph = output / "graph.json"
    graph_sha = sha(graph) if graph.is_file() else None
    graph_entry = None
    if producer["status"] == "OK":
        try:
            model = load(graph)
            graph_entry = model["entry"]
            if not isinstance(graph_entry, str) or not graph_entry or not set(required) <= set(model["capabilities"]):
                raise ValueError("missing exported entry or required analysis capabilities")
        except (OSError, ValueError, KeyError, TypeError) as error:
            producer.update(status="INVALID_MODEL", detail=str(error))
    primary_end = None
    for query_id, (relative, primary) in sorted(queries.items(), key=lambda item: not item[1][1]):
        query = ROOT / relative
        # All 45 historical RQ3 query entries equal their producer-selected entry.
        # Preserve the selected root via the frozen CREMA flags, allowing the new
        # export to carry its own contextual node ID after relocation.
        entry = []
        record = evaluate_query(name, number, query_id, query, primary, graph, graph_sha, graph_entry,
                                producer, entry, output, work, prefix, env, timeout, project is None)
        records.append(record)
        if primary:
            primary_end = perf_counter_ns()
    timing = {"target_id": name, "repetition": number, "producer": producer, "subject_build": preparation,
              "primary_elapsed_ns": primary_end - start, "complete_elapsed_ns": perf_counter_ns() - start}
    if project:
        timing["loc"] = loc(project, subject)
    save(output / "attempt.json", {"queries": records, "timing": timing})
    # Preserve private analysis evidence, while leaving compiler/build caches in scratch.
    if (work / "private").is_dir():
        for private in (work / "private").iterdir():
            for name_to_copy in ("ffi_functions.json", "global_icfg.json", "target/crema-svf"):
                source = private / name_to_copy
                if source.is_file():
                    shutil.copy2(source, output / source.name)
                elif source.is_dir():
                    shutil.copytree(source, output / "svf")
    return records, timing
