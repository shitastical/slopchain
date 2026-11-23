from __future__ import annotations

import socket
import threading
import time
import unittest
from unittest import mock

from ps4_slopvisor import console as console_module
from ps4_slopvisor.console import Config
from ps4_slopvisor.discovery import (FoundConsole, candidate_hosts, probe_host)


class _Fixture:
    """Tiny TCP listeners for the three ports used by probe_host."""

    def __init__(self, reply: bytes | None = None):
        self.reply = reply
        self.stop = threading.Event()
        self.sockets: list[socket.socket] = []
        self.threads: list[threading.Thread] = []

    def add(self) -> int:
        sock = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
        sock.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
        sock.bind(("127.0.0.1", 0))
        sock.listen(8)
        sock.settimeout(0.1)
        self.sockets.append(sock)
        thread = threading.Thread(target=self._serve, args=(sock,), daemon=True)
        thread.start()
        self.threads.append(thread)
        return sock.getsockname()[1]

    def _serve(self, sock: socket.socket) -> None:
        while not self.stop.is_set():
            try:
                conn, _ = sock.accept()
            except socket.timeout:
                continue
            except OSError:
                return
            try:
                if self.reply is not None:
                    conn.recv(64)
                    conn.sendall(self.reply)
            except OSError:
                pass
            finally:
                conn.close()

    def close(self) -> None:
        self.stop.set()
        for sock in self.sockets:
            sock.close()
        for thread in self.threads:
            thread.join(timeout=1)


class TestDiscovery(unittest.TestCase):
    def test_probe_requires_service_and_goldhen_port(self):
        fixture = _Fixture(reply=b"OK slopvisor-test 1 2\n")
        try:
            service = fixture.add()
            ftp = fixture.add()
            klog = fixture.add()
            found = probe_host("127.0.0.1", ports=(service, ftp, klog), timeout=0.4)
            self.assertIsNotNone(found)
            assert found is not None
            self.assertEqual(found.host, "127.0.0.1")
            self.assertTrue(found.ping)
            self.assertTrue(found.ftp)
            self.assertTrue(found.klog)
        finally:
            fixture.close()

        fixture = _Fixture()
        try:
            service = fixture.add()
            found = probe_host("127.0.0.1", ports=(service, 0, 0), timeout=0.2)
            self.assertIsNone(found)
        finally:
            fixture.close()

    def test_candidate_hosts_are_the_local_slash_24_without_self(self):
        hosts = candidate_hosts("192.168.0.7", local="192.168.0.7")
        self.assertIn("192.168.0.1", hosts)
        self.assertIn("192.168.0.4", hosts)
        self.assertNotIn("192.168.0.7", hosts)
        self.assertEqual(len(hosts), 253)

    def test_auto_host_uses_discovery(self):
        found = FoundConsole("192.168.0.4", ping=True, ftp=True, klog=True)
        with mock.patch.object(console_module, "discover_console", return_value=found):
            config = Config.from_env({"PS4_HOST": "auto"})
        self.assertEqual(config.host, "192.168.0.4")
        self.assertTrue(config.auto_host)

    def test_auto_host_failure_is_actionable(self):
        with mock.patch.object(console_module, "discover_console", return_value=None):
            with self.assertRaisesRegex(Exception, "PS4_HOST=auto"):
                Config.from_env({"PS4_HOST": "auto"})


if __name__ == "__main__":
    unittest.main()
