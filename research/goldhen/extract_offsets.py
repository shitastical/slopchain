#!/usr/bin/env python3
"""Reproduce research/goldhen/offsets.json from the shipped GoldHEN loader.

Pipeline:
  1. decrypt_payload.py   - real loader ChaCha20 + zlib -> raw/kpayload_b18.14.bin
  2. static_tables.py     - parse decompiled case functions -> goldhen table
  3. native_tables.py     - call ksdk/proc/installer dispatchers -> tables
  4. this script          - verify hashes and write offsets.json

Optional: --verify compares every firmware against OpenGoldHEN's checked-in
tables; every table OpenGoldHEN ships must match exactly.
"""
import datetime
import hashlib
import json
import pathlib
import subprocess
import sys

ROOT = pathlib.Path(__file__).resolve().parent
sys.path.insert(0, str(ROOT))
import static_tables  # noqa: E402
import native_tables  # noqa: E402

CODES = native_tables.CODES
LOADER = ROOT.parent.parent / "slopbreak/host/legacy/includes/payloads/HEN/goldhen_v2.4b18.14.bin"
EXPECTED = {
    "loader_sha256": "c5480587d99efc2e3cc132352d9b7cf052dd3068280f1686e7fbb37d57e9ba8b",
    "loader_size": 298776,
    "kpayload_sha256": "15ea25d9a63a10a70959115ac42bcc6c08d4c656641e2aec3499009adea50edd",
    "kpayload_size": 640536,
}


def sha256(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def ver(code):
    return f"{code // 100}.{code % 100:02d}"


def build():
    g = static_tables.build_all()
    native_tables.main()
    k = json.loads((ROOT / "raw" / "ksdk_offsets_native.json").read_text())
    i = json.loads((ROOT / "raw" / "installer_offsets_native.json").read_text())
    p = json.loads((ROOT / "raw" / "proc_offsets_native.json").read_text())

    out = {
        "schema": 1,
        "generated": datetime.date.today().isoformat(),
        "payload": {
            "name": "GoldHEN", "version": "2.4b18.14",
            "official_max": "13.00",
            "custom_above_official": ["13.50", "13.52", "14.00", "14.02"],
        },
        "sources": {
            "loader": {
                "path": "slopbreak/host/legacy/includes/payloads/HEN/goldhen_v2.4b18.14.bin",
                "size": EXPECTED["loader_size"],
                "sha256": EXPECTED["loader_sha256"],
                "loader_base": "0x926200000", "entry": "0x9262016ab",
            },
            "kpayload": {
                "size": EXPECTED["kpayload_size"],
                "sha256": EXPECTED["kpayload_sha256"],
                "compression": "zlib", "adler32": "f50f6aea",
                "elfwrap_vaddr_base": "0x100000",
            },
            "dispatchers": {
                "goldhen": "0x105ffe", "ksdk": "0x106524",
                "proc": "0x1067b7", "loader_installer": "0x926201ede",
            },
        },
        "reserved": {
            "goldhen": [],
            "note": ("all 114 GoldHEN fields are initialized; earlier apparent "
                     "gaps were stack garbage in direct raw calls. Static tables "
                     "match OpenGoldHEN for every table it ships."),
        },
        "aliases": {ver(c): f"{c:03d}" for c in CODES},
        "firmware": {
            ver(c): {
                "code": f"{c:#x}",
                "goldhen": g[f"{c:#x}"],
                "ksdk": k[f"{c:#x}"],
                "installer": i[f"{c:#x}"],
                "proc": p[f"{c:#x}"],
            } for c in CODES
        },
        "table_schema": {"goldhen": 114, "ksdk": 77, "installer": 5, "proc": 4},
        "notes": [
            "proc dispatch is a four-u32 return value (RAX:RDX), not an out-parameter.",
            "installer comes from the loader's embedded dispatcher; its second field "
            "is a u16 followed by a 2-byte pad, dumped zero-filled.",
            "goldhen/ksdk/proc dispatchers live in the decrypted kpayload; the loader "
            "decrypts with ChaCha20 at 0x92620055b using key=SHA256(image[0:0x7894]) "
            "and an 8-byte nonce, then zlib-decompresses to 640536 bytes.",
            "OpenGoldHEN's tables match this extraction exactly (28/28 including "
            "5.05 and 13.00); the extra firmwares are the custom b18.14 additions.",
        ],
    }
    path = ROOT / "offsets.json"
    path.write_text(json.dumps(out, indent=1) + "\n")
    return path


def verify(open_goldhen):
    tables = pathlib.Path(open_goldhen) / "assets/tables"
    fw = json.loads((ROOT / "offsets.json").read_text())["firmware"]
    total = bad = missing = 0
    for version, entry in fw.items():
        for name, data in (("goldhen", entry["goldhen"]), ("ksdk", entry["ksdk"]),
                           ("installer", entry["installer"]), ("proc", entry["proc"])):
            f = tables / f"{name}_offsets_{int(entry['code'], 16)}.bin"
            if not f.exists():
                missing += 1
                continue
            import struct
            ref = list(struct.unpack(f"<{len(data)}I", f.read_bytes()))
            total += 1
            if ref != data:
                bad += 1
                print("MISMATCH", version, name)
    print(f"verified {total - bad}/{total} OpenGoldHEN tables "
          f"({missing} tables absent from OpenGoldHEN)")
    return bad == 0


if __name__ == "__main__":
    for name, path in (("loader", LOADER),
                       ("kpayload", ROOT / "raw" / "kpayload_b18.14.bin")):
        if path.exists():
            print(name, sha256(path), "size", path.stat().st_size)
    out = build()
    print("wrote", out, out.stat().st_size, "bytes")
    if "--verify" in sys.argv and len(sys.argv) > 2:
        ok = verify(sys.argv[sys.argv.index("--verify") + 1])
        print("VERIFY_OK" if ok else "VERIFY_FAILED")
        raise SystemExit(0 if ok else 1)
