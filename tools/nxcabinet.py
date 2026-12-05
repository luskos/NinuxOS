"""nxcabinet.py - the cabinet on the disk: its objects (their size, hash, META, DATA), its tables, where a free
place is, and putting an object into a place.

v3.4.26 (R3): taken out of tools/build_disk.py as it was, nothing changed in it; build_disk imports it from here.
"""
import hashlib
import struct
import sys

SECTOR = 512
TABLE_AT = 481 * SECTOR                 # the table of the cabinet
TABLE_PLACES = 63
EFI_AT = 0x8000                         # where the small FAT volume of the UEFI start begins (the kernel looks there)
EFI_SECTORS = 6144                      # v3.3.05 (T154): the volume only as big as it must be (FAT16: 6005 clusters)
CAB2_AT = EFI_AT + EFI_SECTORS          # v3.3.05 (T154): the cabinet's second stretch, behind the UEFI volume ...
CAB2_END = 0xC800                       # ... up to the guest's area (the kernel: CAB2_AT, CAB2_END, cab_find_room)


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
