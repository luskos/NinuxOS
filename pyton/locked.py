# locked.py - what is locked with a passphrase, opened: the key from the passphrase, the stream that hides the
# bytes, the sum that proves them (NinuxOS v3.1.96).
#
# The owner (13 October 2026): "an application in which I log in as the administrator and look at the source
# from the container ... everything must be closed with the administrator's passphrase, the source most of all."
#
# The source container of the stick (tools/source_container.py, 'NINUXSRC3') is locked by these three things,
# and they are the same here and on the PC that makes it (the tool reckons them with the PC's own SHA-256 and
# checks itself against this file):
#   the key      PBKDF2 with HMAC-SHA-256: the passphrase, 16 bytes of salt, so many rounds -> 32 bytes
#   the stream   for the thing number F, its block B (32 bytes each): SHA-256( key | F | B ), numbers as 4 bytes,
#                the big end first. A byte of the thing is hidden by the byte of the stream at its place - so
#                any part of a thing can be opened without the parts before it.
#   the sum      SHA-256 of the thing as it was before it was hidden
# Bytes are lists of numbers 0 .. 255.
#
#   L = lk_new()
#   key = lk_key(L, "the passphrase", salt, rounds)         -> 32 bytes
#   lk_check(L, key)                                        -> 16 bytes: the header keeps them, to tell a wrong passphrase
#   plain = lk_open(L, key, thing, at, data)                data lies `at` bytes into the thing; `at` is a multiple of 32
#   s = lk_sum_new(L); lk_sum_add(L, s, data); lk_sum_end(L, s)   -> 32 bytes, however long the thing is
#   lk_hex(bytes)
#
# The file is plain PyTon and plain Python: pyton/test.py runs examples/locked_example.py by both.

def lk_new():
    return {"k": [0x428a2f98, 0x71374491, 0xb5c0fbcf, 0xe9b5dba5, 0x3956c25b, 0x59f111f1, 0x923f82a4, 0xab1c5ed5,
                  0xd807aa98, 0x12835b01, 0x243185be, 0x550c7dc3, 0x72be5d74, 0x80deb1fe, 0x9bdc06a7, 0xc19bf174,
                  0xe49b69c1, 0xefbe4786, 0x0fc19dc6, 0x240ca1cc, 0x2de92c6f, 0x4a7484aa, 0x5cb0a9dc, 0x76f988da,
                  0x983e5152, 0xa831c66d, 0xb00327c8, 0xbf597fc7, 0xc6e00bf3, 0xd5a79147, 0x06ca6351, 0x14292967,
                  0x27b70a85, 0x2e1b2138, 0x4d2c6dfc, 0x53380d13, 0x650a7354, 0x766a0abb, 0x81c2c92e, 0x92722c85,
                  0xa2bfe8a1, 0xa81a664b, 0xc24b8b70, 0xc76c51a3, 0xd192e819, 0xd6990624, 0xf40e3585, 0x106aa070,
                  0x19a4c116, 0x1e376c08, 0x2748774c, 0x34b0bcb5, 0x391c0cb3, 0x4ed8aa4a, 0x5b9cca4f, 0x682e6ff3,
                  0x748f82ee, 0x78a5636f, 0x84c87814, 0x8cc70208, 0x90befffa, 0xa4506ceb, 0xbef9a3f7, 0xc67178f2],
            "iv": [0x6a09e667, 0xbb67ae85, 0x3c6ef372, 0xa54ff53a, 0x510e527f, 0x9b05688c, 0x1f83d9ab, 0x5be0cd19]}


def _lk_block(L, h, w16):
    # one block of 16 words into the eight words h -> the new eight words
    k = L["k"]
    w = []
    i = 0
    while i < 16:
        w.append(w16[i])
        i = i + 1
    while i < 64:
        a = w[i - 15]
        b = w[i - 2]
        s0 = (((a >> 7) | (a << 25)) ^ ((a >> 18) | (a << 14)) ^ (a >> 3)) & 0xFFFFFFFF
        s1 = (((b >> 17) | (b << 15)) ^ ((b >> 19) | (b << 13)) ^ (b >> 10)) & 0xFFFFFFFF
        w.append((w[i - 16] + s0 + w[i - 7] + s1) & 0xFFFFFFFF)
        i = i + 1
    a = h[0]
    b = h[1]
    c = h[2]
    d = h[3]
    e = h[4]
    f = h[5]
    g = h[6]
    hh = h[7]
    i = 0
    while i < 64:
        s1 = (((e >> 6) | (e << 26)) ^ ((e >> 11) | (e << 21)) ^ ((e >> 25) | (e << 7))) & 0xFFFFFFFF
        ch = (e & f) ^ ((e ^ 0xFFFFFFFF) & g)
        t1 = (hh + s1 + ch + k[i] + w[i]) & 0xFFFFFFFF
        s0 = (((a >> 2) | (a << 30)) ^ ((a >> 13) | (a << 19)) ^ ((a >> 22) | (a << 10))) & 0xFFFFFFFF
        t2 = (s0 + ((a & b) ^ (a & c) ^ (b & c))) & 0xFFFFFFFF
        hh = g
        g = f
        f = e
        e = (d + t1) & 0xFFFFFFFF
        d = c
        c = b
        b = a
        a = (t1 + t2) & 0xFFFFFFFF
        i = i + 1
    return [(h[0] + a) & 0xFFFFFFFF, (h[1] + b) & 0xFFFFFFFF, (h[2] + c) & 0xFFFFFFFF, (h[3] + d) & 0xFFFFFFFF,
            (h[4] + e) & 0xFFFFFFFF, (h[5] + f) & 0xFFFFFFFF, (h[6] + g) & 0xFFFFFFFF, (h[7] + hh) & 0xFFFFFFFF]


