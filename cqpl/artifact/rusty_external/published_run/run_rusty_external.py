import ast
import csv
import hashlib
import json
import os
import re
import shutil
import subprocess
import sys
import time
import zipfile

from pathlib import Path

# Restricted to the original, hash-pinned twelve-case RUSTY microbenchmark.
assert not sys.flags.optimize, "Run Python without optimization"
root, release, archive, out = (Path(x).resolve() for x in sys.argv[1:5])
artifact = Path(__file__).resolve().parents[1]
assert sys.argv[5:] in ([], ["--preflight"])
assert out.is_dir()
assert not (out / "subjects").exists()


ref = "35f791f21658e1648070abeae67083cd0e23f922"
head = "3de28fe204837dabdfbf16e2f3b768b213a977b5"

boot = release / "bootstrap"
crema = boot / "targets/crema/debug/crema"
checker = boot / "targets/cqpl/debug/cqpl_checker"
svf = root / "SVF-example/src/svf-example"
clang = Path("/usr/bin/clang-14")


rust_cases = [
    "df-01", "df-02", "df-03",
    "leak-01", "leak-02", "np-01",
    "uaf-01", "ub-01", "ub-02", "ub-03"
]

c_cases = ["df-04", "uaf-02"]

cases = rust_cases + c_cases

def sha(path):
    h = hashlib.sha256()
    with path.open("rb") as f:
        for chunk in iter(lambda: f.read(1024 * 1024), b""):
            h.update(chunk)
    return h.hexdigest()

def load(path):
    return json.loads(path.read_text())

def save(path, data):
    path.write_text(json.dumps(data, indent=2) + "\n")

def git(*args):
    return subprocess.check_output(
        ["git", "-C", str(root), *args]
    )

def frozen(path):
    return git("show", f"{ref}:{path}")

def clean():
    assert not git("status", "--porcelain").strip()

def execute(cmd, cwd, log, timeout=1800):
    with log.open("w") as f:
        return subprocess.run(
            ["timeout", "--kill-after=10s", str(timeout)]
            + list(map(str, cmd)),
            cwd=cwd,
            stdout=f,
            stderr=subprocess.STDOUT
        ).returncode

shutil.copy2(Path(__file__), out / "run_rusty_external.py")
print("===== PREFLIGHT =====")

checkout_commit = git("rev-parse", "HEAD").decode().strip()
clean()

def check_artifact_only_descendant(commit):
    git("merge-base", "--is-ancestor", head, commit)
    changed = git("diff", "--name-only", head, commit).decode().splitlines()
    assert all(x.startswith("cqpl/artifact/") for x in changed), changed
    # The canonical RQ1 oracle and target configuration are not publication output.
    for rel in ("cqpl/artifact/RQ1_ORACLE_175.csv",
                "cqpl/artifact/TARGET_ANALYSIS_CONFIG.tsv"):
        git("diff", "--exit-code", head, commit, "--", rel)

check_artifact_only_descendant(checkout_commit)
assert git("diff", "--name-only", "82cba8817a63a8bb0875168b3aea86864a4ac899", head).decode().splitlines() == ["crema/src/cqpl_export.rs"]
# Verify the delivered build inputs and reporter before use.
for line in (artifact / "SHA256SUMS").read_text().splitlines():
    digest, name = line.split("  ", 1)
    path = artifact / name
    assert sha(path) == digest, path


expected_hashes = {
    crema:
        "4caffd9a8feb388d8a61dc0d7b1f2fe6722a9a9f07d9b8fe5e9f4700ff26654b",
    checker:
        "7dea88773b2d9922ee709434c5f699b157b4afa9411784d796545b247fe2ee98",
    svf:
        "415666fb66623e5b0a9ea1293d9aab1d519a08e1d7ff88d7e198db73c645eb49",
    clang:
        "31925065812631303cf9af9a30b2f56427d2102667a87a9fb4ba03a306104589",
    archive:
        "4a897837d6e0ec61704c715af95568ef4d8f9ef56a25132cebcbe0ed2fa2283b"
}

for path, digest in expected_hashes.items():
    assert sha(path) == digest, path
    print("PASS:", path)

provenance = load(boot / "PROVENANCE.json")

