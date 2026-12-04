#!/usr/bin/env python3
# relay.py - the Relay: the program on another machine (Windows, and as it is Python: Linux and macOS too) through
# which NinuxOS reaches the outside (NinuxOS v3.1.94).
#
# The owner (13 October 2026): "a Windows Relay program that makes the requests to the internet; from Ninux we
# connect to the relay only and use it as the way to the internet Windows already has - settings, drivers and all."
#
#   python relay.py --wire tcp:127.0.0.1:5599       the wire is QEMU's second serial port (the trial)
#   python relay.py --wire tcp:127.0.0.1:5599 --once    ... and end when the wire is closed
#
# One wire, to one NinuxOS. On it only frames of ours go: a line "~LENGTH", then a parcel (pyton/parcels.ptn: an
# envelope of lines key:value, an empty line, the DATA). The relay answers the proto `nx.far/1`
# (docs/PROTOCOLS.md, part 10):
#   hello -> here      who it is
#   ask   -> got / no  DATA of the ask is an address; the relay fetches it with what THIS machine has and sends
#                      back the text of it (a page: its words, not its tags), `room` letters from `skip` on
# What the relay does NOT do yet: it is not paired with a key (any machine on the wire is answered), it does not
# close the DATA, and it gives text only. Nothing but Python itself is needed.

import argparse
import hashlib
import html
import html.parser
import importlib.util
import os
import platform
import socket
import sys
import time
import urllib.error
import urllib.parse
import urllib.request

HERE = os.path.dirname(os.path.abspath(__file__))


def parcels_load():
    """the envelope is the system's own file - one writing of it for both ends"""
    for where in (HERE, os.path.join(HERE, '..', 'pyton')):
        path = os.path.join(where, 'parcels.py')
        if os.path.exists(path):
            spec = importlib.util.spec_from_file_location('parcels', path)
            m = importlib.util.module_from_spec(spec)
            spec.loader.exec_module(m)
            # the same sum, reckoned by this machine's own SHA-256 (a letter is one byte: its low 8 bits)
            m.sha256_hex = lambda text: hashlib.sha256(bytes(ord(c) & 255 for c in text)).hexdigest()
            return m
    sys.exit('relay: parcels.py is not beside relay.py, nor in ../pyton')


P = parcels_load()


def say(*a):
    print(time.strftime('%H:%M:%S'), *a, flush=True)


# ---- the wire: bytes in, bytes out

class TcpWire:
    """QEMU's serial port, handed over as a TCP port of this machine"""

    def __init__(self, host, port, wait):
        self.s = None
        end = time.time() + wait
        while self.s is None:
            try:
                self.s = socket.create_connection((host, port), timeout=5)
            except OSError:
                if time.time() > end:
                    sys.exit('relay: nothing listens at %s:%d' % (host, port))
                time.sleep(0.5)
        self.s.settimeout(0.5)

    def take(self):
        """what has come (b'' if nothing); None: the wire is closed"""
        try:
            d = self.s.recv(65536)
            return d if d else None
        except socket.timeout:
            return b''
        except OSError:
            return None

    def put(self, data):
        self.s.sendall(data)


def wire_open(what, wait):
    kind, _, rest = what.partition(':')
    if kind == 'tcp':
        host, _, port = rest.rpartition(':')
        return TcpWire(host or '127.0.0.1', int(port), wait)
    sys.exit('relay: the wire "%s" is not known (tcp:HOST:PORT)' % what)


# ---- the outside

class Words(html.parser.HTMLParser):
    """a page as its words: no tags, no scripts; a new line where a block ends"""
    BLOCK = {'p', 'div', 'br', 'li', 'tr', 'h1', 'h2', 'h3', 'h4', 'h5', 'h6', 'section', 'article', 'header',
             'footer', 'table', 'ul', 'ol', 'pre', 'blockquote', 'title', 'dt', 'dd', 'form', 'hr'}
    SKIP = {'script', 'style', 'noscript', 'svg', 'template'}

    def __init__(self):
        super().__init__(convert_charrefs=True)
        self.out = []
        self.skip = 0

    def handle_starttag(self, tag, attrs):
        if tag in self.SKIP:
            self.skip += 1
        elif tag in self.BLOCK:
            self.out.append('\n')

    def handle_endtag(self, tag):
        if tag in self.SKIP:
            self.skip = max(0, self.skip - 1)
        elif tag in self.BLOCK:
            self.out.append('\n')

    def handle_data(self, data):
        if not self.skip:
            self.out.append(data)


def words_of(page):
    w = Words()
    try:
        w.feed(page)
        w.close()
    except Exception:
        return page
    lines = [' '.join(line.split()) for line in ''.join(w.out).split('\n')]
    out = []
    for line in lines:
        if line or (out and out[-1]):
            out.append(line)
    return '\n'.join(out).strip()


