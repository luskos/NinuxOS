# storedisk.py - the store: the place of everything that is the user's own (NinuxOS v3.3.14; T154, step 2).
#
# The owner (2 December 2026): "we're up for limitless drawers but secure for the os and database or database like
# structure for the hdd or ssd"; "t154 - store, like storage store ... design it good, 2, and here is about privacy
# again and security most than anything". The cabinet stays the system's - small, locked, checked at every start. What
# is the user's - programs added, pictures, music, texts, a film - goes into the store: a stretch of the disk of its
# own, read and written through calls of the system that see only that a program stays inside it. This library is the
# rest. Like pyton/basedisk.py it is handed the calls as functions, so the same code runs over a disk played by a dict
# (pyton/examples/storedisk_example.py: the power cut at every single write).
#
#   d = st_open([size, read, write, seal])    None if there is no store on this disk; st_here(): the system's own
#   st_save(d, path, text, kind) -> True / False   path: "music/2026/song" - drawers as deep as one likes
#   st_load(d, path) -> text or None (None also when it is not what was written: st_bad(d) names it)
#   st_list(d, drawer) -> what lies right inside a drawer ("" the top): drawers end with "/"
#   st_drawer(d, path)  st_drop(d, path)  st_undo(d)  st_kind(d, path)  st_length(d, path)
#   st_used(d) -> sectors taken   st_size(d) -> sectors there are   st_fresh(d) -> another program wrote since
#
# What it keeps (sector = 512 bytes; the store's own sectors counted from 0):
#   sectors 0 and 1: the ROOT, twice - "NXSTORE1 generation | the list: at sectors length seal | the list before:
#     at sectors length seal | seal". A save writes the new root into the slot of the older one: a cut while it is
#     written leaves the other, whole. A root whose seal is not right is not a root.
#   the LIST: "NXLIST1 count", then a line a thing: path, kind, length, its pieces "at:sectors:length:seal,..." (tabs
#     between). It lies in the store like any thing, in its own sectors; how long it may grow has no end but the store.
#   the PIECES: a thing is kept in pieces of at most 128 sectors (64 KB), wherever there is room - a large one need not find
#     one free stretch, and it is read a piece at a time.
#
# Security (the owner: "privacy again and security most than anything"):
#   - every piece, the list and the root carry a SEAL: a keyed check reckoned by the system (the seal call - the
#     kernel's HMAC-SHA-256 with a key it never hands out). A piece changed behind the system's back, or a list or a
#     root put together by someone else, is found and not taken - one without the key cannot make a seal that holds.
#     The seal of a piece takes in its path and its place: a piece moved to another thing or another place fails too.
#   - the kernel hides every sector of the store under the data key (kernel/Key.kasm, T140): on the disk the names,
#     the kinds, the lengths, how many things there are and how they lie in drawers are not to be read - the list is
#     a thing among the others, at no fixed place, and only the root says where. What is seen is how much is used.
#   - nothing left behind: what is dropped, or written over by a newer version, is wiped (its sectors written with
#     zeros) as soon as no list of the two kept needs it any more.
#   - one step back: the list before is kept with its pieces; st_undo turns the store back to it (after a program
#     wrote what it should not have - the owner's T86: "a program that rewrites many things at once").
#   - all or nothing: the new pieces and the new list are written first into free room, the root last.

# a piece holds at most 65 535 letters - 128 sectors with the zero after it: st_save cuts a thing so


def _sd_split(s, mark):
    out = []
    w = ""
    for ch in s:
        if ch == mark:
            out.append(w)
            w = ""
        else:
            w = w + ch
    out.append(w)
    return out


def _sd_int(s):
    n = 0
    neg = False
    for ch in s:
        if ch == "-":
            neg = True
        elif ch >= "0" and ch <= "9":
            n = n * 10 + ord(ch) - 48
    if neg:
        return 0 - n
    return n


def _sd_sectors(n):
    # the sectors a text takes when written: the system writes its zero after it too (as base_write)
    return (n + 512) // 512


def _sd_root_parse(d, text):
    # a root read: [generation, list, list before] (a list: [at, sectors, length, seal]); None if it is not a root
    w = _sd_split(text, "|")
    if len(w) != 4:
        return None
    head = w[0]
    if head[0:9] != "NXSTORE1 ":
        return None
    seal = w[3]
    k = 0
    while k < len(seal) and seal[k] != " " and seal[k] != "\n":
        k = k + 1
    seal = seal[0:k]
    body = w[0] + "|" + w[1] + "|" + w[2] + "|"
    if d["io"][3](body) != seal:
        return None
    lists = []
    for part in [w[1], w[2]]:
        f = _sd_split(part, " ")
        if len(f) != 4:
            return None
        lists.append([_sd_int(f[0]), _sd_int(f[1]), _sd_int(f[2]), f[3]])
    return [_sd_int(head[9:]), lists[0], lists[1]]


