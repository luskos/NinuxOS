# parcels.py - the protocols of NET as code: a parcel made, written, read, checked, cut in pieces (NinuxOS v3.1.79;
# T55 - T60, docs/PROTOCOLS.md).
#
# What travels between programs and between machines is a parcel: an envelope of lines "key:value" and the DATA
# as they are. This file is the envelope - the same for a message, a comment, a picture, a sound, a link, a piece
# of video: only `proto` and `kind` differ (the table of docs/PROTOCOLS.md, part 3, and the rows added here).
#
#   p = parcel_new(proto, kind, sender, to, data, time, re)     re: the id of the parcel this one answers, or ""
#   parcel_get(p, key)  parcel_data(p)
#   t = parcel_text(p)          the parcel as one text: the envelope, an empty line, the DATA
#   p = parcel_from(t)          ... and read again; a ValueError if it is no parcel
#   parcel_ok(p)                is its number still the sum of what it carries (nothing changed on the way)
#   parcel_pieces(p, size)      a parcel too big to go at once, as pieces of at most `size` letters of DATA
#   parcel_join(pieces)         ... and put together again (in any order); a ValueError if one is missing or wrong
#   the kinds, one function each:
#     msg_text  msg_seen  cmt_text  pic_image  snd_clip  link_to  video_frame  video_short  video_ad  who_hello
#   sha256_hex(text)            the sum the numbers are made of
#
# The number of a parcel (`id`) is the first 16 hex letters of the SHA-256 of its envelope lines and its DATA, as
# the document asks. Not here yet: `sig` (the kernel has Ed25519 for itself, a program has no call for it) and the
# closing of the DATA to others (part 5). How a parcel goes from one program to another on the same machine is the
# relay (pyton/parcelhere.py); between machines it is Meta Net's part.

def _pc_rot(x, n):
    return ((x >> n) | (x << (32 - n))) & 0xFFFFFFFF


def _pc_k():
    return [0x428a2f98, 0x71374491, 0xb5c0fbcf, 0xe9b5dba5, 0x3956c25b, 0x59f111f1, 0x923f82a4, 0xab1c5ed5,
            0xd807aa98, 0x12835b01, 0x243185be, 0x550c7dc3, 0x72be5d74, 0x80deb1fe, 0x9bdc06a7, 0xc19bf174,
            0xe49b69c1, 0xefbe4786, 0x0fc19dc6, 0x240ca1cc, 0x2de92c6f, 0x4a7484aa, 0x5cb0a9dc, 0x76f988da,
            0x983e5152, 0xa831c66d, 0xb00327c8, 0xbf597fc7, 0xc6e00bf3, 0xd5a79147, 0x06ca6351, 0x14292967,
            0x27b70a85, 0x2e1b2138, 0x4d2c6dfc, 0x53380d13, 0x650a7354, 0x766a0abb, 0x81c2c92e, 0x92722c85,
            0xa2bfe8a1, 0xa81a664b, 0xc24b8b70, 0xc76c51a3, 0xd192e819, 0xd6990624, 0xf40e3585, 0x106aa070,
            0x19a4c116, 0x1e376c08, 0x2748774c, 0x34b0bcb5, 0x391c0cb3, 0x4ed8aa4a, 0x5b9cca4f, 0x682e6ff3,
            0x748f82ee, 0x78a5636f, 0x84c87814, 0x8cc70208, 0x90befffa, 0xa4506ceb, 0xbef9a3f7, 0xc67178f2]


