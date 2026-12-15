"""Filesystem tests for preparing the private FFI installation."""
from pathlib import Path
import stat
import tempfile
import unittest

from reproduce import prepare_ffi_installation


class PrivateFfiInstallationTests(unittest.TestCase):
    def setUp(self):
        temporary = tempfile.TemporaryDirectory()
        self.addCleanup(temporary.cleanup)
        root = Path(temporary.name)
        self.prefix = root / "qualified"
        self.original = self.prefix / "share/cqpl"
        self.original.mkdir(parents=True)
        self.private_prefix = root / "private"
        self.private = self.private_prefix / "share/cqpl"
        (self.original / "extapi.bc").write_bytes(b"fixture extapi")
        self.addCleanup(self.original.chmod, 0o700)

    def test_existing_intermediate_is_writable_only_in_copy(self):
        original_file = self.original / "extapi.pre.bc"
        original_file.write_bytes(b"existing intermediate")
        original_file.chmod(0o444)
        self.original.chmod(0o500)

        prepare_ffi_installation(self.prefix, self.private_prefix)
        copied_file = self.private / "extapi.pre.bc"
        self.assertEqual(copied_file.read_bytes(), b"existing intermediate")
        self.assertEqual(stat.S_IMODE(copied_file.stat().st_mode), 0o600)
        copied_file.write_bytes(b"regenerated")
        self.assertEqual(original_file.read_bytes(), b"existing intermediate")
        self.assertEqual(stat.S_IMODE(original_file.stat().st_mode), 0o444)
        self.assertEqual(stat.S_IMODE(self.original.stat().st_mode), 0o500)

    def test_missing_intermediate_can_be_created_in_copy(self):
        self.original.chmod(0o500)

        prepare_ffi_installation(self.prefix, self.private_prefix)
        copied_file = self.private / "extapi.pre.bc"
        self.assertFalse(copied_file.exists())
        self.assertTrue(self.private.stat().st_mode & stat.S_IWUSR)
        copied_file.write_bytes(b"new intermediate")
        self.assertFalse((self.original / "extapi.pre.bc").exists())
        self.assertEqual((self.private / "extapi.bc").read_bytes(), b"fixture extapi")
        self.assertEqual(stat.S_IMODE(self.original.stat().st_mode), 0o500)


if __name__ == "__main__":
    unittest.main()
