"""Static and synthetic v2 regression tests. No analyzers, builds or Docker."""
from collections import Counter
import contextlib
import io
from pathlib import Path
from tempfile import TemporaryDirectory
from types import SimpleNamespace
import unittest
from unittest.mock import patch

import artifact
from evaluation import baselines_run as baseline, cqpl_run as cqpl, dataset_extension as v1
from evaluation import extension_dependencies as deps, reporting, safeffi_evidence as evidence
from evaluation import safeffi_inputs as v2, safeffi_workflow as workflow
from evaluation.run_io import Blocked, check_manifest, load, rows, save, seal, sha


class SafeFFIExtensionTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        _, cls.candidates, cls.names, cls.truth, _ = v2.metadata()
        cls.proposals = rows(v2.DIRECTORY / "PROPOSED_ANNOTATIONS.csv", ",")
        cls.packages = load(v2.DIRECTORY / "PACKAGING_PROVENANCE.json")

    def test_inventory_and_oracle(self):
        self.assertEqual(sha(cqpl.ORACLE), v1.ORACLE_SHA)
        self.assertTrue((v2.DIRECTORY / "ORACLE_210_CANDIDATE.csv").read_bytes().startswith(cqpl.ORACLE.read_bytes()))
        self.assertNotIn(v2.EXCLUDED, self.names)
        self.assertNotIn(v1.C_ROOT, self.names)
        self.assertEqual(len(set(self.names)), 210)
        self.assertEqual(Counter(n.split("/")[0] for n in self.names),
                         {"a-code_full_rust": 68, "a-code_c_ffi": 31,
                          "a-code_c_to_rust_alloc": 26, "a-code_c_ffi_bodyless_gate": 85})
        self.assertEqual(Counter(r["source_dataset"] for r in self.candidates.values()),
                         {"RUSTY": 9, "FFIChecker": 10, "SafeFFI": 16})
        self.assertEqual((len(self.truth), sum(self.truth.values())), (840, 194))
        self.assertEqual(Counter(p for (_, p), truth in self.truth.items() if truth),
                         {"ML": 41, "DF": 49, "UAF": 62, "ALLOC_MISMATCH": 42})
        self.assertEqual(self.proposals, rows(v2.REVIEW / "SAFEFFI_ORACLE_DRAFT.csv", ","))
        approved = rows(v1.DIRECTORY / "APPROVED_ANNOTATIONS.csv", ",")
        self.assertEqual(rows(v2.DIRECTORY / "APPROVED_ANNOTATIONS.csv", ","),
                         [r for r in approved if r["test_name"] != v2.EXCLUDED])
        self.assertEqual(len(v2.reviewed_rows()), 59)
        self.assertTrue(all(r["target_id"] not in self.names for r in v2.reviewed_rows() if r["status"] != "PROPOSED"))

    def test_feature_configuration_and_distinct_variants(self):
        systematic = [r["configuration"] for r in self.packages.values() if r["configuration"]["cargo_features"]]
        self.assertEqual(len(systematic), 14)
        self.assertEqual(len({r["source_set_sha256"] for r in systematic}), 1)
        self.assertEqual(len({tuple(r["resolved_features"]) for r in systematic}), 14)
        self.assertEqual(len({r["packaging_sha256"] for r in systematic}), 14)
        for conf in systematic:
            closure = set(conf["resolved_features"])
            self.assertTrue(set(conf["cargo_features"]) <= closure)
            self.assertEqual(len(closure & {"raw_ptr", "reference"}), 1)
            self.assertNotIn("flow_pointerCraft", closure)
            self.assertEqual(conf["expects_c_body"], bool(closure & {"creation_c_heap", "heap_dealloc_c"}))
            self.assertIn("--no-default-features", v2.cargo_build_args(conf))
        example = next(p for n, p in self.packages.items() if n.endswith("/safeffi_simple-sanitizer-uaf"))
        self.assertEqual(example["configuration"]["cargo_target_kind"], "example")
        for role, files in example["packages"].items():
            self.assertEqual(files["sha256"]["examples/use-after-free.rs"],
                             example["original_sha256"]["examples/use-after-free.rs"])
            self.assertNotIn("src/main.rs", files["sha256"])

    def test_prospective_scope_and_missing_predictions(self):
        matrix = v1.baseline_references(self.names, self.truth, load(reporting.SCHEMA), v1.TOOLS)
        self.assertEqual({role: len(records) for role, records in matrix.items()},
                         {"ffichecker": 426, "rusty": 568, "pincer": 420, "mirilli": 840})
        first = next(n for n, r in self.candidates.items() if r["source_dataset"] == "SafeFFI" and self.truth[n, "DF"])
        cells = [r for r in matrix["pincer"] if r["target_id"] == first]
        output = baseline.evaluated_cells("pincer", cells, {}, [], 1, prospective=True)
        self.assertEqual(len(output), 2)
        self.assertTrue(all(not r["paired"] and r["baseline_classification"] is None for r in output))
        bundle = {"baselines": {"pincer": output}, "origins": {first: "SafeFFI"}}
        with TemporaryDirectory() as d:
            reporting.render(Path(d), {"rq2": bundle})
            self.assertFalse(list(Path(d).glob("rq2_rusty_external*")))

    def test_gate_and_receipt_identity(self):
        with TemporaryDirectory() as d, contextlib.redirect_stderr(io.StringIO()):
            with patch("artifact.preflight") as preflight:
                result = artifact.main(["--rq", "rq1", "--dataset", v2.ID, "--work-root", d])
            self.assertEqual(result, 2)
            preflight.assert_not_called()
        old = v1.fingerprint(SimpleNamespace(dataset=v1.EXTENSION, dataset_freeze=None))
        new = v1.fingerprint(SimpleNamespace(dataset=v2.ID, dataset_freeze=None))
        with self.assertRaises(Blocked):
            v1.require_identity(new, {"dataset": old})

    def test_freeze_requires_confirmed_counts_and_family(self):
        with TemporaryDirectory() as d:
            root = Path(d)
            scope = v1.baseline_references(self.candidates, self.truth, load(reporting.SCHEMA), v1.TOOLS)
            candidate_sha = sha(v2.DIRECTORY / "SHA256SUMS")
            records = {"mode": "compatibility", "dataset": v2.ID, "protocol": v2.PROTOCOL,
                       "candidate_sha256": candidate_sha,
                       "qualified_lineage": {}, "scientific_approval": {"sha256": "test-approval"},
                       "native": {n: {"status": "COMPATIBLE"} for n in self.candidates},
                       "sources": {n: {} for n in self.candidates},
                       "baselines": {t: {r["target_id"]: {"status": "DEPENDENCY_FAILURE"} for r in scope[t]}
                                     for t in scope}}
            save(root / "compatibility.json", records)
            seal(root)
            freeze = root / "freeze.json"
            decisions = {n: {"status": "ADMITTED", "reason": "synthetic decision"}
                         for n in self.candidates}
            value = {"dataset": v2.ID, "protocol": v2.PROTOCOL, "candidate_sha256": candidate_sha,
                     "approved_by": "synthetic reviewer", "eligibility_policy": "prospective-observed-v1",
                     "compatibility_run": d, "compatibility_manifest_sha256": sha(root / "SHA256SUMS"),
                     "scientific_approval_sha256": "test-approval", "decisions": decisions}
            save(freeze, value)
            args = SimpleNamespace(dataset_freeze=freeze)
            with patch("evaluation.safeffi_inputs.validate_lineage"):
                with self.assertRaises(Blocked):
                    v2.active_targets(args)
                from evaluation.rq1.scripts.report_rq1_tables import COUNT_FOR
                for row in self.proposals:
                    name = row["test_name"]
                    decisions[name].update(confirmed_family=name.split("/")[0],
                                           confirmed_counts={p: int(row[col]) for p, col in COUNT_FOR.items()})
                save(freeze, value)
                self.assertEqual(len(v2.active_targets(args)), 210)
                value["scientific_approval_sha256"] = "different-approval"
                save(freeze, value)
                with self.assertRaises(Blocked):
                    v2.active_targets(args)

    def test_cache_integrity_and_offline_command(self):
        with TemporaryDirectory() as d:
            root = Path(d)
            lock = root / "Cargo.lock"
            lock.write_bytes(v2.dependency_lock("safeffi-simple-tests", True))
            resolved = deps.dependencies(lock)
            self.assertEqual((resolved["format"], resolved["registry"][0]["version"]), (3, "1.0.72"))
            result = deps.verify_crates(root, resolved, True)
            self.assertFalse(result["all_present"])
            cached = root / "registry/cache/git/cc-1.0.72.crate"
            cached.parent.mkdir(parents=True)
            cached.write_bytes(b"corrupt")
            with self.assertRaises(Blocked):
                deps.verify_crates(root, resolved, True)
            for tool in v1.TOOLS:
                command = deps.cargo_container(tool, root, root, "pinned-image", False, "build", "--locked", "--offline")
                self.assertEqual(command[command.index("--network") + 1], "none")
                self.assertNotIn("cargo run", " ".join(command))
            save(root / "receipt.json", {})
            seal(root)
            workflow.verified(root, {"receipt.json"})
            (root / "unsealed").write_text("extra input")
            with self.assertRaises(Blocked):
                workflow.verified(root, {"receipt.json"})

    def test_cache_overlay_adapters_compile(self):
        with TemporaryDirectory() as d:
            root = Path(d)
            for tool in ("ffichecker", "pincer", "rusty"):
                work = root / tool
                out = work / "out"
                out.mkdir(parents=True)
                package = baseline.historical_package(tool, work)
                target = list(self.packages)[0]
                if tool == "ffichecker":
                    baseline.ffi_adapter(package, out, [target], [target], root / "cargo-cache")
                elif tool == "pincer":
                    baseline.pincer_adapter(package, out, work, [target], root / "cache.tar", True, "a" * 64)
                else:
                    baseline.rusty_adapter(package, out, [target], root / "cache.tar", True, "a" * 64)
                source = (out / "adapter.py").read_text()
                compile(source, str(out / "adapter.py"), "exec")
                self.assertIn("AE3_FFICHECKER_CACHE" if tool == "ffichecker" else "AE3_EXTENSION_CACHE_SHA", source)

    @unittest.skipUnless((workflow.DEFAULT / "COMPATIBILITY_RUN_LATEST.txt").is_file(), "local sealed evidence unavailable")
    def test_actual_evidence_read_only(self):
        run, manifest, config = evidence.prior(workflow.DEFAULT)
        results = evidence.review_mirilli(run, manifest)
        cases = {n.split("/rusty_")[1]: r for n, r in results.items()}
        self.assertEqual(len(cases), 9)
        self.assertTrue(all(int(r["exit_code"]) == 1 for r in cases.values()))
        self.assertEqual(cases["df-02"]["diagnostics"][0]["decision"], "DF")
        self.assertEqual(cases["uaf-01"]["diagnostics"][0]["decision"], "OTHER_UB")
        self.assertFalse(cases["uaf-01"]["predictions"]["UAF"])
        self.assertTrue(cases["df-01"]["predictions"]["AM"])
        self.assertEqual(sum(r["predictions"]["ML"] for r in cases.values()), 2)
        local = Path.home() / "Scaricati/2026-03-10_usenix_artefact_eval"
        if not local.is_dir():
            self.skipTest("local verified source tree unavailable")
        with TemporaryDirectory() as d:
            root = Path(d)
            args = workflow.configuration(config, workflow.DEFAULT)
            old = v1.stage_sources(args, root, self.candidates, v1.sources_for(args))
            old.update(v2.stage(v2.verify(local), root, self.candidates))
            plan = evidence.plan(args, run, manifest, config, old, root)
            self.assertEqual(len(plan["native"]), 19)
            self.assertEqual(len(plan["attempt_native"]), 16)
            self.assertEqual({t: len(ns) for t, ns in plan["attempt_baselines"].items()},
                             {"ffichecker": 18, "rusty": 18, "pincer": 25, "mirilli": 25})
            self.assertIn(v1.C_ROOT, plan["exclusions"])
            args.cargo_homes = dict(args.cargo_homes, benchmark="/other-cargo-home")
            with self.assertRaises(Blocked):
                evidence.plan(args, run, manifest, config, old, root)
