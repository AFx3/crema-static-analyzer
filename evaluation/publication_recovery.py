"""Prepare, run and aggregate a sealed publication-only Cargo recovery."""

import argparse
import csv
import re
import shutil
import tempfile
from collections import Counter
from pathlib import Path
from types import SimpleNamespace

from evaluation import cqpl_run as cqpl, crema_trait_validation as validation, publication_cargo as cargo
from evaluation.reporting import FAMILIES, classify, load_oracle, metrics
from evaluation.rq1.scripts.protocol import detection
from evaluation.run_io import ROOT, TIMING_PROTOCOL, Blocked, command, load, rows, save, seal, sha, unique

RECOVERY_SCHEMA = "publication-cargo-recovery-v1"
AUDITED_FAILURE_COUNT = 16
METRICS = ("TP", "FP", "TN", "FN", "precision_pct", "recall_pct", "accuracy_pct", "f1_pct")
PROPERTIES = {"ML": "ML", "DF_NORMAL": "DF", "UAF": "UAF", "ALLOC_MISMATCH": "AM"}
ORACLE_SHA = "6a191f753d74fa49ed48418e5af81f70bfaf89408782473f1a25f7147af2854a"
DIAGNOSTIC_PREFIX = "CREMA v6O analysis failed: DEP1 Cargo metadata failed: error: "


def path_identity(path, digest):
    return {"path": str(path), "manifest_sha256": digest}


def evidence_path(name):
    return name.replace("/", "__")


def publication_reference(reference, inputs, digest=None):
    files, actual = cargo.sealed(reference, {"raw/rq1/records.json", "provenance.json", "preflight.json"}, digest)
    provenance = load(reference / "provenance.json")
    validation.reference_provenance(provenance, inputs)
    installation = load(reference / "preflight.json")["inputs"]["installation"]["verified_files"]
    return files, actual, provenance, installation


def live_installation(prefix):
    files = validation.installation_files(prefix, current_source=True)
    return {"prefix_manifest_sha256": sha(prefix / "share/cqpl/SHA256SUMS"),
            "crema_sha256": files["libexec/crema"], "checker_sha256": files["bin/cqpl_checker"]}


def verify_installation(out, prefix, env, timeout):
    if command(["bash", ROOT / "scripts/verify.sh", prefix], out, "installation",
               ROOT, env, timeout)["status"] != "OK":
        raise Blocked("installation verification failed")


def private_installation(prefix, scratch, identity):
    private = scratch / "install"
    shutil.copytree(prefix, private, ignore=shutil.ignore_patterns("extapi.pre.bc"))
    if live_installation(private) != identity:
        raise Blocked("private installation differs from its verified prefix")
    return private


def run_publication_validation(local):
    inputs = cargo.publication_inputs()
    _, digest, reference, historical = publication_reference(local.reference, inputs)
    names = list(inputs["lockfiles"])
    binding, env = cargo.evaluation_binding(local.publication_seed, local.publication_preflight,
                                            inputs, names, digest)
    installed = live_installation(local.prefix)
    if installed["crema_sha256"] == historical["libexec/crema"]:
        raise Blocked("the historical and corrected analyzer identities must stay distinct")
    identity = {**validation.frozen_inputs(), **installed, "oracle_sha256": inputs["oracle_sha256"],
                "validation_sha256": sha(Path(validation.__file__)), "publication_cargo": binding,
                "historical_crema_sha256": historical["libexec/crema"],
                "historical_checker_sha256": historical["bin/cqpl_checker"]}
    cargo.new_directory(local.out, local.prefix, local.reference, local.publication_seed, local.publication_preflight)
    timeout = reference["configuration"]["timeout"]
    verify_installation(local.out, local.prefix, env, timeout)
    save(local.out / "inputs.json", {"identity": identity, "lock_revision": None})
    with tempfile.TemporaryDirectory(prefix="publication-validation-", dir=local.out.parent) as tmp:
        scratch = Path(tmp)
        prefix = private_installation(local.prefix, scratch, installed)
        home = cargo.private_home(local.publication_seed, scratch)
        args = SimpleNamespace(prefix=prefix, timeout=timeout, cargo_homes={"benchmark": str(home)}, base_env=env)
        result = validation.publication(args, local.reference, local.out, scratch, identity)
    save(local.out / "validation.json", {**result, "stage": "publication", "identity": identity,
                                         "lock_revision": None})
    seal(local.out)
    print(local.out)
    return 0 if result["complete"] and result["successful_coverage"]["complete_targets"] == len(names) and not result["changed_targets"] else 2


