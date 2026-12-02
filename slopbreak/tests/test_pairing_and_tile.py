import ftplib
import io
import os
import socket
import sqlite3
import tempfile
import threading
import time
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


class BrowserStartPageTest(unittest.TestCase):
    def test_raw13g_rows_and_newest_history_become_local(self):
        with tempfile.TemporaryDirectory() as td:
            path = Path(td) / "webbrowser_history.db"
            con = sqlite3.connect(path)
            con.execute(
                "CREATE TABLE tbl_browserbookmark ("
                "id INTEGER PRIMARY KEY, title TEXT, url TEXT, "
                "lastaccess_time TEXT, update_time TEXT)")
            con.executemany(
                "INSERT INTO tbl_browserbookmark VALUES (?, ?, ?, ?, ?)",
                [
                    (1, "old", "https://example.test/",
                     "2026-01-01T00:00:00", "2026-01-01T00:00:00"),
                    (2, "RAW GAME", "https://raw13g.github.io/jb.html",
                     "2026-11-02T02:09:30", "2026-11-02T02:09:30"),
                ])
            con.commit()
            con.close()

            original = path.read_bytes()
            patched = autojb._browser_db_with_local_start(
                original, "http://192.168.0.7:8000/",
                "2026-12-02T02:00:00", newest=True)
            self.assertNotEqual(patched, original)

            check = Path(td) / "check.db"
            check.write_bytes(patched)
            con = sqlite3.connect(check)
            rows = list(con.execute(
                "SELECT title, url, lastaccess_time FROM tbl_browserbookmark "
                "ORDER BY id"))
            integrity = con.execute("PRAGMA integrity_check").fetchone()[0]
            con.close()

            self.assertEqual(integrity, "ok")
            self.assertEqual(rows[0][1], "https://example.test/")
            self.assertEqual(rows[1], ("Enable GoldHEN",
                                       "http://192.168.0.7:8000/",
                                       "2026-12-02T02:00:00"))


class NavigationTest(unittest.TestCase):
    class FakeConsole:
        def __init__(self, foreground=None):
            self.keys = []
            self.foreground = foreground

        def reconnect(self):
            pass

        def key(self, name):
            self.keys.append(name)

        def status(self):
            return {"running-app-titleid": self.foreground}

    def _open(self, foreground):
        cfg = autojb.Config()
        cfg.settle_seconds = 0.01
        cfg.key_delay_seconds = 0
        cfg.nav_delay_seconds = 0
        cfg.select_user_wait_seconds = 0
        console = self.FakeConsole(foreground)
        orchestrator = autojb.Orchestrator(cfg, console, None)
        autojb.set_state(page_requested_at=None)
        with mock.patch.object(autojb.time, "sleep", return_value=None):
            orchestrator.open_browser(select_user=False)
        return console.keys

    def test_cached_page_does_not_trigger_fallback(self):
        keys = self._open(None)
        self.assertEqual(keys[0], "right")
        self.assertNotIn("ps", keys)
        self.assertNotIn("back", keys)
        self.assertEqual(keys.count("left"), 0)
        self.assertEqual(keys.count("right"), 1)
        self.assertEqual(keys[-1], "enter")

    def test_wrong_foreground_app_triggers_fallback(self):
        keys = self._open("CUSA00001")
        self.assertGreaterEqual(keys.count("ps"), 1)
        self.assertNotIn("back", keys)
        self.assertEqual(keys[-1], "enter")
        self.assertEqual(keys.count("left"), 0)
        self.assertEqual(keys.count("right"), 2)

    def test_jail_hold_blocks_then_returns_on_close(self):
        server = socket.socket()
        server.bind(("127.0.0.1", 0))
        server.listen(1)
        port = server.getsockname()[1]

        def serve():
            conn, _ = server.accept()
            conn.sendall(b"220 test\r\n")
            time.sleep(0.05)
            conn.close()
            server.close()

        thread = threading.Thread(target=serve, daemon=True)
        thread.start()
        console = self.FakeConsole(None)
        console.host = "127.0.0.1"
        orchestrator = autojb.Orchestrator(autojb.Config(), console, None)
        started = time.monotonic()
        orchestrator.hold_jail(port)
        self.assertLess(time.monotonic() - started, 2.0)
        thread.join(timeout=2.0)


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
