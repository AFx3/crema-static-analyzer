"""Infrastructure regressions for publication Cargo routing and recovery."""

import hashlib
import json
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch

from evaluation import crema_trait_validation as validation, publication_cargo as cargo
from evaluation import publication_recovery as recovery
from evaluation.run_io import Blocked, save, seal


class PublicationCacheTests(unittest.TestCase):
    def setUp(self):
        temporary = tempfile.TemporaryDirectory()
        self.addCleanup(temporary.cleanup)
        self.root = Path(temporary.name)
        self.home = self.root / "workstation"
        self.index = self.home / "registry/index" / cargo.REGISTRY
        self.entry = self.index / ".cache/2/cc"
        self.archive = self.home / "registry/cache" / cargo.REGISTRY / "cc-1.0.0.crate"
        data = b"immutable test crate"
        self.checksum = hashlib.sha256(data).hexdigest()
        self.packages = {("cc", "1.0.0"): self.checksum}
        self.index.mkdir(parents=True)
        save(self.index / "config.json", {"dl": "https://static.crates.io/crates", "api": "https://crates.io"})
        self.entry.parent.mkdir(parents=True)
        self.entry.write_bytes(b"\x03\x02\0etag: test\0" + json.dumps(
            {"name": "cc", "vers": "1.0.0", "cksum": self.checksum}).encode() + b"\0")
        self.archive.parent.mkdir(parents=True)
        self.archive.write_bytes(data)

    def test_present_index_is_insufficient_without_archive(self):
        self.archive.unlink()
        with self.assertRaisesRegex(Blocked, "cc-1.0.0.crate"):
            cargo.registry_inputs(self.home, self.packages)

    def test_present_archive_is_insufficient_without_index(self):
        self.entry.unlink()
        with self.assertRaisesRegex(Blocked, r"\.cache/2/cc"):
            cargo.registry_inputs(self.home, self.packages)

    def test_archive_byte_mismatch_is_rejected(self):
        self.archive.write_bytes(b"changed")
        with self.assertRaisesRegex(Blocked, "archive checksum mismatch"):
            cargo.registry_inputs(self.home, self.packages)

    def test_verified_portable_seed_excludes_unpacked_and_ambient_inputs(self):
        generated = self.home / "registry/src/cc/target/build-product"
        generated.parent.mkdir(parents=True)
        generated.touch()
        (self.home / "config.toml").write_text("mutable source config")
        lock = {"lock": "locked", "registry": [{"name": "cc", "version": "1.0.0", "checksum": self.checksum}]}
        inputs = {"lockfiles": {"project": lock}}
        rustup = self.root / "rustup"
        bin_dir = rustup / "toolchains" / cargo.TOOLCHAIN / "bin"
        bin_dir.mkdir(parents=True)
        for name in ("cargo", "rustc"):
            (bin_dir / name).write_bytes(name.encode())
        seed = self.root / "seed"
        with patch.object(cargo, "publication_inputs", return_value=inputs):
            cargo.prepare_seed(self.home, rustup, seed)
        binding = cargo.seed_binding(seed, inputs)
        self.assertTrue(binding["seed_manifest_sha256"])
        scratch = self.root / "scratch"
        scratch.mkdir()
        private = cargo.private_home(seed, scratch)
        self.assertEqual(cargo.registry_inputs(self.home, self.packages), cargo.registry_inputs(private, self.packages))
        self.assertFalse((private / "registry/src").exists())
        self.assertFalse((private / "config.toml").exists())
        with self.assertRaisesRegex(Blocked, "corpus and pinned toolchain"):
            cargo.seed_binding(seed, {"lockfiles": {}})
        (seed / "cargo-home/config.toml").touch()
        seal(seed)
        with self.assertRaisesRegex(Blocked, "non-registry or unbound"):
            cargo.seed_binding(seed, inputs)

    def test_symlink_is_not_a_verified_immutable_cache_entry(self):
        payload = self.root / "external"
        self.archive.replace(payload)
        self.archive.symlink_to(payload)
        with self.assertRaisesRegex(Blocked, "regular Cargo cache input"):
            cargo.registry_inputs(self.home, self.packages)


class PublicationRoutingTests(unittest.TestCase):
    def test_explicit_publication_binding_bypasses_extension_preparation(self):
        args = ["publication", "--prefix", "/tmp/install", "--out", "/tmp/result", "--reference", "/tmp/ref",
                "--publication-seed", "/tmp/seed", "--publication-preflight", "/tmp/preflight"]
        with patch.object(recovery, "run_publication_validation", return_value=0) as runner, patch.object(
                validation.safeffi_evidence, "prior", side_effect=AssertionError("extension path was accessed")):
            self.assertEqual(validation.main(args), 0)
        self.assertEqual(runner.call_args.args[0].publication_seed, Path("/tmp/seed"))
        self.assertEqual(runner.call_args.args[0].publication_preflight, Path("/tmp/preflight"))

    def test_publication_requires_its_own_seed_and_preflight(self):
        args = ["publication", "--prefix", "/tmp/install", "--out", "/tmp/result", "--reference", "/tmp/ref"]
        with patch.object(recovery, "run_publication_validation") as runner, self.assertRaises(SystemExit):
            validation.main(args)
        runner.assert_not_called()

    def test_extension_still_enters_existing_preparation_path(self):
        args = ["fixtures", "--prefix", "/tmp/install", "--out", "/tmp/result"]
        with patch.object(recovery, "run_publication_validation") as runner, patch.object(
                validation.safeffi_evidence, "prior", side_effect=Blocked("extension sentinel")) as prior:
            with self.assertRaises(SystemExit):
                validation.main(args)
        runner.assert_not_called()
        prior.assert_called_once()