def fetch(address):
    """-> (state, what kind of thing, its text); raises OSError / ValueError with the reason"""
    url = address.strip()
    if '://' not in url:
        url = 'https://' + url
    parts = urllib.parse.urlsplit(url)
    if parts.scheme not in ('http', 'https') or not parts.netloc:
        raise ValueError('the relay fetches http and https addresses only')
    req = urllib.request.Request(url, headers={'User-Agent': 'NinuxRelay/1 (text)', 'Accept': 'text/html,text/plain,*/*'})
    try:
        r = urllib.request.urlopen(req, timeout=20)
    except urllib.error.HTTPError as e:
        r = e
    raw = r.read(4 * 1024 * 1024)
    what = (r.headers.get_content_type() or '').lower()
    state = getattr(r, 'status', None) or getattr(r, 'code', 0)
    if not (what.startswith('text/') or what in ('application/json', 'application/xml', 'application/xhtml+xml')):
        return state, what, '(%s, %d bytes: the relay gives text only for now)' % (what, len(raw))
    try:
        page = raw.decode(r.headers.get_content_charset() or 'utf-8', 'replace')
    except LookupError:
        page = raw.decode('utf-8', 'replace')
    if 'html' in what:
        page = words_of(page)
    return state, what, page


def for_ninux(text):
    """the text as NinuxOS keeps texts today: Windows-1251, a letter a byte (docs/PROTOCOLS.md, part 3)"""
    b = text.replace('\r', '').replace('\x00', '').encode('cp1251', 'replace')
    return b.decode('latin-1')


class Relay:
    def __init__(self, wire):
        self.wire = wire
        self.buf = b''
        self.kept = {}          # address -> (state, what, text): the next part is not fetched anew
        self.order = []

    def send(self, p):
        t = P.parcel_text(p).encode('latin-1', 'replace')
        self.wire.put(b'~%d\n' % len(t) + t)

    def answer(self, p):
        kind = P.parcel_get(p, 'kind')
        who = P.parcel_get(p, 'from')
        ident = P.parcel_get(p, 'id')
        now = int(time.time())
        if kind == 'hello':
            say('hello from', who)
            here = '%s %s (%s), Python %s' % (platform.system(), platform.release(), platform.node(), platform.python_version())
            self.send(P.parcel_new('nx.far/1', 'here', 'relay', who, for_ninux(here), now, ident))
            return
        if kind != 'ask':
            return
        address = P.parcel_data(p).strip()
        try:
            skip = max(0, int(P.parcel_get(p, 'skip') or 0))
            room = min(24000, max(256, int(P.parcel_get(p, 'room') or 12000)))
        except ValueError:
            skip, room = 0, 12000
        try:
            if address not in self.kept or skip == 0:
                state, what, text = fetch(address)
                self.kept[address] = (state, what, for_ninux(text))
                self.order = [a for a in self.order if a != address] + [address]
                while len(self.order) > 8:
                    self.kept.pop(self.order.pop(0), None)
            state, what, text = self.kept[address]
        except (OSError, ValueError) as e:
            say('ask', address, '-> no:', e)
            self.send(P.parcel_new('nx.far/1', 'no', 'relay', who, for_ninux(str(e)), now, ident))
            return
        part = text[skip:skip + room]
        say('ask', address, '-> %s %s, letters %d..%d of %d' % (state, what, skip, skip + len(part), len(text)))
        q = P.parcel_new('nx.far/1', 'got', 'relay', who, part, now, ident)
        for key, value in (('state', state), ('what', what), ('size', len(text)), ('skip', skip), ('charset', 'windows-1251')):
            P._pc_set(q, key, str(value))
        self.send(q)

    def frames(self):
        """the whole frames that lie in what has come"""
        while True:
            i = self.buf.find(b'~')
            if i < 0:
                self.buf = b''
                return
            self.buf = self.buf[i:]
            j = self.buf.find(b'\n')
            if j < 0:
                if len(self.buf) > 10:
                    self.buf = self.buf[1:]
                    continue
                return
            if not self.buf[1:j].isdigit() or j > 9:
                self.buf = self.buf[1:]
                continue
            n = int(self.buf[1:j])
            if len(self.buf) < j + 1 + n:
                return
            text = self.buf[j + 1:j + 1 + n].decode('latin-1')
            self.buf = self.buf[j + 1 + n:]
            try:
                p = P.parcel_from(text)
            except ValueError as e:
                say('not a parcel:', e)
                continue
            if not P.parcel_ok(p):
                say('a parcel that was changed on the way: dropped')
            elif P.parcel_get(p, 'proto') == 'nx.far/1':
                self.answer(p)

    def run(self):
        while True:
            d = self.wire.take()
            if d is None:
                return
            if d:
                self.buf += d
                self.frames()


def main():
    ap = argparse.ArgumentParser(description='the Relay: NinuxOS reaches the outside through this machine')
    ap.add_argument('--wire', default='tcp:127.0.0.1:5599', help='tcp:HOST:PORT (QEMU serial port)')
    ap.add_argument('--wait', type=int, default=120, help='seconds to wait for the wire to be there')
    ap.add_argument('--once', action='store_true', help='end when the wire is closed')
    a = ap.parse_args()
    while True:
        wire = wire_open(a.wire, a.wait)
        say('the wire is there:', a.wire)
        Relay(wire).run()
        say('the wire is closed')
        if a.once:
            return
        time.sleep(1)


if __name__ == '__main__':
    main()