def _lk_words(data, at, n):
    # n words from the bytes data[at ...], the big end first
    out = []
    i = 0
    while i < n:
        j = at + i * 4
        out.append((data[j] << 24) | (data[j + 1] << 16) | (data[j + 2] << 8) | data[j + 3])
        i = i + 1
    return out


def _lk_bytes(words):
    out = []
    for v in words:
        out.append((v >> 24) & 255)
        out.append((v >> 16) & 255)
        out.append((v >> 8) & 255)
        out.append(v & 255)
    return out


def lk_sum_new(L):
    return {"h": L["iv"], "rest": [], "n": 0}


def lk_sum_add(L, s, data):
    rest = s["rest"]
    for v in data:
        rest.append(v)
    s["n"] = s["n"] + len(data)
    at = 0
    h = s["h"]
    while len(rest) - at >= 64:
        h = _lk_block(L, h, _lk_words(rest, at, 16))
        at = at + 64
    s["h"] = h
    s["rest"] = rest[at:]
    return s


def lk_sum_end(L, s):
    rest = s["rest"]
    bits = s["n"] * 8
    rest.append(128)
    while len(rest) % 64 != 56:
        rest.append(0)
    i = 7
    while i >= 0:
        rest.append((bits >> (i * 8)) & 255)
        i = i - 1
    h = s["h"]
    at = 0
    while at < len(rest):
        h = _lk_block(L, h, _lk_words(rest, at, 16))
        at = at + 64
    return _lk_bytes(h)


def lk_sum(L, data):
    return lk_sum_end(L, lk_sum_add(L, lk_sum_new(L), data))


def lk_hex(data):
    digits = "0123456789abcdef"
    out = ""
    for v in data:
        out = out + digits[(v >> 4) & 15] + digits[v & 15]
    return out


def lk_key(L, passphrase, salt, rounds):
    # PBKDF2-HMAC-SHA-256, one block of 32 bytes out; salt: 16 bytes
    p = []
    for ch in passphrase:
        p.append(ord(ch) & 255)
    if len(p) > 64:
        p = lk_sum(L, p)
    while len(p) < 64:
        p.append(0)
    a = []
    b = []
    for v in p:
        a.append(v ^ 0x36)
        b.append(v ^ 0x5C)
    inner = _lk_block(L, L["iv"], _lk_words(a, 0, 16))
    outer = _lk_block(L, L["iv"], _lk_words(b, 0, 16))
    w = _lk_words(salt, 0, 4)
    w.append(1)
    w.append(0x80000000)
    while len(w) < 15:
        w.append(0)
    w.append(672)                       # 64 + 16 + 4 bytes
    u = _lk_block(L, inner, w)
    tail = [0x80000000, 0, 0, 0, 0, 0, 0, 768]      # after 32 bytes that follow a block of 64
    u = _lk_block(L, outer, u + tail)
    t = u
    n = 1
    while n < rounds:
        u = _lk_block(L, outer, _lk_block(L, inner, u + tail) + tail)
        t = [t[0] ^ u[0], t[1] ^ u[1], t[2] ^ u[2], t[3] ^ u[3], t[4] ^ u[4], t[5] ^ u[5], t[6] ^ u[6], t[7] ^ u[7]]
        n = n + 1
    return _lk_bytes(t)


def lk_check(L, key):
    return lk_sum(L, key + [99, 104, 101, 99, 107])[0:16]       # the key and the word "check"


def lk_open(L, key, thing, at, data):
    # the bytes `data`, which lie `at` bytes into the thing number `thing`, as they were before they were hidden
    # (and the other way: hiding is the same step)
    kw = _lk_words(key, 0, 8)
    out = []
    block = at // 32
    i = 0
    n = len(data)
    while i < n:
        s = _lk_block(L, L["iv"], kw + [thing & 0xFFFFFFFF, block & 0xFFFFFFFF, 0x80000000, 0, 0, 0, 0, 320])
        j = 0
        while j < 8 and i < n:
            v = s[j]
            out.append(data[i] ^ ((v >> 24) & 255))
            if i + 1 < n:
                out.append(data[i + 1] ^ ((v >> 16) & 255))
            if i + 2 < n:
                out.append(data[i + 2] ^ ((v >> 8) & 255))
            if i + 3 < n:
                out.append(data[i + 3] ^ (v & 255))
            i = i + 4
            j = j + 1
        block = block + 1
    return out
