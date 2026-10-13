# basedisk.py - the database's own place on the disk (NinuxOS v3.1.65; T108, the owner's design).
#
# The owner: "the table has a place of its own, kept for it; it may take more dynamically if it needs more
# room; a special place on the disk is kept for it - nothing else can get in there." And the four points he
# agreed to: (1) one region of the disk kept for the whole database, where the cabinet puts nothing; (2) in
# it every table has a piece that grows by steps - when it is full the table moves to a larger piece and the
# old one is free again; (3) a small list at the start of the region says which table lies where, kept twice;
# (4) a write is all or nothing: the new version is written to free room, and only then is the list turned
# to it - a power cut leaves the old table or the new one, never half of one.
#
# The region is reached through three calls of the system (the kernel only checks that a program stays inside
# the region): how many sectors it has, read sectors as a text, write a text to sectors. This library is all
# the rest - the list, the pieces, the order of the writes - in PyTon. It is handed the three calls as
# functions, so that pyton/test.py can run the very same code over a disk played by a dict, cut the power
# at every single write, and look at what is found afterwards.
#
#   d = bd_open([size, read, write])     None if this disk has no region
#   bd_names(d)  bd_load(d, name) -> text or None  bd_save(d, name, text) -> True / False (no room)
#   bd_drop(d, name)  bd_used(d) -> sectors taken, bd_size(d) -> sectors there are
#   bd_fresh(d) -> True if another program has written since (v3.1.76): the list is read again - a save and a
#   drop do it themselves, so two programs that have the place open do not write over each other's list
#
# The region: sectors 0 .. 15 the list, 16 .. 31 the list again, from 32 on the pieces.
# The list is a text: "NXBASE1 serial", a line "name start room sectors sum" for each table, "END serial".
# The sum (v3.2.01; the owner: "everything that takes room has a checksum, checked at the start") is reckoned
# over the letters of the table as they lie: s = s * 31 + letter, kept to 32 bits. It is written with the
# table; the kernel reckons it again at every start (kernel/suits/Words.kasm, base_check) and bd_load when the
# table is read: bd_bad(d) names the tables that were not what was written. A line of before has no sum.
# A list that does not end with its own serial was cut while being written: the other copy is taken.


def _bd_words(s):
    out = []
    w = ""
    for ch in s:
        if ch == " ":
            if len(w) > 0:
                out.append(w)
            w = ""
        else:
            w = w + ch
    if len(w) > 0:
        out.append(w)
    return out


def _bd_lines(s):
    out = []
    w = ""
    for ch in s:
        if ch == "\n":
            out.append(w)
            w = ""
        else:
            w = w + ch
    if len(w) > 0:
        out.append(w)
    return out


def _bd_sum(text):
    s = 0
    for ch in text:
        s = (s * 31 + ord(ch)) & 0xFFFFFFFF
    return s


def _bd_parse(text):
    # the list read; None if it is not a whole list
    lines = _bd_lines(text)
    if len(lines) < 2:
        return None
    head = _bd_words(lines[0])
    tail = _bd_words(lines[len(lines) - 1])
    if len(head) != 2 or head[0] != "NXBASE1" or len(tail) != 2 or tail[0] != "END" or tail[1] != head[1]:
        return None
    tables = {}
    i = 1
    while i < len(lines) - 1:
        w = _bd_words(lines[i])
        if len(w) != 4 and len(w) != 5:
            return None
        e = [int(w[1]), int(w[2]), int(w[3]), -1]
        if len(w) == 5:
            e[3] = int(w[4])
        tables[w[0]] = e
        i = i + 1
    return {"serial": int(head[1]), "tables": tables}


def bd_open(io):
    size_of = io[0]
    read = io[1]
    size = size_of()
    if size < 64:
        return None
    d = {"io": io, "size": size, "serial": 0, "tables": {}, "bad": []}
    for at in [0, 16]:
        c = _bd_parse(read(at, 16))
        if c is not None and c["serial"] > d["serial"]:
            d["serial"] = c["serial"]
            d["tables"] = c["tables"]
    return d


def bd_fresh(d):
    # another program may have written since: the list read again - True if it was another
    read = d["io"][1]
    best = None
    for at in [0, 16]:
        c = _bd_parse(read(at, 16))
        if c is not None and (best is None or c["serial"] > best["serial"]):
            best = c
    if best is None or best["serial"] == d["serial"]:
        return False
    d["serial"] = best["serial"]
    d["tables"] = best["tables"]
    return True


def _bd_list(d):
    s = "NXBASE1 " + str(d["serial"]) + "\n"
    for name in d["tables"]:
        e = d["tables"][name]
        s = s + name + " " + str(e[0]) + " " + str(e[1]) + " " + str(e[2])
        if e[3] >= 0:
            s = s + " " + str(e[3])
        s = s + "\n"
    return s + "END " + str(d["serial"]) + "\n"


def _bd_keep(d):
    # the list written, twice; False if it does not fit or the disk refused
    write = d["io"][2]
    d["serial"] = d["serial"] + 1
    text = _bd_list(d)
    if len(text) > 16 * 512 - 1:
        d["serial"] = d["serial"] - 1
        return False
    if write(0, text) == 0:
        return False
    write(16, text)
    return True


def _bd_room(n):
    # the size of piece a table of n sectors is given: the steps 8, 13, 21, 34 ...
    a = 8
    b = 13
    while a < n:
        c = a + b
        a = b
        b = c
    return a


def _bd_free(d, need):
    # where a free run of that many sectors begins, or -1
    pieces = []
    for name in d["tables"]:
        e = d["tables"][name]
        i = len(pieces)
        pieces.append(e)
        while i > 0 and pieces[i - 1][0] > e[0]:
            pieces[i] = pieces[i - 1]
            i = i - 1
        pieces[i] = e
    at = 32
    for e in pieces:
        if e[0] - at >= need:
            return at
        if e[0] + e[1] > at:
            at = e[0] + e[1]
    if d["size"] - at >= need:
        return at
    return -1


def bd_save(d, name, text):
    bd_fresh(d)
    write = d["io"][2]
    need = (len(text) + 512) // 512
    room = _bd_room(need)
    at = _bd_free(d, room)
    if at < 0:                          # no room for a piece with room to grow: one that just fits
        room = need
        at = _bd_free(d, room)
        if at < 0:
            return False
    if write(at, text) == 0:            # the new version first, into free room ...
        return False
    had = name in d["tables"]
    old = None
    if had:
        old = d["tables"][name]
    d["tables"][name] = [at, room, need, _bd_sum(text)]
    if not _bd_keep(d):                 # ... and only then the list is turned to it
        if had:
            d["tables"][name] = old
        else:
            d["tables"].pop(name)
        return False
    return True


def bd_load(d, name):
    if name not in d["tables"]:
        return None
    read = d["io"][1]
    e = d["tables"][name]
    text = read(e[0], e[2])
    if e[3] >= 0 and _bd_sum(text) != e[3] and name not in d["bad"]:
        d["bad"].append(name)           # not what was written: said by bd_bad, the text handed over as it lies
    return text


def bd_bad(d):
    # the tables that were read and were not what had been written (their sum did not match)
    return d["bad"]


def bd_drop(d, name):
    bd_fresh(d)
    if name not in d["tables"]:
        return False
    old = d["tables"].pop(name)
    if not _bd_keep(d):
        d["tables"][name] = old
        return False
    return True


def bd_names(d):
    out = []
    for name in d["tables"]:
        out.append(name)
    return out


def bd_used(d):
    n = 32
    for name in d["tables"]:
        n = n + d["tables"][name][1]
    return n


def bd_size(d):
    return d["size"]
