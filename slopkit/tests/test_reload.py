from __future__ import annotations

import hashlib
import tempfile
import unittest
from pathlib import Path

from ps4_slopvisor.client import ReloadError, SlopvisorError, Unreachable
from ps4_slopvisor.console import (AUTORUN_PAYLOAD, PAYLOAD_COPIES, Config,
                                   Console, payload_build_bytes)


OLD = b"\x7fELF slopvisor-0.2.8 old-payload"
CANDIDATE = b"\x7fELF slopvisor-0.3.0 candidate-payload"
OLD_BUILD = "slopvisor-0.2.8"
NEW_BUILD = "slopvisor-0.3.0"


class TestBuildString(unittest.TestCase):
    def test_accepts_build_numbers_and_legacy_versions(self):
        self.assertEqual(payload_build_bytes(b"\x7fELF slopvisor-b00041 tail"),
                         "slopvisor-b00041")
        self.assertEqual(payload_build_bytes(b"\x7fELF slopvisor-0.4.0 tail"),
                         "slopvisor-0.4.0")
        self.assertIsNone(payload_build_bytes(b"\x7fELF no build here"))


class ReloadClient:
    def __init__(self, build=OLD_BUILD, caps=("core", "reload"),
                 candidate_build=NEW_BUILD, commit_fail=False,
                 abort_fail=False):
        self.build = build
        self.caps = set(caps)
        self.candidate_build = candidate_build
        self.commit_fail = commit_fail
        self.abort_fail = abort_fail
        self.commands = []
        self.ftp = None

    def ping(self):
        return {"build": self.build, "uptime_ms": 1, "pid": 7}

    def capabilities(self):
        return set(self.caps)

    def activate_candidate(self):
        self.build = self.candidate_build
        self.caps |= {"commit", "promote", "abort", "state"}

    def activate_fallback(self):
        self.build = OLD_BUILD
        self.caps = {"core", "reload"}

    def command(self, line, timeout=None):
        self.commands.append(line)
        if line == "RELOAD":
            return "RELOAD 12345"
        if line.startswith("COMMIT "):
            if self.commit_fail:
                raise SlopvisorError("COMMIT state write failed")
            parts = line.split()
            return f"COMMIT {self.build} {parts[2]}"
        if line.startswith("PROMOTE "):
            parts = line.split()
            return f"PROMOTE {self.build} {parts[2]}"
        if line == "STATE":
            return (f"STATE build={self.build} pid=7 role=candidate "
                    "token=12345 committed=1 promoted=1 commit=" + "a" * 64)
        if line.startswith("ABORT "):
            if self.abort_fail:
                raise SlopvisorError("ABORT failed")
            if self.ftp is not None:
                self.ftp.set_state("999", "token=999 state=exiting errno=0\n")
            return "ABORT 999"
        raise AssertionError(f"unexpected command: {line}")


class ReloadFTP:
    def __init__(self, live=OLD, state="token=12345 state=exiting errno=0\n",
                 alias=False):
        self.alias = alias
        self.files = {self._path(path): live for path in PAYLOAD_COPIES}
        self.states = {"/user/data/slopvisor/reload-state": state}
        self.calls = []
        self.rename_fail = False

    def _path(self, path):
        if self.alias and path.startswith("/user/data/payloads/"):
            return "/data/payloads/" + path.removeprefix("/user/data/payloads/")
        return path

    def ensure_dir(self, path):
        self.calls.append(("mkdir", path))

    def upload(self, local, remote):
        self.files[self._path(remote)] = Path(local).read_bytes()
        self.calls.append(("upload", remote))

    def download(self, path, max_bytes=None):
        path = self._path(path)
        if path in self.files:
            data = self.files[path]
            if max_bytes is not None and len(data) > max_bytes:
                raise SlopvisorError(f"{path} exceeds {max_bytes} bytes")
            return data
        text = self.read_text(path)
        if text is not None:
            return text.encode()
        raise SlopvisorError(f"missing: {path}")

    def read_text(self, path):
        if path in self.states:
            return self.states[path]
        return None

    def set_state(self, token, text):
        self.states["/user/data/slopvisor/reload-state"] = text

    def rename(self, source, destination):
        if self.rename_fail:
            raise SlopvisorError("RNTO failed")
        source, destination = self._path(source), self._path(destination)
        self.files[destination] = self.files.pop(source)
        self.calls.append(("rename", source, destination))

    def put_text(self, path, text):
        self.states[path] = text


class FakeLoader:
    def __init__(self, client, plan=("activate",), fail=False):
        self.client = client
        self.plan = list(plan)
        self.fail = fail
        self.sent = []

    def send(self, data):
        if self.fail:
            raise Unreachable("9090 refused the connection")
        self.sent.append(data)
        action = self.plan.pop(0) if self.plan else "noop"
        if action == "activate":
            self.client.activate_candidate()
        elif action == "fallback":
            self.client.activate_fallback()
        elif action != "noop":
            raise AssertionError(f"bad loader action: {action}")
        return len(data)