check_artifact_only_descendant(provenance["head"])
assert Path(provenance["worktree"]).resolve() == root

for path, digest in provenance["sources"].items():
    assert sha(root / path) == digest, path

assert (root / "crema/target/debug/crema").resolve() == crema
assert (root / "cqpl/cqpl_checker/target/debug/cqpl_checker").resolve() == checker

assert subprocess.check_output(
    ["rustc", "--version"], text=True
).strip() == "rustc 1.84.0-nightly (3fee0f12e 2024-11-20)"

print("PASS: frozen release and toolchain")

# Verify the separately frozen build inputs, independent of any previous run.
with (artifact / "metadata/RUSTY_MICROBENCH_MANIFEST.tsv").open(newline="") as f:
    manifest_rows = list(csv.DictReader(f, delimiter="\t"))
source_manifest = {r["case_id"]: r for r in manifest_rows}
assert len(manifest_rows) == len(source_manifest) == 12
assert set(source_manifest) == set(cases)
assert all(r["archive_sha256"] == expected_hashes[archive] for r in manifest_rows)
lock_rows = load(artifact / "metadata/LOCKFILE_ORDER_AUDIT.json")["cases"]
lock_audit = {r["case_id"]: r for r in lock_rows}
assert len(lock_rows) == len(lock_audit) == 12 and set(lock_audit) == set(cases)
for case in cases:
    base = artifact / "build_inputs" / case
    record = lock_audit[case]
    assert sha(base / "Cargo.lock.original") == record["original_sha256"]
    assert sha(base / "Cargo.lock") == record["canonical_sha256"] == record["observed_post_sha256"]
    assert record["only_package_order_changed"] is True
    original = (base / "Cargo.lock.original").read_text().split("[[package]]")
    canonical = (base / "Cargo.lock").read_text().split("[[package]]")
    assert original[0] == canonical[0] and sorted(original[1:]) == sorted(canonical[1:]), case
print("PASS: frozen generated build inputs and canonical lockfiles")

# Recover the original profile and detection policy.

profile_path = "cqpl/analysis_profiles/full_memory_safety_v1.json"

profile_bytes = frozen(profile_path)
assert (root / profile_path).read_bytes() == profile_bytes

profile = json.loads(profile_bytes)

flags = profile["crema_flags"].copy()

i = flags.index("--analysis-mode")
assert flags[i + 1] == "application"

flags[i + 1] = "library"
flags += ["--api-root", "main"]

runner = frozen(
    "CQPL8_FPF_PORT_VALIDATION/scripts/run_rq1_final.py"
)

tree = ast.parse(runner)

fn = next(
    n for n in tree.body
    if isinstance(n, ast.FunctionDef)
    and n.name == "detection"
)

namespace = {}

exec(
    compile(
        ast.Module(body=[fn], type_ignores=[]),
        "frozen_detection",
        "exec"
    ),
    namespace
)

detection = namespace["detection"]

queries = ast.literal_eval(next(
    n.value for n in tree.body
    if isinstance(n, ast.Assign)
    and any(
        isinstance(t, ast.Name) and t.id == "QUERIES"
        for t in n.targets
    )
))

query_hashes = {
    "ML": "3976464a37e9f87b52fb0e4280cc317ccc5cc87dc1e278938206feb4706b3594",
    "DF_FULL": "9e8e50ae384d78db6dea4f2cca3e0667bfea9e1e6962223ecb220adaac2af7eb",
    "DF_NORMAL": "b66ec725ccb9eadd6a562e70fabcfaf95f2f9ea57ff9ed6d02a976bb7c16fe77",
    "UAF": "4def454e37cda3f1fa88305a85bdd2e59d03add8bfa8c5ceb92e68104981b6f7",
    "ALLOC_MISMATCH": "3f55b9bf792527dfae6f686a659119191628af89a9a362b8b1bb6eefdb336eed"
}

for q, (rel, primary) in queries.items():
    assert (root / rel).read_bytes() == frozen(rel)
    assert sha(root / rel) == query_hashes[q]
    print("PASS: query", q)

(out / "FROZEN_DETECTION_POLICY.py").write_text(
    ast.get_source_segment(runner.decode(), fn) + "\n"
)

