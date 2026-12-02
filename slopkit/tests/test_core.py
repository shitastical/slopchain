from __future__ import annotations

import argparse
import contextlib
import hashlib
import io
import json
import socketserver
import tempfile
import threading
import time
import unittest
import unittest.mock
from pathlib import Path

from ps4_slopvisor import __version__
from ps4_slopvisor.cli import cmd_doctor
from ps4_slopvisor.client import (ConsoleFTP, RemoteFile, ScreenshotError,
                                 ServerError, ServiceClient, Unreachable)
from ps4_slopvisor.console import (Config, Console, button_mask, buttons_text,
                                   checked_remote, checked_title, local_payload_build)
from ps4_slopvisor.client import SlopvisorError
from ps4_slopvisor.discovery import probe_host


class TestButtons(unittest.TestCase):
    def test_named_and_chord(self):
        self.assertEqual(button_mask("cross"), 0x00004000)
        self.assertEqual(button_mask("x"), 0x00004000)
        self.assertEqual(button_mask("l1+cross"), 0x00004400)
        self.assertEqual(button_mask("0x80000"), 0x00080000)
        self.assertEqual(button_mask("share"), 0x00000001)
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
        elif line == "SHOTINFO CUSA12345":
            self.wfile.write(b"OK SHOT 4 1700000000 "
                             b"/user/av_contents/photo/NPXS20001/CUSA12345/x.png\n")
        elif line.startswith("SHOTGET "):
            data = b"\x89PNG"
            self.wfile.write(b"OK SHOT 4 image/png\n" + data)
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

    def test_shot_info_and_get(self):
        client = ServiceClient("127.0.0.1", self.port, timeout=5)
        info = client.shot_info("CUSA12345")
        self.assertEqual(info["size"], 4)
        self.assertEqual(info["mtime"], 1700000000)
        self.assertTrue(info["path"].endswith("/x.png"))
        data, mime = client.shot_get(info["path"])
        self.assertEqual(data, b"\x89PNG")
        self.assertEqual(mime, "image/png")

    def test_command_line_breaks_are_rejected_before_connect(self):
        client = ServiceClient("127.0.0.1", 1, timeout=1)
        for line in ("PING\nLOGS", "PING\rLOGS", "PING\x00"):
            with self.assertRaises(SlopvisorError):
                client.exchange(line)
        with self.assertRaises(SlopvisorError):
            client.shot_get("/user/av_contents/photo/x\nRETR")


class TestPathPolicy(unittest.TestCase):
    def test_parent_segments_cannot_reach_protected_tree(self):
        for path in ("/data/foo/../../data/acnh/game",
                     "/data/./x/../acnh",
                     "/user/data/../../data/acnh"):
            with self.assertRaises(SlopvisorError, msg=path):
                checked_remote(path)
        self.assertEqual(checked_remote("/data/tmp/../game"), "/data/game")

    def test_control_characters_and_relative_paths_are_rejected(self):
        for path in ("data/x", "/data/x\nRETR y", "/data/" + "a" * 600):
            with self.assertRaises(SlopvisorError, msg=path[:30]):
                checked_remote(path)

    def test_title_ids_cannot_inject_protocol_arguments(self):
        self.assertEqual(checked_title("CUSA12345"), "CUSA12345")
        for title in ("CUSA12345\nLOGS", "cusa12345", "CUSA1234", " CUSA12345"):
            with self.assertRaises(SlopvisorError, msg=title):
                checked_title(title)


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


class PadUnavailableClient(StubClient):
    def command(self, line, timeout=None):
        if line.startswith("PAD TAP"):
            raise ServerError("PAD_UNAVAILABLE", "0x1", "ERR PAD_UNAVAILABLE 0x1")
        return super().command(line, timeout)


class FakeFTP:
    def __init__(self):
        self.calls = 0

    def listdir(self, path):
        names = ("CUSA00001", "NPXS20001")
        return [RemoteFile(f"{path}/{name}", name, 512, 0.0) for name in names]

    def list_images(self, root, depth=2):
        self.calls += 1
        self.roots = getattr(self, "roots", []) + [root]
        if self.calls <= 2:
            return []
        return [RemoteFile(root + "/370/shot.jpg", "shot.jpg", 8, time.time())]

    def download(self, path, max_bytes=None):
        return b"\x89PNG\r\n\x1a\nDATA"


class RecordingFTP(FakeFTP):
    def __init__(self):
        super().__init__()
        self.uploads = {}

    def upload(self, local, remote):
        self.uploads[remote] = Path(local).read_bytes()

    def download(self, path, max_bytes=None):
        return self.uploads[path]


