"""nxmap.py - the map of the disk: its stretches and their sums.

v3.4.42 (R3): taken out of tools/build_disk.py as it was; build_disk imports it from here.
"""
import hashlib
import struct
from nxcabinet import CAB2_AT, CAB2_END, EFI_AT, SECTOR, TABLE_AT   # noqa: E402
from nxkernel import KERNEL_ROOM, KERNEL_SECTORS   # noqa: E402
from nxuefi import GUEST_AT   # noqa: E402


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
