"""Staged structural validation for a separate, corrected CREMA installation."""

import argparse
import json
import os
import shutil
import tempfile
from collections import Counter
from pathlib import Path

from evaluation import cqpl_run as cqpl, extension_compatibility as compatibility
from evaluation import dataset_extension as dataset, safeffi_evidence, safeffi_workflow as workflow
from evaluation.portable_cargo import copy_inputs
from evaluation.run_io import FROZEN, ROOT, Blocked, check_manifest, command, git, load, save, seal, sha

FIXTURE = ROOT / "crema/tests/trait_context"
FIXTURE_NAMES = ("fixture/trait-context-pure", "fixture/trait-context-ffi")
REPRESENTATIVES = ("a-code_full_rust/safeffi_raw_ptr-global-no_invalidation",
                   "a-code_c_ffi/safeffi_raw_ptr-rust_heap-heap_dealloc_c")
QUERY_FIELDS = ("query_sha256", "execution_status", "exit_code", "result", "subresult",
                "direction", "strength", "finding_count", "operational_detection", "detection_reason")
CONTEXT = "context_execution_graph_v1"
RETIREMENTS = "retired_unreachable_rust_call_proxies"
RETIREMENT_REASON = "internal_pair_unreachable_from_entry_and_materialized_boundaries"
ORIGINAL_DIAGNOSTIC = ("CREMA v6O analysis failed: DEP1-P2 context graph incomplete: "
                       "non-MIR producer edge targets an unrepresented Rust body node: rust::Step::value::bb0")
ANALYZER_BUILD_INPUTS = ("crema/src", "crema/ffi_extraction/src", "crema/Cargo.toml", "crema/Cargo.lock",
                         "crema/build.rs", "cqpl/cqpl_checker/src", "cqpl/cqpl_checker/Cargo.toml",
                         "cqpl/cqpl_checker/Cargo.lock", "SVF-example/CMakeLists.txt",
                         "SVF-example/src/CMakeLists.txt", "SVF-example/src/svf-ex.cpp")
INSTALLATION_FILES = {"share/cqpl/configuration.txt", "libexec/crema", "libexec/ffi_extraction",
                      "libexec/svf-example", "bin/cqpl_checker"}


def graph_endpoints(model):
    successors = {n["id"]: set(n["successors"]) for n in model["nodes"]}
    if len(successors) != len(model["nodes"]) or model["entry"] not in successors:
        raise Blocked("duplicate graph identities or missing entry")
    if any(n not in successors for values in successors.values() for n in values):
        raise Blocked("successor outside graph")
    typed_records = model.get("typed_edges", [])
    if not isinstance(typed_records, list):
        raise Blocked("invalid typed-edge collection")
    typed = {(edge["source"], edge["destination"]) for edge in typed_records}
    pairs = {(src, dest) for src, targets in successors.items() for dest in targets}
    if not typed <= pairs:
        raise Blocked("typed edge missing from graph")
    if "typed_edge_flow_v1" in model.get("capabilities", ()) and (
            "typed_edges" not in model or typed != pairs):
        raise Blocked("incomplete typed-edge projection of graph successors")
    return successors


