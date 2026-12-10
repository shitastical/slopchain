#!/usr/bin/env python3
"""Repack the recovered GoldHEN kpayload into the shipped loader.

The loader embeds one zlib-compressed kpayload, ChaCha20-encrypted with a key
derived from the loader's own bytes.  The key schedule, nonce, tag and payload
capacity below are verified against the shipped b18.14 loader.

This module is deliberately self-contained: ChaCha20 is implemented in pure
Python so a custom payload can be packed on any host without a PS4 or a native
library.  The repack preserves the loader's nonce and tag; only the length and
ciphertext change.  A payload that compresses larger than the original slot is
refused instead of overwriting loader code.
"""

from __future__ import annotations

import hashlib
import struct
import zlib
from dataclasses import dataclass
from pathlib import Path

LOADER_SIZE = 298_776
LOADER_SHA256 = "c5480587d99efc2e3cc132352d9b7cf052dd3068280f1686e7fbb37d57e9ba8b"
KPAYLOAD_SIZE = 640_536
KPAYLOAD_SHA256 = "15ea25d9a63a10a70959115ac42bcc6c08d4c656641e2aec3499009adea50edd"
KPAYLOAD_ADLER32 = 0xF50F6AEA

LENGTH_OFFSET = 0x486FC
CIPHERTEXT_OFFSET = 0x78A0
CAPACITY = 0x40E5C
NONCE_OFFSET = 0x48DC0
TAG_OFFSET = 0x48DA0
TABLE_DWORDS_OFFSET = 0x48D40
TABLE_MASK_OFFSET = 0x48D60
TABLE_DATA_OFFSET = 0x48D80
KEY_PREFIX_LENGTH = 0x7894
LOADER_EXTENT = NONCE_OFFSET + 12
ZLIB_LEVEL_ORIGINAL = 7
ZLIB_LEVEL_CUSTOM = 9
DEFAULT_LOADER = (
    Path(__file__).resolve().parents[3]
    / "slopbreak/host/legacy/includes/payloads/HEN/goldhen_v2.4b18.14.bin"
)
DEFAULT_KPAYLOAD = Path(__file__).resolve().parents[1] / "raw" / "kpayload_b18.14.bin"


class LoaderError(ValueError):
    """The loader or payload is not safe to unpack/repack."""


class PayloadTooLarge(LoaderError):
    """The compressed payload does not fit the loader's ciphertext slot."""


@dataclass(frozen=True)
class PackResult:
    data: bytes
    payload_size: int
    compressed_size: int
    capacity: int
    level: int
    loader_sha256: str
    output_sha256: str

    @property
    def spare_bytes(self) -> int:
        return self.capacity - self.compressed_size


def _rotl32(value: int, shift: int) -> int:
    return ((value << shift) & 0xFFFFFFFF) | (value >> (32 - shift))


def _quarter_round(state: list[int], a: int, b: int, c: int, d: int) -> None:
    state[a] = (state[a] + state[b]) & 0xFFFFFFFF
    state[d] = _rotl32(state[d] ^ state[a], 16)
    state[c] = (state[c] + state[d]) & 0xFFFFFFFF
    state[b] = _rotl32(state[b] ^ state[c], 12)
    state[a] = (state[a] + state[b]) & 0xFFFFFFFF
    state[d] = _rotl32(state[d] ^ state[a], 8)
    state[c] = (state[c] + state[d]) & 0xFFFFFFFF
    state[b] = _rotl32(state[b] ^ state[c], 7)


