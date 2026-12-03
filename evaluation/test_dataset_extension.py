"""Static preparation and synthetic result tests. No analyzers or Docker run."""
import contextlib
import io
import tempfile
import unittest
from collections import Counter
from pathlib import Path
from types import SimpleNamespace
from unittest.mock import patch

import artifact
from evaluation import baselines_run as baseline, cqpl_run, dataset_extension as dataset, reporting
from evaluation.run_io import Blocked, load, rows, save, seal, sha


class ExtensionTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.manifest, cls.new, cls.targets, cls.truth, _ = dataset.metadata()
        cls.schema = load(reporting.SCHEMA)
        cls.target = "a-code_c_ffi/rusty_df-01"

    def test_inventory_and_oracle(self):
        old = cqpl_run.ORACLE.read_bytes()
        new = (dataset.DIRECTORY / "ORACLE_195_CANDIDATE.csv").read_bytes()
        self.assertTrue(new.startswith(old))
        self.assertEqual(sha(cqpl_run.ORACLE), dataset.ORACLE_SHA)
        self.assertEqual((len(self.manifest), len(self.new), len(set(self.targets)), len(self.truth)),
                         (31, 20, 195, 780))
        self.assertEqual(sum(self.truth.values()), 175)
        self.assertEqual(Counter(p for (_, p), v in self.truth.items() if v),
                         {"ML": 41, "DF": 42, "UAF": 54, "ALLOC_MISMATCH": 38})
        self.assertEqual(Counter(n.split("/")[0] for n in self.targets),
                         {"a-code_full_rust": 61, "a-code_c_ffi": 30,
                          "a-code_c_to_rust_alloc": 19, "a-code_c_ffi_bodyless_gate": 85})
        draft = rows(dataset.DIRECTORY / "ORACLE_EXTENSION_DRAFT.csv", ",")
        approved = rows(dataset.DIRECTORY / "APPROVED_ANNOTATIONS.csv", ",")
        self.assertEqual(approved, [dict(r, review_status="RESEARCHER_APPROVED") for r in draft])
        self.assertEqual({r["test_name"] for r in approved}, set(self.new))
        for row in self.manifest:
            if row["inclusion_status"] != "CANDIDATE":
                self.assertNotIn(row["target_id"], self.targets)
        self.assertNotIn(dataset.C_ROOT, self.targets)

    def test_historical_and_prospective_cohorts(self):
        self.assertEqual(len(reporting.frozen_rq1()), 875)
        self.assertFalse(any(r["target_id"] == self.target for r in reporting.frozen_baseline("rusty")))
        refs = dataset.baseline_references(self.targets, self.truth, self.schema, dataset.TOOLS)
        self.assertEqual({tool: len(ref) for tool, ref in refs.items()},
                         {"ffichecker": 402, "rusty": 536, "pincer": 390, "mirilli": 780})
        args = SimpleNamespace(pilot=None, rq3_project=None, rq3_all_projects=False)
        _, plan, _, _ = artifact.execution_plan(("rq2",), refs, self.targets, {}, args)
        self.assertTrue(all(set(self.new) <= set(names) for names in plan.values()))

    def test_predictions_and_classification(self):
        refs = dataset.baseline_references([self.target], self.truth, self.schema, ("ffichecker",))["ffichecker"]
        results = [{"target_id": self.target, "primary": q != "DF_FULL", "query_id": q,
                    "operational_detection": v, "execution_status": "OK", "repetition": 1}
                   for q, v in (("ML", False), ("DF_NORMAL", False), ("DF_FULL", True),
                                ("UAF", False), ("ALLOC_MISMATCH", True))]
        reporting.annotate_rq1(results, self.truth)
        self.assertIsNone(results[2]["classification"])
        self.assertEqual(results[1]["classification"], "FN")
        native = [r for r in results if r["primary"]]
        tool = {self.target: {"status": "COMPLETED", "predictions": {"ML": False, "DF": False, "UAF/AM": True}}}
        cells = baseline.evaluated_cells("ffichecker", refs, tool, native, 1, prospective=True)
        keyed = {r["property"]: r for r in cells}
        self.assertEqual(keyed["DF"]["baseline_classification"], "FN")
        self.assertEqual(keyed["UAF/AM"]["cqpl_classification"], "TP")
        # A true AM is insufficient if UAF is unavailable under the historical union rule.
        native[2].update(execution_status="UNSUPPORTED", operational_detection=None)
        cells = baseline.evaluated_cells("ffichecker", refs, tool, native, 1, prospective=True)
        self.assertIsNone(next(r for r in cells if r["property"] == "UAF/AM")["cqpl_classification"])
        absent = baseline.evaluated_cells("ffichecker", refs, {}, native, 1, prospective=True)
        self.assertEqual(len(absent), len(refs))
        self.assertTrue(all(not r["paired"] and r["baseline_classification"] is None for r in absent))
        self.assertIsNone(reporting.metrics(["FN", None])[4])

    def test_extended_reports_from_synthetic_records(self):
        native = [{"target_id": self.target, "query_id": q, "primary": q != "DF_FULL", "repetition": 1,
                   "operational_detection": False if q == "DF_NORMAL" else None,
                   "execution_status": "OK" if q == "DF_NORMAL" else "UNSUPPORTED", "elapsed_ns": None}
                  for q in cqpl_run.QUERIES]
        reporting.annotate_rq1(native, self.truth)
        refs = dataset.baseline_references([self.target], self.truth, self.schema, ("pincer",))
        cells = baseline.evaluated_cells("pincer", refs["pincer"], {}, native, 1, prospective=True)
        origins = {self.target: "RUSTY"}
        with tempfile.TemporaryDirectory() as temp:
            path = Path(temp)
            reporting.render(path, {"rq1": {"queries": native, "timings": [], "origins": origins},
                                    "rq2": {"baselines": {"pincer": cells}, "origins": origins}})
            self.assertEqual(load(path / "rq1_global_micro.json")["rows"][0][4], 1)
            self.assertEqual(load(path / "rq1_coverage.json")["rows"][-1], ["Total", 4, 1])
            self.assertEqual(load(path / "rq2_dataset_coverage.json")["rows"][0][-2:], [1, 0])
            self.assertFalse(list(path.glob("rq2_rusty_external_*")))

    def test_frozen_gate_and_compatibility_available(self):
        with tempfile.TemporaryDirectory() as temp, contextlib.redirect_stderr(io.StringIO()):
            with patch("artifact.preflight") as preflight:
                result = artifact.main(["--rq", "rq1", "--dataset", dataset.EXTENSION,
                                        "--work-root", temp, "--cargo-home", temp])
            preflight.assert_not_called()
            self.assertEqual(result, 2)
            args = artifact.arguments(["--rq", "all", "--dataset", dataset.EXTENSION, "--compatibility",
                                       "--work-root", temp, "--cargo-home", temp])
            self.assertEqual(set(dataset.active_targets(args)), set(self.new))
            self.assertEqual(artifact.selected_baselines(args, ("rq1", "rq2")), dataset.TOOLS)

    def test_receipt_identity_and_freeze_scope(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp)
            args = SimpleNamespace(dataset=dataset.EXTENSION, dataset_freeze=None, compatibility=True)
            identity = dataset.fingerprint(args)
            with self.assertRaises(Blocked):
                dataset.require_identity(identity, {})
            with self.assertRaises(Blocked):
                dataset.require_identity({"id": dataset.HISTORICAL}, {"dataset": identity})
            save(root / "provenance.json", {"mode": "compatibility", "status": "completed", "dataset": identity})
            (root / "raw").mkdir()
            save(root / "raw/compatibility.json", {
                "native": {n: {"status": "COMPATIBLE"} for n in self.new},
                "baselines": {t: {n: {"status": "OK"} for n in self.new} for t in dataset.TOOLS},
            })
            seal(root)
            freeze = root / "approved.json"
            data = {"dataset": dataset.EXTENSION, "protocol": dataset.PROTOCOL,
                    "approved_by": "synthetic tester", "eligibility_policy": "prospective-observed-v1",
                    "candidate_sha256": identity["candidate_sha256"],
                    "compatibility_run": temp, "compatibility_manifest_sha256": sha(root / "SHA256SUMS"),
                    "decisions": {n: {"status": "ADMITTED", "reason": "synthetic"} for n in self.new}}
            args.compatibility = False
            args.dataset_freeze = freeze
            save(freeze, data)
            self.assertEqual(len(dataset.active_targets(args)), 195)
            data["decisions"][dataset.C_ROOT] = {"status": "ADMITTED", "reason": "synthetic"}
            save(freeze, data)
            with self.assertRaises(Blocked):
                dataset.active_targets(args)

    def test_prepared_receipt_scope_and_sealed_report_only(self):
        with tempfile.TemporaryDirectory() as temp, contextlib.redirect_stderr(io.StringIO()):
            root = Path(temp)
            preparation = root / "prep"
            preparation.mkdir()
            identity = dataset.fingerprint(SimpleNamespace(dataset=dataset.EXTENSION, dataset_freeze=None))
            save(preparation / "provenance.json", {"mode": "prepare", "status": "completed",
                 "dataset": identity, "compatibility_preparation": True,
                 "questions": ["rq1", "rq2"], "baselines": list(dataset.TOOLS)})
            save(preparation / "prepared.json", {"blockers": [], "reuse_argv": ["--cargo-home", temp]})
            seal(preparation)
            common = ["--work-root", temp, "--prepared", str(preparation / "prepared.json")]
            with self.assertRaises(SystemExit):
                artifact.arguments(["--rq", "rq1", *common])
            args = artifact.arguments(["--rq", "all", "--dataset", dataset.EXTENSION, "--compatibility", *common])
            self.assertEqual(args.cargo_homes["benchmark"], temp)
            self.assertEqual(dataset.fingerprint(args), identity)
            measurement = root / "measurement"
            (measurement / "raw/rq2").mkdir(parents=True)
            frozen_identity = dict(identity, freeze_sha256="synthetic-freeze")
            save(measurement / "provenance.json", {"status": "incomplete", "mode": "execute",
                 "contract_version": 2, "dataset": frozen_identity})
            save(measurement / "raw/rq2/records.json", {"dataset": frozen_identity, "baselines": {}})
            seal(measurement)
            args = SimpleNamespace(from_run=measurement, dataset=dataset.EXTENSION, baseline=None)
            with patch("artifact.dataset.fingerprint", return_value=frozen_identity):
                tables = artifact.read_completed(args, ("rq2",), ())
            self.assertEqual(tables["rq2"]["dataset"], frozen_identity)
            args.dataset = dataset.HISTORICAL
            with self.assertRaises(Blocked):
                artifact.read_completed(args, ("rq2",), ())

    def test_adapter_source_routes_compile(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp)
            for tool in dataset.TOOLS:
                with self.subTest(tool=tool):
                    work = root / tool
                    out = work / "out"
                    out.mkdir(parents=True)
                    new = [self.target]
                    if tool != "mirilli":
                        package = baseline.historical_package(tool, work)
                    if tool == "ffichecker":
                        baseline.ffi_adapter(package, out, new, new)
                    elif tool == "rusty":
                        baseline.rusty_adapter(package, out, new, root / "registry.tar", new)
                    elif tool == "pincer":
                        baseline.pincer_adapter(package, out, work, new, None, new)
                    else:
                        cache = root / "mirilli-cache"
                        cache.mkdir()
                        baseline.mirilli_adapter(out, work, new, cache, new)
                    scripts = list(out.glob("*.py"))
                    for script in scripts:
                        compile(script.read_bytes(), str(script), "exec")
                    self.assertTrue(any("AE3_NEW_SOURCE_ROOT" in p.read_text() for p in scripts))
