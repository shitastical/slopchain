from __future__ import annotations

import tempfile
import unittest
from pathlib import Path

from ps4_slopvisor.client import SlopvisorError, Unreachable
from ps4_slopvisor.console import PAYLOAD_COPIES, Config, Console


class ReloadClient:
    def __init__(self, build="slopvisor-0.2.4", caps=("core", "reload"), activate=True):
        self.build = build
        self.caps = set(caps)
        self.activate = activate
        self.commands = []

    def ping(self):
        return {"build": self.build, "uptime_ms": 1, "pid": 7}

    def capabilities(self):
        return set(self.caps)

    def command(self, line, timeout=None):
        self.commands.append(line)
        if line == "RELOAD":
            if self.activate:
                self.build = "slopvisor-0.2.8"
            return "RELOAD 12345"
        raise AssertionError(f"unexpected command: {line}")


class ReloadFTP:
    def __init__(self, state="token=12345 state=exiting\n"):
        self.state = state
        self.uploads = {}
        self.calls = []

    def ensure_dir(self, path):
        self.calls.append(("mkdir", path))

    def upload(self, local, remote):
        self.uploads[remote] = Path(local).read_bytes()
        self.calls.append(("upload", remote))

    def download(self, path, max_bytes=None):
        if path in PAYLOAD_COPIES:
            return self.uploads[path]
        if path.startswith("/user/data/slopvisor/reload-state") or \
                path.startswith("/data/slopvisor/reload-state"):
            return self.state.encode()
        raise SlopvisorError(f"unexpected download: {path}")

    def read_text(self, path):
        if path.startswith("/user/data/slopvisor/reload-state") or \
                path.startswith("/data/slopvisor/reload-state"):
            return self.state
        return None


class FakeLoader:
    def __init__(self, fail=False):
        self.sent = None
        self.fail = fail

    def send(self, data):
        if self.fail:
            raise Unreachable("9090 refused the connection")
        self.sent = data
        return len(data)


class TestReload(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.TemporaryDirectory()
        self.addCleanup(self.tmp.cleanup)
        self.payload = Path(self.tmp.name) / "slopvisor.elf"
        self.payload.write_bytes(b"\x7fELF slopvisor-0.2.8 test")

    def console(self, client, ftp):
        return Console(Config(host="127.0.0.1"), client=client,
                       ftp_factory=lambda *args: ftp)

    def test_preflight_is_read_only_and_does_not_probe_9090(self):
        client = ReloadClient()
        ftp = ReloadFTP()
        loader = FakeLoader()
        result = self.console(client, ftp).reload(
            self.payload, allow_9090=False, loader=loader)
        self.assertTrue(result["ready"])
        self.assertFalse(result["sent_9090"])
        self.assertEqual(ftp.uploads, {})
        self.assertIsNone(loader.sent)
        self.assertIn("nothing was uploaded", result["note"])

    def test_live_payload_without_reload_is_rejected_before_ftp(self):
        client = ReloadClient(caps=("core",))
        ftp = ReloadFTP()
        with self.assertRaises(SlopvisorError) as ctx:
            self.console(client, ftp).reload(self.payload, allow_9090=True)
        self.assertIn("GoldHEN's payload menu", str(ctx.exception))
        self.assertEqual(ftp.uploads, {})

    def test_full_reload_uploads_both_copies_and_verifies_new_build(self):
        client = ReloadClient()
        ftp = ReloadFTP()
        loader = FakeLoader()
        result = self.console(client, ftp).reload(
            self.payload, allow_9090=True, loader=loader, timeout_seconds=5)
        self.assertTrue(result["activated"])
        self.assertEqual(loader.sent, self.payload.read_bytes())
        self.assertEqual(set(ftp.uploads), set(PAYLOAD_COPIES))
        self.assertEqual(len(result["uploaded"]), 2)
        self.assertIn("RELOAD", client.commands)

    def test_failed_thread_exit_never_touches_9090(self):
        client = ReloadClient()
        ftp = ReloadFTP("token=12345 state=failed errno=78\n")
        loader = FakeLoader()
        with self.assertRaises(SlopvisorError) as ctx:
            self.console(client, ftp).reload(
                self.payload, allow_9090=True, loader=loader)
        self.assertIn("9090 was not touched", str(ctx.exception))
        self.assertIsNone(loader.sent)

    def test_missing_exit_evidence_never_touches_9090(self):
        client = ReloadClient()
        ftp = ReloadFTP("token=999 state=exiting\n")
        loader = FakeLoader()
        with self.assertRaises(SlopvisorError) as ctx:
            self.console(client, ftp).reload(
                self.payload, allow_9090=True, loader=loader)
        self.assertIn("could not confirm", str(ctx.exception))
        self.assertIsNone(loader.sent)

    def test_send_failure_after_exit_reports_recovery(self):
        client = ReloadClient()
        ftp = ReloadFTP()
        loader = FakeLoader(fail=True)
        with self.assertRaises(SlopvisorError) as ctx:
            self.console(client, ftp).reload(
                self.payload, allow_9090=True, loader=loader)
        message = str(ctx.exception)
        self.assertIn("old payload exited", message)
        self.assertIn("Reboot", message)


if __name__ == "__main__":
    unittest.main()
