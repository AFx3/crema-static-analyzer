"""Workspace setup and preparation resolution without analyzers."""
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch

from artifact import arguments, execution_plan, main, selected_rq3_projects
from evaluation import workspace
from evaluation.run_io import Blocked, save, seal

from evaluation.testing import IsolatedWorkspace


class WorkspaceRegistryTests(IsolatedWorkspace, unittest.TestCase):
    def make_receipt(self, root, name, questions, baselines, values):
        run = root / name
        run.mkdir()
        save(run / 'provenance.json', {'status': 'completed', 'mode': 'prepare',
                                       'questions': questions, 'baselines': baselines})
        save(run / 'prepared.json', {'blockers': [], 'reuse_argv': values})
        seal(run)
        return run / 'prepared.json'

    def test_scoped_multi_receipt_resolution_and_conflicts(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            for name in ('native', 'external', 'rq3'):
                (root / name).mkdir()
            baseline = self.make_receipt(root, 'baseline', ['rq2'], ['rusty'], [])
            external = self.make_receipt(root, 'external-receipt', ['rq2'], ['rusty-external'],
                                         ['--cargo-home', str(root / 'external')])
            real = self.make_receipt(root, 'real', ['rq3'], [], ['--cargo-home', str(root / 'rq3')])
            data = workspace.register(root / 'workspace', [baseline, external, real])
            args = arguments(['--rq', 'all', '--cargo-home', str(root / 'native')])
            args.explicit_cargo_home = False
            workspace.resolve(args, data, ['rq1', 'rq2', 'rq3'], ['rusty', 'rusty-external'])
            self.assertEqual(args.cargo_homes['benchmark'], str(root / 'native'))
            self.assertEqual(args.cargo_homes['rusty-external'], str(root / 'external'))
            self.assertEqual(args.cargo_homes['rq3'], str(root / 'rq3'))
            self.assertEqual(len(args.preparation_receipts), 3)
            other = self.make_receipt(root, 'other', ['rq3'], [], ['--cargo-home', str(root / 'native')])
            data = workspace.register(root / 'workspace', [other])
            with self.assertRaisesRegex(Blocked, 'conflicting prepared Cargo homes'):
                workspace.resolve(args, data, ['rq3'], [])
            (other.parent / 'prepared.json').write_text('{}')
            with self.assertRaises(Blocked):
                workspace.resolve(args, data, ['rq3'], [])

    def test_missing_and_stale(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            data = workspace.register(root / 'workspace', [], {'CARGO_HOME': str(root)})
            args = arguments(['--rq', 'rq2', '--baseline', 'pincer', '--cargo-home', str(root)])
            with self.assertRaisesRegex(Blocked, 'pincer.*--prepare'):
                workspace.resolve(args, data, ['rq2'], ['pincer'])
            data['environment']['RUSTUP_HOME'] = str(root / 'unavailable')
            with patch.dict('os.environ', {'RUSTUP_HOME': ''}):
                with self.assertRaisesRegex(Blocked, 'RUSTUP_HOME'):
                    workspace.apply_environment(data)

    def test_preparation_auto_registers(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            def prepare(args, questions, selected, out):
                save(out / 'prepared.json', {'blockers': [], 'reuse_argv': []})
                return []
            with patch.object(workspace, 'POINTER', root / 'pointer.json'), \
                 patch('artifact.prepare_inputs.prepare', side_effect=prepare):
                self.assertEqual(main(['--rq', 'rq1', '--prepare', '--work-root', str(root / 'work')]), 0)
            data = workspace.read(root / 'work')
            self.assertEqual(len(data['receipts']), 1)
            self.assertEqual(workspace.receipt(data['receipts'][0]['path'])['questions'], ['rq1'])

    def test_project_defaults(self):
        projects = ['p'] + [p['project'] for p in __import__('evaluation.run_io', fromlist=['load']).load(
            workspace.ROOT / 'evaluation/table-schema.json')['rq3_paper_projects']] + ['q']
        self.assertEqual(len(selected_rq3_projects(projects, None, None)), 7)
        self.assertEqual(selected_rq3_projects(projects, None, None, True), projects)
        args = arguments(['--rq', 'all'])
        rq1, by_tool, shared, rq3 = execution_plan(
            ('rq1', 'rq2', 'rq3'),
            {'rusty': [{'target_id': 'a'}, {'target_id': 'b'}],
             'pincer': [{'target_id': 'b'}, {'target_id': 'c'}]},
            ['a', 'b', 'c', 'd'], projects, args)
        self.assertEqual(rq1, ['a', 'b', 'c', 'd'])
        self.assertEqual(by_tool['rusty'], ['a', 'b'])
        self.assertEqual(shared, ['a', 'b', 'c', 'd'])
        self.assertEqual(len(rq3), 7)

    def test_persistent_configuration_and_combined_arguments(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            for name in ('native', 'external', 'rq3', 'rustup', 'install'):
                (root / name).mkdir()
            clang = root / 'clang'
            clang.write_text('fixture')
            receipts = [
                self.make_receipt(root, 'r-' + name, ['rq2'], [name],
                                  ['--cargo-home', str(root / 'external')] if name == 'rusty-external' else [])
                for name in ('ffichecker', 'rusty', 'pincer', 'mirilli', 'rusty-external')
            ]
            receipts.append(self.make_receipt(root, 'real', ['rq3'], [],
                                              ['--cargo-home', str(root / 'rq3')]))
            command = ['--configure', '--work-root', str(root / 'work'), '--prefix', str(root / 'install'),
                       '--rustup-home', str(root / 'rustup'), '--cargo-home', str(root / 'native'),
                       '--crema-clang', str(clang)]
            for entry in receipts:
                command += ['--register', str(entry)]
            with patch.object(workspace, 'POINTER', root / 'pointer.json'), \
                    patch.dict('os.environ', {'RUSTUP_HOME': '', 'CARGO_HOME': '', 'CREMA_CLANG': '', 'CQPL_PREFIX': ''}):
                self.assertEqual(main(command), 0)
                args = arguments(['--rq', 'all'])
                self.assertEqual(args.work_root, root / 'work')
                self.assertEqual(args.prefix, root / 'install')
                self.assertEqual(args.cargo_homes['benchmark'], str(root / 'native'))
                self.assertEqual(args.cargo_homes['rusty-external'], str(root / 'external'))
                self.assertEqual(args.cargo_homes['rq3'], str(root / 'rq3'))
                self.assertEqual(len(args.preparation_receipts), 6)


if __name__ == '__main__':
    unittest.main()
