#!/usr/bin/env python3
"""Rapid reconstruction helpers for the GoldHEN kpayload.

Subcommands:
    triage       rank the remaining functions, find solved-shape templates and
                 unresolved duplicate families.
    clone        build clone candidates from solved shapes and test them.
    test         compile one C file at a function address and diff it.

Run from the repo root:
    .venv/bin/python research/goldhen/crecon/rapid.py triage
    .venv/bin/python research/goldhen/crecon/rapid.py clone --test --emit
    .venv/bin/python research/goldhen/crecon/rapid.py test 0x138bb8 src.c \
        --defsym enabled=0x18a2eb --defsym getf=0x119118 ...

The cloner is deliberately conservative. It only proposes a clone when the
instruction shape, register allocation, instruction lengths, non-symbol
immediates and CET mode agree, and every varying address maps to exactly one
symbol from the solved template. Candidates are still compiled and byte-compared
before `--emit` writes them to clones.py.
"""
from __future__ import annotations

import argparse
import json
import shutil
import subprocess
import sys
from collections import Counter, defaultdict
from pathlib import Path

from capstone import CS_ARCH_X86, CS_GRP_CALL, CS_GRP_JUMP, CS_MODE_64, Cs
from capstone.x86 import X86_OP_IMM, X86_OP_MEM, X86_OP_REG, X86_REG_RIP

import match_leaves as ml

ROOT = ml.ROOT
WORK = ROOT / "research/goldhen/crecon/build_rapid"
CLONES = ROOT / "research/goldhen/crecon/clones.py"
CANDIDATES = ROOT / "research/goldhen/crecon/clone_candidates.json"
MATCHES = ROOT / "research/goldhen/crecon/clone_matches.json"
TRIAGE = ROOT / "research/goldhen/crecon/triage.json"

MD = Cs(CS_ARCH_X86, CS_MODE_64)
MD.detail = True


def functions():
    return json.loads(ml.FUNCS.read_text())["functions"]


def raw_for(addr, size):
    raw = ml.RAW.read_bytes()
    off = addr - ml.BASE
    return raw[off : off + size]


def insns_for(data, addr):
    return list(MD.disasm(data, addr))


def _ref(kind, value):
    return kind, value


def slots_for(insns):
    """Return address-bearing operand slots as (insn, operand, kind, value)."""
    out = []
    for ii, ins in enumerate(insns):
        is_branch = ins.group(CS_GRP_JUMP) or ins.group(CS_GRP_CALL)
        for oi, op in enumerate(ins.operands):
            if op.type == X86_OP_IMM:
                if is_branch:
                    # Capstone resolves x86 relative branches to the absolute
                    # target already; adding ins.size would double-count it.
                    value = op.imm
                    kind = "rel"
                else:
                    value = op.imm
                    kind = "abs"
            elif (
                op.type == X86_OP_MEM
                and op.mem.base == X86_REG_RIP
            ):
                value = ins.address + ins.size + op.mem.disp
                kind = "mem"
            else:
                continue
            out.append((ii, oi, kind, value))
    return out