def _sd_list_parse(text):
    # the list read: path -> [kind, length, [[at, sectors, length, seal], ...]]; None if it is not a list
    lines = _sd_split(text, "\n")
    if len(lines) < 1 or lines[0][0:8] != "NXLIST1 ":
        return None
    things = {}
    i = 1
    while i < len(lines):
        if len(lines[i]) > 0:
            f = _sd_split(lines[i], "\t")
            if len(f) != 4:
                return None
            pieces = []
            if len(f[3]) > 0:
                for p in _sd_split(f[3], ","):
                    q = _sd_split(p, ":")
                    if len(q) != 4:
                        return None
                    pieces.append([_sd_int(q[0]), _sd_int(q[1]), _sd_int(q[2]), q[3]])
            things[f[0]] = [f[1], _sd_int(f[2]), pieces]
        i = i + 1
    if len(things) != _sd_int(lines[0][8:]):
        return None
    return things


def _sd_list_text(things):
    out = "NXLIST1 " + str(len(things)) + "\n"
    for path in things:
        t = things[path]
        ps = ""
        for p in t[2]:
            if len(ps) > 0:
                ps = ps + ","
            ps = ps + str(p[0]) + ":" + str(p[1]) + ":" + str(p[2]) + ":" + p[3]
        out = out + path + "\t" + t[0] + "\t" + str(t[1]) + "\t" + ps + "\n"
    return out


def _sd_read_list(d, ref):
    # [at, sectors, length, seal] -> the list, or None (not there, or its seal does not hold)
    if ref[1] <= 0:
        return {}
    text = d["io"][1](ref[0], ref[1])
    text = text[0:ref[2]]
    if len(text) != ref[2] or d["io"][3]("list:" + str(ref[0]) + ":" + text) != ref[3]:
        return None
    return _sd_list_parse(text)


def st_open(io):
    size = io[0]()
    if size < 64:
        return None
    d = {"io": io, "size": size, "gen": 0, "slot": 0, "now": [0, 0, 0, "-"], "before": [0, 0, 0, "-"],
         "things": {}, "old": {}, "bad": []}
    _sd_look(d)
    return d


def _sd_look(d):
    # the newer of the two roots whose seals hold, and its lists - True if it is not the one d had
    best = None
    slot = 0
    for at in [0, 1]:
        r = _sd_root_parse(d, d["io"][1](at, 1))
        if r is not None and (best is None or r[0] > best[0]):
            best = r
            slot = at
    if best is None or best[0] == d["gen"]:
        return False
    now = _sd_read_list(d, best[1])
    if now is None:
        return False
    old = _sd_read_list(d, best[2])
    if old is None:
        old = {}
        best[2] = [0, 0, 0, "-"]
    d["gen"] = best[0]
    d["slot"] = slot
    d["now"] = best[1]
    d["before"] = best[2]
    d["things"] = now
    d["old"] = old
    return True


def st_fresh(d):
    return _sd_look(d)


def _sd_taken(d, things, old, extra):
    # every stretch in use: the roots, both lists, the pieces of the new list, of the one now and of the one before,
    # what is being written - sorted by place
    used = [[0, 2]]
    for ref in [d["now"], d["before"]]:
        if ref[1] > 0:
            used.append([ref[0], ref[1]])
    for lst in [things, d["things"], old]:
        for path in lst:
            for p in lst[path][2]:
                used.append([p[0], p[1]])
    for e in extra:
        used.append(e)
    i = 1
    while i < len(used):                # (by insertion: the lists are short)
        j = i
        while j > 0 and used[j - 1][0] > used[j][0]:
            t = used[j - 1]
            used[j - 1] = used[j]
            used[j] = t
            j = j - 1
        i = i + 1
    return used


def _sd_free(d, n, things, extra):
    # the first free stretch of n sectors, or -1
    at = 0
    for u in _sd_taken(d, things, d["old"], extra):
        if u[0] - at >= n:
            return at
        if u[0] + u[1] > at:
            at = u[0] + u[1]
    if d["size"] - at >= n:
        return at
    return -1


def _sd_has(things, piece):
    for path in things:
        for p in things[path][2]:
            if p[0] == piece[0] and p[1] == piece[1]:
                return True
    return False


def _sd_blank(n):
    # n sectors of spaces, the last letter left for the zero the system writes after a text (what a wiped sector holds - under the data key no one can tell it from any other)
    z = " "
    while len(z) < n * 512:
        z = z + z
    return z[0:n * 512 - 1]


def _sd_wipe(d, gone, gone_ref, keep_a, keep_b):
    # nothing left behind: the pieces of the list let go that neither kept list has any more, and that list itself
    write = d["io"][2]
    for path in gone:
        for p in gone[path][2]:
            if not _sd_has(keep_a, p) and not _sd_has(keep_b, p):
                write(p[0], _sd_blank(p[1]))
    if gone_ref[1] > 0:
        write(gone_ref[0], _sd_blank(gone_ref[1]))


