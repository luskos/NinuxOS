# fbx_read.py - a binary FBX (Kaydara FBX Binary, 7.x) read into a tree of nodes, no outside library
# (NinuxOS v3.4.83, T126: the owner's stylized hero brought into Engine; tools/fbx_points.py makes points of it).
#
# A node: (name, [properties], [children]). A property: int, float, bytes (a string or raw), or a list (an array,
# zlib-unpacked when packed). Only what a mesh needs is read further by fbx_points.py.

import struct
import zlib

_ARR = {b'f': ('<f', 4), b'd': ('<d', 8), b'l': ('<q', 8), b'i': ('<i', 4), b'b': ('<b', 1)}


def _prop(b, o):
    t = b[o:o + 1]
    o += 1
    if t == b'Y':
        return struct.unpack_from('<h', b, o)[0], o + 2
    if t == b'C':
        return b[o] != 0, o + 1
    if t == b'I':
        return struct.unpack_from('<i', b, o)[0], o + 4
    if t == b'F':
        return struct.unpack_from('<f', b, o)[0], o + 4
    if t == b'D':
        return struct.unpack_from('<d', b, o)[0], o + 8
    if t == b'L':
        return struct.unpack_from('<q', b, o)[0], o + 8
    if t in (b'S', b'R'):
        n = struct.unpack_from('<I', b, o)[0]
        return bytes(b[o + 4:o + 4 + n]), o + 4 + n
    if t in _ARR:
        n, enc, ln = struct.unpack_from('<III', b, o)
        o += 12
        raw = bytes(b[o:o + ln])
        if enc == 1:
            raw = zlib.decompress(raw)
        f, w = _ARR[t]
        return list(struct.unpack('<%d%s' % (n, f[1]), raw[:n * w])), o + ln
    raise ValueError('fbx: a property of kind %r at %d' % (t, o - 1))


def _node(b, o, big):
    if big:
        end, np_, pl = struct.unpack_from('<QQQ', b, o)
        o += 24
    else:
        end, np_, pl = struct.unpack_from('<III', b, o)
        o += 12
    nl = b[o]
    o += 1
    if end == 0:
        return None, o
    name = bytes(b[o:o + nl]).decode('ascii', 'replace')
    o += nl
    props = []
    for _ in range(np_):
        v, o = _prop(b, o)
        props.append(v)
    kids = []
    null = 25 if big else 13
    while o < end - null or (o < end and end - o > null):
        k, o = _node(b, o, big)
        if k is None:
            break
        kids.append(k)
    return (name, props, kids), end


def read(path):
    b = open(path, 'rb').read()
    if not b.startswith(b'Kaydara FBX Binary'):
        raise ValueError('fbx: not a binary FBX')
    ver = struct.unpack_from('<I', b, 23)[0]
    big = ver >= 7500
    o, top = 27, []
    while o < len(b):
        n, o2 = _node(b, o, big)
        if n is None:
            break
        top.append(n)
        o = o2
    return ver, top


def kid(n, name):
    for k in n[2]:
        if k[0] == name:
            return k
    return None


def kids(n, name):
    return [k for k in n[2] if k[0] == name]
