"""Synthetic validation of receipt, workspace and eligibility boundaries."""
import contextlib
import io
import json
import os
import tempfile
import unittest
from pathlib import Path

from artifact import arguments, main
from evaluation.baselines_run import evaluated_cells
from evaluation.reporting import SCHEMA, cell, rq2_tables
from evaluation.run_io import ROOT, save, seal

from evaluation.testing import IsolatedWorkspace


class FinalValidationTests(IsolatedWorkspace, unittest.TestCase):
    def receipt(self, root, questions=None, baselines=None, blockers=None, args=None):
        root.mkdir(parents=True, exist_ok=True)
        save(root / 'prepared.json', {'blockers': blockers or [], 'reuse_argv': args or []})
        save(root / 'provenance.json', {'mode': 'prepare', 'status': 'completed',
                                      'questions': questions or ['rq2'],
                                      'baselines': baselines or ['rusty']})
        seal(root)
        return root / 'prepared.json'

    def test_receipt_guards(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp) / 'directory with spaces'
            cache = root / 'cache with spaces'
            receipt = self.receipt(root, args=['--rusty-cache', str(cache)])
            original = receipt.read_bytes()
            selected = ['--rq', 'rq2', '--baseline', 'rusty', '--prepared', str(receipt)]
            self.assertEqual(arguments(selected).rusty_cache, cache)
            self.assertEqual(arguments(selected + ['--rusty-cache', str(cache)]).rusty_cache, cache)
            for argv in (selected + ['--rusty-cache', str(root / 'different')],
                         ['--rq', 'rq3', '--prepared', str(receipt)],
                         ['--rq', 'rq2', '--baseline', 'pincer', '--prepared', str(receipt)],
                         ['--rq', 'rq2', '--prepared', str(root / 'missing')]):
                with self.subTest(argv=argv), contextlib.redirect_stderr(io.StringIO()), self.assertRaises(SystemExit):
                    arguments(argv)
            self.assertEqual(receipt.read_bytes(), original)
            save(receipt, {'blockers': ['blocked'], 'reuse_argv': []})
            seal(root)
            with contextlib.redirect_stderr(io.StringIO()), self.assertRaises(SystemExit):
                arguments(selected)
            receipt.write_text('{')
            seal(root)
            with contextlib.redirect_stderr(io.StringIO()), self.assertRaises(SystemExit):
                arguments(selected)

    def test_workspace_auto_creation_unique_and_evidence_unchanged(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            source = root / 'source'
            (source / 'raw/rq1').mkdir(parents=True)
            save(source / 'provenance.json', {'status': 'completed', 'contract_version': 2})
            save(source / 'raw/rq1/records.json', {'queries': [], 'timings': []})
            seal(source)
            evidence = (source / 'SHA256SUMS').read_bytes()
            work = root / 'work with spaces'
            old = Path.cwd()
            try:
                os.chdir(root)
                argv = ['--rq', 'rq1', '--report-only', '--from-run', str(source),
                        '--work-root', 'work with spaces']
                self.assertEqual(main(argv), 0)
                self.assertEqual(main(argv), 0)
            finally:
                os.chdir(old)
            self.assertEqual(len(list((work / 'results').iterdir())), 2)
            self.assertTrue((work / 'scratch').is_dir())
            self.assertEqual((source / 'SHA256SUMS').read_bytes(), evidence)

    def test_historical_eligibility_gate(self):
        old = cell('a-code_c_ffi/example', 'DF', True, True, False, True, 'COMPLETED')
        q = [{'target_id': old['target_id'], 'property': 'DF', 'ground_truth': True,
              'operational_detection': True, 'execution_status': 'OK'}]
        def evaluate(reference, status, prediction, query=q):
            raw = {old['target_id']: {'status': status, 'predictions': {'DF': prediction}}}
            return evaluated_cells('rusty', [reference], raw, query, 1)[0]['paired']
        self.assertTrue(evaluate(old, 'COMPLETED', True))
        for status in ('TIMEOUT', 'UNSUPPORTED', 'SEMANTIC_REVIEW_REQUIRED'):
            self.assertFalse(evaluate(old, status, None))
        self.assertFalse(evaluate(dict(old, paired=False), 'COMPLETED', True))
        self.assertFalse(evaluate(old, 'COMPLETED', None))
        self.assertFalse(evaluate(old, 'COMPLETED', True,
                                  [dict(q[0], execution_status='TIMEOUT')]))

    def test_legacy_rq3_loc_is_not_propagated(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            source = root / 'source'
            (source / 'raw/rq3').mkdir(parents=True)
            save(source / 'provenance.json', {'status': 'completed', 'contract_version': 2})
            save(source / 'raw/rq3/records.json',
                 {'queries': [], 'timings': [{'loc': {'rust': 12}}], 'loc': {'sample': {'rust': 12}},
                  'reviews': []})
            seal(source)
            original = (source / 'raw/rq3/records.json').read_bytes()
            self.assertEqual(main(['--rq', 'rq3', '--report-only', '--from-run', str(source),
                                   '--work-root', str(root / 'workspace')]), 0)
            run, = (root / 'workspace/results').iterdir()
            data = json.loads((run / 'raw/rq3/records.json').read_text())
            self.assertNotIn('loc', data)
            self.assertNotIn('loc', data['timings'][0])
            self.assertEqual((source / 'raw/rq3/records.json').read_bytes(), original)
            for path in (run / 'tables').iterdir():
                self.assertNotIn('Authored LOC', path.read_text())
                self.assertNotIn('project_size_runtime', path.name)

    def test_mirilli_all_ffi_subtotal_excludes_rust_only(self):
        rust = cell('a-code_full_rust/a', 'DF', True, True, True, True, 'COMPLETED')
        ffi = cell('a-code_c_ffi/b', 'DF', False, False, False, True, 'COMPLETED')
        rows = dict(rq2_tables({'baselines': {'mirilli': [rust, ffi]}, 'paired_times': {}},
                               json.loads(SCHEMA.read_text())))['rq2_mirilli_by_family']
        subtotal = [row for row in rows if row[0] == 'All FFI']
        self.assertEqual(len(subtotal), 2)
        self.assertEqual(subtotal[0][1:8], [1, 1, 'CQPL', 0, 0, 1, 0])


if __name__ == '__main__':
    unittest.main()
