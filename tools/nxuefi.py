"""nxuefi.py - the disk's areas outside the cabinet: the small FAT volume the UEFI start reads, and the
Linux guest's area (its files).

v3.4.30 (R3): taken out of tools/build_disk.py as it was; build_disk imports it from here.
"""
import hashlib
import os
import struct
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.normpath(os.path.join(HERE, '..'))
WORK = os.path.join(ROOT, 'build', 'work')
from nxasm import by_own                 # noqa: E402
from nxcabinet import SECTOR, EFI_AT, EFI_SECTORS, CAB2_AT, CAB2_END, q   # noqa: E402,F401


GUEST_AT = 0xC800                       # v3.2.61: the guest's area - its files (assets/guest/guestfs.cpio.xz), in the


GUEST_END = 65536                       # free stretch behind the UEFI volume, up to the backup pool (v3.3.05: behind the
                                        # cabinet's second stretch; it lay at 0xB800 - the kernel's GuestLinux says so too)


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
