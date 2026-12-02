from __future__ import annotations

import ftplib
import unittest
from pathlib import PurePosixPath

from ps4_slopvisor.client import ConsoleFTP, ProtocolError


class FakeConn:
    def __init__(self, existing):
        self.dirs = set(existing)
        self.closed = False

    def mkd(self, path):
        if path in self.dirs:
            raise ftplib.error_perm("550 File exists")
        parent = str(PurePosixPath(path).parent)
        if parent not in self.dirs:
            raise ftplib.error_perm("550 Parent missing")
        self.dirs.add(path)

    def cwd(self, path):
        if path not in self.dirs:
            raise ftplib.error_perm("550 No such directory")

    def close(self):
        self.closed = True


class FakeFTP(ConsoleFTP):
    def __init__(self, existing):
        self.conn = FakeConn(existing)

    def _connect(self):
        return self.conn


class TestEnsureDir(unittest.TestCase):
    def test_creates_leaf_when_parent_exists(self):
        ftp = FakeFTP({"/", "/data", "/data/GoldHEN"})
        ftp.ensure_dir("/data/GoldHEN/payloads")
        self.assertIn("/data/GoldHEN/payloads", ftp.conn.dirs)
        self.assertTrue(ftp.conn.closed)

    def test_creates_missing_parents(self):
        ftp = FakeFTP({"/", "/data"})
        ftp.ensure_dir("/data/GoldHEN/payloads")
        self.assertIn("/data/GoldHEN", ftp.conn.dirs)
        self.assertIn("/data/GoldHEN/payloads", ftp.conn.dirs)

    def test_existing_directory_is_ok(self):
        ftp = FakeFTP({"/", "/data", "/data/GoldHEN", "/data/GoldHEN/payloads"})
        ftp.ensure_dir("/data/GoldHEN/payloads")

    def test_permission_failure_fails(self):
        ftp = FakeFTP({"/"})

        def denied(path):
            raise ftplib.error_perm("550 Permission denied")

        ftp.conn.mkd = denied
        with self.assertRaises(ProtocolError):
            ftp.ensure_dir("/data/GoldHEN/payloads")


if __name__ == "__main__":
    unittest.main()