class UploadFallbackClient(StubClient):
    def put(self, remote, path, timeout=None):
        raise Unreachable("service down")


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

    def test_upload_falls_back_to_ftp_when_service_is_down(self):
        ftp = RecordingFTP()
        console = self.console(UploadFallbackClient(), ftp)
        with tempfile.TemporaryDirectory() as tmp:
            path = Path(tmp) / "recovery.elf"
            path.write_bytes(b"recovery-payload")
            result = console.upload(path, "/data/payloads/slopvisor.elf")
        self.assertEqual(result["transport"], "ftp")
        self.assertEqual(result["sha256"], hashlib.sha256(b"recovery-payload").hexdigest())
        self.assertEqual(ftp.uploads["/data/payloads/slopvisor.elf"], b"recovery-payload")

    def test_launch_is_direct_and_never_sends_thread_mode(self):
        client = StubClient()
        self.assertEqual(self.console(client).launch("CUSA00001"), 1)
        self.assertIn("LAUNCH CUSA00001", client.commands)
        self.assertFalse(any(cmd.startswith("LAUNCHT") for cmd in client.commands))

    def test_wait_chunks_and_reports_stopped(self):
        client = StubClient()
        console = self.console(client)
        result = console.wait("CUSA00001", 1)
        self.assertEqual(result["outcome"], "exited")
        self.assertTrue(result["seen_running"])
        self.assertTrue(any(line.startswith("WAIT ") for line in client.commands))

    def test_screenshot_picks_new_file(self):
        ftp = FakeFTP()
        console = self.console(ftp=ftp)
        shot = console.screenshot(title_id="CUSA00001")
        self.assertIn("/user/av_contents/photo/NPXS20001/CUSA00001", ftp.roots)
        self.assertIn("/user/av_contents/photo/NPXS20001/NPXS20001", ftp.roots)
        self.assertTrue(shot.path.endswith("/370/shot.jpg"))
        self.assertTrue(shot.data.startswith(b"\x89PNG"))
        self.assertEqual(shot.mime, "image/png")

    def test_share_bit_is_one_not_r1(self):
        self.assertEqual(button_mask("share"), 0x00000001)
        self.assertEqual(button_mask("ps"), 0x00010000)
        self.assertEqual(button_mask("touchpad"), 0x00100000)

    def test_screenshot_pad_unavailable_is_not_reported_as_missing_shot(self):
        with self.assertRaises(ScreenshotError) as ctx:
            self.console(PadUnavailableClient()).screenshot()
        message = str(ctx.exception)
        self.assertIn("virtual pad", message)
        self.assertNotIn("no SHOT", message)

    def test_pad_rejects_unknown(self):
        with self.assertRaises(ValueError):
            self.console().pad_tap("banana")

    def test_console_actions_reject_bad_title_before_any_command(self):
        client = StubClient()
        console = self.console(client)
        for action in (lambda: console.launch("CUSA12345\nLOGS"),
                       lambda: console.status("CUSA12345 extra"),
                       lambda: console.kill("CUSA12345\n")):
            with self.assertRaises(SlopvisorError):
                action()
        self.assertEqual(client.commands, [])

    def test_cloud_session_refuses_owner_operations_at_the_console_layer(self):
        client = StubClient()
        console = Console(Config(host="127.0.0.1", port=9103), client=client,
                          cloud_session=True,
                          ftp_factory=lambda *args: FakeFTP())
        for action in (lambda: console.kill(app_id=1),
                       lambda: console.logs(),
                       lambda: console.bgft(),
                       lambda: console.listdir("/data"),
                       lambda: console.install("game.pkg"),
                       lambda: console.uninstall("CUSA00001"),
                       lambda: console.upload("payload.elf"),
                       lambda: console.screenshot(save_to="shot.png")):
            with self.assertRaises(SlopvisorError):
                action()
        self.assertEqual(client.commands, [])


class TestDiscovery(unittest.TestCase):
    def test_ping_is_preferred_over_a_bare_service_connect(self):
        probes = []

        def tcp(host, port, timeout):
            probes.append(port)
            return port in (2121, 3232)

        with unittest.mock.patch("ps4_slopvisor.discovery._ping", return_value=True), \
             unittest.mock.patch("ps4_slopvisor.discovery._tcp_open", side_effect=tcp):
            found = probe_host("192.0.2.10")
        self.assertIsNotNone(found)
        self.assertTrue(found.ping)
        self.assertNotIn(9103, probes)

    def test_unresponsive_service_is_still_a_candidate(self):
        with unittest.mock.patch("ps4_slopvisor.discovery._ping", return_value=False), \
             unittest.mock.patch("ps4_slopvisor.discovery._tcp_open", return_value=True):
            found = probe_host("192.0.2.11")
        self.assertIsNotNone(found)
        self.assertFalse(found.ping)


class FakeDoctorConsole:
    def __init__(self, build):
        self.config = Config(host="127.0.0.1")
        self.build = build

    def info(self):
        local = local_payload_build()
        return {"build": self.build, "pid": 1,
                "capabilities": ["core", "pad", "shot"],
                "local_payload_build": local,
                "build_matches_local": self.build == local}

    def _images(self):
        return []


class TestDoctor(unittest.TestCase):
    def run_doctor(self, build):
        args = argparse.Namespace(host=None, port=None, ftp_port=None, json=True)
        fake = FakeDoctorConsole(build)
        output = io.StringIO()
        with unittest.mock.patch("ps4_slopvisor.cli._console", return_value=fake), \
             contextlib.redirect_stdout(output):
            code = cmd_doctor(args)
        return code, json.loads(output.getvalue())

    def test_stale_build_fails(self):
        code, result = self.run_doctor("slopvisor-0.0.1")
        self.assertEqual(code, 1)
        checks = {item["check"]: item for item in result["checks"]}
        self.assertFalse(checks["build"]["ok"])
        self.assertTrue(checks["payload"]["ok"])
        self.assertNotEqual(result["live_build"], result["local_build"])

    def test_matching_build_passes(self):
        local = local_payload_build()
        self.assertIsNotNone(local)
        code, result = self.run_doctor(local)
        self.assertEqual(code, 0)
        checks = {item["check"]: item for item in result["checks"]}
        self.assertTrue(checks["build"]["ok"])


class TestPayloadVersion(unittest.TestCase):
    def test_payload_matches_build_counter(self):
        self.assertEqual(local_payload_build(), f"slopvisor-{__version__}")
        self.assertRegex(__version__, r"^b\d{5}$")


if __name__ == "__main__":
    unittest.main()
