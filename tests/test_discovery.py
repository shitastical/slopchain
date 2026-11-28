from __future__ import annotations

import socket
import threading
import time
import unittest
from unittest import mock

from ps4_slopvisor import console as console_module
from ps4_slopvisor.client import Unreachable
from ps4_slopvisor.console import Config, Console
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

    def test_unset_host_defaults_to_discovery(self):
        found = FoundConsole("192.168.0.2", ping=True, ftp=True, klog=False,
                             goldhen=True)
        with mock.patch.object(console_module, "discover_console", return_value=found):
            config = Config.from_env({})
        self.assertEqual(config.host, "192.168.0.2")
        self.assertTrue(config.auto_host)

    def test_fixed_host_falls_back_to_discovery_when_moved(self):
        found = FoundConsole("192.168.0.2", ping=True, ftp=True, klog=True)
        with mock.patch.object(console_module, "discover_console", return_value=found):
            config = Config.from_env({"PS4_HOST": "192.168.0.4"})
            self.assertEqual(config.host, "192.168.0.4")
            self.assertFalse(config.auto_host)
            self.assertFalse(config.strict_host)
            console = Console(config)
            self.assertTrue(console.rediscover())
            self.assertEqual(console.config.host, "192.168.0.2")

    def test_strict_host_never_rediscovers(self):
        found = FoundConsole("192.168.0.2", ping=True, ftp=True, klog=True)
        with mock.patch.object(console_module, "discover_console", return_value=found):
            config = Config.from_env({"PS4_HOST": "192.168.0.4",
                                      "PS4_HOST_STRICT": "1"})
            self.assertTrue(config.strict_host)
            console = Console(config)
            self.assertFalse(console.rediscover())
            self.assertEqual(console.config.host, "192.168.0.4")

    def test_probe_finds_a_wedged_console_by_goldhen_banner(self):
        banner = _BannerFixture(b"220 GoldHEN FTP server v2.2\r\n")
        silent = _Fixture()
        try:
            service = silent.add()
            ftp = banner.port
            found = probe_host("127.0.0.1", ports=(service, ftp, 0), timeout=0.4)
            self.assertIsNotNone(found)
            assert found is not None
            self.assertTrue(found.goldhen)
            self.assertFalse(found.ping)
            self.assertGreaterEqual(found.fingerprint, 8)
        finally:
            silent.close()
            banner.close()

    def test_bare_service_port_is_not_enough(self):
        fixture = _Fixture()
        try:
            service = fixture.add()
            self.assertIsNone(
                probe_host("127.0.0.1", ports=(service, 0, 0), timeout=0.2))
        finally:
            fixture.close()

    def test_transport_failure_rediscovers_once(self):
        class _Flaky:
            calls = 0

            def ping(self):
                self.calls += 1
                if self.calls == 1:
                    raise Unreachable("console moved")
                return {"build": "b00046"}

        console = Console(Config(host="127.0.0.1", auto_host=True))
        flaky = _Flaky()
        console._service = flaky
        with mock.patch.object(console, "rediscover", return_value=True):
            self.assertEqual(console.client.ping(), {"build": "b00046"})
        self.assertEqual(flaky.calls, 2)

    def test_auto_host_failure_is_actionable(self):
        with mock.patch.object(console_module, "discover_console", return_value=None):
            with self.assertRaisesRegex(Exception, "PS4_HOST=auto"):
                Config.from_env({"PS4_HOST": "auto"})


class _BannerFixture:
    """A listener that sends a greeting immediately, like GoldHEN FTP."""

    def __init__(self, banner: bytes):
        self.stop = threading.Event()
        self.sock = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
        self.sock.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
        self.sock.bind(("127.0.0.1", 0))
        self.sock.listen(8)
        self.sock.settimeout(0.1)
        self.port = self.sock.getsockname()[1]
        self.thread = threading.Thread(target=self._serve, args=(banner,), daemon=True)
        self.thread.start()

    def _serve(self, banner: bytes) -> None:
        while not self.stop.is_set():
            try:
                conn, _ = self.sock.accept()
            except socket.timeout:
                continue
            except OSError:
                return
            try:
                conn.sendall(banner)
            except OSError:
                pass
            finally:
                conn.close()

    def close(self) -> None:
        self.stop.set()
        self.sock.close()
        self.thread.join(timeout=1)


if __name__ == "__main__":
    unittest.main()
