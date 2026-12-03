"""Small qualification-gate checks (no tools, images, or workstation evidence)."""

import unittest
from pathlib import Path
from tempfile import TemporaryDirectory
from types import SimpleNamespace
from unittest.mock import patch

import artifact
from evaluation import dataset_extension as v1, safeffi_inputs as v2, safeffi_qualification as q
from evaluation import reporting, safeffi_workflow as workflow
from evaluation.run_io import Blocked, load, save, sha


class QualifiedExtensionTests(unittest.TestCase):
    def test_exact_inventory_historical_oracle_and_scope(self):
        _, _, original, historical_truth, _ = v1.metadata()
        from evaluation import cqpl_run
        from evaluation.rq1.scripts.report_rq1_tables import load_oracle
        frozen = cqpl_run.rq1_targets()
        original_truth = load_oracle(cqpl_run.ORACLE)
        _, candidates, names, truth, _ = v2.metadata()
        self.assertEqual(sha(cqpl_run.ORACLE), v1.ORACLE_SHA)
        self.assertEqual(len(frozen), 175)
        self.assertEqual(len(original), 195)
        self.assertEqual(set(names), set(frozen) | candidates.keys())
        self.assertEqual((len(names), len(set(names)), len(truth), sum(truth.values())), (210, 210, 840, 194))
        self.assertEqual(len(truth) - sum(truth.values()), 646)
        self.assertEqual({k: truth[k] for k in original_truth}, original_truth)
        self.assertTrue(all(historical_truth[k] == truth[k] for k in historical_truth if k[0] != v2.EXCLUDED))
        references = v1.baseline_references(names, truth, load(reporting.SCHEMA), v1.TOOLS)
        self.assertEqual({t: len({r["target_id"] for r in rows}) for t, rows in references.items()},
                         {"ffichecker": 142, "rusty": 142, "pincer": 210, "mirilli": 210})
        self.assertEqual(artifact.selected_questions(SimpleNamespace(dataset=v2.ID, rq="all", compatibility=False)),
                         ("rq1", "rq2"))
        self.assertEqual(artifact.selected_questions(SimpleNamespace(dataset=v1.HISTORICAL, rq="all", compatibility=False)),
                         ("rq1", "rq2", "rq3"))

    def test_approval_tampering_is_rejected_before_use(self):
        with TemporaryDirectory() as tmp:
            work = Path(tmp)
            (work / "approvals").mkdir()
            approval = work / "approvals/safeffi-scientific-approval-v1.json"
            save(approval, {"policy": {"id": "different"}, "status": "APPROVED"})
            with self.assertRaisesRegex(Blocked, "scientific approval digest"):
                q.scientific_approval(work, work, {}, [], {})

    def test_missing_and_mixed_native_receipts(self):
        identity, revision = {"checker_sha256": "qualified"}, {"manifest_sha256": "revised-lock"}
        inputs = {"identity": identity, "lock_revision": revision}
        receipt = {**inputs, "stage": "standalone", "requested_targets": ["one", "two"],
                   "records": {"one": {}, "two": {}}}
        inventory = {"one", "two"}
        q.validate_stage_inventory("standalone", inputs, receipt, inventory, identity, revision)
        for changes in ({"records": {"one": {}}}, {"requested_targets": ["one", "one"]},
                        {"identity": {"checker_sha256": "old"}},
                        {"lock_revision": {"manifest_sha256": "stale-lock"}}):
            with self.subTest(changes=changes), self.assertRaises(Blocked):
                q.validate_stage_inventory("standalone", inputs, dict(receipt, **changes), inventory, identity, revision)
        with TemporaryDirectory() as tmp, self.assertRaisesRegex(Blocked, "missing SHA256SUMS"):
            workflow.verified(Path(tmp) / "native", {"qualification.json"})

    def test_cache_probe_must_cover_every_revised_attempt(self):
        plan = {"attempt_baselines": {"rusty": ["revised", "original"], "pincer": ["unchanged"]}}
        changes = {"revised": {"rusty": {}}}
        receipt = {"revised_locks": {"rusty": [], "pincer": []}}
        with patch.object(workflow, "verify_probe") as probe:
            with self.assertRaisesRegex(Blocked, "revised lock inventory"):
                workflow.verify_qualified_probe(Path("/unused"), receipt, plan, changes, {})
            probe.assert_not_called()

    def test_revised_package_must_bind_original_and_actual_lock(self):
        with TemporaryDirectory() as tmp:
            root = Path(tmp)
            lock = root / "rusty/target/Cargo.lock"
            lock.parent.mkdir(parents=True)
            lock.write_text("revised lock")
            sources = {"target": {"packages": {"rusty": {"sha256": {"Cargo.lock": "approved-original"}}}}}
            changes = {"target": {"rusty": {"before_sha256": "approved-original", "after_sha256": sha(lock)}}}
            self.assertEqual(q.package_files(root, "target", "rusty", sources, changes), {"Cargo.lock": sha(lock)})
            lock.write_text("other lock")
            with self.assertRaisesRegex(Blocked, "effective package bytes"):
                q.package_files(root, "target", "rusty", sources, changes)
