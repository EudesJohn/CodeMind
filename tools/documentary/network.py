"""Bounded HTTPS acquisition through the operator's configured proxy.

For local editorial tooling and explicit source allowlists, not a public URL
fetch service. Proxy resolution is delegated to the configured trusted proxy;
direct connections validate DNS but still require egress controls in a server.
"""
from __future__ import annotations

from dataclasses import dataclass
from datetime import datetime, timezone
import hashlib
import ipaddress
import os
import socket
import ssl
import urllib.parse
import urllib.request


MAX_BYTES = 2 * 1024 * 1024
USER_AGENT = 'CodeLibreDocumentary/0.8 (bounded source consultation)'


def configured_proxies() -> dict[str, str]:
    proxies = urllib.request.getproxies()
    fallback = proxies.get('all')
    if fallback:
        for scheme in ('http', 'https'):
            proxies.setdefault(scheme, fallback)
    return proxies


def proxy_route(url: str) -> bool:
    parsed = urllib.parse.urlsplit(url)
    return bool(configured_proxies().get(parsed.scheme)) and not urllib.request.proxy_bypass(parsed.hostname or '')


def validate_destination(url: str, allowed_hosts: set[str]) -> None:
    if any(ord(char) < 33 or ord(char) == 127 for char in url) or '\\' in url:
        raise ValueError('Malformed destination URL.')
    parsed = urllib.parse.urlsplit(url)
    if (parsed.scheme != 'https' or parsed.hostname not in allowed_hosts
            or parsed.username or parsed.password or parsed.port not in {None, 443}):
        raise ValueError('Destination is not in the explicit HTTPS source allowlist.')
    try:
        literal = ipaddress.ip_address(parsed.hostname or '')
    except ValueError:
        literal = None
    if literal is not None and (not literal.is_global or literal.is_multicast):
        raise ValueError('Non-public destination rejected.')
    # A proxy must resolve its destination. Do not accidentally require working
    # local DNS or connect directly when a configured proxy is required.
    if proxy_route(url):
        return
    addresses = socket.getaddrinfo(parsed.hostname, 443, type=socket.SOCK_STREAM)
    if not addresses or any(not ipaddress.ip_address(item[4][0]).is_global
                            or ipaddress.ip_address(item[4][0]).is_multicast for item in addresses):
        raise ValueError('Non-public DNS destination rejected.')


class CheckedRedirect(urllib.request.HTTPRedirectHandler):
    def __init__(self, hosts: set[str], require_proxy: bool = False):
        self.hosts = hosts
        self.require_proxy = require_proxy
        self.history: list[dict] = []

    def redirect_request(self, req, fp, code, msg, headers, newurl):
        if len(self.history) >= 5:
            raise ValueError('Source redirect limit exceeded.')
        if self.require_proxy and not proxy_route(newurl):
            raise ValueError('Redirect would bypass the configured proxy.')
        validate_destination(newurl, self.hosts)
        self.history.append({'from': req.full_url, 'to': newurl, 'status': code})
        redirected = super().redirect_request(req, fp, code, msg, headers, newurl)
        if redirected:
            redirected.remove_header('Authorization')
            redirected.remove_header('Cookie')
        return redirected


@dataclass(frozen=True)
class Download:
    url: str
    body: bytes
    content_type: str
    charset: str
    sha256: str
    accessed_at: str
    route: str
    headers: dict
    redirects: list


def fetch(url: str, hosts: set[str], *, limit: int = MAX_BYTES,
          require_proxy: bool = False) -> Download:
    if require_proxy and not proxy_route(url):
        raise ValueError('A configured proxy is required for this consultation.')
    validate_destination(url, hosts)
    redirect = CheckedRedirect(hosts, require_proxy)
    # Keep certificate verification enabled, including for HTTPS CONNECT.
    context = ssl.create_default_context(cafile=os.environ.get('SSL_CERT_FILE') or None)
    opener = urllib.request.build_opener(
        urllib.request.ProxyHandler(configured_proxies()),
        urllib.request.HTTPSHandler(context=context), redirect)
    request = urllib.request.Request(url, headers={
        'User-Agent': USER_AGENT, 'Accept': 'text/html,application/json;q=0.9,text/plain;q=0.8',
        'Accept-Encoding': 'identity'})
    with opener.open(request, timeout=35) as response:
        raw = response.read(limit + 1)
        if len(raw) > limit:
            raise ValueError('Source exceeds the configured byte limit.')
        if response.headers.get('Content-Encoding', 'identity').lower() not in {'identity', ''}:
            raise ValueError('Unexpected compressed source response.')
        return Download(
            url=response.geturl(), body=raw, content_type=response.headers.get_content_type(),
            charset=response.headers.get_content_charset() or 'utf-8',
            sha256=hashlib.sha256(raw).hexdigest(), accessed_at=datetime.now(timezone.utc).isoformat(),
            route='configured_proxy' if proxy_route(url) else 'direct',
            headers={key: response.headers.get(key) for key in ['ETag', 'Last-Modified']},
            redirects=redirect.history)