def retirement_provenance(model, states):
    graph = model[CONTEXT]
    retired = graph.get(RETIREMENTS, [])
    identifiers = {"canonical_call_node", "canonical_callee_entry", "canonical_continuation",
                   "dummy_call_node", "dummy_ret_node"}
    represented = {s.get("canonical_node_id") for s in states.values()}
    proxies = set()
    canonical = set()

    def scope(node):
        body, sep, block = node.rpartition("::bb")
        if not (sep and body.startswith("rust::") and len(body) > len("rust::")
                and block.isascii() and block.isdecimal()):
            raise Blocked("invalid canonical MIR node in retirement certificate")
        return body

    if not isinstance(retired, list):
        raise Blocked("invalid retirement certificate collection")
    for pair in retired:
        if (not isinstance(pair, dict) or set(pair) != identifiers | {"canonical_return_nodes", "reason"}
                or pair["reason"] != RETIREMENT_REASON
                or any(not isinstance(pair[k], str) or not pair[k].strip() for k in identifiers)):
            raise Blocked("invalid retirement certificate")
        returns = pair["canonical_return_nodes"]
        if (not isinstance(returns, list) or not returns
                or any(not isinstance(r, str) or not r.strip() for r in returns)
                or len(set(returns)) != len(returns)):
            raise Blocked("invalid canonical returns in retirement certificate")
        call, entry, continuation = (pair[k] for k in (
            "canonical_call_node", "canonical_callee_entry", "canonical_continuation"))
        if scope(call) != scope(continuation) or any(scope(r) != scope(entry) for r in returns):
            raise Blocked("inconsistent MIR scopes in retirement certificate")
        pair_proxies = {pair["dummy_call_node"], pair["dummy_ret_node"]}
        if len(pair_proxies) != 2 or proxies & pair_proxies:
            raise Blocked("duplicate proxy ownership in retirement certificates")
        proxies.update(pair_proxies)
        endpoints = {call, entry, continuation, *returns}
        canonical.update(endpoints)
        if endpoints & represented:
            raise Blocked("retirement certificate references materialized canonical MIR")
    if proxies & canonical:
        raise Blocked("retirement certificate conflates proxy and canonical MIR identities")

    # This is a consistency check on the exported certificate. The expanded
    # graph cannot independently prove reachability in the discarded input graph.
    if proxies:
        pending = [v for k, v in model.items() if k != CONTEXT]
        pending.extend(v for k, v in graph.items() if k != RETIREMENTS)
        while pending:
            value = pending.pop()
            if isinstance(value, dict):
                pending.extend(value.values())
            elif isinstance(value, list):
                pending.extend(value)
            elif isinstance(value, str) and value in proxies:
                raise Blocked("retired proxy remains in the exported graph or relations")
    return retired


def structure(model):
    edges = graph_endpoints(model)
    graph = model[CONTEXT]
    if not graph["p2_control_flow_complete"]:
        raise Blocked("context graph has incomplete control flow")
    states = {row["execution_node"]: row for row in graph["states"]}
    if len(states) != len(graph["states"]) or not states.keys() <= edges.keys():
        raise Blocked("duplicate or unmaterialized context execution state")
    return_records = model.get("rust_call_return_relations", [])
    return_by_proxy = {r["dummy_call_node"]: r for r in return_records}
    if (len(return_by_proxy) != len(return_records)
            or ("rust_call_return_relation_v1" in model.get("capabilities", ())
                and "rust_call_return_relations" not in model)):
        raise Blocked("ambiguous or missing exported Rust call/return metadata")
    incoming = {}
    for source, destinations in edges.items():
        for destination in destinations:
            incoming.setdefault(destination, set()).add(source)
    for call in graph["represented_call_activations"]:
        caller, proxy, callee = (call[k] for k in ("caller_call_state", "dummy_call_state", "callee_entry_state"))
        if (proxy not in edges[caller] or callee not in edges[proxy]
                or states[caller]["concrete_instance_id"] != call["caller_instance_id"]
                or states[callee]["concrete_instance_id"] != call["callee_instance_id"]
                or states[caller]["context"] != call["parent_context"]
                or states[callee]["context"] != call["callee_context"]):
            raise Blocked(f"unmatched execution activation {call['call_key']}")
        if (call["return_matching"] == "exact_call_key_pop"
                and call["callee_context"] != [*call["parent_context"], call["call_key"]]):
            raise Blocked(f"non-exact call push at {call['call_key']}")
        continuation = call["continuation_state"]
        if continuation in edges[caller] and call.get("callback_semantics") != "spawn_may_once":
            raise Blocked(f"call bypass at {call['call_key']}")
        certificate = return_by_proxy.get(proxy)
        expected = set()
        if continuation is None:
            if certificate is not None or call.get("return_target") is not None or call.get("dummy_ret_state"):
                raise Blocked(f"inconsistent diverging activation {call['call_key']}")
        else:
            if (certificate is None or certificate["call_node"] != caller
                    or certificate["callee_entry_node"] != callee
                    or certificate["continuation_node"] != continuation
                    or certificate["dummy_ret_node"] != call.get("dummy_ret_state")
                    or ("return_target" in call and call["return_target"] is None)):
                raise Blocked(f"missing or unmatched exported call/return metadata at {call['call_key']}")
            returns = certificate["callee_return_nodes"]
            ret = certificate["dummy_ret_node"]
            if (not isinstance(returns, list) or len(set(returns)) != len(returns)
                    or continuation not in edges.get(ret, ())
                    or set(returns) != incoming.get(ret, set())):
                raise Blocked(f"invalid exported return metadata at {call['call_key']}")
            expected = {(origin, ret, continuation) for origin in returns}
        observed = set()
        for relation in call["normal_return_relations"]:
            origin, ret, dest = (relation[k] for k in ("callee_return_state", "dummy_ret_state", "continuation_state"))
            key = (origin, ret, dest)
            if (key in observed or ret not in edges.get(origin, ()) or dest not in edges.get(ret, ())
                    or origin not in states or dest not in states or dest != continuation
                    or states[origin]["concrete_instance_id"] != call["callee_instance_id"]
                    or states[origin]["context"] != call["callee_context"]
                    or states[dest]["concrete_instance_id"] != call["caller_instance_id"]
                    or states[dest]["context"] != call["parent_context"]):
                raise Blocked(f"unmatched normal return at {call['call_key']}")
            observed.add(key)
        if observed != expected:
            raise Blocked(f"incomplete or unexpected normal return relations at {call['call_key']}")
        for relation in call.get("unwind_return_relations", ()):
            if relation["caller_unwind_state"] not in edges[relation["callee_unwind_state"]]:
                raise Blocked(f"missing recorded unwind relation at {call['call_key']}")
    retired = retirement_provenance(model, states)
    return {"nodes": len(edges), "represented_calls": len(graph["represented_call_activations"]),
            "retirements": retired}


