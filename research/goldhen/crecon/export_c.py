#!/usr/bin/env python3
"""Export the byte-verified C functions and re-verify them with GCC 11.

The functions in `c/` are the subset of the kpayload that has been expressed
as real C and recompiled to the exact original bytes.  GCC 11 is the only
tested version that reproduces every one of them, including the functions
whose code generation changed in GCC 12 and GCC 13.

Run from the repo root:

    .venv/bin/python research/goldhen/crecon/export_c.py

Writes `c/<addr>_<kind>.c`, `c/MANIFEST.json` and `c/verify_report.json`.
Exits non-zero if any exported function no longer matches.
"""
import hashlib
import json
import shutil
import subprocess
from pathlib import Path

import match_leaves as ml

OUT = Path(__file__).resolve().parent / "c"


def main():
    cases = ml.collect_cases()
    if OUT.exists():
        shutil.rmtree(OUT)
    OUT.mkdir(parents=True)
    build = OUT / ".build"
    build.mkdir()

    manifest = []
    lines = ["#!/bin/bash", "set -u", "cd /w"]

    for case in cases:
        addr = case["addr"]
        name = "0x%06x_%s.c" % (addr, case["kind"])
        src = OUT / name
        src.write_text(
            "/* GoldHEN 2.4b18.14 kpayload @ 0x%x, %d bytes, %s.\n"
            " * Recompiles byte-identically with GCC 11 at the recovered flags. */\n%s\n"
            % (addr, case["size"], case["kind"], case["src"])
        )
        manifest.append(
            {
                "address": "0x%x" % addr,
                "size": case["size"],
                "kind": case["kind"],
                "source": name,
                "symbols": {"0x%x" % a: n for a, n in case["symb"].items()},
                "cet": case["cet"],
                "target_sha256": hashlib.sha256(case["target"]).hexdigest(),
            }
        )
        if "aux" in case:
            manifest[-1]["aux"] = "0x%x" % case["aux"]

        obj = build / (name + ".o")
        elf = build / (name + ".elf")
        bin_ = build / (name + ".bin")
        ld = build / (name + ".ld")
        if "aux" in case:
            sections = ". = 0x%x; .aux : { *(.text.aux) } . = 0x%x; .f : { *(.text.f) } " % (
                case["aux"], addr
            )
        else:
            sections = ". = 0x%x; .f : { *(.text.f) } " % addr
        ld.write_text(
            "SECTIONS { " + sections +
            "/DISCARD/ : { *(.text) *(.data) *(.bss) *(.comment) *(.note*) *(.eh_frame) } }\n"
        )
        defs = " ".join("--defsym %s=0x%x" % (n, a) for a, n in case["symb"].items())
        cet = "-fcf-protection=full" if case["cet"] else "-fcf-protection=none"
        lines.append(
            "gcc $CFLAGS %s -c /w/%s -o /w/.build/%s.o && "
            "ld -o /w/.build/%s.elf /w/.build/%s.o -T /w/.build/%s.ld %s && "
            "objcopy -O binary --only-section=.f /w/.build/%s.elf /w/.build/%s.bin"
            % (cet, name, name, name, name, name, defs, name, name)
        )

    (build / "build.sh").write_text("\n".join(lines) + "\n")

    flags = " ".join(ml.CFLAGS)
    docker = subprocess.run(
        [
            "docker",
            "run",
            "--rm",
            "-e",
            "CFLAGS=" + flags,
            "-v",
            "%s:/w" % OUT,
            "-w",
            "/w",
            "gcc:11",
            "bash",
            "/w/.build/build.sh",
        ],
        capture_output=True,
        text=True,
    )
    compiler = "gcc:11 (Docker)"
    if docker.returncode != 0:
        compiler = "gcc:11 (Docker; build failed: %s)" % (
            docker.stderr.strip().splitlines()[-1][:120] if docker.stderr.strip() else "unknown"
        )

    report = []
    ok = 0
    for case in cases:
        addr = case["addr"]
        name = "0x%06x_%s.c" % (addr, case["kind"])
        bin_ = build / (name + ".bin")
        matched = bin_.exists() and bin_.read_bytes() == case["target"]
        if matched:
            ok += 1
        report.append(
            {
                "address": "0x%x" % addr,
                "kind": case["kind"],
                "status": "ok" if matched else "MISMATCH",
            }
        )

    (OUT / "MANIFEST.json").write_text(json.dumps(manifest, indent=2) + "\n")
    (OUT / "verify_report.json").write_text(
        json.dumps(
            {
                "compiler": compiler,
                "flags": flags + " (+ -fcf-protection=full|none per function)",
                "matched": ok,
                "total": len(cases),
                "functions": report,
            },
            indent=2,
        )
        + "\n"
    )
    shutil.rmtree(build, ignore_errors=True)
    print("exported %d functions, byte-identical: %d/%d" % (len(cases), ok, len(cases)))
    return 0 if ok == len(cases) else 1


if __name__ == "__main__":
    raise SystemExit(main())
