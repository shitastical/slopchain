# Running on an Android TV stick

> This recipe predates the packaged `slopchain` tree. On a normal Linux host use
> `python3 slopvisor.py watch`; the Termux recipe below runs the standalone
> `slopbreak` component and is kept for reference.

A $10 arm64 TV stick is enough for the orchestrator: it needs outbound UDP 987,
outbound TCP 997, and a listening TCP port for the host page. No root, no
broadcast, no privileged port — **provided `console.host` is set**, which
`harvest_credential.py` writes into `credentials.json` for you.

Nothing here was tested on a TV stick. It is a deployment recipe, not a proof.
The parts it depends on (Python 3.11+, `ftplib`, outbound UDP/TCP) are all
present in Termux.

## Why it works without root

| Need | Privileged? | Why |
|---|---|---|
| DDP search to `192.168.0.2:987` | no | ordinary outbound UDP, ephemeral source port |
| control channel `997` | no | ordinary outbound TCP |
| serve `host/` on `8000` | no | unprivileged port |
| credential capture (UDP **987**) | **yes** | only for `capture_credential.py`; not needed after harvesting |
| GoldHEN FTP for harvesting | no | ordinary outbound TCP to 2121 |

The privileged-port requirement in the README applies only to the old
phone-based capture path. With a jailbroken console and
`harvest_credential.py`, an unrooted stick is sufficient.

## Install (Termux)

```bash
pkg update && pkg install python
mkdir -p ~/ps4-autojb && cd ~/ps4-autojb
# copy autojb.py, harvest_credential.py, config.example.toml, host/ here
python -m venv .venv
.venv/bin/pip install -r requirements.txt
cp config.example.toml config.toml
```

`pyps4-2ndscreen` pulls `cryptography`; Termux ships a wheel for it on arm64.
If `pip` tries to build it from source, `pkg install rust clang` first, or use
`pkg install python-cryptography` and `pip install --no-deps`.

## Get the credential

The console must already be jailbroken once (see
[../PAIRING.md](../PAIRING.md#the-bootstrap-problem-read-this)).

```bash
.venv/bin/python harvest_credential.py --host 192.168.1.50
.venv/bin/python autojb.py --probe
```

On a TV stick the console IP is not going to change often; pin it.

## Serve the page

`host/` has to be reachable from the console, so the stick serves it:

```toml
[console]
host = "192.168.1.50"

[host_page]
serve = true
bind = "0.0.0.0"
port = 8000
root = "host"
```

Open `http://<stick-ip>:8000/` once in the PS4 browser and leave it. The stick
must have a stable IP (DHCP reservation), or the cached page will point at the
wrong address after a lease change.

## Keep it alive

Android will happily kill a background process. Three things, all needed:

```bash
termux-wake-lock                 # stop Doze from suspending the process
pkg install termux-services
sv-enable ps4-autojb             # supervised, restarts on exit
```

`termux-services` expects a run script at
`$PREFIX/var/service/ps4-autojb/run`:

```sh
#!/data/data/com.termux/files/usr/bin/sh
cd $HOME/ps4-autojb
exec .venv/bin/python autojb.py --config config.toml
```

```bash
chmod +x $PREFIX/var/service/ps4-autojb/run
```

To start it at boot without opening Termux, install **Termux:Boot** from
F-Droid and put the same two lines (`termux-wake-lock`, `sv up ps4-autojb`) in
`~/.termux/boot/start-ps4-autojb`.

## TV-stick caveats

- **Sleep.** Many sticks suspend USB/Ethernet when the TV is off. Disable
  HDMI-CEC power-off or set the stick to stay awake; a suspended stick is a
  dead orchestrator.
- **Wi-Fi.** If the stick is on Wi-Fi and the console on Ethernet, they may be
  on different subnets or have client isolation. `console.host` fixes discovery,
  not routing.
- **Single NIC.** Running the page server on the stick means the console fetches
  from the stick; make sure the stick's firewall (if any) allows 8000.
- **No UPS.** A stick loses power with the TV. If the console is on a UPS and the
  stick is not, the automation dies exactly when you need it.
- **Storage.** The venv plus `host/` is well under 100 MB; 8 GB is plenty.

## Alternative: keep the stick as a scanner only

If the stick is too weak or too sleepy to serve the page, split the roles: run
`autojb.py` on the always-on Linux box and use the stick only as a second DDP
prober. The protocol has no concept of a "scanner" separate from the client, so
this is just two processes with the same config and one of them not pressing
keys — not worth the complexity unless the stick is the only always-on device.