def _sd_turn(d, things, extra):
    # the new list written into free room, then the new root into the older slot; the list that was now becomes the
    # one before, and the one that was before is let go (wiped). -> True if done
    io = d["io"]
    text = _sd_list_text(things)
    n = _sd_sectors(len(text))
    at = _sd_free(d, n, things, extra)
    if at < 0:
        return False
    if io[2](at, text) == 0:
        return False
    ref = [at, n, len(text), io[3]("list:" + str(at) + ":" + text)]
    before = d["now"]
    body = "NXSTORE1 " + str(d["gen"] + 1) + "|" + str(ref[0]) + " " + str(ref[1]) + " " + str(ref[2]) + " " + ref[3]
    body = body + "|" + str(before[0]) + " " + str(before[1]) + " " + str(before[2]) + " " + before[3] + "|"
    slot = 1 - d["slot"]
    if d["gen"] == 0:
        slot = 0
    if io[2](slot, body + io[3](body) + "\n") == 0:
        return False
    gone = d["old"]
    gone_ref = d["before"]
    d["gen"] = d["gen"] + 1
    d["slot"] = slot
    d["before"] = before
    d["old"] = d["things"]
    d["now"] = ref
    d["things"] = things
    _sd_wipe(d, gone, gone_ref, things, d["old"])
    return True


def _sd_copy(things):
    out = {}
    for path in things:
        t = things[path]
        out[path] = [t[0], t[1], t[2]]
    return out


def _sd_path_ok(path):
    if len(path) == 0 or path[0] == "/" or path[len(path) - 1] == "/":
        return False
    for ch in path:
        if ch == "\t" or ch == "\n" or ch == "," or ch == ":" or ch == "|":
            return False
    return True


def st_save(d, path, text, kind):
    if not _sd_path_ok(path):
        return False
    _sd_look(d)
    io = d["io"]
    things = _sd_copy(d["things"])
    if path in things:
        things.pop(path)
    pieces = []
    taken = []
    k = 0
    i = 0
    while i < len(text):
        part = text[i:i + 65535]
        n = _sd_sectors(len(part))
        at = _sd_free(d, n, things, taken)
        if at < 0:
            return False
        if io[2](at, part) == 0:
            return False
        pieces.append([at, n, len(part), io[3](path + ":" + str(k) + ":" + str(at) + ":" + part)])
        taken.append([at, n])
        i = i + len(part)
        k = k + 1
    things[path] = [kind, len(text), pieces]
    return _sd_turn(d, things, taken)


def st_load(d, path):
    _sd_look(d)
    if path not in d["things"]:
        return None
    io = d["io"]
    t = d["things"][path]
    out = ""
    k = 0
    for p in t[2]:
        part = io[1](p[0], p[1])
        part = part[0:p[2]]
        if len(part) != p[2] or io[3](path + ":" + str(k) + ":" + str(p[0]) + ":" + part) != p[3]:
            if path not in d["bad"]:
                d["bad"].append(path)
            return None
        out = out + part
        k = k + 1
    return out


def st_bad(d):
    return d["bad"]


def st_kind(d, path):
    if path not in d["things"]:
        return ""
    return d["things"][path][0]


def st_length(d, path):
    if path not in d["things"]:
        return -1
    return d["things"][path][1]


def st_drawer(d, path):
    # an empty drawer: kept as a thing of the kind "drawer" (a drawer with things in it needs none)
    if not _sd_path_ok(path):
        return False
    _sd_look(d)
    things = _sd_copy(d["things"])
    things[path] = ["drawer", 0, []]
    return _sd_turn(d, things, [])


def st_drop(d, path):
    _sd_look(d)
    if path not in d["things"]:
        return False
    things = _sd_copy(d["things"])
    things.pop(path)
    return _sd_turn(d, things, [])


def st_undo(d):
    # the store as it was before the last change (once: the step back is itself a change)
    _sd_look(d)
    if d["before"][1] <= 0:
        return False
    return _sd_turn(d, _sd_copy(d["old"]), [])


def st_list(d, drawer):
    _sd_look(d)
    pre = drawer
    if len(pre) > 0 and pre[len(pre) - 1] != "/":
        pre = pre + "/"
    out = []
    for path in d["things"]:
        if path[0:len(pre)] == pre and len(path) > len(pre):
            rest = path[len(pre):]
            k = 0
            while k < len(rest) and rest[k] != "/":
                k = k + 1
            name = rest
            if k < len(rest):
                name = rest[0:k + 1]
            elif d["things"][path][0] == "drawer":
                name = rest + "/"
            if name not in out:
                out.append(name)
    return out


def st_used(d):
    n = 0
    end = 0
    for u in _sd_taken(d, d["things"], d["old"], []):
        a = u[0]
        if a < end:
            a = end
        if u[0] + u[1] > a:
            n = n + u[0] + u[1] - a
            end = u[0] + u[1]
    return n


def st_size(d):
    return d["size"]


# the store of this machine: the system's own calls (v3.3.15, step 3 - kernel/New.kasm, store_service)
def _sh_room():
    return store_room()


def _sh_read(at, sectors):
    return store_read(at, sectors)


def _sh_write(at, text):
    return store_write(at, text)


def _sh_seal(text):
    return store_seal(text)


def st_here():
    # the store of the disk the system started from; None if there is none (no size known, smaller than 4 GiB and a
    # megabyte, the data locked and not opened, or the data on the machine's own disk - step 6)
    return st_open([_sh_room, _sh_read, _sh_write, _sh_seal])
