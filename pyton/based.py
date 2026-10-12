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
#
# On NinuxOS a program does not make io and cab itself: `s = db_open()` of pyton/basehere.py does, and
# `db_now()` there is the clock. This file knows nothing of the system, so pyton/test.py runs it over a disk and
# a cabinet played by dicts.
#
# It is also where the relay will stand: when the engine is a program of its own, db_ask will hand the statement
# to it and wait for the answer - and the programs that call db_open and db_ask stay as they are.
from basedisk import bd_open, bd_load, bd_save, bd_drop, bd_names
from sql import sql
from tables import table_text, table_from


def db_start(io, cab):
    place = None
    if io is not None:
        place = bd_open(io)
    return {"place": place, "cab": cab, "db": {}}


def db_tables(s):
    if s["place"] is None:
        return []
    return bd_names(s["place"])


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
        if bd_save(d, name, text):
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
                    bd_drop(s["place"], name)
    return got[0]
