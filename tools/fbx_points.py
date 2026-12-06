# fbx_points.py - a model in a binary FBX, with its colour textures, made into a cloud of points for Photon
# (NinuxOS v3.4.83, T126: the owner's stylized hero - "a project that shows what the engine can do").
#
#   python tools/fbx_points.py MODEL.fbx TEXTURES_FOLDER OUT.pts [--skip NAME,NAME] [--step N]
#
# The meshes (Geometry) are set where their Models stand (Lcl translation, rotation XYZ, scaling, up the parents),
# every triangle sown with points STEP apart as obj_points does, each point coloured from its material's texture at
# its place (UV; the texture found in the folder by its file's name, .png / .jpg / .tga). OUT is the DATA of the
# object model_NAME as obj_points.pack makes it (row 0, a row a point, the shadow boxes) - tools/build_disk.py puts
# every assets/models/NAME.pts on the disk as it is. Needs Pillow (on the PC only).

import math
import os
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import fbx_read                      # noqa: E402
import obj_points                    # noqa: E402

from PIL import Image                # noqa: E402

STEP = obj_points.STEP      # the spacing of the points, of the model's 1024 (step: in the .fbxsrc)


def _name(n):
    return n[1][1].split(b'\x00')[0].decode('utf-8', 'replace')


def _props70(n):
    p = {}
    k = fbx_read.kid(n, 'Properties70')
    if k is None:
        return p
    for q in fbx_read.kids(k, 'P'):
        p[q[1][0].decode('utf-8', 'replace')] = q[1][4:]
    return p


def _rot(v, r):
    # rotation X, then Y, then Z (FBX's default order, degrees)
    x, y, z = v
    a = math.radians(r[0])
    y, z = y * math.cos(a) - z * math.sin(a), y * math.sin(a) + z * math.cos(a)
    a = math.radians(r[1])
    x, z = x * math.cos(a) + z * math.sin(a), -x * math.sin(a) + z * math.cos(a)
    a = math.radians(r[2])
    x, y = x * math.cos(a) - y * math.sin(a), x * math.sin(a) + y * math.cos(a)
    return (x, y, z)


def _place(models, parent, mid, v):
    while mid in models:
        p = _props70(models[mid])
        s = p.get('Lcl Scaling', (1, 1, 1))
        v = (v[0] * s[0], v[1] * s[1], v[2] * s[2])
        v = _rot(v, p.get('Lcl Rotation', (0, 0, 0)))
        v = _rot(v, p.get('PreRotation', (0, 0, 0)))
        t = p.get('Lcl Translation', (0, 0, 0))
        v = (v[0] + t[0], v[1] + t[1], v[2] + t[2])
        mid = parent.get(mid)
    return v


def _texture(folder, fname):
    stem = os.path.splitext(os.path.basename(fname.replace('\\', '/')))[0].lower()
    for f in os.listdir(folder):
        if os.path.splitext(f)[0].lower() == stem:
            return Image.open(os.path.join(folder, f)).convert('RGB')
    return None


def meshes(path, folder, skip=()):
    _, top = fbx_read.read(path)
    objs = {}
    for t in top:
        if t[0] == 'Objects':
            for k in t[2]:
                objs[k[1][0]] = k
    oo, op = [], []
    for t in top:
        if t[0] == 'Connections':
            for c in fbx_read.kids(t, 'C'):
                kind = c[1][0]
                if kind == b'OO':
                    oo.append((c[1][1], c[1][2]))
                elif kind == b'OP':
                    op.append((c[1][1], c[1][2], c[1][3]))
    models = {i: n for i, n in objs.items() if n[0] == 'Model'}
    parent = {a: b for a, b in oo if a in models and b in models}
    out = []
    for gid, g in objs.items():
        if g[0] != 'Geometry':
            continue
        mid = next((b for a, b in oo if a == gid and b in models), None)
        if mid is None or any(s and s.lower() in _name(models[mid]).lower() for s in skip):
            continue
        mats = [a for a, b in oo if b == mid and a in objs and objs[a][0] == 'Material']
        tex = None
        for m in mats[:1]:
            for a, b, what in op:
                if b == m and a in objs and objs[a][0] == 'Texture' and b'Diffuse' in what:
                    fn = fbx_read.kid(objs[a], 'RelativeFilename') or fbx_read.kid(objs[a], 'FileName')
                    tex = _texture(folder, fn[1][0].decode('utf-8', 'replace'))
        vs = fbx_read.kid(g, 'Vertices')[1][0]
        V = [_place(models, parent, mid, (vs[i], vs[i + 1], vs[i + 2])) for i in range(0, len(vs), 3)]
        pvi = fbx_read.kid(g, 'PolygonVertexIndex')[1][0]
        uvl = fbx_read.kid(g, 'LayerElementUV')
        uv, uvi, bypv = None, None, True
        if uvl is not None:
            uv = fbx_read.kid(uvl, 'UV')[1][0]
            ix = fbx_read.kid(uvl, 'UVIndex')
            uvi = ix[1][0] if ix is not None else None
            bypv = fbx_read.kid(uvl, 'MappingInformationType')[1][0] == b'ByPolygonVertex'
        polys, cur = [], []
        for k, i in enumerate(pvi):
            last = i < 0
            vi = ~i if last else i
            j = (uvi[k] if uvi is not None else k) if bypv else (uvi[vi] if uvi is not None else vi)
            cur.append((vi, (uv[2 * j], uv[2 * j + 1]) if uv is not None and 2 * j + 1 < len(uv) else (0.5, 0.5)))
            if last:
                polys.append(cur)
                cur = []
        out.append((_name(models[mid]), V, polys, tex))
    return out