def shape_for(data, addr, symb, ref_slots=None):
    """Normalized instruction shape plus the slots that hold symbol addresses.

    `ref_slots`, when supplied, is the template's set of address-bearing
    operands.  Every matching operand on the target is then treated as a
    symbol reference even though the target's symbol names are unknown.
    """
    insns = insns_for(data, addr)
    # case["symb"] is address -> symbol name, matching the harness.
    by_addr = {value: name for value, name in symb.items()}
    slots = slots_for(insns)
    slot_map = {(ii, oi): (kind, value) for ii, oi, kind, value in slots}
    refs = []
    shape = []
    for ii, ins in enumerate(insns):
        ops = []
        for oi, op in enumerate(ins.operands):
            if op.type == X86_OP_REG:
                ops.append(("r", ins.reg_name(op.reg)))
            elif op.type == X86_OP_IMM:
                kind, value = slot_map.get((ii, oi), ("imm", op.imm))
                is_ref = (ref_slots is not None and (ii, oi) in ref_slots) or (
                    ref_slots is None and value in by_addr
                )
                if is_ref:
                    ops.append(("ref",))
                    refs.append((ii, oi, value))
                elif kind == "rel":
                    target = value
                    if addr <= target < addr + len(data):
                        ops.append(("rel", target - addr))
                    else:
                        ops.append(("tail", target))
                else:
                    ops.append(("imm", value))
            elif op.type == X86_OP_MEM:
                mem = op.mem
                if mem.base == X86_REG_RIP:
                    value = ins.address + ins.size + mem.disp
                    is_ref = (ref_slots is not None and (ii, oi) in ref_slots) or (
                        ref_slots is None and value in by_addr
                    )
                    if is_ref:
                        ops.append(("ref",))
                        refs.append((ii, oi, value))
                    else:
                        ops.append(("memrip", value))
                else:
                    ops.append(
                        (
                            "m",
                            ins.reg_name(mem.base) if mem.base else None,
                            ins.reg_name(mem.index) if mem.index else None,
                            mem.scale,
                            mem.disp,
                        )
                    )
            else:
                ops.append(("?",))
        shape.append((ins.mnemonic, tuple(ops), ins.size))
    return tuple(shape), refs, len(insns)


def loose_shape(data, addr):
    """Address-agnostic skeleton used to find plausible templates cheaply."""
    shape = []
    for ins in insns_for(data, addr):
        ops = []
        for op in ins.operands:
            if op.type == X86_OP_REG:
                ops.append(("r", ins.reg_name(op.reg)))
            elif op.type == X86_OP_IMM:
                ops.append(("imm",))
            elif op.type == X86_OP_MEM:
                mem = op.mem
                ops.append(
                    (
                        "m",
                        ins.reg_name(mem.base) if mem.base else None,
                        ins.reg_name(mem.index) if mem.index else None,
                        mem.scale,
                        0 if mem.base == X86_REG_RIP else mem.disp,
                    )
                )
            else:
                ops.append(("?",))
        shape.append((ins.mnemonic, tuple(ops), ins.size))
    return tuple(shape)


def cet_for(data):
    return data.startswith(b"\xf3\x0f\x1e\xfa")


def template_index(cases):
    index = defaultdict(list)
    for case in cases:
        addr = case["addr"]
        data = case["target"]
        key = (cet_for(data), loose_shape(data, addr))
        index[key].append(case)
    return index


def clone_candidate(template, target, target_data):
    """Map a solved template's symbols onto a same-shape target."""
    shape_t, refs_t, count_t = shape_for(
        template["target"], template["addr"], template["symb"]
    )
    ref_slots = {(ii, oi) for ii, oi, _ in refs_t}
    shape_n, refs_n, count_n = shape_for(
        target_data, target, {}, ref_slots=ref_slots
    )
    if shape_t != shape_n or count_t != count_n or cet_for(
        template["target"]
    ) != cet_for(target_data):
        return None
    if len(refs_t) != len(refs_n):
        return None
    name_by_addr = {value: name for value, name in template["symb"].items()}
    addr_by_name = {}
    for (ii, oi, old_value), (_, _, new_value) in zip(refs_t, refs_n):
        name = name_by_addr.get(old_value)
        if name is None:
            return None
        if name in addr_by_name and addr_by_name[name] != new_value:
            return None
        addr_by_name[name] = new_value
    if set(addr_by_name) != set(template["symb"].values()):
        return None
    new_symb = {value: name for name, value in addr_by_name.items()}
    return {
        "addr": target,
        "template": template["addr"],
        "kind": template["kind"] + "_clone",
        "src": template["src"],
        "symb": new_symb,
        "cet": template["cet"],
    }


def unresolved_functions(cases):
    solved = {c["addr"] for c in cases}
    out = []
    for f in functions():
        addr = int(f["address"], 16)
        if addr in solved:
            continue
        out.append((addr, f))
    return out


