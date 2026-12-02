import ftplib
import io
import os
import sqlite3
import tempfile
import unittest
from pathlib import Path
from unittest import mock

import autojb
import slopvisor


class BrowserTileTest(unittest.TestCase):
    def _db(self, directory: Path) -> Path:
        path = directory / "app.db"
        con = sqlite3.connect(path)
        con.execute(
            "CREATE TABLE tbl_appbrowse_test ("
            "titleId TEXT PRIMARY KEY, titleName TEXT, sortPriority INT, "
            "visible INT, parentFolderId TEXT, positionInFolder INT)")
        con.executemany(
            "INSERT INTO tbl_appbrowse_test VALUES (?, ?, ?, 1, NULL, NULL)",
            [
                ("NPXS39041", "Store", 6),
                ("SRCH00001", "Super Simple Package Installer", 8),
                ("NPXS20102", "Internet Browser", 10),
                ("NPXS20104", "Capture Gallery", 12),
            ])
        con.commit()
        return path

    def test_patch_table_renames_browser_in_place(self):
        with tempfile.TemporaryDirectory() as td:
            con = sqlite3.connect(self._db(Path(td)))
            try:
                first = autojb._patch_table(con, "tbl_appbrowse_test")
                con.commit()
                self.assertEqual(first, (2, 10, 0, 4, False, True))
                row = con.execute(
                    "SELECT titleName, sortPriority FROM tbl_appbrowse_test "
                    "WHERE titleId='NPXS20102'").fetchone()
                self.assertEqual(row, ("Enable GoldHEN", 10))
                second = autojb._patch_table(con, "tbl_appbrowse_test")
                self.assertEqual(second, (2, 10, 0, 4, False, False))
            finally:
                con.close()

    def test_patch_table_moves_browser_to_slot_3(self):
        with tempfile.TemporaryDirectory() as td:
            path = self._db(Path(td))
            con = sqlite3.connect(path)
            con.execute(
                "UPDATE tbl_appbrowse_test SET sortPriority=20 "
                "WHERE titleId='NPXS20102'")
            con.commit()
            try:
                first = autojb._patch_table(con, "tbl_appbrowse_test")
                con.commit()
                self.assertEqual(first, (3, 9, 0, 4, True, True))
                row = con.execute(
                    "SELECT titleName, sortPriority FROM tbl_appbrowse_test "
                    "WHERE titleId='NPXS20102'").fetchone()
                self.assertEqual(row, ("Enable GoldHEN", 9))
            finally:
                con.close()

    def test_patch_browser_slot_uploads_goldhen_icons(self):
        class FakeFTP:
            files = {}

            def connect(self, host, port, timeout=None):
                self.host = host

            def login(self):
                pass

            def storbinary(self, command, source):
                self.files[command.split(" ", 1)[1]] = source.read()

            def retrbinary(self, command, callback):
                path = command.split(" ", 1)[1]
                if path not in self.files:
                    raise ftplib.error_perm("550 missing")
                callback(self.files[path])

            def quit(self):
                pass

        with tempfile.TemporaryDirectory() as td:
            root = Path(td)
            db_path = self._db(root)
            original = db_path.read_bytes()
            icons = root / "icons"
            icons.mkdir()
            (icons / "GoldHEN.png").write_bytes(b"new-icon")
            (icons / "GoldHEN-4k.png").write_bytes(b"new-icon-4k")
            remote_db = "/system_data/priv/mms/app.db"
            FakeFTP.files = {remote_db: original}

            with mock.patch.object(autojb, "ftp_get_db",
                                   lambda host, port, timeout: (original, remote_db)), \
                    mock.patch.object(autojb.ftplib, "FTP", FakeFTP), \
                    mock.patch.object(autojb.Path, "home",
                                      return_value=root / "home"):
                report, icon_report, changed, patched = autojb.patch_browser_slot(
                    "192.0.2.2", icon_dir=icons)

            self.assertTrue(changed)
            self.assertTrue(all(item[2] for item in icon_report))
            self.assertEqual(FakeFTP.files[remote_db], patched)
            self.assertEqual(
                FakeFTP.files[autojb.BROWSER_REMOTE_ICON_DIR + "/icon0.png"],
                b"new-icon")
            self.assertEqual(
                FakeFTP.files[autojb.BROWSER_REMOTE_ICON_DIR + "/icon0_4k.png"],
                b"new-icon-4k")
            with tempfile.NamedTemporaryFile(suffix=".db", delete=False) as fh:
                fh.write(patched)
                check_path = fh.name
            try:
                con = sqlite3.connect(check_path)
                row = con.execute(
                    "SELECT titleName, sortPriority FROM tbl_appbrowse_test "
                    "WHERE titleId='NPXS20102'").fetchone()
                con.close()
            finally:
                os.unlink(check_path)
            self.assertEqual(row, ("Enable GoldHEN", 10))


class PairingTest(unittest.TestCase):
    class FakeAuto:
        def __init__(self):
            self.calls = []

        def do_pair(self, cfg, config_path, pin, credential, port, capture):
            self.calls.append(pin)
            return 0 if pin == "12345678" else 2

    def test_non_1352_prompts_for_tv_code(self):
        fake = self.FakeAuto()
        with mock.patch.object(slopvisor, "_autojb", return_value=fake), \
                mock.patch.object(slopvisor, "console_firmware",
                                  return_value="14.02"), \
                mock.patch("builtins.input", return_value="12345678"):
            rc = slopvisor.pair(object(), Path("/tmp/credentials.json"), "host")
        self.assertEqual(rc, 0)
        self.assertEqual(fake.calls, ["", "12345678"])

    def test_non_1352_no_auto_does_not_prompt(self):
        fake = self.FakeAuto()
        with mock.patch.object(slopvisor, "_autojb", return_value=fake), \
                mock.patch.object(slopvisor, "console_firmware",
                                  return_value="14.02"), \
                mock.patch("builtins.input",
                           side_effect=AssertionError("must not prompt")):
            rc = slopvisor.pair(object(), Path("/tmp/credentials.json"), "host",
                                auto=False)
        self.assertEqual(rc, 2)
        self.assertEqual(fake.calls, [""])

    def test_invalid_explicit_pin_is_rejected_before_login(self):
        fake = self.FakeAuto()
        with mock.patch.object(slopvisor, "_autojb", return_value=fake):
            rc = slopvisor.pair(object(), Path("/tmp/credentials.json"), "host",
                                pin="123")
        self.assertEqual(rc, 2)
        self.assertEqual(fake.calls, [])


if __name__ == "__main__":
    unittest.main()
