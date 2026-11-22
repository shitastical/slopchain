from __future__ import annotations

import hashlib
import socketserver
import tempfile
import threading
import time
import unittest
from pathlib import Path

from ps4_slopvisor.client import ConsoleFTP, RemoteFile, ServiceClient
from ps4_slopvisor.console import Config, Console, button_mask, buttons_text


class TestButtons(unittest.TestCase):
    def test_named_and_chord(self):
        self.assertEqual(button_mask("cross"), 0x00004000)
        self.assertEqual(button_mask("x"), 0x00004000)
        self.assertEqual(button_mask("l1+cross"), 0x00004400)
        self.assertEqual(button_mask("0x80000"), 0x00080000)
        self.assertEqual(button_mask("share"), 0x00080000)
        self.assertEqual(button_mask("none"), 0)

    def test_unknown_rejected(self):
        with self.assertRaises(ValueError):
            button_mask("banana")

    def test_round_trip(self):
        self.assertEqual(buttons_text(button_mask("triangle+ps")), "triangle+ps")


class FakeService(socketserver.StreamRequestHandler):
    def handle(self):
        line = self.rfile.readline().decode().strip()
        if line == "PING":
            self.wfile.write(b"OK slopvisor-test 1234 42\n")
        elif line == "CAPS":
            self.wfile.write(b"OK core,pad,shot,install\n")
        elif line == "PUT /data/x 5":
            data = self.rfile.read(5)
            self.wfile.write(b"OK " + hashlib.sha256(data).hexdigest().encode() + b"\n")
        elif line.startswith("LOGS"):
            self.wfile.write(b"OK 2\none\ntwo\n.\n")
        else:
            self.wfile.write(b"ERR UNKNOWN_COMMAND 0x1\n")


class ServiceServer(socketserver.ThreadingTCPServer):
    allow_reuse_address = True
    daemon_threads = True


class TestServiceClient(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.server = ServiceServer(("127.0.0.1", 0), FakeService)
        cls.port = cls.server.server_address[1]
        cls.thread = threading.Thread(target=cls.server.serve_forever, daemon=True)
        cls.thread.start()

    @classmethod
    def tearDownClass(cls):
        cls.server.shutdown()
        cls.server.server_close()

    def test_ping_and_caps(self):
        client = ServiceClient("127.0.0.1", self.port, timeout=5)
        info = client.ping()
        self.assertEqual(info["build"], "slopvisor-test")
        self.assertEqual(info["pid"], 42)
        self.assertIn("pad", client.capabilities())

    def test_logs_and_put(self):
        client = ServiceClient("127.0.0.1", self.port, timeout=5)
        self.assertEqual(client.logs(2), ["one", "two"])
        with tempfile.TemporaryDirectory() as tmp:
            path = Path(tmp) / "x"
            path.write_bytes(b"hello")
            self.assertEqual(client.put("/data/x", path),
                             hashlib.sha256(b"hello").hexdigest())


class StubClient:
    def __init__(self):
        self.commands = []
        self.status_calls = 0

    def put(self, remote, path, timeout=None):
        self.commands.append(("PUT", remote, path.stat().st_size))
        return "deadbeef"

    def exchange(self, line, payload=None, timeout=None):
        self.commands.append(line)
        return b"TIMEOUT".decode()

    def command(self, line, timeout=None):
        self.commands.append(line)
        if line.startswith("INSTALL "):
            return "CUSA00001"
        if line.startswith("LAUNCH "):
            return "1"
        if line == "SHOT":
            return "SHOT 1300"
        if line.startswith("WAIT "):
            return "TIMEOUT"
        if line.startswith("STATUS "):
            self.status_calls += 1
            return "RUNNING 1 0" if self.status_calls == 1 else "STOPPED"
        return ""


class FakeFTP:
    def __init__(self):
        self.calls = 0

    def list_images(self, root, depth=2):
        self.calls += 1
        if self.calls == 1:
            return []
        return [RemoteFile(root + "/CUSA00001/shot.png", "shot.png", 8, time.time())]

    def download(self, path):
        return b"\x89PNG\r\n\x1a\nDATA"


class TestConsole(unittest.TestCase):
    def console(self, client=None, ftp=None):
        config = Config(host="127.0.0.1", port=9103)
        return Console(config, client=client or StubClient(),
                       ftp_factory=lambda *args: ftp or FakeFTP())

    def test_install_with_launch(self):
        client = StubClient()
        console = self.console(client)
        with tempfile.TemporaryDirectory() as tmp:
            pkg = Path(tmp) / "game.pkg"
            pkg.write_bytes(b"pkg")
            result = console.install(pkg, launch=True)
        self.assertEqual(result["title_id"], "CUSA00001")
        self.assertTrue(result["upload"]["remote"].endswith("game.pkg"))
        self.assertIn("INSTALL /data/pkg/game.pkg", client.commands)

    def test_wait_chunks_and_reports_stopped(self):
        client = StubClient()
        console = self.console(client)
        result = console.wait("CUSA00001", 1)
        self.assertEqual(result["outcome"], "exited")
        self.assertTrue(result["seen_running"])
        self.assertTrue(any(line.startswith("WAIT ") for line in client.commands))

    def test_screenshot_picks_new_file(self):
        console = self.console()
        shot = console.screenshot()
        self.assertEqual(shot.path, "/user/av_contents/photo/CUSA00001/shot.png")
        self.assertTrue(shot.data.startswith(b"\x89PNG"))
        self.assertEqual(shot.mime, "image/png")

    def test_pad_rejects_unknown(self):
        with self.assertRaises(ValueError):
            self.console().pad_tap("banana")


if __name__ == "__main__":
    unittest.main()
