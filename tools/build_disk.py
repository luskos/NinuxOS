#!/usr/bin/env python3
# build_disk.py - make disk.img from the project (NinuxOS v3).
#
#   python tools/build_disk.py [--out disk.img] [--base build/base/disk_v2.9.59.img]
#                              [--keep-version] [--no-seal] [--old-boot] [--plain-kernel]
#                              [--nothing-inside] [--source-inside] [--compare] [--nasm] [--language XX]
#
# What it does:
#   1. assembles boot/Boot.kasm (the boot sector) and kernel/Kernel.kasm (core + extension) - by the
#      assembler of NinuxOS (pyton/asm.py, v3.0.88); with --nasm by NASM, as before, if it is on the machine
#   2. writes the version of the project (the file VERSION) into the texts of the kernel
#   3. takes the base image - the system as it came off the stick - and puts into it
#        the boot sector, the kernel, every object of build/ at its place
#        what the sources say now, where they differ from the objects (v3.0.11):
#          pages/*.asmo, scripts/*.asmo, apps/*.asmo   the text is the DATA of its object
#          objects/NAME.asmo.kasm                      assembled, it is the object
#          kernel/suits/NAME.kasm                      assembled, it is the code of the suit
#          a page of pages/ that the cabinet does not have becomes a new page object
#          apps/py2asm.txt                             the programs compiled by pyton/py2asm.py
#                                                      into build/add/
#        every object of build/add/*.asmo as a new object of the cabinet (or in the place of the
#        one with the same name) - this is how a program made by py2asm gets into the system
#        An object that grew is moved behind the last one; its place in the table follows it.
#        the project itself, to be read inside the system (v3.0.12), in a drawer `project`:
#          changelog, todo, directive, protocols, tests   the texts (`view todo`)
#          the sources of the programs of apps/py2asm.txt  as source objects
#          with --source-inside: the whole source container (with the conversations) as the
#          object `nxsource` - 19 MB; see TODO.md before using it
#   4. seals it, so that the system takes it for its own:
#        the SHA-256 the core keeps of the extension
#        the Sentinel's list: the SHA-256 of every system object and of the kernel, signed with
#        this project's own key (build/key/build.key - made at the first build, never in git);
#        the public half of the key goes into the kernel. Objects the build added get lines of
#        their own, so that the system takes their code for genuine.
#        every kernel suit (kernel/suits/*.kasm is its code): signed with the same key
#   5. packs the whole source next to it (tools/source_container.py)
#
# The disk, as read from v2.9.59 (docs/NinuxOS_Architecture.tex has it in full):
#   sector 0          the boot sector
#   sectors 1..480    the kernel: core, extension, free room
#   sector 481..      the table of the cabinet: 'CABN', version, how many, its sectors (4), flags,
#                     the screen; then 32 bytes an object: name (16), sector, sectors, identity, address
#   sector 490..      the objects; a drawer is an object whose DATA is such a table ('DRWR', 63 places)
# An object and its place in the table carry the same identity; 0 in either is not checked, so
# a new object goes in with 0.

import argparse
import csv
import glob
import hashlib
import os
import shutil
import struct
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.normpath(os.path.join(HERE, '..'))
sys.path.insert(0, os.path.join(ROOT, 'pyton'))
import asm as own                       # noqa: E402  the assembler of NinuxOS
WORK = os.path.join(ROOT, 'build', 'work')
KEY = os.path.join(ROOT, 'build', 'key', 'build.key')

SECTOR = 512
KERNEL_SECTORS = 480                    # boot/Boot.kasm: kernel_sectors
KERNEL_ROOM = KERNEL_SECTORS * SECTOR
BASE_KERNEL = 220000                    # v2.9.59: the kernel, of which
CORE_SIZE = 61968                       # the core; the extension follows it
KERNEL_SAYS = b'v2.9.59'                # the version written in the kernel's texts
EXT_HASH_AT = 0xF058                    # in the v2.9.59 kernel: the SHA-256 the extension must have (ext_sha256)
PUBLIC_KEY_AT = 0x2D280                 # in the v2.9.59 kernel: the key the lists are checked with (build_public_key)
TABLE_AT = 481 * SECTOR                 # the table of the cabinet
TABLE_PLACES = 63


def find_nasm():
    p = shutil.which('nasm')
    if p:
        return p
    for d in (os.environ.get('NASM_DIR', ''),
              os.path.expandvars(r'%LOCALAPPDATA%\bin\NASM'),
              r'C:\msys64\mingw64\bin', r'C:\msys64\ucrt64\bin', r'C:\Program Files\NASM'):
        if d and os.path.exists(os.path.join(d, 'nasm.exe')):
            return os.path.join(d, 'nasm.exe')
    sys.exit('build: cannot find nasm (put it on the PATH or set NASM_DIR)')


def by_own(path, out, include=(), define=()):
    """a source made into a flat image by pyton/asm.py; returns (the bytes, {a name: its address})"""
    try:
        code, names = own.assemble_file(path, include, define)
    except own.Wrong as e:
        sys.exit('build: the assembler stopped on %s\n%s' % (os.path.relpath(path, ROOT), e))
    with open(out, 'wb') as f:
        f.write(code)
    return code, names


def assemble(nasm, src, name, define=()):
    """nasm is where NASM is, or None: then the assembler of NinuxOS does it (so everywhere below)"""
    out = os.path.join(WORK, name)
    path = os.path.join(ROOT, src)
    if nasm is None:
        return by_own(path, out, (), define)[0]
    r = subprocess.run([nasm, '-f', 'bin', '-w-all'] + ['-D' + d for d in define]
                       + ['-I', os.path.dirname(path) + os.sep, '-o', out, path],
                       capture_output=True, text=True)
    if r.returncode != 0:
        sys.exit('build: nasm stopped on %s\n%s' % (src, r.stderr[:4000]))
    return open(out, 'rb').read()


# ---------------------------------------------------------------- Ed25519 (the Sentinel's signature)

