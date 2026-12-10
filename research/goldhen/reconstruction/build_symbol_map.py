#!/usr/bin/env python3
"""Build the GoldHEN 2.4b18.14 reconstruction tree from the Ghidra export.

The payload is stripped, so the original identifiers do not exist in the
artifact.  This tool does not pretend otherwise.  It assigns descriptive
names from evidence that *is* present -- referenced strings, the subsystem
they belong to, the role the function plays in that subsystem, and (for
functions with no strings of their own) the subsystem of their call-graph
neighbours -- and records the evidence and confidence for every name.

Outputs (all under research/goldhen/reconstruction):

  symbols.json            full evidence record for all functions
  symbols.csv             flat review table
  SYMBOLS.md              human-readable naming report
  source/functions/*.c    one annotated file per function
  source/goldhen_reconstruction.h   typedefs + prototypes for every function
  INDEX.md                complete function index with confidence
"""

from __future__ import annotations

import csv
import json
import keyword
import re
import sys
from collections import Counter, defaultdict
from pathlib import Path

GOLDHEN = Path(__file__).resolve().parents[1]
REPO = GOLDHEN.parents[1]
HERE = Path(__file__).resolve().parent
DATA = HERE / "data" / "functions.json"
DECOMPILED_DIR = GOLDHEN / "decompiled" / "functions"

FORMAT_RE = re.compile(r"%[-+ #0-9.*hlLzjt]*[diouxXeEfFgGaAcspn%]")
URL_RE = re.compile(r"https?://\S+|git@\S+")
NON_WORD_RE = re.compile(r"[^A-Za-z0-9]+")
CAMEL_RE = re.compile(r"(?<=[a-z0-9])(?=[A-Z])")
IDENT_RE = re.compile(r"^[A-Za-z_][A-Za-z0-9_]*$")

# Words that carry no naming value on their own.
STOP = {
    "the", "a", "an", "is", "are", "was", "were", "be", "been", "being",
    "of", "to", "in", "on", "at", "by", "for", "with", "from", "and", "or",
    "if", "it", "this", "that", "these", "those", "as", "not", "no", "yes",
    "error", "failed", "failure", "unable", "invalid", "success", "successful",
    "successfully", "returned", "return", "value", "string", "size", "length",
    "found", "starting", "started", "stopping", "stopped", "loading", "loaded",
    "unloading", "unloaded", "skipping", "skip", "using", "use", "via",
    "into", "out", "up", "down", "left", "right", "first", "last", "new",
    "old", "current", "next", "all", "any", "some", "none", "true", "false",
    "null", "zero", "one", "two", "three", "four", "five", "six", "seven",
    "eight", "nine", "ten", "done", "okay", "ok", "can", "will", "has",
    "have", "there", "here", "please", "available", "unavailable", "aborted",
    "requested", "processing", "completed", "status", "already", "taken",
    "space", "format", "type", "mode", "data", "file", "files", "text",
    "main", "common", "second", "secondtitle", "contents", "instance",
    "section", "function", "arguments", "description", "about", "version",
    "installed", "hooks", "patched", "created", "initialized", "executable",
    "app", "application", "process", "thread", "threads", "modules", "module",
    "kernel", "sys", "system", "user", "users", "local", "temp", "tmp",
}