def stage_fixtures(staged):
    staged.mkdir()
    configs = {}
    for name in FIXTURE_NAMES:
        src = staged / "native" / name
        mixed = name.endswith("-ffi")
        shutil.copytree(FIXTURE, src, ignore=shutil.ignore_patterns("target"))
        if not mixed:
            (src / "step.c").unlink()  # The producer scans authored C files independently of Cargo features.
        configs[name] = {"cargo_target_kind": "bin", "cargo_target_name": "trait-context-fixture",
                         "cargo_features": ["ffi"] if mixed else [], "resolved_features": ["ffi"] if mixed else [],
                         "entry_point": "main", "expects_c_body": mixed}
    save(staged / "safeffi-targets.json", configs)


def targets(fixture, stage, packages):
    if fixture:
        return FIXTURE_NAMES
    names = [name for name, cfg in load(packages / "safeffi-targets.json").items()
             if cfg["cargo_target_name"] == "safeffi-simple-tests"]
    if len(names) != 14 or not set(REPRESENTATIVES) <= set(names):
        raise Blocked("unexpected systematic SafeFFI inventory")
    return REPRESENTATIVES if stage == "representative" else [n for n in names if n not in REPRESENTATIVES]


def validate_attempt(out, name, result, original):
    path = out / "raw/compatibility" / name.replace("/", "__") / "analysis"
    integrity = load(path / "source-integrity.json")
    unchanged = (integrity["changed"] == [] and bool(integrity["before"])
                 and integrity["before"] == integrity["after"]
                 and bool(integrity["tree_before"]) and integrity["tree_before"] == integrity["tree_after"])
    if original:
        raw_producer = load(path / "producer.status.json")
        if (result["status"] != "PRODUCER_FAILED" or not result["build_source_unchanged"] or not unchanged
                or any(result[stage]["status"] != "OK" or result[stage]["exit_code"] != 0
                       for stage in ("fetch", "build"))
                or any(stage["status"] != "FAILED" or stage["exit_code"] != 1
                       for stage in (result["producer"], raw_producer))
                or ORIGINAL_DIAGNOSTIC not in (path / "producer.stderr").read_text().splitlines()):
            raise Blocked(f"{name} did not reproduce the original invariant failure")
        return {"original_invariant_reproduced": True}
    if (result["status"] != "COMPATIBLE" or not result["model"]["valid"]
            or set(result["queries"]) != set(cqpl.QUERIES) or set(result["queries"].values()) != {"OK"}
            or not unchanged):
        raise Blocked(f"{name} has no complete unchanged-input native attempt")
    model = load(path / "graph.json")
    checked = structure(model)
    if not checked["retirements"]:
        raise Blocked(f"{name} has no evidence of the corrected proxy retirement")
    raw = load(path / "global_icfg.json")["dependency_body_ingestion_v1"]
    if raw[CONTEXT].get(RETIREMENTS) != checked["retirements"]:
        raise Blocked(f"{name} has inconsistent producer and exported retirement certificates")
    if name in FIXTURE_NAMES:
        expected = {"<First as Step>::value", "<Second as Step>::value"}
        bodies = {r["diagnostic_name"]: r["instance_id"] for r in raw["body_statuses"]
                  if r["diagnostic_name"] in expected and r["body_status"] == "represented_body"}
        active = {r["callee_instance_id"] for r in model[CONTEXT]["represented_call_activations"]}
        if set(bodies) != expected or len(set(bodies.values())) != 2 or not set(bodies.values()) <= active:
            raise Blocked(f"{name} lost distinct compiler-certified concrete trait implementations")
        checked["fixture_concrete_instances"] = bodies
    return checked


