from __future__ import annotations

import json
import os
import random
import socketserver
import subprocess
import sys
import threading
import unittest
from pathlib import Path
from types import SimpleNamespace

ROOT = Path(__file__).resolve().parent.parent


class PingHandler(socketserver.StreamRequestHandler):
    def handle(self):
        line = self.rfile.readline().decode().strip()
        if line == "PING":
            self.wfile.write(b"OK slopvisor-test 1 7\n")
        elif line == "CAPS":
            self.wfile.write(b"OK core,pad,shot\n")
        else:
            self.wfile.write(b"ERR UNKNOWN_COMMAND 0x1\n")


class Server(socketserver.ThreadingTCPServer):
    allow_reuse_address = True
    daemon_threads = True


class TestMCP(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.server = Server(("127.0.0.1", 0), PingHandler)
        cls.port = cls.server.server_address[1]
        threading.Thread(target=cls.server.serve_forever, daemon=True).start()

    @classmethod
    def tearDownClass(cls):
        cls.server.shutdown()
        cls.server.server_close()

    def run_server(self, requests):
        env = dict(os.environ)
        env.update({"PS4_HOST": "127.0.0.1", "SLOPVISOR_PORT": str(self.port),
                    "PYTHONPATH": str(ROOT)})
        payload = "\n".join(json.dumps(item) for item in requests) + "\n"
        proc = subprocess.run(
            [sys.executable, "-m", "ps4_slopvisor.mcp"],
            input=payload, text=True, capture_output=True, env=env, cwd=ROOT, timeout=20)
        self.assertEqual(proc.returncode, 0, proc.stderr)
        return [json.loads(line) for line in proc.stdout.splitlines() if line.strip()]

    def test_handshake_tools_and_info(self):
        responses = self.run_server([
            {"jsonrpc": "2.0", "id": 1, "method": "initialize",
             "params": {"protocolVersion": "2024-11-05"}},
            {"jsonrpc": "2.0", "method": "notifications/initialized"},
            {"jsonrpc": "2.0", "id": 2, "method": "tools/list"},
            {"jsonrpc": "2.0", "id": 3, "method": "tools/call",
             "params": {"name": "slopvisor_console_info", "arguments": {}}},
        ])
        self.assertEqual(len(responses), 3)
        self.assertEqual(responses[0]["result"]["serverInfo"]["name"], "ps4-slopvisor")
        names = {tool["name"] for tool in responses[1]["result"]["tools"]}
        self.assertIn("slopvisor_screenshot", names)
        self.assertIn("slopvisor_sequence", names)
        self.assertIn("slopvisor_controller_tap", names)
        self.assertIn("slopvisor_kernel_log", names)
        self.assertIn("slopvisor_file_list", names)
        self.assertIn("slopvisor_file_download", names)
        self.assertIn("slopvisor_payload_reload", names)
        self.assertIn("slopvisor_payload_boot", names)
        content = responses[2]["result"]["content"][0]["text"]
        self.assertIn("slopvisor-test", content)

    def test_tool_error_is_not_a_server_crash(self):
        responses = self.run_server([
            {"jsonrpc": "2.0", "id": 1, "method": "tools/call",
             "params": {"name": "slopvisor_app_kill", "arguments": {}}},
            {"jsonrpc": "2.0", "id": 2, "method": "tools/list"},
        ])
        self.assertTrue(responses[0]["result"]["isError"])
        self.assertGreaterEqual(len(responses[1]["result"]["tools"]), 15)

    def test_malformed_jsonrpc_never_crashes(self):
        from ps4_slopvisor import mcp

        console = SimpleNamespace(profile_override="shared", cloud_session=True)
        values = [None, True, False, 0, 1.5, "", "x", [], {}, [1], {"a": 1}]
        rng = random.Random(7)
        for _ in range(1000):
            message = {
                "jsonrpc": rng.choice(["2.0", "1.0", None, 2]),
                "id": rng.choice(values),
                "method": rng.choice(["initialize", "ping", "tools/list",
                                      "tools/call", "resources/list",
                                      "resources/read", None, [], {}]),
                "params": rng.choice(values),
            }
            response = mcp.handle_message(message, console=console)
            self.assertTrue(response is None or isinstance(response, dict))

        for params in ({"name": []}, {"name": {}}, {"name": None},
                       {"name": "slopvisor_console_info", "arguments": []},
                       {"name": "slopvisor_sequence", "arguments": {"steps": [1]}}):
            response = mcp.handle_message(
                {"jsonrpc": "2.0", "id": 1, "method": "tools/call",
                 "params": params}, console=console)
            self.assertTrue(isinstance(response, dict))

        for name in ([], {}, None, 1):
            result = mcp.execute_tool(console, name, {})
            self.assertTrue(result["isError"])

    def test_missing_host_is_actionable(self):
        env = dict(os.environ)
        env.pop("PS4_HOST", None)
        # Force discovery onto TEST-NET-1 so the test never depends on, or
        # talks to, a real console on this subnet.
        env["PS4_SUBNET"] = "192.0.2.0/30"
        env["PYTHONPATH"] = str(ROOT)
        request = json.dumps({"jsonrpc": "2.0", "id": 1, "method": "tools/call",
                              "params": {"name": "slopvisor_console_info", "arguments": {}}}) + "\n"
        proc = subprocess.run([sys.executable, "-m", "ps4_slopvisor.mcp"], input=request,
                              text=True, capture_output=True, env=env, cwd=ROOT, timeout=20)
        response = json.loads(proc.stdout.strip())
        self.assertTrue(response["result"]["isError"])
        self.assertIn("PS4_HOST", response["result"]["content"][0]["text"])


if __name__ == "__main__":
    unittest.main()
