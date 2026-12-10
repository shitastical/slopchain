import http.client
import json
import sys
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT))

from slopbreak import autojb  # noqa: E402


class FirmwareRoutingTest(unittest.TestCase):
    def test_parse_slash_and_space_forms(self):
        self.assertEqual(
            autojb.firmware_from_ua(
                "Mozilla/5.0 (PlayStation 4 13.52) AppleWebKit/537.73"),
            (1352, "13.52"),
        )
        self.assertEqual(
            autojb.firmware_from_ua(
                "Mozilla/5.0 (PlayStation 4/14.02) AppleWebKit/537.73"),
            (1402, "14.02"),
        )
        self.assertEqual(
            autojb.firmware_from_ua(
                "Mozilla/5.0 (PlayStation 4 9.00) AppleWebKit/537.73"),
            (900, "9.00"),
        )

    def test_system_version_parsing(self):
        self.assertEqual(
            autojb.firmware_from_system_version("13520001"), "13.52")
        self.assertEqual(
            autojb.firmware_from_system_version("9000000"), "9.00")
        self.assertEqual(
            autojb.firmware_from_system_version("11020001"), "11.02")
        self.assertEqual(
            autojb.firmware_from_system_version("14020001"), "14.02")
        self.assertEqual(
            autojb.firmware_from_system_version("4550000"), "4.55")
        self.assertEqual(
            autojb.firmware_from_system_version("13.52"), "13.52")
        self.assertIsNone(autojb.firmware_from_system_version(""))
        self.assertIsNone(autojb.firmware_from_system_version(None))

    def test_non_ps4_is_none(self):
        self.assertIsNone(autojb.firmware_from_ua(""))
        self.assertIsNone(autojb.firmware_from_ua("Mozilla/5.0 (X11; Linux)"))

    def test_ranges(self):
        self.assertEqual(autojb.route_for_firmware(1352), "relapse")
        self.assertEqual(autojb.route_for_firmware(1200), "afterglow")
        self.assertEqual(autojb.route_for_firmware(1304), "afterglow")
        self.assertEqual(autojb.route_for_firmware(1402), "afterglow")
        self.assertEqual(autojb.route_for_firmware(450), "legacy")
        self.assertEqual(autojb.route_for_firmware(507), "legacy")
        self.assertEqual(autojb.route_for_firmware(670), "legacy")
        self.assertEqual(autojb.route_for_firmware(1102), "legacy")
        self.assertEqual(autojb.route_for_firmware(1152), "legacy")
        self.assertIsNone(autojb.route_for_firmware(449))
        self.assertIsNone(autojb.route_for_firmware(508))
        self.assertIsNone(autojb.route_for_firmware(669))
        self.assertIsNone(autojb.route_for_firmware(1403))