def categorize(data, addr, insns):
    """Separate honest C candidates from glue that is not reconstructible."""
    mn = [i.mnemonic for i in insns]
    if len(insns) == 2 and mn[0] == "mov" and mn[1] == "jmp":
        return "syscall_stub"
    if "syscall" in mn:
        return "inline_syscall"
    if mn and mn[0] == "endbr64" and mn[-1] == "jmp" and len(insns) <= 2:
        return "import_thunk"
    for ins in insns:
        if ins.mnemonic.startswith("j") and ins.mnemonic != "jmp":
            op = ins.operands[0]
            if op.type == X86_OP_IMM and not (
                addr <= op.imm < addr + len(data)
            ):
                return "split_body"
    return "c_function"


def build_triage():
    cases = ml.collect_cases()
    index = template_index(cases)
    remaining = unresolved_functions(cases)
    clones = []
    dup = defaultdict(list)
    ranked = []
    for addr, f in remaining:
        data = raw_for(addr, f["body_bytes"])
        insns = insns_for(data, addr)
        category = categorize(data, addr, insns)
        actionable = category == "c_function"
        key = (cet_for(data), loose_shape(data, addr))
        if actionable:
            dup[key].append(addr)
        candidates = index.get(key, []) if actionable else []
        clone = None
        for template in candidates:
            clone = clone_candidate(template, addr, data)
            if clone:
                clone["bytes"] = f["body_bytes"]
                clones.append(clone)
                break
        ranked.append(
            {
                "addr": addr,
                "bytes": f["body_bytes"],
                "insns": len(insns),
                "calls": sum(1 for i in insns if i.mnemonic == "call"),
                "jumps": sum(1 for i in insns if i.mnemonic.startswith("j")),
                "category": category,
                "actionable": actionable,
                "clone": clone["template"] if clone else None,
                "duplicate_group": len(dup[key]),
            }
        )
    size_by_addr = {addr: f["body_bytes"] for addr, f in remaining}
    groups = [
        {"count": len(v), "addresses": v, "bytes": size_by_addr[v[0]]}
        for v in dup.values()
        if len(v) > 1
    ]
    groups.sort(key=lambda g: (-g["count"], g["bytes"]))
    ranked.sort(
        key=lambda r: (
            not r["actionable"],
            r["clone"] is None,
            -r["duplicate_group"],
            r["calls"] > 0,
            r["bytes"],
        )
    )
    cats = defaultdict(int)
    for r in ranked:
        cats[r["category"]] += 1
    result = {
        "solved": len(cases),
        "remaining": len(remaining),
        "actionable": sum(1 for r in ranked if r["actionable"]),
        "categories": dict(cats),
        "clone_candidates": len(clones),
        "duplicate_groups": len(groups),
        "clones": clones,
        "groups": groups,
        "ranked": ranked,
    }
    TRIAGE.write_text(json.dumps(result, indent=1) + "\n")
    CANDIDATES.write_text(json.dumps(clones, indent=1) + "\n")
    return result


