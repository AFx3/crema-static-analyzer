"""Isolation for evaluator tests that exercise workspace resolution."""
import os
import tempfile
from pathlib import Path
from unittest.mock import patch

from evaluation import workspace


class IsolatedWorkspace:
    def setUp(self):
        super().setUp()
        temporary = tempfile.TemporaryDirectory()
        self.addCleanup(temporary.cleanup)
        self.workspace_test_root = Path(temporary.name)
        self.workspace_pointer = self.workspace_test_root / "workspace-pointer.json"
        pointer_patch = patch.object(workspace, "POINTER", self.workspace_pointer)
        pointer_patch.start()
        self.addCleanup(pointer_patch.stop)
        cargo = self.workspace_test_root / "cargo"
        cargo.mkdir()
        environment_patch = patch.dict(os.environ, {
            "CQPL_PREFIX": "", "RUSTUP_HOME": "", "CARGO_HOME": str(cargo), "CREMA_CLANG": "",
        })
        environment_patch.start()
        self.addCleanup(environment_patch.stop)
        original_read = workspace.read

        def read(root):
            if root == workspace.ROOT / "cqpl-evaluation":
                return {"version": 1, "environment": {}, "receipts": []}
            return original_read(root)

        read_patch = patch.object(workspace, "read", side_effect=read)
        read_patch.start()
        self.addCleanup(read_patch.stop)
