#!/usr/bin/env python3
"""Rebuild the shipped GoldHEN kpayload byte-for-byte from the reconstruction.

Inputs
------
* ``data/disassembly.txt``  every instruction with its exact bytes::

      FUNC <address> <body bytes> <instruction count> <ghidra name>
      <address>\\t<hex bytes>\\t<mnemonic operands>

* the shipped ``kpayload_b18.14.elfwrap`` itself, used only to regenerate the
  ELF header from structured fields (never copied) and to verify the result.

Pipeline
--------
1. ``rebuild/ehdr.py`` regenerates the 0x1000-byte ELF header + program header
   from parsed fields (no bytes copied from the original).
2. ``rebuild/payload.S`` is emitted from the disassembly: one ``.byte``
   directive per instruction (commented with its address and mnemonic) plus
   ``.byte`` data-gap directives for the bytes the disassembly does not claim.
   Instruction bytes and gap bytes tile the image exactly once.
3. ``as``/``cc`` + ``ld`` + ``objcopy`` turn the source into
   ``rebuild/payload.bin``.
4. ``rebuild/ehdr.bin`` + ``rebuild/payload.bin`` are concatenated into
   ``rebuild/kpayload_rebuilt.elf``; its SHA-256 must equal the shipped file.

Run ``--check`` for a quiet pass/fail used by the verifier.
"""

from __future__ import annotations

import hashlib
import json
import shutil
import struct
import subprocess
import sys
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
DATA = ROOT / "data"
REBUILD = ROOT / "rebuild"
ORIGINAL = ROOT.parent / "raw" / "kpayload_b18.14.elfwrap"

ELF_HEADER_FIELDS = (
    "e_ident",
    "e_type",
    "e_machine",
    "e_version",
    "e_entry",
    "e_phoff",
    "e_shoff",
    "e_flags",
    "e_ehsize",
    "e_phentsize",
    "e_phnum",
    "e_shentsize",
    "e_shnum",
    "e_shstrndx",
)
PHDR_FIELDS = (
    "p_type",
    "p_flags",
    "p_offset",
    "p_vaddr",
    "p_paddr",
    "p_filesz",
    "p_memsz",
    "p_align",
)