def write_batch(candidates):
    if WORK.exists():
        shutil.rmtree(WORK)
    (WORK / "src").mkdir(parents=True)
    (WORK / "target").mkdir()
    sizes = {int(f["address"], 16): f["body_bytes"] for f in functions()}
    lines = ["#!/bin/bash", "set -u", "ok=0; tot=0"]
    for i, c in enumerate(candidates):
        (WORK / "src" / f"{i}.c").write_text(c["src"] + "\n")
        (WORK / "target" / f"{i}.bin").write_bytes(
            raw_for(c["addr"], sizes[c["addr"]])
        )
        (WORK / f"{i}.ld").write_text(
            "SECTIONS { . = 0x%x; .f : { *(.text.f)%s } "
            "/DISCARD/ : { *(.text) *(.data) *(.bss) *(.comment) "
            "*(.note*) *(.eh_frame) } }\n"
            % (c["addr"], " *(.text.*)" if c.get("allfunc") else "")
        )
        defs = " ".join(
            "--defsym %s=0x%x" % (n, int(a, 0) if isinstance(a, str) else a)
            for a, n in c["symb"].items()
        )
        cet = "-fcf-protection=full" if c["cet"] else "-fcf-protection=none"
        lines.append(
            "gcc $CFLAGS %s -c /w/src/%d.c -o /w/%d.o 2>/dev/null || "
            "{ echo '%d COMPILE_FAIL'; continue; }" % (cet, i, i, i)
        )
        lines.append(
            "objcopy --set-section-alignment .text.f=1 /w/%d.o /w/%d.a.o "
            "2>/dev/null || cp /w/%d.o /w/%d.a.o" % (i, i, i, i)
        )
        lines.append(
            "ld -o /w/%d.elf /w/%d.a.o -T /w/%d.ld %s 2>/dev/null || "
            "{ echo '%d LINK_FAIL'; continue; }" % (i, i, i, defs, i)
        )
        lines.append(
            "objcopy -O binary --only-section=.f /w/%d.elf /w/%d.bin "
            "2>/dev/null || { echo '%d OBJCOPY_FAIL'; continue; }" % (i, i, i)
        )
        lines.append("tot=$((tot+1))")
        lines.append(
            "if cmp -s /w/%d.bin /w/target/%d.bin; then ok=$((ok+1)); "
            "echo '%d MATCH 0x%x'; else echo '%d DIFF 0x%x'; fi"
            % (i, i, i, c["addr"], i, c["addr"])
        )
    lines.append('echo "SUMMARY $ok/$tot"')
    (WORK / "run.sh").write_text("\n".join(lines) + "\n")
    (WORK / "run.sh").chmod(0o755)


def run_batch(candidates):
    write_batch(candidates)
    cmd = [
        "docker",
        "run",
        "--rm",
        "-e",
        "CFLAGS=" + " ".join(ml.CFLAGS),
        "-v",
        "%s:/w" % WORK,
        "-w",
        "/w",
        "gcc:11",
        "bash",
        "/w/run.sh",
    ]
    out = subprocess.run(cmd, capture_output=True, text=True)
    print(out.stdout, end="")
    if out.returncode:
        print(out.stderr[-2000:], file=sys.stderr)
    matched = []
    for line in out.stdout.splitlines():
        if " MATCH " not in line:
            continue
        idx = int(line.split()[0])
        matched.append(candidates[idx])
    return matched


def emit(matches):
    entries = []
    for c in matches:
        if isinstance(c, (tuple, list)):
            addr, kind, src, symb, cet = c
        else:
            addr, kind, src, symb, cet = (
                c["addr"], c["kind"], c["src"], c["symb"], c["cet"]
            )
        entries.append(
            "    0x%x: (\n"
            "        %r,\n"
            "        %r,\n"
            "        %r,\n"
            "        %r,\n"
            "    ),"
            % (addr, kind, src, symb, cet)
        )
    CLONES.write_text(
        '"""Machine-generated exact clones from rapid.py clone --test --emit."""\n'
        "CLONES = {\n" + "\n".join(entries) + "\n}\n"
    )


