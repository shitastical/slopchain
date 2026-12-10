"""Custom GoldHEN base tests."""

from __future__ import annotations

import hashlib
import random
import sys
import unittest
from pathlib import Path

CUSTOM = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(CUSTOM))

import firmware  # noqa: E402
import loader_crypto as lc  # noqa: E402


class LoaderCryptoTest(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.loader = lc.DEFAULT_LOADER.read_bytes()
        cls.payload = lc.DEFAULT_KPAYLOAD.read_bytes()

    def test_shipped_loader_identity(self):
        self.assertEqual(len(self.loader), lc.LOADER_SIZE)
        self.assertEqual(
            hashlib.sha256(self.loader).hexdigest(), lc.LOADER_SHA256
        )
        info = lc.inspect_loader(self.loader)
        self.assertEqual(info["compressed_size"], lc.CAPACITY)
        self.assertEqual(info["spare_bytes"], 0)

    def test_shipped_payload_identity(self):
        self.assertEqual(len(self.payload), lc.KPAYLOAD_SIZE)
        self.assertEqual(
            hashlib.sha256(self.payload).hexdigest(), lc.KPAYLOAD_SHA256
        )

    def test_decrypts_to_shipped_payload(self):
        payload = lc.unpack_loader(self.loader)
        self.assertEqual(payload, self.payload)

    def test_repacks_shipped_payload_exactly(self):
        result = lc.pack_loader(
            self.payload, self.loader, level=lc.ZLIB_LEVEL_ORIGINAL
        )
        self.assertEqual(result.data, self.loader)
        self.assertEqual(result.compressed_size, lc.CAPACITY)
        self.assertEqual(result.spare_bytes, 0)
        self.assertTrue(lc.roundtrip_original(self.loader, self.payload))

    def test_custom_payload_roundtrips_in_spare_space(self):
        custom = self.payload + b"\x00"
        result = lc.pack_loader(custom, self.loader, level=9)
        self.assertNotEqual(result.data, self.loader)
        self.assertEqual(lc.unpack_loader(result.data, strict=False), custom)
        self.assertGreater(result.spare_bytes, 0)
        self.assertEqual(
            int.from_bytes(result.data[lc.LENGTH_OFFSET:lc.LENGTH_OFFSET + 4], "little"),
            result.compressed_size,
        )

    def test_oversized_payload_is_refused(self):
        oversized = random.Random(0).randbytes(900_000)
        with self.assertRaises(lc.PayloadTooLarge):
            lc.pack_loader(oversized, self.loader, level=9)

    def test_wrong_loader_is_refused(self):
        broken = bytearray(self.loader)
        broken[0] ^= 0xFF
        with self.assertRaises(lc.LoaderError):
            lc.pack_loader(self.payload, bytes(broken), level=9)

    def test_rfc8439_chacha20_vector(self):
        key = bytes(range(32))
        nonce = bytes.fromhex("000000000000004a00000000")
        plaintext = (
            b"Ladies and Gentlemen of the class of '99: If I could offer you "
            b"only one tip for the future, sunscreen would be it."
        )
        expected = bytes.fromhex(
            "6e2e359a2568f98041ba0728dd0d6981"
            "e97e7aec1d4360c20a27afccfd9fae0b"
            "f91b65c5524733ab8f593dabcd62b357"
            "1639d624e65152ab8f530c359f0861d8"
            "07ca0dbf500d6a6156a38e088a22b65e"
            "52bc514d16ccf806818ce91ab7793736"
            "5af90bbf74a35be6b40b8eedf2785e42"
            "874d"
        )
        self.assertEqual(
            lc.chacha20_xor(plaintext, key, nonce, counter=1), expected
        )


class FirmwareTablesTest(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.data = firmware.load()

    def test_every_firmware_has_all_tables(self):
        firmware.validate(self.data)
        codes = firmware.firmware_codes(self.data)
        self.assertEqual(len(codes), 41)
        self.assertEqual(codes[0], "5.05")
        self.assertEqual(codes[-1], "14.02")

    def test_13_52_table_lookup(self):
        entry = firmware.firmware(self.data, "13.52")
        self.assertEqual(entry.name, "13.52")
        self.assertEqual(len(entry.tables["goldhen"]), 114)
        self.assertEqual(
            firmware.table_for(self.data, "1352", "goldhen"),
            entry.tables["goldhen"],
        )

    def test_case_map(self):
        codes = firmware.case_codes()
        self.assertEqual(len(codes), 41)
        mapping = firmware.case_map()
        self.assertIn("0x1f9", mapping)
        self.assertEqual(mapping["0x1f9"], "0x10c92d")
        self.assertEqual(firmware.case_function("0x1f9"), "0x10c92d")

    def test_summary(self):
        info = firmware.summary(self.data)
        self.assertEqual(info["version"], "2.4b18.14")
        self.assertEqual(info["firmwares"], 41)
        self.assertEqual(info["case_functions"], 41)


if __name__ == "__main__":
    unittest.main()