# Ordered subsystem rules: first match wins.  Each rule is
# (name, keywords).  Keywords are matched against the lowercased,
# whitespace-normalised string corpus of the function.
SUBSYSTEMS: tuple[tuple[str, tuple[str, ...]], ...] = (
    ("ftp", ("ftp", "pasv", "stor ", "retr ")),
    ("binloader", ("binloader", "payloader", "payloads")),
    ("update", ("github", "commits", "repos", "updating", "update check",
                "/update")),
    ("remoteplay", ("sceremoteplay", "remote play")),
    ("shellcore", ("sceshellcore", "shellcore")),
    ("shellui", ("sceshellui", "shellui", "app.exe.sprx")),
    ("cheat", ("cheat", "trainer", "cheats")),
    ("plugin", ("plugin", "plugins", "g_plugindetails")),
    ("zip", ("zip", "unzip", "deflate", "inflate")),
    ("sysinfo", ("cpu_usage", "cpu_temp", "soc_temp", "vram_usage",
                 "scanline", "thread_count")),
    ("fps", ("fps", "framerate", "frame rate")),
    ("overlay", ("findwidgetbyname", "topmenu", "textcolor", "uimanager",
                 "appendchild", "setextendedproperty", "framescene",
                 "m_scene", "horizontalalignment", "shellui")),
    ("mount", ("mount", "mnt/", "usb0", "usb1", "ext0", "/mnt")),
    ("config", ("settings", "config", ".ini", ".json", "autorun")),
    ("notify", ("notification", "notify")),
    ("install", ("install", "installed", "installer")),
    ("klog", ("klog", "kernel log")),
    ("crypto", ("decrypt", "encrypt", "sha256", "aes", "hmac")),
    ("patch", ("patch update", "game update", "patches installed",
               "fake pkg", "fake self", "fake activation")),
    ("thread", ("thread", "pthread")),
)

ROLES: tuple[tuple[str, tuple[str, ...]], ...] = (
    ("_thread", ("thread",)),
    ("_ctor", ("ctor", "constructor")),
    ("_install", ("install", "installed")),
    ("_hooks", ("hook", "hooks")),
    ("_patches", ("patch", "patches")),
    ("_load", ("load", "loaded")),
    ("_unload", ("unload", "unloaded")),
    ("_init", ("init", "initialize")),
    ("_start", ("start", "starting")),
    ("_stop", ("stop", "stopping", "closing")),
    ("_handler", ("handler", "callback")),
    ("_parse", ("parse", "syntax", "xml", "json")),
    ("_queue", ("queue",)),
)

# Functions whose identity is established by harder evidence than string
# heuristics: the ELF entry point and the three offset-table dispatchers that
# were extracted and verified natively by native_tables.py.
IDENTITY_OVERRIDES: dict[str, tuple[str, str]] = {
    "001025f8": (
        "goldhen_entry",
        "ELF e_entry; installs the patch sets and prints the version banner",
    ),
    "00105ffe": (
        "goldhen_offsets_dispatch",
        "writes the 114-entry GoldHEN offset table; verified by native execution",
    ),
    "00106524": (
        "ksdk_offsets_dispatch",
        "writes the 77-entry KSDK offset table; verified by native execution",
    ),
    "001067b7": (
        "proc_offsets_dispatch",
        "returns the 4-entry proc offset pair; verified by native execution",
    ),
}

C_KEYWORDS = set(keyword.kwlist) | {
    "int", "char", "long", "short", "float", "double", "void", "signed",
    "unsigned", "const", "volatile", "struct", "union", "enum", "static",
    "extern", "register", "auto", "sizeof", "typedef", "inline", "restrict",
    "switch", "case", "default", "break", "continue", "goto", "while", "do",
    "else", "for", "if", "return",
}


def clean_string(value: str) -> str:
    value = URL_RE.sub(" ", value)
    value = FORMAT_RE.sub(" ", value)
    value = value.replace("[GoldHEN]", " ")
    value = CAMEL_RE.sub(" ", value)
    value = NON_WORD_RE.sub(" ", value)
    return " ".join(value.split()).lower()


def split_identifiers(value: str) -> list[str]:
    """Split snake_case and camelCase API names into lowercase words."""
    parts = re.split(r"[^A-Za-z0-9]+", value)
    words: list[str] = []
    for part in parts:
        if not part:
            continue
        for piece in CAMEL_RE.sub(" ", part).split():
            words.append(piece.lower())
    return words


def corpus(fn: dict) -> str:
    return " ".join(fn.get("strings", [])).lower()