P = 2 ** 255 - 19
ORDER = 2 ** 252 + 27742317777372353535851937790883648493
D = -121665 * pow(121666, P - 2, P) % P
ROOT_M1 = pow(2, (P - 1) // 4, P)


def _x(y):
    xx = (y * y - 1) * pow(D * y * y + 1, P - 2, P)
    x = pow(xx, (P + 3) // 8, P)
    if (x * x - xx) % P != 0:
        x = x * ROOT_M1 % P
    if (x * x - xx) % P != 0:
        return None
    return P - x if x % 2 else x


_BY = 4 * pow(5, P - 2, P) % P
BASE = (_x(_BY), _BY, 1, _x(_BY) * _BY % P)


def _add(a, b):
    x1, y1, z1, t1 = a
    x2, y2, z2, t2 = b
    e = (y1 - x1) * (y2 - x2) % P
    f = (y1 + x1) * (y2 + x2) % P
    g = t1 * 2 * D * t2 % P
    h = z1 * 2 * z2 % P
    return ((f - e) * (h - g) % P, (h + g) * (f + e) % P, (h - g) * (h + g) % P, (f - e) * (f + e) % P)


def _mul(s, p):
    q = (0, 1, 1, 0)
    while s > 0:
        if s & 1:
            q = _add(q, p)
        p = _add(p, p)
        s >>= 1
    return q


def _encode(p):
    x, y, z, t = p
    zi = pow(z, P - 2, P)
    x, y = x * zi % P, y * zi % P
    return (y | ((x & 1) << 255)).to_bytes(32, 'little')


def _decode(s):
    y = int.from_bytes(s, 'little')
    sign = y >> 255
    y &= (1 << 255) - 1
    x = _x(y) if y < P else None
    if x is None:
        return None
    if (x & 1) != sign:
        x = P - x
    return (x, y, 1, x * y % P)


def _secret(seed):
    h = hashlib.sha512(seed).digest()
    a = int.from_bytes(h[:32], 'little')
    a &= (1 << 254) - 8
    a |= 1 << 254
    return a, h[32:]


def public_key(seed):
    return _encode(_mul(_secret(seed)[0], BASE))


def sign(seed, message):
    a, prefix = _secret(seed)
    pub = _encode(_mul(a, BASE))
    r = int.from_bytes(hashlib.sha512(prefix + message).digest(), 'little') % ORDER
    big_r = _encode(_mul(r, BASE))
    k = int.from_bytes(hashlib.sha512(big_r + pub + message).digest(), 'little') % ORDER
    return big_r + ((r + k * a) % ORDER).to_bytes(32, 'little')


def verify(pub, message, signature):
    a = _decode(pub)
    s = int.from_bytes(signature[32:], 'little')
    if a is None or s >= ORDER:
        return False
    k = int.from_bytes(hashlib.sha512(signature[:32] + pub + message).digest(), 'little') % ORDER
    minus_a = (P - a[0], a[1], 1, (P - a[0]) * a[1] % P)
    return _encode(_add(_mul(s, BASE), _mul(k, minus_a))) == signature[:32]


# ---- v3.2.42 (K1 step 2c): the extension packed on the disk ------------------------------------------------------
# The kernel's extension goes onto the disk packed, the way LZ4 packs a block (a token: how many letters as they are,
# how long a copy of what came before; the letters; where the copy is from, two bytes back; and so on). The loader
# carries it to 0x50000 as it is; ext_up (the end of the core) unpacks it to EXT_BASE. Its head: 'NXPAK1' 0 0, the
# length of all of it with the head, the length unpacked - then the packed bytes. Plain Python: nothing to install.
PACK_MARK = b'NXPAK1\0\0'


def nx_pack(data):
    n = len(data)
    out = bytearray()
    table = {}
    lit = 0                                     # where the letters not yet written begin
    i = 0

    def length(v):
        while v >= 255:
            out.append(255)
            v -= 255
        out.append(v)

    while i + 4 <= n:
        key = data[i:i + 4]
        j = table.get(key)
        table[key] = i
        if j is None or i - j > 0xFFFF:
            i += 1
            continue
        m = 4
        while i + m < n and data[j + m] == data[i + m]:
            m += 1
        nl = i - lit
        out.append((min(nl, 15) << 4) | min(m - 4, 15))
        if nl >= 15:
            length(nl - 15)
        out += data[lit:i]
        out += struct.pack('<H', i - j)
        if m - 4 >= 15:
            length(m - 4 - 15)
        for k in range(i + 1, min(i + m, n - 3)):
            table[data[k:k + 4]] = k
        i += m
        lit = i
    nl = n - lit                                # the last letters, as they are; nothing after them
    out.append(min(nl, 15) << 4)
    if nl >= 15:
        length(nl - 15)
    out += data[lit:]
    return PACK_MARK + struct.pack('<QQ', 24 + len(out), n) + bytes(out)


def nx_unpack(blob):
    """what ext_up does, in Python: the build proves with it that the packed extension comes back whole"""
    assert blob[:8] == PACK_MARK
    total, n = struct.unpack_from('<QQ', blob, 8)
    src, out = 24, bytearray()
    while True:
        t = blob[src]; src += 1
        nl = t >> 4
        if nl == 15:
            while True:
                b = blob[src]; src += 1; nl += b
                if b != 255:
                    break
        out += blob[src:src + nl]; src += nl
        if len(out) >= n:
            break
        off = blob[src] | blob[src + 1] << 8; src += 2
        m = t & 15
        if m == 15:
            while True:
                b = blob[src]; src += 1; m += b
                if b != 255:
                    break
        m += 4
        for _ in range(m):
            out.append(out[-off])
    assert src == total, (src, total)
    return bytes(out)


def kernel_and_symbols(nasm, define, changed):
    """assemble kernel/Kernel.kasm; then make kernel/Kernel.sym.inc say where everything is NOW.
    The suits are linked against the kernel by that file (every name an address as a number),
    so after code was added to the kernel it has to be made anew before the suits are assembled."""
    import re
    wrap = os.path.join(WORK, 'Kernel.map.asm')
    where = os.path.join(WORK, 'Kernel.map')
    out = os.path.join(WORK, 'Kernel.bin')
    now = {}
    if nasm is None:
        now = by_own(os.path.join(ROOT, 'kernel', 'Kernel.kasm'), out, (), define)[1]
    else:
        with open(wrap, 'w') as f:
            f.write('[map symbols %s]\n%%include "Kernel.kasm"\n' % where.replace('\\', '/'))
        r = subprocess.run([nasm, '-f', 'bin', '-w-all'] + ['-D' + d for d in define]
                           + ['-I', os.path.join(ROOT, 'kernel') + os.sep, '-o', out, wrap], capture_output=True, text=True)
        if r.returncode != 0:
            sys.exit('build: nasm stopped on kernel/Kernel.kasm\n%s' % r.stderr[:4000])
        for line in open(where):
            parts = line.split()
            if len(parts) in (2, 3) and all(re.fullmatch('[0-9A-Fa-f]{1,16}', p) for p in parts[:-1]):
                now[parts[-1]] = int(parts[-2], 16)         # the address in memory
    # v3.1.17: the old code has data the processor wants at addresses that divide by 16 (Photon's, for one: it
    # stopped the machine since v3.0.79). So whatever is put into the old code must be a multiple of 16 bytes long:
    # every place of the old code is looked at here, at every build (a name of it says where it lay in v2.9.59).
    if not define:
        for k, v in sorted(now.items()):
            m = re.fullmatch(r'[dLp]_([0-9a-f]{5})', k)
            if m and (v - int(m.group(1), 16)) % 16:
                sys.exit('build: %s lies %d bytes from where it lay in v2.9.59 - not a multiple of 16; data the processor '
                         'wants on 16 would be off. Pad what was put into the old code before it.' % (k, v - int(m.group(1), 16)))
    sym = os.path.join(ROOT, 'kernel', 'Kernel.sym.inc')
    lines = open(sym).read().split('\n')
    moved = 0
    for i, line in enumerate(lines):
        m = re.fullmatch(r'(\w+) equ 0x([0-9A-Fa-f]+)', line)
        if m and m.group(1) in now and now[m.group(1)] != int(m.group(2), 16):
            lines[i] = '%s equ 0x%X' % (m.group(1), now[m.group(1)])
            moved += 1
    if moved:
        with open(sym, 'w', newline='\n') as f:
            f.write('\n'.join(lines))
        changed.append('kernel/Kernel.sym.inc: %d names have other addresses now (the suits follow)' % moved)
    return open(out, 'rb').read()


def build_key():
    """this project's own signing key: made once, kept out of git"""
    if os.path.exists(KEY):
        return bytes.fromhex(open(KEY).read().split()[0])
    seed = os.urandom(32)
    os.makedirs(os.path.dirname(KEY), exist_ok=True)
    with open(KEY, 'w') as f:
        f.write(seed.hex() + '\n# The key the builds of this project are signed with. Keep it; do not give it away.\n'
                '# If it is lost a new one is made at the next build - sticks built before stay as they are.\n')
    print('build: a new signing key was made: build/key/build.key (keep a copy; it is not in git)')
    return seed


# ---------------------------------------------------------------- objects and the tables of the cabinet

def object_size(img, off):
    if img[off:off + 4] != b'OMSA':
        return 0
    return struct.unpack_from('<Q', img, off + 8)[0]


def object_hash(img, off):
    """what the Sentinel's list keeps of an object: the SHA-256 of all of it after the header"""
    return hashlib.sha256(img[off + 0x68:off + object_size(img, off)]).digest()


def type_at(img, lba):
    """the type of the object that lies at this sector"""
    off = lba * SECTOR
    return meta(img[off:off + object_size(img, off)], 'type') if object_size(img, off) else ''


def meta(data, key):
    m = struct.unpack_from('<Q', data, 0x18)[0]
    for part in bytes(data[m:m + 4096]).split(b'\0'):
        if not part:
            break
        if part.startswith(key.encode() + b':'):
            return part[len(key) + 1:].decode('latin-1')
    return ''


def q(data, at):
    return struct.unpack_from('<Q', data, at)[0]


def object_data(obj):
    return bytes(obj[q(obj, 0x10):q(obj, 0x10) + q(obj, 0x58)])


def rebuild_object(old, data, what='an object'):
    """the same object with other DATA: the header and META stay, what lies behind the DATA moves"""
    old = bytes(old[:q(old, 8)])
    meta_at, length = q(old, 0x18), q(old, 0x58)
    tables = [q(old, at) for at in (0x20, 0x28, 0x30)]
    if q(old, 0x10) != 0x68 or meta_at < 0x68 + length:
        sys.exit('build: %s keeps its DATA behind its code - it cannot be given other DATA' % what)
    head = bytearray(old[:0x68])
    tight = length % 8 == 0 and meta_at == 0x68 + length    # a picture: no zero kept behind the DATA
    if not any(tables):                         # DATA and META only: a page, a text, a list
        new_meta = (len(data) + 0x6F) & ~7 if tight else (len(data) + 0x70) & ~7
        m = old[meta_at:len(old) - 16]
        end = m.find(b'\0\0')
        m = m[:end + 2] if end >= 0 else m
        total = (new_meta + len(m) + 0x17) & ~7
        body = bytes(data).ljust(new_meta - 0x68, b'\0') + m
        body = body.ljust(total - 0x68 - 16, b'\0')
    else:                                       # META, then the tables of the sockets and their stub
        packed = meta_at == 0x68 + length
        new_meta = 0x68 + len(data) if packed else (len(data) + 0x70) & ~7
        delta = new_meta - meta_at
        tail = bytearray(old[meta_at:len(old) - 16].rstrip(b'\x90'))
        if min(t for t in tables if t) < meta_at:
            sys.exit('build: %s has its tables before its META - it cannot be given other DATA' % what)
        for t in tables[1:]:
            if t and q(tail, t - meta_at):
                sys.exit('build: %s has sockets of its own - it cannot be given other DATA' % what)
        if tables[0]:
            for i in range(9):
                at = tables[0] - meta_at + 8 * i
                if q(tail, at):
                    struct.pack_into('<Q', tail, at, q(tail, at) + delta)
        for at, t in zip((0x20, 0x28, 0x30), tables):
            if t:
                struct.pack_into('<Q', head, at, t + delta)
        body = bytes(data).ljust(new_meta - 0x68, b'\0') + bytes(tail)
        body += b'\x90' * (-(0x68 + len(body)) % 16)
        total = 0x68 + len(body) + 16
    struct.pack_into('<Q', head, 0x08, total)
    struct.pack_into('<Q', head, 0x18, new_meta)
    struct.pack_into('<Q', head, 0x58, len(data))
    return bytes(head) + body + struct.pack('<Q', total) + b'ASMO\0\0\0\0'


def make_object(data, meta_lines, level=5):
    """a new object of DATA and META only (a page, a text)"""
    m = b''.join(line.encode('latin-1') + b'\0' for line in meta_lines) + b'\0'
    meta_at = (len(data) + 0x70) & ~7
    total = (meta_at + len(m) + 0x17) & ~7
    head = bytearray(0x68)
    head[0:4] = b'OMSA'
    struct.pack_into('<IQQQ', head, 4, 4, total, 0x68, meta_at)
    struct.pack_into('<Q', head, 0x38, 1)
    struct.pack_into('<III', head, 0x48, 1, 0, level)
    struct.pack_into('<Q', head, 0x58, len(data))
    body = (bytes(data).ljust(meta_at - 0x68, b'\0') + m).ljust(total - 0x68 - 16, b'\0')
    return bytes(head) + body + struct.pack('<Q', total) + b'ASMO\0\0\0\0'


class Table:
    """a table of objects: the cabinet's ('CABN') or a drawer's ('DRWR'); at is where it lies in the image"""

    def __init__(self, img, at):
        self.at = at
        self.magic = bytes(img[at:at + 4])
        self.count = struct.unpack_from('<H', img, at + (6 if self.magic == b'CABN' else 4))[0]

    def entries(self, img):
        for i in range(TABLE_PLACES):
            e = self.at + 16 + 32 * i
            if img[e]:
                name = bytes(img[e:e + 16]).split(b'\0')[0].decode('latin-1')
                lba, sectors, ident = struct.unpack_from('<III', img, e + 16)
                yield e, name, lba, sectors, ident


def all_tables(img):
    top = Table(img, TABLE_AT)
    if top.magic != b'CABN':
        sys.exit('build: the table of the cabinet is not at sector 481 of the base image')
    tables = [top]
    for e, name, lba, sectors, ident in top.entries(img):
        off = lba * SECTOR
        if type_at(img, lba) == 'cabinet':
            data = off + struct.unpack_from('<Q', img, off + 0x10)[0]
            if img[data:data + 4] == b'DRWR':
                tables.append(Table(img, data))
    return tables


def room(sectors):
    """the room the system keeps for an object of that many sectors: the next number of Fibonacci's row
    (the kernel: fib_at_least - 1, 2, 3, 5, 8, 13 ...). An object that grows is written where it lies
    as long as it fits its room."""
    a, b = 1, 2
    while a < sectors:
        a, b = b, a + b
    return a


def free_sector(img, tables):
    """the first sector behind every object the tables know - behind its room, not only behind the object
    (v3.1.25: the build put its objects one right after the other; the system, updating one that had grown
    by a sector, wrote it where it lay - into the first sector of the next. So `acpi`, `desk2` and `files`
    were spoilt by an update on the owner's disk)"""
    used = 490
    for t in tables:
        for e, n, lba, sectors, ident in t.entries(img):
            used = max(used, lba + room(sectors))
    return used


def entry_at(img, tables, off):
    """the place of a table that speaks of the object lying at off"""
    for t in tables:
        for e, n, lba, sectors, ident in t.entries(img):
            if lba * SECTOR == off:
                return e
    return None


def put(img, tables, e, data):
    """the object of the place e becomes data: where it lies if it fits, else behind the last one"""
    lba, sectors = struct.unpack_from('<II', img, e + 16)
    need = (len(data) + SECTOR - 1) // SECTOR
    if need > sectors:
        lba = free_sector(img, tables)
        if lba < CAB2_AT and lba + room(need) > EFI_AT:  # v3.3.05 (T154): the first stretch full - the second one
            lba = max(lba, CAB2_AT)
        if lba >= CAB2_AT and lba + room(need) > CAB2_END:
            sys.exit('build: the cabinet is full - both its stretches (to sector %d and %d - %d)' % (EFI_AT, CAB2_AT, CAB2_END))
        if (lba + need) * SECTOR > len(img):
            img.extend(b'\0' * ((lba + need) * SECTOR - len(img)))
        sectors = need
    img[lba * SECTOR:(lba + sectors) * SECTOR] = bytes(data).ljust(sectors * SECTOR, b'\0')
    struct.pack_into('<II', img, e + 16, lba, need)
    return lba


INSIDE = [('changelog', 'CHANGELOG.md'), ('todo', 'TODO.md'), ('directive', 'DIRECTIVE.md'),
          ('protocols', 'docs/PROTOCOLS.md'), ('tests', 'docs/TESTS.md'), ('opisanie', 'docs/OPISANIE.md'),
          ('paradigm', 'docs/PARADIGM.md')]


def places(img, tables, changed):
    """apps/places.txt: objects that need not stand at the top of the cabinet are put into a drawer.
    The top has 63 places (a table is four sectors: a head of 16 bytes and 63 lines of 32), and every
    drawer 63 more; an object is found by its name wherever it lies, so only its line moves."""
    listing = os.path.join(ROOT, 'apps', 'places.txt')
    if not os.path.exists(listing):
        return
    top = tables[0]
    for row in open(listing, encoding='utf-8').read().splitlines():
        parts = row.split('#')[0].split()
        if len(parts) != 2:
            continue
        name, drawer = parts
        line = to = None
        for e, n, lba, sectors, ident in top.entries(img):
            if n == name and type_at(img, lba) not in ('source', 'cabinet'):
                line = e
            if n == drawer and type_at(img, lba) == 'cabinet':
                at = lba * SECTOR + struct.unpack_from('<Q', img, lba * SECTOR + 0x10)[0]
                to = next((t for t in tables[1:] if t.at == at), None)
        if line is None:
            continue                            # not at the top (any more): nothing to do
        if to is None and len(drawer) == 7:     # v3.2.43: a drawer of seven letters that is not there is made (from `samples`)
            to = project_drawer(img, tables, drawer.encode())
            for e, n, lba, sectors, ident in top.entries(img):
                if n == name and type_at(img, lba) not in ('source', 'cabinet'):
                    line = e
        if to is None:
            sys.exit('build: apps/places.txt sends %s to the drawer %s, and there is no such drawer (a new one needs 7 letters)' % (name, drawer))
        free = next((to.at + 16 + 32 * i for i in range(TABLE_PLACES) if not img[to.at + 16 + 32 * i]), None)
        if free is None:
            sys.exit('build: the drawer %s is full - %s cannot go there' % (drawer, name))
        img[free:free + 32] = img[line:line + 32]
        img[line:line + 32] = bytes(32)
        for t, by in ((to, 1), (top, -1)):
            t.count += by
            struct.pack_into('<H', img, t.at + (6 if t.magic == b'CABN' else 4), t.count)
        changed.append('%s: from the top of the cabinet into the drawer %s' % (name, drawer))
    # no gaps: the kernel reads as many lines of a table as its head counts, from the first on - a line that
    # stands behind a gap is not there for it (v3.1.17: `socials` stood so and was not found by its name)
    while True:
        used = [i for i in range(TABLE_PLACES) if img[top.at + 16 + 32 * i]]
        gaps = [i for i in range(max(used) if used else 0) if i not in used]
        if not gaps:
            break
        a, b = top.at + 16 + 32 * gaps[0], top.at + 16 + 32 * used[-1]
        img[a:a + 32] = img[b:b + 32]
        img[b:b + 32] = bytes(32)


def _placed():
    """apps/places.txt as {name: drawer}"""
    out = {}
    listing = os.path.join(ROOT, 'apps', 'places.txt')
    if os.path.exists(listing):
        for row in open(listing, encoding='utf-8').read().splitlines():
            parts = row.split('#')[0].split()
            if len(parts) == 2:
                out[parts[0]] = parts[1]
    return out


PLACED = _placed()


def drawer_named(img, tables, name):
    """v3.2.11: the table of the drawer of that name, or None - a new object places.txt sends to a drawer goes there
    at once and never takes a place at the top (where it pushed Source off the desk)"""
    if not name:
        return None
    for e, n, lba, sectors, ident in tables[0].entries(img):
        if n == name and type_at(img, lba) == 'cabinet':
            at = lba * SECTOR + struct.unpack_from('<Q', img, lba * SECTOR + 0x10)[0]
            return next((t for t in tables[1:] if t.at == at), None)
    return None


def system_drawer(img, tables):
    """the table of the drawer `system` - the system's own programs and things (the top of the cabinet is full)"""
    for e, n, lba, sectors, ident in tables[0].entries(img):
        if n == 'system' and type_at(img, lba) == 'cabinet':
            at = lba * SECTOR + struct.unpack_from('<Q', img, lba * SECTOR + 0x10)[0]
            t = next((t for t in tables[1:] if t.at == at), None)
            if t is not None:
                return t
    sys.exit('build: no drawer `system`')


def project_drawer(img, tables, called=b'project'):
    """a new, empty drawer, made as the empty drawer `samples` is (so: a name of 7 letters);
    returns its table"""
    for e, n, lba, sectors, ident in tables[0].entries(img):
        if n == 'samples' and type_at(img, lba) == 'cabinet':
            off = lba * SECTOR
            old = bytes(img[off:off + object_size(img, off)])
            if object_data(old)[:6] != b'DRWR\0\0' or old.count(b'samples') != 2:
                break
            new = bytearray(old.replace(b'samples', called))
            struct.pack_into('<I', new, 0x4C, 0)
            said, (line, place) = add_object(img, tables, bytes(new), called.decode())
            t = Table(img, struct.unpack_from('<I', img, place + 16)[0] * SECTOR + 0x68)
            tables.append(t)
            return t
    sys.exit('build: the empty drawer `samples` is not as expected - a new drawer cannot be made from it')


def locales(img, tables, paths, changed):
    """v3.3.30: the languages (lang_XX) in a drawer of their own at the TOP of the cabinet, `locales`. They were in
    the drawer project, made while the top was still full - so project lay inside another drawer, where the kernel
    (it knows the drawers of the top only) never found them: `language es` said there was no such language. Called
    after the sources are closed, when the top has room again."""
    if not paths:
        return
    drawer = project_drawer(img, tables, b'locales')
    for path in paths:
        said, line = add_object(img, tables, open(path, 'rb').read(), os.path.splitext(os.path.basename(path))[0], drawer)
        changed.append('added, in the drawer locales: ' + said)


def version_number():
    """VERSION as one number, signed into the Sentinel's list: 3.3.31 -> 30331 (`update` refuses a smaller one, T76)"""
    a, b, c = (int(x) for x in open(os.path.join(ROOT, 'VERSION')).read().strip().split('.'))
    return a * 10000 + b * 100 + c


REMOVED = set()                         # the lines of the Sentinel's list that speak of objects the build took out


def close_sources(img, tables, changed):
    """v3.2.00 (the owner: "everything must be closed with the administrator's passphrase, the source code most
    of all ... make sure it cannot easily be taken out if someone clones the stick"): no source lies in the
    image in the clear. The source objects v2.9.59 came with (type:source - the texts of its programs) are taken
    out of the tables and their sectors wiped; the same texts are among the texts of the project, locked, 64 MB
    into the image, and the program Source shows them to the one who has the passphrase."""
    names = []
    for t in tables:
        for e, n, lba, sectors, ident in list(t.entries(img)):
            if type_at(img, lba) != 'source':
                continue
            img[lba * SECTOR:(lba + room(sectors)) * SECTOR] = bytes(room(sectors) * SECTOR)
            img[e:e + 32] = bytes(32)
            t.count -= 1
            struct.pack_into('<H', img, t.at + (6 if t.magic == b'CABN' else 4), t.count)
            REMOVED.add((n + '/source')[:15])
            names.append(n)
        # no gaps: the kernel reads as many lines of a table as its head counts, from the first on
        lines = [bytes(img[t.at + 16 + 32 * i:t.at + 48 + 32 * i]) for i in range(TABLE_PLACES) if img[t.at + 16 + 32 * i]]
        for i in range(TABLE_PLACES):
            img[t.at + 16 + 32 * i:t.at + 48 + 32 * i] = lines[i] if i < len(lines) else bytes(32)
    if names:
        changed.append('closed: %d source objects taken out of the image and wiped (%s) - they are among the locked texts'
                       % (len(names), ', '.join(sorted(names))))


def project_inside(img, tables, drawer, changed, whole, clear=False):
    """the project's own papers and sources as objects, so that the last build always carries them
    (v3.2.00: only with --sources-clear; else they travel locked, among the texts of the project)"""
    for name, path in (INSIDE if clear else []):
        text = open(os.path.join(ROOT, path), encoding='utf-8').read().replace('\r\n', '\n')
        obj = make_object(text.encode('cp1251', 'replace'),
                          ['type:text', 'name:' + name, 'label:' + name, 'kind:text',
                           'data:%s of the project, as of this build' % path, 'desktop:no', 'made:build_disk.py'], level=0)
        add_object(img, tables, obj, name, drawer)
    sources = 0
    for parts in listed_programs():
        if not clear:                           # v3.1.95 (the owner): the source is not to be taken off a cloned stick -
            break                               # it travels locked (tools/source_container.py), not as objects in the clear
        have = any(n == parts[1] and type_at(img, lba) == 'source'
                   for t in tables for e, n, lba, sectors, ident in t.entries(img))
        if have:
            continue                            # (Bags: its source object is the old one, with the new text)
        obj = make_object(open(os.path.join(ROOT, 'apps', parts[0]), 'rb').read(),
                          ['type:source', 'name:' + parts[1], 'lang:pyton', 'target:' + parts[1],
                           'data:PyTon program text', 'made:build_disk.py'], level=0)
        add_object(img, tables, obj, parts[1], drawer)
        sources += 1
    said = ('the drawer project: %d texts (%s), %d program sources' % (len(INSIDE), ', '.join(n for n, p in INSIDE), sources)
            if clear else 'the drawer project: no papers and no sources in the clear (they are among the locked texts)')
    if whole:
        import source_container
        source_container.pack()
        data = open(source_container.OUT, 'rb').read()
        obj = make_object(data, ['type:data', 'name:nxsource', 'label:nxsource', 'kind:data',
                                 'data:the whole source of the project and the conversations (.nxc: a zip from byte 512)',
                                 'desktop:no', 'made:build_disk.py'], level=0)
        add_object(img, tables, obj, 'nxsource', drawer)
        said += '; the whole source as the object nxsource (%d bytes)' % len(data)
    changed.append(said)


def add_object(img, tables, data, name=None, into=None):
    """a new object of the cabinet, or a new one in the place of the object with its name;
    returns what it did, and the name of its line in the Sentinel's list with its place in the table"""
    data = bytes(data)
    if data[:4] != b'OMSA' or q(data, 8) != len(data) or data[-8:-4] != b'ASMO':
        sys.exit('build: %s is not a whole ASMO object' % name)
    name = (meta(data, 'name') or name).lower()[:15]
    source = meta(data, 'type') == 'source'
    place = None
    for t in tables:                            # the drawers too
        for e, n, lba, sec, ident in t.entries(img):
            if n == name and (type_at(img, lba) == 'source') == source:
                place = e
    what = 'in the place of the old one'
    if place is None:
        what = 'new'
        # v3.1.93: as the kernel itself does it (cabinet_line_new) - the table of the cabinet, and when that is
        # full the first drawer that has room. The cabinet is as large as its drawers together: a full top is
        # no reason to stop. (A drawer named by the caller is the only place tried; `samples` is left empty:
        # new drawers are made after it.)
        tried = [into] if into else [tables[0]]
        if not into:
            for e, n, lba, sec, ident in tables[0].entries(img):
                if type_at(img, lba) == 'cabinet' and n != 'samples':
                    at = lba * SECTOR + struct.unpack_from('<Q', img, lba * SECTOR + 0x10)[0]
                    tried += [t for t in tables[1:] if t.at == at]
        top = None
        for t in tried:
            for i in range(TABLE_PLACES):
                if not img[t.at + 16 + 32 * i]:
                    place = t.at + 16 + 32 * i
                    top = t
                    break
            if place is not None:
                break
        if place is None:
            sys.exit('build: no free place for %s - the cabinet and every drawer are full: a new drawer is needed' % name)
        if top is not tables[0] and not into:
            what = 'new, in a drawer: the top of the cabinet is full'
        top.count += 1
        struct.pack_into('<H', img, top.at + (6 if top.magic == b'CABN' else 4), top.count)
        img[place:place + 32] = name.encode('latin-1').ljust(16, b'\0') + bytes(16)
    # the identity: an object and its place carry the same one. A new object made outside the
    # system has none (0, which is not checked); one that takes the place of another takes its
    # identity too, so that everything that knew the old one finds the new one the same
    ident = struct.unpack_from('<I', data, 0x4C)[0] or struct.unpack_from('<I', img, place + 24)[0]
    if ident == 0:
        # v3.0.51: never 0. The kernel knows a genuine object by its identity, and every object
        # the build added carried 0 - so whatever else carried 0 passed for genuine (the guard
        # of what programs are handed refused nobody). An identity of its own, from the name.
        import hashlib
        ident = int.from_bytes(hashlib.sha256(b'ninux-build:' + str(name).encode('latin-1', 'replace')).digest()[:4], 'little') | 0x80000001
    data = data[:0x4C] + struct.pack('<I', ident) + data[0x50:]
    lba = put(img, tables, place, data)
    struct.pack_into('<I', img, place + 24, ident)
    line = (name + '/source')[:15] if source else name
    return '%s (%s, %d bytes, sector %d)' % (name, what, len(data), lba), (line, place)


def compile_program(nasm, source, name, out):
    """a PyTon text of apps/ -> an ASMO object, by pyton/py2asm.py and the assembler"""
    asm = os.path.join(WORK, name + '.asm')
    r = subprocess.run([sys.executable, os.path.join(ROOT, 'pyton', 'py2asm.py'), os.path.join(ROOT, 'apps', source),
                        '--target', 'ninux', '--name', name, '-o', asm], capture_output=True, text=True)
    if r.returncode != 0:
        sys.exit('build: py2asm stopped on apps/%s\n%s' % (source, (r.stderr or r.stdout)[:4000]))
    if nasm is None:
        return by_own(asm, out, [os.path.join(ROOT, 'pyton')])[0]
    r = subprocess.run([nasm, '-f', 'bin', '-w-all', '-I', os.path.join(ROOT, 'pyton') + os.sep, '-o', out, asm],
                       capture_output=True, text=True)
    if r.returncode != 0:
        sys.exit('build: nasm stopped on the program %s\n%s' % (name, r.stderr[:4000]))
    return open(out, 'rb').read()


def listed_programs():
    listing = os.path.join(ROOT, 'apps', 'py2asm.txt')
    lines = open(listing).read().splitlines() if os.path.exists(listing) else []
    return [p for p in (line.split('#')[0].split() for line in lines) if len(p) == 2]


def programs(nasm):
    """apps/py2asm.txt: the programs compiled by the new py2asm into build/add/"""
    os.makedirs(os.path.join(ROOT, 'build', 'add'), exist_ok=True)
    for source, name in listed_programs():
        compile_program(nasm, source, name, os.path.join(ROOT, 'build', 'add', name + '.asmo'))


def compare_programs(nasm, img, tables, drawer, changed):
    """--compare: every program v2.9.59 came with, compiled by the new py2asm as pyNAME, in a
    drawer of its own - to be tried beside the old one. The old ones stay as they are."""
    mine = set(s.lower() for s, n in listed_programs())
    names = []
    for path in sorted(glob.glob(os.path.join(ROOT, 'apps', '*.asmo'))):
        source = os.path.basename(path)
        if source.lower() in mine or '@' in source:
            continue
        name = ('py' + os.path.splitext(source)[0].lower())[:15]
        add_object(img, tables, compile_program(nasm, source, name, os.path.join(WORK, name + '.asmo')), name, drawer)
        names.append(name)
    changed.append('the drawer compare: %d programs of v2.9.59 compiled by the new py2asm (%s)' % (len(names), ', '.join(names)))


SUITS = {'k_tools': 'Tools', 'k_usb12': 'USB12', 'k_net': 'Network', 'k_sound': 'Sound', 'k_tuner': 'Tuner', 'k_puffer': 'Puffer', 'k_words': 'Words', 'k_chips': 'Chips', 'k_rays': 'Rays', 'k_light': 'Light', 'k_bench': 'Bench'}
NEW_SUITS = (('k_tuner', 0x38000), ('k_puffer', 0x3C800), ('k_words', 0x8E000), ('k_chips', 0x96000), ('k_rays', 0x96000), ('k_light', 0x96000), ('k_bench', 0x96000))           # suits v2.9.59 did not have: made from k_tools' object (v3.0.63)


DRAWER_SUITS = ('k_light', 'k_bench')     # v3.2.05: suits of the wardrobe that live in the drawer `system` (found by their name anywhere)
SUIT_ROOM = {0x30000: 0x8000, 0x38000: 0x4800, 0x3C800: 0x2800, 0x80000: 0x2000, 0x82000: 0x4000, 0x86000: 0x8000, 0x8E000: 0x8000, 0x96000: 0x8000}   # the slot: what fits


def suits(img, tables):
    """the kernel suits of the cabinet: (name, where the DATA starts, its length, its place in the table)"""
    for t in tables:
        for e, name, lba, sectors, ident in t.entries(img):
            off = lba * SECTOR
            if object_size(img, off) and meta(img[off:off + object_size(img, off)], 'type') == 'kernel':
                yield name, off + q(img, off + 0x10), q(img, off + 0x58), e


EFI_AT = 0x8000                         # where the small FAT volume of the UEFI start begins (the kernel looks there)
EFI_SECTORS = 6144                      # v3.3.05 (T154): the volume only as big as it must be (FAT16: 6005 clusters)
CAB2_AT = EFI_AT + EFI_SECTORS          # v3.3.05 (T154): the cabinet's second stretch, behind the UEFI volume ...
CAB2_END = 0xC800                       # ... up to the guest's area (the kernel: CAB2_AT, CAB2_END, cab_find_room)


def uefi_volume(nasm, img, tables, changed):
    """boot/Uefi.kasm -> EFI/BOOT/BOOTX64.EFI in a FAT16 volume marked NINUXEFI at sector 0x8000, EFI_SECTORS long
    (v3.3.05: it reached to the end of the image; behind it now lies the cabinet's second stretch); and its line in the
    table of partitions, so that a UEFI firmware finds it."""
    total = EFI_SECTORS
    if len(img) < (EFI_AT + total) * SECTOR:
        img += bytes((EFI_AT + total) * SECTOR - len(img))
    font = None
    for t in tables:
        for e, n, lba, sectors, ident in t.entries(img):
            if n == 'font' and q(img, lba * SECTOR + 0x58) >= 4096:
                font = bytes(img[lba * SECTOR + 0x68:lba * SECTOR + 0x68 + 4096])
    if font is None:
        sys.exit('build: the object font (the letters) is not in the cabinet - the UEFI start needs it')
    open(os.path.join(WORK, 'uefi_font.bin'), 'wb').write(font)
    out = os.path.join(WORK, 'BOOTX64.EFI')
    if nasm is None:
        by_own(os.path.join(ROOT, 'boot', 'Uefi.kasm'), out, [WORK], ['FONT_FILE="uefi_font.bin"'])
    else:
        r = subprocess.run([nasm, '-f', 'bin', '-w-all', '-DFONT_FILE="uefi_font.bin"', '-I', WORK + os.sep, '-o', out,
                            os.path.join(ROOT, 'boot', 'Uefi.kasm')], capture_output=True, text=True)
        if r.returncode != 0:
            sys.exit('build: nasm stopped on boot/Uefi.kasm' + chr(10) + r.stderr[:3000])
    efi = open(out, 'rb').read()
    for t in tables:
        for e, n, lba, sectors, ident in t.entries(img):
            if lba < CAB2_AT and lba + sectors > EFI_AT:
                sys.exit('build: the object %s (sectors %d - %d) lies across the UEFI start (%d - %d)'
                         % (n, lba, lba + sectors, EFI_AT, CAB2_AT))
    fat_sectors = 53
    root_sectors = 32
    first = 1 + 2 * fat_sectors + root_sectors                # the sector of cluster 2
    v = bytearray(total * SECTOR)
    b = bytearray(SECTOR)
    b[0:3] = bytes([0xEB, 0x3C, 0x90])
    b[3:11] = b'NINUXEFI'
    struct.pack_into('<HBHBHHBHHHII', b, 11, SECTOR, 1, 1, 2, 512, total, 0xF8, fat_sectors, 63, 255, EFI_AT, 0)
    b[36], b[38] = 0x80, 0x29
    struct.pack_into('<I', b, 39, 0x4E585546)
    b[43:54] = b'NINUXOS EFI'
    b[54:62] = b'FAT16   '
    b[510:512] = bytes([0x55, 0xAA])
    v[0:SECTOR] = b
    fat = bytearray(fat_sectors * SECTOR)
    struct.pack_into('<HH', fat, 0, 0xFFF8, 0xFFFF)

    def chain(start, count):
        for i in range(count):
            struct.pack_into('<H', fat, 2 * (start + i), start + i + 1 if i < count - 1 else 0xFFFF)

    def entry(name, attr, cluster, size):
        e = bytearray(32)
        e[0:11] = name
        e[11] = attr
        struct.pack_into('<HI', e, 26, cluster, size)
        return bytes(e)

    def put(cluster, data):
        at = (first + cluster - 2) * SECTOR
        v[at:at + len(data)] = data
    clusters = (len(efi) + SECTOR - 1) // SECTOR
    chain(2, 1)
    chain(3, 1)
    chain(4, clusters)
    root = (1 + 2 * fat_sectors) * SECTOR
    v[root:root + 64] = entry(b'NINUXOS EFI', 0x08, 0, 0) + entry(b'EFI        ', 0x10, 2, 0)
    put(2, entry(b'.          ', 0x10, 2, 0) + entry(b'..         ', 0x10, 0, 0) + entry(b'BOOT       ', 0x10, 3, 0))
    put(3, entry(b'.          ', 0x10, 3, 0) + entry(b'..         ', 0x10, 2, 0) + entry(b'BOOTX64 EFI', 0x20, 4, len(efi)))
    put(4, efi)
    v[SECTOR:SECTOR + len(fat)] = fat
    v[SECTOR + len(fat):SECTOR + 2 * len(fat)] = fat
    img[EFI_AT * SECTOR:(EFI_AT + total) * SECTOR] = v
    # the table of partitions: NinuxOS's own up to the volume, then the volume as an EFI system partition
    struct.pack_into('<II', img, 0x1BE + 8, 1, EFI_AT - 1)
    img[0x1CE:0x1DE] = bytes([0, 0xFE, 0xFF, 0xFF, 0xEF, 0xFE, 0xFF, 0xFF]) + struct.pack('<II', EFI_AT, total)
    changed.append('the UEFI start (boot/Uefi.kasm, %d bytes) in a FAT volume at sector 0x%X' % (len(efi), EFI_AT))


GUEST_AT = 0xC800                       # v3.2.61: the guest's area - its files (assets/guest/guestfs.cpio.xz), in the
GUEST_END = 65536                       # free stretch behind the UEFI volume, up to the backup pool (v3.3.05: behind the
                                        # cabinet's second stretch; it lay at 0xB800 - the kernel's GuestLinux says so too)


def guest_area(img, changed):
    """v3.2.61 (the GPU path, step 5b): the files of the guest Linux - Mesa, its libraries, the 3D test - a cpio packed
    with xz, too big for the cabinet: a sector 'NXGUEST1' + its length at GUEST_AT, the bytes from the next sector;
    its line in the table of partitions (type 0xDA, data). `guest linux` reads it in as the guest's second initrd."""
    path = os.path.join(ROOT, 'assets', 'guest', 'guestfs.cpio.xz')
    if not os.path.exists(path):
        return
    data = open(path, 'rb').read()
    sectors = 1 + (len(data) + SECTOR - 1) // SECTOR
    if GUEST_AT + sectors > GUEST_END:
        sys.exit('build: the guest area (%d sectors) would reach the backup pool at %d' % (sectors, GUEST_END))
    end = (GUEST_AT + sectors) * SECTOR
    if len(img) < end:
        img += bytes(end - len(img))
    head = b'NXGUEST1' + struct.pack('<QQ', len(data), sectors) + hashlib.sha256(data).digest()
    img[GUEST_AT * SECTOR:(GUEST_AT + 1) * SECTOR] = head + bytes(SECTOR - len(head))
    img[(GUEST_AT + 1) * SECTOR:(GUEST_AT + 1) * SECTOR + len(data)] = data
    img[0x1DE:0x1EE] = bytes([0, 0xFE, 0xFF, 0xFF, 0xDA, 0xFE, 0xFF, 0xFF]) + struct.pack('<II', GUEST_AT, sectors)
    changed.append('the guest area: %d bytes (assets/guest/guestfs.cpio.xz) at sector 0x%X' % (len(data), GUEST_AT))


def new_suits(img, tables, changed):
    """a suit the base image has no object for: one is made like k_tools' (its META, its form),
    with its own name and slot; suit_sources puts the code in. Returns lines for the Sentinel."""
    have = dict((name, (data, length, e)) for name, data, length, e in suits(img, tables))
    lines = []
    for name, slot in NEW_SUITS:
        if name in have:
            continue
        data, length, e = have['k_tools']
        off = struct.unpack_from('<I', img, e + 16)[0] * SECTOR
        old = bytearray(img[off:off + object_size(img, off)])
        if any(q(old, at) for at in (0x20, 0x28, 0x30)):
            sys.exit('build: the object k_tools has sockets - a new suit cannot be made after it')
        size, meta_at = q(old, 8), q(old, 0x18)         # the name in the META; the padding behind it pays for a longer one
        m = bytes(old[meta_at:size - 16])
        m2 = m.replace(b'k_tools', name.encode())
        grow = len(m2) - len(m)
        if grow > 0:
            if not m2.endswith(bytes(grow + 2)):
                sys.exit('build: no room in the META of k_tools for the name ' + name)
            m2 = m2[:len(m2) - grow]
        old[meta_at:size - 16] = m2.ljust(len(m), b'\0')
        old = bytes(old)
        old = old[:0x4C] + bytes(4) + old[0x50:]                # an identity of its own
        code = b'\x90' * 16
        new = bytes(64) + struct.pack('<QQ', slot, len(code)) + bytes(img[data + 80:data + 96]) + code
        into = system_drawer(img, tables) if name in DRAWER_SUITS else None    # v3.2.05: not at the top - Source keeps its place on the desk
        said, line = add_object(img, tables, rebuild_object(old, new, 'the suit ' + name), name, into)
        changed.append('a new suit: ' + said)
        lines.append(line)
    return lines


def suit_sources(nasm, img, tables, changed):
    """kernel/suits/NAME.kasm is the code of a suit: assembled and put into its object"""
    for name, data, length, e in list(suits(img, tables)):
        src = os.path.join('kernel', 'suits', SUITS.get(name, name) + '.kasm')
        if not os.path.exists(os.path.join(ROOT, src)):
            continue
        code = assemble(nasm, src, name + '.bin')
        slot, size = q(img, data + 64), q(img, data + 72)
        if code == img[data + 96:data + 96 + size]:
            continue
        if len(code) == size:
            img[data + 96:data + 96 + size] = code
        else:                                   # another size: the object is made anew around it
            if len(code) > SUIT_ROOM.get(slot, size):
                sys.exit('build: the suit %s is %d bytes now; at 0x%X there is room for %d'
                         % (name, len(code), slot, SUIT_ROOM.get(slot, size)))
            off = struct.unpack_from('<I', img, e + 16)[0] * SECTOR
            old = bytes(img[off:off + object_size(img, off)])
            new = bytes(img[data:data + 72]) + struct.pack('<Q', len(code)) + bytes(img[data + 80:data + 96]) + code
            put(img, tables, e, rebuild_object(old, new, 'the suit ' + name))
        changed.append('the suit %s (%s, %d bytes)' % (name, src.replace(os.sep, '/'), len(code)))


def sign_suits(img, tables, seed):
    """a suit carries a signature over its slot, its size and its code: ours, since the key is ours"""
    done = 0
    for name, data, length, e in suits(img, tables):
        img[data:data + 64] = sign(seed, bytes(img[data + 64:data + length]))
        done += 1
    return done


def seal(img, base, tables, seed, old_public, added):
    """the Sentinel's list for this image, signed with our key; returns what it did.
    added: (the name of a line, the place in a table) of the objects the build put in"""
    place = None
    for t in tables:
        for e, name, lba, sectors, ident in t.entries(base):
            if name == 'sentinel':
                place = e
    if place is None:
        return 'no Sentinel list in this system - not signed'
    sentinel = struct.unpack_from('<I', base, place + 16)[0] * SECTOR
    data = sentinel + q(base, sentinel + 0x10)
    length = q(base, sentinel + 0x58)
    body = bytes(base[data + 64:data + length])
    if body[:4] != b'NXSN' or not verify(old_public, body, bytes(base[data:data + 64])):
        return 'the Sentinel list of the base image is not as expected - left as it is'
    count = struct.unpack_from('<I', body, 4)[0]
    # the objects the build added get lines of their own. The list grows, so its object grows:
    # it is given its new place first (a place in a drawer changes the drawer, which may be listed)
    for t in tables:                        # (v3.2.00: where the list's line is NOW - lines of a table move when
        for e, name, lba, sectors, ident in t.entries(img):     # objects are taken out of it)
            if name == 'sentinel':
                place = e
    listed = set(body[12 + 48 * i:28 + 48 * i].split(b'\0')[0] for i in range(count))
    more = [(n, e) for n, e in added if n.encode('latin-1') not in listed]
    old_object = bytes(base[sentinel:sentinel + object_size(base, sentinel)])
    if more:
        blank = rebuild_object(old_object, bytes(64 + len(body) + 48 * len(more)), 'the Sentinel list')
        put(img, tables, place, blank)
    # which place of which table each line of the list speaks of: found by the hash it has now
    by_hash = {}
    for t in tables:
        for e, name, lba, sectors, ident in Table(base, t.at).entries(base):
            if object_size(base, lba * SECTOR):
                by_hash[object_hash(base, lba * SECTOR)] = (name, type_at(base, lba))

    def now(want, kind=None):
        """the hash of the object a line speaks of, as it is in the image now. It is found the way the
        kernel will find it (ob_search): by its name, the first in the cabinet's order; NAME/source is
        the first of type source, a plain name the first that is not a source (v3.1.17) - and a source
        only if nothing else has the name. Not by the place its line had: apps/places.txt moves lines."""
        part = '/' in want or kind == 'source'
        plain = spare = None
        for t in tables:
            for e, n, lba, sectors, ident in t.entries(img):
                if not ((n + '/source')[:15] == want if '/' in want else n == want):
                    continue
                is_source = type_at(img, lba) == 'source'
                if part and is_source:
                    return object_hash(img, lba * SECTOR)
                if not part and not is_source and plain is None:
                    plain = object_hash(img, lba * SECTOR)
                if not part and is_source and spare is None:
                    spare = object_hash(img, lba * SECTOR)
        return plain if plain is not None else spare

    new = bytearray(body)
    fresh = kept = 0
    gone = []
    for i in range(count):
        at = 12 + 48 * i
        name = body[at:at + 16].split(b'\0')[0]
        old = body[at + 16:at + 48]
        if name == b'@kernel':
            h = hashlib.sha256(img[SECTOR:SECTOR + KERNEL_ROOM]).digest()
        elif old in by_hash and now(by_hash[old][0], by_hash[old][1]) is not None:
            h = now(by_hash[old][0], by_hash[old][1])
        else:
            # the list did not match this object before either (the page `donate` of v2.9.59):
            # the line is made true by the object's name
            h = now(name.decode('latin-1'))
            if h is None and name.decode('latin-1') in REMOVED:
                gone.append(i)                  # (v3.2.00: an object the build took out has no line any more)
                continue
            if h is None:
                h = old
                kept += 1
        if h != old:
            fresh += 1
        new[at + 16:at + 48] = h
    for i in reversed(gone):
        del new[12 + 48 * i:60 + 48 * i]
    count -= len(gone)
    for n, e in more:
        h = now(n)
        if h is None:
            sys.exit('build: the object %s that was added is not in the cabinet any more - no line for the Sentinel' % n)
        new += n.encode('latin-1').ljust(16, bytes(1)) + h
    struct.pack_into('<I', new, 4, count + len(more))
    struct.pack_into('<I', new, 8, version_number())     # v3.3.31 (T76): `update` takes no older system than it is
    signature = sign(seed, bytes(new))
    if not verify(public_key(seed), bytes(new), signature):
        sys.exit('build: the signature just made does not check - not built')
    put(img, tables, place, rebuild_object(old_object, signature + bytes(new), 'the Sentinel list'))
    return ('the Sentinel list: %d lines (%d new), %d written anew, %d left as they were; signed'
            % (count + len(more), len(more), fresh, kept))


MAP_STRETCHES = 4                       # how many stretches of the map carry a sum: boot, kernel, uefi, texts


def disk_map(img, texts, version, uefi):
    """the map of the disk, the DATA of the object `diskmap` (v3.1.98; the owner: "everything that takes room
    has a sum, and at the start the Sentinel checks that every sum is right"): who has which stretch, a line a
    stretch. A stretch the build leaves and nothing changes carries its SHA-256; the object is a system object,
    so the Sentinel's signed list vouches for the map and the map for the stretches. The kernel reads it at
    every start (kernel/suits/Words.kasm, map_check), by its columns: the name at 0, the first sector at 9,
    the sectors at 20 (ten figures each), the sum at 31 (64 letters; dashes: a stretch that changes)."""
    import source_container
    texts_at = source_container.IMAGE_OFFSET // SECTOR
    end = len(img) // SECTOR

    def line(name, first, sectors, what, data=None):
        s = hashlib.sha256(bytes(data)).hexdigest() if data is not None else '-' * 64
        return '%-8s %010d %010d %s %s\n' % (name, first, sectors, s, what)

    text = '# NXMAP1 - the map of the disk of NinuxOS v%s: who has which stretch. Sectors of 512 bytes, counted from the\n' % version
    text += '# start of the system. A sum is the SHA-256 of the stretch as the build left it; dashes: the stretch changes.\n'
    text += '# name   first      sectors    sum                                                              what it is\n'
    # (the boot sector's 8 bytes at 0x1AC say where the system lies on its disk: install fills them in, so they
    # are no part of the sum - the kernel takes them for noughts too)
    text += line('boot', 0, 1, 'the boot sector and the table of partitions', img[:0x1AC] + bytes(8) + img[0x1B4:SECTOR])
    text += line('kernel', 1, KERNEL_SECTORS, 'the kernel: its core and its extension', img[SECTOR:SECTOR + KERNEL_ROOM])
    text += line('table', TABLE_AT // SECTOR, 8, 'the table of the cabinet, kept twice')
    text += line('cabinet', TABLE_AT // SECTOR + 8, EFI_AT - TABLE_AT // SECTOR - 8, 'the objects of the cabinet: each by the lists of the Sentinel')
    if uefi:
        efi_end = EFI_AT + struct.unpack_from('<H', img, EFI_AT * SECTOR + 19)[0]      # (its own count of sectors)
        text += line('uefi', EFI_AT, efi_end - EFI_AT, 'the start for UEFI machines (a FAT volume)', img[EFI_AT * SECTOR:efi_end * SECTOR])
        text += line('cabinet2', CAB2_AT, CAB2_END - CAB2_AT, 'the cabinet, its second stretch (v3.3.05): each object by the lists of the Sentinel')
        if img[GUEST_AT * SECTOR:GUEST_AT * SECTOR + 8] == b'NXGUEST1':
            gs = struct.unpack_from('<Q', img, GUEST_AT * SECTOR + 16)[0]
            text += line('guest', GUEST_AT, gs, 'the guest Linux: its files (Mesa, the 3D test); its own sum in its first sector')
            end = GUEST_AT + gs
        else:
            end = efi_end
    text += line('free', end, 65536 - end, 'nothing yet')
    text += line('pool', 65536, 32768, 'the silent backup of what is saved')
    text += line('base', 98304, 32768, 'the place of the database: its list kept twice, a sum for each table')
    text += line('texts', texts_at, len(texts) // SECTOR, 'the texts of the project, locked (the program Source reads them)', texts)
    text += line('source', 2097152, 0, 'on a stick: the whole container, locked; checked by the sum in its own header')
    return text.encode('latin-1')


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--out', default=os.path.join(ROOT, 'disk.img'))
    ap.add_argument('--base', default=os.path.join(ROOT, 'build', 'base', 'disk_v2.9.59.img'))
    ap.add_argument('--keep-version', action='store_true', help='leave v2.9.59 in the texts of the kernel')
    ap.add_argument('--no-seal', action='store_true', help='do not sign: the Sentinel will call what changed CHANGED')
    ap.add_argument('--plain-kernel', action='store_true',
                    help='the kernel without the code written after the recovery (Alt + *): the 220000 bytes of v2.9.59')
    ap.add_argument('--compare', action='store_true',
                    help='also a drawer `compare`: the programs of v2.9.59 compiled by the new py2asm, as pyNAME')
    ap.add_argument('--unknown-program', action='store_true',
                    help='for the test of the guard: apps/Stranger.asmo as the object `stranger`, NOT in the Sentinel list')
    ap.add_argument('--nothing-inside', action='store_true', help='without the drawer project (the texts and sources of the project)')
    ap.add_argument('--sources-clear', action='store_true', help='the sources of the programs as objects anyone can read (as before v3.1.95)')
    ap.add_argument('--source-inside', action='store_true', help='also the whole source container as the object nxsource (19 MB)')
    ap.add_argument('--old-boot', action='store_true', help='the boot sector of v2.9.59 (a FAT12 diskette to Windows)')
    ap.add_argument('--language', help='the language the system starts in (es, ru ...): lang/XX.tsv as the object lang; without it, English')
    ap.add_argument('--nasm', action='store_true', help='assemble with NASM, as before v3.0.88, not with pyton/asm.py')
    a = ap.parse_args()

    if not os.path.exists(a.base):
        sys.exit('build: the base image is missing: ' + a.base)
    os.makedirs(WORK, exist_ok=True)
    base = open(a.base, 'rb').read()
    img = bytearray(base)
    nasm = find_nasm() if a.nasm else None
    changed = []

    boot = assemble(nasm, os.path.join('boot', 'Boot.kasm'), 'Boot.bin')
    if a.old_boot:
        boot = base[:SECTOR]
    if len(boot) != SECTOR or boot[510:512] != b'\x55\xAA':
        sys.exit('build: the boot sector must be 512 bytes that end in 55 AA')
    if boot != base[:SECTOR]:
        changed.append('the boot sector')
    img[0:SECTOR] = boot

    kernel = kernel_and_symbols(nasm, ['PLAIN_KERNEL'] if a.plain_kernel else [], changed)
    if len(kernel) > KERNEL_ROOM and a.plain_kernel:     # v3.2.50: a packed kernel is measured once packed (below)
        sys.exit('build: the kernel is %d bytes, the boot sector reads only %d' % (len(kernel), KERNEL_ROOM))
    base_kernel = base[SECTOR:SECTOR + len(kernel)]
    if kernel != base_kernel:
        changed.append('the kernel (kernel/Kernel.kasm)')
    version = ('v' + open(os.path.join(ROOT, 'VERSION')).read().strip()).encode()
    if not a.keep_version:
        if len(version) != len(KERNEL_SAYS):
            print('build: VERSION must be as long as %s (3.0.04) - the version is not written' % KERNEL_SAYS.decode())
        elif version != KERNEL_SAYS:
            n = kernel.count(KERNEL_SAYS)
            kernel = kernel.replace(KERNEL_SAYS, version)
            changed.append('the version the system says (%s, %d places)' % (version.decode(), n))

    table = os.path.join(ROOT, 'docs', 'cabinet_objects.csv')
    tables = all_tables(img)
    count = 0
    grown = []                                  # (where it lay, the object): put in when the rest lies
    have = set()                                # the sources the cabinet has objects for
    for row in csv.DictReader(open(table, encoding='utf-8-sig')):
        off = int(row['Offset'], 16)
        size = int(row['Size'])
        row['Object'] = row['Object'].replace('\\', '/')         # v3.2.41: the paths of the table are Windows' - read on Linux too
        row['Source'] = (row.get('Source') or '').replace('\\', '/')
        path = os.path.join(ROOT, row['Object'])
        if not os.path.exists(path):
            sys.exit('build: the object file is missing: ' + row['Object'])
        data = open(path, 'rb').read()
        if data[:4] != b'OMSA':
            sys.exit('build: %s is not an ASMO object (no OMSA at its start)' % row['Object'])
        said = row['Object']
        # the source is what counts: a text that is the DATA of its object ...
        text = os.path.join(ROOT, row['Source']) if row['Source'] else ''
        if text and os.path.exists(text):
            have.add(os.path.normcase(os.path.abspath(text)))
            now = open(text, 'rb').read()
            if now != object_data(data):
                data = rebuild_object(data, now, row['Source'])
                said = '%s (from %s)' % (row['Object'], row['Source'].replace(os.sep, '/'))
        # ... or the object written as source, assembled
        kasm = os.path.join('objects', os.path.basename(row['Object']) + '.kasm')
        if os.path.exists(os.path.join(ROOT, kasm)):
            made = assemble(nasm, kasm, os.path.basename(row['Object']))
            if made != data:
                data = made
                said = '%s (from %s)' % (row['Object'], kasm.replace(os.sep, '/'))
        if data != base[off:off + size]:
            changed.append(said)
        if len(data) == size:
            img[off:off + size] = data
        else:
            grown.append((off, data, said))
        count += 1
    for off, data, said in grown:
        e = entry_at(img, tables, off)
        if e is None:
            print('build: %s is an old copy no table speaks of - its changed source is not put in' % said)
            changed.remove(said)
            continue
        put(img, tables, e, data)

    suit_lines = new_suits(img, tables, changed)
    suit_sources(nasm, img, tables, changed)
    programs(nasm)
    import lang as languages            # v3.0.97: lang/XX.tsv -> the objects lang_XX, and the letters they need
    for tongue, texts_in_it in languages.make(a.language, lambda line: changed.append(line)):
        changed.append('the language %s: %d texts (lang/%s.tsv)%s'
                       % (tongue, texts_in_it, tongue, ', the language at the start' if tongue == a.language else ''))
    added = list(suit_lines)                    # what the build puts in: lines for the Sentinel's list
    # v3.0.47: the image begins with nobody. The stick of v2.9.59 came with a person in the
    # object `accounts` (slots of 0x40 bytes from 0x70 of the object); they are emptied.
    for t in tables:
        for e, n, lba, sectors, ident in t.entries(img):
            if n == 'accounts' and sectors * SECTOR >= 0x1F0:
                at = lba * SECTOR
                if any(img[at + 0x70:at + 0x1F0]):
                    img[at + 0x70:at + 0x1F0] = bytes(0x180)
                    print('build:   the object accounts: the people that came with the stick are taken out')
    for path in sorted(glob.glob(os.path.join(ROOT, 'pages', '*.asmo'))):
        if os.path.normcase(os.path.abspath(path)) in have:
            continue                            # a page the cabinet does not have: a new object
        name = os.path.splitext(os.path.basename(path))[0].lower()
        text = open(path, 'rb').read()
        title = text.split(b'<title>')[1].split(b'</title>')[0].decode('latin-1') if b'<title>' in text else name
        lines = ['type:page', 'name:' + name, 'label:' + title, 'kind:page', 'lang:html',
                 'data:HTML page (CSS inside or linked)']
        if b'name="desktop" content="no"' in text:      # not an icon of the desk (the taskbar opens only those)
            lines.append('desktop:no')
        # the number at 0x50 of the header: its lowest bit hides an object from the desk (read from Desktop)
        page = make_object(text, lines + ['made:build_disk.py'], level=5 if 'desktop:no' in lines else 0)
        said, line = add_object(img, tables, page, name)
        changed.append('a new page: ' + said)
        added.append(line)
    # v3.1.87: the theme `glass` - the elements of an interface as objects (docs/PARADIGM.md), in a drawer of their own
    sys.path.insert(0, os.path.join(ROOT, 'tools'))
    import theme_glass
    glass_drawer = system_drawer(img, tables)
    for name, data, lines in theme_glass.objects():
        said, line = add_object(img, tables, make_object(data, lines, level=5), name, glass_drawer)
        changed.append('the theme glass, in the drawer system: ' + said)
        added.append(line)
    # v3.3.00: the smooth letters of the new look (tools/smooth_letters.py made the file; text() and text_ui() of
    # every program draw with them while the object is there - pyton/ninux_system.inc, ninux_letters)
    # (a drawer of its own, `visuals`: the drawer system has no place left - the owner's build of 2 December 2026 stopped
    # on it: "no free place for diskmap"), with the two looks of iOS as style objects (assets/looks)
    lpath = os.path.join(ROOT, 'assets', 'letters', 'letters.bin')
    if os.path.exists(lpath):
        visuals = project_drawer(img, tables, b'visuals')
        lt = make_object(open(lpath, 'rb').read(),
                         ['type:data', 'name:letters', 'kind:letters', 'label:Letters',
                          'data:smooth letters - 5 faces: mono (8 x 16, the cell of text()), Inter ui, title, big, small',
                          'desktop:no', 'made:tools/smooth_letters.py'], level=5)
        said, line = add_object(img, tables, lt, 'letters', visuals)
        changed.append('the smooth letters, in the drawer visuals: ' + said)
        added.append(line)
        for nm, label in (('theme_ios', 'iOS'), ('theme_iosday', 'iOS day')):
            css = open(os.path.join(ROOT, 'assets', 'looks', nm + '.css'), 'rb').read()
            st = make_object(css, ['type:style', 'name:' + nm, 'label:' + label, 'kind:style', 'lang:css',
                                   'data:CSS style sheet', 'standard:P1', 'desktop:no', 'made:build_disk.py'], level=5)
            said, line = add_object(img, tables, st, nm, visuals)
            changed.append('the look %s, in the drawer visuals: %s' % (label, said))
            added.append(line)
    sys.path.insert(0, os.path.join(ROOT, 'tools', 'qemu'))
    import sheet                                # its reader of PNG (8 bits, RGB or RGBA)
    for path in sorted(glob.glob(os.path.join(ROOT, 'pictures', '*.png'))):
        # v3.0.78: a PNG of the folder pictures/ becomes a picture object; if any of its dots is
        # not solid the object says alpha:yes and every dot keeps how solid it is in its top byte
        name = os.path.splitext(os.path.basename(path))[0].lower()
        w, h, bpp, rows = sheet.read(path)
        dots = bytearray()
        clear = False
        for row in rows:
            for x in range(w):
                r, g, b_ = row[x * bpp], row[x * bpp + 1], row[x * bpp + 2]
                a_ = row[x * bpp + 3] if bpp == 4 else 255
                clear = clear or a_ != 255
                dots += bytes([b_, g, r, a_])
        if not clear:
            for k in range(3, len(dots), 4):
                dots[k] = 0
        lines = ['type:image', 'name:' + name, 'kind:image', 'data:image %dx%d, from pictures/%s' % (w, h, os.path.basename(path))]
        if clear:
            lines.append('alpha:yes')
        pic = make_object(struct.pack('<II', w, h) + bytes(dots), lines + ['desktop:no', 'made:build_disk.py'])
        said, line = add_object(img, tables, pic, name)
        changed.append('a picture: ' + said)
        added.append(line)
    wad = os.path.join(ROOT, 'assets', 'doom', 'doom1.wad')     # v3.1.16 (T99): the first map of Doom, for apps/Doom.asmo
    if os.path.exists(wad):
        sys.path.insert(0, os.path.join(ROOT, 'tools'))
        import doom_pack
        data = doom_pack.pack(open(wad, 'rb').read(), 'E1M1')
        thing = make_object(data, ['type:data', 'name:doom_e1m1', 'kind:data',
                                   'data:the map E1M1 of Doom (the shareware episode), its lumps as they are',
                                   'desktop:no', 'made:build_disk.py'])
        said, line = add_object(img, tables, thing, 'doom_e1m1')
        changed.append('Doom: ' + said)
        added.append(line)
    guest = os.path.join(ROOT, 'assets', 'guest', 'bzImage')   # v3.2.50: the GPU path - the Linux `guest linux` starts
    if os.path.exists(guest):
        thing = make_object(open(guest, 'rb').read(), ['type:data', 'name:guestlinux', 'kind:data',
                                'data:Linux 6.12 for the guest of NinuxOS (tools/guest/build.sh), its busybox inside',
                                'desktop:no', 'made:build_disk.py'])
        said, line = add_object(img, tables, thing, 'guestlinux', project_drawer(img, tables, b'guestos'))   # (a drawer of its own: system is full)
        changed.append('the guest: ' + said)
        added.append(line)
    samples = os.path.join(ROOT, 'assets', 'samples')        # v3.2.45: every file there, an object in the drawer example
    if os.path.isdir(samples) and os.listdir(samples):       # (not `samples`: that one stays empty - new drawers are made from it)
        drawer = project_drawer(img, tables, b'example')
        for fn in sorted(os.listdir(samples)):
            stem, ext = os.path.splitext(fn)
            name = ''.join(ch for ch in stem.lower() if ch.isalnum() or ch == '_')[:15]
            kind = ext[1:].lower() or 'data'
            taken = set(n for t in tables for e, n, lba, sec, ident in t.entries(img))
            if name in taken:                   # (`archive` is a drawer, `readme` a program: the sample takes its kind too)
                name = (name + '_' + kind)[:15]
            data = open(os.path.join(samples, fn), 'rb').read()
            thing = make_object(data, ['type:' + kind, 'name:' + name, 'file:' + fn,
                                       'data:%s, %d bytes (a sample of assets/samples)' % (kind, len(data)), 'desktop:no', 'made:build_disk.py'])
            said, line = add_object(img, tables, thing, name, drawer)
            changed.append('a sample: ' + said)
            added.append(line)
    places(img, tables, changed)                # v3.1.00: room at the top of the cabinet
    later = []                                  # v3.0.99: the cabinet has 63 places; what is no program of the desk
    planned = os.path.join(ROOT, 'apps', 'planned.txt')         # v3.1.47: programs that are only planned - a drawer of their own
    planned = [r.strip() for r in open(planned).read().splitlines() if r.strip() and not r.startswith('#')] if os.path.exists(planned) else []
    kept = project_drawer(img, tables, b'planned') if planned else None
    for path in sorted(glob.glob(os.path.join(ROOT, 'build', 'add', '*.asmo'))):      # (the languages) goes into the drawer project
        if os.path.basename(path).startswith('lang_') and not a.nothing_inside:
            later.append(path)
            continue
        if os.path.splitext(os.path.basename(path))[0] in planned + ['based']:       # (v3.1.76: Based too - the top of the cabinet is full, and a program is found by its name wherever it lies)
            said, line = add_object(img, tables, open(path, 'rb').read(), os.path.splitext(os.path.basename(path))[0], kept)
            changed.append('added, in the drawer planned: ' + said)
            added.append(line)
            continue
        if os.path.splitext(os.path.basename(path))[0] in ('looks', 'lolz'):      # v3.1.89: the system's own programs - the drawer `system` (v3.1.97: lolz, a word of the shell with no icon, gives its place at the top to Source: the owner must see it on the desk)
            said, line = add_object(img, tables, open(path, 'rb').read(), os.path.splitext(os.path.basename(path))[0], system_drawer(img, tables))
            changed.append('added, in the drawer system: ' + said)
            added.append(line)
            continue
        into = drawer_named(img, tables, PLACED.get(os.path.splitext(os.path.basename(path))[0]))
        said, line = add_object(img, tables, open(path, 'rb').read(), os.path.splitext(os.path.basename(path))[0], into)
        changed.append(('added, in the drawer %s: ' % PLACED[os.path.splitext(os.path.basename(path))[0]] if into else 'added: ') + said)
        added.append(line)
    places(img, tables, changed)                # v3.1.16: once more - what was just added may have a drawer to go to as well
    if a.unknown_program:                       # a program the Sentinel does not know (test/qemu/q_v3_guard.txt)
        code = compile_program(nasm, 'Stranger.asmo', 'stranger', os.path.join(WORK, 'stranger.asmo'))
        code = code[:0x48] + struct.pack('<I', 2) + code[0x4C:]      # as a program made inside the system says it is: by the user
        said, line = add_object(img, tables, code, 'stranger')
        changed.append('added, and left out of the Sentinel list: ' + said)


    # the two places the build fills in are found by what the source still holds there - the key
    # and the hash of v2.9.59 - so they are found wherever a changed kernel has them
    if not a.nothing_inside:
        drawer = project_drawer(img, tables)
        project_inside(img, tables, drawer, changed, a.source_inside, a.sources_clear)
    if a.compare:
        compare_programs(nasm, img, tables, project_drawer(img, tables, b'compare'), changed)

    base_k = base[SECTOR:SECTOR + BASE_KERNEL]
    old_public = base_k[PUBLIC_KEY_AT:PUBLIC_KEY_AT + 32]
    old_hash = hashlib.sha256(base_k[CORE_SIZE:]).digest()
    if base_k[EXT_HASH_AT:EXT_HASH_AT + 32] != old_hash:
        sys.exit('build: the base image is not v2.9.59 as it came off the stick - not built')
    key_at, hash_at, ext_at = kernel.find(old_public), kernel.find(old_hash), kernel.find(b'NXEXT1\0\0')
    if min(key_at, hash_at, ext_at) < 0:
        sys.exit('build: kernel/Kernel.kasm no longer has build_public_key, ext_sha256 or the extension as they were')
    sealed = None
    texts = b''                                 # v3.1.97: the texts of the project, locked, go into the image itself;
    try:                                        # v3.1.98: made before the seal - the map of the disk carries their sum
        import source_container
        texts = open(source_container.pack(texts=True), 'rb').read()
    except Exception as e:
        print('build: the texts of the project were NOT put into the image (%s)' % e)
    if changed and not a.no_seal:
        seed = build_key()
        kernel = kernel[:key_at] + public_key(seed) + kernel[key_at + 32:]
    ext_size = struct.unpack_from('<Q', kernel, ext_at + 8)[0]
    if a.plain_kernel and ext_size > 0x100000:    # (packed, it is measured below; v3.3.04: it waits at 16 MB)
        sys.exit('build: the extension of the kernel is %d bytes - more than its 1 MB at 16 MB' % ext_size)
    tail = 0                                    # v3.3.04 (K2): the body of the core lies at the extension's start; the hash is
    if kernel[ext_at + 16:ext_at + 24] == b'NXEXTT\0\0':    # of the extension's own part, behind it (the kernel's ext_log)
        tail = struct.unpack_from('<Q', kernel, ext_at + 24)[0]
    new_hash = hashlib.sha256(kernel[ext_at + tail:ext_at + ext_size]).digest()
    if new_hash != old_hash:
        kernel = kernel[:hash_at] + new_hash + kernel[hash_at + 32:]
    if not a.plain_kernel:                      # v3.2.42 (K1 step 2c): the extension goes onto the disk packed
        plain = kernel[ext_at:ext_at + ext_size]
        packed = nx_pack(plain)
        if nx_unpack(packed) != plain:
            sys.exit('build: the packed extension does not come back whole - not built')
        if len(packed) > 0x100000:              # v3.3.04 (K3): it waits at 16 MB (EXT_STAGE) - 1 MB of room before 17 MB
            sys.exit('build: the packed extension is %d bytes - more than its 1 MB at 16 MB' % len(packed))
        if ext_size > 0x100000:                 # EXT_ROOM: the extension runs at 1 MB, the objects begin at 2 MB
            sys.exit('build: the extension is %d bytes - more than its room of 1 MB' % ext_size)
        kernel = kernel[:ext_at] + packed + kernel[ext_at + ext_size:]
        changed.append('the extension packed: %d bytes on the disk for %d (%d%%)' % (len(packed), ext_size, 100 * len(packed) // ext_size))
    if len(kernel) > KERNEL_ROOM:
        sys.exit('build: the kernel is %d bytes - more than its %d sectors' % (len(kernel), KERNEL_SECTORS))
    img[SECTOR:SECTOR + KERNEL_ROOM] = kernel + bytes(KERNEL_ROOM - len(kernel))
    uefi = not a.plain_kernel and not a.old_boot
    mapped = None
    if later and not (changed and not a.no_seal):
        locales(img, tables, later, changed)
        later = []
    if changed and not a.no_seal:
        # v3.1.98: the map of the disk. The UEFI start and the boot sector are made after the seal (the seal may
        # move an object); what they will be is made here on a copy, and looked at again when they are there
        if not a.sources_clear:
            close_sources(img, tables, changed)
        locales(img, tables, later, changed)
        later = []
        tmp = bytearray(img)
        if uefi:
            uefi_volume(nasm, tmp, all_tables(tmp), [])
            guest_area(tmp, [])
        mapped = disk_map(tmp, texts, open(os.path.join(ROOT, 'VERSION')).read().strip(), uefi)
        said, line = add_object(img, tables, make_object(mapped, ['type:text', 'name:diskmap', 'label:diskmap', 'kind:text',
                                'data:the map of the disk: who has which stretch, and its sum', 'desktop:no', 'made:build_disk.py'], level=0),
                                'diskmap', system_drawer(img, tables))
        changed.append('the map of the disk, in the drawer system: ' + said)
        added.append(line)
        del tmp
    if changed and not a.no_seal:
        signed = sign_suits(img, tables, seed)
        sealed = '%d kernel suits signed; ' % signed + seal(img, base, tables, seed, old_public, added)

    if free_sector(img, tables) > CAB2_END:      # v3.3.05: the guest's area starts there (then the pool, at 65536)
        sys.exit('build: the objects of the cabinet reach past sector %d, where the guest\'s area starts' % CAB2_END)
    # the table of the cabinet twice: the copy lies right behind it (the kernel keeps it so from v3.0.24)
    table_bytes = struct.unpack_from('<H', img, TABLE_AT + 8)[0] * SECTOR
    if TABLE_AT + 2 * table_bytes <= 490 * SECTOR:
        img[TABLE_AT + table_bytes:TABLE_AT + 2 * table_bytes] = img[TABLE_AT:TABLE_AT + table_bytes]
    if not a.plain_kernel and not a.old_boot:
        note = []
        uefi_volume(nasm, img, all_tables(img), note)
        guest_area(img, note)
        for n in note:
            print('build:   ' + n)
    if mapped is not None and mapped != disk_map(img, texts, open(os.path.join(ROOT, 'VERSION')).read().strip(), uefi):
        sys.exit('build: the boot sector or the UEFI start are not what the map of the disk says - not built')
    if texts:                                   # v3.1.97 (the owner: "backed up in the build itself"): 64 MB in,
        import source_container                 # behind the database's place
        img = source_container.into_image(img, texts)
    with open(a.out, 'wb') as f:
        f.write(img)
    try:                                    # the whole source goes with every build
        import source_container
        source_container.pack()
    except Exception as e:
        print('build: the source container was not made (%s)' % e)
    try:                                    # v3.2.02 (the owner): the whole source in ONE text file, on the PC
        import dump_source
        dump_source.dump()
    except Exception as e:
        print('build: the one-file dump of the source was not made (%s)' % e)
    print('build: boot sector %d bytes, kernel %d bytes, %d objects' % (len(boot), len(kernel), count))
    print('build: %s  %d bytes  SHA-256 %s' % (a.out, len(img), hashlib.sha256(img).hexdigest()))
    if not changed:
        print('build: the same as the base image (v2.9.59)')
    else:
        for c in changed:
            print('build:   ' + c)
        print('build: ' + (sealed or 'NOT signed (--no-seal): the Sentinel will call what changed CHANGED'))
    return 0


if __name__ == '__main__':
    sys.exit(main())
