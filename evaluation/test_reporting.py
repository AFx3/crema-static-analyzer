"""Synthetic AE-3 cases. No analyzer, compiler, or container is launched."""
import csv
import json
import os
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch

from artifact import main
from evaluation.run_io import TIMING_PROTOCOL
from evaluation.cqpl_run import analysis_timing
from evaluation.baselines_run import evaluated_cells, paired_times, ffi_adapter, baseline_attempt
from evaluation.run_io import ROOT, frozen_blob
from evaluation.cqpl_run import authored_lines, pilot_targets
from evaluation.reporting import cell, compare_queries, metrics
from evaluation.run_io import save, seal


class ReportingTests(unittest.TestCase):
    def test_ffichecker_root_and_preparation_failure(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp)
            package = root / "package"
            scripts = package / "scripts"
            scripts.mkdir(parents=True)
            (scripts / "run_rq3_v5.py").write_bytes(
                frozen_blob("cqpl/artifact/rq3/scripts/run_rq3_v5.py"))
            for inherited in (None, "/incorrect/root"):
                with self.subTest(inherited=inherited):
                    inherited_env = {} if inherited is None else {"ROOT": inherited}
                    with patch.dict(os.environ, inherited_env, clear=True), \
                         patch("evaluation.baselines_run.image", return_value="image"):
                        out = root / ("missing" if inherited is None else "incorrect")
                        out.mkdir()
                        _, env = ffi_adapter(package, out, [])
                        self.assertEqual(dict(os.environ, **env)["ROOT"], str(ROOT))
                        self.assertIn('Path(os.environ["ROOT"])', (out / "adapter.py").read_text())

            target = "a-code_c_ffi/example"
            frozen = package / "published_run/cases" / target / "input"
            frozen.mkdir(parents=True)
            (frozen / "expected").write_text("expected")
            out = root / "normalization"
            def fake_command(argv, directory, label, cwd, env, timeout):
                case = directory / "runs/one/cases" / target
                (case / "input").mkdir(parents=True)
                (case / "input/partial").write_text("partial")
                (directory / "runs/one/results.tsv").write_text(
                    "test_name\tstatus\tadaptations\n" + target + "\tRUNNER_FAILURE\t\n")
                return {"status": "OK"}
            with patch("evaluation.baselines_run.image", return_value="image"), \
                 patch("evaluation.baselines_run.command", side_effect=fake_command):
                records, _ = baseline_attempt("ffichecker", package, out, root, [target], None)
            self.assertEqual(records[target]["status"], "PREPARATION_FAILURE")
            def completed_adaptation(*args):
                result = fake_command(*args)
                (args[1] / "runs/one/cases" / target / "ae3-adaptation-complete").touch()
                return result
            with patch("evaluation.baselines_run.image", return_value="image"), \
                 patch("evaluation.baselines_run.command", side_effect=completed_adaptation):
                records, _ = baseline_attempt("ffichecker", package, root / "drift", root, [target], None)
            self.assertEqual(records[target]["status"], "ADAPTATION_DRIFT")

    def test_undefined_metrics_and_exclusion(self):
        self.assertEqual(metrics([None, "TN"]), (0, 0, 1, 0, None, None, 100, None))
        old = cell("a-code_c_ffi/example", "UAF/AM", True, True, False, True, "COMPLETED")
        cqpl = [{"target_id": old["target_id"], "property": prop, "ground_truth": truth,
                 "operational_detection": prediction, "execution_status": "OK"}
                for prop, truth, prediction in (("UAF", True, False), ("AM", False, True))]
        raw = {old["target_id"]: {"status": "COMPLETED", "predictions": {"UAF/AM": False}}}
        observed, = evaluated_cells("ffichecker", [old], raw, cqpl, 1)
        self.assertEqual((observed["cqpl_classification"], observed["baseline_classification"]), ("TP", "FN"))
        cqpl[1]["execution_status"] = "TIMEOUT"
        failed, = evaluated_cells("ffichecker", [old], raw, cqpl, 1)
        self.assertFalse(failed["paired"])
        self.assertIsNone(failed["cqpl_classification"])
        self.assertIsNone(failed["baseline_classification"])

    def test_paired_timing_uses_only_required_queries_and_all_repetitions(self):
        sample = cell("project", "DF", True, True, True, True, "COMPLETED")
        cells = [dict(sample, repetition=n, frozen_paired=True) for n in (1, 2, 3)]
        observations = [dict(row, primary=True, execution_status="OK", elapsed_ns=n)
                        for n, row in enumerate(cells, 1)]
        observations += [dict(row, property="ML", elapsed_ns=1000) for row in observations.copy()]
        timing = [{"target_id": "project", "repetition": n, "primary_complete": True,
                   "timing_protocol": TIMING_PROTOCOL, "producer": {"elapsed_ns": 10, "status": "OK"}} for n in (1, 2, 3)]
        baseline = [{"project": {"elapsed_ns": n}} for n in (19, 12, 14)]
        group, = paired_times(cells, observations, timing, baseline, 3, {"DF"})
        self.assertEqual((group["cqpl_ns"], group["baseline_ns"]), (12, 14))
        cells[-1]["paired"] = False
        self.assertEqual(paired_times(cells, observations, timing, baseline, 3, {"DF"}), [])

    def test_subprocess_totals_exclude_preparation_and_retain_timeout(self):
        rows = [{"primary": True, "execution_status": "OK", "elapsed_ns": 30},
                {"primary": False, "execution_status": "TIMEOUT", "elapsed_ns": 60}]
        attempt = analysis_timing("target", 1, {"status": "OK", "elapsed_ns": 10}, rows, 500)
        self.assertEqual(attempt["primary_elapsed_ns"], 40)
        self.assertEqual(attempt["complete_elapsed_ns"], 100)
        self.assertTrue(attempt["primary_complete"])
        self.assertFalse(attempt["complete"])
        self.assertEqual(attempt["timing_protocol"], TIMING_PROTOCOL)

    def test_diff_does_not_merge_logical_and_model_changes(self):
        old = {"target_id": "example", "query_id": "ML", "execution_status": "OK", "ground_truth": False,
               "operational_detection": False, "classification": "TN", "result": "unk",
               "subresult": "unk_unoriented", "direction": "none", "strength": "unresolved",
               "finding_count": 0, "query_sha256": "q", "artifact_sha256": "model-1"}
        new = dict(old, repetition=1, artifact_sha256="model-2", result="ff", subresult="ff")
        comparison = compare_queries([new], [old])
        self.assertEqual(set(comparison["query_differences"][0]["fields"]), {"result", "subresult"})
        self.assertEqual(len(comparison["model_digest_differences"]), 1)

    def test_pilot_and_authored_line_counts(self):
        names = ["a", "b", "c", "d"]
        self.assertEqual(pilot_targets(names, 2), pilot_targets(reversed(names), 2))
        self.assertEqual(authored_lines('// comment\n/* outer\n/* inner */\n*/\nlet x = r#"// text"#;\n', True), 1)
        self.assertEqual(authored_lines('/* comment */\n#define X "/*"\nint x; // after\n', False), 2)

    def test_completed_run_formats_and_checksum_rejection(self):
        with tempfile.TemporaryDirectory() as path:
            root = Path(path)
            source = root / "measurement"
            raw = source / "raw/rq1"
            raw.mkdir(parents=True)
            save(source / "provenance.json", {"status": "completed", "contract_version": 2})
            data = {"queries": [{"primary": True, "repetition": 1, "property": "ML", "classification": "TN",
                                 "target_id": "example", "query_id": "ML", "execution_status": "OK", "elapsed_ns": None}],
                    "timings": []}
            save(raw / "records.json", data)
            seal(source)
            args = ["--rq", "rq1", "--report-only", "--from-run", str(source),
                    "--output-root", str(root / "reports")]
            with patch("artifact.command", side_effect=AssertionError("report tried to execute a tool")):
                self.assertEqual(main(args), 0)
                run, = (root / "reports").iterdir()
                tables = run / "tables"
                with (tables / "rq1_metrics.csv").open() as stream:
                    metrics_csv = {r["Metric"]: r for r in csv.DictReader(stream)}
                self.assertEqual(metrics_csv["Precision"]["ML"], "")
                self.assertEqual(metrics_csv["TN"]["ML"], "1")
                self.assertIn("—", (tables / "rq1_metrics.md").read_text())
                self.assertIn("--", (tables / "rq1_metrics.tex").read_text())
                self.assertIn(r"\label{tab:rq1_per_query}", (tables / "rq1_paper_exact.tex").read_text())
                data["queries"][0]["classification"] = "FN"
                save(raw / "records.json", data)
                seal(source)
                self.assertEqual(main(args), 0)
                rerender = sorted((root / "reports").iterdir())[-1] / "tables/rq1_paper_exact.tex"
                self.assertIn("FN & -- & 1", rerender.read_text())
                self.assertNotIn("always", rerender.read_text())
                self.assertIn("ae-3-runner-v1", (tables / "rq1_timing_summary.csv").read_text())
                self.assertEqual(json.loads((run / "provenance.json").read_text())["mode"], "report-from-run")
                save(raw / "records.json", {"queries": []})
                self.assertEqual(main(args), 2)
                self.assertEqual(len(list((root / "reports").iterdir())), 3)


if __name__ == "__main__":
    unittest.main()
