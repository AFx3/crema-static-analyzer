import errno
import os
import tempfile
import traceback
import unittest
from pathlib import Path
from types import SimpleNamespace
from unittest.mock import patch

from evaluation import baselines_run as baseline, extension_dependencies as deps
from evaluation import safeffi_workflow as workflow
from evaluation.portable_cargo import copy_inputs
from evaluation.run_io import Blocked, load, save, seal, sha


class PortableCacheTests(unittest.TestCase):
    def setUp(self):
        directory = tempfile.TemporaryDirectory()
        self.addCleanup(directory.cleanup)
        self.root = Path(directory.name)
        self.seed = self.root / "seed"
        self.index = self.seed / "registry/index/crates.io"
        self.index.mkdir(parents=True)
        (self.index / "config.json").write_text("index bytes")
        self.crate = self.seed / "registry/cache/crates.io/dep-1.0.0.crate"
        self.crate.parent.mkdir(parents=True)
        self.crate.write_bytes(b"immutable crate bytes")
        self.generated = self.seed / "registry/src/crates.io/dep-1.0.0/target/entry_points"
        self.generated.mkdir(parents=True)
        (self.generated / "generated").write_text("analyzer build product")

    def test_only_portable_inputs_are_copied(self):
        (self.seed / "config.toml").write_text("configuration")
        (self.seed / ".package-cache").touch()
        (self.seed / ".global-cache").touch()
        self.crate.chmod(0o444)
        dst = self.root / "portable"
        with patch("shutil.copystat", side_effect=PermissionError(errno.EPERM, "metadata")):
            copy_inputs(self.seed, dst)
        crate = dst / self.crate.relative_to(self.seed)
        self.assertEqual(sha(crate), sha(self.crate))
        self.assertEqual(crate.stat().st_uid, os.getuid())
        self.assertEqual(crate.stat().st_mode & 0o777, 0o600)
        self.assertEqual((dst / "config.toml").read_text(), "configuration")
        self.assertEqual((dst / self.index.relative_to(self.seed) / "config.json").read_text(), "index bytes")
        self.assertFalse((dst / "registry/src").exists())
        self.assertFalse((dst / ".global-cache").exists())
        self.assertFalse((dst / ".package-cache").exists())
        self.assertTrue(self.generated.is_dir())

    def test_symlinks_stay_inside_copied_inputs(self):
        link = self.index / "alias"
        link.symlink_to("config.json")
        copy_inputs(self.seed, self.root / "portable")
        self.assertTrue((self.root / "portable" / link.relative_to(self.seed)).is_symlink())
        with self.assertRaisesRegex(Blocked, "unsupported Cargo cache symlink"):
            copy_inputs(self.seed, self.root / "tar-input", archive=True)
        link.unlink()
        link.symlink_to(self.crate)
        with self.assertRaisesRegex(Blocked, "unsupported Cargo cache symlink"):
            copy_inputs(self.seed, self.root / "absolute")
        link.unlink()
        link.symlink_to(self.root / "missing")
        with self.assertRaisesRegex(Blocked, "invalid Cargo cache symlink"):
            copy_inputs(self.seed, self.root / "dangling")

    def test_mirilli_preserves_sysroot_and_resets_tmp(self):
        bundle = self.root / "mirilli"
        bundle.mkdir()
        self.seed.rename(bundle / "cargo-home")
        (bundle / "cache/miri").mkdir(parents=True)
        (bundle / "cache/miri/sysroot").write_bytes(b"sysroot")
        (bundle / "tmp").mkdir()
        (bundle / "tmp/build").touch()
        dest = self.root / "miri-portable"
        copy_inputs(bundle, dest, mirilli=True)
        self.assertEqual((dest / "cache/miri/sysroot").read_bytes(), b"sysroot")
        self.assertEqual(list((dest / "tmp").iterdir()), [])
        self.assertFalse((dest / "cargo-home/registry/src").exists())

    def test_tar_tools_unpack_same_pinned_registry_bytes(self):
        for tool in ("rusty", "pincer"):
            with self.subTest(tool=tool):
                out = self.root / tool
                out.mkdir()
                archive, _ = deps.portable_cache(tool, self.seed, out)
                unpacked = self.root / f"{tool}-unpacked"
                deps.extract_cache(archive, unpacked)
                self.assertEqual(sha(unpacked / self.crate.relative_to(self.seed)), sha(self.crate))
                self.assertFalse((unpacked / "registry/src").exists())

    def test_cpython_temporary_directory_permission_chain(self):
        scratch = tempfile.TemporaryDirectory(dir=self.root)
        generated = Path(scratch.name) / "target/entry_points"
        generated.mkdir(parents=True)
        (generated / "jemalloc_sys").touch()
        unlink, chmod = os.unlink, os.chmod

        def foreign_unlink(path, *args, **kwargs):
            if Path(path).name == "jemalloc_sys":
                raise PermissionError(errno.EACCES, "simulated foreign directory", path)
            return unlink(path, *args, **kwargs)

        def foreign_chmod(path, *args, **kwargs):
            if Path(path) == generated:
                raise PermissionError(errno.EPERM, "simulated foreign owner", path)
            return chmod(path, *args, **kwargs)

        with patch("os.unlink", side_effect=foreign_unlink), patch("os.chmod", side_effect=foreign_chmod):
            try:
                scratch.cleanup()
            except PermissionError as exc:
                self.assertEqual(exc.errno, errno.EPERM)
                self.assertEqual(Path(exc.filename), generated)
                trace = traceback.format_exc()
                self.assertIn("_resetperms", trace)
                self.assertIn("foreign_unlink", trace)
                self.assertIn("foreign_chmod", trace)
            else:
                self.fail("TemporaryDirectory unexpectedly cleaned a simulated foreign-owned directory")
        scratch.cleanup()

    def test_cleanup_mounts_only_private_cache_and_records_command(self):
        work = self.root / "work"
        work.mkdir()
        (work / "ffichecker-cargo").mkdir()
        with patch.object(baseline, "command", return_value={"status": "OK"}) as command:
            baseline.clean_disposable_cache("ffichecker", work, self.root)
        argv, _, label, *_ = command.call_args.args
        self.assertEqual(label, "cache-cleanup")
        self.assertEqual(argv.count("--mount"), 1)
        self.assertEqual(argv[argv.index("--mount") + 1], f"type=bind,src={work}/ffichecker-cargo,dst=/cache")
        self.assertEqual(argv[argv.index("--network") + 1], "none")
        self.assertIn("--pull=never", argv)

    def test_pinned_offline_probe_uses_readonly_projects_and_compares_resolution(self):
        tool, case = "ffichecker", "family/project"
        original = self.root / "prepare" / tool / "cases" / case
        original.mkdir(parents=True)
        save(original / "receipt.json", {"metadata": {"status": "OK"}})
        registry_id = "registry+https://example.invalid#index@1.0.0"

        def metadata(local_id):
            return {"packages": [{"id": local_id, "source": None}, {"id": registry_id, "source": "registry"}],
                    "resolve": {"root": local_id, "nodes": [{"id": local_id, "features": ["default"]}]}}

        save(original / "metadata-offline.stdout", metadata("old-local-path"))
        args = SimpleNamespace(extension_caches={tool: self.seed}, timeout=1)
        plan = {"attempt_baselines": {tool: [case]}}
        binding = {"images": {tool: {"image": "pinned-image"}}}
        out = self.root / "probe"

        def cargo(argv, dest, label, work, env, timeout):
            self.assertIn("--locked", argv)
            self.assertIn("--offline", argv)
            self.assertIn("pinned-image", argv)
            self.assertIn(f"type=bind,src={self.root}/packages/{tool}/{case},dst=/input,readonly", argv)
            mount = next(s for s in argv if isinstance(s, str) and s.endswith(",dst=/cache"))
            cache = Path(mount.removeprefix("type=bind,src=").removesuffix(",dst=/cache"))
            self.assertFalse((cache / "registry/src").exists())
            save(dest / "metadata.stdout", metadata("new-local-path"))
            return {"status": "OK"}

        with patch.object(workflow, "command", side_effect=cargo), patch.object(baseline, "clean_disposable_cache"):
            workflow.probe_caches(args, self.root, out, self.root, self.root / "packages", plan, binding)
        seal(out)
        workflow.verify_probe(out, binding, plan)