def chacha20_block(key: bytes, nonce: bytes, counter: int) -> bytes:
    """Return one 64-byte ChaCha20 block (IETF 32-bit counter, 96-bit nonce)."""
    if len(key) != 32:
        raise LoaderError(f"ChaCha20 key must be 32 bytes, got {len(key)}")
    if len(nonce) != 12:
        raise LoaderError(f"ChaCha20 nonce must be 12 bytes, got {len(nonce)}")
    if not 0 <= counter <= 0xFFFFFFFF:
        raise LoaderError(f"ChaCha20 counter out of range: {counter}")

    constants = struct.unpack("<4I", b"expand 32-byte k")
    state = list(constants) + list(struct.unpack("<8I", key))
    state += [counter] + list(struct.unpack("<3I", nonce))
    working = state[:]
    for _ in range(10):
        _quarter_round(working, 0, 4, 8, 12)
        _quarter_round(working, 1, 5, 9, 13)
        _quarter_round(working, 2, 6, 10, 14)
        _quarter_round(working, 3, 7, 11, 15)
        _quarter_round(working, 0, 5, 10, 15)
        _quarter_round(working, 1, 6, 11, 12)
        _quarter_round(working, 2, 7, 8, 13)
        _quarter_round(working, 3, 4, 9, 14)
    return struct.pack(
        "<16I", *[(working[i] + state[i]) & 0xFFFFFFFF for i in range(16)]
    )


