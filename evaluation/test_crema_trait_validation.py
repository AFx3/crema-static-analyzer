import copy
import unittest
from pathlib import Path
from tempfile import TemporaryDirectory
from unittest.mock import patch

from evaluation import crema_trait_validation as validation
from evaluation.crema_trait_validation import CONTEXT, graph_delta, structure
from evaluation.run_io import Blocked, save, seal, sha


def model():
    nodes = {
        "caller": ["push"], "push": ["entry"], "entry": ["exit"],
        "exit": ["pop"], "pop": ["continuation"], "continuation": [],
    }
    return {"entry": "caller", "capabilities": ["rust_call_return_relation_v1"], "nodes": [
        {"id": n, "successors": successors} for n, successors in nodes.items()
    ], "rust_call_return_relations": [{
        "call_node": "caller", "dummy_call_node": "push", "callee_entry_node": "entry",
        "callee_return_nodes": ["exit"], "dummy_ret_node": "pop", "continuation_node": "continuation",
    }], CONTEXT: {
        "p2_control_flow_complete": True,
        "states": [{"execution_node": node, "concrete_instance_id": instance, "context": context}
                   for node, instance, context in [
                       ("caller", "root", []), ("continuation", "root", []),
                       ("entry", "concrete-impl", ["call-key"]), ("exit", "concrete-impl", ["call-key"])]],
        "represented_call_activations": [{
            "call_key": "call-key", "caller_call_state": "caller", "dummy_call_state": "push",
            "callee_entry_state": "entry", "caller_instance_id": "root", "callee_instance_id": "concrete-impl",
            "parent_context": [], "callee_context": ["call-key"], "continuation_state": "continuation",
            "return_target": "bb1", "dummy_ret_state": "pop",
            "return_matching": "exact_call_key_pop", "normal_return_relations": [
                {"callee_return_state": "exit", "dummy_ret_state": "pop", "continuation_state": "continuation"}
            ],
        }],
    }}


def certificate():
    return {"canonical_call_node": "rust::default::bb0", "canonical_continuation": "rust::default::bb1",
            "canonical_callee_entry": "rust::helper::bb0", "canonical_return_nodes": ["rust::helper::bb1"],
            "dummy_call_node": "retired-call", "dummy_ret_node": "retired-return",
            "reason": validation.RETIREMENT_REASON}


