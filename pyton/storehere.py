# storehere.py - the store of this machine for a program of NinuxOS (v3.3.17; T154 step 5, T73).
#
#   from storehere import sh_save, sh_load, sh_list, sh_drop, sh_drawer, sh_kind, sh_info
#   sh_save("letters/to mother", text, "text")      -> True / False
#   sh_load("letters/to mother")                    -> the text, or None
#   sh_list("letters")                              -> what lies right inside ("" the top; a drawer ends with "/")
#   sh_drop(path)   sh_drawer(path)   sh_kind(path)   sh_length(path)   sh_undo()
#   sh_info()                                       -> [used, size, generation]; None: no store here
#   sh_bad()                                        -> what failed its seal (the programs that see all only)
#   sh_why(what, path)                              -> why the keeper refuses that call ("": it does not)
#
# Every call is a question to the keeper (apps/Keeper.asmo), which the kernel runs itself and tells who asks: the
# program sees only the drawer of its own name - "letters/to mother" asked by Npad is npad/letters/to mother in the
# store. The programs that show the whole store (Explorer, Files) see all of it. This file calls the system, so it is
# not run under real Python; pyton/storedisk.py is the store itself.

def _sh_ask(what, path, kind, text):
    a = store_ask(what + "\t" + path + "\t" + kind + "\n" + text)
    if a[0:3] == "ok\n":
        return [True, a[3:]]
    if a[0:3] == "no\n":
        return [False, a[3:]]
    return [False, "the keeper gave no answer"]


def sh_why(what, path):
    # why the keeper refuses a call: sh_why("load", "base/people") -> "" when it does not
    r = _sh_ask(what, path, "", "")
    if r[0]:
        return ""
    return r[1]


def sh_save(path, text, kind):
    return _sh_ask("save", path, kind, text)[0]


def sh_load(path):
    r = _sh_ask("load", path, "", "")
    if r[0]:
        return r[1]
    return None


def sh_list(drawer):
    r = _sh_ask("list", drawer, "", "")
    out = []
    if r[0] and len(r[1]) > 0:
        for nm in r[1].split("\n"):
            if len(nm) > 0:
                out.append(nm)
    return out


def sh_drop(path):
    return _sh_ask("drop", path, "", "")[0]


def sh_drawer(path):
    return _sh_ask("drawer", path, "", "")[0]


def sh_kind(path):
    r = _sh_ask("kind", path, "", "")
    if r[0]:
        return r[1]
    return ""


def sh_length(path):
    r = _sh_ask("length", path, "", "")
    if r[0]:
        return int(r[1])
    return -1


def sh_undo():
    return _sh_ask("undo", "", "", "")[0]


def sh_info():
    r = _sh_ask("info", "", "", "")
    if not r[0]:
        return None
    f = r[1].split(" ")
    return [int(f[0]), int(f[1]), int(f[2])]


def sh_bad():
    return sh_list_of(_sh_ask("bad", "", "", ""))


def sh_list_of(r):
    out = []
    if r[0] and len(r[1]) > 0:
        for nm in r[1].split("\n"):
            if len(nm) > 0:
                out.append(nm)
    return out


# v3.3.20 (T154 step 5b): what the user hands a program - one thing at a time, chosen by the user in a program that shows
# the whole store (Explorer), wherever it lies: the receiver reaches that one thing and nothing else outside its drawer.
#   sh_hand(path, "npad")   -> True / False   (only the programs that see all)
#   sh_handed()             -> [path, kind] of what was handed to this program, or None
#   sh_hload()              -> its text, or None        sh_hsave(text) -> True / False (its kind kept)
#   sh_hdone()              -> let it go

def sh_hand(path, to):
    return _sh_ask("hand", path, to, "")[0]


def sh_handed():
    r = _sh_ask("handed", "", "", "")
    if not r[0]:
        return None
    f = r[1].split("\t")
    if len(f) < 2:
        return [r[1], ""]
    return [f[0], f[1]]


def sh_hload():
    r = _sh_ask("hload", "", "", "")
    if r[0]:
        return r[1]
    return None


def sh_hsave(text):
    return _sh_ask("hsave", "", "", text)[0]


def sh_hdone():
    return _sh_ask("hdone", "", "", "")[0]


# v3.3.21 (T154 step 5b, second half): a program of the cabinet kept in the store, as it lies on the disk, with its
# SHA-256 (only the programs that see all) - programs/NAME, of the kind "program".
#   sh_keep("storetry")     -> [path, length, sha256]; not kept: [why]

def sh_keep(name):
    r = _sh_ask("keep", name, "", "")
    if not r[0]:
        return [r[1]]
    f = r[1].split("\t")
    if len(f) < 3:
        return ["the keeper's answer was not understood"]
    return [f[0], int(f[1]), f[2]]


# v3.3.22: a program kept in the store started from it, with a user's rights (only the programs that see all):
#   sh_start("programs/storetry")  -> "" started (as @storetry, rooted in @storetry/); else why not

def sh_start(path):
    r = _sh_ask("start", path, "", "")
    if r[0]:
        return ""
    return r[1]