def member(directory, files, name):
    if name not in files:
        raise Blocked(f"unsealed or missing evidence: {directory / name}")
    return directory / name


def query_index(records, names):
    index = unique(records, lambda r: (r["target_id"], r["query_id"]))
    if index.keys() != {(name, q) for name in names for q in cqpl.QUERIES}:
        raise Blocked("query records do not cover the expected target/query inventory exactly once")
    return index


def attempt_rows(directory, files, slot, name, records, timing, inputs):
    times = timing["producer"]
    status = load(member(directory, files, f"{slot}/producer.status.json"))
    if (timing["target_id"] != name or timing["repetition"] != 1
            or any(t.get("timing_protocol") != TIMING_PROTOCOL for t in (timing, times, status))
            or any(times[key] != status[key] for key in ("exit_code", "elapsed_ns"))
            or times["status"] != status["status"] or type(times["elapsed_ns"]) is not int
            or times["elapsed_ns"] < 0):
        raise Blocked(f"inconsistent producer or timing receipt: {name}")
    graph = files.get(f"{slot}/graph.json")
    index = query_index(records, [name])
    for (_, query), row in index.items():
        if (row["query_sha256"] != inputs["queries"][query] or row["repetition"] != 1
                or row["primary"] is not cqpl.QUERIES[query][1] or row["artifact_sha256"] != graph):
            raise Blocked(f"incompatible query record: {name}/{query}")
        if times["status"] != "OK":
            if (row["execution_status"] != f"PRODUCER_{times['status']}"
                    or any(row[field] is not None for field in ("result", "subresult", "finding_count",
                                                               "operational_detection", "elapsed_ns", "exit_code"))):
                raise Blocked(f"inconsistent producer-blocked query: {name}/{query}")
            continue
        if not graph:
            raise Blocked(f"producer succeeded without a sealed graph: {name}")
        qstatus = load(member(directory, files, f"{slot}/{query}.status.json"))
        if (qstatus["status"] != row["execution_status"] or qstatus["timing_protocol"] != TIMING_PROTOCOL
                or qstatus["elapsed_ns"] != row["elapsed_ns"] or qstatus["exit_code"] != row["exit_code"]
                or type(row["elapsed_ns"]) is not int or row["elapsed_ns"] < 0):
            raise Blocked(f"inconsistent query timing receipt: {name}/{query}")
        if row["execution_status"] == "OK":
            result = load(member(directory, files, f"{slot}/{query}.stdout"))
            explanation = load(member(directory, files, f"{slot}/{query}.explain.json"))
            findings = explanation.get("supporting_findings", [])
            assessment = result["assessment"]
            if (row["exit_code"] != 0 or row["result"] not in ("tt", "ff", "unk")
                    or row["result"] != result["result"] or row["result"] != explanation["result"]
                    or explanation["schema"] != "cqpl_explanation_v1"
                    or result["entry"] != explanation["entry"] or assessment != explanation["assessment"]
                    or any(row[key] != assessment.get(key) for key in ("subresult", "direction", "strength"))
                    or not isinstance(findings, list) or type(row["finding_count"]) is not int
                    or type(row["operational_detection"]) is not bool
                    or row["finding_count"] != len(findings)
                    or detection(row["result"], row["subresult"], row["finding_count"]) !=
                    (row["operational_detection"], row["detection_reason"])):
                raise Blocked(f"inconsistent query result/assessment evidence: {name}/{query}")
    expected = cqpl.analysis_timing(name, 1, times, records, timing["input_preparation_ns"], timing["subject_build"])
    if any(timing[field] != expected[field] for field in ("primary_elapsed_ns", "complete_elapsed_ns",
                                                           "primary_complete", "complete")):
        raise Blocked(f"timing summary differs from its subprocess receipts: {name}")
    return index


