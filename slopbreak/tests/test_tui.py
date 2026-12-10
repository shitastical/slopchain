import queue
import sys
import tempfile
import threading
import time
import unittest
from pathlib import Path
from unittest import mock

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT))

import slopvisor_tui as tui  # noqa: E402


class TuiHelpersTest(unittest.TestCase):
    def test_parse_status_reads_the_cli_fields(self):
        data = tui.parse_status(
            "configured: 192.168.0.2\n"
            "firmware: 13.52 (slopkit payload: 13.52 only)\n"
            "slopkit 9103: up build-1\n"
            "GoldHEN FTP 2121: open\n"
            "klog 3232: closed\n"
        )
        self.assertEqual(data["configured"], "192.168.0.2")
        self.assertEqual(data["GoldHEN FTP 2121"], "open")
        self.assertEqual(data["slopkit 9103"], "up build-1")

    def test_build_command_puts_globals_before_the_subcommand(self):
        argv = tui.build_command("/tmp/config.toml", "10.0.0.5", ("setup",))
        self.assertEqual(argv[1], "-u")
        self.assertIn("--config", argv)
        self.assertLess(argv.index("--config"), argv.index("setup"))
        self.assertLess(argv.index("--host"), argv.index("setup"))
        self.assertEqual(argv[-1], "setup")

    def test_build_command_omits_an_empty_host(self):
        argv = tui.build_command("/tmp/config.toml", None, ("discover",))
        self.assertNotIn("--host", argv)

    def test_ensure_config_creates_once_and_never_overwrites(self):
        with tempfile.TemporaryDirectory() as tmp:
            target = Path(tmp) / "config.toml"
            notice = tui.ensure_config(target)
            self.assertIn("created", notice)
            self.assertTrue(target.is_file())
            target.write_text("# mine\n", encoding="utf-8")
            self.assertIsNone(tui.ensure_config(target))
            self.assertEqual(target.read_text(encoding="utf-8"), "# mine\n")

    @mock.patch.object(tui.subprocess, "run")
    def test_status_probe_does_not_steal_terminal_stdin(self, run):
        run.return_value = mock.Mock(
            returncode=0, stdout="configured: 192.168.0.2\n", stderr="")
        app = object.__new__(tui.App)
        app.config = Path("/tmp/config.toml")
        app.host = None
        app.events = queue.Queue()
        app._status_worker()
        self.assertIs(run.call_args.kwargs["stdin"], tui.subprocess.DEVNULL)

    @mock.patch.object(tui, "local_port_open", return_value=True)
    @mock.patch.object(tui, "watcher_pid", return_value=12345)
    @mock.patch.object(tui.App, "start_job")
    def test_setup_offers_to_stop_an_existing_watcher(self, start_job, _pid,
                                                       _port):
        app = object.__new__(tui.App)
        app.notice = None
        app.confirm = None
        app.pending_action = None
        app.pending_watcher_pid = None
        action = tui.ACTIONS[0]
        app.request_action(action)
        self.assertEqual(app.confirm, "replace_watcher")
        self.assertIs(app.pending_action, action)
        self.assertEqual(app.pending_watcher_pid, 12345)
        start_job.assert_not_called()

    @mock.patch.object(tui, "local_port_open", return_value=True)
    @mock.patch.object(tui, "watcher_pid", return_value=54321)
    @mock.patch.object(tui.App, "start_job")
    def test_auto_jailbreak_reports_when_it_is_already_running(self, start_job,
                                                               _pid, _port):
        app = object.__new__(tui.App)
        app.notice = None
        app.confirm = None
        app.pending_action = None
        app.pending_watcher_pid = None
        action = next(a for a in tui.ACTIONS
                      if a.command == ("watch",))
        app.request_action(action)
        self.assertIn("already running", app.notice or "")
        self.assertIsNone(app.confirm)
        start_job.assert_not_called()

    @mock.patch.object(tui, "port_listener_pid", return_value=777)
    @mock.patch.object(tui, "process_cmdline",
                       return_value=".venv/bin/python slopvisor.py --host 1.2.3.4 watch")
    def test_watcher_pid_requires_the_watch_command(self, _cmdline, _pid):
        self.assertEqual(tui.watcher_pid(8000), 777)

    @mock.patch.object(tui, "port_listener_pid", return_value=777)
    @mock.patch.object(tui, "process_cmdline",
                       return_value="python -m http.server 8000")
    def test_watcher_pid_ignores_other_servers(self, _cmdline, _pid):
        self.assertIsNone(tui.watcher_pid(8000))

    def test_wrap_text_keeps_words_and_explicit_breaks(self):
        self.assertEqual(tui.wrap_text("one two three", 7),
                         ["one two", "three"])
        self.assertEqual(tui.wrap_text("a\n\nb", 10), ["a", "", "b"])

    def test_strip_ansi(self):
        self.assertEqual(tui.strip_ansi("\x1b[32mready\x1b[0m"), "ready")

    def test_detects_the_unterminated_pin_prompt(self):
        self.assertTrue(tui.is_pin_prompt(
            "screenshot pairing is unavailable\n8-digit Add Device code: "))
        self.assertFalse(tui.is_pin_prompt("firmware: 13.52\n"))

    def test_child_pin_prompt_and_feedback(self):
        with tempfile.TemporaryDirectory() as tmp:
            child = Path(tmp) / "ask.py"
            child.write_text(
                "print('8-digit Add Device code: ', end='', flush=True)\n"
                "import sys\n"
                "print('accepted:' + sys.stdin.readline().strip(), flush=True)\n",
                encoding="utf-8",
            )
            job = tui.Job(tui.Action("fake", ("fake",), "fake"),
                          [sys.executable, str(child)])
            app = object.__new__(tui.App)
            app.events = queue.Queue()
            threading.Thread(target=app._read_job, args=(job,),
                             daemon=True).start()

            events = []
            deadline = time.monotonic() + 5
            while (time.monotonic() < deadline
                   and not any(event[0] == "pin" for event in events)):
                try:
                    events.append(app.events.get(timeout=0.2))
                except queue.Empty:
                    pass
            self.assertTrue(any(event[0] == "pin" for event in events))
            self.assertTrue(job.send_pin("12345678"))

            output = ""
            while time.monotonic() < deadline:
                try:
                    event = app.events.get(timeout=0.2)
                except queue.Empty:
                    continue
                if event[0] == "line":
                    output += event[1] + "\n"
                elif event[0] == "exit":
                    break
            self.assertIn("accepted:12345678", output)
            self.assertFalse(job.running)


if __name__ == "__main__":
    unittest.main()
