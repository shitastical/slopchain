# host/

This directory is served at `http://<this-machine>:8000/` by `slopbreak`.

`index.html` is a no-UI, auto-running 13.52 Slopkit/Relapse page:

- no WebKitty dashboard, log console, or payload picker
- no Enter/X press needed after the page renders
- `cache.appcache` keeps the JS, 13.52 kpatch, and GoldHEN payload local
- `goldhen.bin` is the stock WebKitty 2.4b18.12 payload; it is byte-identical
  to the payload the working RAW GAME 13.52 page uses

Keep the files together; `jb.js` loads `core.js`, `mem.js`, `int64.js`,
`ps4_offsets.js`, and `rpc_worker.js`, then fetches `patches/1352.bin` and
`goldhen.bin`.

Serve it through `slopchain once` or `slopchain watch`; `slopbreak` binds
`0.0.0.0:8000` and sends `.appcache` as `text/cache-manifest`. Do not open
it from `file://` on the console.

Provenance and licenses are in `NOTICE.md` and `LICENSE`.
