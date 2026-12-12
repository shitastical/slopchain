#!/usr/bin/env python3
"""Manage cloud developers and sessions.

    python3 -m cloud.admin init
    python3 -m cloud.admin create-dev dave --profile shared
    python3 -m cloud.admin list
    python3 -m cloud.admin revoke-dev dave
    SLOPVISOR_CLOUD_ADMIN=... python3 -m cloud.admin serve
"""

from __future__ import annotations

import argparse
import os
import sys

from .store import Store


def _store(args: argparse.Namespace) -> Store:
    store = Store(args.db)
    store.init()
    return store


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--db", default=os.environ.get("SLOPVISOR_CLOUD_DB",
                                                       "cloud/slopvisor.db"))
    sub = parser.add_subparsers(dest="command", required=True)
    sub.add_parser("init", help="create or migrate the database")

    create = sub.add_parser("create-dev", help="issue a developer key")
    create.add_argument("name")
    create.add_argument("--profile", choices=("cloud", "shared", "full"),
                        default="cloud")

    revoke = sub.add_parser("revoke-dev", help="revoke a developer and their sessions")
    revoke.add_argument("name")

    revoke_session = sub.add_parser("revoke-session", help="revoke one session")
    revoke_session.add_argument("session_id")

    sub.add_parser("list", help="list developers")
    sub.add_parser("sessions", help="list sessions")

    serve = sub.add_parser("serve", help="run the HTTP control plane")
    serve.add_argument("--host", default="127.0.0.1")
    serve.add_argument("--port", type=int, default=8787)

    args = parser.parse_args(argv)
    store = _store(args)

    if args.command == "init":
        from . import grant
        key_file, public_key = grant.ensure_key()
        print(f"database ready: {store.path}")
        print(f"grant key:      {key_file}")
        print(f"grant pubkey:   {public_key}")
        print("Build the cloud payload with SLOPVISOR_GRANT_PUBKEY set to this value.")
        return 0
    if args.command == "create-dev":
        try:
            dev_id, key = store.create_dev(args.name, args.profile)
        except ValueError as exc:
            print(f"cannot create developer: {exc}", file=sys.stderr)
            return 1
        print(f"id:      {dev_id}")
        print(f"name:    {args.name}")
        print(f"profile: {args.profile}")
        print(f"key:     {key}")
        print("The key is shown once. Store it before closing this terminal.", file=sys.stderr)
        return 0
    if args.command == "revoke-dev":
        if not store.revoke_dev(args.name):
            print(f"no developer named {args.name}", file=sys.stderr)
            return 1
        print(f"revoked {args.name} and all of their sessions")
        return 0
    if args.command == "revoke-session":
        if not store.revoke_session(args.session_id):
            print(f"no active session {args.session_id}", file=sys.stderr)
            return 1
        print(f"revoked {args.session_id}")
        return 0
    if args.command == "list":
        for dev in store.list_devs():
            state = "revoked" if dev["revoked_at"] else "active"
            print(f"{dev['id']:>3}  {dev['name']:<20} {dev['profile']:<7} {state}")
        return 0
    if args.command == "sessions":
        for session in store.list_sessions():
            state = "revoked" if session["revoked_at"] else "active"
            print(f"{session['id']}  {session['dev_name']:<20} "
                  f"{session['console_host']:<15} ports={session['port_base']}-"
                  f"{session['port_base'] + 2} {state}")
        return 0
    if args.command == "serve":
        if not os.environ.get("SLOPVISOR_CLOUD_ADMIN"):
            print("SLOPVISOR_CLOUD_ADMIN is not set; /v1/revoke will refuse",
                  file=sys.stderr)
        from .server import serve
        serve(store.path, args.host, args.port)
        return 0
    return 2


if __name__ == "__main__":
    raise SystemExit(main())