def stable_records(records):
    # Normalize object key order and order in set-like top-level collections.
    # Preserve nested ordering (especially context vectors) and multiplicity.
    return sorted(json.dumps(r, sort_keys=True, separators=(",", ":")) for r in records)


def normalized_locations(value, key=None):
    if isinstance(value, dict):
        return {k: normalized_locations(v, k) for k, v in value.items()}
    if isinstance(value, list):
        return [normalized_locations(v, key) for v in value]
    if key in {"file", "raw_span"} and isinstance(value, str) and value.startswith("/"):
        _, separator, location = value.partition("/tests_and_target_repos/")
        if separator:
            return "tests_and_target_repos/" + location
    return value


def graph_parts(model):
    graph_endpoints(model)
    context = model.get(CONTEXT) or {}
    relations = ("typed_edges", "rust_call_return_relations", "rust_call_unwind_relations", "rust_unwind_edge_scopes")
    context_arrays = {"states", "represented_call_activations", RETIREMENTS}
    return {"node_ids": sorted(n["id"] for n in model["nodes"]),
            "successors": stable_records((n["id"], target) for n in model["nodes"] for target in n["successors"]),
            "node_annotations": stable_records(normalized_locations(
                {k: v for k, v in n.items() if k != "successors"}) for n in model["nodes"]),
            "capabilities": sorted(model["capabilities"]),
            "states": stable_records(context.get("states", [])),
            "activations": stable_records(context.get("represented_call_activations", [])),
            "retirement_provenance": stable_records(context.get(RETIREMENTS, [])),
            "context_metadata": stable_records([{k: v for k, v in context.items() if k not in context_arrays}]),
            "model_metadata": stable_records([normalized_locations({k: v for k, v in model.items()
                if k not in {"entry", CONTEXT, "nodes", "capabilities", *relations}})]),
            **{name: stable_records(model.get(name, [])) for name in relations}}


def graph_delta(before, after):
    left, right = graph_parts(before), graph_parts(after)
    changes = {}
    if before["entry"] != after["entry"]:
        changes["entry"] = {"reference": before["entry"], "corrected": after["entry"]}
    for key, old in left.items():
        new = right[key]
        if old != new:
            changes[key] = {"reference_only": list((Counter(old) - Counter(new)).elements()),
                            "corrected_only": list((Counter(new) - Counter(old)).elements())}
    return changes


def frozen_inputs():
    manifest = FROZEN / "INPUTS_SHA256SUMS"
    files = check_manifest(ROOT, manifest)
    paths = {"profile": cqpl.PROFILE.relative_to(ROOT).as_posix(),
             **{query: str(path) for query, (path, _) in cqpl.QUERIES.items()}}
    if not set(paths.values()) <= files.keys():
        raise Blocked("profile or query is missing from the frozen input manifest")
    return {"input_manifest_sha256": sha(manifest), "profile_sha256": files[paths["profile"]],
            "queries": {query: files[paths[query]] for query in cqpl.QUERIES}}


