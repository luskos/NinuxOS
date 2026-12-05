"""nxsuits.py - the kernel's suits (its parts that live in the cabinet): found, assembled, signed.

v3.4.42 (R3): taken out of tools/build_disk.py as it was; build_disk imports it from here.
"""
import os
import struct
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.normpath(os.path.join(HERE, '..'))
sys.path.insert(0, HERE)
from nxasm import assemble   # noqa: E402
from nxcabinet import SECTOR, meta, object_size, put, q, rebuild_object   # noqa: E402
from nxsign import sign   # noqa: E402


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
