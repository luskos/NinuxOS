#!/usr/bin/env python3
# doom_pack.py - one map of Doom cut out of its data file, as a small data file of the same form (T99).
#
#   python tools/doom_pack.py [doom1.wad] [E1M1] [out.wad]
#
# The data file of Doom (a WAD: a head, lumps of data, and a directory of them at the end) is 4 MB;
# the first piece of the port needs one map of it. This writes a WAD that holds only that map's
# lumps - THINGS, LINEDEFS, SIDEDEFS, VERTEXES, SEGS, SSECTORS, NODES, SECTORS, as they are - and
# lumps of our own - NXTEX, the wall textures put together (v3.3.08), NXPAL, the lightings as colours - and NXCOLORS: for every wall texture and every flat the map names, the colour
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


def textures_made(wad, lumps, names, patches):
    """v3.3.08 (T99, the walls with their textures): every wall texture the map names, its patches put together as
    the game does it (r_data.c, R_GenerateComposite), column by column, a byte a dot (the number of the palette).
    NXTEX: how many (4), then per texture 16 bytes - the name (8), width (2), height (2), where its dots begin in the
    lump (4) - then the dots: column after column, each `height` bytes. What no patch covers is 0."""
    heads = []
    body = bytearray()
    for tl in ('TEXTURE1', 'TEXTURE2'):
        t = lump(wad, lumps, tl)
        if t is None:
            continue
        for k in range(struct.unpack_from('<I', t, 0)[0]):
            at = struct.unpack_from('<I', t, 4 + k * 4)[0]
            name = name8(t[at:at + 8])
            if name not in names or any(h[0] == name for h in heads):
                continue
            w, h = struct.unpack_from('<HH', t, at + 12)
            dots = bytearray(w * h)
            for p in range(struct.unpack_from('<H', t, at + 20)[0]):
                ox, oy, pn = struct.unpack_from('<hhH', t, at + 22 + p * 10)
                data = lump(wad, lumps, patches[pn])
                if not data:
                    continue
                pw = struct.unpack_from('<H', data, 0)[0]
                for x in range(pw):
                    tx = ox + x
                    if tx < 0 or tx >= w:
                        continue
                    c = struct.unpack_from('<I', data, 8 + x * 4)[0]
                    while data[c] != 0xFF:
                        top, n = data[c], data[c + 1]
                        for i in range(n):
                            ty = oy + top + i
                            if 0 <= ty < h:
                                dots[tx * h + ty] = data[c + 3 + i]
                        c += n + 4
            heads.append((name, w, h, len(body)))
            body += dots
    first = 4 + 16 * len(heads)
    out = struct.pack('<I', len(heads))
    for name, w, h, at in heads:
        out += name.encode('latin-1').ljust(8, b'\0') + struct.pack('<HHI', w, h, first + at)
    return out + bytes(body)


def flats_kept(wad, lumps, names):
    """NXFLAT (v3.3.08): every floor and ceiling the map names, 64 x 64 bytes as the game keeps them (row after row).
    How many (4), then 16 bytes each - the name (8), where its dots are in the lump (4), 0 (4) - then the dots."""
    have = []
    for name in sorted(names):
        data = lump(wad, lumps, name)
        if data is not None and len(data) >= 4096 and name != 'F_SKY1':
            have.append((name, data[:4096]))
    first = 4 + 16 * len(have)
    out = struct.pack('<I', len(have))
    for k, (name, data) in enumerate(have):
        out += name.encode('latin-1').ljust(8, b'\0') + struct.pack('<II', first + k * 4096, 0)
    return out + b''.join(d for _, d in have)


def light_tables(wad, lumps):
    """NXPAL: the game's 32 lightings (COLORMAP) as colours: 32 x 256 dots of 4 bytes, 0x00RRGGBB - the darker the
    later; a dot of a texture is drawn as table[light][its number]"""
    pal = lump(wad, lumps, 'PLAYPAL')[:768]
    cmap = lump(wad, lumps, 'COLORMAP')
    out = bytearray()
    for level in range(32):
        for i in range(256):
            j = cmap[level * 256 + i]
            out += struct.pack('<I', (pal[j * 3] << 16) | (pal[j * 3 + 1] << 8) | pal[j * 3 + 2])
    return bytes(out)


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
    out.append(('NXTEX', textures_made(wad, lumps, walls, patches)))
    out.append(('NXPAL', light_tables(wad, lumps)))
    out.append(('NXFLAT', flats_kept(wad, lumps, flats)))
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