def installation_files(prefix, current_source):
    files = check_manifest(prefix, prefix / "share/cqpl/SHA256SUMS")
    if not INSTALLATION_FILES <= files.keys():
        raise Blocked("installation manifest does not seal the analyzer binaries and source receipt")
    if current_source:
        expected = set(git("ls-files", "-z", "--", *ANALYZER_BUILD_INPUTS).decode().split("\0")) - {""}
        receipt = {}
        for line in (prefix / "share/cqpl/configuration.txt").read_text().splitlines():
            digest, _, name = line.partition("  ")
            if name in expected:
                if name in receipt or sha(ROOT / name) != digest:
                    raise Blocked(f"installed analysis source differs or is ambiguous: {name}")
                receipt[name] = digest
        if not expected or expected != receipt.keys():
            raise Blocked("installation receipt is missing current analyzer source digests")
    return files


def reference_provenance(provenance, identity):
    dataset.require_identity({"id": dataset.HISTORICAL}, provenance)
    scope = provenance["configuration"]
    if (provenance["contract_version"] != 2 or provenance["mode"] != "execute"
            or provenance["status"] != "completed" or "rq1" not in provenance["questions"]
            or scope.get("dataset", dataset.HISTORICAL) != dataset.HISTORICAL
            or scope["pilot"] is not None or scope["repetitions"] != 1):
        raise Blocked("reference is not a completed full publication measurement")
    if provenance.get("input_manifest_sha256") != identity["input_manifest_sha256"]:
        raise Blocked("reference used a different frozen input manifest")


def inventory_delta(expected, observed):
    wanted, actual = Counter(iter(expected)), Counter(iter(observed))
    return {"missing": sorted((wanted - actual).elements()), "unexpected": sorted((actual - wanted).elements())}


def validate_stage(out, names, records, original):
    names = list(names)
    results = {"requested_targets": names, "records": records, "checks": {}, "problems": {},
               "original_failure": original}
    inventory = inventory_delta(names, records)
    for name in names:
        if name not in records:
            continue
        try:
            results["checks"][name] = validate_attempt(out, name, records[name], original)
        except (Blocked, KeyError, TypeError, ValueError, OSError) as exc:
            results["problems"][name] = str(exc)
    results["inventory"] = inventory
    results["complete"] = not (any(inventory.values()) or results["problems"])
    return results


def require_previous(result, stage, expected, identity, revision):
    if (result["stage"] != stage or result["complete"] is not True or result["identity"] != identity
            or result.get("original_failure")
            or any(any(inventory_delta(expected, result.get(field, ())).values())
                   for field in ("requested_targets", "records", "checks"))
            or (stage == "representative" and result["lock_revision"] != revision)):
        raise Blocked(f"previous {stage} receipt does not establish this validation scope")