save(out / "PROVENANCE.json", {
    "commit": head,
    "original_protocol_commit": ref,
    "bootstrap": provenance,
    "binary_and_archive_hashes": {
        str(p): h for p, h in expected_hashes.items()
    },
    "query_hashes": query_hashes,
    "profile_sha256": sha(root / profile_path),
    "checkout_commit": checkout_commit,
    "artifact_input_manifest_sha256": sha(artifact / "SHA256SUMS"),
    "canonical_lockfile_audit": lock_rows,
    "flags": flags,
    "timeout_seconds": 1800,
    "explain_max_witnesses": 128,
    "reused_prefixed_graphs": False,
    "rust_root_cases": rust_cases,
    "c_root_probe_cases": c_cases
})

# Prepare fresh copies of the validated projects.

subjects = out / "subjects"
subjects.mkdir()

source_hashes = []

def verify_sources(subject, case):
    with zipfile.ZipFile(archive) as z:
        for name in ("rs.rs", "c.c"):
            original = z.read(
                f"rusty-master/tests/{case}/{name}"
            )
            p = subject / "src" / name
            assert p.read_bytes() == original, p

for case in cases:

    base = artifact / "build_inputs" / case
    subject = subjects / case
    (subject / "src").mkdir(parents=True)
    with zipfile.ZipFile(archive) as z:
        for name, key in (("rs.rs", "rust_sha256"), ("c.c", "c_sha256")):
            raw = z.read(f"rusty-master/tests/{case}/{name}")
            assert hashlib.sha256(raw).hexdigest() == source_manifest[case][key], (case, name)
            (subject / "src" / name).write_bytes(raw)
    for name in ("Cargo.toml", "Cargo.lock", "build.rs"):
        path = base / name
        copied = subject / name
        shutil.copy2(path, copied)
        assert sha(copied) == sha(path), copied

    if case in c_cases:

        manifest = subject / "Cargo.toml"
        text = manifest.read_text()

        assert text.count('path = "src/rs.rs"') == 1

        manifest.write_text(text.replace(
            'path = "src/rs.rs"',
            'path = "src/harness.rs"',
            1
        ))

        (subject / "src/harness.rs").write_text(
            'include!("rs.rs");\n'
            'extern "C" { fn foo(); }\n'
            'pub fn main() { unsafe { foo(); } }\n'
        )

    verify_sources(subject, case)

    for p in sorted(subject.rglob("*")):
        if p.is_file():
            source_hashes.append({
                "case_id": case,
                "path": str(p),
                "sha256": sha(p)
            })

assert len(source_hashes) == 62
save(out / "INPUT_SHA256SUMS.json", source_hashes)

print("PASS: all 24 original source files")
print("PASS: prepared 12 fresh projects")

if "--preflight" in sys.argv[5:]:
    sys.exit(0)

# Preserve the shared generated files.

tool = root / "crema"

shared = [
    tool / "ffi_functions.json",
    tool / "global_icfg.json",
    tool / "global_icfg_nodes_edges.dot",
    root / "SVF-example/callgraph_initial.dot.dot"
]

backup = out / "shared-backup"
backup.mkdir()

for i, p in enumerate(shared):
    if p.exists():
        shutil.copy2(p, backup / str(i))

def restore():
    for i, p in enumerate(shared):
        saved = backup / str(i)
        if saved.exists():
            shutil.copy2(saved, p)
        else:
            p.unlink(missing_ok=True)

def reachable(nodes, starts):
    pending = list(starts)
    seen = set()

    while pending:
        n = pending.pop()
        if n in seen:
            continue
        seen.add(n)
        pending.extend(nodes[n]["successors"])

    return seen

