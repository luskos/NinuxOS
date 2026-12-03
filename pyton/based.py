# based.py - the database as two calls: open it, ask it (NinuxOS v3.1.75; T108).
#
# What Base did for itself - find a table in the database's place on the disk or among the texts of the cabinet,
# fetch it when a statement first names it, write the tables back after every statement that is not inside a
# transaction, free the place of one that was dropped - is here, for any program:
#
#   s = db_start(io, cab)        io = [room, read, write] of the place (pyton/basedisk.py), or None: no place
#                                cab = [has(name), load(name), save(name, text)] of the cabinet, or None
#   r = db_ask(s, text, clock)   one statement of SQL (pyton/sql.py): {"columns", "rows", "note"};
#                                a refusal is a ValueError that says what PostgreSQL would say
#   db_tables(s)                 the names that lie in the place
#   db_where(s, name)            1 in the place, 2 a text of the cabinet, 0 nowhere
#   db_text(s, name), db_put(s, name, text)      a table as its text, read and written
#   db_used(s), db_size(s), db_fresh(s)          the place: sectors taken, sectors there are, another wrote since
#
# v3.3.16 (T154, step 4): s = db_start(io, cab, store) - with the store the tables live in it; since v3.3.17 the store
# is handed as its calls, [save(path, text, kind), load(path), list(drawer), kind(path), drop(path), info()] - on
# NinuxOS those of pyton/storehere.py: the keeper roots Base in its own drawer, base/ (T73). The first time, every table of Base's 16 MB is copied into it, each read back and compared; only
# when all are whole does "base/.from" say so and the store take over. Base's old place is left as it was (not
# written again, not wiped): the copy can always be made anew from it until the owner retires it. If one table does
# not come back whole, the store is not used and Base goes on in its old place.
#
# On NinuxOS a program does not make io and cab itself: `s = db_open()` of pyton/basehere.py does, and
# `db_now()` there is the clock. This file knows nothing of the system, so pyton/test.py runs it over a disk and
# a cabinet played by dicts.
#
# It is also where the relay will stand: when the engine is a program of its own, db_ask will hand the statement
# to it and wait for the answer - and the programs that call db_open and db_ask stay as they are.
from basedisk import bd_open, bd_load, bd_save, bd_drop, bd_names, bd_fresh, bd_used, bd_size
from formats import json_read, json_write
from sql import sql
from tables import table_text, table_from


# v3.1.76 - the engine as a program of its own (apps/Based.asmo) is asked with a text and answers with one:
#   db_request(id, clock, text) -> the question          db_parse_request(t) -> [id, clock, text] or None
#   db_reply(id, r, why) -> the answer (r None: refused) db_parse_reply(t) -> r, or the refusal as a ValueError
# How the texts travel - the relay of the kernel, or two texts of the cabinet - is pyton/basehere.py.


def _bs_cut(t):
    # the first line, and the rest
    i = 0
    while i < len(t) and t[i] != "\n":
        i = i + 1
    if i >= len(t):
        return [t, ""]
    return [t[0:i], t[i + 1:]]


def db_request(qid, clock, text):
    c = ""
    for n in clock:
        if c != "":
            c = c + " "
        c = c + str(n)
    return qid + "\n" + c + "\n" + text


def db_parse_request(t):
    a = _bs_cut(t)
    b = _bs_cut(a[1])
    if a[0] == "" or b[1] == "":
        return None
    clock = []
    w = ""
    for ch in b[0] + " ":
        if ch == " ":
            if w != "":
                clock.append(int(w))
            w = ""
        else:
            w = w + ch
    if len(clock) != 6:
        return None
    return [a[0], clock, b[1]]


def db_reply(qid, r, why):
    if r is None:
        return qid + "\nno\n" + why
    return qid + "\nok\n" + json_write(r)


def db_reply_id(t):
    return _bs_cut(t)[0]


def db_parse_reply(t):
    a = _bs_cut(t)
    b = _bs_cut(a[1])
    if b[0] == "ok":
        return json_read(b[1])
    if b[0] == "no":
        raise ValueError(b[1])
    raise ValueError("the engine of the database gave no answer that can be read")


def db_start(io, cab, store=None):
    place = None
    if io is not None:
        place = bd_open(io)
    if store is not None:
        place = _bs_store(place, store)
    return {"place": place, "cab": cab, "db": {}}


def _bs_names(ops):
    # the tables in the store: {name: 1} (the notes beginning with a dot, and drawers, are not tables)
    out = {}
    for nm in ops[2](""):
        if len(nm) > 0 and nm[0] != "." and nm[len(nm) - 1] != "/":
            out[nm] = 1
    return out


def _bs_gen(ops):
    i = ops[5]()
    if i is None:
        return -1
    return i[2]


