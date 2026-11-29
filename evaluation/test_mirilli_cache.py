"""Synthetic cache portability checks without containers or analyzers."""
import os
import shutil
import tempfile
import unittest
from pathlib import Path

from evaluation.baselines_run import check_mirilli_cache
from evaluation.run_io import Blocked


class CacheTests(unittest.TestCase):
    def test_disposable_copy_preserves_links_and_executable(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            source = root / "source"
            source.mkdir()
            binary = source / "tool"
            binary.write_bytes(b"binary")
            binary.chmod(0o751)
            (source / "link").symlink_to("tool")
            check_mirilli_cache(source)
            copy = root / "copy"
            shutil.copytree(source, copy, symlinks=True)
            check_mirilli_cache(copy)
            self.assertTrue((copy / "link").is_symlink())
            self.assertEqual((copy / "tool").read_bytes(), b"binary")
            self.assertEqual((copy / "tool").stat().st_mode & 0o777, 0o751)

    def test_inaccessible_file_is_reported(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            path = root / "private"
            path.write_text("data")
            path.chmod(0)
            try:
                if os.getuid() == 0:
                    self.skipTest("root can read mode-000 files")
                with self.assertRaisesRegex(Blocked, "private"):
                    check_mirilli_cache(root)
            finally:
                path.chmod(0o600)

    def test_external_symlink_is_rejected(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            (root / "escape").symlink_to("/etc/passwd")
            with self.assertRaisesRegex(Blocked, "symlink escapes"):
                check_mirilli_cache(root)


if __name__ == "__main__":
    unittest.main()
