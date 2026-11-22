from __future__ import annotations

import importlib.util
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
TARGET = "/user/data/payloads/slopvisor.elf"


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


if __name__ == "__main__":
    unittest.main()
