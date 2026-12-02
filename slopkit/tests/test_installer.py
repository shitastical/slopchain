from __future__ import annotations

import hashlib
import importlib.util
import tempfile
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
TARGET = "/user/data/payloads/slopvisor.elf"
DATA_COPY = "/data/payloads/slopvisor.elf"


def load_installer():
    spec = importlib.util.spec_from_file_location("slopvisor_installer",
                                                  ROOT / "tools" / "install.py")
    module = importlib.util.module_from_spec(spec)
    assert spec.loader is not None
    spec.loader.exec_module(module)
    return module


class TestFindEntries(unittest.TestCase):
    def setUp(self):
        self.install = load_installer()

    def test_finds_existing_slopvisor_entry(self):
        text = "[AutoRun]\n/other = 1\n/user/data/payloads/slopvisor_9103.elf = 1\n"
        self.assertEqual(self.install.find_slopvisor_entries(text),
                         ["/user/data/payloads/slopvisor_9103.elf"])

    def test_ignores_non_autorun_sections(self):
        text = "[Other]\n/user/data/payloads/slopvisor.elf = 1\n"
        self.assertEqual(self.install.find_slopvisor_entries(text), [])

    def test_deduplicates_repeated_entry(self):
        text = "[AutoRun]\n" + TARGET + " = 1\n" + TARGET + " = 1\n"
        self.assertEqual(self.install.find_slopvisor_entries(text), [TARGET])

    def test_migrates_old_numeric_entry(self):
        text = ("[AutoRun]\n"
                "/user/data/payloads/elfldr.bin = 1\n"
                "/user/data/payloads/slopvisor_9103.elf = 1\n")
        cleaned, removed = self.install.remove_other_slopvisor_entries(text, TARGET)
        self.assertEqual(removed, ["/user/data/payloads/slopvisor_9103.elf"])
        self.assertNotIn("slopvisor_9103", cleaned)
        self.assertIn("/user/data/payloads/elfldr.bin = 1", cleaned)
        migrated, added = self.install.add_autorun_line(cleaned, TARGET)
        self.assertTrue(added)
        self.assertIn(TARGET + " = 1", migrated)
        self.assertEqual(migrated.count("slopvisor"), 1)


class TestAutorun(unittest.TestCase):
    def setUp(self):
        self.install = load_installer()

    def test_add_to_existing_section_preserves_crlf(self):
        text = "[AutoRun]\r\n/other/payload.bin = 1\r\n"
        updated, changed = self.install.add_autorun_line(text, TARGET)
        self.assertTrue(changed)
        self.assertIn("[AutoRun]\r\n", updated)
        self.assertIn("/other/payload.bin = 1\r\n", updated)
        self.assertIn(TARGET + " = 1\r\n", updated)
        again, changed = self.install.add_autorun_line(updated, TARGET)
        self.assertFalse(changed)
        self.assertEqual(again, updated)

    def test_adds_section_when_missing(self):
        text = "; keep me\n"
        updated, changed = self.install.add_autorun_line(text, TARGET)
        self.assertTrue(changed)
        self.assertTrue(updated.startswith("; keep me\n\n[AutoRun]\n"))
        self.assertIn(TARGET + " = 1\n", updated)

    def test_matches_path_entry_by_basename(self):
        text = "[AutoRun]\n" + TARGET + " = 1\n"
        updated, changed = self.install.add_autorun_line(text, TARGET)
        self.assertFalse(changed)
        self.assertEqual(updated, text)

    def test_inserts_before_next_section(self):
        text = "[AutoRun]\n/other = 1\n\n[Other]\nkey = value\n"
        updated, changed = self.install.add_autorun_line(text, TARGET)
        self.assertTrue(changed)
        autorun, other = updated.split("[Other]", 1)
        self.assertIn(TARGET + " = 1", autorun)
        self.assertEqual(other, "\nkey = value\n")

    def test_reenables_disabled_entry(self):
        text = "[AutoRun]\n" + TARGET + " = 0\n"
        updated, changed = self.install.add_autorun_line(text, TARGET)
        self.assertTrue(changed)
        self.assertIn(TARGET + " = 1", updated)
        self.assertNotIn(" = 0", updated)

    def test_empty_file(self):
        updated, changed = self.install.add_autorun_line("", TARGET)
        self.assertTrue(changed)
        self.assertEqual(updated, "[AutoRun]\n" + TARGET + " = 1\n")


class FakeFTP:
    def __init__(self, corrupt_staging: str | None = None, alias: bool = False):
        self.alias = alias
        self.files = {self._path(DATA_COPY): b"old", self._path(TARGET): b"old"}
        self.corrupt_staging = corrupt_staging
        self.calls: list[tuple] = []

    def _path(self, path):
        if self.alias and path.startswith("/user/data/payloads/"):
            return "/data/payloads/" + path.removeprefix("/user/data/payloads/")
        return path

    def ensure_dir(self, path):
        self.calls.append(("mkdir", path))

    def upload(self, local, remote):
        data = Path(local).read_bytes()
        if remote == self.corrupt_staging:
            data = b"corrupt"
        self.files[self._path(remote)] = data
        self.calls.append(("upload", remote))

    def download(self, path):
        path = self._path(path)
        if path not in self.files:
            raise AssertionError(f"missing fake file: {path}")
        return self.files[path]

    def rename(self, source, destination):
        self.calls.append(("rename", source, destination))
        source, destination = self._path(source), self._path(destination)
        self.files[destination] = self.files.pop(source)


class TestInstallPayload(unittest.TestCase):
    def setUp(self):
        self.install = load_installer()
        self.tmp = tempfile.TemporaryDirectory()
        self.addCleanup(self.tmp.cleanup)
        self.payload = Path(self.tmp.name) / "slopvisor.elf"
        self.payload.write_bytes(b"new payload")
        self.sha = hashlib.sha256(b"new payload").hexdigest()

    def test_publishes_data_before_autorun(self):
        ftp = FakeFTP()
        result = self.install.install_payload(
            ftp, self.payload, (DATA_COPY, TARGET), self.sha)
        renames = [call for call in ftp.calls if call[0] == "rename"]
        self.assertEqual(renames, [
            ("rename", DATA_COPY + ".next", DATA_COPY),
            ("rename", TARGET + ".next", TARGET),
        ])
        self.assertEqual([item["remote"] for item in result], [DATA_COPY, TARGET])
        self.assertEqual(ftp.files[DATA_COPY], b"new payload")
        self.assertEqual(ftp.files[TARGET], b"new payload")

    def test_corrupt_staging_changes_no_final_copy(self):
        ftp = FakeFTP(corrupt_staging=DATA_COPY + ".next")
        with self.assertRaises(self.install.SlopvisorError):
            self.install.install_payload(
                ftp, self.payload, (DATA_COPY, TARGET), self.sha)
        self.assertFalse([call for call in ftp.calls if call[0] == "rename"])
        self.assertEqual(ftp.files[DATA_COPY], b"old")
        self.assertEqual(ftp.files[TARGET], b"old")

    def test_alias_paths_publish_once_and_verify_both(self):
        ftp = FakeFTP(alias=True)
        result = self.install.install_payload(
            ftp, self.payload, (DATA_COPY, TARGET), self.sha)
        renames = [call for call in ftp.calls if call[0] == "rename"]
        self.assertEqual(len(renames), 1)
        self.assertEqual([item["remote"] for item in result], [DATA_COPY, TARGET])
        self.assertEqual(ftp.files[DATA_COPY], b"new payload")


if __name__ == "__main__":
    unittest.main()
