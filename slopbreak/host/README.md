# host/

This directory is served at `http://<this-machine>:8000/`.

Put the exploit host here so the console never needs the internet:

- **WebKitty** — copy the contents of the release so that `index.html`
  lands directly in this folder (not in a nested subfolder).
- **ps4aio / X-F1REBALL ps4jb** — same idea: the page you would normally
  open is `host/index.html`.
- **Your own page** — anything that runs the WebKit chain and then loads
  `goldhen.bin`.

Test it from another machine first:

    python3 -m http.server 8000 --directory host

then open `http://<this-machine>:8000/` in a desktop browser. You should
see the host UI (the actual exploit will, of course, fail on a PC).

If this folder has no `index.html`, the orchestrator redirects `/` to
`host_page.exploit_url` when that is set.
