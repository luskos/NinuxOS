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
from nxcabinet import SECTOR, TABLE_AT, TABLE_PLACES, EFI_AT, EFI_SECTORS, CAB2_AT, CAB2_END   # noqa: E402  v3.4.26 (R3)
from nxasm import find_nasm, by_own, assemble, compile_program   # noqa: E402,F401  v3.4.30 (R3): assembling
from nxuefi import uefi_volume, guest_area, GUEST_AT, GUEST_END   # noqa: E402,F401  v3.4.30 (R3): the UEFI volume, the guest's area
from nxkernel import KERNEL_SECTORS, KERNEL_ROOM, kernel_and_symbols, build_key, version_number   # noqa: E402,F401  v3.4.42 (R3)
from nxsuits import SUITS, NEW_SUITS, DRAWER_SUITS, SUIT_ROOM, suits, suit_sources, sign_suits   # noqa: E402,F401  v3.4.42 (R3)
from nxseal import REMOVED, seal   # noqa: E402,F401  v3.4.42 (R3)
from nxmap import MAP_STRETCHES, disk_map   # noqa: E402,F401  v3.4.42 (R3)
WORK = os.path.join(ROOT, 'build', 'work')
KEY = os.path.join(ROOT, 'build', 'key', 'build.key')

# SECTOR: tools/nxcabinet.py (v3.4.26)
BASE_KERNEL = 220000                    # v2.9.59: the kernel, of which
CORE_SIZE = 61968                       # the core; the extension follows it
KERNEL_SAYS = b'v2.9.59'                # the version written in the kernel's texts
EXT_HASH_AT = 0xF058                    # in the v2.9.59 kernel: the SHA-256 the extension must have (ext_sha256)
PUBLIC_KEY_AT = 0x2D280                 # in the v2.9.59 kernel: the key the lists are checked with (build_public_key)
# TABLE_AT: tools/nxcabinet.py (v3.4.26)
# TABLE_PLACES: tools/nxcabinet.py (v3.4.26)


from nxsign import BASE, D, ORDER, P, PACK_MARK, ROOT_M1, _BY, _add, _decode, _encode, _mul, _secret, _x, nx_pack, nx_unpack, public_key, sign, verify   # noqa: E402,F401  v3.4.26 (R3): the signature, the packing



# ---------------------------------------------------------------- objects and the tables of the cabinet

from nxcabinet import Table, all_tables, entry_at, free_sector, make_object, meta, object_data, object_hash, object_size, put, q, rebuild_object, room, type_at   # noqa: E402,F401  v3.4.26 (R3): the cabinet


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



