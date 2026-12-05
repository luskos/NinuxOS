# test/sqlite/sqlite_read_test.py - pyton/sqliteread.ptn tried under Python (v3.3.89, T108): a file made by
# Python's own sqlite3 (a tree of several levels, rows over many pages, UTF-8, reals, blobs, an INTEGER PRIMARY KEY,
# a column added later, WITHOUT ROWID left out), read back and carried into Base's own SQL (pyton/sql.ptn).
#   python test/sqlite/sqlite_read_test.py      (the files are made in a temporary folder)
import sqlite3, os, sys, tempfile
HERE = os.path.dirname(os.path.abspath(__file__))
P = os.path.join(HERE, "..", "..", "pyton", "sqliteread.ptn")
os.chdir(tempfile.mkdtemp())
f = "t.db"
if os.path.exists(f): os.remove(f)
c = sqlite3.connect(f)
c.execute("pragma page_size=1024")
c.execute('create table "People Here" (id integer primary key, name text, age int, w real, pic blob, note)')
c.execute("create table kv (k text primary key, v) without rowid")
c.execute("create table log (n integer primary key autoincrement, msg text, constraint x unique(msg))")
c.execute("create index ix on log(msg)")
rows = []
for i in range(1, 3001):
    rows.append((i * 3, "имя %d ü" % i, -i * 1000003 if i % 2 else i * 7, i / 3.0 - 500, bytes([i % 256, 0, 255]), None if i % 5 else "x" * (i % 4000)))
c.executemany("insert into \"People Here\" values (?,?,?,?,?,?)", rows)
c.execute("insert into log (msg) values ('a'), ('b'), (?)", ("long " * 2000,))
c.execute("insert into kv values ('a', 1)")
c.execute("alter table log add column extra")
c.commit(); c.close()
data = open(f, "rb").read()
g = {"peek": lambda a: data[a]}
exec(compile(open(P, encoding="utf-8").read(), P, "exec"), g)
r = g["sqlite_read"](0, len(data))
print(r["notes"])
for t in r["tables"]:
    print(t[0], t[1], len(t[2]), t[3])
pe = [t for t in r["tables"] if t[0] == "people_here"][0]
ok = True
for (exp, got) in zip(rows, pe[2]):
    want = [exp[0], exp[0], exp[1], exp[2], exp[3], chr(92) + "x" + exp[4].hex(), exp[5]]
    if got != want:
        ok = False; print("DIFF", want, got); break
print("people match:", ok and len(pe[2]) == 3000)
lg = [t for t in r["tables"] if t[0] == "log"][0]
print(lg[2][0], lg[2][2][2][:12], len(lg[2][2][2]))
# the whole road: the statements carried out by Base's own SQL
if os.path.exists("u.db"): os.remove("u.db")
c = sqlite3.connect("u.db")
c.execute("create table [order] (id integer primary key, [not] text, \"user\" text, x real, y)")
c.execute("create table id_test (id text, z)")
c.execute("create table empty (a)")
c.executemany("insert into [order] values (?,?,?,?,?)", [(10, "it's", "u", 1e-05, 2.5e20), (20, None, "ü\nline", -3.25, 1.0/3)])
c.execute("insert into id_test values ('abc', 1)")
c.commit(); c.close()
d2 = open("u.db", "rb").read()
g["peek"] = lambda a: d2[a]
r2 = g["sqlite_read"](0, len(d2))
sq = {}
exec(compile(open(os.path.join(HERE, "..", "..", "pyton", "sql.ptn"), encoding="utf-8").read(), "sql.ptn", "exec"), sq)
db = {}
for one in g["sqlite_statements"](r, ["people_here"]) + g["sqlite_statements"](r2, []):
    for s in one[1]:
        sq["sql"](db, s)
    print(one[0], one[2])
print(sq["sql"](db, "select * from order_ order by id")["rows"])
print(sq["sql"](db, "select * from id_test")["rows"], db["id_test"]["columns"])
print(sq["sql"](db, "select count(*) from people_here_")["rows"], sq["sql"](db, "select id, name, w, pic from people_here_ where id = 9")["rows"])