def detect_subsystem(fn: dict) -> tuple[str | None, str | None]:
    """Score subsystem evidence instead of taking the first keyword hit.

    A keyword in the function's primary (first) string is strong evidence;
    a keyword repeated across several strings adds weight.  A single weak
    incidental hit is not enough to prefix the name, which keeps names such
    as a RemotePlay patch from being labelled shellui because one argument
    string happened to contain "executable".
    """
    strings = fn.get("strings") or []
    if not strings:
        return None, None
    lowered = [s.lower() for s in strings]
    best_score = 0
    best: tuple[str, str] | None = None
    for name, keys in SUBSYSTEMS:
        matched = [key for key in keys if any(key in s for s in lowered)]
        if not matched:
            continue
        score = len(matched)
        if any(any(key in s for key in matched) for s in lowered[:1]):
            score += 3
        if sum(1 for s in lowered if any(key in s for key in matched)) > 1:
            score += 1
        if score > best_score:
            best_score = score
            best = (name, matched[0])
    if best is None or best_score < 3:
        return None, None
    return best


def detect_role(fn: dict) -> tuple[str | None, str | None]:
    strings = fn.get("strings") or []
    if not strings:
        return None, None
    lowered = [s.lower() for s in strings]
    first = lowered[0]
    for suffix, keys in ROLES:
        for key in keys:
            if key in first:
                return suffix, key
    for suffix, keys in ROLES:
        for key in keys:
            hits = sum(1 for s in lowered if key in s)
            if hits >= 2:
                return suffix, key
    return None, None


def name_tokens(fn: dict, limit: int = 4) -> list[str]:
    tokens: list[str] = []
    for value in fn.get("strings", []):
        for word in split_identifiers(clean_string(value)):
            if word in STOP or len(word) < 3 or word.isdigit():
                continue
            if re.fullmatch(r"[0-9a-f]{8,}", word):
                continue
            tokens.append(word)
    # Deduplicate while preserving order, then keep the most specific few.
    seen: set[str] = set()
    ordered: list[str] = []
    for token in tokens:
        if token not in seen:
            seen.add(token)
            ordered.append(token)
    return ordered[:limit]


def infer_name(fn: dict) -> tuple[str, str, str, list[str]]:
    """Return (name, confidence, evidence_kind, evidence_values)."""
    tokens = name_tokens(fn)
    subsystem, subsystem_key = detect_subsystem(fn)
    role, role_key = detect_role(fn)

    if tokens:
        parts: list[str] = []
        if subsystem:
            parts.append(subsystem)
        for token in tokens:
            if token in parts:
                continue
            parts.append(token)
            if len(parts) >= 5:
                break
        name = "_".join(parts)
        name = re.sub(r"_+", "_", name).strip("_")
        # Only add the role suffix when the name does not already express it;
        # otherwise names read as "...installed_install".
        if role:
            role_words = {w for w in role.strip("_").split("_") if w}
            name_words = set(name.split("_"))
            if not (role_words & name_words) and not name.endswith(role):
                name += role
        name = name[:56].strip("_")
        confidence = "high" if (subsystem and role) else "medium"
        evidence = fn.get("strings", [])[:3]
        return name, confidence, "strings", evidence

    if subsystem:
        addr = fn["address"].replace("0x", "").lstrip("0") or "0"
        return f"{subsystem}_sub_{addr}", "low", "subsystem-keyword", [subsystem_key or ""]

    addr = fn["address"].replace("0x", "").lstrip("0") or "0"
    return f"sub_{addr}", "low", "none", []


def sanitize(name: str) -> str:
    name = re.sub(r"[^A-Za-z0-9_]", "_", name)
    name = re.sub(r"_+", "_", name).strip("_").lower()
    if not name:
        name = "sub"
    if name[0].isdigit():
        name = "sub_" + name
    if name in C_KEYWORDS:
        name += "_fn"
    return name