class BaselineRecoveryTests(unittest.TestCase):
    def setUp(self):
        directory = tempfile.TemporaryDirectory()
        self.addCleanup(directory.cleanup)
        self.root = Path(directory.name)
        self.packages = self.root / "packages"
        self.plan = {"attempt_baselines": {"ffichecker": ["case-a"], "rusty": ["case-b"]}}
        self.binding = {"plan_sha256": "plan", "prepared_sha256": "original", "packages_sha256": "sources"}

    @staticmethod
    def normalized(raw, names, status="OK"):
        raw.mkdir()
        records = {name: {"status": "COMPLETED", "predictions": {}} for name in names}
        save(raw / "normalized.json", {"process": {"status": status}, "targets": records})
        return records, status

    def test_resume_reuses_verified_tool_and_does_not_run_native(self):
        calls = []

        def first(tool, package, raw, work, names, args, staged):
            calls.append(tool)
            if tool == "rusty":
                return self.normalized(raw, [], "FAILED")
            return self.normalized(raw, names)

        def resumed(tool, package, raw, work, names, args, staged):
            calls.append(tool)
            return self.normalized(raw, names)

        with patch.object(baseline, "historical_package"), patch.object(workflow.compatibility, "native_records") as native:
            with patch.object(baseline, "baseline_attempt", side_effect=first):
                with self.assertRaisesRegex(Blocked, "rusty baseline phase interrupted"):
                    workflow.run_baselines(SimpleNamespace(), self.root, self.packages, self.plan, self.binding)
            self.assertFalse((self.root / "baselines/SHA256SUMS").exists())
            complete = list((self.root / "baseline-tools").glob("ffichecker-*"))[0]
            interrupted = list((self.root / "baseline-tools").glob("rusty-*"))[0]
            self.assertFalse((interrupted / "SHA256SUMS").exists())
            digest = sha(complete / "SHA256SUMS")
            with patch.object(baseline, "baseline_attempt", side_effect=resumed):
                out = workflow.run_baselines(SimpleNamespace(), self.root, self.packages, self.plan, self.binding)
                workflow.run_baselines(SimpleNamespace(), self.root, self.packages, self.plan, self.binding)
            native.assert_not_called()
        self.assertEqual(calls, ["ffichecker", "rusty", "rusty"])
        self.assertEqual(sha(complete / "SHA256SUMS"), digest)
        self.assertEqual(load(out / "attempts.json")["checkpoints"]["ffichecker"]["manifest_sha256"], digest)
        self.assertTrue((interrupted / "raw/normalized.json").is_file())
        with self.assertRaisesRegex(Blocked, "mismatched ffichecker baseline checkpoint"):
            workflow.read_baseline_tool(complete, "ffichecker", ["case-a"], dict(self.binding, prepared_sha256="changed"))

    def test_incomplete_aggregate_explicitly_points_to_baselines(self):
        prepare = self.root / "prepare"
        prepare.mkdir()
        save(prepare / "plan.json", self.plan)
        old = self.root / "baselines"
        old.mkdir()
        save(old / "plan.json", self.plan)
        with self.assertRaisesRegex(Blocked, "baseline phase incomplete.*Use a new --recovery name"):
            workflow.execution_phase(SimpleNamespace(), "aggregate", self.root, self.root, self.packages, self.plan)
        self.assertFalse((old / "SHA256SUMS").exists())
        self.assertFalse((self.root / "aggregate").exists())

    def test_scratch_cleanup_failure_does_not_hide_complete_records(self):
        def attempt(tool, package, raw, work, names, args, staged):
            return self.normalized(raw, names)

        with patch.object(baseline, "historical_package"), patch.object(
                baseline, "baseline_attempt", side_effect=attempt), patch.object(
                workflow.shutil, "rmtree", side_effect=PermissionError(errno.EPERM, "scratch metadata")):
            out = workflow.run_baselines(SimpleNamespace(), self.root, self.packages, self.plan, self.binding)
        receipts = load(out / "attempts.json")
        for checkpoint in receipts["checkpoints"].values():
            path = Path(checkpoint["path"])
            workflow.verified(path, {"scratch-cleanup-issue.json", "raw/normalized.json"})
            self.assertTrue(Path(load(path / "scratch-cleanup-issue.json")["scratch"]).is_dir())

    def test_recovered_cache_receipt_rejects_mismatched_preparation(self):
        path = self.root / "cache-recovery"
        path.mkdir()
        caches = {}
        for tool in workflow.v1.TOOLS:
            name = tool + ".cache"
            (path / name).write_bytes(b"dependency input")
            caches[tool] = name
        save(path / "recovered.json", {"inputs": self.binding, "caches": caches})
        seal(path)
        before = sha(path / "SHA256SUMS")
        self.assertEqual(set(workflow.recovered_caches(path, self.binding)), set(caches))
        with self.assertRaisesRegex(Blocked, "original preparation"):
            workflow.recovered_caches(path, dict(self.binding, prepared_sha256="invalid"))
        self.assertEqual(sha(path / "SHA256SUMS"), before)

    def test_offline_probe_mismatch_blocks_analysis(self):
        path = self.root / "probe"
        path.mkdir()
        receipts = {tool: {name: {"matches_original": False} for name in names}
                    for tool, names in self.plan["attempt_baselines"].items()}
        save(path / "probe.json", {"inputs": self.binding, "results": receipts})
        seal(path)
        with self.assertRaisesRegex(Blocked, "offline resolution differs"):
            workflow.verify_probe(path, self.binding, self.plan)
