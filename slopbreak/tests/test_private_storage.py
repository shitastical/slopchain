import json
import os
import stat
import tempfile
import unittest
from pathlib import Path
from unittest import mock

from private_storage import write_private_json


class PrivateStorageTest(unittest.TestCase):
    def test_new_file_private_even_with_permissive_umask(self):
        with tempfile.TemporaryDirectory() as td:
            path = Path(td) / "private.json"
            old = os.umask(0)
            try:
                write_private_json(path, {"value": "dummy"})
            finally:
                os.umask(old)
            self.assertEqual(stat.S_IMODE(path.stat().st_mode), 0o600)
            self.assertEqual(json.loads(path.read_text()), {"value": "dummy"})

    def test_replacement_repairs_permissions(self):
        with tempfile.TemporaryDirectory() as td:
            path = Path(td) / "private.json"
            path.write_text("old")
            path.chmod(0o644)
            write_private_json(path, {"value": "new"})
            self.assertEqual(stat.S_IMODE(path.stat().st_mode), 0o600)
            self.assertEqual(json.loads(path.read_text()), {"value": "new"})

    def test_symlink_target_not_modified(self):
        with tempfile.TemporaryDirectory() as td:
            root = Path(td)
            target = root / "target"
            target.write_text("untouched")
            path = root / "private.json"
            path.symlink_to(target)
            write_private_json(path, {"value": "new"})
            self.assertFalse(path.is_symlink())
            self.assertEqual(target.read_text(), "untouched")
            self.assertEqual(stat.S_IMODE(path.stat().st_mode), 0o600)

    def test_failed_replace_preserves_old_file_and_cleans_temp(self):
        with tempfile.TemporaryDirectory() as td:
            root = Path(td)
            path = root / "private.json"
            path.write_text("old")
            with mock.patch("private_storage.os.replace", side_effect=OSError("failure")):
                with self.assertRaises(OSError):
                    write_private_json(path, {"value": "new"})
            self.assertEqual(path.read_text(), "old")
            self.assertEqual(list(root.iterdir()), [path])

    def test_serialization_failure_leaves_previous_file_intact(self):
        with tempfile.TemporaryDirectory() as td:
            root = Path(td)
            path = root / "private.json"
            path.write_text("old")
            with self.assertRaises(TypeError):
                write_private_json(path, {"value": object()})
            self.assertEqual(path.read_text(), "old")
            self.assertEqual(list(root.iterdir()), [path])


if __name__ == "__main__":
    unittest.main()
