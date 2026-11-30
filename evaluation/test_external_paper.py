"""Reporting-only regression tests for the external qualitative comparison."""
import csv
import json
import tempfile
import unittest
from copy import deepcopy
from pathlib import Path

from evaluation.reporting import (SCHEMA, external_paper_table, frozen_external,
                                  frozen_external_queries, render_table)
from evaluation.run_io import ROOT, load

ARCHIVE = ROOT / 'reference-results/local-archives/rusty-external-paired.tar.gz'
EXPECTED = [
    ['df-01', 'UB, DF, UAF', 'UB, DF, UAF', 'AM, DF, UAF'],
    ['df-02', 'DF', 'DF', 'DF'],
    ['df-03', 'UB, DF', 'UB, DF', 'AM, DF'],
    ['df-04', 'DF, UAF', 'ML', 'N/E'],
    ['leak-01', 'ML (x2)', 'ML, DF', 'ML'],
    ['leak-02', 'ML', 'ML', 'ML'],
    ['np-01', 'NPD', 'NPD', 'None'],
    ['uaf-01', 'DF, UAF', 'DF, UAF', 'DF, UAF, AM'],
    ['uaf-02', 'UAF', 'ML', 'N/E'],
    ['ub-01', 'UB (x2), ML (x2)', 'UB, ML, DF', 'AM'],
    ['ub-02', 'UB', 'UB', 'AM'],
    ['ub-03', 'UB, ML', 'None', 'AM'],
    ['Completed', '12 benchmarks', '12/12', '10/12'],
]


@unittest.skipUnless(ARCHIVE.is_file(), 'optional paired evidence archive unavailable')
class ExternalPaperTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.external = frozen_external(ARCHIVE)
        cls.queries = frozen_external_queries()

    def test_historical_rows_and_df_full_exclusion(self):
        self.assertEqual(external_paper_table(self.external, self.queries), EXPECTED)
        ub = [r for r in self.queries if r['case_id'] == 'ub-01' and r['query_id'] == 'DF_FULL'][0]
        self.assertEqual(ub['operational_detection'], 'true')
        self.assertEqual(EXPECTED[9][3], 'AM')

    def test_warning_deduplication_and_changed_diagnostics(self):
        data = deepcopy(self.external)
        warning = next(r for r in data['diagnostics'] if r[0] == 'df-02' and r[1] == 'RUSTY')
        data['diagnostics'].append(warning[:])
        self.assertEqual(external_paper_table(data, self.queries), EXPECTED)
        data['diagnostics'].append(['df-02', 'RUSTY', 'new', None, None,
                                    'Memory Leak at synthetic location', 'synthetic'])
        self.assertEqual(external_paper_table(data, self.queries)[1][2], 'DF, ML')

        queries = deepcopy(self.queries)
        query = next(r for r in queries if r['case_id'] == 'np-01' and r['query_id'] == 'ML')
        query.update(result='unk', subresult='unk_unoriented', finding_count='1')
        self.assertEqual(external_paper_table(self.external, queries)[6][3], 'ML')

    def test_pilot_and_incomplete(self):
        data = deepcopy(self.external)
        data['coverage'] = [r for r in data['coverage'] if r[0] in {'np-01', 'df-04'}]
        result = external_paper_table(data, self.queries)
        self.assertEqual(result, [EXPECTED[3], EXPECTED[6], ['Completed', '2 benchmarks', '2/2', '1/2']])
        data['coverage'][1][4] = False
        self.assertEqual(external_paper_table(data, self.queries)[1][2], 'N/E')
        self.assertEqual(external_paper_table(data, self.queries)[-1][2], '1/2')
        queries = [r for r in self.queries if not (r['case_id'] == 'np-01' and r['query_id'] == 'UAF')]
        self.assertEqual(external_paper_table(data, queries)[1][3], 'N/E')

    def test_formats(self):
        headers = next(t['columns'] for t in load(SCHEMA)['tables']
                       if t['filename'] == 'rq2_rusty_external_ds')
        with tempfile.TemporaryDirectory() as temp:
            path = Path(temp)
            name = 'rq2_rusty_external_ds'
            render_table(path, name, headers, EXPECTED)
            data = json.loads((path / (name + '.json')).read_text())
            self.assertEqual(data, {'columns': headers, 'rows': EXPECTED})
            with (path / (name + '.csv')).open(newline='') as stream:
                self.assertEqual(list(csv.reader(stream)), [headers, *EXPECTED])
            md = (path / (name + '.md')).read_text().splitlines()
            self.assertEqual(md[0], '| ' + ' | '.join(headers) + ' |')
            self.assertEqual(md[2:], ['| ' + ' | '.join(row) + ' |' for row in EXPECTED])
            tex = (path / (name + '.tex')).read_text()
            self.assertIn(r'\label{tab:rusty_external}', tex)
            self.assertIn(r'\toprule', tex)
            self.assertIn(r'\bottomrule', tex)
            for row in EXPECTED:
                first = row[0] if row[0] == 'Completed' else r'\texttt{' + row[0] + '}'
                fields = [first, *row[1:]]
                self.assertIn(' & '.join(fields) + r' \\', tex)


