# Host bundle provenance

This is the offline 13.52 Slopkit/Relapse host used by `slopbreak`.

## WebKitty

Most files come from [ArabPixel/WebKitty](https://github.com/ArabPixel/WebKitty)
at commit `21b24736b22f926310776c2e1880b790f5716799`, under
AGPL-3.0-or-later (see `LICENSE`):

- `core.js`
- `mem.js`
- `int64.js`
- `rpc_worker.js`
- `patches/1352.bin`
- `ps4_offsets.js` (only the 13.52 `payload` field differs: `goldhen.bin`
  instead of `payload2.bin`)

`goldhen.bin` is GoldHEN v2.4b18.12, byte-identical to WebKitty's
`includes/payloads/HEN/goldhen_v2.4b18.12.bin`. GoldHEN is GPL-3.0; its
source is at <https://github.com/GoldHEN/GoldHEN>.

## Minimal wrapper

`jb.js` and `index.html` are the no-UI 13.52 wrapper derived from
WebKitty's `src/relapse/jb.js` and the RAW GAME host page at
<https://raw13g.github.io/jb.html>. The wrapper removes the WebKitty
dashboard/log UI, disables the `/t` telemetry posts, and starts Relapse
automatically when the page loads. It is distributed under
AGPL-3.0-or-later to the extent it is derived from WebKitty.

## Hashes

Verify the shipped files with `sha256sum`:

- `jb.js` — `a65a251a52226dd9e0ebf12bfaa1997b061c25ab5541be04f24206f3bf2c6c13`
  (no-UI local wrapper; derived from the upstream RAW GAME file
  `6f64a7add3e664e02a6e73a0e4c8189dd2cbde1261774cbef543b7bc2cdfb4dd`)
- `index.html` — `a2fe2325ca57792f4cb57252d2e9f04a58ca10e229e07ab9af541163eb937a76`
- `cache.appcache` — `4c314f4229f848cc391143dbb3b4aa8fcc9262f9670e434d1b5d3aae591a013c`
- `core.js` — `a76c52afbc19b05d176be2059048a3c6a4fb61db084d56434cef2b17da00b2b3`
- `mem.js` — `ee5e52ea8c7ac349f3df4249e6245c6bb41aa9482081b452e629e589dead3b11`
- `int64.js` — `611da6a52da5ecf970a3718ab2a4561d3992c655c55342d066d12a9a50554f34`
- `rpc_worker.js` — `2d030c4cc92f46f96e1e4aea0463e1cde84e7f9a2ec17411473880a0c3f4e682`
- `patches/1352.bin` — `adfb9771904f71cd1f5a82cbded8ac46c7ffeb3df974579535cf711904ac347e`
- `goldhen.bin` — `df3f27c1b35bc7c40e3a08caab948930914dc7d0301a73b68945cf6ffe40ea12`
