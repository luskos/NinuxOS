"""nxsign.py - the Sentinel's signature (Ed25519, plain Python) and the packing of the kernel's extension.

v3.4.26 (R3): taken out of tools/build_disk.py as it was, nothing changed in it; build_disk imports it from here.
"""
import hashlib
import struct


# ---------------------------------------------------------------- Ed25519 (the Sentinel's signature)

P = 2 ** 255 - 19
ORDER = 2 ** 252 + 27742317777372353535851937790883648493
D = -121665 * pow(121666, P - 2, P) % P
ROOT_M1 = pow(2, (P - 1) // 4, P)


def _x(y):
    xx = (y * y - 1) * pow(D * y * y + 1, P - 2, P)
    x = pow(xx, (P + 3) // 8, P)
    if (x * x - xx) % P != 0:
        x = x * ROOT_M1 % P
    if (x * x - xx) % P != 0:
        return None
    return P - x if x % 2 else x


_BY = 4 * pow(5, P - 2, P) % P
BASE = (_x(_BY), _BY, 1, _x(_BY) * _BY % P)


def _add(a, b):
    x1, y1, z1, t1 = a
    x2, y2, z2, t2 = b
    e = (y1 - x1) * (y2 - x2) % P
    f = (y1 + x1) * (y2 + x2) % P
    g = t1 * 2 * D * t2 % P
    h = z1 * 2 * z2 % P
    return ((f - e) * (h - g) % P, (h + g) * (f + e) % P, (h - g) * (h + g) % P, (f - e) * (f + e) % P)


def _mul(s, p):
    q = (0, 1, 1, 0)
    while s > 0:
        if s & 1:
            q = _add(q, p)
        p = _add(p, p)
        s >>= 1
    return q


def _encode(p):
    x, y, z, t = p
    zi = pow(z, P - 2, P)
    x, y = x * zi % P, y * zi % P
    return (y | ((x & 1) << 255)).to_bytes(32, 'little')


def _decode(s):
    y = int.from_bytes(s, 'little')
    sign = y >> 255
    y &= (1 << 255) - 1
    x = _x(y) if y < P else None
    if x is None:
        return None
    if (x & 1) != sign:
        x = P - x
    return (x, y, 1, x * y % P)


def _secret(seed):
    h = hashlib.sha512(seed).digest()
    a = int.from_bytes(h[:32], 'little')
    a &= (1 << 254) - 8
    a |= 1 << 254
    return a, h[32:]


def public_key(seed):
    return _encode(_mul(_secret(seed)[0], BASE))


def sign(seed, message):
    a, prefix = _secret(seed)
    pub = _encode(_mul(a, BASE))
    r = int.from_bytes(hashlib.sha512(prefix + message).digest(), 'little') % ORDER
    big_r = _encode(_mul(r, BASE))
    k = int.from_bytes(hashlib.sha512(big_r + pub + message).digest(), 'little') % ORDER
    return big_r + ((r + k * a) % ORDER).to_bytes(32, 'little')


def verify(pub, message, signature):
    a = _decode(pub)
    s = int.from_bytes(signature[32:], 'little')
    if a is None or s >= ORDER:
        return False
    k = int.from_bytes(hashlib.sha512(signature[:32] + pub + message).digest(), 'little') % ORDER
    minus_a = (P - a[0], a[1], 1, (P - a[0]) * a[1] % P)
    return _encode(_add(_mul(s, BASE), _mul(k, minus_a))) == signature[:32]


# ---- v3.2.42 (K1 step 2c): the extension packed on the disk ------------------------------------------------------
# The kernel's extension goes onto the disk packed, the way LZ4 packs a block (a token: how many letters as they are,
# how long a copy of what came before; the letters; where the copy is from, two bytes back; and so on). The loader
# carries it to 0x50000 as it is; ext_up (the end of the core) unpacks it to EXT_BASE. Its head: 'NXPAK1' 0 0, the
# length of all of it with the head, the length unpacked - then the packed bytes. Plain Python: nothing to install.
PACK_MARK = b'NXPAK1\0\0'


def nx_pack(data):
    n = len(data)
    out = bytearray()
    table = {}
    lit = 0                                     # where the letters not yet written begin
    i = 0

    def length(v):
        while v >= 255:
            out.append(255)
            v -= 255
        out.append(v)

    while i + 4 <= n:
        key = data[i:i + 4]
        j = table.get(key)
        table[key] = i
        if j is None or i - j > 0xFFFF:
            i += 1
            continue
        m = 4
        while i + m < n and data[j + m] == data[i + m]:
            m += 1
        nl = i - lit
        out.append((min(nl, 15) << 4) | min(m - 4, 15))
        if nl >= 15:
            length(nl - 15)
        out += data[lit:i]
        out += struct.pack('<H', i - j)
        if m - 4 >= 15:
            length(m - 4 - 15)
        for k in range(i + 1, min(i + m, n - 3)):
            table[data[k:k + 4]] = k
        i += m
        lit = i
    nl = n - lit                                # the last letters, as they are; nothing after them
    out.append(min(nl, 15) << 4)
    if nl >= 15:
        length(nl - 15)
    out += data[lit:]
    return PACK_MARK + struct.pack('<QQ', 24 + len(out), n) + bytes(out)


def nx_unpack(blob):
    """what ext_up does, in Python: the build proves with it that the packed extension comes back whole"""
    assert blob[:8] == PACK_MARK
    total, n = struct.unpack_from('<QQ', blob, 8)
    src, out = 24, bytearray()
    while True:
        t = blob[src]; src += 1
        nl = t >> 4
        if nl == 15:
            while True:
                b = blob[src]; src += 1; nl += b
                if b != 255:
                    break
        out += blob[src:src + nl]; src += nl
        if len(out) >= n:
            break
        off = blob[src] | blob[src + 1] << 8; src += 2
        m = t & 15
        if m == 15:
            while True:
                b = blob[src]; src += 1; m += b
                if b != 255:
                    break
        m += 4
        for _ in range(m):
            out.append(out[-off])
    assert src == total, (src, total)
    return bytes(out)
