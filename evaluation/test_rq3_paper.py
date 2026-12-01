"""RQ3 publication projection tests; no experiments are run."""
import csv
import contextlib
import io
import json
import os
import tempfile
import unittest
from copy import deepcopy
from decimal import Decimal
from pathlib import Path
from unittest.mock import patch

from artifact import arguments, selected_rq3_projects
from evaluation.cqpl_run import RQ3_INPUTS, analysis_timing
from evaluation.reporting import SCHEMA, frozen_rq3, match_rq3_reviews, render_table, rq3_tables
from evaluation.run_io import ROOT, load, save, seal

from evaluation.testing import IsolatedWorkspace


class RQ3PaperTests(IsolatedWorkspace, unittest.TestCase):
    def setUp(self):
        super().setUp()
        self.schema = load(SCHEMA)
        self.projects = [p['project'] for p in load(RQ3_INPUTS)['projects']]
        self.names = [p['project'] for p in self.schema['rq3_paper_projects']]
        self.queries = self.schema['rq3_query_order']
        self.bundle = {
            'queries': [{'target_id': name, 'query_id': q, 'repetition': 1,
                         'execution_status': 'OK', 'subresult': 'unk_true', 'finding_count': 2}
                        for name in self.projects for q in self.queries],
            'timings': [{'target_id': name, 'complete': True, 'complete_elapsed_ns': 1234567890}
                        for name in self.projects],
            'reviews': [{'target_id': self.names[0], 'query_id': 'LEAK', 'repetition': 1,
                         'finding_index': 0, 'disposition': 'confirmed_issue'},
                        {'target_id': self.names[0], 'query_id': 'LEAK', 'repetition': 1,
                         'finding_index': 1, 'disposition': 'false_alarm'}],
        }

    def table(self, bundle=None):
        return dict(rq3_tables(bundle or self.bundle, self.schema))

    def test_selection_and_default(self):
        self.assertEqual(len(self.projects), 9)
        self.assertEqual(selected_rq3_projects(self.projects, None, None), self.names)
        self.assertEqual(selected_rq3_projects(self.projects, None, None, True), self.projects)
        self.assertEqual(selected_rq3_projects(self.projects, self.names, None), self.names)
        self.assertEqual(len(selected_rq3_projects(self.projects, None, 3)), 3)
        args = arguments(['--rq', 'rq3', *sum((['--rq3-project', n] for n in self.names), [])])
        self.assertEqual(args.rq3_project, self.names)
        for extra in (['--rq3-project', 'absent'], ['--rq3-project', 'rusant', '--rq3-project', 'rusant'],
                      ['--rq3-project', 'rusant', '--pilot', '1']):
            with self.subTest(extra=extra), contextlib.redirect_stderr(io.StringIO()), self.assertRaises(SystemExit):
                arguments(['--rq', 'rq3', *extra])

    def test_order_dynamic_values_and_missing(self):
        tables = self.table()
        result = tables['rq3_realworld']
        self.assertEqual(len(tables['rq3_query_outcomes']), 45)
        self.assertEqual(len(result), 35)
        self.assertEqual([r[0] for r in result[::5]], self.names)
        self.assertEqual([r[2] for r in result[:5]], [self.schema['rq3_paper_queries'][q] for q in self.queries])
        self.assertEqual(result[0][1:], [Decimal('1.23'), 'Memory leak', 'unk_true', 2, 1, 1])
        self.assertEqual(result[1][-2:], [None, None])
        changed = deepcopy(self.bundle)
        changed['timings'] = []
        row = next(r for r in changed['queries'] if r['target_id'] == self.names[0] and r['query_id'] == 'DF_FULL')
        row.update(subresult='ff', finding_count=0)
        result = self.table(changed)['rq3_realworld']
        self.assertEqual(result[0][1], None)
        self.assertEqual(result[2][3:], ['ff', 0, None, None])
        changed['queries'] = [r for r in changed['queries'] if r['target_id'] in self.names[:2]]
        self.assertEqual(len(self.table(changed)['rq3_realworld']), 10)
        changed['queries'] = [r for r in changed['queries'] if r['query_id'] != 'UAF']
        self.assertEqual(len(self.table(changed)['rq3_realworld']), 8)

    def test_timing_charges_producer_once(self):
        producer = {'status': 'OK', 'elapsed_ns': 100}
        records = [{'primary': i != 2, 'execution_status': 'OK', 'elapsed_ns': 10} for i in range(5)]
        timing = analysis_timing('project', 1, producer, records, 999, {'elapsed_ns': 999})
        self.assertTrue(timing['complete'])
        self.assertEqual(timing['complete_elapsed_ns'], 150)
        self.assertEqual(timing['primary_elapsed_ns'], 140)

    def test_unique_witness_matching(self):
        witness = {'allocation': {'site': 'A'}, 'kind': 'leak', 'witness_path': ['n']}
        label = {'source_error_id': 'id', 'status': 'PASS', 'crate_id': 'noGenerator',
                 'baseline_query_verdict': 'unk', 'baseline_query_subresult': 'unk_true',
                 'source_allocation_identity': witness['allocation'], 'baseline_supporting_finding': 'leak',
                 'baseline_witness_json': '["n"]', 'raw_explanation_sha256': 'sha'}
        record = {'target_id': 'noGenerator', 'query_id': 'LEAK', 'execution_status': 'OK',
                  'result': 'unk', 'subresult': 'unk_true', 'repetition': 1}
        with patch('evaluation.reporting.rows', return_value=[label]):
            def explain(findings):
                return lambda _: json.dumps({'supporting_findings': findings}).encode()
            self.assertEqual(len(match_rq3_reviews([record], explain([witness]))), 1)
            self.assertEqual(match_rq3_reviews([record], explain([witness, witness])), [])
            other = dict(witness, witness_path=['different'])
            self.assertEqual(match_rq3_reviews([record], explain([other])), [])
            self.assertEqual(match_rq3_reviews([dict(record, query_id='DF_FULL')], explain([witness])), [])

    def test_frozen_inventory_and_unmatched_double_free(self):
        archive = ROOT / 'reference-results/local-archives/rq3-postfix-and-review-inputs.tar.gz'
        if not archive.is_file():
            self.skipTest('optional RQ3 evidence archive unavailable')
        bundle = frozen_rq3(archive)
        self.assertNotIn('loc', bundle)
        paper = dict(rq3_tables(bundle, self.schema))['rq3_realworld']
        shared = next(r for r in paper if r[0] == 'shared-register' and r[2] == 'Double-free (full)')
        self.assertEqual(shared[4:], [1, 0, 1])
        self.assertTrue(all(r[1] is None for r in paper))

    def test_all_formats(self):
        result = self.table()['rq3_realworld']
        headers = next(t['columns'] for t in self.schema['tables'] if t['filename'] == 'rq3_realworld')
        with tempfile.TemporaryDirectory() as temp:
            path = Path(temp)
            render_table(path, 'rq3_realworld', headers, result)
            payload = json.loads((path / 'rq3_realworld.json').read_text())
            with (path / 'rq3_realworld.csv').open(newline='') as f:
                csv_rows = list(csv.reader(f))
            md = (path / 'rq3_realworld.md').read_text().splitlines()
            self.assertEqual(payload['columns'], headers)
            self.assertEqual(len(payload['rows']), 35)
            self.assertEqual(csv_rows[0], headers)
            for i, row in enumerate(payload['rows']):
                values = ['' if v is None else str(v) for v in row]
                self.assertEqual(csv_rows[i + 1], values)
                self.assertEqual(md[i + 2], '| ' + ' | '.join('—' if v is None else str(v) for v in row) + ' |')
            tex = (path / 'rq3_realworld.tex').read_text()
            self.assertNotIn(r'\caption', tex)
            self.assertNotIn(r'\label', tex)
            self.assertEqual(tex.count(r'\multirow{5}'), 7)
            self.assertIn(r'whisper-rs-example~\cite{whisper-rs-example}', tex)
            self.assertIn(r'\cite{skip-lest-test}', tex)
            self.assertIn(r'\texttt{unk\_true}', tex)
            self.assertIn(r'Time: 1.23\,s', tex)
            self.assertIn('Memory leak & ' + r'\texttt{unk\_true}' + ' & 2 & 1 & 1', tex)
            for row in payload['rows']:
                assessment = r'\texttt{' + row[3].replace('_', r'\_') + '}'
                cells = [row[2], assessment, *['--' if v is None else str(v) for v in row[4:]]]
                self.assertIn(' & '.join(cells) + r' \\', tex)


