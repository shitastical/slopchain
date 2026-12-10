#!/usr/bin/env python3
"""Pack a recovered/custom GoldHEN kpayload into the shipped loader.

Examples:
  python3 research/goldhen/custom/repack_loader.py --inspect
  python3 research/goldhen/custom/repack_loader.py --verify-exact
  python3 research/goldhen/custom/repack_loader.py \
      --payload /tmp/custom-kpayload.bin --out /tmp/goldhen-custom.bin
"""

from __future__ import annotations

import argparse
import json
from pathlib import Path

from loader_crypto import (
    CAPACITY,
    DEFAULT_KPAYLOAD,
    DEFAULT_LOADER,
    ZLIB_LEVEL_CUSTOM,
    ZLIB_LEVEL_ORIGINAL,
    LoaderError,
    inspect_loader,
    pack_loader,
    roundtrip_original,
)


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(
        description="Repack a GoldHEN kpayload into the b18.14 loader."
    )
    parser.add_argument(
        "--payload",
        type=Path,
        default=DEFAULT_KPAYLOAD,
        help="uncompressed kpayload to pack",
    )
    parser.add_argument(
        "--loader",
        type=Path,
        default=DEFAULT_LOADER,
        help="shipped loader whose key/slot are reused",
    )
    parser.add_argument(
        "--out",
        type=Path,
        default=Path(__file__).resolve().parent / "out" / "goldhen_custom.bin",
        help="output loader path",
    )
    parser.add_argument(
        "--level",
        type=int,
        default=ZLIB_LEVEL_CUSTOM,
        choices=range(1, 10),
        metavar="1-9",
        help="zlib level for the custom payload (default 9, maximum headroom)",
    )
    parser.add_argument(
        "--inspect",
        action="store_true",
        help="print the loader slot and exit without writing anything",
    )
    parser.add_argument(
        "--verify-exact",
        action="store_true",
        help="prove the shipped payload reproduces the shipped loader exactly",
    )
    return parser


def main(argv: list[str] | None = None) -> int:
    args = build_parser().parse_args(argv)
    try:
        loader = args.loader.read_bytes()
        if args.inspect:
            print(json.dumps(inspect_loader(loader), indent=2))
            return 0
        if args.verify_exact:
            exact = roundtrip_original(
                loader, args.payload.read_bytes()
            )
            print("exact roundtrip:", "OK" if exact else "FAILED")
            return 0 if exact else 1

        payload = args.payload.read_bytes()
        result = pack_loader(payload, loader, level=args.level)
        args.out.parent.mkdir(parents=True, exist_ok=True)
        args.out.write_bytes(result.data)
        print(f"payload:      {result.payload_size} bytes")
        print(
            f"compressed:   {result.compressed_size:#x} bytes "
            f"(slot {CAPACITY:#x}, spare {result.spare_bytes:#x})"
        )
        print(f"loader sha256: {result.loader_sha256}")
        print(f"output sha256: {result.output_sha256}")
        print(f"wrote:         {args.out}")
        if result.spare_bytes < 0x100:
            print(
                "warning: less than 0x100 bytes of headroom; "
                "a slightly larger custom payload will be refused"
            )
        return 0
    except (OSError, LoaderError) as err:
        print(f"repack_loader: {err}")
        return 1


if __name__ == "__main__":
    raise SystemExit(main())