def _bs_store(old, ops):
    # the place in the store - its tables copied from Base's old place the first time, each compared; None ... old
    if ops[5]() is None:
        return old
    if ops[3](".from") == "":
        n = 0
        if old is not None:
            for name in bd_names(old):
                t = bd_load(old, name)
                if t is not None:
                    if not ops[0](name, t, "table"):
                        return old
                    if ops[1](name) != t:
                        return old
                    n = n + 1
        if not ops[0](".from", "copied " + str(n) + " tables from Base's old place", "note"):
            return old
    return {"store": ops, "tables": _bs_names(ops), "gen": _bs_gen(ops)}


def _bs_in_store(d):
    return d is not None and "store" in d


def db_tables(s):
    if s["place"] is None:
        return []
    if _bs_in_store(s["place"]):
        out = []
        for nm in s["place"]["tables"]:
            out.append(nm)
        return out
    return bd_names(s["place"])


def db_used(s):
    d = s["place"]
    if d is None:
        return 0
    if _bs_in_store(d):
        i = d["store"][5]()
        if i is None:
            return 0
        return i[0]
    return bd_used(d)


def db_size(s):
    d = s["place"]
    if d is None:
        return 0
    if _bs_in_store(d):
        i = d["store"][5]()
        if i is None:
            return 0
        return i[1]
    return bd_size(d)


def db_fresh(s):
    d = s["place"]
    if d is None:
        return False
    if _bs_in_store(d):
        g = _bs_gen(d["store"])
        if g != d["gen"]:
            d["gen"] = g
            d["tables"] = _bs_names(d["store"])
            return True
        return False
    return bd_fresh(d)


def db_where(s, name):
    d = s["place"]
    if d is not None and name in d["tables"]:
        return 1
    if s["cab"] is not None:
        has = s["cab"][0]
        if has(name):
            return 2
    return 0


def db_text(s, name):
    d = s["place"]
    if d is not None:
        t = None
        if _bs_in_store(d):
            if name in d["tables"]:
                t = d["store"][1](name)
        else:
            t = bd_load(d, name)
        if t is not None:
            return t
    if s["cab"] is not None:
        has = s["cab"][0]
        load = s["cab"][1]
        if has(name):
            return load(name)
    return None


def db_put(s, name, text):
    # into the place; if there is none, or no room in it, into the cabinet: 1, 2 - or 0, kept nowhere
    d = s["place"]
    if d is not None:
        if _bs_in_store(d):
            if d["store"][0](name, text, "table"):
                d["tables"][name] = 1
                d["gen"] = _bs_gen(d["store"])
                return 1
        elif bd_save(d, name, text):
            return 1
    if s["cab"] is not None:
        save = s["cab"][2]
        save(name, text)
        return 2
    return 0


def _bs_try(s, text, clock):
    try:
        return [sql(s["db"], text, clock), ""]
    except ValueError as err:
        return [None, str(err)]


def _bs_missing(msg):
    # the name in: relation "NAME" does not exist
    a = 'relation "'
    b = '" does not exist'
    if len(msg) > len(a) + len(b) and msg[0:len(a)] == a and msg[len(msg) - len(b):] == b:
        return msg[len(a):len(msg) - len(b)]
    return ""


def _bs_fetch(s, name):
    # a table not fetched yet, into the tables in hand: "" - or why not
    raw = db_text(s, name)
    if raw is None:
        return 'relation "' + name + '" does not exist'
    try:
        s["db"][name] = table_from(raw)
    except ValueError as err:
        return '"' + name + '" is a text, but not a table'
    return ""


def db_ask(s, text, clock=None):
    db = s["db"]
    if s["place"] is not None and "" not in db:
        if db_fresh(s):                 # another program has written: what is in hand is old
            names = []
            for name in db:
                names.append(name)
            for name in names:
                db.pop(name)
    before = []
    for name in db:
        before.append(name)
    got = _bs_try(s, text, clock)
    tries = 0
    while got[0] is None and tries < 16:        # a table not fetched yet: fetched, and the statement asked again
        tries = tries + 1
        name = _bs_missing(got[1])
        if name != "" and name not in db and db_where(s, name) != 0:
            why = _bs_fetch(s, name)
            if why == "":
                before.append(name)
                got = _bs_try(s, text, clock)
            else:
                got = [None, why]
                tries = 16
        else:
            tries = 16
    if got[0] is None:
        raise ValueError(got[1])
    if "" not in db:                    # not inside a transaction: the tables are written
        for name in db:
            db_put(s, name, table_text(db[name]))
        if s["place"] is not None:
            for name in before:         # a table that was dropped leaves the place
                if name != "" and name not in db:
                    if _bs_in_store(s["place"]):
                        if s["place"]["store"][4](name):
                            s["place"]["tables"].pop(name)
                            s["place"]["gen"] = _bs_gen(s["place"]["store"])
                    else:
                        bd_drop(s["place"], name)
    return got[0]