if __name__ == '__main__':
    unittest.main()

class ReviewAndWorkspaceTests(IsolatedWorkspace, unittest.TestCase):
    def test_configured_workspace_and_explicit_overrides(self):
        configured = self.workspace_test_root / 'configured workspace'
        configured.mkdir()
        save(self.workspace_pointer, {'work_root': str(configured)})
        args = arguments(['--rq', 'rq1'])
        self.assertEqual(args.work_root, configured)
        self.assertEqual(args.output_root, configured / 'results')
        self.assertEqual(args.scratch_root, configured / 'scratch')

        alternate = self.workspace_test_root / 'alternate'
        output = self.workspace_test_root / 'custom output'
        scratch = self.workspace_test_root / 'custom scratch'
        args = arguments(['--rq', 'rq1', '--work-root', str(alternate),
                          '--output-root', str(output), '--scratch-root', str(scratch)])
        self.assertEqual(args.work_root, alternate)
        self.assertEqual(args.output_root, output)
        self.assertEqual(args.scratch_root, scratch)
        self.assertEqual(load(self.workspace_pointer), {'work_root': str(configured)})

    def test_workspace_precedence(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp) / 'workspace with spaces'
            args = arguments(['--rq', 'rq1', '--work-root', str(root)])
            self.assertEqual(args.output_root, root / 'results')
            self.assertEqual(args.scratch_root, root / 'scratch')
            args = arguments(['--rq', 'rq1', '--work-root', str(root),
                              '--output-root', str(root / 'custom')])
            self.assertEqual(args.output_root, root / 'custom')
            self.assertEqual(args.scratch_root, root / 'scratch')
            args = arguments(['--rq', 'rq1'])
            self.assertEqual(args.output_root, ROOT / 'cqpl-evaluation/results')
            receipt = root / 'prepared.json'
            root.mkdir()
            save(receipt, {'blockers': [], 'reuse_argv': ['--cargo-home', str(root / 'cargo')]})
            save(root / 'provenance.json', {'mode': 'prepare', 'status': 'completed', 'questions': ['rq1'], 'baselines': []})
            seal(root)
            args = arguments(['--rq', 'rq1', '--prepared', str(receipt)])
            self.assertEqual(args.cargo_home, root / 'cargo')
            original = Path.cwd()
            try:
                os.chdir(temp)
                args = arguments(['--rq', 'rq1', '--work-root', 'relative workspace',
                                  '--output-root', 'legacy output', '--scratch-root', 'legacy scratch'])
                self.assertEqual(args.output_root, Path(temp) / 'legacy output')
                self.assertEqual(args.scratch_root, Path(temp) / 'legacy scratch')
                self.assertEqual(arguments(['--rq', 'rq1']).work_root, ROOT / 'cqpl-evaluation')
            finally:
                os.chdir(original)

    def test_review_requires_exact_explanation_and_assessment(self):
        archive = ROOT / 'reference-results/local-archives/rq3-postfix-and-review-inputs.tar.gz'
        if not archive.is_file():
            self.skipTest('optional historical archive unavailable')
        import tarfile
        with tarfile.open(archive, 'r:gz') as stream:
            data = stream.extractfile('october/projects/shared-register/queries/DF_FULL.explain.json').read()
        record = {'target_id': 'shared-register', 'query_id': 'DF_FULL', 'execution_status': 'OK',
                  'result': 'unk', 'subresult': 'unk_true', 'finding_count': 1, 'repetition': 1}
        self.assertEqual(match_rq3_reviews([record], lambda _: data)[0]['disposition'], 'false_alarm')
        self.assertEqual(match_rq3_reviews([record], lambda _: data + b' '), [])
        self.assertEqual(match_rq3_reviews([dict(record, subresult='ff')], lambda _: data), [])
        from evaluation.run_io import Blocked
        original_load = load
        def altered_review(path):
            value = original_load(path)
            if path.name == 'manual-reviews.json':
                value[0]['source_sha256'] = 'changed'
            return value
        with patch('evaluation.reporting.load', side_effect=altered_review), self.assertRaises(Blocked):
            match_rq3_reviews([record], lambda _: data)