class TestReload(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.TemporaryDirectory()
        self.addCleanup(self.tmp.cleanup)
        self.payload = Path(self.tmp.name) / "slopvisor.elf"
        self.payload.write_bytes(CANDIDATE)

    def console(self, client, ftp):
        client.ftp = ftp
        return Console(Config(host="127.0.0.1"), client=client,
                       ftp_factory=lambda *args: ftp)

    def seed_marker(self, ftp, token="12345", path="/user/data/slopvisor/handoff"):
        ftp.put_text(path, f"token={token} fd=24 port=9103 mode=normal\n")

    def seed_claim(self, ftp, token="12345"):
        ftp.put_text("/user/data/slopvisor/claim",
                     f"token={token} pid=46 build={NEW_BUILD} mode=normal\n")

    def test_preflight_is_read_only_and_verifies_last_good(self):
        client = ReloadClient()
        ftp = ReloadFTP()
        loader = FakeLoader(client)
        result = self.console(client, ftp).reload(
            self.payload, allow_9090=False, loader=loader)
        self.assertTrue(result["ready"])
        self.assertFalse(result["sent_9090"])
        self.assertEqual(result["last_good"]["build"], OLD_BUILD)
        self.assertEqual(ftp.files[AUTORUN_PAYLOAD], OLD)
        self.assertFalse([c for c in ftp.calls if c[0] == "upload"])
        self.assertIsNone(loader.sent or None)
        self.assertIn("nothing was uploaded", result["note"])

    def test_live_payload_without_reload_is_rejected_before_send(self):
        client = ReloadClient(caps=("core",))
        ftp = ReloadFTP()
        loader = FakeLoader(client)
        with self.assertRaises(SlopvisorError) as ctx:
            self.console(client, ftp).reload(
                self.payload, allow_9090=True, loader=loader)
        self.assertIn("GoldHEN's payload menu", str(ctx.exception))
        self.assertEqual(loader.sent, [])
        self.assertFalse([c for c in ftp.calls if c[0] == "upload"])

    def test_full_transaction_commits_promotes_and_replaces_both_copies(self):
        client = ReloadClient()
        ftp = ReloadFTP()
        loader = FakeLoader(client)
        result = self.console(client, ftp).reload(
            self.payload, allow_9090=True, loader=loader, timeout_seconds=5)
        self.assertTrue(result["activated"])
        self.assertTrue(result["committed"])
        self.assertTrue(result["promoted"])
        self.assertTrue(result["ready"])
        self.assertFalse(result["rolled_back"])
        self.assertEqual(loader.sent, [CANDIDATE])
        self.assertEqual(len(result["uploaded"]), 2)
        self.assertEqual(ftp.files[AUTORUN_PAYLOAD], CANDIDATE)
        self.assertEqual(ftp.files[PAYLOAD_COPIES[0]], CANDIDATE)
        self.assertTrue(any(c[0] == "rename" for c in ftp.calls))
        self.assertIn("COMMIT 12345 " + hashlib.sha256(CANDIDATE).hexdigest(),
                      client.commands)
        self.assertIn("PROMOTE 12345 " + hashlib.sha256(CANDIDATE).hexdigest(),
                      client.commands)

    def test_failed_thread_exit_never_touches_9090(self):
        client = ReloadClient()
        ftp = ReloadFTP(state="token=12345 state=failed errno=78\n")
        loader = FakeLoader(client)
        with self.assertRaises(SlopvisorError) as ctx:
            self.console(client, ftp).reload(
                self.payload, allow_9090=True, loader=loader)
        self.assertIn("9090 was not touched", str(ctx.exception))
        self.assertEqual(loader.sent, [])

    def test_aborted_handoff_keeps_old_generation_serving(self):
        client = ReloadClient()
        ftp = ReloadFTP(state="token=12345 state=aborted errno=5\n")
        loader = FakeLoader(client)
        with self.assertRaises(SlopvisorError) as ctx:
            self.console(client, ftp).reload(
                self.payload, allow_9090=True, loader=loader)
        self.assertIn("still serving", str(ctx.exception))
        self.assertEqual(loader.sent, [])

    def test_missing_exit_evidence_never_touches_9090(self):
        client = ReloadClient()
        ftp = ReloadFTP(state="token=999 state=exiting\n")
        loader = FakeLoader(client)
        with self.assertRaises(SlopvisorError) as ctx:
            self.console(client, ftp).reload(
                self.payload, allow_9090=True, loader=loader)
        self.assertIn("could not confirm", str(ctx.exception))
        self.assertEqual(loader.sent, [])

    def test_send_failure_after_exit_reports_manual_recovery(self):
        client = ReloadClient()
        ftp = ReloadFTP()
        loader = FakeLoader(client, fail=True)
        with self.assertRaises(SlopvisorError) as ctx:
            self.console(client, ftp).reload(
                self.payload, allow_9090=True, loader=loader)
        message = str(ctx.exception)
        self.assertIn("old payload exited", message)
        self.assertIn("Reboot", message)
        self.assertEqual(loader.sent, [])

    def test_candidate_that_never_claims_is_automatically_rolled_back(self):
        client = ReloadClient()
        ftp = ReloadFTP()
        self.seed_marker(ftp)
        loader = FakeLoader(client, plan=("noop", "fallback"))
        result = self.console(client, ftp).reload(
            self.payload, allow_9090=True, loader=loader, timeout_seconds=5)
        self.assertTrue(result["rolled_back"])
        self.assertFalse(result["activated"])
        self.assertFalse(result["promoted"])
        self.assertEqual(result["rollback_build"], OLD_BUILD)
        self.assertEqual(loader.sent, [CANDIDATE, OLD])
        self.assertEqual(ftp.files[AUTORUN_PAYLOAD], OLD)
        self.assertFalse([c for c in ftp.calls if c[0] == "upload"])
        self.assertIn("never claimed", result["note"])

    def test_claim_without_an_answer_is_never_overwritten(self):
        client = ReloadClient()
        ftp = ReloadFTP()
        self.seed_marker(ftp)
        self.seed_claim(ftp)
        loader = FakeLoader(client, plan=("noop",))
        with self.assertRaises(ReloadError) as ctx:
            self.console(client, ftp).reload(
                self.payload, allow_9090=True, loader=loader, timeout_seconds=5)
        self.assertTrue(ctx.exception.result["manual_recovery_required"])
        self.assertEqual(loader.sent, [CANDIDATE])
        self.assertIn("claimed the listener", str(ctx.exception))

    def test_commit_failure_aborts_and_restores_last_good(self):
        client = ReloadClient(commit_fail=True)
        ftp = ReloadFTP()
        loader = FakeLoader(client, plan=("activate", "fallback"))
        result = self.console(client, ftp).reload(
            self.payload, allow_9090=True, loader=loader, timeout_seconds=5)
        self.assertTrue(result["activated"])
        self.assertFalse(result["committed"])
        self.assertTrue(result["rolled_back"])
        self.assertEqual(result["rollback_build"], OLD_BUILD)
        self.assertIn("ABORT 12345", client.commands)
        self.assertEqual(loader.sent, [CANDIDATE, OLD])
        self.assertFalse([c for c in ftp.calls if c[0] == "upload"])

    def test_commit_and_abort_failure_requires_manual_recovery(self):
        client = ReloadClient(commit_fail=True, abort_fail=True)
        ftp = ReloadFTP()
        loader = FakeLoader(client, plan=("activate",))
        with self.assertRaises(ReloadError) as ctx:
            self.console(client, ftp).reload(
                self.payload, allow_9090=True, loader=loader, timeout_seconds=5)
        self.assertTrue(ctx.exception.result["manual_recovery_required"])
        self.assertTrue(ctx.exception.result["activated"])
        self.assertEqual(loader.sent, [CANDIDATE])
        self.assertFalse([c for c in ftp.calls if c[0] == "upload"])

    def test_alias_payload_paths_publish_once_and_promote(self):
        client = ReloadClient()
        ftp = ReloadFTP(alias=True)
        loader = FakeLoader(client)
        result = self.console(client, ftp).reload(
            self.payload, allow_9090=True, loader=loader, timeout_seconds=5)
        self.assertTrue(result["promoted"])
        self.assertEqual(len(result["uploaded"]), 2)
        self.assertEqual(ftp.download(AUTORUN_PAYLOAD), CANDIDATE)
        self.assertEqual(
            len([call for call in ftp.calls if call[0] == "rename"]), 1)

    def test_install_failure_keeps_candidate_live_and_does_not_promote(self):
        client = ReloadClient()
        ftp = ReloadFTP()
        ftp.rename_fail = True
        loader = FakeLoader(client, plan=("activate",))
        with self.assertRaises(ReloadError) as ctx:
            self.console(client, ftp).reload(
                self.payload, allow_9090=True, loader=loader, timeout_seconds=5)
        self.assertTrue(ctx.exception.result["activated"])
        self.assertTrue(ctx.exception.result["committed"])
        self.assertFalse(ctx.exception.result["promoted"])
        self.assertIn("install_error", ctx.exception.result)
        self.assertNotIn("PROMOTE", " ".join(client.commands))
        self.assertEqual(ftp.files[AUTORUN_PAYLOAD], OLD)

    def test_activation_without_last_good_is_refused(self):
        client = ReloadClient()
        ftp = ReloadFTP()
        for path in PAYLOAD_COPIES:
            del ftp.files[path]
        loader = FakeLoader(client)
        preflight = self.console(client, ftp).reload(
            self.payload, allow_9090=False, loader=loader)
        self.assertFalse(preflight["ready"])
        with self.assertRaises(SlopvisorError) as ctx:
            self.console(client, ftp).reload(
                self.payload, allow_9090=True, loader=loader)
        self.assertIn("verified last-good", str(ctx.exception))
        self.assertEqual(loader.sent, [])
        self.assertFalse([c for c in ftp.calls if c[0] == "upload"])


if __name__ == "__main__":
    unittest.main()