def unique_name(name: str, used: set[str], addr: str) -> str:
    if name not in used:
        used.add(name)
        return name
    suffix = addr.replace("0x", "").lstrip("0") or "0"
    candidate = f"{name}_{suffix}"
    used.add(candidate)
    return candidate


def name_grade(symbol: dict, string_counts: Counter[str]) -> tuple[str, str]:
    """Grade a name by what the artifact actually proves.

    * proven      -- the attribution is grounded in evidence only this
                     function satisfies: native verification or a string
                     referenced by exactly one function.
    * supported   -- weak evidence that is consistent but not exclusive.
    * hypothesis  -- address-only or inherited from the call graph; not a
                     claim about the original identifier.
    """
    if symbol["evidence_kind"] == "verified-analysis":
        return "proven", "verified by native analysis of the extracted table"
    if symbol["evidence_kind"] == "strings":
        unique = [s for s in symbol["strings"] if string_counts[s] == 1]
        if unique:
            return (
                "proven",
                f"unique string attribution ({unique[0]!r} is referenced "
                "only from this function)",
            )
        return "supported", "shared string evidence: the strings appear elsewhere"
    if symbol["evidence_kind"] == "subsystem-keyword":
        return "supported", "subsystem keyword with a single string"
    if symbol["evidence_kind"] == "call-graph-cluster":
        return "hypothesis", "inherited from a call-graph neighbour only"
    return "hypothesis", "address only: no behavioral evidence in the artifact"


def neighbour_subsystem(fn: dict, by_addr: dict[str, dict]) -> str | None:
    votes: Counter[str] = Counter()
    for addr in fn.get("callers", []) + fn.get("callees", []):
        other = by_addr.get(addr)
        if not other:
            continue
        subsystem = other.get("subsystem")
        if subsystem:
            votes[subsystem] += 1
    if not votes:
        return None
    name, count = votes.most_common(1)[0]
    total = sum(votes.values())
    if count >= 2 and count * 2 >= total:
        return name
    return None


TYPEDEFS = """\
#ifndef GOLDHEN_RECONSTRUCTION_H
#define GOLDHEN_RECONSTRUCTION_H

/* GoldHEN 2.4b18.14 reconstruction.
 *
 * Original symbols are absent from the shipped payload.  Names in this
 * header are inferred from referenced strings and call-graph context; see
 * SYMBOLS.md and symbols.json for the evidence and confidence of each name.
 * The typedefs mirror Ghidra's decompiler types so the recovered bodies are
 * self-consistent C.
 */

#include <stddef.h>
#include <stdint.h>

typedef unsigned char undefined1;
typedef unsigned short undefined2;
typedef unsigned int undefined4;
typedef unsigned long long undefined8;
typedef unsigned char undefined;
typedef unsigned char byte;
typedef signed char sbyte;
typedef unsigned short ushort;
typedef unsigned int uint;
typedef unsigned long ulong;
typedef long long longlong;
typedef unsigned long long ulonglong;
typedef unsigned char code;
typedef unsigned long dword;
typedef unsigned short word;

/* Prototypes for every recovered function. */
"""