def produce(case, subject, run):

    graph = run / "annotated_icfg_v2.json"
    identity = run / "allocation_identity.json"

    cmd = [
        str(crema), str(subject), *flags,
        "--annotated-icfg-out", str(graph),
        "--allocation-identity-out", str(identity),
        "--analysis-out-dir", str(run / "analysis"),
        "--semantic-coverage-out", str(run / "semantic_coverage.json"),
        "--cargo-plan-out", str(run / "cargo_plan.json")
    ]

    save(run / "crema-command.json", cmd)

    sentinel = (
        root / "SVF-example/output" /
        f"ZZ_CQPL_RUSTY_FINAL_{os.getpid()}_A_FINAL_ICFG.json"
    )

    sentinel.parent.mkdir(exist_ok=True)

    try:
        sentinel.write_text("{invalid-stale-global-svf\n")

        (tool / "ffi_functions.json").write_text(
            '{"ffi_functions":["__CQPL_FULL_STALE__"]}\n'
        )

        rc = execute(
            cmd, tool, run / "crema-export.log"
        )

        for p in shared:
            if p.exists():
                shutil.copy2(p, run / p.name)

        assert rc == 0, f"CREMA returncode={rc}"

        log = (run / "crema-export.log").read_text(
            errors="replace"
        )

        assert sentinel.name not in log

        assert f"Selected C source for SVF: {subject}/src/c.c" in log

        assert "__CQPL_FULL_STALE__" not in load(
            run / "ffi_functions.json"
        )["ffi_functions"]

        plan = load(run / "cargo_plan.json")

        assert plan["analysis_mode"] == "library"
        assert plan["analysis_roots"] == ["main"]
        assert plan["selected_target"]["kind"] == "lib"

        expected_source = subject / "src" / (
            "harness.rs" if case in c_cases else "rs.rs"
        )

        assert Path(plan["selected_target"]["src_path"]).resolve() == \
            expected_source.resolve()

        manifest = load(
            run / "analysis/analysis_manifest.json"
        )

        assert manifest["analysis_status"] == "complete"
        assert manifest["cqpl_export_complete_roots"] == 1

        raw = Path(manifest["artifacts"][0]["icfg"])

        if raw.is_file():
            shutil.copy2(raw, run / "RAW_ICFG.json")

        doc = load(graph)

        assert identity.is_file()

        assert set(profile["required_capabilities"]) <= \
            set(doc["capabilities"])

        assert manifest["artifacts"][0]["selected_entry"] == doc["entry"]

        nodes = {n["id"]: n for n in doc["nodes"]}

        assert len(nodes) == len(doc["nodes"])

        reach = reachable(nodes, [doc["entry"]])

        c_nodes = {
            n for n in reach
            if (nodes[n].get("source_provenance") or {}).get(
                "language"
            ) == "c"
        }

        audit = {
            "entry": doc["entry"],
            "nodes": len(nodes),
            "reachable_nodes": len(reach),
            "reachable_c_nodes": sorted(c_nodes),
            "graph_sha256": sha(graph),
            "allocation_identity_sha256": sha(identity)
        }

        if case in c_cases:

            # Diagnostic probe only: reachability does not
            # establish correct matched call/return semantics.

            rust_original = set()

            for n in reach:

                prov = nodes[n].get("source_provenance") or {}

                if prov.get("language") != "rust":
                    continue

                if any(
                    re.search(
                        r"(^|[/\\ ])rs\.rs:",
                        a.get("raw_span") or ""
                    )
                    for a in prov.get("anchors", [])
                ):
                    rust_original.add(n)

            rust_after_c = (
                reachable(nodes, c_nodes) & rust_original
            )

            c_after_rust = (
                reachable(nodes, rust_after_c) & c_nodes
            )

            audit.update({
                "original_rust_nodes": sorted(rust_original),
                "original_rust_after_c": sorted(rust_after_c),
                "c_after_original_rust": sorted(c_after_rust),
                "c_root_path_candidate": bool(
                    rust_after_c and c_after_rust
                )
            })

        save(run / "GRAPH_AUDIT.json", audit)

        assert c_nodes, "No reachable C nodes"

        return audit

    finally:
        sentinel.unlink(missing_ok=True)
        restore()
        clean()
        verify_sources(subject, case)

