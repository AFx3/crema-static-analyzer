import subprocess
import sys
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch

from evaluation import rcanary
from evaluation.rcanary_runner import interpret
from evaluation.rq1.scripts.protocol import source_tree_sha
from evaluation.run_io import Blocked, ROOT, load, save, seal, sha


class RCanaryTests(unittest.TestCase):
    target = rcanary.FAMILY + "crate"
    cqpl = {
        "target_id": target, "query_id": "ML", "repetition": 1, "primary": True,
        "property": "ML", "query_sha256": rcanary.ML_SHA, "ground_truth": True,
        "execution_status": "OK", "operational_detection": True,
        "result": "tt", "subresult": "tt", "finding_count": 1,
    }
    subjects = {target: {"expected_ml": 1}}

    def test_select_ml(self):
        other = dict(self.cqpl, query_id="DF_FULL")
        ffi = dict(self.cqpl, target_id="a-code_c_ffi/fixture")
        self.assertEqual(rcanary.select_ml([other, ffi, self.cqpl], self.subjects), {self.target: self.cqpl})
        for rows in ([other], [dict(self.cqpl, query_sha256="wrong")], [dict(self.cqpl, ground_truth=False)]):
            with self.assertRaises(Blocked):
                rcanary.select_ml(rows, self.subjects)
        with self.assertRaisesRegex(ValueError, "duplicate"):
            rcanary.select_ml([self.cqpl, self.cqpl], self.subjects)

    def test_binding_and_manifest(self):
        with tempfile.TemporaryDirectory() as temp:
            path = Path(temp)
            save(path / "dataset-freeze.json", {"dataset": rcanary.DATASET})
            save(path / "provenance.json", dict(status="completed", git_revision="revision",
                                               git_status_porcelain=[], configuration={"dataset": rcanary.DATASET}))
            save(path / "preflight.json", {"inputs": {"installation": {"verified_files": {
                "libexec/crema": rcanary.CREMA_SHA, "bin/cqpl_checker": rcanary.CHECKER_SHA}}}})
            (path / "raw/rq1").mkdir(parents=True)
            save(path / "raw/rq1/records.json", {"queries": [self.cqpl]})
            seal(path)
            digest = sha(path / "SHA256SUMS")
            with patch.object(rcanary, "DATASET_SHA", sha(path / "dataset-freeze.json")):
                self.assertEqual(rcanary.bind(path, digest, "revision", self.subjects), {self.target: self.cqpl})
                with self.assertRaisesRegex(Blocked, "campaign provenance"):
                    rcanary.bind(path, digest, "incorrect", self.subjects)
                with self.assertRaisesRegex(Blocked, "manifest digest"):
                    rcanary.bind(path, "incorrect", "revision", self.subjects)
            with self.assertRaisesRegex(Blocked, "dataset"):
                rcanary.bind(path, digest, "revision", self.subjects)
            (path / "dataset-freeze.json").write_text("modified")
            with self.assertRaisesRegex(Blocked, "checksum"):
                rcanary.bind(path, digest, "revision", self.subjects)

    @patch.object(rcanary.subprocess, "check_output")
    def test_image(self, inspect):
        inspect.return_value = f"{rcanary.IMAGE} linux/amd64\n"
        self.assertEqual(rcanary.verify_image("reviewer-tag"), rcanary.IMAGE)
        inspect.assert_called_once_with(
            ["docker", "image", "inspect", "--format", "{{.Id}} {{.Os}}/{{.Architecture}}", "reviewer-tag"], text=True)
        for actual in ("sha256:wrong linux/amd64", f"{rcanary.IMAGE} linux/arm64"):
            inspect.return_value = actual
            with self.assertRaises(Blocked):
                rcanary.verify_image("reviewer-tag")

    def test_published_registration(self):
        registration = ROOT / "baselines/rcanary"
        manifest_path = registration / "DOCKERHUB_MANIFEST.json"
        publication = load(registration / "PUBLICATION.json")
        reference = rcanary.baselines_run.image("rcanary")
        self.assertEqual(reference, f"andreafranceschi/rcanary@sha256:{sha(manifest_path)}")
        self.assertEqual(reference, publication["registry_reference"])
        self.assertEqual(load(manifest_path)["config"]["digest"], rcanary.IMAGE)
        self.assertEqual((registration / "DOCKER_IMAGE_ID.txt").read_text().strip(), rcanary.IMAGE)
        self.assertEqual(publication["measured_config_digest"], rcanary.IMAGE)

    def test_preflight_uses_default_or_explicit_reference(self):
        args = ["preflight", "--cohort", "cohort.json", "--preflight", "inputs", "--cqpl-run", "run",
                "--cqpl-manifest-sha256", "digest", "--scientific-revision", "revision"]
        published = rcanary.baselines_run.image("rcanary")
        for flags, reference in (([], published),
                                 (["--image", "cqpl-rcanary:smt-ab40b813"], "cqpl-rcanary:smt-ab40b813")):
            with self.subTest(reference=reference), patch.object(rcanary, "cohort"), \
                    patch.object(rcanary, "check_inputs", return_value=[]), patch.object(rcanary, "bind"), \
                    patch.object(rcanary, "sha"), patch.object(rcanary, "verify_image") as verify_image:
                self.assertEqual(rcanary.main([*args, *flags]), 0)
                verify_image.assert_called_once_with(reference)

    def test_relocated_subject_and_drift(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp) / "reviewer"
            path = root / "subjects/a-code_full_rust__crate"
            path.mkdir(parents=True)
            for name in ("Cargo.toml", "Cargo.lock", "source.rs"):
                (path / name).write_text(name)
            row = {"target_id": self.target, "source": "/obsolete/path", "source_tree_sha256": source_tree_sha(path),
                   "cargo_manifest_sha256": sha(path / "Cargo.toml"), "cargo_lock_sha256": sha(path / "Cargo.lock")}
            self.assertEqual(rcanary.subject_path(root, row), path)
            for name in ("source.rs", "Cargo.lock"):
                (path / name).write_text("modified")
                with self.assertRaisesRegex(ValueError, "drift"):
                    rcanary.subject_path(root, row)
                (path / name).write_text(name)

    def test_diagnostics_and_completion(self):
        target = {"cargo_target": "example-crate", "cargo_target_source": "src/main.rs",
                  "cargo_manifest_sha256": "manifest", "cargo_lock_sha256": "lock"}
        log = ('manifest  Cargo.toml\nlock  Cargo.lock\n'
               'Command is: "/opt/cargo/bin/rap" --crate-name example_crate src/main.rs\n'
               'RAP|INFO|: Start analysis with RAP.\nRAP|TRACE|: analysis done\n'
               '    Finished dev\nmanifest  Cargo.toml\nlock  Cargo.lock\n'
               '=== RCANARY INVOCATION COMPLETED ===\n')
        positive = 'RAP|WARN|: RCanary: Leak Function: Unsat\n'
        cases = [
            (log + positive, 0, False, True, "OK", True),
            (log + "RAP|WARN|: RCanary: LeakItem Candidates:\n", 0, False, True, "OK", False),
            (log + positive, 124, False, True, "TIMEOUT", None),
            (log + positive, 0, True, True, "TIMEOUT", None),
            (log.replace("analysis done", "") + positive, 0, False, True, "INCOMPLETE_ANALYSIS", None),
            (log.replace("COMPLETED", "") + positive, 0, False, True, "INCOMPLETE_INVOCATION", None),
            (log.replace("src/main.rs", "src/lib.rs"), 0, False, True, "TARGET_UNVERIFIED", None),
            (log.replace("lock  Cargo.lock", ""), 0, False, True, "CONTAINER_INPUT_UNVERIFIED", None),
            (log, 0, False, False, "INPUT_DRIFT", None),
        ]
        for text, rc, timeout, intact, status, predicted in cases:
            with self.subTest(status=status, prediction=predicted):
                row, _ = interpret(text, target, rc, timeout, intact)
                self.assertEqual(row["status"], status)
                self.assertIs(row["rcanary_prediction"], predicted)

    def test_report_and_unavailable(self):
        with tempfile.TemporaryDirectory() as temp:
            out = Path(temp)
            other = rcanary.FAMILY + "other"
            subjects = dict(self.subjects, **{other: {"expected_ml": 0}})
            cqpl = {self.target: self.cqpl, other: dict(self.cqpl, operational_detection=False)}
            records = [
                dict(target_id=self.target, expected_ml=1, rcanary_prediction=True, status="OK"),
                dict(target_id=other, expected_ml=0, rcanary_prediction=None, status="TIMEOUT"),
            ]
            rcanary.write_report(out, records, subjects, cqpl)
            self.assertEqual(load(out / "rq2_rcanary_coverage.json")["unavailable"], [other])
            rows = load(out / "rq2_rcanary_by_property.json")["rows"]
            self.assertEqual([r[2:6] for r in rows], [[1, 0, 0, 0]] * 2)
            seal(out)
            rcanary.verify(out, sha(out / "SHA256SUMS"))
            with self.assertRaises(Blocked):
                rcanary.write_report(out, records[:1], subjects, cqpl)

    def test_legacy_and_rcanary_help(self):
        for args, option in (([], "--regression-measurement"), (["rcanary"], "--cohort")):
            usage = subprocess.check_output([sys.executable, str(ROOT / "artifact.py"), *args, "--help"], text=True)
            self.assertIn(option, usage)