def attempts(directory, files, names, inputs):
    slots = {f"raw/{evidence_path(n)}/attempt.json" for n in names}
    observed = {p for p in files if re.fullmatch(r"raw/[^/]+/attempt\.json", p)}
    raw_targets = {Path(p).parts[1] for p in files if p.startswith("raw/")}
    if slots != observed or raw_targets != {evidence_path(n) for n in names}:
        raise Blocked(f"unexpected attempt inventory: {directory}")
    result = {}
    for name in names:
        slot = f"raw/{evidence_path(name)}"
        attempt = load(member(directory, files, f"{slot}/attempt.json"))
        attempt_rows(directory, files, slot, name, attempt["queries"], attempt["timing"], inputs)
        result[name] = attempt
    return result


def normalized_invocation(receipt):
    argv = receipt["argv"]
    remaining = list(argv[2:])
    for flag, output in cqpl.RQ3_OUTPUTS.items():
        if remaining.count(flag) != 1:
            raise Blocked(f"producer output option missing or ambiguous: {flag}")
        index = remaining.index(flag) + 1
        if Path(remaining[index]).name != output:
            raise Blocked(f"producer output path differs from the publication contract: {flag}")
        remaining[index] = output
    return Path(argv[0]).name, tuple(Path(argv[1]).parts[-2:]), remaining, receipt["timeout_s"]


def cargo_diagnostic(stderr):
    diagnostic = stderr[stderr.rfind(DIAGNOSTIC_PREFIX):].strip() if DIAGNOSTIC_PREFIX in stderr else ""
    first = diagnostic.removeprefix(DIAGNOSTIC_PREFIX).split("\n", 1)[0]
    archive = re.fullmatch(r"failed to download `([a-z0-9_-]+) v([0-9A-Za-z.+-]+)`", first)
    index = re.fullmatch(r"no matching package named `([a-z0-9_-]+)` found", first)
    if archive and "attempting to make an HTTP request, but --offline was specified" in diagnostic:
        return "archive_missing_offline", archive[1], archive[2], diagnostic
    if index and "offline mode" in diagnostic:
        return "index_entry_missing_offline", index[1], None, diagnostic
    raise Blocked("producer failure is not an audited offline Cargo diagnostic")


def select_recovery(original, audited, diagnostics, locks, expected_count=AUDITED_FAILURE_COUNT):
    failed = {name for name, a in original.items() if a["timing"]["producer"]["status"] != "OK"}
    if len(failed) != expected_count or failed != audited.keys() or failed != diagnostics.keys():
        raise Blocked("producer failure inventory does not match the sealed Cargo audit")
    for name, attempt in original.items():
        timing = attempt["timing"]
        if name not in failed:
            if not timing["complete"]:
                raise Blocked(f"original producer-success attempt has unavailable queries: {name}")
            continue
        if timing["producer"]["status"] != "FAILED" or timing["producer"]["exit_code"] != 1 or timing["complete"]:
            raise Blocked(f"unexpected audit failure status: {name}")
        stderr, stderr_sha = diagnostics[name]
        group, crate, version, diagnostic = cargo_diagnostic(stderr)
        audit = audited[name]
        expected = [r for r in locks[name]["registry"] if
                    r["name"] == crate and r["version"] == audit["locked_version"]]
        if (group != audit["root_cause_group"] or crate != audit["crate"]
                or (version is not None and version != audit["locked_version"])
                or diagnostic != audit["error"].strip() or stderr_sha != audit["current_stderr_sha256"]
                or locks[name]["lock"] != audit["lockfile_sha256"]
                or len(expected) != 1 or expected[0]["checksum"] != audit["registry_checksum"]):
            raise Blocked(f"failed attempt differs from the audited lock/diagnostic: {name}")
    return [name for name in original if name in failed]