def query(case, run, q, rel, primary):

    dest = run / "queries"
    dest.mkdir(exist_ok=True)

    result = dest / f"{q}.json"
    explanation = dest / f"{q}.explain.json"

    graph = run / "annotated_icfg_v2.json"

    cmd = [
        str(checker),
        str(graph),
        str(root / rel),
        "--json",
        "--explain-json", str(explanation),
        "--explain-max-witnesses", "128"
    ]

    save(dest / f"{q}.command.json", cmd)

    start = time.monotonic()

    row = {
        "case_id": case,
        "query_id": q,
        "property": (
            "DF" if q.startswith("DF") else
            "AM" if q == "ALLOC_MISMATCH" else q
        ),
        "primary": primary,
        "execution_status": "QUERY_FAILURE",
        "result": "",
        "subresult": "",
        "finding_count": "",
        "operational_detection": "",
        "detection_reason": "",
        "artifact_sha256": sha(graph),
        "query_sha256": query_hashes[q],
        "result_json": str(result),
        "explanation_json": str(explanation),
        "detail": ""
    }

    try:

        with result.open("w") as a, \
             (dest / f"{q}.stderr").open("w") as b:

            rc = subprocess.run(
                ["timeout", "--kill-after=10s", "1800"] + cmd,
                cwd=root,
                stdout=a,
                stderr=b
            ).returncode

        assert rc == 0, f"checker returncode={rc}"

        doc = load(result)
        ex = load(explanation)

        assert doc["result"] == ex["result"]

        findings = ex.get("supporting_findings", [])

        assert isinstance(findings, list)

        sub = doc.get("assessment", {}).get("subresult", "")

        det, reason = detection(
            doc["result"], sub, len(findings)
        )

        assert isinstance(det, bool)

        row.update({
            "execution_status": "OK",
            "result": doc["result"],
            "subresult": sub,
            "finding_count": len(findings),
            "operational_detection": str(det).lower(),
            "detection_reason": reason
        })

    except Exception as exc:
        row["detail"] = repr(exc)

    row["elapsed_seconds"] = round(
        time.monotonic() - start, 6
    )

    return row

def write_tsv(path, rows):

    if not rows:
        return

    fields = list(dict.fromkeys(
        key for row in rows for key in row
    ))

    tmp = path.with_suffix(".tmp")

    with tmp.open("w", newline="") as f:
        writer = csv.DictWriter(
            f, fieldnames=fields, delimiter="\t"
        )
        writer.writeheader()
        writer.writerows(rows)

    tmp.replace(path)

results = []
coverage = []

def persist():

    write_tsv(out / "ALL_FIVE_QUERY_RESULTS.tsv", results)

    write_tsv(
        out / "PRIMARY_RESULTS.tsv",
        [r for r in results if r["primary"]]
    )

    write_tsv(out / "COVERAGE.tsv", coverage)

runs = out / "runs"
runs.mkdir()

try:

    for case in cases:

        print(f"\n===== RUSTY: {case} =====", flush=True)

        subject = subjects / case
        run = runs / case
        run.mkdir()

        status = {
            "case_id": case,
            "status": "INCOMPLETE",
            "detail": ""
        }

        try:

            # Compile only; never execute benchmark binaries.

            build_env = os.environ.copy()
            build_env["CARGO_TARGET_DIR"] = str(
                out / "build-targets" / case
            )

            build_cmd = [
                "cargo", "build", "--lib",
                "--locked", "--offline"
            ]

            save(run / "cargo-build-command.json", build_cmd)

            with (run / "cargo-build.log").open("w") as f:

                rc = subprocess.run(
                    ["timeout", "--kill-after=10s", "1800"]
                    + build_cmd,
                    cwd=subject,
                    env=build_env,
                    stdout=f,
                    stderr=subprocess.STDOUT
                ).returncode

            assert rc == 0, f"Cargo build returncode={rc}"

            print("BUILD_OK", flush=True)

            audit = produce(case, subject, run)

            status.update({
                "nodes": audit["nodes"],
                "reachable_nodes": audit["reachable_nodes"],
                "reachable_c_nodes": len(
                    audit["reachable_c_nodes"]
                )
            })

            if case in c_cases:

                status["status"] = (
                    "C_ROOT_REVIEW_REQUIRED"
                    if audit["c_root_path_candidate"]
                    else "C_ROOT_PATH_NOT_ESTABLISHED"
                )

            else:

                for q, (rel, primary) in queries.items():

                    row = query(
                        case, run, q, rel, primary
                    )

                    results.append(row)
                    persist()

                    print(
                        q,
                        row["execution_status"],
                        row["subresult"],
                        row["operational_detection"],
                        row["finding_count"],
                        flush=True
                    )

                assert sha(
                    run / "annotated_icfg_v2.json"
                ) == audit["graph_sha256"]

                case_rows = [
                    r for r in results if r["case_id"] == case
                ]

                status["status"] = (
                    "PASS" if
                    len(case_rows) == 5 and all(
                        r["execution_status"] == "OK"
                        for r in case_rows
                    )
                    else "QUERY_INCOMPLETE"
                )

        except Exception as exc:

            status["detail"] = repr(exc)
            print("ERROR:", repr(exc), flush=True)

        finally:

            coverage.append(status)
            persist()

            print(json.dumps(status), flush=True)

            clean()
            verify_sources(subject, case)

