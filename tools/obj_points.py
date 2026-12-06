# obj_points.py - a model (.obj, Wavefront: v, f, usemtl, mtllib with Kd) made into a cloud of points for Photon
# (NinuxOS v3.4.71, T126; docs/ENGINE_IDEAS.md, point 1: "the road from a real model to a cloud of points").
#
# tools/build_disk.py puts every assets/models/NAME.obj on the disk as the object model_NAME (type:data,
# kind:points, in the drawer visuals). Its DATA is a picture as Engine's own (8 wide; a wide and a tall of 8 bytes,
# then the dots of 4 bytes, signed), so that Engine reads it where data_take copied it:
#   row 0:  how many points, 2 (the form), how many shadow boxes, 0 ...
#   a row a point:  x, y, z, colour (0xRRGGBB; -1: the object's own), nx, ny, nz (1024 = 1), 0
#   then a row a shadow box (v3.4.72):  middle x, y, z, half sizes x, y, z, 0, 0 - the model made of a few boxes
#   (the cells its points touch, filled from bottom to top, joined into boxes; 24 at most): what Photon tries the
#   sun's rays against, so that the model throws a shadow (not on itself: Photon knows whose a photon is)
# The model is set in the middle of its box and made so big that its longest half is 512: Engine scales 512 to the
# object's half sizes. Every triangle is sown with points STEP apart (a grid over its two edges); two points of one
# side nearer than half a step are kept once. Its normal is the face's (the faces' turn says outward).

import math
import struct
import os
import sys

STEP = 16                   # the spacing of the points, of the model's 1024
MAX = 40000                 # points at most


def _mtl(path):
    kd, name = {}, None
    if not os.path.exists(path):
        return kd
    for line in open(path, encoding='utf-8', errors='replace'):
        w = line.split()
        if len(w) >= 2 and w[0] == 'newmtl':
            name = w[1]
        elif len(w) >= 4 and w[0] == 'Kd' and name is not None:
            c = [max(0, min(255, int(round(float(x) * 255)))) for x in w[1:4]]
            kd[name] = (c[0] << 16) | (c[1] << 8) | c[2]
    return kd


def read(path):
    """the .obj -> (vertices, faces [(colour, [indices])])"""
    V, F, kd, col = [], [], {}, -1
    for line in open(path, encoding='utf-8', errors='replace'):
        w = line.split()
        if not w:
            continue
        if w[0] == 'v' and len(w) >= 4:
            V.append(tuple(float(x) for x in w[1:4]))
        elif w[0] == 'mtllib' and len(w) >= 2:
            kd.update(_mtl(os.path.join(os.path.dirname(path), w[1])))
        elif w[0] == 'usemtl' and len(w) >= 2:
            col = kd.get(w[1], -1)
        elif w[0] == 'f' and len(w) >= 4:
            ids = []
            for x in w[1:]:
                i = int(x.split('/')[0])
                ids.append(i - 1 if i > 0 else len(V) + i)
            F.append((col, ids))
    return V, F


def points(V, F):
    if not V:
        return []
    lo = [min(v[i] for v in V) for i in range(3)]
    hi = [max(v[i] for v in V) for i in range(3)]
    mid = [(lo[i] + hi[i]) / 2 for i in range(3)]
    half = max(hi[i] - lo[i] for i in range(3)) / 2 or 1.0
    s = 512.0 / half
    P = [tuple((v[i] - mid[i]) * s for i in range(3)) for v in V]
    out, seen = [], set()
    for col, ids in F:
        for t in range(1, len(ids) - 1):            # a fan of triangles
            a, b, c = P[ids[0]], P[ids[t]], P[ids[t + 1]]
            e1 = [b[i] - a[i] for i in range(3)]
            e2 = [c[i] - a[i] for i in range(3)]
            n = [e1[1] * e2[2] - e1[2] * e2[1], e1[2] * e2[0] - e1[0] * e2[2], e1[0] * e2[1] - e1[1] * e2[0]]
            ln = math.sqrt(sum(x * x for x in n))
            if ln == 0:
                continue
            n = [int(round(x / ln * 1024)) for x in n]
            nu = max(1, int(math.ceil(math.sqrt(sum(x * x for x in e1)) / STEP)))
            nv = max(1, int(math.ceil(math.sqrt(sum(x * x for x in e2)) / STEP)))
            for u in range(nu + 1):
                for v in range(nv + 1):
                    if u * nv + v * nu > nu * nv:
                        continue
                    p = [int(round(a[i] + e1[i] * u / nu + e2[i] * v / nv)) for i in range(3)]
                    key = (p[0] * 2 // STEP, p[1] * 2 // STEP, p[2] * 2 // STEP, n[0] // 256, n[1] // 256, n[2] // 256)
                    if key in seen:
                        continue
                    seen.add(key)
                    out.append(p + [col] + n)
    if len(out) > MAX:                              # too many: every k-th kept
        k = (len(out) + MAX - 1) // MAX
        out = out[::k]
    return out


def boxes(pts, most=24):
    """the model as a few boxes: (middle x, y, z, half x, y, z) of the 1024"""
    cell = 128
    while True:
        n = 1024 // cell
        full = set()
        for p in pts:
            full.add(tuple(min(n - 1, max(0, (p[i] + 512) // cell)) for i in range(3)))
        cols = {}
        for x, y, z in full:                        # a column filled from its lowest cell to its highest
            lo, hi = cols.get((x, z), (y, y))
            cols[(x, z)] = (min(lo, y), max(hi, y))
        full = set((x, y, z) for (x, z), (lo, hi) in cols.items() for y in range(lo, hi + 1))
        out = []
        while full:                                 # greedy: a cell grown along x, then z, then y
            x0, y0, z0 = min(full)
            x1 = x0
            while (x1 + 1, y0, z0) in full:
                x1 += 1
            z1 = z0
            while all((x, y0, z1 + 1) in full for x in range(x0, x1 + 1)):
                z1 += 1
            y1 = y0
            while all((x, y1 + 1, z) in full for x in range(x0, x1 + 1) for z in range(z0, z1 + 1)):
                y1 += 1
            for x in range(x0, x1 + 1):
                for y in range(y0, y1 + 1):
                    for z in range(z0, z1 + 1):
                        full.discard((x, y, z))
            a = [x0, y0, z0]
            b = [x1, y1, z1]
            out.append([(a[i] + b[i] + 1) * cell // 2 - 512 for i in range(3)] + [(b[i] - a[i] + 1) * cell // 2 for i in range(3)])
        if len(out) <= most or cell >= 512:
            return out[:most]
        cell *= 2


def pack(path):
    """the .obj at path -> the DATA of its object"""
    V, F = read(path)
    pts = points(V, F)
    bx = boxes(pts)
    data = bytearray(struct.pack('<QQ', 8, len(pts) + 1 + len(bx)))
    data += struct.pack('<8i', len(pts), 2, len(bx), 0, 0, 0, 0, 0)
    for p in pts:
        data += struct.pack('<8i', p[0], p[1], p[2], p[3], p[4], p[5], p[6], 0)
    for b in bx:
        data += struct.pack('<8i', b[0], b[1], b[2], b[3], b[4], b[5], 0, 0)
    return bytes(data), len(pts)


if __name__ == '__main__':
    for a in sys.argv[1:]:
        d, n = pack(a)
        print('%s: %d points, %d shadow boxes, %d bytes' % (os.path.basename(a), n, struct.unpack_from('<i', d, 24)[0], len(d)))
