from __future__ import annotations

import json
import os
import socket
import socketserver
import tempfile
import threading
import unittest
import urllib.error
import urllib.request
from http.server import ThreadingHTTPServer
from pathlib import Path
from types import SimpleNamespace

from cryptography.hazmat.primitives.asymmetric.ed25519 import Ed25519PublicKey

from cloud import grant as cloud_grant
from cloud import link as cloud_link
from cloud import server as cloud_server
from cloud.store import SessionLimitError, Store
from ps4_slopvisor import mcp
from ps4_slopvisor.console import Config, Console


class StoreTests(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.TemporaryDirectory()
        self.store = Store(Path(self.tmp.name) / "cloud.db")
        self.store.init()

    def tearDown(self):
        self.tmp.cleanup()

    def test_dev_key_and_session_lifecycle(self):
        _, key = self.store.create_dev("dave", "shared")
        self.assertIsNotNone(self.store.authenticate_dev(key))
        self.assertIsNone(self.store.authenticate_dev("wrong"))

        session = self.store.create_session(key, "192.168.0.50", "console-1")
        self.assertIsNotNone(session)
        self.assertEqual(session["profile"], "shared")
        looked_up = self.store.session_by_token(session["mcp_token"])
        self.assertEqual(looked_up["dev_name"], "dave")
        self.assertEqual(self.store.heartbeat(key, session["session_id"])["id"],
                         session["session_id"])
        self.assertTrue(self.store.revoke_session(session["session_id"]))
        self.assertIsNone(self.store.session_by_token(session["mcp_token"]))

    def test_revoking_dev_kills_sessions(self):
        _, key = self.store.create_dev("erin", "shared")
        session = self.store.create_session(key, "192.168.0.51")
        self.assertTrue(self.store.revoke_dev("erin"))
        self.assertIsNone(self.store.authenticate_dev(key))
        self.assertIsNone(self.store.session_by_token(session["mcp_token"]))
        self.assertIsNone(self.store.heartbeat(key, session["session_id"]))

    def test_session_limit_and_port_uniqueness(self):
        _, key = self.store.create_dev("gina", "shared")
        bases = set()
        for _ in range(3):
            session = self.store.create_session(key, "192.168.0.52")
            bases.add(session["port_base"])
        self.assertEqual(len(bases), 3)
        with self.assertRaises(SessionLimitError):
            self.store.create_session(key, "192.168.0.52")

    def test_invalid_dev_name_is_rejected(self):
        with self.assertRaises(ValueError):
            self.store.create_dev("bad name\n", "shared")

    def test_tokens_are_not_stored_in_plaintext(self):
        _, key = self.store.create_dev("helen", "shared")
        session = self.store.create_session(key, "192.168.0.53")
        raw = Path(self.store.path).read_bytes()
        self.assertNotIn(key.encode(), raw)
        self.assertNotIn(session["mcp_token"].encode(), raw)

    def test_database_and_session_identifiers_are_hardened(self):
        self.assertEqual(Path(self.store.path).stat().st_mode & 0o777, 0o600)
        _, key = self.store.create_dev("ida", "shared")
        session = self.store.create_session(key, "192.168.0.54")
        self.assertGreaterEqual(len(session["session_id"]), 34)
        self.assertGreaterEqual(len(session["mcp_token"]), 32)

    def test_symlinked_database_is_refused(self):
        target = Path(self.tmp.name) / "target.db"
        target.write_text("")
        link = Path(self.tmp.name) / "linked.db"
        link.symlink_to(target)
        with self.assertRaises(ValueError):
            Store(link).init()


class GrantTests(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.TemporaryDirectory()
        os.environ["SLOPVISOR_GRANT_KEY"] = str(Path(self.tmp.name) / "grant.key")
        cloud_grant._KEY_CACHE = None
        cloud_grant._KEY_PATH = None

    def tearDown(self):
        os.environ.pop("SLOPVISOR_GRANT_KEY", None)
        cloud_grant._KEY_CACHE = None
        cloud_grant._KEY_PATH = None
        self.tmp.cleanup()

    def verify(self, text: str, public_key: str) -> None:
        lines = dict(line.split("=", 1) for line in text.splitlines()
                     if "=" in line)
        message = (f"slopvisor-grant-v1\n{lines['expires']}\n"
                   f"{lines['session']}\n").encode()
        Ed25519PublicKey.from_public_bytes(bytes.fromhex(public_key)).verify(
            bytes.fromhex(lines["sig"]), message)

    def test_key_is_private_and_grant_verifies(self):
        path, public_key = cloud_grant.ensure_key()
        self.assertEqual(path.stat().st_mode & 0o777, 0o600)
        signed = cloud_grant.sign_grant("s_abc123", ttl=60, now=1000)
        self.assertEqual(signed["expires_at"], 1060)
        self.verify(signed["grant"], public_key)

    def test_bad_session_id_is_rejected(self):
        with self.assertRaises(ValueError):
            cloud_grant.sign_grant("s_bad\nname")
        with self.assertRaises(ValueError):
            cloud_grant.sign_grant("s_abc", ttl=5)


class LinkTests(unittest.TestCase):
    def test_save_session_is_owner_only(self):
        with tempfile.TemporaryDirectory() as tmp:
            old = cloud_link.SESSION_PATH
            try:
                cloud_link.SESSION_PATH = Path(tmp) / "nested" / "session.json"
                cloud_link.save_session({"session_id": "s_1"})
                self.assertEqual(cloud_link.SESSION_PATH.stat().st_mode & 0o777,
                                 0o600)
            finally:
                cloud_link.SESSION_PATH = old

    def test_grant_command_is_one_signed_service_line(self):
        signature = "ab" * 64
        text = ("SLOPVISOR-GRANT-V1\nexpires=2000\n"
                f"session=s_abc123\nsig={signature}\n")
        command = cloud_link.grant_command(text)
        self.assertEqual(command,
                         f"GRANT 2000 s_abc123 {signature}\n".encode())
        with self.assertRaises(ValueError):
            cloud_link.grant_command(text.replace("s_abc123", "bad session"))
        with self.assertRaises(ValueError):
            cloud_link.grant_command(text.replace(signature, "zz"))

    def test_grant_delivery_uses_the_tunnel_service_port(self):
        seen: list[bytes] = []

        class Handler(socketserver.BaseRequestHandler):
            def handle(self) -> None:
                seen.append(self.request.recv(512))
                self.request.sendall(b"OK\n")

        server = socketserver.TCPServer(("127.0.0.1", 0), Handler)
        thread = threading.Thread(target=server.serve_forever, daemon=True)
        thread.start()
        try:
            signature = "cd" * 64
            cloud_link.send_grant(
                "127.0.0.1", server.server_address[1],
                f"SLOPVISOR-GRANT-V1\nexpires=2000\nsession=s_1\nsig={signature}\n",
            )
        finally:
            server.shutdown()
            server.server_close()
        self.assertTrue(seen and seen[0].startswith(b"GRANT 2000 s_1 "))

    def test_grant_retry_accepts_an_already_delivered_replay(self):
        class Handler(socketserver.BaseRequestHandler):
            def handle(self) -> None:
                self.request.recv(512)
                self.request.sendall(b"ERR CLOUD_GRANT_REPLAY\n")

        server = socketserver.TCPServer(("127.0.0.1", 0), Handler)
        thread = threading.Thread(target=server.serve_forever, daemon=True)
        thread.start()
        try:
            signature = "cd" * 64
            cloud_link.send_grant(
                "127.0.0.1", server.server_address[1],
                f"SLOPVISOR-GRANT-V1\nexpires=2000\nsession=s_1\nsig={signature}\n",
            )
        finally:
            server.shutdown()
            server.server_close()

    def test_ssh_command_hosts_grant_forward_on_loopback_only(self):
        ports = {"service": 20000}
        command = cloud_link.ssh_command(self.args(), ports, 34567)
        self.assertIn("127.0.0.1:34567:127.0.0.1:20000", command)

    def test_ssh_command_forwards_only_the_service(self):
        ports = {"service": 20000, "ftp": 20001, "klog": 20002}
        command = cloud_link.ssh_command(self.args(), ports)
        remote_forwards = [command[i + 1] for i, part in enumerate(command)
                           if part == "-R"]
        self.assertEqual(remote_forwards, ["127.0.0.1:20000:192.168.0.2:9103"])
        self.assertNotIn("2121", command)
        self.assertNotIn("3232", command)

    def args(self, **overrides):
        values = {
            "server": "https://cloud.example",
            "ssh_host": "",
            "ssh_user": "slopvisor",
            "ssh_key": "~/.ssh/id_ed25519",
            "ssh_port": 22,
            "console": "192.168.0.2",
            "ssh_accept_new": False,
        }
        values.update(overrides)
        return SimpleNamespace(**values)

    def test_session_file_does_not_follow_a_planted_symlink(self):
        with tempfile.TemporaryDirectory() as tmp:
            old = cloud_link.SESSION_PATH
            target = Path(tmp) / "target.json"
            target.write_text("do not overwrite")
            session_path = Path(tmp) / "session.json"
            session_path.symlink_to(target)
            try:
                cloud_link.SESSION_PATH = session_path
                cloud_link.save_session({"session_id": "s_safe"})
                self.assertFalse(session_path.is_symlink())
                self.assertEqual(target.read_text(), "do not overwrite")
                self.assertEqual(session_path.stat().st_mode & 0o777, 0o600)
            finally:
                cloud_link.SESSION_PATH = old

    def test_http_is_refused_except_for_loopback(self):
        with self.assertRaises(RuntimeError):
            cloud_link.post_json("http://cloud.example/v1/session", "key", {})

    def test_valid_tunnel_is_strict_by_default(self):
        command = cloud_link.ssh_command(self.args(), {
            "service": 20000, "ftp": 20001, "klog": 20002})
        self.assertIn("StrictHostKeyChecking=yes", command)
        self.assertIn("127.0.0.1:20000:192.168.0.2:9103", command)
        self.assertIn("slopvisor@cloud.example", command)

    def test_injection_in_console_or_ports_is_rejected(self):
        ports = {"service": 20000, "ftp": 20001, "klog": 20002}
        for args in (
            self.args(console="192.168.0.2 -oProxyCommand=x"),
            self.args(console="-oProxyCommand"),
            self.args(ssh_host="cloud.example;rm -rf /"),
            self.args(ssh_host="-oProxyCommand"),
            self.args(ssh_user="slopvisor@other"),
            self.args(ssh_user="-oProxyCommand"),
        ):
            with self.assertRaises(ValueError):
                cloud_link.ssh_command(args, ports)
        for bad in ("20000\n-oProxyCommand=x", 80, 70000, None):
            with self.assertRaises(ValueError):
                cloud_link.ssh_command(self.args(), {
                    "service": bad, "ftp": 20001, "klog": 20002})
        for bad_port in (0, 70000, "not-a-port"):
            with self.assertRaises(ValueError):
                cloud_link.ssh_command(self.args(ssh_port=bad_port),
                                       ports)
        for bad_key in ("-oProxyCommand=x", "", "~/.ssh/bad\nkey"):
            with self.assertRaises(ValueError):
                cloud_link.ssh_command(self.args(ssh_key=bad_key), ports)


class ToolSurfaceTests(unittest.TestCase):
    def test_shared_profile_hides_private_tools(self):
        console = SimpleNamespace(profile_override="shared")
        response = mcp.handle_message(
            {"jsonrpc": "2.0", "id": 1, "method": "tools/list"}, console=console)
        names = {tool["name"] for tool in response["result"]["tools"]}
        self.assertNotIn("slopvisor_package_install", names)
        self.assertNotIn("slopvisor_payload_reload", names)
        self.assertIn("slopvisor_screenshot", names)
        self.assertIn("slopvisor_controller_tap", names)

    def test_private_call_is_refused_before_console_access(self):
        console = SimpleNamespace(profile_override="shared")
        result = mcp.execute_tool(console, "slopvisor_package_install",
                                  {"local_path": "/tmp/game.pkg"})
        self.assertTrue(result["isError"])
        self.assertIn("shared build", result["content"][0]["text"])

    def test_cloud_session_cannot_touch_host_paths(self):
        console = SimpleNamespace(profile_override="shared", cloud_session=True)
        names = {tool["name"] for tool in mcp.visible_tools(console)}
        self.assertNotIn("slopvisor_file_upload", names)
        for name, args in (
            ("slopvisor_file_upload",
             {"local_path": "/etc/passwd", "remote_path": "/data/x"}),
            ("slopvisor_file_download",
             {"remote_path": "/data/x", "save_to": "/tmp/x"}),
            ("slopvisor_screenshot", {"save_to": "/tmp/x.png"}),
        ):
            result = mcp.execute_tool(console, name, args)
            self.assertTrue(result["isError"], name)
            self.assertIn("cloud session", result["content"][0]["text"], name)

    def test_cloud_full_profile_still_hides_owner_tools(self):
        console = SimpleNamespace(profile_override="full", cloud_session=True)
        names = {tool["name"] for tool in mcp.visible_tools(console)}
        for name in ("slopvisor_package_install", "slopvisor_payload_reload",
                     "slopvisor_bgft_probe", "slopvisor_service_log",
                     "slopvisor_file_upload"):
            self.assertNotIn(name, names)
        result = mcp.execute_tool(console, "slopvisor_package_install",
                                  {"local_path": "/tmp/game.pkg"})
        self.assertTrue(result["isError"])

    def test_cloud_screenshot_omits_console_path(self):
        shot = SimpleNamespace(path="/user/photo/private.png", data=b"png",
                               mime="image/png")
        console = SimpleNamespace(profile_override="shared", cloud_session=True,
                                  screenshot=lambda *args: shot)
        result = mcp.execute_tool(console, "slopvisor_screenshot", {})
        text = result["content"][0]["text"]
        self.assertNotIn("/user/", text)
        self.assertNotIn("path", text)

    def test_sequence_cannot_bypass_cloud_path_policy(self):
        console = SimpleNamespace(profile_override="shared", cloud_session=True)
        result = mcp.execute_tool(console, "slopvisor_sequence", {
            "steps": [{"tool": "slopvisor_file_upload",
                       "arguments": {"local_path": "/etc/passwd",
                                     "remote_path": "/data/x"}}]})
        self.assertIn('"isError": true', result["content"][0]["text"])


class HTTPTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.tmp = tempfile.TemporaryDirectory()
        os.environ["SLOPVISOR_GRANT_KEY"] = str(Path(cls.tmp.name) / "grant.key")
        cloud_grant._KEY_CACHE = None
        cloud_grant._KEY_PATH = None
        cls.public_key = cloud_grant.ensure_key()[1]
        cls.store = Store(Path(cls.tmp.name) / "cloud.db")
        cls.store.init()
        _, cls.key = cls.store.create_dev("frank", "shared")
        os.environ["SLOPVISOR_CLOUD_ADMIN"] = "test-admin"
        cls.httpd = ThreadingHTTPServer(("127.0.0.1", 0), cloud_server.CloudHandler)
        cls.httpd.store = cls.store
        cls.port = cls.httpd.server_address[1]
        cls.thread = threading.Thread(target=cls.httpd.serve_forever, daemon=True)
        cls.thread.start()

    @classmethod
    def tearDownClass(cls):
        cls.httpd.shutdown()
        cls.httpd.server_close()
        cls.tmp.cleanup()
        os.environ.pop("SLOPVISOR_CLOUD_ADMIN", None)
        os.environ.pop("SLOPVISOR_GRANT_KEY", None)
        cloud_grant._KEY_CACHE = None
        cloud_grant._KEY_PATH = None

    def post(self, path, token, body, headers=None, raise_errors=True):
        request = urllib.request.Request(
            f"http://127.0.0.1:{self.port}{path}",
            data=json.dumps(body).encode(),
            headers={"Authorization": f"Bearer {token}",
                     "Content-Type": "application/json", **(headers or {})},
            method="POST")
        try:
            with urllib.request.urlopen(request, timeout=10) as response:
                return response.status, json.loads(response.read().decode())
        except urllib.error.HTTPError as exc:
            if raise_errors:
                raise
            return exc.code, json.loads(exc.read().decode())

    def test_session_and_shared_mcp_surface(self):
        status, session = self.post("/v1/session", self.key, {
            "console_host": "127.0.0.1", "console_id": "test"})
        self.assertEqual(status, 200)
        self.assertEqual(session["profile"], "shared")
        self.assertEqual(set(session["ports"]), {"service"})
        self.assertNotIn("ftp", session["ports"])
        self.assertNotIn("klog", session["ports"])
        self.assertIn("SLOPVISOR-GRANT-V1", session["grant"])
        self.assertGreater(session["grant_expires_at"], session["expires_at"] - 3600)

        status, heartbeat = self.post("/v1/heartbeat", self.key, {
            "session_id": session["session_id"]})
        self.assertEqual(status, 200)
        self.assertIn("SLOPVISOR-GRANT-V1", heartbeat["grant"])

        token = session["mcp_token"]
        console, _ = cloud_server._console_for(self.store, token)
        self.assertEqual(console.config.ftp_port, 0)
        self.assertEqual(console.config.klog_port, 0)
        status, listing = self.post("/mcp", token, {
            "jsonrpc": "2.0", "id": 1, "method": "tools/list"})
        self.assertEqual(status, 200)
        names = {tool["name"] for tool in listing["result"]["tools"]}
        self.assertNotIn("slopvisor_package_install", names)
        self.assertNotIn("slopvisor_service_log", names)
        self.assertNotIn("slopvisor_kernel_log", names)
        self.assertNotIn("slopvisor_file_list", names)
        self.assertIn("slopvisor_screenshot", names)

        status, initialized = self.post("/mcp", token, {
            "jsonrpc": "2.0", "id": 5, "method": "initialize",
            "params": {"protocolVersion": "2024-11-05"}})
        self.assertEqual(status, 200)
        self.assertEqual(initialized["result"]["serverInfo"]["version"], "shared")
        self.assertNotIn("b000", json.dumps(initialized))

        status, refused = self.post("/mcp", token, {
            "jsonrpc": "2.0", "id": 2, "method": "tools/call",
            "params": {"name": "slopvisor_package_install",
                       "arguments": {"local_path": "/tmp/game.pkg"}}})
        self.assertEqual(status, 200)
        self.assertTrue(refused["result"]["isError"])

        for name, arguments in (
            ("slopvisor_file_upload",
             {"local_path": "/etc/passwd", "remote_path": "/data/x"}),
            ("slopvisor_file_download",
             {"remote_path": "/data/x", "save_to": "/tmp/x"}),
            ("slopvisor_screenshot", {"save_to": "/tmp/x.png"}),
        ):
            status, result = self.post("/mcp", token, {
                "jsonrpc": "2.0", "id": 3, "method": "tools/call",
                "params": {"name": name, "arguments": arguments}})
            self.assertEqual(status, 200)
            self.assertTrue(result["result"]["isError"], name)

        status, _ = self.post("/mcp", token, {
            "jsonrpc": "2.0", "id": 4, "method": "ping"})
        self.assertEqual(status, 200)

        status, _ = self.post("/v1/revoke", self.key,
                              {"session_id": session["session_id"]},
                              headers={"X-Admin-Secret": "wrong"},
                              raise_errors=False)
        self.assertEqual(status, 403)

        status, _ = self.post("/mcp", token, [
            {"jsonrpc": "2.0", "id": i, "method": "ping"}
            for i in range(33)], raise_errors=False)
        self.assertEqual(status, 413)

        status, _ = self.post("/v1/revoke", self.key,
                              {"session_id": session["session_id"]},
                              headers={"X-Admin-Secret": "test-admin"})
        self.assertEqual(status, 200)
        self.assertNotIn(session["session_id"], cloud_server.CONSOLES)
        self.assertNotIn(session["session_id"], cloud_server.SESSION_LOCKS)
        with self.assertRaises(urllib.error.HTTPError) as caught:
            self.post("/mcp", token, {"jsonrpc": "2.0", "id": 3, "method": "ping"})
        self.assertEqual(caught.exception.code, 401)


    def test_session_limit_returns_429(self):
        _, key = self.store.create_dev("limit", "shared")
        for _ in range(3):
            status, _ = self.post("/v1/session", key,
                                  {"console_host": "127.0.0.1"})
            self.assertEqual(status, 200)
        status, body = self.post("/v1/session", key,
                                 {"console_host": "127.0.0.1"},
                                 raise_errors=False)
        self.assertEqual(status, 429)
        self.assertIn("too many", body["error"])

    def test_malformed_body_length_is_a_400(self):
        for length in ("not-a-number", str(cloud_server.MAX_BODY + 1)):
            request = ("POST /v1/session HTTP/1.1\r\n"
                       f"Host: 127.0.0.1:{self.port}\r\n"
                       f"Authorization: Bearer {self.key}\r\n"
                       f"Content-Length: {length}\r\n"
                       "Connection: close\r\n\r\n")
            with socket.create_connection(("127.0.0.1", self.port), 5) as sock:
                sock.sendall(request.encode())
                reply = sock.recv(4096)
            self.assertTrue(reply.startswith(b"HTTP/1.1 400"), reply[:80])

    def test_ambiguous_request_framing_is_rejected(self):
        for extra in (
            "Content-Length: 2\r\nContent-Length: 3\r\n",
            "Transfer-Encoding: chunked\r\nContent-Length: 2\r\n",
        ):
            request = ("POST /v1/session HTTP/1.1\r\n"
                       f"Host: 127.0.0.1:{self.port}\r\n"
                       f"Authorization: Bearer {self.key}\r\n"
                       "Content-Type: application/json\r\n"
                       f"{extra}"
                       "Connection: close\r\n\r\n")
            with socket.create_connection(("127.0.0.1", self.port), 5) as sock:
                sock.sendall(request.encode())
                reply = sock.recv(4096)
            self.assertTrue(reply.startswith(b"HTTP/1.1 400"), reply[:80])

    def test_heartbeat_rejects_a_bad_key_before_reading_the_body(self):
        request = ("POST /v1/heartbeat HTTP/1.1\r\n"
                   f"Host: 127.0.0.1:{self.port}\r\n"
                   "Authorization: Bearer wrong-key\r\n"
                   f"Content-Length: {cloud_server.MAX_BODY + 100}\r\n"
                   "Connection: close\r\n\r\n")
        with socket.create_connection(("127.0.0.1", self.port), 5) as sock:
            sock.sendall(request.encode())
            reply = sock.recv(4096)
        self.assertTrue(reply.startswith(b"HTTP/1.1 401"), reply[:80])

    def test_full_profile_cloud_session_cannot_install(self):
        _, key = self.store.create_dev("fullcloud", "full")
        status, session = self.post("/v1/session", key,
                                    {"console_host": "127.0.0.1"})
        self.assertEqual(status, 200)
        token = session["mcp_token"]
        status, listing = self.post("/mcp", token, {
            "jsonrpc": "2.0", "id": 1, "method": "tools/list"})
        self.assertEqual(status, 200)
        names = {tool["name"] for tool in listing["result"]["tools"]}
        self.assertNotIn("slopvisor_package_install", names)
        self.assertNotIn("slopvisor_payload_reload", names)
        status, refused = self.post("/mcp", token, {
            "jsonrpc": "2.0", "id": 2, "method": "tools/call",
            "params": {"name": "slopvisor_package_install",
                       "arguments": {"local_path": "/tmp/game.pkg"}}})
        self.assertEqual(status, 200)
        self.assertTrue(refused["result"]["isError"])

    def test_revoke_between_lookup_and_command_is_refused(self):
        _, key = self.store.create_dev("raced", "shared")
        status, session = self.post("/v1/session", key,
                                    {"console_host": "127.0.0.1"})
        self.assertEqual(status, 200)
        token = session["mcp_token"]
        original_lock = cloud_server._session_lock

        class RevokingLock:
            def __init__(self, inner):
                self.inner = inner

            def acquire(self, *args, **kwargs):
                self.store.revoke_session(session["session_id"])
                return self.inner.acquire(*args, **kwargs)

            def release(self):
                self.inner.release()

        def revoking_lock(session_id):
            lock = RevokingLock(original_lock(session_id))
            lock.store = self.store
            return lock

        cloud_server._session_lock = revoking_lock
        try:
            status, body = self.post("/mcp", token, {
                "jsonrpc": "2.0", "id": 1, "method": "ping"},
                raise_errors=False)
            self.assertEqual(status, 401)
            self.assertIn("revoked", body["error"])
        finally:
            cloud_server._session_lock = original_lock

    def test_revoking_a_dev_evicts_its_cached_console(self):
        _, key = self.store.create_dev("evict", "shared")
        status, session = self.post("/v1/session", key,
                                    {"console_host": "127.0.0.1"})
        self.assertEqual(status, 200)
        self.post("/mcp", session["mcp_token"], {
            "jsonrpc": "2.0", "id": 1, "method": "ping"})
        self.assertIn(session["session_id"], cloud_server.CONSOLES)
        status, _ = self.post("/v1/revoke", self.key, {"dev": "evict"},
                              headers={"X-Admin-Secret": "test-admin"})
        self.assertEqual(status, 200)
        self.assertNotIn(session["session_id"], cloud_server.CONSOLES)
        self.assertNotIn(session["session_id"], cloud_server.SESSION_LOCKS)

    def test_busy_session_returns_429(self):
        _, session = self.post("/v1/session", self.key,
                               {"console_host": "127.0.0.1"})
        token = session["mcp_token"]
        started = threading.Event()
        release = threading.Event()
        original = cloud_server.handle_message

        def slow(message, console=None):
            started.set()
            release.wait(5)
            return original(message, console=console)

        cloud_server.handle_message = slow
        try:
            first = threading.Thread(target=lambda: self.post("/mcp", token, {
                "jsonrpc": "2.0", "id": 1, "method": "ping"}), daemon=True)
            first.start()
            self.assertTrue(started.wait(5))
            status, body = self.post("/mcp", token, {
                "jsonrpc": "2.0", "id": 2, "method": "ping"},
                raise_errors=False)
            self.assertEqual(status, 429)
            self.assertIn("busy", body["error"])
        finally:
            release.set()
            cloud_server.handle_message = original
            first.join(5)


class CloudRedactionTests(unittest.TestCase):
    def test_cloud_info_does_not_expose_owner_details(self):
        console = Console(Config(host="127.0.0.1", port=1),
                          profile_override="shared", cloud_session=True)
        console.client = SimpleNamespace(
            ping=lambda: {"build": "slopvisor-b00099", "uptime_ms": 123,
                          "pid": 456})
        self.assertEqual(console.info(),
                         {"reachable": True, "profile": "shared"})

    def test_shared_info_does_not_expose_owner_details(self):
        console = Console(Config(host="127.0.0.1", port=1),
                          profile_override="shared", cloud_session=False)
        console.client = SimpleNamespace(
            ping=lambda: {"build": "slopvisor-b00099", "uptime_ms": 123,
                          "pid": 456},
            capabilities=lambda: {"core", "pad", "profile=shared"})
        self.assertEqual(console.info(),
                         {"reachable": True, "profile": "shared"})

    def test_cloud_initialize_uses_profile_not_owner_build(self):
        console = SimpleNamespace(cloud_session=True, profile_override="shared")
        response = mcp.handle_message(
            {"jsonrpc": "2.0", "id": 1, "method": "initialize",
             "params": {"protocolVersion": "2024-11-05"}},
            console=console)
        result = response["result"]
        self.assertEqual(result["serverInfo"]["version"], "shared")
        self.assertNotIn("b000", json.dumps(result))


if __name__ == "__main__":
    unittest.main()
