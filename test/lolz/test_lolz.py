#!/usr/bin/env python3
# test_lolz.py - apps/Lolz.asmo tried on this PC before it is tried in the system.
#
#   python test/lolz/test_lolz.py            the tests (and test/lolz/ntfs.img is made)
#
# PyTon is Python's syntax, so the reader runs under Python itself when it is handed a hw() that
# reads an image file. The image is an NTFS volume written here byte by byte (no tool on this
# PC makes one without the administrator): a table of files with fix-ups, a top folder with a
# small index, a folder whose index lies outside its record (INDX), files small enough to lie
# in their record and files in runs of clusters - with a gap, and with a run that lies before
# the one in front of it - and a name in Cyrillic.

import os
import struct
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.normpath(os.path.join(HERE, '..', '..'))
CL = 4096
REC = 1024


def filename_attr(parent, name, folder=False, size=0, space=1):
    n = name.encode('utf-16-le')
    c = struct.pack('<Q', parent | (1 << 48)) + bytes(32) + struct.pack('<QQ', (size + CL - 1) // CL * CL, size)
    c += struct.pack('<II', 0x10000000 if folder else 0x20, 0) + bytes([len(name), space]) + n
    return c


def resident(kind, content, name=''):
    nm = name.encode('utf-16-le')
    off = (0x18 + len(nm) + 7) & ~7
    total = (off + len(content) + 7) & ~7
    h = struct.pack('<IIBBHHH', kind, total, 0, len(name), 0x18, 0, 0) + struct.pack('<IHBB', len(content), off, 0, 0)
    return (h + nm).ljust(off, b'\0') + content.ljust(total - off, b'\0')


def runlist(runs):
    out, prev = b'', 0
    for lcn, count in runs:
        cb = count.to_bytes(2, 'little')
        if lcn is None:
            out += bytes([0x02]) + cb
        else:
            delta = lcn - prev
            prev = lcn
            db = delta.to_bytes(3, 'little', signed=True)
            out += bytes([0x32]) + cb + db
    return out + b'\0'


def nonresident(kind, runs, size, name='', flags=0):
    nm = name.encode('utf-16-le')
    rl = runlist(runs)
    off = (0x40 + len(nm) + 7) & ~7
    total = (off + len(rl) + 7) & ~7
    clusters = sum(c for _, c in runs)
    h = struct.pack('<IIBBHHH', kind, total, 1, len(name), 0x40, flags, 0)
    h += struct.pack('<QQHHI', 0, clusters - 1, off, 0, 0) + struct.pack('<QQQ', clusters * CL, size, size)
    return (h + nm).ljust(off, b'\0') + rl.ljust(total - off, b'\0')


def fix(block, usa_at):
    """the last two bytes of every 512 go into the list at usa_at; the mark takes their place"""
    b = bytearray(block)
    n = len(b) // 512
    struct.pack_into('<H', b, usa_at, 0x0001)
    for i in range(n):
        b[usa_at + 2 + 2 * i:usa_at + 4 + 2 * i] = b[(i + 1) * 512 - 2:(i + 1) * 512]
        b[(i + 1) * 512 - 2:(i + 1) * 512] = struct.pack('<H', 0x0001)
    return bytes(b)


def record(number, attrs, folder=False):
    body = b''.join(attrs) + struct.pack('<II', 0xFFFFFFFF, 0)
    h = b'FILE' + struct.pack('<HH', 0x30, 3) + bytes(8) + struct.pack('<HHHH', 1, 1, 0x38, 3 if folder else 1)
    h += struct.pack('<II', 0x38 + len(body), REC) + bytes(8) + struct.pack('<HHI', 9, 0, number)
    h = h.ljust(0x38, b'\0')
    assert len(h + body) <= REC - 2, (number, len(h + body))
    return fix((h + body).ljust(REC, b'\0'), 0x30)


def entry(ref, key, sub=None, last=False):
    size = 0x10 + len(key) + (8 if sub is not None else 0)
    size = (size + 7) & ~7
    flags = (1 if sub is not None else 0) | (2 if last else 0)
    e = struct.pack('<QHHI', ref | (1 << 48) if not last else 0, size, len(key), flags) + key
    e = e.ljust(size - (8 if sub is not None else 0), b'\0')
    if sub is not None:
        e += struct.pack('<Q', sub)
    return e


def index_root(entries, large=False):
    body = b''.join(entries)
    node = struct.pack('<IIII', 0x10, 0x10 + len(body), 0x10 + len(body), 1 if large else 0)
    return resident(0x90, struct.pack('<IIIBBBB', 0x30, 1, CL, 1, 0, 0, 0) + node + body, '$I30')


def index_block(vcn, entries):
    body = b''.join(entries)
    first = 0x28                                 # the entries begin after the fix-up list (8 sectors: 9 words)
    node = struct.pack('<IIII', first, first + len(body), CL - 0x18, 0)
    b = b'INDX' + struct.pack('<HH', 0x28, 9) + bytes(8) + struct.pack('<Q', vcn) + node
    b = b.ljust(0x18 + first, b'\0') + body
    return fix(b.ljust(CL, b'\0'), 0x28)


def make_ntfs(size_mb=16):
    img = bytearray(size_mb * 1024 * 1024)
    boot = bytearray(512)
    boot[0:3] = b'\xEB\x52\x90'
    boot[3:11] = b'NTFS    '
    struct.pack_into('<HBH', boot, 0x0B, 512, CL // 512, 0)
    boot[0x15] = 0xF8
    struct.pack_into('<Q', boot, 0x28, len(img) // 512 - 1)
    struct.pack_into('<QQ', boot, 0x30, 4, 2000)
    boot[0x40] = 0xF6                            # a record of the table is 2^10 bytes
    boot[0x44] = 1
    struct.pack_into('<Q', boot, 0x48, 0x1234ABCD5678EF01)
    boot[510:512] = b'\x55\xAA'
    img[0:512] = boot

    def put_record(n, data):
        img[4 * CL + n * REC:4 * CL + (n + 1) * REC] = data

    def put(cluster, data):
        img[cluster * CL:cluster * CL + len(data)] = data
    hello = b'Hello from NTFS\n'
    notes = ('What was on the crashed Windows. ' * 60).encode()[:1800]
    big = bytes((i * 7 + 3) & 255 for i in range(2 * CL)) + bytes(CL) + bytes((i * 5 + 1) & 255 for i in range(2 * CL - 1000))
    cyr = 'Здравей от NTFS\n'.encode('cp1251')
    long = b'a file with a long name\n'
    put(200, big[:2 * CL])
    put(150, big[3 * CL:])
    put(300, notes)
    k_docs = filename_attr(5, 'DOCS', folder=True)
    k_hello = filename_attr(5, 'hello.txt', size=len(hello))
    k_big = filename_attr(5, 'big.bin', size=len(big))
    k_cyr = filename_attr(5, 'Кирилица.txt', size=len(cyr))
    k_mft = filename_attr(5, '$MFT', size=256 * REC)
    k_notes = filename_attr(64, 'notes.txt', size=len(notes))
    k_notes_dos = filename_attr(64, 'NOTES~1.TXT', size=len(notes), space=2)
    k_long = filename_attr(64, 'A long file name with spaces.dat', size=len(long))
    put_record(0, record(0, [resident(0x30, k_mft), nonresident(0x80, [(4, 64)], 256 * REC)]))
    put_record(5, record(5, [resident(0x30, filename_attr(5, '.', folder=True)),
                             index_root([entry(0, k_mft), entry(64, k_docs), entry(66, k_big), entry(65, k_hello),
                                         entry(68, k_cyr), entry(0, b'', last=True)])], folder=True))
    put_record(64, record(64, [resident(0x30, k_docs), index_root([entry(0, b'', sub=0, last=True)], large=True),
                               nonresident(0xA0, [(100, 1)], CL, '$I30')], folder=True))
    put(100, index_block(0, [entry(69, k_long), entry(67, k_notes), entry(67, k_notes_dos), entry(0, b'', last=True)]))
    put_record(65, record(65, [resident(0x30, k_hello), resident(0x80, hello)]))
    put_record(66, record(66, [resident(0x30, k_big), nonresident(0x80, [(200, 2), (None, 1), (150, 2)], len(big))]))
    put_record(67, record(67, [resident(0x30, k_notes), nonresident(0x80, [(300, 1)], len(notes))]))
    put_record(68, record(68, [resident(0x30, k_cyr), resident(0x80, cyr)]))
    put_record(69, record(69, [resident(0x30, k_long), resident(0x80, long)]))
    return bytes(img), {'hello': hello, 'notes': notes, 'big': big, 'cyr': cyr, 'long': long}


def make_exfat(size_mb=8):
    """an exFAT volume: files whose clusters lie in a row, one linked through the table out of order"""
    img = bytearray(size_mb * 1024 * 1024)
    cl = 4096
    fat_at, heap_at = 128, 256                      # in sectors
    boot = bytearray(512)
    boot[0:3] = b'\xEB\x76\x90'
    boot[3:11] = b'EXFAT   '
    struct.pack_into('<QQIIIII', boot, 0x40, 0, len(img) // 512, fat_at, 16, heap_at, (len(img) // 512 - heap_at) // 8, 5)
    boot[0x6C], boot[0x6D], boot[0x6E] = 9, 3, 1
    boot[510:512] = b'\x55\xAA'
    img[0:512] = boot

    def put(cluster, data):
        at = heap_at * 512 + (cluster - 2) * cl
        img[at:at + len(data)] = data

    def fat(cluster, value):
        struct.pack_into('<I', img, fat_at * 512 + 4 * cluster, value)

    def fileset(name, cluster, size, folder=False, row=True):
        n = name.encode('utf-16-le')
        parts = [n[i:i + 30] for i in range(0, len(n), 30)]
        e = bytearray(32)
        e[0], e[1] = 0x85, 1 + len(parts)
        struct.pack_into('<H', e, 4, 0x10 if folder else 0x20)
        st = bytearray(32)
        st[0], st[1], st[3] = 0xC0, 0x03 if row else 0x01, len(name)
        struct.pack_into('<Q', st, 8, size)
        struct.pack_into('<IQ', st, 0x14, cluster, size)
        return bytes(e) + bytes(st) + b''.join(bytes([0xC1, 0]) + part.ljust(30, b'\0') for part in parts)
    hello = b'Hello from exFAT\n'
    notes = ('What was on the big stick. ' * 80).encode()[:1800]
    big = bytes((i * 11 + 5) & 255 for i in range(2 * cl + 1500))
    cyr = 'Здравей от exFAT\n'.encode('cp1251')
    label = bytes([0x83, 5]) + 'STICK'.encode('utf-16-le').ljust(30, b'\0')
    put(5, label + bytes([0x81]) + bytes(31) + bytes([0x82]) + bytes(31)
        + fileset('DOCS', 6, cl, folder=True) + fileset('hello.txt', 7, len(hello))
        + fileset('big.bin', 10, len(big), row=False) + fileset('Кирилица.txt', 9, len(cyr)))
    fat(5, 0xFFFFFFFF)
    put(6, fileset('notes.txt', 8, len(notes)) + fileset('A long file name with spaces and more.dat', 13, 5))
    put(7, hello); put(8, notes); put(9, cyr); put(13, b'long\n')
    put(10, big[:cl]); put(12, big[cl:2 * cl]); put(11, big[2 * cl:])       # 10 -> 12 -> 11, by the table
    fat(10, 12); fat(12, 11); fat(11, 0xFFFFFFFF)
    return bytes(img), {'hello': hello, 'notes': notes, 'big': big, 'cyr': cyr}


def make_ext(size_mb=8):
    """an ext4 volume: extents (with a hole), a folder, a name in UTF-8, and one file mapped the ext2 way"""
    bs = 4096
    img = bytearray(size_mb * 1024 * 1024)
    sb = bytearray(1024)
    struct.pack_into('<IIIIIIIIII', sb, 0, 128, len(img) // bs, 0, 0, 0, 0, 2, 2, 32768, 32768)       # ... first block 0, block size 4096
    struct.pack_into('<I', sb, 0x28, 128)                    # inodes in a group
    struct.pack_into('<H', sb, 0x38, 0xEF53)
    struct.pack_into('<I', sb, 0x4C, 1)                      # revision 1: inodes of their own size
    struct.pack_into('<H', sb, 0x58, 256)
    struct.pack_into('<I', sb, 0x60, 0x2 | 0x40)             # folders say what each entry is; extents
    img[1024:2048] = sb
    gd = bytearray(32)
    struct.pack_into('<III', gd, 0, 2, 3, 4)                 # the maps, then the table of inodes at block 4
    img[bs:bs + 32] = gd

    def put(block, data):
        img[block * bs:block * bs + len(data)] = data

    def inode(n, mode, size, extents=None, blocks=None):
        d = bytearray(256)
        struct.pack_into('<HHI', d, 0, mode, 0, size & 0xFFFFFFFF)
        if extents is not None:
            struct.pack_into('<I', d, 0x20, 0x80000)
            struct.pack_into('<HHHHI', d, 0x28, 0xF30A, len(extents), 4, 0, 0)
            for i, (fb, pb, count) in enumerate(extents):
                struct.pack_into('<IHHI', d, 0x28 + 12 + 12 * i, fb, count, pb >> 32, pb & 0xFFFFFFFF)
        else:
            for i, b in enumerate(blocks):
                struct.pack_into('<I', d, 0x28 + 4 * i, b)
        img[4 * bs + (n - 1) * 256:4 * bs + n * 256] = d

    def folder(entries):
        out = b''
        for i, (ino, name, kind) in enumerate(entries):
            nm = name.encode('utf-8')
            size = (8 + len(nm) + 3) & ~3
            if i == len(entries) - 1:
                size = bs - len(out)
            out += struct.pack('<IHBB', ino, size, len(nm), kind) + nm.ljust(size - 8, b'\0')
        return out
    hello = b'Hello from ext4\n'
    notes = ('What was on the crashed Linux. ' * 70).encode()[:1800]
    big = bytes((i * 13 + 7) & 255 for i in range(2 * bs)) + bytes(bs) + bytes((i * 3 + 2) & 255 for i in range(bs + 500))
    cyr = 'Здравей от ext4\n'.encode('cp1251')
    old = bytes((i * 17 + 1) & 255 for i in range(12 * bs + 2 * bs + 700))
    put(20, folder([(2, '.', 2), (2, '..', 2), (12, 'docs', 2), (13, 'hello.txt', 1), (14, 'big.bin', 1), (16, 'Кирилица.txt', 1), (17, 'old.bin', 1)]))
    put(21, folder([(12, '.', 2), (2, '..', 2), (15, 'notes.txt', 1)]))
    put(22, hello); put(23, notes); put(24, cyr)
    put(30, big[:2 * bs]); put(25, big[3 * bs:])
    inode(2, 0x41ED, bs, extents=[(0, 20, 1)])
    inode(12, 0x41ED, bs, extents=[(0, 21, 1)])
    inode(13, 0x81A4, len(hello), extents=[(0, 22, 1)])
    inode(14, 0x81A4, len(big), extents=[(0, 30, 2), (3, 25, 2)])          # block 2 of the file is a hole
    inode(15, 0x81A4, len(notes), extents=[(0, 23, 1)])
    inode(16, 0x81A4, len(cyr), extents=[(0, 24, 1)])
    direct = list(range(40, 52))                                                # twelve blocks named in the inode,
    put(40, old[:12 * bs])
    put(60, struct.pack('<III', 52, 53, 54))                                    # the rest in a block that lists blocks
    put(52, old[12 * bs:])
    inode(17, 0x81A4, len(old), blocks=direct + [60])
    return bytes(img), {'hello': hello, 'notes': notes, 'big': big, 'cyr': cyr, 'old': old}


def make_fat(size_mb=8):
    """a FAT16 volume behind a table of partitions, as a stick with sources on it: a long name, a folder"""
    total = size_mb * 2048
    fat_sectors, root_sectors = 33, 32
    first = 1 + 2 * fat_sectors + root_sectors
    v = bytearray(total * 512)
    b = bytearray(512)
    b[0:3] = bytes([0xEB, 0x3C, 0x90])
    b[3:11] = b'MSDOS5.0'
    struct.pack_into('<HBHBHHBHHHII', b, 11, 512, 1, 1, 2, 512, total, 0xF8, fat_sectors, 63, 255, 2048, 0)
    b[38] = 0x29
    b[54:62] = b'FAT16   '
    b[510:512] = bytes([0x55, 0xAA])
    v[0:512] = b
    fat = bytearray(fat_sectors * 512)
    struct.pack_into('<HH', fat, 0, 0xFFF8, 0xFFFF)

    def chain(clusters):
        for i, c in enumerate(clusters):
            struct.pack_into('<H', fat, 2 * c, clusters[i + 1] if i + 1 < len(clusters) else 0xFFFF)

    def short(name, attr, cluster, size):
        e = bytearray(32)
        e[0:11] = name
        e[11] = attr
        struct.pack_into('<HI', e, 26, cluster, size)
        return bytes(e)

    def long(name, short_name):
        u = name.encode('utf-16-le') + b'\0\0'
        u = u.ljust(((len(u) + 25) // 26) * 26, b'\xFF')
        n = len(u) // 26
        out = b''
        for i in range(n, 0, -1):
            part = u[(i - 1) * 26:i * 26]
            e = bytearray(32)
            e[0] = i | (0x40 if i == n else 0)
            e[1:11] = part[0:10]
            e[11] = 0x0F
            e[14:26] = part[10:22]
            e[28:32] = part[22:26]
            out += bytes(e)
        return out

    def put(cluster, data):
        at = (first + cluster - 2) * 512
        v[at:at + len(data)] = data
    prog = b'def main():\n    print("imported and built")\n    return 0\n'
    tool = ('# a tool\n' + 'x = 1\n' * 200).encode()
    note = b'not a program\n'
    root = (1 + 2 * fat_sectors) * 512
    ball = open(os.path.join(ROOT, 'pictures', 'orb.png'), 'rb').read()
    stripe = make_png()
    nb, ns = (len(ball) + 511) // 512, (len(stripe) + 511) // 512
    v[root:root + 32 * 8] = (short(b'SOURCES    ', 0x08, 0, 0) + short(b'DOCS       ', 0x10, 2, 0)
                              + long('my_program.py', b'MY_PRO~1PY ') + short(b'MY_PRO~1PY ', 0x20, 3, len(prog))
                              + short(b'NOTE    TXT', 0x20, 4, len(note)) + short(b'BALL    PNG', 0x20, 20, len(ball))
                              + short(b'STRIPE  PNG', 0x20, 20 + nb, len(stripe)))
    put(20, ball)
    put(20 + nb, stripe)
    chain(list(range(20, 20 + nb)))
    chain(list(range(20 + nb, 20 + nb + ns)))
    put(2, short(b'.          ', 0x10, 2, 0) + short(b'..         ', 0x10, 0, 0) + short(b'TOOL    PY ', 0x20, 6, len(tool)))
    put(3, prog)
    put(4, note)
    put(6, tool[:512])
    put(9, tool[512:1024])                      # the file's clusters do not follow one another
    put(7, tool[1024:])
    chain([2]); chain([3]); chain([4]); chain([6, 9, 7])
    v[512:512 + len(fat)] = fat
    v[512 + len(fat):512 + 2 * len(fat)] = fat
    disk = bytearray(2048 * 512) + v
    disk[0x1BE:0x1CE] = bytes([0, 0, 0, 0, 0x06, 0, 0, 0]) + struct.pack('<II', 2048, total)
    disk[510:512] = bytes([0x55, 0xAA])
    return bytes(disk), {'prog': prog, 'tool': tool, 'note': note, 'ball': ball, 'stripe': stripe}


def make_png(w=41, h=23):
    """a PNG without alpha whose rows pass through all five filters, packed lightly (other blocks than orb.png)"""
    import zlib
    rows = [bytes((x * 7 + y * 3 + c * 50 + (x * y) % 11) & 255 for x in range(w) for c in range(3)) for y in range(h)]
    raw = b''
    for y, row in enumerate(rows):
        f = y % 5
        prev = rows[y - 1] if y else bytes(w * 3)
        line = bytearray()
        for i, v in enumerate(row):
            a = row[i - 3] if i >= 3 else 0
            b = prev[i]
            c = prev[i - 3] if i >= 3 else 0
            p = a + b - c
            pa, pb, pc = abs(p - a), abs(p - b), abs(p - c)
            pred = [0, a, b, (a + b) // 2, a if pa <= pb and pa <= pc else (b if pb <= pc else c)][f]
            line.append((v - pred) & 255)
        raw += bytes([f]) + bytes(line)

    def chunk(kind, body):
        return struct.pack('>I', len(body)) + kind + body + struct.pack('>I', zlib.crc32(kind + body))
    half = len(raw) // 2
    packer = zlib.compressobj(1)
    packed = packer.compress(raw[:half]) + packer.flush(zlib.Z_FULL_FLUSH) + packer.compress(raw[half:]) + packer.flush()
    return (b'\x89PNG\r\n\x1a\n' + chunk(b'IHDR', struct.pack('>IIBBBBB', w, h, 8, 2, 0, 0, 0))
            + chunk(b'IDAT', packed[:100]) + chunk(b'IDAT', packed[100:]) + chunk(b'IEND', b''))


def picture_of(png):
    """what the system's picture of that PNG must be"""
    sys.path.insert(0, os.path.join(ROOT, 'tools', 'qemu'))
    import sheet
    path = os.path.join(HERE, 'one.png')
    open(path, 'wb').write(png)
    w, h, bpp, rows = sheet.read(path)
    os.remove(path)
    clear = bpp == 4 and any(row[x * 4 + 3] != 255 for row in rows for x in range(w))
    out = struct.pack('<II', w, h)
    for row in rows:
        for x in range(w):
            out += bytes([row[x * bpp + 2], row[x * bpp + 1], row[x * bpp], row[x * bpp + 3] if clear else 0])
    return out


class Machine:
    """what the kernel hands the object: the sectors of a volume, a file being put together, where we stand"""

    def __init__(self, image, start=0):
        self.image, self.start = image, start
        self.buf = bytes(4096)
        self.out = None
        self.saved = {}
        self.cwd = ''
        self.lines = []
        self.mem = []                           # pieces of memory: [where it begins, its bytes]

    def say(self, words):
        self.lines = []
        m = self

        def hw(what, a, b, c):
            if what == 12:
                return ord(words[a]) if a < len(words) else 0
            if what == 13:
                at = (m.start + a) * 512
                if at + b * 512 > len(m.image):
                    return -1
                m.buf = m.image[at:at + b * 512].ljust(4096, b'\0')
                return 1
            if what == 14:
                return m.buf[a]
            if what == 15:
                m.out = bytearray()
                m.cap = a
                return 1
            if what == 16:
                m.out += m.buf[:a]
                return 1
            if what == 17:
                m.out += bytes(a)
                return 1
            if what == 19:
                m.out.append(a)
                return 1
            if what == 20:
                return ord(m.cwd[a]) if a < len(m.cwd) else 0
            if what == 24:
                m.start = a
                return 0
            if what == 5 or what == 6:
                for base, piece in m.mem:
                    if base <= a < base + len(piece):
                        if what == 5:
                            return piece[a - base]
                        piece[a - base] = c
                        return 0
                raise AssertionError('memory touched outside what was handed out: %x' % a)
            if what == 23:
                m.mem.append([0x1000000 * (len(m.mem) + 1), bytearray(a)])
                return m.mem[-1][0]
            if what == 25:
                m.mem.append([0x1000000 * (len(m.mem) + 1), m.out])
                m.out = None
                return m.mem[-1][0]
            return 0

        def hw_text(what, text):
            if what == 21:
                m.cwd = text
                return 0
            if what == 18:
                name, meta = text.split('|', 1)
                assert len(m.out) == m.cap, (len(m.out), m.cap)
                m.saved[name] = (bytes(m.out), meta)
                return 0
            return -1
        g = {'hw': hw, 'hw_text': hw_text, 'log': lambda s: None, 'meta_of': lambda name, key: '',
             'print': lambda *a, end='\n': m.lines.append(' '.join(str(x) for x in a))}
        exec(compile(open(os.path.join(ROOT, 'apps', 'Lolz.asmo'), encoding='utf-8').read(), 'Lolz.asmo', 'exec'), g)
        g['main']()
        return m.lines


def main():
    img, files = make_ntfs()
    disk = bytearray(2048 * 512) + img                  # as a partition of a disk, the way QEMU is handed it
    disk[0x1BE:0x1CE] = bytes([0, 0, 0, 0, 0x07, 0, 0, 0]) + struct.pack('<II', 2048, len(img) // 512)
    disk[510:512] = b'\x55\xAA'
    open(os.path.join(HERE, 'ntfs.img'), 'wb').write(disk)
    m = Machine(bytes(disk), 2048)
    bad = 0
    print('---- ntfs')

    def check(words, want, saved=None):
        nonlocal bad, m
        got = m.say(words)
        ok = all(any(w in line for line in got) for w in want)
        if saved:
            name, data = saved
            ok = ok and name in m.saved and m.saved[name][0] == data
        print('%-40s %s' % ('files ' + words, 'ok' if ok else 'WRONG'))
        if not ok:
            bad += 1
            print('    wanted: %s\n    said:   %s' % (want, got))
    check('', ['[folder]      DOCS', '16  hello.txt', str(len(files['big'])) + '  big.bin', '.txt'])
    check('', ['1  [folder]      DOCS'])
    check('get hello.txt', ["object 'hello' (type:text), 16 bytes"], ('hello', files['hello']))
    check('get BIG.BIN', ["object 'big' (type:data)"], ('big', files['big']))
    check('get #4', ['(type:text)'], ('file', files['cyr']))
    check('cd docs', ['In /DOCS now.'])
    check('', ['the folder /DOCS:', '1800  notes.txt', 'A long file name with spaces.dat'])
    check('get notes.txt', ["object 'notes' (type:text), 1800 bytes"], ('notes', files['notes']))
    check('get a long file name with spaces.dat', ["object 'a_long_file_nam'"], ('a_long_file_nam', files['long']))
    check('get nothing.txt', ['no such name'])
    check('cd notes.txt', ['that is a file'])
    check('cd ..', ['In / now.'])
    check('get DOCS', ['that is a folder'])
    check('', ['hello.txt'])
    for line in m.say('') and m.lines:
        assert 'NOTES~1' not in line and '$MFT' not in line, line
    for kind, make, word in (('exfat', make_exfat, 'exFAT'), ('ext', make_ext, 'ext')):
        img, files = make()
        open(os.path.join(HERE, kind + '.img'), 'wb').write(img)
        m = Machine(img, 0)
        print('---- ' + kind)
        check('', ['volume', word, 'hello.txt', str(len(files['big'])) + '  big.bin', '.txt'])
        check('', ['1  [folder]'])
        check('get hello.txt', ["object 'hello' (type:text)"], ('hello', files['hello']))
        check('get big.bin', ["object 'big' (type:data), " + str(len(files['big']))], ('big', files['big']))
        check('cd docs', ['now.'])
        check('get notes.txt', ["object 'notes' (type:text), 1800 bytes"], ('notes', files['notes']))
        check('cd ..', ['In / now.'])
        m.saved = {}
        if kind == 'ext':
            check('get old.bin', ["object 'old' (type:data), " + str(len(files['old']))], ('old', files['old']))
        check('get *', ['file(s) of this folder brought in.'], ('hello', files['hello']))
        assert m.saved['file'][0] == files['cyr'] and m.saved['big'][0] == files['big'], 'get * did not bring everything'
    img, files = make_fat()
    open(os.path.join(HERE, 'fat_sources.img'), 'wb').write(img)
    print('---- import (a stick with a table of partitions and a FAT16 volume)')
    m = Machine(img, 0)
    check('import my_program.py', ["Imported as the object 'my_program' (type:script", '`build my_program`'], ('my_program', files['prog']))
    assert 'type:script' in m.saved['my_program'][1]
    m = Machine(img, 0)
    check('import docs/tool.py', ["Imported as the object 'tool' (type:script, " + str(len(files['tool'])) + ' bytes)'], ('tool', files['tool']))
    m = Machine(img, 0)
    check('import note.txt', ["object 'note' (type:text)"], ('note', files['note']))
    m = Machine(img, 0)
    check('import nothing.py', ["no 'nothing.py' in /"])
    m = Machine(img, 0)
    check('import ball.png', ["Imported as the picture 'ball', 96x96 dots, see-through"], ('ball', picture_of(files['ball'])))
    assert 'type:image' in m.saved['ball'][1] and 'alpha:yes' in m.saved['ball'][1]
    m = Machine(img, 0)
    check('import stripe.png', ["Imported as the picture 'stripe', 41x23 dots."], ('stripe', picture_of(files['stripe'])))
    assert 'alpha' not in m.saved['stripe'][1]
    m = Machine(img, 2048)                           # the same volume as `files` is handed it: the partition itself
    check('', ['the FAT volume', '[folder]      docs', 'my_program.py', 'note.txt'])
    check('cd docs', ['In /docs now.'])
    check('get tool.py', ["object 'tool' (type:text)"], ('tool', files['tool']))
    print('%d wrong' % bad)
    return 1 if bad else 0


if __name__ == '__main__':
    sys.exit(main())