def chacha20_xor(data: bytes, key: bytes, nonce: bytes, counter: int = 1) -> bytes:
    """Encrypt or decrypt bytes with the loader's ChaCha20 construction."""
    if len(nonce) != 12:
        raise LoaderError(f"ChaCha20 nonce must be 12 bytes, got {len(nonce)}")
    out = bytearray(len(data))
    for offset in range(0, len(data), 64):
        block = chacha20_block(key, nonce, counter + offset // 64)
        chunk = data[offset:offset + 64]
        out[offset:offset + len(chunk)] = bytes(
            a ^ b for a, b in zip(chunk, block)
        )
    return bytes(out)


def loader_key(loader: bytes) -> bytes:
    """Derive the real loader key: table decode XOR SHA256(loader prefix)."""
    if len(loader) < LOADER_EXTENT:
        raise LoaderError(
            f"loader is {len(loader)} bytes; need at least {LOADER_EXTENT}"
        )
    dwords = struct.unpack_from("<8I", loader, TABLE_DWORDS_OFFSET)
    mask = loader[TABLE_MASK_OFFSET:TABLE_MASK_OFFSET + 32]
    data = loader[TABLE_DATA_OFFSET:TABLE_DATA_OFFSET + 32]
    if len(mask) != 32 or len(data) != 32:
        raise LoaderError("loader key tables are truncated")
    table = bytes(
        ((dwords[i >> 2] >> (8 * (i & 3))) & 0xFF) ^ data[i] ^ mask[i]
        for i in range(32)
    )
    seed = hashlib.sha256(loader[:KEY_PREFIX_LENGTH]).digest()
    return bytes(x ^ y for x, y in zip(table, seed))


def verify_loader(loader: bytes, *, strict: bool = True) -> None:
    """Reject a loader that is too short or not the recovered b18.14 image."""
    if len(loader) < LOADER_EXTENT:
        raise LoaderError(
            f"loader is {len(loader)} bytes; need at least {LOADER_EXTENT}"
        )
    if strict:
        digest = hashlib.sha256(loader).hexdigest()
        if digest != LOADER_SHA256:
            raise LoaderError(
                "loader is not the recovered b18.14 image: "
                f"sha256={digest}, expected {LOADER_SHA256}"
            )
    length = struct.unpack_from("<I", loader, LENGTH_OFFSET)[0]
    if length == 0 or length > CAPACITY:
        raise LoaderError(
            f"loader ciphertext length {length:#x} is outside 1..{CAPACITY:#x}"
        )
    end = CIPHERTEXT_OFFSET + length
    if end > len(loader):
        raise LoaderError(
            f"loader ciphertext ends at {end:#x}, beyond the file size"
        )


def inspect_loader(loader: bytes, *, strict: bool = True) -> dict[str, object]:
    """Describe the payload slot without changing the loader."""
    verify_loader(loader, strict=strict)
    length = struct.unpack_from("<I", loader, LENGTH_OFFSET)[0]
    return {
        "loader_size": len(loader),
        "loader_sha256": hashlib.sha256(loader).hexdigest(),
        "compressed_size": length,
        "capacity": CAPACITY,
        "spare_bytes": CAPACITY - length,
        "nonce": loader[NONCE_OFFSET:NONCE_OFFSET + 12].hex(),
        "tag": loader[TAG_OFFSET:TAG_OFFSET + 32].hex(),
        "key_prefix_length": KEY_PREFIX_LENGTH,
    }


def unpack_loader(loader: bytes, *, strict: bool = True) -> bytes:
    """Decrypt and decompress the kpayload embedded in a loader."""
    verify_loader(loader, strict=strict)
    length = struct.unpack_from("<I", loader, LENGTH_OFFSET)[0]
    nonce = loader[NONCE_OFFSET:NONCE_OFFSET + 12]
    ciphertext = loader[CIPHERTEXT_OFFSET:CIPHERTEXT_OFFSET + length]
    compressed = chacha20_xor(ciphertext, loader_key(loader), nonce, counter=1)
    try:
        payload = zlib.decompress(compressed)
    except zlib.error as err:
        raise LoaderError(f"payload is not a valid zlib stream: {err}") from err
    return payload


def pack_loader(
    payload: bytes,
    loader: bytes | None = None,
    *,
    level: int = ZLIB_LEVEL_CUSTOM,
    strict: bool = True,
    verify: bool = True,
) -> PackResult:
    """Return a loader with the payload re-encrypted into its original slot.

    The nonce and tag are kept, so a modified payload decrypts with the same
    key.  The compressed payload must fit the original ciphertext slot; the
    loader is otherwise unchanged.
    """
    if loader is None:
        loader = DEFAULT_LOADER.read_bytes()
    verify_loader(loader, strict=strict)
    if not 1 <= level <= 9:
        raise LoaderError(f"zlib level must be 1..9, got {level}")

    compressed = zlib.compress(payload, level)
    if len(compressed) > CAPACITY:
        raise PayloadTooLarge(
            f"compressed payload is {len(compressed):#x} bytes; "
            f"the loader slot is {CAPACITY:#x}. Rebuild with less code or "
            "raise compression; a larger payload would overwrite loader code."
        )

    nonce = loader[NONCE_OFFSET:NONCE_OFFSET + 12]
    ciphertext = chacha20_xor(compressed, loader_key(loader), nonce, counter=1)
    out = bytearray(loader)
    out[LENGTH_OFFSET:LENGTH_OFFSET + 4] = struct.pack("<I", len(compressed))
    slot_start = CIPHERTEXT_OFFSET
    slot_end = CIPHERTEXT_OFFSET + CAPACITY
    out[slot_start:slot_start + len(ciphertext)] = ciphertext
    out[slot_start + len(ciphertext):slot_end] = b"\x00" * (
        CAPACITY - len(ciphertext)
    )
    output = bytes(out)

    if verify:
        if unpack_loader(output, strict=False) != payload:
            raise LoaderError("repacked loader does not decrypt to the payload")
        length = struct.unpack_from("<I", output, LENGTH_OFFSET)[0]
        if length != len(compressed):
            raise LoaderError("repacked loader length field did not verify")

    return PackResult(
        data=output,
        payload_size=len(payload),
        compressed_size=len(compressed),
        capacity=CAPACITY,
        level=level,
        loader_sha256=hashlib.sha256(loader).hexdigest(),
        output_sha256=hashlib.sha256(output).hexdigest(),
    )


def roundtrip_original(
    loader: bytes | None = None, payload: bytes | None = None
) -> bool:
    """True if repacking the shipped payload reproduces the shipped loader."""
    loader = loader or DEFAULT_LOADER.read_bytes()
    payload = payload or DEFAULT_KPAYLOAD.read_bytes()
    return pack_loader(
        payload, loader, level=ZLIB_LEVEL_ORIGINAL, strict=True, verify=True
    ).data == loader