def sha256_hex(text):
    # every letter of the text is one byte (its number, the low 8 bits)
    k = _pc_k()
    h = [0x6a09e667, 0xbb67ae85, 0x3c6ef372, 0xa54ff53a, 0x510e527f, 0x9b05688c, 0x1f83d9ab, 0x5be0cd19]
    m = []
    for ch in text:
        m.append(ord(ch) & 255)
    bits = len(m) * 8
    m.append(128)
    while len(m) % 64 != 56:
        m.append(0)
    i = 7
    while i >= 0:
        m.append((bits >> (i * 8)) & 255)
        i = i - 1
    at = 0
    while at < len(m):
        w = []
        i = 0
        while i < 16:
            w.append((m[at + i * 4] << 24) | (m[at + i * 4 + 1] << 16) | (m[at + i * 4 + 2] << 8) | m[at + i * 4 + 3])
            i = i + 1
        while i < 64:
            a = w[i - 15]
            b = w[i - 2]
            s0 = _pc_rot(a, 7) ^ _pc_rot(a, 18) ^ (a >> 3)
            s1 = _pc_rot(b, 17) ^ _pc_rot(b, 19) ^ (b >> 10)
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
            s1 = _pc_rot(e, 6) ^ _pc_rot(e, 11) ^ _pc_rot(e, 25)
            ch2 = (e & f) ^ ((e ^ 0xFFFFFFFF) & g)
            t1 = (hh + s1 + ch2 + k[i] + w[i]) & 0xFFFFFFFF
            s0 = _pc_rot(a, 2) ^ _pc_rot(a, 13) ^ _pc_rot(a, 22)
            mj = (a & b) ^ (a & c) ^ (b & c)
            t2 = (s0 + mj) & 0xFFFFFFFF
            hh = g
            g = f
            f = e
            e = (d + t1) & 0xFFFFFFFF
            d = c
            c = b
            b = a
            a = (t1 + t2) & 0xFFFFFFFF
            i = i + 1
        h[0] = (h[0] + a) & 0xFFFFFFFF
        h[1] = (h[1] + b) & 0xFFFFFFFF
        h[2] = (h[2] + c) & 0xFFFFFFFF
        h[3] = (h[3] + d) & 0xFFFFFFFF
        h[4] = (h[4] + e) & 0xFFFFFFFF
        h[5] = (h[5] + f) & 0xFFFFFFFF
        h[6] = (h[6] + g) & 0xFFFFFFFF
        h[7] = (h[7] + hh) & 0xFFFFFFFF
        at = at + 64
    digits = "0123456789abcdef"
    out = ""
    for x in h:
        i = 28
        while i >= 0:
            out = out + digits[(x >> i) & 15]
            i = i - 4
    return out


def _pc_sum(meta, data):
    # the number of a parcel: over its envelope lines (not `id` itself, nor what comes after it) and its DATA
    s = ""
    for pair in meta:
        if pair[0] == "id":
            break
        s = s + pair[0] + ":" + pair[1] + "\n"
    return sha256_hex(s + "\n" + data)[0:16]


def _pc_clean(v):
    # a value of the envelope is one line
    out = ""
    for ch in str(v):
        if ch == "\n" or ch == "\r":
            out = out + " "
        else:
            out = out + ch
    return out


def parcel_new(proto, kind, sender, to, data, time, re=""):
    meta = [["type", "parcel"], ["proto", proto], ["kind", kind], ["from", _pc_clean(sender)], ["to", _pc_clean(to)], ["time", str(time)]]
    if re != "":
        meta.append(["re", _pc_clean(re)])
    meta.append(["id", ""])
    p = {"meta": meta, "data": data}
    meta[len(meta) - 1][1] = _pc_sum(meta, data)
    return p


def parcel_get(p, key):
    for pair in p["meta"]:
        if pair[0] == key:
            return pair[1]
    return ""


def parcel_data(p):
    return p["data"]


def _pc_set(p, key, value):
    # one more line of the envelope, before `id`; the number is reckoned anew
    kept = []
    for pair in p["meta"]:
        if pair[0] == "id":
            kept.append([key, _pc_clean(value)])
        kept.append(pair)
    p["meta"] = kept
    for pair in kept:
        if pair[0] == "id":
            pair[1] = _pc_sum(kept, p["data"])
    return p


def parcel_text(p):
    s = ""
    for pair in p["meta"]:
        s = s + pair[0] + ":" + pair[1] + "\n"
    return s + "\n" + p["data"]


def parcel_from(text):
    meta = []
    i = 0
    n = len(text)
    while True:
        j = i
        while j < n and text[j] != "\n":
            j = j + 1
        if j >= n:
            raise ValueError("not a parcel: its envelope does not end")
        line = text[i:j]
        i = j + 1
        if line == "":
            break
        c = 0
        while c < len(line) and line[c] != ":":
            c = c + 1
        if c == 0 or c >= len(line):
            raise ValueError("not a parcel: a line of the envelope is no key:value")
        meta.append([line[0:c], line[c + 1:]])
    p = {"meta": meta, "data": text[i:]}
    if parcel_get(p, "type") != "parcel" or parcel_get(p, "proto") == "" or parcel_get(p, "id") == "":
        raise ValueError("not a parcel: no type, proto or id")
    return p


def parcel_ok(p):
    return parcel_get(p, "id") == _pc_sum(p["meta"], p["data"])


