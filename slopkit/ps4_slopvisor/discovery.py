"""Find the PS4 on the local IPv4 /24 without requiring a fixed address.

A console is identified by evidence, not by one port: a slopvisor ``PING``
reply, GoldHEN's FTP banner, or a bound service port alongside another GoldHEN
port. The GoldHEN banner matters most when the payload is wedged: the console is
then still discoverable and cold-bootable through 9090.

PING is tried before a bare connect so a healthy service never logs a
``BAD_REQUEST``; a bound-but-unresponsive service is still a candidate so it can
be repaired.
"""

from __future__ import annotations

import ipaddress
import socket
import threading
import time
from concurrent.futures import ThreadPoolExecutor, as_completed
from dataclasses import dataclass

DEFAULT_SERVICE_PORT = 9103
DEFAULT_FTP_PORT = 2121
DEFAULT_KLOG_PORT = 3232
DEFAULT_PORTS = (DEFAULT_SERVICE_PORT, DEFAULT_FTP_PORT, DEFAULT_KLOG_PORT)

_CACHE_LOCK = threading.Lock()
_CACHE_AT = 0.0
_CACHE_LOCAL: str | None = None
_CACHE_RESULT: "FoundConsole | None" = None
_CACHE_SECONDS = 15.0


@dataclass(frozen=True)
class FoundConsole:
    host: str
    ping: bool
    ftp: bool
    klog: bool
    goldhen: bool = False

    @property
    def fingerprint(self) -> int:
        """Weight the signals that can only come from a PS4."""
        return (int(self.ping) * 16 + int(self.goldhen) * 8 +
                int(self.ftp) * 2 + int(self.klog))


def local_ipv4() -> str | None:
    """Return the local address used for the default route, without sending data."""
    sock = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
    try:
        sock.connect(("8.8.8.8", 80))
        address = str(sock.getsockname()[0])
    except OSError:
        return None
    finally:
        sock.close()
    parsed = ipaddress.ip_address(address)
    if parsed.is_loopback or parsed.is_link_local or parsed.is_unspecified:
        return None
    return address


def candidate_hosts(subnet: str | None = None, local: str | None = None) -> list[str]:
    """Return every other usable address in the local /24."""
    if subnet is None:
        local = local or local_ipv4()
        if local is None:
            return []
        network = ipaddress.ip_network(f"{local}/24", strict=False)
    else:
        network = ipaddress.ip_network(
            subnet if "/" in subnet else f"{subnet}/24", strict=False)
    return [str(address) for address in network.hosts()
            if local is None or str(address) != local]


def _tcp_open(host: str, port: int, timeout: float) -> bool:
    try:
        with socket.create_connection((host, port), timeout):
            return True
    except OSError:
        return False


def _ping(host: str, port: int, timeout: float) -> bool:
    try:
        with socket.create_connection((host, port), timeout) as sock:
            sock.settimeout(timeout)
            sock.sendall(b"PING\n")
            reply = sock.recv(512)
    except OSError:
        return False
    return reply.startswith(b"OK") and b"slopvisor-" in reply


def _goldhen_banner(host: str, port: int, timeout: float) -> bool:
    """True when the listener greets like GoldHEN's FTP server.

    ``220 GoldHEN FTP server v2.2`` is handled directly; the PS4 check keeps
    older banners working without accepting an arbitrary FTP server on 2121.
    """
    try:
        with socket.create_connection((host, port), timeout) as sock:
            sock.settimeout(timeout)
            banner = sock.recv(160).lower()
    except OSError:
        return False
    return banner.startswith(b"220") and (b"goldhen" in banner or b"ps4" in banner)


def probe_host(host: str, ports: tuple[int, ...] = DEFAULT_PORTS,
               timeout: float = 0.35) -> FoundConsole | None:
    """Return a console fingerprint, or None when the host does not match."""
    service, ftp_port, klog_port = (tuple(ports) + (0, 0, 0))[:3]
    # PING first: a bare connect makes a healthy payload log ERR BAD_REQUEST.
    ping = bool(service) and _ping(host, service, timeout)
    service_open = ping or (bool(service) and _tcp_open(host, service, timeout))
    goldhen = bool(ftp_port) and _goldhen_banner(host, ftp_port, timeout)
    ftp = goldhen or (bool(ftp_port) and _tcp_open(host, ftp_port, timeout))
    klog = bool(klog_port) and _tcp_open(host, klog_port, timeout)
    if not (ping or goldhen or service_open):
        return None
    # A bare port on 9103 with no other console evidence is not enough: a wedged
    # payload still leaves GoldHEN's FTP or klog behind. A GoldHEN banner alone
    # is conclusive even when the payload never answers.
    if not (ping or goldhen or (service_open and (ftp or klog))):
        return None
    return FoundConsole(host=host, ping=ping, ftp=ftp, klog=klog, goldhen=goldhen)


def discover_console(timeout: float = 0.35, use_cache: bool = True,
                     subnet: str | None = None) -> FoundConsole | None:
    """Scan the local /24 and return the best PS4 candidate."""
    global _CACHE_AT, _CACHE_LOCAL, _CACHE_RESULT

    local = local_ipv4()
    now = time.monotonic()
    with _CACHE_LOCK:
        if (use_cache and _CACHE_LOCAL == local and _CACHE_RESULT is not None
                and now - _CACHE_AT < _CACHE_SECONDS):
            return _CACHE_RESULT

    hosts = candidate_hosts(subnet=subnet, local=local)
    if not hosts:
        return None

    found: list[FoundConsole] = []
    with ThreadPoolExecutor(max_workers=min(64, len(hosts))) as pool:
        futures = {pool.submit(probe_host, host, DEFAULT_PORTS, timeout): host
                   for host in hosts}
        for future in as_completed(futures):
            try:
                result = future.result()
            except Exception:
                result = None
            if result is not None:
                found.append(result)

    if not found:
        result = None
    else:
        result = sorted(found, key=lambda item: (-item.fingerprint, item.host))[0]

    with _CACHE_LOCK:
        _CACHE_AT = time.monotonic()
        _CACHE_LOCAL = local
        _CACHE_RESULT = result
    return result


__all__ = ["DEFAULT_PORTS", "FoundConsole", "candidate_hosts",
           "discover_console", "local_ipv4", "probe_host"]
