from __future__ import annotations

import unittest

from ps4_slopvisor.console import Screenshot
from ps4_slopvisor.mcp import TOOLS, execute_tool


class FakeConsole:
    """Just enough surface to prove every handler dispatches without raising."""

    def info(self):
        return {"build": "test", "pid": 1}

    def launch(self, title):
        return 1

    def kill(self, title=None, app_id=None):
        return {"app_id": 1}

    def status(self, title):
        return {"title_id": title, "running": False}

    def wait(self, title, timeout_seconds=60):
        return {"title_id": title, "outcome": "not_running"}

    def bgft(self):
        return {"ready": True, "started": 1, "init": 0}

    def install(self, local, remote=None, launch=None, wait_seconds=0, skip_upload=False):
        return {"title_id": "CUSA00001", "installed": True}

    def uninstall(self, title):
        return {"title_id": title, "uninstalled": True}

    def upload(self, local, remote=None):
        return {"remote": remote, "sha256": "deadbeef"}

    def logs(self, lines=100):
        return ["line"]

    def klog(self, max_bytes=65536, timeout=None, duration=None):
        return {"text": "log"}

    def listdir(self, remote="/data", limit=500):
        return {"remote": remote, "entries": []}

    def download(self, remote, save_to=None, max_bytes=1024):
        return {"remote": remote, "text": "hello"}

    def mkdir(self, remote):
        return {"remote": remote, "created": True}

    def move(self, source, destination):
        return {"source": source, "destination": destination, "moved": True}

    def delete(self, remote):
        return {"remote": remote, "deleted": True}

    def rmdir(self, remote):
        return {"remote": remote, "removed": True}

    def pad_connect(self, user_id=1, assign=True):
        return {"connected": True}

    def pad_disconnect(self):
        return {"connected": False}

    def pad_status(self):
        return {"connected": True}

    def pad_tap(self, buttons="cross", duration_ms=150):
        return {"buttons": buttons}

    def pad_set(self, **state):
        return state

    def pad_run(self, duration_ms=1000):
        return {"duration_ms": duration_ms}

    def pad_neutral(self):
        return {"buttons": "none"}

    def screenshot(self, save_to=None, title_id=None):
        return Screenshot("/user/av_contents/photo/CUSA00001/test.png",
                          b"\x89PNG\r\n\x1a\n", "image/png")

    def reload(self, local=None, allow_9090=False, loader_port=9090,
               timeout_seconds=20):
        return {"activated": True, "sent_9090": allow_9090}

    def boot(self, local=None, allow_9090=False, loader_port=9090,
             timeout_seconds=30):
        return {"activated": True, "sent_9090": allow_9090}


SAMPLES = {
    "slopvisor_console_info": {},
    "slopvisor_app_launch": {"title_id": "CUSA00001"},
    "slopvisor_app_kill": {"title_id": "CUSA00001"},
    "slopvisor_app_status": {"title_id": "CUSA00001"},
    "slopvisor_app_wait": {"title_id": "CUSA00001", "timeout_seconds": 1},
    "slopvisor_bgft_probe": {},
    "slopvisor_package_install": {"local_path": "/tmp/game.pkg"},
    "slopvisor_package_uninstall": {"title_id": "CUSA00001"},
    "slopvisor_file_upload": {"local_path": "/tmp/x", "remote_path": "/data/x"},
    "slopvisor_service_log": {"lines": 1},
    "slopvisor_kernel_log": {"max_bytes": 1024, "timeout_seconds": 0.2},
    "slopvisor_file_list": {"remote_path": "/data"},
    "slopvisor_file_download": {"remote_path": "/data/x"},
    "slopvisor_directory_create": {"remote_path": "/data/pkg/test"},
    "slopvisor_file_move": {"source": "/data/a", "destination": "/data/b"},
    "slopvisor_file_delete": {"remote_path": "/data/a", "confirm": True},
    "slopvisor_directory_remove": {"remote_path": "/data/a", "confirm": True},
    "slopvisor_controller_connect": {"user_id": 1, "assign": True},
    "slopvisor_controller_disconnect": {},
    "slopvisor_controller_status": {},
    "slopvisor_controller_tap": {"buttons": "cross", "duration_ms": 150},
    "slopvisor_controller_set": {"buttons": "cross", "left_stick_x": 128},
    "slopvisor_controller_run": {"duration_ms": 100},
    "slopvisor_controller_neutral": {},
    "slopvisor_screenshot": {},
    "slopvisor_payload_boot": {"allow_9090": True},
    "slopvisor_payload_reload": {"allow_9090": True},
    "slopvisor_sequence": {"steps": [{"tool": "slopvisor_console_info"}]},
}


class TestToolContract(unittest.TestCase):
    def test_every_advertised_tool_has_a_sample(self):
        names = {tool["name"] for tool in TOOLS}
        self.assertEqual(names, set(SAMPLES))

    def test_every_tool_name_is_explicit_and_namespaced(self):
        names = {tool["name"] for tool in TOOLS}
        self.assertTrue(all(name.startswith("slopvisor_") for name in names), names)
        self.assertNotIn("ps4", {name.split("_")[0] for name in names})

    def test_app_launch_does_not_advertise_a_thread_mode(self):
        tool = next(tool for tool in TOOLS if tool["name"] == "slopvisor_app_launch")
        self.assertNotIn("threaded", tool["inputSchema"]["properties"])

    def test_every_handler_returns_content(self):
        console = FakeConsole()
        for name, arguments in SAMPLES.items():
            with self.subTest(tool=name):
                result = execute_tool(console, name, arguments)
                self.assertFalse(result.get("isError"), result)
                self.assertTrue(result.get("content"))

    def test_delete_requires_explicit_confirmation(self):
        for name in ("slopvisor_file_delete", "slopvisor_directory_remove"):
            with self.subTest(tool=name):
                result = execute_tool(FakeConsole(), name,
                                      {"remote_path": "/data/x", "confirm": False})
                self.assertTrue(result["isError"])
                self.assertIn("confirm=true", result["content"][0]["text"])

    def test_reload_preflight_is_allowed_without_9090(self):
        result = execute_tool(FakeConsole(), "slopvisor_payload_reload", {"allow_9090": False})
        self.assertFalse(result.get("isError"))
        self.assertIn('"sent_9090": false', result["content"][0]["text"])

    def test_reload_requires_a_boolean_approval_value(self):
        result = execute_tool(FakeConsole(), "slopvisor_payload_reload", {"allow_9090": "yes"})
        self.assertTrue(result["isError"])
        self.assertIn("false for preflight", result["content"][0]["text"])

    def test_missing_required_argument_is_contained(self):
        result = execute_tool(FakeConsole(), "slopvisor_app_status", {})
        self.assertTrue(result["isError"])
        self.assertIn("missing required argument", result["content"][0]["text"])

    def test_download_argument_error_is_actionable(self):
        result = execute_tool(FakeConsole(), "slopvisor_file_download", {})
        self.assertTrue(result["isError"])
        self.assertIn("remote_path", result["content"][0]["text"])


if __name__ == "__main__":
    unittest.main()
