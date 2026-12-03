# basehere.py - the database of this machine, for a program of NinuxOS (v3.1.75; T108).
#
#   from based import db_ask
#   from basehere import db_open, db_now
#   s = db_open()
#   r = db_ask(s, "select name, age from people where age > 30 order by 1", db_now())
#   for line in r["rows"]: ...
#
# db_open joins pyton/based.py to the system: the database's own place on the disk (base_room, base_read,
# base_write) and, for a disk that has none and for tables made before there was one, the texts of the cabinet.
# A program that uses it also names, in its own imports, something of basedisk, sql and tables - based.py is
# written with them. This file is the only one of the database that calls the system, so it is not run under
# real Python.


from storehere import sh_save, sh_load, sh_list, sh_kind, sh_drop, sh_info


def _bh_room():
    return base_room()


def _bh_read(at, sectors):
    return base_read(at, sectors)


def _bh_write(at, text):
    return base_write(at, text)


def _bh_has(name):
    return meta_of(name, "type") == "text"


def _bh_load(name):
    return load_text(name)


def _bh_save(name, text):
    save_text(name, text)
    return 1


def db_open():
    return db_start([_bh_room, _bh_read, _bh_write], [_bh_has, _bh_load, _bh_save], [sh_save, sh_load, sh_list, sh_kind, sh_drop, sh_info])  # v3.3.17: the store, by its keeper


def db_now():
    return [int(system("year")), int(system("month")), int(system("day")), int(system("hour")), int(system("minute")), int(system("second"))]


# ---- v3.1.76 (T119): the engine of the database, asked from afar - since v3.2.07 (T122) that engine is Base itself
# while it runs (apps/Based.asmo is folded into it); its box on the relay is "Base".
# Two roads, the owner's "both, we shall see which works better": how = 1 the relay of the kernel (relay_put,
# relay_has, relay_take: a text handed over in memory), how = 2 two texts of the cabinet (`dbask`, `dbans`: it
# works with nothing new in the kernel, and every question is two writes to the disk).
#   f = db_far(how)             r = db_ask_far(f, text)        - for a program that asks
#   e = db_engine_start()       db_engine(e) -> 0 nothing asked, 1 answered by the relay, 2 by the cabinet
# v3.1.77: the relay is letter boxes - anyone puts into the box "Base", only Base takes from it; the answer
# goes into the asker's own box, "<its name>.<number>", which only the asker may open. While it waits a program
# gives its turn away with poll(); the keys pressed meanwhile are kept in f["keys"] for the program to act on.


def db_far(how):
    t = ticks()
    return {"how": how, "n": 0, "id": str(t - (t // 100000) * 100000), "me": task_name(task_mine()), "keys": []}


def db_ask_far(f, text):
    f["n"] = f["n"] + 1
    qid = f["id"] + "." + str(f["n"])
    if f["how"] == 1:
        qid = f["me"] + "." + str(f["n"])       # the name of the box the answer is to be put into
        if len(qid) > 15:
            qid = qid[len(qid) - 15:]
    req = db_request(qid, db_now(), text)
    if f["how"] == 1:
        if relay_put("Base", req) == 0:
            raise ValueError("the relay did not take the question")
    else:
        save_text("dbask", req)
    ans = ""
    guard = 0
    seen = -1
    while ans == "" and guard < 4000000:
        if poll() == 1:
            f["keys"].append(key())
        guard = guard + 1
        if f["how"] == 1:
            if relay_has(qid) != 0:
                ans = relay_take(qid)
        else:
            now = cabinet_changes()
            if now != seen:
                seen = now
                if meta_of("dbans", "type") == "text":
                    t = load_text("dbans")
                    if db_reply_id(t) == qid:
                        ans = t
    if ans == "":
        raise ValueError("the engine of the database did not answer - is Base running?")
    return db_parse_reply(ans)


def db_engine_start():
    e = {"s": db_open(), "last": "", "seen": cabinet_changes(), "relay": 0, "cab": 0, "said": "", "note": "", "me": task_name(task_mine())}
    if meta_of("dbask", "type") == "text":      # a question left from before the start is not asked again
        q = db_parse_request(load_text("dbask"))
        if q is not None:
            e["last"] = q[0]
    return e


def db_engine(e):
    req = ""
    how = 0
    if relay_has(e["me"]) != 0:
        req = relay_take(e["me"])
        how = 1
    else:
        now = cabinet_changes()
        if now != e["seen"]:
            e["seen"] = now
            if meta_of("dbask", "type") == "text":
                req = load_text("dbask")
                how = 2
    if how == 0:
        return 0
    q = db_parse_request(req)
    if q is None:
        return 0
    if how == 2 and q[0] == e["last"]:
        return 0
    if how == 2:
        e["last"] = q[0]
    r = None
    why = ""
    try:
        r = db_ask(e["s"], q[2], q[1])
    except ValueError as err:
        why = str(err)
    ans = db_reply(q[0], r, why)
    if how == 1:
        e["relay"] = e["relay"] + 1
        if relay_put(q[0], ans) == 0:
            relay_put(q[0], db_reply(q[0], None, "the answer is too long for the relay (64 KB): ask for fewer rows"))
    else:
        e["cab"] = e["cab"] + 1
        save_text("dbans", ans)
        e["seen"] = cabinet_changes()
    e["said"] = q[2]
    if r is None:
        e["note"] = "ERROR: " + why
    else:
        e["note"] = r["note"]
    return how
