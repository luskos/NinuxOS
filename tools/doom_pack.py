#!/usr/bin/env python3
# doom_pack.py - one map of Doom cut out of its data file, as a small data file of the same form (T99).
#
#   python tools/doom_pack.py [doom1.wad] [E1M1] [out.wad]
#
# The data file of Doom (a WAD: a head, lumps of data, and a directory of them at the end) is 4 MB;
# the first piece of the port needs one map of it. This writes a WAD that holds only that map's
# lumps - THINGS, LINEDEFS, SIDEDEFS, VERTEXES, SEGS, SSECTORS, NODES, SECTORS, as they are - and
# one lump of our own, NXCOLORS: for every wall texture and every flat the map names, the colour
# it has on average (12 bytes each: the name, red, green, blue, 0). Until walls are drawn with
# their textures they are drawn in that colour. The build puts the result into the cabinet as the
# object `doom_e1m1` (tools/build_disk.py), if assets/doom/doom1.wad is there.
# The data file is id Software's shareware episode, which may be passed on unchanged; the code of
# the game was given out under the GPL. Nothing of either is changed here: lumps are copied.

import struct
import sys

MAP_LUMPS = ['THINGS', 'LINEDEFS', 'SIDEDEFS', 'VERTEXES', 'SEGS', 'SSECTORS', 'NODES', 'SECTORS']


def name8(b):
    return b.split(b'\0')[0].decode('latin-1').upper()


def directory(wad):
    kind, count, at = struct.unpack_from('<4sII', wad, 0)
    if kind not in (b'IWAD', b'PWAD'):
        raise SystemExit('doom_pack: not a WAD')
    return [(name8(wad[at + i * 16 + 8:at + i * 16 + 16]),) + struct.unpack_from('<II', wad, at + i * 16) for i in range(count)]


def lump(wad, lumps, name):
    for n, at, size in reversed(lumps):
        if n == name:
            return wad[at:at + size]
    return None


def patch_dots(data):
    """the dots of a picture of Doom (columns of posts), as numbers of the palette"""
    w = struct.unpack_from('<H', data, 0)[0]
    dots = []
    for x in range(w):
        at = struct.unpack_from('<I', data, 8 + x * 4)[0]
        while data[at] != 0xFF:
            n = data[at + 1]
            dots += data[at + 3:at + 3 + n]
            at += n + 4
    return dots


def average(dots, palette):
    if not dots:
        return (128, 128, 128)
    r = sum(palette[d * 3] for d in dots) // len(dots)
    g = sum(palette[d * 3 + 1] for d in dots) // len(dots)
    b = sum(palette[d * 3 + 2] for d in dots) // len(dots)
    return (r, g, b)


def pack(wad, which='E1M1'):
    lumps = directory(wad)
    start = next((i for i, l in enumerate(lumps) if l[0] == which), None)
    if start is None:
        raise SystemExit('doom_pack: no map %s in this WAD' % which)
    palette = lump(wad, lumps, 'PLAYPAL')[:768]
    out = [(which, b'')]
    for i, want in enumerate(MAP_LUMPS):
        n, at, size = lumps[start + 1 + i]
        if n != want:
            raise SystemExit('doom_pack: %s is not where it should be after %s' % (want, which))
        out.append((n, wad[at:at + size]))
    sides = dict(out)['SIDEDEFS']
    sectors = dict(out)['SECTORS']
    walls, flats = set(), set()
    for i in range(0, len(sides), 30):
        for k in (4, 12, 20):
            walls.add(name8(sides[i + k:i + k + 8]))
    for i in range(0, len(sectors), 26):
        flats.add(name8(sectors[i + 4:i + 12]))
        flats.add(name8(sectors[i + 12:i + 20]))
    walls.discard('-')
    pnames = lump(wad, lumps, 'PNAMES')
    patches = [name8(pnames[4 + i * 8:12 + i * 8]) for i in range(struct.unpack_from('<I', pnames, 0)[0])]
    textures = {}
    for tl in ('TEXTURE1', 'TEXTURE2'):
        t = lump(wad, lumps, tl)
        if t is None:
            continue
        for k in range(struct.unpack_from('<I', t, 0)[0]):
            at = struct.unpack_from('<I', t, 4 + k * 4)[0]
            textures[name8(t[at:at + 8])] = [struct.unpack_from('<H', t, at + 22 + p * 10 + 4)[0]
                                             for p in range(struct.unpack_from('<H', t, at + 20)[0])]
    colours = b''
    for name in sorted(walls):
        dots = []
        for p in textures.get(name, []):
            data = lump(wad, lumps, patches[p])
            if data:
                dots += patch_dots(data)
        colours += name.encode('latin-1').ljust(8, b'\0') + bytes(average(dots, palette)) + b'\0'
    for name in sorted(flats):
        data = lump(wad, lumps, name)
        colours += name.encode('latin-1').ljust(8, b'\0') + bytes(average(list(data[:4096]) if data else [], palette)) + b'\0'
    out.append(('NXCOLORS', colours))
    body = b''
    entries = b''
    for n, data in out:
        entries += struct.pack('<II', 12 + len(body), len(data)) + n.encode('latin-1').ljust(8, b'\0')
        body += data
    return struct.pack('<4sII', b'PWAD', len(out), 12 + len(body)) + body + entries


if __name__ == '__main__':
    src = sys.argv[1] if len(sys.argv) > 1 else 'assets/doom/doom1.wad'
    which = sys.argv[2] if len(sys.argv) > 2 else 'E1M1'
    dst = sys.argv[3] if len(sys.argv) > 3 else 'build/work/doom_%s.wad' % which.lower()
    made = pack(open(src, 'rb').read(), which)
    open(dst, 'wb').write(made)
    print('doom_pack: %s of %s -> %s, %d bytes' % (which, src, dst, len(made)))