def publication(args, reference, out, scratch, identity):
    # Historical publication runs can have later report copies alongside the
    # run. Consume only members authenticated by the original manifest.
    reference_files = check_manifest(reference, reference / "SHA256SUMS")
    if not {"raw/rq1/records.json", "provenance.json", "preflight.json"} <= reference_files.keys():
        raise Blocked("publication reference is missing sealed records or installation provenance")
    reference_provenance(load(reference / "provenance.json"), identity)
    installed = load(reference / "preflight.json")["inputs"]["installation"]["verified_files"]
    if (installed["libexec/crema"] != identity["historical_crema_sha256"]
            or installed["bin/cqpl_checker"] != identity["historical_checker_sha256"]):
        raise Blocked("the publication reference used a different historical analyzer or checker")
    names = cqpl.rq1_targets()
    cqpl.validate_corpus(names)
    old_queries = load(reference / "raw/rq1/records.json")["queries"]
    old = {(r["target_id"], r["query_id"]): r for r in old_queries}
    if (len(old_queries) != len(old) or set(old) != {(n, q) for n in names for q in cqpl.QUERIES}
            or any(r["repetition"] != 1 or r["query_sha256"] != identity["queries"][r["query_id"]]
                   for r in old.values())):
        raise Blocked("reference lacks the matching 175-project five-query cohort")
    directory = reference / "raw/cqpl-benchmark/rep-001"
    graphs = {n: directory / n.replace("/", "__") / "graph.json" for n in names}
    if any(p.relative_to(reference).as_posix() not in reference_files for p in graphs.values()):
        raise Blocked("reference run lacks sealed graphs for the full cohort")
    if any(row["artifact_sha256"] != reference_files[graphs[name].relative_to(reference).as_posix()]
           for (name, _), row in old.items()):
        raise Blocked("reference query records do not identify their sealed graphs")
    differences = {}
    coverage = {"producers_ok": 0, "queries_ok": 0, "complete_targets": 0}
    for name in names:
        tag = name.replace("/", "__")
        slot = out / "raw" / tag
        print(f"Structural comparison {name}", flush=True)
        with tempfile.TemporaryDirectory(prefix=tag + "-", dir=scratch) as work:
            rows, timing = cqpl.execute_attempt(name, 1, slot, Path(work), args.prefix, args.timeout,
                                                cargo_home=Path(args.cargo_homes["benchmark"]),
                                                base_env=args.base_env)
        coverage["producers_ok"] += timing["producer"]["status"] == "OK"
        coverage["queries_ok"] += sum(row["execution_status"] == "OK" for row in rows)
        coverage["complete_targets"] += timing["complete"]
        inventory = inventory_delta(((name, q) for q in cqpl.QUERIES),
                                    ((row["target_id"], row["query_id"]) for row in rows))
        delta = {}
        for row in rows:
            query = row["query_id"]
            if row["target_id"] != name or query not in cqpl.QUERIES:
                continue
            delta[query] = {field: [old[name, query][field], row[field]] for field in QUERY_FIELDS
                            if old[name, query][field] != row[field]}
        new_graph = slot / "graph.json"
        try:
            graph_changes = graph_delta(load(graphs[name]), load(new_graph)) if new_graph.is_file() else {"missing_graph": True}
        except (Blocked, KeyError, TypeError, ValueError) as exc:
            graph_changes = {"invalid_graph": str(exc)}
        differences[name] = {"queries": {q: d for q, d in delta.items() if d}, "graph": graph_changes,
                             "query_inventory": inventory,
                             "reference_graph_sha256": sha(graphs[name]),
                             "corrected_graph_sha256": sha(new_graph) if new_graph.is_file() else None}
    complete = not (any(inventory_delta(names, differences).values())
                    or any(any(d["query_inventory"].values()) for d in differences.values()))
    return {"reference": str(reference), "reference_manifest_sha256": sha(reference / "SHA256SUMS"),
            "requested_targets": names, "differences": differences,
            "complete": complete, "inventory_complete": complete, "successful_coverage": coverage,
            "changed_targets": [n for n, d in differences.items()
                                if d["queries"] or d["graph"] or any(d["query_inventory"].values())]}


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("stage", choices=("fixtures", "representative", "remaining", "publication"))
    parser.add_argument("--prefix", type=Path, required=True)
    parser.add_argument("--out", type=Path, required=True)
    parser.add_argument("--work-root", type=Path, default=workflow.DEFAULT)
    parser.add_argument("--lock-revision", type=Path)
    parser.add_argument("--after", type=Path, help="sealed preceding fixture or representative result")
    parser.add_argument("--reference", type=Path)
    parser.add_argument("--publication-seed", type=Path)
    parser.add_argument("--publication-preflight", type=Path)
    parser.add_argument("--expect-original-failure", action="store_true")
    local = parser.parse_args(argv)
    local.prefix, local.out, local.work_root = (p.resolve() for p in (local.prefix, local.out, local.work_root))
    session = local.work_root / "extension-v2"
    fixture = local.stage == "fixtures"
    if local.expect_original_failure and not fixture:
        parser.error("--expect-original-failure is for fixture reproduction")
    if local.stage in ("representative", "remaining") and not (local.lock_revision and local.after):
        parser.error("this stage requires --lock-revision and --after")
    if local.stage == "publication":
        if not (local.reference and local.publication_seed and local.publication_preflight):
            parser.error("publication requires --reference, --publication-seed and --publication-preflight")
        if local.lock_revision or local.after:
            parser.error("publication does not consume extension-stage evidence")
        from evaluation.publication_recovery import run_publication_validation
        try:
            for name in ("reference", "publication_seed", "publication_preflight"):
                setattr(local, name, getattr(local, name).resolve())
            return run_publication_validation(local)
        except (Blocked, OSError, KeyError, TypeError, ValueError) as exc:
            parser.exit(2, f"{exc}\n")
    if local.publication_seed or local.publication_preflight:
        parser.error("publication cache options are only available for the publication stage")
    forbidden = [session, local.prefix, *(p.resolve() for p in (local.reference, local.lock_revision, local.after) if p)]
    if any(local.out.is_relative_to(p) for p in forbidden):
        parser.error("output must be separate from the installation and input evidence")
    try:
        prior_run, _, provenance = safeffi_evidence.prior(local.work_root)
        args = workflow.configuration(provenance, local.work_root)
        sealed_prefix = local.prefix / "share/cqpl"
        old_prefix = args.prefix / "share/cqpl"
        installed = installation_files(local.prefix, current_source=not local.expect_original_failure)
        historical = installation_files(args.prefix, current_source=False)
        prior_installation = load(prior_run / "preflight.json")["inputs"]["installation"]["verified_files"]
        if historical != prior_installation or (local.expect_original_failure and installed != historical):
            raise Blocked("historical installation differs from its sealed compatibility inputs")
        binary, original = installed["libexec/crema"], historical["libexec/crema"]
        if (local.expect_original_failure and binary != original) or (not local.expect_original_failure and binary == original):
            raise Blocked("the historical and corrected analyzer identities must stay distinct")
        plan_hash = sha(session / "prepare/plan.json")
        binding = workflow.baseline_inputs(args, session, plan_hash)
        revision = workflow.verify_revision(local.lock_revision.resolve(), binding) if local.lock_revision else None
        identity = {**frozen_inputs(), "validation_sha256": sha(Path(__file__)),
                    "prefix_manifest_sha256": sha(sealed_prefix / "SHA256SUMS"), "crema_sha256": binary,
                    "checker_sha256": installed["bin/cqpl_checker"],
                    "native_cargo_preparation_sha256": binding["prepared_sha256"],
                    "historical_crema_sha256": original,
                    "historical_checker_sha256": historical["bin/cqpl_checker"],
                    "historical_installation_sha256": sha(old_prefix / "SHA256SUMS")}
        if identity["input_manifest_sha256"] != provenance.get("input_manifest_sha256"):
            raise Blocked("frozen input manifest differs from sealed compatibility provenance")
        if local.after:
            previous = local.after.resolve()
            workflow.verified(previous, {"validation.json"})
            result = load(previous / "validation.json")
            stage = "fixtures" if local.stage == "representative" else "representative"
            expected = FIXTURE_NAMES if stage == "fixtures" else REPRESENTATIVES
            require_previous(result, stage, expected, identity, revision)
        local.out.mkdir(parents=True)
        if command(["bash", ROOT / "scripts/verify.sh", local.prefix], local.out, "installation",
                   ROOT, os.environ, args.timeout)["status"] != "OK":
            raise Blocked("installation verification failed")
        src = ROOT / "crema/src/execution_graph.rs"
        save(local.out / "inputs.json", {"identity": identity, "lock_revision": revision,
                                         "source_head": git("rev-parse", "HEAD").decode().strip(),
                                         "context_source_sha256": sha(src)})
        with tempfile.TemporaryDirectory(prefix="trait-validation-", dir=local.out.parent) as tmp:
            scratch = Path(tmp)
            # SVF preprocesses a sibling of extapi.bc. Keep writes in a private installation copy.
            args.prefix = scratch / "install"
            shutil.copytree(local.prefix, args.prefix, ignore=shutil.ignore_patterns("extapi.pre.bc"))
            home = scratch / "cargo"
            copy_inputs(Path(args.cargo_homes["benchmark"]), home)
            args.cargo_homes["benchmark"] = str(home)
            packages = scratch / "fixtures" if fixture else local.lock_revision.resolve() / "packages"
            if fixture:
                stage_fixtures(packages)
            names = targets(fixture, local.stage, packages)
            records = compatibility.native_records(args, local.out, scratch, packages, names)
            results = validate_stage(local.out, names, records, local.expect_original_failure)
        save(local.out / "validation.json", {**results, "stage": local.stage, "identity": identity,
                                             "lock_revision": revision})
        seal(local.out)
        print(local.out)
        return 0 if results["complete"] and not results.get("changed_targets") else 2
    except (Blocked, OSError, KeyError, ValueError) as exc:
        parser.exit(2, f"{exc}\n")


if __name__ == "__main__":
    raise SystemExit(main())