finally:
    restore()
    persist()

print("\n===== FINAL INTEGRITY =====")

clean()

for p, digest in expected_hashes.items():
    assert sha(p) == digest, p

for row in source_hashes:
    path = Path(row["path"])
    assert sha(path) == row["sha256"], f"Input drift: {path}"

for case in cases:
    verify_sources(subjects / case, case)

for q, (rel, primary) in queries.items():
    assert sha(root / rel) == query_hashes[q]

print("PASS: all inputs and binaries unchanged")

summary = {
    "dataset_cases": len(cases),
    "attempted_cases": len(coverage),
    "rust_root_complete_cases": sum(
        r["status"] == "PASS" for r in coverage
    ),
    "successful_query_rows": sum(
        r["execution_status"] == "OK" for r in results
    ),
    "successful_primary_rows": sum(
        r["execution_status"] == "OK" and r["primary"]
        for r in results
    ),
    "c_root_cases_pending_review": sum(
        r["status"] in ("C_ROOT_REVIEW_REQUIRED", "C_ROOT_PATH_NOT_ESTABLISHED")
        for r in coverage if r["case_id"] in c_cases
    ),
    "reused_pre_fix_results": 0,
    "monitored_inputs": len(source_hashes),
    "input_integrity": "PASS"
}

save(out / "SUMMARY.json", summary)

print("\n===== COVERAGE =====")
print((out / "COVERAGE.tsv").read_text())

if (out / "PRIMARY_RESULTS.tsv").is_file():
    print("\n===== PRIMARY PREDICTIONS =====")

    for r in results:
        if r["primary"]:
            print(
                r["case_id"], r["query_id"],
                r["subresult"], r["operational_detection"],
                r["finding_count"], r["execution_status"]
            )

print("\n===== SUMMARY =====")
print(json.dumps(summary, indent=2))

# Package the new evidence only, without target trees
# or historical pilot results.

bundle = out / "RUSTY_FINAL_EVIDENCE.zip"

with zipfile.ZipFile(
    bundle, "x", compression=zipfile.ZIP_DEFLATED
) as z:

    for p in sorted(runs.rglob("*")):

        if not p.is_file():
            continue

        if "target" in p.relative_to(runs).parts:
            continue

        if p.suffix in {
            ".json", ".log", ".stderr", ".dot", ".tsv"
        }:
            z.write(p, p.relative_to(out))

    for name in [
        "PROVENANCE.json",
        "INPUT_SHA256SUMS.json",
        "SUMMARY.json",
        "COVERAGE.tsv",
        "PRIMARY_RESULTS.tsv",
        "ALL_FIVE_QUERY_RESULTS.tsv",
        "FROZEN_DETECTION_POLICY.py",
        "run_rusty_external.py"
    ]:
        p = out / name
        if p.is_file():
            z.write(p, name)

    for case in cases:
        for name in ("Cargo.toml", "Cargo.lock", "build.rs"):
            p = subjects / case / name
            z.write(p, p.relative_to(out))

        p = subjects / case / "src/harness.rs"
        if p.is_file():
            z.write(p, p.relative_to(out))

print("EVIDENCE:", bundle)

if (
    summary["rust_root_complete_cases"] == 10
    and summary["successful_query_rows"] == 50
    and summary["successful_primary_rows"] == 40
    and summary["attempted_cases"] == 12
    and summary["c_root_cases_pending_review"] == 2
):
    print("===== RUSTY-FINAL-1 RUST ROOT PASS =====")
else:
    print("===== RUSTY-FINAL-1 INCOMPLETE =====")
    sys.exit(1)