def cmd_triage(args):
    result = build_triage()
    print(
        "solved %d, remaining %d (%d actionable, %d glue/split), "
        "clone candidates %d, duplicate groups %d"
        % (
            result["solved"],
            result["remaining"],
            result["actionable"],
            result["remaining"] - result["actionable"],
            result["clone_candidates"],
            result["duplicate_groups"],
        )
    )
    for name, count in sorted(result["categories"].items()):
        if name != "c_function":
            print("  excluded %-14s %d" % (name, count))
    print("\nclone candidates:")
    for c in result["clones"][: args.limit]:
        print(
            "  0x%x <- 0x%x  %s  (%d bytes)"
            % (c["addr"], c["template"], c["kind"], c["bytes"])
        )
    print("\nduplicate groups:")
    for g in result["groups"][: args.limit]:
        print(
            "  %2d x %3d bytes: %s"
            % (g["count"], g["bytes"], " ".join("0x%x" % a for a in g["addresses"]))
        )
    print("\nnext singles:")
    shown = 0
    for r in result["ranked"]:
        if not r["actionable"] or r["clone"] or r["duplicate_group"] > 1:
            continue
        print(
            "  0x%x  %3d bytes  %2d insns  %d calls  %d jumps"
            % (r["addr"], r["bytes"], r["insns"], r["calls"], r["jumps"])
        )
        shown += 1
        if shown >= args.limit:
            break


def cmd_clone(args):
    candidates = json.loads(CANDIDATES.read_text()) if CANDIDATES.exists() else build_triage()["clones"]
    if not candidates:
        candidates = build_triage()["clones"]
    for c in candidates:
        c["symb"] = {
            int(k, 0) if isinstance(k, str) else k: v for k, v in c["symb"].items()
        }
    candidates = candidates[: args.limit] if args.limit else candidates
    if not args.test:
        print("wrote %d clone candidates to %s" % (len(candidates), CANDIDATES))
        return
    print("testing %d clone candidates" % len(candidates))
    matches = run_batch(candidates)
    MATCHES.write_text(json.dumps(matches, indent=1) + "\n")
    print("exact clones: %d/%d" % (len(matches), len(candidates)))
    if args.emit and matches:
        existing = {}
        if CLONES.exists():
            ns = {}
            exec(CLONES.read_text(), ns)
            for addr, val in ns.get("CLONES", {}).items():
                existing[addr] = (addr,) + tuple(val)
        merged = dict(existing)
        for c in matches:
            merged[c["addr"]] = c
        emit(merged.values())
        print("wrote %s (%d clones)" % (CLONES, len(merged)))


def parse_defs(values):
    # Match the harness convention: address -> symbol name.
    out = {}
    for item in values:
        name, _, value = item.partition("=")
        out[int(value, 0)] = name
    return out


def cmd_test(args):
    src = Path(args.source).read_text()
    body = next(
        f["body_bytes"] for f in functions() if int(f["address"], 16) == args.addr
    )
    candidate = {
        "addr": args.addr,
        "template": None,
        "kind": "manual_test",
        "src": src,
        "symb": parse_defs(args.defsym),
        "cet": not args.no_cet,
    }
    if args.flag:
        ml.CFLAGS.extend(args.flag)
    matched = run_batch([candidate])
    if matched:
        print("MATCH 0x%x (%d bytes)" % (args.addr, body))
        return
    print("no match; target %d bytes" % body)
    for i, ins in enumerate(insns_for(raw_for(args.addr, body), args.addr)):
        print(
            "  %08x  %-24s %s %s"
            % (ins.address, ins.bytes.hex(), ins.mnemonic, ins.op_str)
        )
        if i > 80:
            break


def main():
    ap = argparse.ArgumentParser()
    sub = ap.add_subparsers(dest="cmd", required=True)

    t = sub.add_parser("triage")
    t.add_argument("--limit", type=int, default=20)
    t.set_defaults(func=cmd_triage)

    c = sub.add_parser("clone")
    c.add_argument("--test", action="store_true")
    c.add_argument("--emit", action="store_true")
    c.add_argument("--limit", type=int, default=0)
    c.set_defaults(func=cmd_clone)

    s = sub.add_parser("test")
    s.add_argument("addr", type=lambda x: int(x, 0))
    s.add_argument("source")
    s.add_argument("--defsym", action="append", default=[])
    s.add_argument("--no-cet", action="store_true")
    s.add_argument("--flag", action="append", default=[])
    s.set_defaults(func=cmd_test)

    args = ap.parse_args()
    args.func(args)


if __name__ == "__main__":
    main()
