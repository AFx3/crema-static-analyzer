import tempfile
import unittest
from pathlib import Path
from types import SimpleNamespace
from unittest.mock import patch

import artifact
from evaluation import cqpl_run, extension_dependencies as deps
from evaluation import safeffi_inputs as v2, safeffi_locks as locks, safeffi_workflow as workflow
from evaluation.run_io import Blocked, load, save, sha


class SafeFFINativeLockTests(unittest.TestCase):
    def setUp(self):
        temp = tempfile.TemporaryDirectory()
        self.addCleanup(temp.cleanup)
        self.root = Path(temp.name)

    def test_exact_lock_serialization_and_registry_checksums(self):
        original = v2.dependency_lock("safeffi-simple-tests", True)
        revised = locks.serializations(original, "test")
        self.assertIn(b"version = 4\n", revised["native"])
        self.assertIn(b"version = 3\n", revised["rusty"])
        self.assertEqual(revised["native"], revised["pincer"])
        self.assertIn(b'dependencies = [\n "cc",\n]\n', revised["native"])
        lock = self.root / "Cargo.lock"
        lock.write_bytes(original)
        registry = deps.dependencies(lock)["registry"]
        for value in revised.values():
            lock.write_bytes(value)
            self.assertEqual(deps.dependencies(lock)["registry"], registry)
        with self.assertRaisesRegex(Blocked, "unrecognized generated"):
            locks.serializations(original.replace(b'1.0.72', b'1.0.73'), "test")
        with self.assertRaisesRegex(Blocked, "unrecognized generated"):
            locks.serializations(original.replace(b'["cc"]', b'[]'), "test")

    def test_revision_preserves_application_and_existing_upstream_locks(self):
        src = self.root / "packages"
        minimal = "family/safeffi_minimal-working-example"
        sources = {}
        configs = {}
        for name in (locks.SIMPLE, minimal):
            configs[name] = {"cargo_features": [], "packaging_sha256": "original", "expects_c_body": name == minimal}
            sources[name] = {"packages": {}, "original_sha256": {}}
            for role in (*locks.ROLES, "ffichecker", "mirilli"):
                package = src / role / name
                package.mkdir(parents=True)
                lock = package / "Cargo.lock"
                lock.write_bytes(v2.dependency_lock("asan", False) if name == locks.SIMPLE else b"upstream lock")
                (package / "example.rs").write_bytes(b"same application")
                sources[name]["packages"][role] = {"lockfile_sha256": sha(lock)}
                if name == minimal:
                    sources[name]["original_sha256"]["Cargo.lock"] = sha(lock)
        save(src / "safeffi-targets.json", configs)
        save(src / "sources.json", sources)
        (src / "SHA256SUMS").write_text("frozen package seal")
        original = locks.inventory(src)
        dst = self.root / "revised"
        changes = locks.package_revision(src, dst)
        self.assertEqual(set(changes), {locks.SIMPLE})
        self.assertEqual(set(changes[locks.SIMPLE]), {"native", "pincer"})
        self.assertEqual(locks.inventory(src), original)
        self.assertEqual(locks.changed(original, locks.inventory(dst)), sorted([
            "SHA256SUMS", "safeffi-targets.json",
            f"native/{locks.SIMPLE}/Cargo.lock", f"pincer/{locks.SIMPLE}/Cargo.lock",
        ]))
        revised_config = load(dst / "safeffi-targets.json")[locks.SIMPLE]
        self.assertNotEqual(revised_config["packaging_sha256"], "original")

    def test_existing_integrity_guard_rejects_lock_change_and_records_diff(self):
        subject = self.root / "subject"
        subject.mkdir()
        lock = subject / "Cargo.lock"
        lock.write_bytes(v2.dependency_lock("asan", False))
        output = self.root / "result"
        work = self.root / "work"

        def mutate(*args):
            lock.write_bytes(locks.serializations(lock.read_bytes(), locks.SIMPLE)["native"])
            return {"status": "OK", "elapsed_ns": 10, "exit_code": 0}

        with patch.object(cqpl_run, "rq1_prepare", return_value=(subject, ["crema"])), patch.object(
                cqpl_run, "command", side_effect=mutate) as command, patch.object(v2, "config_for", return_value={"example": True}):
            rows, timing = cqpl_run.execute_attempt(locks.SIMPLE, 1, output, work, self.root, 1, staged=self.root)
        command.assert_called_once()
        self.assertEqual(timing["producer"]["status"], "INPUT_CHANGED")
        self.assertEqual({r["execution_status"] for r in rows}, {"PRODUCER_INPUT_CHANGED"})
        receipt = load(output / "source-integrity.json")
        self.assertEqual(receipt["changed"], ["Cargo.lock"])
        self.assertNotEqual(receipt["before"]["Cargo.lock"], receipt["after"]["Cargo.lock"])

    def test_repair_requires_original_example_and_all_five_successes(self):
        queries = {k: "OK" for k in cqpl_run.QUERIES}
        record = {"status": "COMPATIBLE", "queries": queries,
                  "model": {"valid": True, "selected_target": {"kind": "example", "name": "use-after-free"}}}
        self.assertTrue(workflow.simple_repair_complete(record))
        queries["DF_FULL"] = "FAILED"
        self.assertFalse(workflow.simple_repair_complete(record))
        queries["DF_FULL"] = "OK"
        record["model"]["selected_target"]["kind"] = "bin"
        self.assertFalse(workflow.simple_repair_complete(record))

    def test_membership_filters_only_safeffi_baseline_attempts(self):
        retained = "family/ffichecker_retained"
        excluded = "family/safeffi_systematic"
        plan = {"native": {"original": {}}, "attempt_native": [excluded, locks.SIMPLE],
                "attempt_baselines": {"rusty": [retained, excluded], "pincer": [retained, excluded, locks.SIMPLE]},
                "baselines": {"rusty": {"reused": {}}}}
        path = self.root / "decisions.json"
        save(path, {"approved_by": "researcher", "excluded": {excluded: "model export unavailable"}})
        scoped, _ = locks.execution_scope(plan, path, {excluded: {}, locks.SIMPLE: {}})
        self.assertEqual(scoped["attempt_baselines"], {"rusty": [retained], "pincer": [retained, locks.SIMPLE]})
        for key in ("native", "attempt_native", "baselines"):
            self.assertEqual(scoped[key], plan[key])
        save(path, {"approved_by": "researcher", "excluded": {retained: "not SafeFFI"}})
        with self.assertRaises(Blocked):
            locks.execution_scope(plan, path, {excluded: {}, locks.SIMPLE: {}})

    def test_rq1_rq2_share_native_execution_and_skip_rq3(self):
        args = artifact.arguments(["--rq", "rq1-rq2", "--dataset", v2.ID,
                                   "--baseline", "pincer", "--work-root", str(self.root)])
        questions = artifact.selected_questions(args)
        self.assertEqual(questions, ("rq1", "rq2"))
        self.assertEqual(artifact.selected_baselines(args, questions), ("pincer",))
        with patch.object(artifact, "selected_rq3_projects") as r3:
            plan = artifact.execution_plan(questions, {"pincer": [{"target_id": "shared"}, {"target_id": "rq2-only"}]},
                                           ["shared", "rq1-only"], {"rq3-only": {}}, args)
        r3.assert_not_called()
        self.assertEqual(plan, (["shared", "rq1-only"], {"pincer": ["rq2-only", "shared"]},
                                ["rq1-only", "rq2-only", "shared"], []))
        self.assertEqual(artifact.selected_questions(SimpleNamespace(rq="all", compatibility=False)),
                         ("rq1", "rq2", "rq3"))