# EFI_AT, EFI_SECTORS, CAB2_AT, CAB2_END: tools/nxcabinet.py (v3.4.26) - the cabinet's places on the disk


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
    # v3.4.83 (T154, the owner: "the user's files do not use the cabinet"): the CARRY-IN. What assets/carry.txt names
    # for the user (a line: drawer \t path \t how \t source...; how: fbx - a model made of an FBX and its textures by
    # tools/fbx_points.py, or file - the bytes as they are) lies plain behind the texts (CARRY_AT, kernel/New.kasm), in
    # parts of 512 KB (PATH.0, .1 ...); the cabinet keeps only its list, carry_list - drawer, path, kind, sector,
    # length, SHA-256 - signed with the system. The keeper takes each into its program's drawer of the store once.
    # A source that is not here (the FBX stays outside git) is left out.
    global carry_blob
    carry_blob = b''
    carry_src = os.path.join(ROOT, 'assets', 'carry.txt')
    if os.path.isfile(carry_src):
        sys.path.insert(0, os.path.join(ROOT, 'tools'))
        lines, blob = [], bytearray()
        for ln in open(carry_src, encoding='utf-8'):
            f = ln.rstrip('\r\n').split('\t')
            if not ln.strip() or ln.startswith('#') or len(f) < 4:
                continue
            drawer, path, how = f[0], f[1], f[2]
            src = os.path.join(ROOT, f[3])
            if not os.path.isfile(src):
                print('build: the carry-in %s/%s left out - %s is not here' % (drawer, path, f[3]))
                continue
            if how == 'fbx':
                st = os.stat(src)
                cache = os.path.join(ROOT, 'build', 'cache', 'carry_%s_%d_%d.pts' % (path.replace('/', '_'), st.st_size, int(st.st_mtime)))
                if os.path.isfile(cache):
                    data = open(cache, 'rb').read()
                else:
                    import fbx_points
                    skip = tuple(s for s in (f[5] if len(f) > 5 else '').split(',') if s)
                    data = fbx_points.pack(src, os.path.join(ROOT, f[4]), skip)[0]
                    os.makedirs(os.path.dirname(cache), exist_ok=True)
                    open(cache, 'wb').write(data)
                kind = 'points'
            else:
                data = open(src, 'rb').read()
                kind = 'data'
            for k in range(0, max(1, (len(data) + 524287) // 524288)):
                part = data[k * 524288:(k + 1) * 524288]
                at = len(blob) // SECTOR
                blob += part + bytes((-len(part)) % SECTOR)
                lines.append('%s\t%s.%d\t%s\t%d\t%d\t%s' % (drawer, path, k, kind, at, len(part), hashlib.sha256(part).hexdigest()))
            changed.append('the carry-in: %s/%s, %d bytes in %d parts (behind the texts, not in the cabinet)'
                           % (drawer, path, len(data), (len(data) + 524287) // 524288))
        listing = ('NXCARRY1\n' + ''.join(x + '\n' for x in lines)).encode()
        visuals = drawer_named(img, tables, 'visuals') or project_drawer(img, tables, b'visuals')
        thing = make_object(listing, ['type:text', 'name:carry_list', 'kind:text', 'label:Carry-in',
                                      'data:what the build carries in for the user (behind the texts), a line a part',
                                      'desktop:no', 'made:build_disk.py'], level=5)
        said, line = add_object(img, tables, thing, 'carry_list', visuals)
        added.append(line)
        carry_blob = bytes(blob)
    # v3.4.71 (T126): a model (.obj) as a cloud of points for Engine's Photon - the object model_NAME (tools/obj_points.py)
    models = sorted(glob.glob(os.path.join(ROOT, 'assets', 'models', '*.obj')))
    if models:
        sys.path.insert(0, os.path.join(ROOT, 'tools'))
        import obj_points
        visuals = drawer_named(img, tables, 'visuals') or project_drawer(img, tables, b'visuals')
        for path in models:
            name = 'model_' + os.path.splitext(os.path.basename(path))[0].lower()
            data, n = obj_points.pack(path)
            thing = make_object(data, ['type:data', 'name:' + name, 'kind:points', 'label:' + name,
                                       'data:a cloud of %d points (x, y, z, colour, normal) from assets/models/%s'
                                       % (n, os.path.basename(path)), 'desktop:no', 'made:tools/obj_points.py'], level=5)
            said, line = add_object(img, tables, thing, name, visuals)
            changed.append('a model, in the drawer visuals: ' + said)
            added.append(line)
        # v3.4.72: their names, a line each - what Engine's Inspector goes through (Mesh: click)
        names = ''.join(os.path.splitext(os.path.basename(p))[0].lower() + '\n' for p in models).encode()
        thing = make_object(names, ['type:text', 'name:model_list', 'kind:text', 'label:Models',
                                    'data:the models of assets/models, a name a line', 'desktop:no',
                                    'made:build_disk.py'], level=5)
        said, line = add_object(img, tables, thing, 'model_list', visuals)
        changed.append('the list of the models, in the drawer visuals: ' + said)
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
    figlet = os.path.join(ROOT, 'assets', 'figlet')          # v3.4.36 (T181): the fonts of Figlet - text objects font_NAME
    if os.path.isdir(figlet) and os.listdir(figlet):         # (read by apps/Figlet.asmo; each font's licence is in its header)
        drawer = project_drawer(img, tables, b'figlets')
        for fn in sorted(f for f in os.listdir(figlet) if f.endswith('.flf')):
            name = 'font_' + ''.join(ch for ch in fn[:-4].lower() if ch.isalnum() or ch == '_')[:10]
            text = open(os.path.join(figlet, fn), encoding='utf-8').read().replace('\r\n', '\n')
            thing = make_object(text.encode('cp1251', 'replace'), ['type:text', 'name:' + name, 'label:' + name, 'kind:figlet',
                                'data:a FIGlet font (%s), its licence in its header' % fn, 'desktop:no', 'made:build_disk.py'])
            said, line = add_object(img, tables, thing, name, drawer)
            changed.append('a Figlet font: ' + said)
            added.append(line)
    pups = os.path.join(ROOT, 'pup')                         # v3.4.38 (T182): the pup packages - text objects pup_NAME
    if os.path.isdir(pups) and os.listdir(pups):             # (their source, to read; programs have them built in)
        drawer = project_drawer(img, tables, b'pupkits')
        for fn in sorted(f for f in os.listdir(pups) if f.endswith('.ptn')):
            name = 'pup_' + ''.join(ch for ch in fn[:-4].lower() if ch.isalnum() or ch == '_')[:11]
            text = open(os.path.join(pups, fn), encoding='utf-8').read().replace(chr(13), '')
            thing = make_object(text.encode('cp1251', 'replace'), ['type:text', 'name:' + name, 'label:' + name, 'kind:pup',
                                'data:a pup package of PyTon functions (pup/%s)' % fn, 'desktop:no', 'made:build_disk.py'])
            said, line = add_object(img, tables, thing, name, drawer)
            changed.append('a pup package: ' + said)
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
    if carry_blob:                              # v3.4.83: the carry-in, behind the texts' 64 MB (kernel: CARRY_AT)
        carry_at = 262144 * SECTOR
        if len(img) > carry_at:
            sys.exit('build: the texts reach past 128 MB, where the carry-in lies (kernel/New.kasm, CARRY_AT)')
        img = bytearray(img) + bytes(carry_at - len(img)) + carry_blob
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