class TraitValidationTests(unittest.TestCase):
    def test_graph_gate_checks_matching_instance_and_return(self):
        fixture = model()
        self.assertEqual(structure(fixture)["represented_calls"], 1)
        fixture[CONTEXT]["states"][-1]["concrete_instance_id"] = "distinct-concrete-impl"
        with self.assertRaisesRegex(Blocked, "unmatched normal return"):
            structure(fixture)

    def test_graph_gate_rejects_reachable_dangling_edge(self):
        fixture = model()
        fixture["nodes"][0]["successors"].append("missing")
        with self.assertRaisesRegex(Blocked, "successor outside graph"):
            structure(fixture)

    def test_comparison_normalizes_record_order_and_anchored_source_relocation(self):
        old = model()
        old["nodes"][0]["source_provenance"] = {"anchors": [{"file": "/old/tests_and_target_repos/lib.rs"}]}
        new = copy.deepcopy(old)
        new["nodes"][0]["source_provenance"]["anchors"][0]["file"] = "/new/tests_and_target_repos/lib.rs"
        new["nodes"].reverse()
        new[CONTEXT]["states"].reverse()
        self.assertEqual(graph_delta(old, new), {})
        new["nodes"][-1]["source_provenance"]["anchors"][0]["file"] = "/new/tests_and_target_repos/other.rs"
        self.assertEqual(set(graph_delta(old, new)), {"node_annotations"})

    def test_comparison_does_not_merge_concrete_instance_or_context(self):
        old = model()
        new = copy.deepcopy(old)
        new[CONTEXT]["states"][-1]["context"] = ["different-call-key"]
        new[CONTEXT]["represented_call_activations"][0]["callee_instance_id"] = "other-impl"
        self.assertEqual(set(graph_delta(old, new)), {"states", "activations"})

    def test_typed_edges_must_cover_successors(self):
        fixture = model()
        fixture["capabilities"].append("typed_edge_flow_v1")
        for typed in (None, [], [{"source": "caller", "destination": "push"}]):
            with self.subTest(typed=typed):
                if typed is not None:
                    fixture["typed_edges"] = typed
                with self.assertRaisesRegex(Blocked, "incomplete typed-edge projection"):
                    validation.graph_endpoints(fixture)

    def test_multiple_typed_relations_can_share_endpoints(self):
        fixture = model()
        fixture["capabilities"].append("typed_edge_flow_v1")
        fixture["typed_edges"] = [{"source": n["id"], "destination": successor, "flow": "normal"}
                                  for n in fixture["nodes"] for successor in n["successors"]]
        fixture["typed_edges"].append({"source": "caller", "destination": "push", "flow": "unwind"})
        self.assertEqual(structure(fixture)["represented_calls"], 1)

    def test_required_activation_return_cannot_disappear(self):
        fixture = model()
        fixture[CONTEXT]["represented_call_activations"][0]["normal_return_relations"] = []
        with self.assertRaisesRegex(Blocked, "incomplete or unexpected normal return"):
            structure(fixture)
        fixture["rust_call_return_relations"][0]["callee_return_nodes"] = []
        with self.assertRaisesRegex(Blocked, "invalid exported return metadata"):
            structure(fixture)

    def test_actual_return_edge_remains_required(self):
        fixture = model()
        next(n for n in fixture["nodes"] if n["id"] == "exit")["successors"].clear()
        with self.assertRaisesRegex(Blocked, "invalid exported return metadata"):
            structure(fixture)

    def test_diverging_activation_needs_no_return(self):
        fixture = model()
        call = fixture[CONTEXT]["represented_call_activations"][0]
        call.update(continuation_state=None, return_target=None, dummy_ret_state="", normal_return_relations=[])
        fixture["rust_call_return_relations"] = []
        fixture["nodes"] = [n for n in fixture["nodes"] if n["id"] in {"caller", "push", "entry", "exit"}]
        next(n for n in fixture["nodes"] if n["id"] == "exit")["successors"].clear()
        fixture[CONTEXT]["states"] = [r for r in fixture[CONTEXT]["states"] if r["execution_node"] != "continuation"]
        self.assertEqual(structure(fixture)["represented_calls"], 1)

    def test_continuation_with_no_normal_return_is_allowed(self):
        fixture = model()
        fixture["rust_call_return_relations"][0]["callee_return_nodes"] = []
        fixture[CONTEXT]["represented_call_activations"][0]["normal_return_relations"] = []
        next(n for n in fixture["nodes"] if n["id"] == "exit")["successors"].clear()
        self.assertEqual(structure(fixture)["represented_calls"], 1)

    def test_bounded_contexts_and_spawn_bypass_keep_their_policies(self):
        for policy in ("scc_k1_may_parent", "dependency_k1_may_parent"):
            with self.subTest(policy=policy):
                fixture = model()
                call = fixture[CONTEXT]["represented_call_activations"][0]
                call.update(return_matching=policy, callee_context=["bounded"], callback_semantics="spawn_may_once")
                for state in fixture[CONTEXT]["states"]:
                    if state["concrete_instance_id"] == "concrete-impl":
                        state["context"] = ["bounded"]
                fixture["nodes"][0]["successors"].append("continuation")
                self.assertEqual(structure(fixture)["represented_calls"], 1)

    def test_retirement_schema_requires_complete_consistent_certificate(self):
        for field, value in (("canonical_return_nodes", []), ("canonical_call_node", " "),
                             ("reason", "invented"), ("canonical_continuation", "rust::other::bb1")):
            with self.subTest(field=field):
                fixture = model()
                fixture[CONTEXT][validation.RETIREMENTS] = [dict(certificate(), **{field: value})]
                with self.assertRaisesRegex(Blocked, "retirement certificate"):
                    structure(fixture)
        fixture = model()
        fixture[CONTEXT][validation.RETIREMENTS] = [certificate()]
        self.assertEqual(structure(fixture)["retirements"], [certificate()])

    def test_retirement_cannot_claim_materialized_mir(self):
        fixture = model()
        fixture[CONTEXT][validation.RETIREMENTS] = [certificate()]
        fixture[CONTEXT]["states"][0]["canonical_node_id"] = "rust::default::bb0"
        with self.assertRaisesRegex(Blocked, "materialized canonical MIR"):
            structure(fixture)

    def test_retired_proxy_must_be_unique_and_absent_from_relations(self):
        fixture = model()
        fixture[CONTEXT][validation.RETIREMENTS] = [certificate(), dict(certificate(), dummy_call_node="other")]
        with self.assertRaisesRegex(Blocked, "duplicate proxy ownership"):
            structure(fixture)
        fixture[CONTEXT][validation.RETIREMENTS].pop()
        fixture["rust_call_unwind_relations"] = [{"unwind_edges": [{"destination_node": "retired-call"}]}]
        with self.assertRaisesRegex(Blocked, "retired proxy remains"):
            structure(fixture)

    def test_retirement_record_must_agree_with_producer_metadata(self):
        with TemporaryDirectory() as tmp:
            out = Path(tmp)
            path = out / "raw/compatibility/family__case/analysis"
            path.mkdir(parents=True)
            fixture = model()
            fixture[CONTEXT][validation.RETIREMENTS] = [certificate()]
            save(path / "graph.json", fixture)
            save(path / "source-integrity.json", {"before": {"Cargo.lock": "same"}, "after": {"Cargo.lock": "same"},
                                                 "tree_before": "same", "tree_after": "same", "changed": []})
            record = {"status": "COMPATIBLE", "model": {"valid": True},
                      "queries": dict.fromkeys(validation.cqpl.QUERIES, "OK")}
            raw = {"dependency_body_ingestion_v1": {CONTEXT: {validation.RETIREMENTS: []}}}
            save(path / "global_icfg.json", raw)
            with self.assertRaisesRegex(Blocked, "inconsistent producer and exported"):
                validation.validate_attempt(out, "family/case", record, False)
            raw["dependency_body_ingestion_v1"][CONTEXT][validation.RETIREMENTS] = [certificate()]
            save(path / "global_icfg.json", raw)
            self.assertEqual(validation.validate_attempt(out, "family/case", record, False)["retirements"],
                             [certificate()])

    def test_incomplete_stage_inventory_cannot_pass(self):
        with patch.object(validation, "validate_attempt", return_value={"yes": True}) as attempt:
            result = validation.validate_stage(Path("."), ["a", "b"], {"a": {}, "c": {}}, False)
        self.assertFalse(result["complete"])
        self.assertEqual(result["inventory"], {"missing": ["b"], "unexpected": ["c"]})
        attempt.assert_called_once_with(Path("."), "a", {}, False)

    def test_previous_stage_checks_implementation_identity_and_inventory(self):
        identity = {"validation_sha256": "current"}
        valid = {"stage": "fixtures", "complete": True, "identity": identity,
                 "requested_targets": ["a"], "records": {"a": {}}, "checks": {"a": {}}}
        validation.require_previous(valid, "fixtures", ["a"], identity, None)
        for altered in (dict(valid, identity={"validation_sha256": "previous"}), dict(valid, records={})):
            with self.assertRaisesRegex(Blocked, "previous fixtures receipt"):
                validation.require_previous(altered, "fixtures", ["a"], identity, None)

    def test_historical_reproduction_needs_exact_failure_and_unchanged_sources(self):
        with TemporaryDirectory() as tmp:
            out = Path(tmp)
            path = out / "raw/compatibility/fixture__old/analysis"
            path.mkdir(parents=True)
            integrity = {"before": {"Cargo.lock": "same"}, "after": {"Cargo.lock": "same"},
                         "tree_before": "same", "tree_after": "same", "changed": []}
            save(path / "source-integrity.json", integrity)
            failure = {"status": "FAILED", "exit_code": 1}
            ok = {"status": "OK", "exit_code": 0}
            save(path / "producer.status.json", failure)
            (path / "producer.stderr").write_text(validation.ORIGINAL_DIAGNOSTIC + "\n")
            record = {"status": "PRODUCER_FAILED", "fetch": ok, "build": ok,
                      "build_source_unchanged": True, "producer": failure}
            self.assertEqual(validation.validate_attempt(out, "fixture/old", record, True),
                             {"original_invariant_reproduced": True})
            for altered in (dict(record, fetch=failure), dict(record, build=failure),
                            dict(record, producer=ok), dict(record, build_source_unchanged=False)):
                with self.assertRaisesRegex(Blocked, "did not reproduce"):
                    validation.validate_attempt(out, "fixture/old", altered, True)
            save(path / "source-integrity.json", dict(integrity, after={"Cargo.lock": "different"}))
            with self.assertRaisesRegex(Blocked, "did not reproduce"):
                validation.validate_attempt(out, "fixture/old", record, True)

    def test_reference_provenance_requires_matching_frozen_inputs_and_measurement(self):
        reference = {"contract_version": 2, "mode": "execute", "status": "completed", "questions": ["rq1"],
                     "configuration": {"pilot": None, "repetitions": 1}, "input_manifest_sha256": "sealed"}
        identity = {"input_manifest_sha256": "sealed"}
        validation.reference_provenance(reference, identity)
        with self.assertRaisesRegex(Blocked, "different frozen input manifest"):
            validation.reference_provenance(dict(reference, input_manifest_sha256="changed"), identity)
        with self.assertRaisesRegex(Blocked, "full publication measurement"):
            validation.reference_provenance(dict(reference, mode="report-from-run"), identity)

    def test_profile_and_queries_require_verified_frozen_membership(self):
        with TemporaryDirectory() as tmp:
            root = Path(tmp)
            frozen = root / "frozen"
            frozen.mkdir()
            profile, query = root / "profile.json", root / "query.cqpl"
            manifest = frozen / "INPUTS_SHA256SUMS"
            profile.write_text("profile")
            query.write_text("query")
            manifest.write_text(f"{sha(profile)}  {profile.name}\n")
            with patch.object(validation, "ROOT", root), patch.object(validation, "FROZEN", frozen), patch.object(
                    validation.cqpl, "PROFILE", profile), patch.object(
                    validation.cqpl, "QUERIES", {"ML": (query.name, True)}):
                with self.assertRaisesRegex(Blocked, "missing from the frozen input"):
                    validation.frozen_inputs()
                with manifest.open("a") as stream:
                    stream.write(f"{sha(query)}  {query.name}\n")
                self.assertEqual(validation.frozen_inputs()["queries"], {"ML": sha(query)})
                query.write_text("changed")
                with self.assertRaisesRegex(Blocked, "checksum mismatch"):
                    validation.frozen_inputs()

    def test_installation_verifies_all_expected_sources(self):
        with TemporaryDirectory() as tmp:
            root = Path(tmp)
            prefix = root / "install"
            names = ("crema/src/main.rs", "cqpl/cqpl_checker/src/lib.rs")
            for name in names:
                path = root / name
                path.parent.mkdir(parents=True)
                path.write_text(name)
            for name in validation.INSTALLATION_FILES:
                path = prefix / name
                path.parent.mkdir(parents=True, exist_ok=True)
                path.write_text("installed")
            receipt = prefix / "share/cqpl/configuration.txt"
            entries = [f"{sha(root / n)}  {n}\n" for n in names]
            with patch.object(validation, "ROOT", root), patch.object(
                    validation, "git", return_value="\0".join((*names, "")).encode()):
                for text, error in (("".join(entries), None), (entries[0], "missing current analyzer"),
                                    (entries[0] + ("0" * 64) + f"  {names[1]}\n", "analysis source differs")):
                    with self.subTest(error=error):
                        receipt.write_text(text)
                        seal(prefix)
                        (prefix / "SHA256SUMS").rename(prefix / "share/cqpl/SHA256SUMS")
                        if error:
                            with self.assertRaisesRegex(Blocked, error):
                                validation.installation_files(prefix, current_source=True)
                        else:
                            self.assertEqual(set(validation.installation_files(prefix, True)),
                                             validation.INSTALLATION_FILES)
                        (prefix / "share/cqpl/SHA256SUMS").unlink()
