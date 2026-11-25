from __future__ import annotations

import tempfile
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
        self.calls = []

    def listdir(self, directory):
        return [RemoteFile(directory + "/b.log", "b.log", 6, 1),
                RemoteFile(directory + "/a.log", "a.log", 5, 2)]

    def download(self, path, max_bytes=None):
        if max_bytes is not None and len(self.data) > max_bytes:
            raise SlopvisorError("file too large")
        return self.data

    def ensure_dir(self, path):
        self.calls.append(("mkdir", path))

    def delete_file(self, path):
        self.calls.append(("delete", path))

    def rename(self, source, destination):
        self.calls.append(("rename", source, destination))

    def rmdir(self, path):
        self.calls.append(("rmdir", path))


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

    def test_bgft_reply_parses_arena_pair(self):
        class StubClient:
            def exchange(self, command, timeout=None):
                return ("OK bgft ready started=1 init=0x00000000 register=1 "
                        "probe=1 arena=0x584000/1048576")
        result = Console(Config(host="127.0.0.1"), client=StubClient()).bgft()
        self.assertTrue(result["ready"])
        self.assertEqual(result["init"], 0)
        self.assertEqual(result["arena"], [0x584000, 1048576])

    def test_download_to_disk_defaults_to_the_large_cap(self):
        # A 2 MiB file must not hit the old 1 MiB default once save_to is set.
        data = b"\x00" * (2 * 1024 * 1024)
        with tempfile.TemporaryDirectory() as tmp:
            result = self.console(StubFTP(data)).download("/data/lib.sprx", save_to=tmp)
        self.assertEqual(result["bytes"], len(data))

    def test_file_mutations(self):
        ftp = StubFTP()
        console = self.console(ftp)
        console.mkdir("/data/pkg/new")
        console.move("/data/pkg/a.pkg", "/data/pkg/b.pkg")
        console.delete("/data/pkg/b.pkg")
        console.rmdir("/data/pkg/new")
        self.assertEqual(ftp.calls, [("mkdir", "/data/pkg/new"),
                                     ("rename", "/data/pkg/a.pkg", "/data/pkg/b.pkg"),
                                     ("delete", "/data/pkg/b.pkg"),
                                     ("rmdir", "/data/pkg/new")])

    def test_protected_acnh_paths_are_rejected(self):
        console = self.console(StubFTP())
        for path in ("/data/acnh/save.dat", "/user/data/acnh/save.dat",
                     "/data/acnh/../acnh/save.dat"):
            with self.assertRaises(SlopvisorError):
                console.download(path)
        with self.assertRaises(SlopvisorError):
            console.upload("/tmp/x", "/data/acnh/x")


if __name__ == "__main__":
    unittest.main()