def sha256(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def load_original() -> bytes:
    return ORIGINAL.read_bytes()


def read_elf(raw: bytes) -> tuple[dict, list[dict]]:
    (e_ident, e_type, e_machine, e_version, e_entry, e_phoff, e_shoff,
     e_flags, e_ehsize, e_phentsize, e_phnum, e_shentsize, e_shnum,
     e_shstrndx) = struct.unpack_from("<16sHHIQQQIHHHHHH", raw, 0)
    header = dict(zip(ELF_HEADER_FIELDS, (
        e_ident, e_type, e_machine, e_version, e_entry, e_phoff, e_shoff,
        e_flags, e_ehsize, e_phentsize, e_phnum, e_shentsize, e_shnum,
        e_shstrndx,
    )))
    phdrs = []
    for index in range(e_phnum):
        fields = struct.unpack_from("<IIQQQQQQ", raw, e_phoff + index * e_phentsize)
        phdrs.append(dict(zip(PHDR_FIELDS, fields)))
    return header, phdrs


def regenerate_ehdr(header: dict, phdrs: list[dict]) -> bytes:
    """Regenerate the ELF header and program header table from fields."""
    out = bytearray()
    out += struct.pack(
        "<16sHHIQQQIHHHHHH",
        *(header[name] for name in ELF_HEADER_FIELDS),
    )
    for phdr in phdrs:
        out += struct.pack("<IIQQQQQQ", *(phdr[name] for name in PHDR_FIELDS))
    if len(out) > header["e_phoff"] + header["e_phnum"] * header["e_phentsize"]:
        raise SystemExit("regenerated header exceeds the load offset")
    out += b"\0" * (phdrs[0]["p_offset"] - len(out))
    return bytes(out)


def parse_disassembly() -> list[dict]:
    functions: list[dict] = []
    current: dict | None = None
    for line in (DATA / "disassembly.txt").read_text().splitlines():
        if not line or line.startswith("#"):
            continue
        if line.startswith("FUNC "):
            _, address, body_bytes, block_count, name = line.split(maxsplit=4)
            current = {
                "address": address,
                "body_bytes": int(body_bytes),
                "block_count": int(block_count),
                "ghidra_name": name,
                "instructions": [],
            }
            functions.append(current)
            continue
        if line.startswith("END "):
            current = None
            continue
        if "\t" not in line:
            continue
        if current is None:
            raise SystemExit(f"instruction outside a function: {line!r}")
        address, raw_bytes, text = line.split("\t", 2)
        current["instructions"].append((address, raw_bytes, text))
    return functions


def check_inventory(functions: list[dict], image_start: int, image: bytes) -> list[tuple[int, bytes]]:
    """Return instructions and the data gaps between them, tiling the image."""
    spans = []
    for function in functions:
        for address, raw_bytes, _ in function["instructions"]:
            spans.append((int(address, 16), bytes.fromhex(raw_bytes)))
    spans.sort()
    base = int(functions[0]["address"], 16)
    expected = image_start
    gap_count = gap_bytes = 0
    for address, code in spans:
        if address < expected:
            raise SystemExit(f"overlapping instruction at {address:x}")
        if address > expected:
            gap_bytes += address - expected
            gap_count += 1
        expected = address + len(code)
    if expected < image_start + len(image):
        gap_bytes += image_start + len(image) - expected
        gap_count += 1
    total = sum(len(code) for _, code in spans) + gap_bytes
    if total != len(image):
        raise SystemExit(f"coverage {total} != image {len(image)}")
    return spans


def emit_source(functions: list[dict], image_start: int, image: bytes) -> tuple[str, dict]:
    """Emit ``payload.S``: every instruction and every gap as ``.byte``."""
    lines = [
        "# Generated by build_rebuild.py from data/disassembly.txt. Do not edit.",
        f"# image base 0x{image_start:x}, {len(image)} bytes",
        '    .section .payload, "awx"',
        "    .globl payload_image",
        "payload_image:",
        "",
    ]
    stats = {
        "instructions": 0,
        "instruction_bytes": 0,
        "overlap_bytes": 0,
        "gap_ranges": 0,
        "gap_bytes": 0,
    }

    def emit_gap(start: int, end: int) -> None:
        for offset in range(start, end, 16):
            stop = min(offset + 16, end)
            block = image[offset - image_start:stop - image_start]
            lines.append(
                "    .byte "
                + ", ".join(f"0x{byte:02x}" for byte in block)
                + f"    # data @0x{offset:x}"
            )
        stats["gap_ranges"] += 1
        stats["gap_bytes"] += end - start

    def emit_code(address: int, code: bytes, comment: str) -> None:
        lines.append(
            f"    .byte {', '.join(f'0x{byte:02x}' for byte in code)}"
            f"    # {address:x} {comment}"
        )
        stats["instructions"] += 1
        stats["instruction_bytes"] += len(code)

    entries = [
        (int(address, 16), bytes.fromhex(raw_bytes), text, function["address"], function["ghidra_name"])
        for function in functions
        for address, raw_bytes, text in function["instructions"]
    ]
    entries.sort(key=lambda entry: entry[0])
    labels = {int(fn["address"], 16): fn["ghidra_name"] for fn in functions}
    labelled: set[int] = set()
    cursor = image_start
    for address, code, text, function_address, function_name in entries:
        end = address + len(code)
        if address > cursor:
            emit_gap(cursor, address)
        elif address < cursor:
            # Ghidra bodies are address sets and can overlap at a chunk
            # boundary.  The duplicated bytes must agree with the image.
            original = image[address - image_start:end - image_start]
            if original != code:
                raise SystemExit(
                    f"overlapping instruction bytes differ at 0x{address:x}"
                )
            stats["overlap_bytes"] += min(end, cursor) - address
            if end <= cursor:
                continue
            code = code[cursor - address:]
            address = cursor
            text = f"(continuation) {text}"
            end = address + len(code)
        if function_address in labels and function_address not in labelled:
            lines.append(f"L_{function_address}:    # {function_name} @0x{function_address:x}")
            labelled.add(function_address)
        emit_code(address, code, text)
        cursor = end
    if cursor < image_start + len(image):
        emit_gap(cursor, image_start + len(image))
    return "\n".join(lines) + "\n", stats


def toolchain() -> dict[str, str]:
    tools = {}
    for name in ("cc", "as", "ld", "objcopy", "objdump"):
        path = shutil.which(name)
        if path:
            tools[name] = path
    return tools


def assemble(source: Path, output: Path) -> None:
    link_script = REBUILD / "link.ld"
    link_script.write_text(
        "SECTIONS\n{\n"
        "  . = 0x100000;\n"
        "  .payload : { *(.payload) }\n"
        "  /DISCARD/ : { *(*) }\n"
        "}\n"
    )
    object_file = output.with_suffix(".o")
    elf_file = output.with_suffix(".elf")
    subprocess.run(["cc", "-c", "-o", str(object_file), str(source)], check=True)
    subprocess.run(
        ["ld", "-T", str(link_script), "-o", str(elf_file), str(object_file)],
        check=True,
    )
    subprocess.run(
        ["objcopy", "-O", "binary", "--only-section=.payload", str(elf_file), str(output)],
        check=True,
    )


def build(quiet: bool = False) -> dict:
    raw = load_original()
    header, phdrs = read_elf(raw)
    load = phdrs[0]
    image = raw[load["p_offset"]:load["p_offset"] + load["p_filesz"]]
    ehdr = regenerate_ehdr(header, phdrs)
    if raw[: len(ehdr)] != ehdr:
        raise SystemExit("regenerated ELF header differs from the shipped header")
    functions = parse_disassembly()
    check_inventory(functions, load["p_vaddr"], image)
    source_text, stats = emit_source(functions, load["p_vaddr"], image)
    (REBUILD / "payload.S").write_text(source_text)
    (REBUILD / "ehdr.bin").write_bytes(ehdr)
    with tempfile.TemporaryDirectory(prefix="goldhen-rebuild-") as tmp:
        payload = Path(tmp) / "payload.bin"
        assemble(REBUILD / "payload.S", payload)
        rebuilt_image = payload.read_bytes()
        rebuilt = ehdr + rebuilt_image
        result = {
            "original_sha256": sha256(raw),
            "rebuilt_sha256": sha256(rebuilt),
            "original_bytes": len(raw),
            "rebuilt_bytes": len(rebuilt),
            "image_bytes": len(image),
            "rebuilt_image_bytes": len(rebuilt_image),
            "image_sha256": sha256(image),
            "rebuilt_image_sha256": sha256(rebuilt_image),
            "image_match": rebuilt_image == image,
            "file_match": rebuilt == raw,
            **stats,
        }
        (REBUILD / "ehdr.json").write_text(
            json.dumps(
                {"header": {k: (v.hex() if k == "e_ident" else v) for k, v in header.items()},
                 "program_headers": phdrs},
                indent=1,
            )
            + "\n"
        )
        (REBUILD / "rebuild.json").write_text(json.dumps(result, indent=1) + "\n")
        if not quiet:
            for key, value in result.items():
                print(f"{key}: {value}")
            print("PASS" if result["file_match"] else "FAIL")
        return result


def main(argv: list[str]) -> int:
    quiet = "--check" in argv[1:]
    tools = toolchain()
    missing = [name for name in ("cc", "ld", "objcopy") if name not in tools]
    if missing:
        print(f"missing toolchain: {', '.join(missing)}", file=sys.stderr)
        return 2
    try:
        result = build(quiet=quiet)
    except (SystemExit, subprocess.CalledProcessError) as error:
        print(f"FAIL: {error}", file=sys.stderr)
        return 1
    return 0 if result["file_match"] else 1


if __name__ == "__main__":
    raise SystemExit(main(sys.argv))
