from __future__ import annotations

import unittest

from ps4_slopvisor.client import ConsoleFTP, MissingFile, RemoteFile


class FakeConsoleFTP(ConsoleFTP):
    def __init__(self, entries):
        self.entries = entries
        self.download_error = None

    def download(self, path):
        if self.download_error:
            raise self.download_error
        return b"line\n"

    def listdir(self, directory):
        return list(self.entries)


class TestMissingFile(unittest.TestCase):
    def test_read_text_returns_none_for_550(self):
        ftp = FakeConsoleFTP([])
        ftp.download_error = MissingFile("/data/GoldHEN/payloads.ini")
        self.assertIsNone(ftp.read_text("/data/GoldHEN/payloads.ini"))

    def test_read_text_does_not_hide_permission_errors(self):
        from ps4_slopvisor.client import ProtocolError
        ftp = FakeConsoleFTP([])
        ftp.download_error = ProtocolError("FTP RETR x: 550 Permission denied")
        with self.assertRaises(ProtocolError):
            ftp.read_text("/data/GoldHEN/payloads.ini")

    def test_exists_uses_parent_listing(self):
        ftp = FakeConsoleFTP([RemoteFile("/data/GoldHEN/payloads.ini",
                                         "payloads.ini", 10, 0)])
        self.assertTrue(ftp.exists("/data/GoldHEN/payloads.ini"))
        self.assertFalse(ftp.exists("/data/GoldHEN/other.ini"))


if __name__ == "__main__":
    unittest.main()
