from __future__ import annotations

import unittest

from ps4_slopvisor.client import KlogClient, RemoteFile, SlopvisorError
from ps4_slopvisor.console import Config, Console


class FakeKlogSocket:
    def __init__(self, chunks):
        self.chunks = list(chunks)
        self.timeouts = []
        self.closed = False

    def settimeout(self, value):
        self.timeouts.append(value)

    def recv(self, size):
        if self.chunks:
            return self.chunks.pop(0)
        raise TimeoutError

    def close(self):
        self.closed = True


class TestKlog(unittest.TestCase):
    def test_reads_until_idle(self):
        sock = FakeKlogSocket([b"boot line\n", b"crash line\n"])
        client = KlogClient("127.0.0.1", 3232, timeout=2,
                            connect=lambda address, timeout: sock)
        self.assertEqual(client.read(), "boot line\ncrash line\n")
        self.assertTrue(sock.closed)


class StubFTP:
    def __init__(self, data=b"hello\n"):
        self.data = data

    def listdir(self, directory):
        return [RemoteFile(directory + "/b.log", "b.log", 6, 1),
                RemoteFile(directory + "/a.log", "a.log", 5, 2)]

    def download(self, path, max_bytes=None):
        if max_bytes is not None and len(self.data) > max_bytes:
            raise SlopvisorError("file too large")
        return self.data


class TestConsoleFiles(unittest.TestCase):
    def console(self, ftp):
        return Console(Config(host="127.0.0.1"), client=object(),
                       ftp_factory=lambda *args: ftp)

    def test_list_is_sorted(self):
        result = self.console(StubFTP()).listdir("/data/logs")
        self.assertEqual([entry["name"] for entry in result["entries"]],
                         ["a.log", "b.log"])

    def test_text_download_is_inline(self):
        result = self.console(StubFTP()).download("/data/logs/a.log")
        self.assertEqual(result["text"], "hello\n")
        self.assertFalse(result["truncated"])

    def test_binary_requires_save_to(self):
        console = self.console(StubFTP(b"\x00\x01"))
        with self.assertRaises(SlopvisorError):
            console.download("/data/logs/app.bin")


if __name__ == "__main__":
    unittest.main()
