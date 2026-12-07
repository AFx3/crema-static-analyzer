"""Small qualification-gate checks (no tools, images, or workstation evidence)."""

import os
import unittest
from pathlib import Path
from tempfile import TemporaryDirectory
from types import SimpleNamespace
from unittest.mock import patch

import artifact
from evaluation import dataset_extension as v1, safeffi_inputs as v2, safeffi_qualification as q
from evaluation import crema_trait_validation as trait, reporting, safeffi_workflow as workflow
from evaluation.run_io import Blocked, load, save, seal, sha


class QualifiedExtensionTests(unittest.TestCase):
    def test_regression_launcher_plans_full_rq1_without_baselines(self):
        opts = ["--dataset", v2.ID, "--regression-measurement", "--prefix", "/new/install",
                "--dataset-freeze", "/freeze.json", "--work-root", "/work", "--preflight"]
        with (patch.object(artifact.workspace, "read", return_value={"environment": {}}),
              patch.object(artifact.workspace, "apply_environment")):
            rq1 = artifact.arguments([*opts, "--rq", "rq1"])
            combined = artifact.arguments([*opts, "--rq", "rq1-rq2"])
        questions = artifact.selected_questions(rq1)
        self.assertEqual(questions, ("rq1",))
        self.assertEqual(artifact.selected_baselines(rq1, questions), ())
        names = v2.metadata()[2]
        native, baselines, shared, rq3 = artifact.execution_plan(questions, {}, names, {}, rq1)
        self.assertEqual((len(native), set(shared), baselines, rq3), (210, set(names), {}, []))
        questions = artifact.selected_questions(combined)
        self.assertEqual(questions, ("rq1", "rq2"))
        self.assertEqual(artifact.selected_baselines(combined, questions), v1.TOOLS)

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

    def test_regression_configuration_preserves_the_explicit_prefix(self):
        old, new = Path("/historical/install"), Path("/regression/install")
        dependencies = dict.fromkeys(("rusty_upstream", "ffichecker_upstream", "rusty_cache",
                                      "pincer_cache", "mirilli_cache"))
        with (patch.object(workflow.evidence, "prior", return_value=(None, None, {})),
              patch.object(workflow, "configuration", return_value=SimpleNamespace(**dependencies)),
              patch.object(q, "installation", return_value=(old, {})) as installed,
              patch.dict(os.environ, {"RUSTUP_HOME": "/toolchains/rustup"})):
            args = SimpleNamespace(prefix=new, work_root=Path("/work"), v2_session=Path("/session"),
                                   regression_measurement=False, **dependencies)
            with self.assertRaisesRegex(Blocked, "differs from the qualified installation"):
                workflow.configure_measurement(args)
            args.prefix = None
            workflow.configure_measurement(args)
            self.assertEqual(args.prefix, old)
            args.regression_measurement, args.prefix = True, new
            workflow.configure_measurement(args)
            self.assertEqual(args.prefix, new)
            installed.assert_called_with(args.work_root, historical=True)

    def test_regression_still_requires_the_sealed_native_qualification(self):
        with TemporaryDirectory() as tmp:
            root = Path(tmp)
            data = {"qualified_lineage": {"work": str(root), "session": str(root / "session"),
                                          "inputs": {"qualification": {"path": str(root / "native")}}}}
            prepared = (None, None, None, None, None, {}, None, None)
            with (patch.object(workflow, "qualified_context", return_value=prepared),
                  self.assertRaisesRegex(Blocked, "missing SHA256SUMS")):
                v2.validate_lineage(data, historical=True)

    def test_regression_binds_historical_and_current_installations_separately(self):
        with TemporaryDirectory() as tmp:
            work = Path(tmp)
            old, new = work / "assessment-restored-v1/install", work / "regression/install"
            source = "crema/src/identity.rs"
            receipt = "share/cqpl/configuration.txt"
            paths = trait.INSTALLATION_FILES | {"bin/crema", "share/cqpl/runtime.sh", "share/cqpl/toolchain.env"}
            files = {}
            for prefix, version in ((old, "historical"), (new, "changed")):
                src = work / version / source
                src.parent.mkdir(parents=True)
                src.write_text(version)
                for name in paths:
                    path = prefix / name
                    path.parent.mkdir(parents=True, exist_ok=True)
                    path.write_text(f"{sha(src)}  {source}\n" if name == receipt else
                                    version if name == "libexec/crema" else name)
                files[prefix] = {name: sha(prefix / name) for name in paths}
                seal(prefix)
                (prefix / "SHA256SUMS").rename(prefix / "share/cqpl/SHA256SUMS")

            old_seal = sha(old / "share/cqpl/SHA256SUMS")
            native = {"installation": {"prefix": str(old), "prefix_manifest_sha256": old_seal,
                                       "crema_sha256": files[old]["libexec/crema"],
                                       "checker_sha256": files[old]["bin/cqpl_checker"]},
                      "approval": {"sha256": "approval"}, "inputs": {"input_manifest_sha256": "frozen"}}
            qualification_ref = {"path": "/sealed/native", "manifest_sha256": "qualification"}
            freeze = work / "freeze.json"
            save(freeze, {"decisions": {"target": "ADMITTED"}})
            args = SimpleNamespace(work_root=work, prefix=new, dataset=v2.ID, dataset_freeze=freeze)
            reference = work / workflow.REGRESSION_REFERENCE
            reference.mkdir(parents=True)
            (reference / "dataset-freeze.json").write_bytes(freeze.read_bytes())
            save(reference / "preflight.json", {"inputs": {"installation": {
                "prefix": str(old), "verified_files": files[old]}}})
            save(reference / "provenance.json", {
                "mode": "execute", "status": "completed", "questions": ["rq1", "rq2"],
                "baselines": list(v1.TOOLS), "configuration": {"pilot": None},
                "input_manifest_sha256": "frozen", "dataset": v1.fingerprint(args),
                "extension_v2_prepared": {"qualification": qualification_ref, "approval": native["approval"]}})
            seal(reference)

            def checkpoint(*argv):
                return b"historical" if argv[0] == "show" else source.encode() + b"\0"

            def bind():
                return workflow.regression_installations(args, native, qualification_ref)

            with (patch.object(trait, "ROOT", work / "changed"),
                  patch.object(trait, "git", side_effect=checkpoint),
                  patch.object(q, "git", side_effect=checkpoint),
                  patch.object(q, "INSTALLATION_SHA", old_seal),
                  patch.object(workflow, "REGRESSION_REFERENCE_SHA", sha(reference / "SHA256SUMS"))):
                self.assertEqual(q.installation(work, historical=True), (old, {
                    k: v for k, v in native["installation"].items() if k != "prefix"}))
                with self.assertRaisesRegex(Blocked, "installed analysis source differs"):
                    q.installation(work)
                record = bind()
                self.assertEqual(record["historical_installation"]["prefix"], str(old))
                self.assertEqual(record["execution_installation"]["prefix"], str(new))
                self.assertEqual(record["execution_installation"]["crema_sha256"], files[new]["libexec/crema"])
                self.assertEqual(record["execution_installation"]["analyzer_source_sha256"],
                                 {source: sha(work / "changed" / source)})
                with self.assertRaisesRegex(Blocked, "qualification and inputs"):
                    workflow.regression_installations(
                        args, {**native, "inputs": {"input_manifest_sha256": "changed"}},
                        qualification_ref)

                src = work / "changed" / source
                original = src.read_bytes()
                src.write_text("changed after installation")
                with self.assertRaisesRegex(Blocked, "installed analysis source differs"):
                    bind()
                src.write_bytes(original)
                (new / "libexec/crema").write_text("unsealed replacement")
                with self.assertRaisesRegex(Blocked, "checksum mismatch"):
                    bind()
                (old / "libexec/crema").write_text("corrupted historical binary")
                with self.assertRaisesRegex(Blocked, "checksum mismatch"):
                    q.installation(work, historical=True)
                save(freeze, {"decisions": {"target": "TECHNICALLY_EXCLUDED"}})
                with self.assertRaisesRegex(Blocked, "original frozen membership"):
                    bind()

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