def recovery_inputs(args):
    inputs = cargo.publication_inputs()
    if inputs["oracle_sha256"] != ORACLE_SHA:
        raise Blocked("frozen publication oracle identity changed")
    hfiles, hdigest, provenance, historical = publication_reference(args.reference, inputs, args.reference_sha256)
    nfiles, ndigest = cargo.sealed(args.original, {"inputs.json", "validation.json", "installation.status.json"},
                                   args.original_sha256, exact=True)
    _, adigest = cargo.sealed(args.audit, {"producer_failures.csv", "evidence_provenance.json"},
                              args.audit_sha256, exact=True)
    audit_provenance = load(args.audit / "evidence_provenance.json")
    identity = load(args.original / "inputs.json")["identity"]
    receipt = load(args.original / "validation.json")
    names = list(inputs["lockfiles"])
    if (audit_provenance["current_campaign"]["manifest"]["sha256"] != ndigest
            or audit_provenance["historical_campaign"]["manifest"]["sha256"] != hdigest
            or audit_provenance["current_campaign"]["identities"] != identity
            or audit_provenance["current_installation"]["manifest"]["sha256"] != identity["prefix_manifest_sha256"]
            or audit_provenance["frozen_inputs"]["oracle"]["sha256"] != inputs["oracle_sha256"]
            or any(inputs[field] != identity[field] for field in ("input_manifest_sha256", "profile_sha256", "queries"))
            or historical["libexec/crema"] != identity["historical_crema_sha256"]
            or historical["bin/cqpl_checker"] != identity["historical_checker_sha256"]
            or receipt["identity"] != identity or receipt["stage"] != "publication" or receipt["complete"] is not True
            or receipt["reference_manifest_sha256"] != hdigest
            or Counter(receipt["requested_targets"]) != Counter(names)
            or receipt["differences"].keys() != set(names)
            or load(args.original / "installation.status.json")["status"] != "OK"):
        raise Blocked("publication audit, reference and original campaign provenance do not match")
    originals = attempts(args.original, nfiles, names, inputs)
    audit_rows = unique(rows(args.audit / "producer_failures.csv", ","), lambda row: row["target"])
    diagnostics = {}
    for name, attempt in originals.items():
        tag = evidence_path(name)
        difference = receipt["differences"][name]
        if (difference["corrected_graph_sha256"] != nfiles.get(f"raw/{tag}/graph.json")
                or difference["reference_graph_sha256"] != hfiles[f"raw/cqpl-benchmark/rep-001/{tag}/graph.json"]
                or any(difference["query_inventory"].values())):
            raise Blocked(f"publication attempt does not match its validation receipt: {name}")
        if attempt["timing"]["producer"]["status"] != "OK":
            path = f"raw/{tag}/producer.stderr"
            diagnostics[name] = (member(args.original, nfiles, path).read_text(), nfiles[path])
    selected = select_recovery(originals, audit_rows, diagnostics, inputs["lockfiles"])
    installation = {field: identity[field] for field in ("prefix_manifest_sha256", "crema_sha256", "checker_sha256")}
    if args.installation_sha256 != installation["prefix_manifest_sha256"]:
        raise Blocked("requested installation identity differs from the original campaign")
    binding = {"original": path_identity(args.original, ndigest), "reference": path_identity(args.reference, hdigest),
               "audit": path_identity(args.audit, adigest), "installation": installation,
               "inputs": {field: inputs[field] for field in ("dataset", "input_manifest_sha256", "profile_sha256",
                                                              "queries", "oracle_sha256")},
               "timing_protocol": TIMING_PROTOCOL}
    timeout = provenance["configuration"]["timeout"]
    for name in selected:
        path = f"raw/{evidence_path(name)}/producer.command.json"
        if load(member(args.original, nfiles, path))["timeout_s"] != timeout:
            raise Blocked(f"producer timeout differs from historical invocation: {name}")
    return binding, inputs, originals, selected, hfiles, nfiles, timeout