def _colour(tex, u, v):
    if tex is None:
        return -1
    w, h = tex.size
    x = int((u % 1.0) * (w - 1))
    y = int((1.0 - (v % 1.0)) * (h - 1))
    r, g, b = tex.getpixel((x, y))
    return (r << 16) | (g << 8) | b


def points(ms, step=STEP):
    allv = [v for _, V, _, _ in ms for v in V]
    lo = [min(v[i] for v in allv) for i in range(3)]
    hi = [max(v[i] for v in allv) for i in range(3)]
    mid = [(lo[i] + hi[i]) / 2 for i in range(3)]
    half = max(hi[i] - lo[i] for i in range(3)) / 2 or 1.0
    s = 512.0 / half
    out, seen = [], set()
    for _, V, polys, tex in ms:
        P = [tuple((v[i] - mid[i]) * s for i in range(3)) for v in V]
        for poly in polys:
            for t in range(1, len(poly) - 1):
                (ia, ua), (ib, ub), (ic, uc) = poly[0], poly[t], poly[t + 1]
                a, b, c = P[ia], P[ib], P[ic]
                e1 = [b[i] - a[i] for i in range(3)]
                e2 = [c[i] - a[i] for i in range(3)]
                n = [e1[1] * e2[2] - e1[2] * e2[1], e1[2] * e2[0] - e1[0] * e2[2], e1[0] * e2[1] - e1[1] * e2[0]]
                ln = math.sqrt(sum(x * x for x in n))
                if ln == 0:
                    continue
                n = [int(round(x / ln * 1024)) for x in n]
                nu = max(1, int(math.ceil(math.sqrt(sum(x * x for x in e1)) / step)))
                nv = max(1, int(math.ceil(math.sqrt(sum(x * x for x in e2)) / step)))
                for iu in range(nu + 1):
                    for iv in range(nv + 1):
                        if iu * nv + iv * nu > nu * nv:
                            continue
                        fu, fv = iu / nu, iv / nv
                        p = [int(round(a[i] + e1[i] * fu + e2[i] * fv)) for i in range(3)]
                        key = (p[0] * 2 // step, p[1] * 2 // step, p[2] * 2 // step, n[0] // 256, n[1] // 256, n[2] // 256)
                        if key in seen:
                            continue
                        seen.add(key)
                        u = ua[0] + (ub[0] - ua[0]) * fu + (uc[0] - ua[0]) * fv
                        v = ua[1] + (ub[1] - ua[1]) * fu + (uc[1] - ua[1]) * fv
                        out.append(p + [_colour(tex, u, v)] + n)
    if len(out) > obj_points.MAX:
        k = (len(out) + obj_points.MAX - 1) // obj_points.MAX
        out = out[::k]
    return out


def pack(path, folder, skip=(), step=STEP):
    pts = points(meshes(path, folder, skip), step)
    bx = obj_points.boxes(pts)
    data = bytearray(struct.pack('<QQ', 8, len(pts) + 1 + len(bx)))
    data += struct.pack('<8i', len(pts), 2, len(bx), 0, 0, 0, 0, 0)
    for p in pts:
        data += struct.pack('<8i', p[0], p[1], p[2], p[3], p[4], p[5], p[6], 0)
    for b in bx:
        data += struct.pack('<8i', b[0], b[1], b[2], b[3], b[4], b[5], 0, 0)
    return bytes(data), len(pts), len(bx)


if __name__ == '__main__':
    a = sys.argv[1:]
    skip = ()
    step = STEP
    if '--step' in a:
        k = a.index('--step')
        step = int(a[k + 1])
        a = a[:k] + a[k + 2:]
    if '--skip' in a:
        k = a.index('--skip')
        skip = tuple(a[k + 1].split(','))
        a = a[:k] + a[k + 2:]
    d, n, nb = pack(a[0], a[1], skip, step)
    open(a[2], 'wb').write(d)
    print('%s: %d points, %d shadow boxes, %d bytes' % (os.path.basename(a[2]), n, nb, len(d)))