def main() -> int:
    data_path = Path(sys.argv[1]) if len(sys.argv) > 1 else DATA
    out_dir = Path(sys.argv[2]) if len(sys.argv) > 2 else HERE
    out_dir.mkdir(parents=True, exist_ok=True)

    data = json.loads(data_path.read_text())
    functions = data["functions"]
    by_addr = {fn["address"]: fn for fn in functions}

    # Pass 1: evidence from the function's own strings.
    for fn in functions:
        subsystem, key = detect_subsystem(fn)
        fn["subsystem"] = subsystem
        fn["subsystem_key"] = key

    # Pass 2: propagate the subsystem across the call graph.  Repeating the
    # pass lets string-less helpers inherit from helpers discovered earlier.
    for fn in functions:
        fn["cluster_subsystem"] = None
    for _ in range(4):
        changed = 0
        for fn in functions:
            if fn["subsystem"] or fn["cluster_subsystem"]:
                continue
            found = neighbour_subsystem(fn, by_addr)
            if found:
                fn["cluster_subsystem"] = found
                changed += 1
        if not changed:
            break

    string_counts: Counter[str] = Counter(
        value for fn in functions for value in fn.get("strings", [])
    )

    used: set[str] = set()
    symbols = []
    for fn in functions:
        override = IDENTITY_OVERRIDES.get(fn["address"])
        if override:
            name, confidence, kind, evidence = (
                override[0],
                "high",
                "verified-analysis",
                [override[1]],
            )
            name = unique_name(sanitize(name), used, fn["address"])
        else:
            name, confidence, kind, evidence = infer_name(fn)
        if override:
            pass
        elif kind == "none" and fn.get("cluster_subsystem"):
            addr = fn["address"].replace("0x", "").lstrip("0") or "0"
            name = f"{fn['cluster_subsystem']}_sub_{addr}"
            confidence = "low"
            kind = "call-graph-cluster"
            evidence = [fn["cluster_subsystem"]]
        if not override:
            name = unique_name(sanitize(name), used, fn["address"])

        # Rebuild the prototype with the reconstructed name.  Ghidra's
        # signature starts with the return type, so replace the name token
        # itself rather than comparing the prefix.
        signature = fn["signature"]
        prototype = re.sub(
            r"\b" + re.escape(fn["ghidra_name"]) + r"\b", name, signature, count=1
        )

        symbol = {
            "address": fn["address"],
            "original_name": None,
            "inferred_name": name,
            "confidence": confidence,
            "evidence_kind": kind,
            "evidence": evidence,
                "subsystem": fn.get("subsystem") or fn.get("cluster_subsystem"),
                "ghidra_name": fn["ghidra_name"],
                "signature": signature,
                "prototype": prototype,
                "body_bytes": fn["body_bytes"],
                "instruction_count": fn["instruction_count"],
                "block_count": fn["block_count"],
                "callers": fn["callers"],
                "callees": fn["callees"],
                "strings": fn["strings"],
                "data_refs": fn["data_refs"],
                "constants": fn["constants"],
        }
        symbol["name_grade"], symbol["name_proof"] = name_grade(
            symbol, string_counts
        )
        symbols.append(symbol)

    # Only address-derived Ghidra names are safe to rewrite textually; a plain
    # word such as "entry" would otherwise be replaced inside ordinary C.
    mapping = {
        s["ghidra_name"]: s["inferred_name"]
        for s in symbols
        if re.fullmatch(r"(thunk_)?FUN_[0-9a-f]+", s["ghidra_name"])
    }
    entry_name = next(
        (s["inferred_name"] for s in symbols if s["address"] == "001025f8"), None
    )
    rename_pattern = re.compile(
        r"\b(" + "|".join(sorted((re.escape(k) for k in mapping), key=len, reverse=True)) + r")\b"
    )
    entry_pattern = re.compile(r"\bentry(?=\s*\()")

    # Function-pointer globals are named _FUN_<addr>; point them at the same
    # reconstructed function with a p_ prefix.
    pointer_pattern = re.compile(r"\b_FUN_([0-9a-f]+)\b")

    def rename(text: str) -> str:
        text = rename_pattern.sub(lambda m: mapping[m.group(1)], text)
        text = pointer_pattern.sub(
            lambda m: "p_" + mapping.get("FUN_" + m.group(1), "_FUN_" + m.group(1)),
            text,
        )
        if entry_name:
            text = entry_pattern.sub(entry_name, text)
        return text

    (out_dir / "symbols.json").write_text(
        json.dumps(
            {
                "source_sha256": data["sha256"],
                "function_count": len(symbols),
                "naming_policy": (
                    "evidence-backed inferred; original names are absent from "
                    "the stripped payload"
                ),
                "counts": dict(Counter(s["confidence"] for s in symbols)),
                "symbols": symbols,
            },
            indent=2,
        )
        + "\n"
    )

    with (out_dir / "symbols.csv").open("w", newline="") as handle:
        writer = csv.writer(handle)
        writer.writerow(
            ["address", "inferred_name", "confidence", "subsystem", "evidence"]
        )
        for s in symbols:
            writer.writerow(
                [
                    s["address"],
                    s["inferred_name"],
                    s["confidence"],
                    s["subsystem"] or "",
                    " | ".join(s["evidence"]),
                ]
            )

    # Per-function source tree, with the evidence header on each file.
    source_dir = out_dir / "source"
    functions_dir = source_dir / "functions"
    functions_dir.mkdir(parents=True, exist_ok=True)
    # Clear stale output from earlier naming passes so the tree always matches
    # the current symbol map exactly.
    for stale in functions_dir.glob("*.c"):
        stale.unlink()
    emitted = 0
    for s in symbols:
        original = DECOMPILED_DIR / f"{s['address']}_{s['ghidra_name']}.c"
        if not original.exists():
            continue
        body = rename(original.read_text())
        header = (
            "/*\n"
            f" * GoldHEN 2.4b18.14 reconstruction -- {s['inferred_name']}\n"
            f" * address:    0x{s['address'].lstrip('0') or '0'}\n"
            f" * size:       {s['body_bytes']} bytes, "
            f"{s['instruction_count']} instructions, {s['block_count']} blocks\n"
            f" * confidence: {s['confidence']} ({s['evidence_kind']})\n"
            f" * name grade: {s['name_grade']} -- {s['name_proof']}\n"
            f" * evidence:   {' | '.join(s['evidence']) if s['evidence'] else 'none'}\n"
            " *\n"
            " * Decompiler output with inferred names applied.  This is analysis\n"
            " * output, not original source; behavior has not been differentially\n"
            " * verified for this function unless stated in VERIFICATION.md.\n"
            " */\n\n"
        )
        (functions_dir / f"{s['address']}_{s['inferred_name']}.c").write_text(
            header + body
        )
        emitted += 1

    # Master header with typedefs and every prototype.
    header_lines = [TYPEDEFS]
    for s in symbols:
        prototype = s["prototype"].rstrip()
        if not prototype.endswith(";"):
            prototype += ";"
        header_lines.append(f"{prototype}\n")
    header_lines.append("\n#endif /* GOLDHEN_RECONSTRUCTION_H */\n")
    (source_dir / "goldhen_reconstruction.h").write_text("".join(header_lines))

    high = [s for s in symbols if s["confidence"] == "high"]
    medium = [s for s in symbols if s["confidence"] == "medium"]
    low = [s for s in symbols if s["confidence"] == "low"]
    by_subsystem = Counter(s["subsystem"] or "unclassified" for s in symbols)

    report = [
        "# GoldHEN 2.4b18.14 reconstruction symbol map",
        "",
        f"- source SHA-256: `{data['sha256']}`",
        f"- functions: **{len(symbols)}**",
        f"- high-confidence inferred names: **{len(high)}**",
        f"- medium-confidence inferred names: **{len(medium)}**",
        f"- low-confidence (address/cluster) names: **{len(low)}**",
        "",
        "The original identifiers are not present in the stripped payload.",
        "Every name below is inferred from evidence in the artifact: strings the",
        "function references, the subsystem those strings belong to, the role the",
        "function plays, and for string-less functions the subsystem of their",
        "call-graph neighbours. The evidence for each name is recorded in",
        "`symbols.json` and `symbols.csv`; address-only names are explicitly",
        "marked low confidence and are not presented as original symbols.",
        "",
        "## Functions by subsystem",
        "",
        "| subsystem | functions |",
        "| --- | ---: |",
    ]
    for name, count in by_subsystem.most_common():
        report.append(f"| `{name}` | {count} |")
    report += [
        "",
        "## High-confidence names",
        "",
        "| address | inferred name | evidence |",
        "| --- | --- | --- |",
    ]
    for s in high:
        evidence = " / ".join(s["evidence"][:2]).replace("|", "\\|").replace("\n", " ")
        report.append(f"| `{s['address']}` | `{s['inferred_name']}` | {evidence} |")
    (out_dir / "SYMBOLS.md").write_text("\n".join(report) + "\n")

    # Name proofs: every name carries an explicit grade, and the grade
    # rule is machine-checked by verify_reconstruction.py.
    grade_counts = Counter(s["name_grade"] for s in symbols)
    proof_lines = [
        "# GoldHEN 2.4b18.14 name proofs",
        "",
        f"- functions: **{len(symbols)}**",
        f"- proven: **{grade_counts['proven']}**",
        f"- supported: **{grade_counts['supported']}**",
        f"- hypothesis: **{grade_counts['hypothesis']}**",
        "",
        "The original identifiers are absent from the stripped payload, so no",
        "name here is an original symbol. Every function still has a name and",
        "an explicit proof grade; nothing is left anonymous.",
        "",
        "## Grading rule",
        "",
        "- **proven** -- attribution follows from evidence only this function",
        "  satisfies: native verification of an extracted table, or a string",
        "  referenced from exactly one function.",
        "- **supported** -- several weak observations (strings, keywords,",
        "  subsystem) agree, but none is exclusive to the function.",
        "- **hypothesis** -- address-only or inherited from call-graph",
        "  neighbours; recorded so no function is unnamed, not a claim.",
        "",
        "## Proven names",
        "",
        "| address | name | proof |",
        "| --- | --- | --- |",
    ]
    for s in symbols:
        if s["name_grade"] != "proven":
            continue
        proof_lines.append(
            f"| `{s['address']}` | `{s['inferred_name']}` | "
            f"{s['name_proof'].replace('|', '\\|')} |"
        )
    (out_dir / "NAME_PROOFS.md").write_text("\n".join(proof_lines) + "\n")
    (out_dir / "name_proofs.json").write_text(
        json.dumps(
            {
                "function_count": len(symbols),
                "counts": dict(grade_counts),
                "proofs": {
                    s["address"]: {
                        "name": s["inferred_name"],
                        "grade": s["name_grade"],
                        "proof": s["name_proof"],
                    }
                    for s in symbols
                },
            },
            indent=2,
        )
        + "\n"
    )

    index = [
        "# GoldHEN 2.4b18.14 function index",
        "",
        f"{len(symbols)} functions, {sum(s['body_bytes'] for s in symbols)} bytes of",
        f"recovered code, {sum(s['instruction_count'] for s in symbols)} instructions.",
        "",
        "| # | address | name | bytes | insns | blocks | confidence | subsystem |",
        "| ---: | --- | --- | ---: | ---: | ---: | --- | --- |",
    ]
    for i, s in enumerate(symbols, 1):
        index.append(
            f"| {i} | `{s['address']}` | `{s['inferred_name']}` | "
            f"{s['body_bytes']} | {s['instruction_count']} | {s['block_count']} | "
            f"{s['confidence']} | {s['subsystem'] or ''} |"
        )
    (out_dir / "INDEX.md").write_text("\n".join(index) + "\n")

    print(
        f"functions={len(symbols)} high={len(high)} medium={len(medium)} "
        f"low={len(low)} emitted={emitted} proven={grade_counts['proven']} "
        f"supported={grade_counts['supported']} "
        f"hypothesis={grade_counts['hypothesis']}"
    )
    print(f"wrote {out_dir / 'NAME_PROOFS.md'}")
    print(f"wrote {out_dir / 'symbols.json'}")
    print(f"wrote {out_dir / 'SYMBOLS.md'}")
    print(f"wrote {out_dir / 'INDEX.md'}")
    print(f"wrote {source_dir / 'goldhen_reconstruction.h'}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