def completion(attempts_by_name):
    return {"producers_ok": sum(a["timing"]["producer"]["status"] == "OK" for a in attempts_by_name.values()),
            "queries_ok": sum(r["execution_status"] == "OK" for a in attempts_by_name.values() for r in a["queries"]),
            "complete_targets": sum(a["timing"]["complete"] for a in attempts_by_name.values())}


def implementation():
    return {"recovery_sha256": sha(Path(__file__)), "adapter_sha256": sha(Path(cqpl.__file__)),
            "validation_sha256": sha(Path(validation.__file__))}


def run_recovery(args):
    binding, inputs, _, selected, _, nfiles, timeout = recovery_inputs(args)
    cache, env = cargo.evaluation_binding(args.seed, args.preflight, inputs, selected,
                                         binding["reference"]["manifest_sha256"])
    preflight_targets = load(args.preflight / "preflight.json")["records"]
    installed = live_installation(args.prefix)
    if installed != binding["installation"]:
        raise Blocked("recovery requires the exact original installed analyzers")
    cargo.new_directory(args.out, args.seed, args.preflight, args.original, args.reference, args.audit, args.prefix)
    receipt = {"schema": RECOVERY_SCHEMA, "binding": binding, "cache": cache,
               "implementation": implementation(), "requested_targets": selected,
               "prefix_source": str(args.prefix), "timeout_s": timeout}
    save(args.out / "plan.json", receipt)
    verify_installation(args.out, args.prefix, env, timeout)
    completed, problems = {}, {}
    with tempfile.TemporaryDirectory(prefix="publication-recovery-", dir=args.out.parent) as tmp:
        scratch = Path(tmp)
        prefix = private_installation(args.prefix, scratch, installed)
        home = cargo.private_home(args.seed, scratch)
        for name in selected:
            tag = evidence_path(name)
            work = scratch / tag
            slot = args.out / "raw" / tag
            source_command = load(member(args.original, nfiles, f"raw/{tag}/producer.command.json"))
            # Compare the invocation before launching the producer.
            with tempfile.TemporaryDirectory(prefix=tag + "-invocation-", dir=scratch) as temporary:
                _, argv = cqpl.rq1_prepare(name, Path(temporary), slot, prefix / "bin/crema")
                planned = {"argv": list(map(str, argv)), "timeout_s": timeout}
                if normalized_invocation(planned) != normalized_invocation(source_command):
                    raise Blocked(f"planned producer invocation differs from original: {name}")
            print(f"Publication recovery {name}", flush=True)
            result, timing = cqpl.execute_attempt(name, 1, slot, work, prefix, timeout,
                                                  cargo_home=home, base_env=env)
            completed[name] = {"queries": result, "timing": timing}
            try:
                if normalized_invocation(load(slot / "producer.command.json")) != normalized_invocation(source_command):
                    raise Blocked("actual producer invocation differs from original")
                if timing["producer"]["status"] == "OK":
                    verify_execution_plan(load(slot / "cargo-plan.json"), preflight_targets[name])
            except (Blocked, OSError, KeyError, TypeError, ValueError) as exc:
                problems[name] = str(exc)
    coverage = completion(completed)
    save(args.out / "recovery.json", {**receipt, "inventory_complete": list(completed) == selected,
                                      "successful_coverage": coverage, "provenance_problems": problems})
    seal(args.out)
    print(args.out)
    return 0 if not problems and coverage["complete_targets"] == len(selected) else 2