def attempt(status):
    return {"timing": {"producer": {"status": status, "exit_code": 0 if status == "OK" else 1},
                       "complete": status == "OK"}}


class RecoveryEvidenceTests(unittest.TestCase):
    def setUp(self):
        self.original = {"successful": attempt("OK"), "blocked": attempt("FAILED")}
        self.error = (recovery.DIAGNOSTIC_PREFIX + "failed to download `cc v1.0.0`\n\nCaused by:\n"
                      "  attempting to make an HTTP request, but --offline was specified")
        self.audit = {"blocked": {"root_cause_group": "archive_missing_offline", "crate": "cc",
                                  "locked_version": "1.0.0", "error": self.error, "current_stderr_sha256": "stderr",
                                  "lockfile_sha256": "lock", "registry_checksum": "checksum"}}
        self.locks = {"blocked": {"lock": "lock", "registry": [
            {"name": "cc", "version": "1.0.0", "checksum": "checksum"}]}}
        self.diagnostics = {"blocked": (self.error, "stderr")}

    def test_selects_status_derived_audited_failures_only(self):
        self.assertEqual(recovery.select_recovery(self.original, self.audit, self.diagnostics, self.locks, 1),
                         ["blocked"])

    def test_rejects_wrong_count_inventory_receipt_and_diagnostic(self):
        for count, audited, diagnostics in (
                (2, self.audit, self.diagnostics),
                (1, {"successful": self.audit["blocked"]}, self.diagnostics),
                (1, self.audit, {"blocked": (self.error, "changed stderr digest")}),
                (1, self.audit, {"blocked": ("unrelated producer failure", "stderr")})):
            with self.subTest(count=count, audited=audited, diagnostics=diagnostics), self.assertRaises(Blocked):
                recovery.select_recovery(self.original, audited, diagnostics, self.locks, count)

    def test_combines_exactly_once_and_keeps_original_success(self):
        fixed = {"blocked": attempt("OK")}
        combined = recovery.combine(self.original, fixed, ["blocked"], ["successful", "blocked"])
        self.assertIs(combined["successful"], self.original["successful"])
        self.assertIs(combined["blocked"], fixed["blocked"])
        for invalid, selected in (({}, ["blocked"]), ({"blocked": attempt("FAILED")}, ["blocked"]),
                                  ({"blocked": attempt("OK"), "successful": attempt("OK")}, ["blocked"]),
                                  (fixed, ["blocked", "blocked"])):
            with self.subTest(invalid=invalid, selected=selected), self.assertRaises(Blocked):
                recovery.combine(self.original, invalid, selected, ["successful", "blocked"])

    def test_rejects_duplicate_and_missing_query_cells(self):
        records = [{"target_id": "t", "query_id": query} for query in recovery.cqpl.QUERIES]
        self.assertEqual(len(recovery.query_index(records, ["t"])), 5)
        with self.assertRaisesRegex(ValueError, "duplicate record"):
            recovery.query_index(records + [records[0]], ["t"])
        with self.assertRaisesRegex(Blocked, "inventory"):
            recovery.query_index(records[:-1], ["t"])

    def test_receipt_rejects_incomplete_coverage_claims_or_incompatible_bindings(self):
        binding = {"original": "campaign-one", "installation": "installation-one"}
        cache = {"seed_manifest_sha256": "seed-one", "preflight_manifest_sha256": "preflight-one"}
        plan = {"schema": recovery.RECOVERY_SCHEMA, "binding": binding, "cache": cache,
                "implementation": recovery.implementation(), "requested_targets": ["blocked"],
                "prefix_source": "/tmp/install", "timeout_s": 1800}
        run = {**plan, "inventory_complete": True, "provenance_problems": {}}
        recovery.verify_recovery_receipt(run, plan, binding, cache, ["blocked"], 1800)
        with self.assertRaisesRegex(Blocked, "incomplete or incompatible"):
            recovery.verify_recovery_receipt({**run, "inventory_complete": False}, plan, binding, cache, ["blocked"], 1800)
        with self.assertRaisesRegex(Blocked, "incomplete or incompatible"):
            recovery.verify_recovery_receipt(run, plan, binding, {**cache, "seed_manifest_sha256": "other"}, ["blocked"], 1800)
        with self.assertRaisesRegex(Blocked, "incomplete or incompatible"):
            recovery.verify_recovery_receipt(run, plan, {**binding, "original": "other"}, cache, ["blocked"], 1800)
