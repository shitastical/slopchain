#!/usr/bin/env python3
"""Load and validate the recovered GoldHEN per-firmware offset tables.

GoldHEN's kpayload is table-driven: the same image dispatches kernel, SDK,
installer and process offsets for every supported firmware.  This module is the
checked view of `research/goldhen/offsets.json` used by the custom base and its
tests.
"""

from __future__ import annotations

import json
from dataclasses import dataclass
from pathlib import Path
from typing import Iterable

ROOT = Path(__file__).resolve().parents[1]
DEFAULT_OFFSETS = ROOT / "offsets.json"
DEFAULT_CASE_MAP = ROOT / "case_map.json"

TABLE_LENGTHS = {
    "goldhen": 114,
    "ksdk": 77,
    "installer": 5,
    "proc": 4,
}
EXPECTED_FIRMWARES = 41
EXPECTED_VERSION = "2.4b18.14"


@dataclass(frozen=True)
class Firmware:
    name: str
    code: str
    tables: dict[str, tuple[int, ...]]


class TableError(ValueError):
    """The recovered table database is incomplete or malformed."""


def load(path: str | Path | None = None) -> dict:
    path = Path(path or DEFAULT_OFFSETS)
    try:
        data = json.loads(path.read_text())
    except (OSError, json.JSONDecodeError) as err:
        raise TableError(f"cannot read {path}: {err}") from err
    validate(data)
    return data


def _canonical(data: dict, name: str) -> str:
    """Resolve a firmware name or system version to its table key."""
    value = str(name).strip().lower()
    firmwares = data["firmware"]
    if value in firmwares:
        return value
    digits = value.replace(".", "")
    for key in firmwares:
        if key.replace(".", "") == digits:
            return key
    for key, system_version in data.get("aliases", {}).items():
        if str(system_version).lower() == value:
            return key
    raise TableError(f"firmware {name!r} is not in the recovered tables")


def firmware_codes(data: dict) -> list[str]:
    """Return every firmware name in numeric order."""
    return sorted(data["firmware"], key=lambda name: float(name))


def table_for(data: dict, firmware: str, table: str) -> tuple[int, ...]:
    """Return one table after accepting aliases such as 1352 or 0x548."""
    if table not in TABLE_LENGTHS:
        raise TableError(f"unknown table {table!r}; expected {sorted(TABLE_LENGTHS)}")
    firmware = _canonical(data, firmware)
    entry = data["firmware"][firmware]
    values = entry.get(table)
    if values is None:
        raise TableError(f"firmware {firmware!r} has no {table} table")
    values = tuple(int(value) for value in values)
    if len(values) != TABLE_LENGTHS[table]:
        raise TableError(
            f"{firmware} {table}: {len(values)} values, "
            f"expected {TABLE_LENGTHS[table]}"
        )
    return values


def firmware(data: dict, name: str) -> Firmware:
    name = _canonical(data, name)
    tables = {
        table: table_for(data, name, table) for table in TABLE_LENGTHS
    }
    return Firmware(
        name=name,
        code=data["firmware"][name].get("code", ""),
        tables=tables,
    )


def validate(data: dict) -> None:
    """Fail closed unless every firmware has all four complete tables."""
    payload = data.get("payload", {})
    if data.get("schema") != 1:
        raise TableError(f"unsupported schema: {data.get('schema')!r}")
    if payload.get("version") != EXPECTED_VERSION:
        raise TableError(
            f"payload version is {payload.get('version')!r}, "
            f"expected {EXPECTED_VERSION!r}"
        )
    firmwares = data.get("firmware")
    if not isinstance(firmwares, dict):
        raise TableError("offsets database has no firmware dictionary")
    if len(firmwares) != EXPECTED_FIRMWARES:
        raise TableError(
            f"{len(firmwares)} firmwares recovered; expected {EXPECTED_FIRMWARES}"
        )
    expected_tables = set(TABLE_LENGTHS)
    for name, entry in firmwares.items():
        missing = expected_tables - set(entry)
        if missing:
            raise TableError(f"{name}: missing tables {sorted(missing)}")
        for table, length in TABLE_LENGTHS.items():
            values = entry[table]
            if len(values) != length:
                raise TableError(
                    f"{name} {table}: {len(values)} values, expected {length}"
                )
            if any(not isinstance(value, int) or value < 0 for value in values):
                raise TableError(f"{name} {table}: non-hex nonnegative values")
    if firmware_codes(data)[0] != "5.05":
        raise TableError(f"oldest firmware is {firmware_codes(data)[0]}, expected 5.05")
    if firmware_codes(data)[-1] != "14.02":
        raise TableError(
            f"newest firmware is {firmware_codes(data)[-1]}, expected 14.02"
        )


def case_map(path: str | Path | None = None) -> dict:
    path = Path(path or DEFAULT_CASE_MAP)
    try:
        return json.loads(path.read_text())
    except (OSError, json.JSONDecodeError) as err:
        raise TableError(f"cannot read {path}: {err}") from err


def case_codes(path: str | Path | None = None) -> list[str]:
    """Return every firmware case code, sorted by numeric value."""
    mapping = case_map(path)
    return sorted(mapping, key=lambda code: int(code, 0))


def case_function(code: str, path: str | Path | None = None) -> str:
    mapping = case_map(path)
    normalized = hex(int(code, 0)) if str(code).startswith("0x") else str(code)
    if normalized in mapping:
        return mapping[normalized]
    if f"0x{normalized}" in mapping:
        return mapping[f"0x{normalized}"]
    raise TableError(f"no case function for {code!r}")


def summary(data: dict | None = None) -> dict[str, object]:
    data = data or load()
    firmwares = [firmware(data, name) for name in firmware_codes(data)]
    return {
        "version": data["payload"]["version"],
        "firmwares": len(firmwares),
        "oldest": firmwares[0].name,
        "newest": firmwares[-1].name,
        "tables": dict(TABLE_LENGTHS),
        "case_functions": len(case_map()),
        "dispatchers": data.get("sources", {}).get("dispatchers", {}),
    }


if __name__ == "__main__":
    info = summary()
    for key, value in info.items():
        print(f"{key}: {value}")