def verify_execution_plan(plan, preflight):
    target = plan["selected_target"]
    actual = {"package": plan["package_name"], "version": plan["package_version"], "cargo_kind": target["kind"],
              "cargo_target": target["name"], "source": Path(target["src_path"]).relative_to(plan["package_root"]).as_posix(),
              "features": sorted(plan["resolved_package_features"]), "requested_features": plan["requested_features"],
              "no_default_features": plan["no_default_features"], "all_features": plan["all_features"],
              "platform": plan["target_triple"] or cargo.PLATFORM}
    if (any(preflight[key] != value for key, value in actual.items())
            or plan["cargo_version"] != cargo.CARGO_VERSION or plan["rustup_toolchain_env"] != cargo.TOOLCHAIN
            or f"commit-hash: {cargo.RUSTC_COMMIT}" not in plan["rustc_version_verbose"].splitlines()
            or f"host: {cargo.PLATFORM}" not in plan["rustc_version_verbose"].splitlines()):
        raise Blocked("produced Cargo plan differs from the preflight target, features or toolchain")


def verify_query_commands(out, files, slot, timeout):
    for query, (formula, _) in cqpl.QUERIES.items():
        raw = load(member(out, files, f"{slot}/{query}.command.json"))
        executable, graph, path, *flags = raw["argv"]
        if (Path(executable).parts[-2:] != ("bin", "cqpl_checker") or graph != str(out / slot / "graph.json")
                or path != str(ROOT / formula) or flags != ["--json", "--explain-json",
                    str(out / slot / f"{query}.explain.json"), "--explain-max-witnesses", "128"]
                or raw["timeout_s"] != timeout):
            raise Blocked(f"recovery query invocation differs from the frozen contract: {slot}/{query}")


def combine(original, recovery, selected, names):
    if (Counter(iter(original)) != Counter(names) or set(recovery) != set(selected) or len(set(selected)) != len(selected)
            or set(selected) != {name for name, attempt in original.items() if not attempt["timing"]["complete"]}
            or any(not item["timing"]["complete"] for item in recovery.values())):
        raise Blocked("recovery and original records do not provide exactly one complete attempt per target")
    return {name: (recovery[name] if name in recovery else original[name]) for name in names}


def historical_queries(reference, files, names, inputs):
    canonical = load(member(reference, files, "raw/rq1/records.json"))
    index = query_index(canonical["queries"], names)
    timings = unique(canonical["timings"], lambda t: t["target_id"])
    if timings.keys() != set(names) or canonical["timing_protocol"] != TIMING_PROTOCOL:
        raise Blocked("historical timing inventory or protocol differs")
    for name in names:
        slot = f"raw/cqpl-benchmark/rep-001/{evidence_path(name)}"
        attempt_rows(reference, files, slot, name, [index[name, q] for q in cqpl.QUERIES], timings[name], inputs)
        if not timings[name]["complete"]:
            raise Blocked(f"historical reference attempt is unavailable: {name}")
    return index


def csv_file(path, fields, records):
    with path.open("w", newline="", encoding="utf-8") as stream:
        writer = csv.DictWriter(stream, fieldnames=fields)
        writer.writeheader()
        writer.writerows(records)