def parcel_pieces(p, size):
    # the parcel as it is if it fits; else pieces `nx.file/1 piece`: part n/of, re = the number of the whole,
    # the first carries the whole envelope (line `whole`), the last the SHA-256 of the whole text (line `sha`)
    whole = parcel_text(p)
    if len(p["data"]) <= size:
        return [p]
    parts = []
    i = 0
    while i < len(whole):
        parts.append(whole[i:i + size])
        i = i + size
    out = []
    n = 1
    for part in parts:
        q = parcel_new("nx.file/1", "piece", parcel_get(p, "from"), parcel_get(p, "to"), part, parcel_get(p, "time"), parcel_get(p, "id"))
        _pc_set(q, "part", str(n) + "/" + str(len(parts)))
        if n == len(parts):
            _pc_set(q, "sha", sha256_hex(whole))
        out.append(q)
        n = n + 1
    return out


def parcel_join(pieces):
    if len(pieces) == 1 and parcel_get(pieces[0], "kind") != "piece":
        return pieces[0]
    of = 0
    slots = []
    sha = ""
    for q in pieces:
        if not parcel_ok(q):
            raise ValueError("a piece was changed on the way")
        part = parcel_get(q, "part")
        c = 0
        while c < len(part) and part[c] != "/":
            c = c + 1
        if c == 0 or c >= len(part):
            raise ValueError("a piece does not say which it is")
        n = int(part[0:c])
        total = int(part[c + 1:])
        if of == 0:
            of = total
            i = 0
            while i < of:
                slots.append(None)
                i = i + 1
        if total != of or n < 1 or n > of:
            raise ValueError("the pieces are not of one parcel")
        slots[n - 1] = q["data"]
        if parcel_get(q, "sha") != "":
            sha = parcel_get(q, "sha")
    whole = ""
    n = 1
    for s in slots:
        if s is None:
            raise ValueError("piece " + str(n) + " of " + str(of) + " is missing")
        whole = whole + s
        n = n + 1
    if sha256_hex(whole) != sha:
        raise ValueError("the pieces do not make the parcel that was sent")
    return parcel_from(whole)


# ---- the kinds (docs/PROTOCOLS.md, part 3; the rows marked * are new with this file)

def msg_text(sender, to, text, time, re=""):            # T55: a message; `re` if it answers one
    return parcel_new("nx.msg/1", "text", sender, to, text, time, re)


def msg_seen(sender, to, re, time):                     # "I have read it"
    return parcel_new("nx.msg/1", "seen", sender, to, "", time, re)


def cmt_text(sender, to, re, text, time):               # T56 *: a comment - it is always about something: `re`
    if re == "":
        raise ValueError("a comment is about something: re is the number of what it speaks of")
    return parcel_new("nx.cmt/1", "text", sender, to, text, time, re)


def pic_image(sender, to, wide, tall, dots, time, re=""):       # T57: a picture; `dots` as the system keeps them, as text
    p = parcel_new("nx.pic/1", "image", sender, to, dots, time, re)
    _pc_set(p, "wide", wide)
    return _pc_set(p, "tall", tall)


def snd_clip(sender, to, rate, samples, time, re=""):   # T59 *: a sound - so many samples a second
    p = parcel_new("nx.snd/1", "clip", sender, to, samples, time, re)
    return _pc_set(p, "rate", rate)


def link_to(sender, to, name, where, time, re=""):      # T60 *: a link - the name of a thing and the machine that has it
    p = parcel_new("nx.link/1", "link", sender, to, name, time, re)
    return _pc_set(p, "where", where)


def video_frame(sender, to, number, data, time, re=""):         # T58: video - a run of frames, in order; a lost one is passed over
    p = parcel_new("nx.video/1", "frame", sender, to, data, time, re)
    return _pc_set(p, "frame", number)


def video_short(sender, to, seconds, data, time, re=""):        # T58 *: a short video, whole in one parcel (or its pieces)
    p = parcel_new("nx.video/1", "short", sender, to, data, time, re)
    return _pc_set(p, "seconds", seconds)


def video_ad(sender, to, seconds, data, time, about):   # T58 *: an advertisement - a short video that says what it is, and of what
    p = parcel_new("nx.video/1", "ad", sender, to, data, time, "")
    _pc_set(p, "seconds", seconds)
    return _pc_set(p, "about", about)


def who_hello(sender, to, key, time):                   # the first parcel between two handles: the sender's public key
    return parcel_new("nx.who/1", "hello", sender, to, key, time, "")
