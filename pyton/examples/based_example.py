# based_example.py - pyton/based.ptn over a disk and a cabinet played by dicts: the database as two calls.
# Runs the same under real Python (see pyton/test.py).
from based import db_start, db_ask, db_tables, db_where, db_text, db_put
from basedisk import bd_used
from storedisk import st_open, st_save, st_load, st_list, st_kind, st_drop, st_used, st_size
from sql import sql
from tables import table_text

DISK = {}
CAB = {}


def d_size():
    return 4096


def d_read(at, sectors):
    if at in DISK:
        return DISK[at]
    return ""


def d_write(at, text):
    DISK[at] = text
    return (len(text) + 512) // 512


def c_has(name):
    return name in CAB


def c_load(name):
    return CAB[name]


def c_save(name, text):
    CAB[name] = text
    return 1


IO = [d_size, d_read, d_write]
CABINET = [c_has, c_load, c_save]
CLOCK = [2026, 10, 12, 18, 30, 0]


def ask(s, text):
    try:
        r = db_ask(s, text, CLOCK)
    except ValueError as err:
        print("ERROR:", err)
        return 0
    if len(r["columns"]) > 0:
        print(" | ".join(r["columns"]))
        for line in r["rows"]:
            cells = []
            for v in line:
                if v is None:
                    cells.append("")
                else:
                    cells.append(str(v))
            print(" | ".join(cells))
    print(r["note"])
    return 1


print("-- a program opens the database and asks")
a = db_start(IO, CABINET)
ask(a, "create table people (name text not null, town text, born date)")
ask(a, "insert into people (name, town, born) values ('Maria', 'Sofia', '1992-03-01'), ('Ivan', 'Plovdiv', '2017-06-15')")
ask(a, "create table towns (name text unique, land text)")
ask(a, "insert into towns (name, land) values ('Sofia', 'BG'), ('Plovdiv', 'BG')")
print("in the place:", sorted(db_tables(a)), " in the cabinet:", sorted(CAB))

print("-- another program, later: nothing in hand, the tables are fetched as they are named")
b = db_start(IO, CABINET)
print("in hand:", sorted(b["db"]))
ask(b, "select p.name, t.land, extract(year from current_date) - extract(year from p.born) as years from people p join towns t on t.name = p.town order by 1")
print("in hand:", sorted(b["db"]))
ask(b, "select * from nothing")

print("-- inside a transaction nothing is written; COMMIT writes, ROLLBACK leaves the disk as it was")
ask(b, "begin")
ask(b, "insert into people (name) values ('Elena')")
c = db_start(IO, CABINET)
ask(c, "select count(*) from people")
ask(b, "commit")
c = db_start(IO, CABINET)
ask(c, "select count(*) from people")
ask(b, "begin")
ask(b, "delete from people")
ask(b, "rollback")
c = db_start(IO, CABINET)
ask(c, "select count(*) from people")

print("-- a view and a sequence are kept like tables; a dropped table leaves the place")
ask(c, "create view grown as select name from people where born < '2008-01-01'")
ask(c, "create sequence tickets start 7")
ask(c, "select nextval('tickets')")
d = db_start(IO, CABINET)
ask(d, "select nextval('tickets'), (select count(*) from grown)")
used = bd_used(d["place"])
ask(d, "drop table towns")
print("in the place:", sorted(db_tables(d)), " pieces freed:", bd_used(d["place"]) < used)
e = db_start(IO, CABINET)
ask(e, "select * from towns")

print("-- a table that is still a text of the cabinet goes to the place when it is written")
old = {}
sql(old, "create table notes (what text)")
sql(old, "insert into notes (what) values ('made before there was a place')")
CAB["notes"] = table_text(old["notes"])
CAB["letter"] = "Dear Sir,\nthis is no table.\n"
f = db_start(IO, CABINET)
print("where:", db_where(f, "notes"), db_where(f, "people"), db_where(f, "nowhere"))
ask(f, "select what from notes")
ask(f, "insert into notes (what) values ('and after')")
print("where:", db_where(f, "notes"))
ask(f, "select * from letter")

print("-- a disk with no place: the cabinet, as before")
g = db_start(None, CABINET)
ask(g, "create table small (n integer)")
ask(g, "insert into small (n) values (1), (2)")
print("in the cabinet:", "small" in CAB, " in the place:", db_tables(g))
h = db_start(None, CABINET)
ask(h, "select sum(n) from small")
print("by hand:", db_put(h, "raw", "x") == 2, db_text(h, "raw"), db_text(h, "none"))

print("-- v3.3.16 (T154): the store takes the place over - the tables copied the first time, each compared")
SDISK = {}


def s_size():
    return 20000


def s_read(at, sectors):
    if at in SDISK:
        return SDISK[at]
    return ""


def s_write(at, text):
    SDISK[at] = text
    return (len(text) + 512) // 512


def s_seal(text):
    h = 4242
    for ch in text:
        h = ((h * 1099511) ^ ord(ch)) & 0xFFFFFFFFFFFF
    return str(h)


SIO = [s_size, s_read, s_write, s_seal]


def kept(root):
    # what the keeper hands Base (v3.3.17): the store's calls rooted at Base's own drawer
    d = st_open(SIO)
    return [lambda p, t, k: st_save(d, root + p, t, k), lambda p: st_load(d, root + p),
            lambda p: st_list(d, root + p), lambda p: st_kind(d, root + p), lambda p: st_drop(d, root + p),
            lambda: [st_used(d), st_size(d), d["gen"]]]


k = db_start(IO, CABINET, kept("base/"))
st = st_open(SIO)
print("copied:", sorted(db_tables(k)), st_load(st, "base/.from"))
ask(k, "select what from notes")
ask(k, "insert into notes (what) values ('in the store')")
k2 = db_start(IO, CABINET, kept("base/"))
print("a second start copies nothing again:", st_load(st_open(SIO), "base/.from"), sorted(db_tables(k2)))
ask(k2, "select what from notes")
print("in the store:", st_list(st_open(SIO), "base"))