def paired_reports(out, current, previous, oracle, recovered):
    cells = []
    transitions = Counter()
    for (name, query), old in previous.items():
        if query not in PROPERTIES:
            continue
        prop = PROPERTIES[query]
        truth = oracle[name, "ALLOC_MISMATCH" if prop == "AM" else prop]
        new = current[name, query]
        row = {"target": name, "family": FAMILIES[name.split("/")[0]], "property": prop, "ground_truth": truth,
               "current_evidence": "recovery" if name in recovered else "original"}
        for label, record in (("historical", old), ("current", new)):
            known = {"logical": record["result"], "assessment": record["subresult"],
                     "has_findings": record["finding_count"] > 0, "finding_count": record["finding_count"],
                     "logic_only": record["result"] in ("tt", "unk"),
                     "operational": detection(record["result"], record["subresult"], record["finding_count"])[0]}
            row.update({f"{label}_{key}": value for key, value in known.items()})
        cells.append(row)
        for kind in ("logical", "assessment", "has_findings", "operational"):
            transitions[kind, prop, truth, row[f"historical_{kind}"], row[f"current_{kind}"]] += 1
    csv_file(out / "paired_observations.csv", list(cells[0]), cells)
    csv_file(out / "changed_predictions.csv", list(cells[0]),
             [r for r in cells if r["historical_operational"] != r["current_operational"]])
    fields = ("dimension", "property", "ground_truth", "historical", "current", "count")
    csv_file(out / "assessment_transitions.csv", fields,
             [dict(zip(fields, (*key, n))) for key, n in sorted(transitions.items())])
    groups = {("micro", "All"): cells}
    for scope in ("property", "family"):
        for value in dict.fromkeys(r[scope] for r in cells):
            groups[scope, value] = [r for r in cells if r[scope] == value]
    ablation = []
    for (scope, value), group in groups.items():
        for label in ("historical", "current"):
            avoided = [row for row in group if row[f"{label}_logic_only"] and not row[f"{label}_operational"]]
            for policy in ("logic_only", "operational"):
                values = metrics(classify(r["ground_truth"], r[f"{label}_{policy}"]) for r in group)
                ablation.append({"scope": scope, "group": value, "version": label, "policy": policy,
                                 "observations": len(group),
                                 "fp_avoided": sum(not r["ground_truth"] for r in avoided) if policy == "operational" else None,
                                 "fn_introduced": sum(r["ground_truth"] for r in avoided) if policy == "operational" else None,
                                 **dict(zip(METRICS, values))})
    csv_file(out / "assessment_ablation.csv", list(ablation[0]), ablation)
    csv_file(out / "paired_rq1.csv", list(ablation[0]), [r for r in ablation if r["policy"] == "operational"])
    fields = ("version", "property", "assessment", "ground_truth", "has_findings", "count")
    distribution = Counter((label, r["property"], r[f"{label}_assessment"], r["ground_truth"], r[f"{label}_has_findings"])
                           for label in ("historical", "current") for r in cells)
    csv_file(out / "assessment_distribution.csv", fields,
             [dict(zip(fields, (*key, n))) for key, n in sorted(distribution.items())])


def verify_recovery_receipt(run, plan, binding, cache, selected, timeout):
    fields = {"schema", "binding", "cache", "implementation", "requested_targets", "prefix_source", "timeout_s"}
    if (set(plan) != fields or plan != {field: run[field] for field in fields}
            or run["schema"] != RECOVERY_SCHEMA or run["binding"] != binding or run["cache"] != cache
            or run["implementation"] != implementation()
            or run["timeout_s"] != timeout or run["inventory_complete"] is not True or run["provenance_problems"]
            or run["requested_targets"] != selected):
        raise Blocked("recovery receipt is incomplete or incompatible with the selected inputs and attempts")