class SyntheticExternalTests(unittest.TestCase):
    def setUp(self):
        self.case = 'synthetic-subject'
        self.data = {
            'annotations': [],
            'diagnostics': [],
            'coverage': [[self.case, 'PASS', True, 'COMPLETED', True, True]],
        }
        self.queries = [
            {'target_id': self.case, 'query_id': q, 'execution_status': 'OK',
             'finding_count': 0, 'result': 'ff', 'subresult': 'ff'}
            for q in ('ML', 'DF_NORMAL', 'UAF', 'ALLOC_MISMATCH')
        ]

    def table(self):
        return external_paper_table(self.data, self.queries)

    def test_mutations_change_only_observed_cells(self):
        self.assertEqual(self.table(), [[self.case, 'None', 'None', 'None'],
                                        ['Completed', '1 benchmarks', '1/1', '1/1']])
        annotation = [self.case, 'a', 'original', 'LEAK', 'source']
        self.data['annotations'].append(annotation)
        self.assertEqual(self.table()[0][1], 'ML')
        self.data['annotations'].append([self.case, 'b', 'original', 'LEAK', 'source'])
        self.assertEqual(self.table()[0][1], 'ML (x2)')
        self.data['annotations'].pop()
        self.assertEqual(self.table()[0][1], 'ML')
        self.data['annotations'].clear()
        self.assertEqual(self.table()[0][1], 'None')

        diagnostic = [self.case, 'RUSTY', 'd', None, None, 'Double Free at source', 'source']
        self.data['diagnostics'].append(diagnostic)
        self.assertEqual(self.table()[0][2], 'DF')
        self.data['diagnostics'].remove(diagnostic)
        self.assertEqual(self.table()[0][2], 'None')

        self.queries[0].update(result='tt', subresult='tt', finding_count=1)
        self.assertEqual(self.table()[0][3], 'ML')
        self.queries[0].update(result='ff', subresult='ff', finding_count=0)
        self.queries.append({'target_id': self.case, 'query_id': 'DF_FULL',
                             'execution_status': 'OK', 'result': 'tt', 'finding_count': 1})
        self.assertEqual(self.table()[0][3], 'None')
        self.data['coverage'][0][2] = False
        self.assertEqual(self.table()[0][3], 'N/E')
        self.data['coverage'].append(['another-synthetic', 'FAILED', False, 'FAILED', False, False])
        self.assertEqual(self.table()[-1], ['Completed', '2 benchmarks', '1/2', '0/2'])
        self.assertEqual(self.table()[0][2], 'N/E')

    def test_formats_from_mutated_records(self):
        self.data['annotations'] = [[self.case, str(i), 'original', 'LEAK', 'source'] for i in range(2)]
        table = self.table()
        headers = next(t['columns'] for t in load(SCHEMA)['tables']
                       if t['filename'] == 'rq2_rusty_external_ds')
        with tempfile.TemporaryDirectory() as temp:
            path = Path(temp)
            name = 'rq2_rusty_external_ds'
            render_table(path, name, headers, table)
            self.assertEqual(json.loads((path / (name + '.json')).read_text())['rows'], table)
            with (path / (name + '.csv')).open(newline='') as stream:
                self.assertEqual(list(csv.reader(stream)), [headers, *table])
            self.assertIn('| ' + ' | '.join(table[0]) + ' |', (path / (name + '.md')).read_text())
            tex = (path / (name + '.tex')).read_text()
            self.assertIn(r'\label{tab:rusty_external}', tex)
            self.assertIn('ML (x2)', tex)
            self.assertFalse(list(path.glob('rq2_rusty_external_paper_exact.*')))
            for file in path.iterdir():
                self.assertNotIn('×', file.read_text())


if __name__ == '__main__':
    unittest.main()