class HostServerTest(unittest.TestCase):
    def setUp(self):
        self.cfg = autojb.Config()
        self.cfg.root = str(ROOT / "slopbreak" / "host")
        self.cfg.bind = "127.0.0.1"
        self.cfg.http_port = 18002
        autojb.set_state(jailbroken=False)
        self.server = autojb.HostServer(self.cfg)
        self.server.start()
        self.addCleanup(self.server.stop)
        self.addCleanup(autojb.set_state, jailbroken=False)

    def request(self, path, ua=None, headers=None):
        conn = http.client.HTTPConnection("127.0.0.1", 18002, timeout=5)
        all_headers = dict(headers or {})
        if ua:
            all_headers["User-Agent"] = ua
        conn.request("GET", path, headers=all_headers)
        response = conn.getresponse()
        body = response.read()
        conn.close()
        return response, body

    def test_root_routes_each_firmware(self):
        cases = [
            ("PlayStation 4 13.52", "/relapse/"),
            ("PlayStation 4/14.02", "/afterglow/"),
            ("PlayStation 4 9.00", "/legacy/"),
            ("PlayStation 4 6.72", "/legacy/"),
            ("PlayStation 4 6.00", "/unsupported.html?fw=6.00"),
        ]
        for ua, location in cases:
            response, _ = self.request("/", ua=ua)
            self.assertEqual(response.status, 302, ua)
            self.assertEqual(response.getheader("Location"), location, ua)

    def test_desktop_root_is_info_not_exploit(self):
        response, body = self.request("/")
        self.assertEqual(response.status, 200)
        self.assertIn(b"Open this address in the PS4 browser", body)

    def test_afterglow_entry_is_no_ui_boot(self):
        response, body = self.request(
            "/afterglow/", ua="PlayStation 4 14.02")
        self.assertEqual(response.status, 200)
        self.assertIn(b"jb.html?afterglow=run&mode=goldhen", body)
        self.assertNotIn(b"autostart", body)

    def test_restored_entry_page_is_rerouted_by_firmware(self):
        # A browser restore can open a saved entry page directly.  A page for
        # a different firmware route must go back through "/" instead of
        # running that route's chain on this console.
        cases = [
            ("/legacy/", "PlayStation 4 13.52"),
            ("/legacy/exploit.html", "PlayStation 4 14.02"),
            ("/relapse/", "PlayStation 4 12.00"),
            ("/afterglow/", "PlayStation 4 9.00"),
            ("/afterglow/jb.html", "PlayStation 4 6.72"),
            ("/relapse/", "PlayStation 4 6.00"),
        ]
        for path, ua in cases:
            response, _ = self.request(path, ua=ua)
            self.assertEqual(response.status, 302, path + " " + ua)
            self.assertEqual(response.getheader("Location"), "/", path)

    def test_matching_entry_page_still_serves(self):
        cases = [
            ("/legacy/", "PlayStation 4 9.00", b"ROUTING"),
            ("/relapse/", "PlayStation 4 13.52", b"<html"),
            ("/afterglow/jb.html", "PlayStation 4 14.02", b"afterglow"),
        ]
        for path, ua, marker in cases:
            response, body = self.request(path, ua=ua)
            self.assertEqual(response.status, 200, path + " " + ua)
            self.assertIn(marker, body.lower() if marker == b"<html" else body,
                          path + " " + ua)

    def test_desktop_can_view_entry_pages(self):
        for path in ("/legacy/", "/relapse/", "/afterglow/"):
            response, _ = self.request(path)
            self.assertEqual(response.status, 200, path)

    def test_jailbroken_serves_done_not_another_run(self):
        autojb.set_state(jailbroken=True)
        response, body = self.request("/", ua="PlayStation 4 14.02")
        self.assertEqual(response.status, 200)
        self.assertIn(b"JAILBROKEN", body)
        self.assertNotIn(b"afterglow=run", body)

    def test_nested_manifest_is_hashed_and_never_304(self):
        response, body = self.request(
            "/afterglow/cache.appcache",
            headers={"If-Modified-Since": "Wed, 21 Oct 2015 07:28:00 GMT"},
        )
        self.assertEqual(response.status, 200)
        self.assertEqual(response.getheader("Content-Type"), "text/cache-manifest")
        self.assertIn(b"# bundle ", body)
        self.assertIn(b"# payload ", body)

        response2, body2 = self.request("/relapse/cache.appcache")
        self.assertEqual(response2.status, 200)
        self.assertIn(b"# bundle ", body2)
        self.assertIn(b"# payload ", body2)

    def test_module_mime_types(self):
        response, body = self.request("/afterglow/jb.js")
        self.assertEqual(response.status, 200)
        self.assertEqual(response.getheader("Content-Type"), "text/javascript")
        self.assertIn(b"establishPrimitive", body)

        response, body = self.request("/legacy/src/psfree-lapse/alert.mjs")
        self.assertEqual(response.status, 200)
        self.assertEqual(response.getheader("Content-Type"), "text/javascript")
        self.assertIn(b"alert", body)

    def test_status_json(self):
        response, body = self.request("/status")
        self.assertEqual(response.status, 200)
        self.assertIn("jailbroken", json.loads(body))

    def test_notify_report_marks_page_result(self):
        autojb.set_state(notify_reported_at=None)
        response, body = self.request(
            "/notify-report?r=goldhen%20rc%3D0%20text%3Dslopbreak%20loaded")
        self.assertEqual(response.status, 200)
        self.assertTrue(json.loads(body)["ok"])
        self.assertIsNotNone(autojb.STATE["notify_reported_at"])

    def test_waiting_report_does_not_end_the_hold(self):
        autojb.set_state(notify_reported_at=None)
        response, _ = self.request("/notify-report?r=waiting%20for%20goldhen")
        self.assertEqual(response.status, 200)
        self.assertIsNone(autojb.STATE["notify_reported_at"])


if __name__ == "__main__":
    unittest.main()