def aggregate(args):
    binding, inputs, original, selected, hfiles, nfiles, timeout = recovery_inputs(args)
    cache, _ = cargo.evaluation_binding(args.seed, args.preflight, inputs, selected,
                                       binding["reference"]["manifest_sha256"])
    files, digest = cargo.sealed(args.recovery, {"plan.json", "recovery.json", "installation.status.json"}, exact=True)
    run = load(args.recovery / "recovery.json")
    plan = load(args.recovery / "plan.json")
    verify_recovery_receipt(run, plan, binding, cache, selected, timeout)
    if load(args.recovery / "installation.status.json")["status"] != "OK":
        raise Blocked("recovery did not verify its installation")
    recovered = attempts(args.recovery, files, selected, inputs)
    if completion(recovered) != run["successful_coverage"]:
        raise Blocked("recovery coverage disagrees with its sealed subprocess records")
    preflight_targets = load(args.preflight / "preflight.json")["records"]
    for name in selected:
        path = f"raw/{evidence_path(name)}/producer.command.json"
        if (normalized_invocation(load(member(args.recovery, files, path))) !=
                normalized_invocation(load(member(args.original, nfiles, path)))):
            raise Blocked(f"sealed recovery producer invocation differs: {name}")
        if recovered[name]["timing"]["producer"]["status"] == "OK":
            path = f"raw/{evidence_path(name)}/cargo-plan.json"
            verify_execution_plan(load(member(args.recovery, files, path)), preflight_targets[name])
            verify_query_commands(args.recovery, files, f"raw/{evidence_path(name)}", timeout)
    names = list(inputs["lockfiles"])
    merged = combine(original, recovered, selected, names)
    current = query_index((r for a in merged.values() for r in a["queries"]), names)
    prior = historical_queries(args.reference, hfiles, names, inputs)
    oracle = load_oracle(cqpl.ORACLE)
    if oracle.keys() != {(name, prop) for name in names for prop in ("ML", "DF", "UAF", "ALLOC_MISMATCH")}:
        raise Blocked("oracle membership differs from the frozen publication inventory")
    cargo.new_directory(args.out, args.original, args.reference, args.audit, args.recovery, args.seed, args.preflight)
    paired_reports(args.out, current, prior, oracle, set(selected))
    timing = [{"stream": stream, "target": name, "producer_ns": a["timing"]["producer"]["elapsed_ns"],
               "primary_ns": a["timing"]["primary_elapsed_ns"] if a["timing"]["primary_complete"] else None,
               "complete_ns": a["timing"]["complete_elapsed_ns"] if a["timing"]["complete"] else None,
               **{row["query_id"] + "_ns": row["elapsed_ns"] for row in a["queries"]}}
              for stream, records in (("original", original), ("recovery", recovered)) for name, a in records.items()]
    csv_file(args.out / "timings_by_run.csv", list(timing[0]), timing)
    save(args.out / "provenance.json", {"binding": binding, "cache": cache, "implementation": implementation(),
                                        "recovery": path_identity(args.recovery, digest),
                                        "recovery_implementation": run["implementation"],
                                        "counts": {"original": completion(original), "recovery": completion(recovered),
                                                   "paired_projects": len(merged)},
                                        "attempt_sources": {n: ("recovery" if n in recovered else "original") for n in names}})
    seal(args.out)
    print(args.out)


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    subs = parser.add_subparsers(dest="action", required=True)
    prepare = subs.add_parser("prepare-seed")
    prepare.add_argument("--source", type=Path, required=True)
    prepare.add_argument("--rustup-home", type=Path, required=True)
    for name in ("preflight", "recover", "aggregate"):
        action = subs.add_parser(name)
        action.add_argument("--reference", type=Path, required=True)
        action.add_argument("--reference-sha256", required=True)
        action.add_argument("--seed", type=Path, required=True)
        if name != "preflight":
            for arg in ("original", "audit", "preflight"):
                action.add_argument(f"--{arg}", type=Path, required=True)
            for arg in ("original", "audit", "installation"):
                action.add_argument(f"--{arg}-sha256", required=True)
            action.add_argument("--prefix" if name == "recover" else "--recovery", type=Path, required=True)
    for action in subs.choices.values():
        action.add_argument("--out", type=Path, required=True)
    args = parser.parse_args(argv)
    for key, value in vars(args).items():
        if isinstance(value, Path):
            setattr(args, key, value.resolve())
    try:
        if args.action == "prepare-seed":
            cargo.prepare_seed(args.source, args.rustup_home, args.out)
            print(args.out)
        elif args.action == "preflight":
            files, digest, reference, _ = publication_reference(args.reference, validation.frozen_inputs(),
                                                                args.reference_sha256)
            ok = cargo.preflight(args.seed, args.reference, files, digest, args.out,
                                 reference["configuration"]["timeout"])
            print(args.out)
            return 0 if ok else 2
        elif args.action == "recover":
            return run_recovery(args)
        else:
            aggregate(args)
        return 0
    except (Blocked, OSError, KeyError, TypeError, ValueError) as exc:
        parser.exit(2, f"{exc}\n")


if __name__ == "__main__":
    raise SystemExit(main())
