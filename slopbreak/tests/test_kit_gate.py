import sys
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT))

import slopvisor  # noqa: E402


class KitFirmwareGateTest(unittest.TestCase):
    def setUp(self):
        self.old_ping = slopvisor.kit_ping
        self.old_firmware = slopvisor.console_firmware
        slopvisor.kit_ping = lambda host, timeout=3.0: None
        self.addCleanup(setattr, slopvisor, "kit_ping", self.old_ping)
        self.addCleanup(setattr, slopvisor, "console_firmware",
                        self.old_firmware)

    def test_refuses_other_and_unknown_firmware(self):
        for firmware in ("9.00", "14.02", None):
            slopvisor.console_firmware = lambda cfg, host, fw=firmware: fw
            with self.assertRaises(RuntimeError) as caught:
                slopvisor.ensure_kit("127.0.0.1", cfg=object())
            self.assertIn("13.52", str(caught.exception))
            self.assertIn("refusing", str(caught.exception))

    def test_accepts_only_1352_constant(self):
        self.assertEqual(slopvisor.KIT_FIRMWARE, "13.52")


if __name__ == "__main__":
    unittest.main()
