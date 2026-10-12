# sql.py - SQL for PyTon: the language of PostgreSQL over the tables of the cabinet (NinuxOS v3.1.52; T108).
#
# The owner put the source of PostgreSQL beside the project: "so that we make a database as it should be for
# the system, basing it on this one; this will be Base." PostgreSQL itself cannot be carried over - it is a
# million and a half lines of C that stand on processes, shared memory and a file system, none of which this
# system has or wants. What is taken from it is what makes it PostgreSQL to the one who uses it: its
# language and what the language means (a comparison with NULL is neither true nor false; a text in single
# quotes, a doubled quote inside it; a name is not case sensitive; the messages when something is wrong).
# The engine under the language is ours and grows step by step. This is the first step:
#
#   from sql import sql
#   db = {}                          a database: a dict of tables (each as pyton/tables.py keeps it)
#   r = sql(db, "select name, age from people where age > 30 order by age desc limit 5")
#   r["columns"], r["rows"], r["note"]     ("SELECT 2", "INSERT 0 3" - as PostgreSQL says them)
#
# Statements: CREATE TABLE name (column [type], ...), DROP TABLE name, INSERT INTO name [(columns)] VALUES
# (...), (...), SELECT * | expressions [AS name] | COUNT(*) FROM name [WHERE ...] [ORDER BY column [DESC]]
# [LIMIT n], UPDATE name SET column = expression, ... [WHERE ...], DELETE FROM name [WHERE ...].
# Expressions: numbers, 'texts', NULL, TRUE, FALSE, columns, + - * / ||, = <> != < <= > >=, AND OR NOT,
# IS [NOT] NULL, LIKE with % and _, brackets.
# v3.1.54, as the owner decided (12 October 2026):
#   - a table is strict or free: CREATE TABLE name (...) STRICT holds every column to its kind (integer, real,
#     text, boolean ...; NULL always may be); without STRICT a column takes any value and its kind is only kept;
#   - transactions the simple way - one writer on a copy: BEGIN keeps the tables as they are, ROLLBACK puts
#     them back, COMMIT lets the copy go (START TRANSACTION, END and ABORT are the same words). A program that
#     writes the tables to the cabinet only after COMMIT has "all or nothing" on the disk too: an object of
#     the cabinet is written whole or not at all.
# Not yet (each is a step of its own): joins, GROUP BY and the other aggregates, indexes, savepoints.
# The file is plain PyTon and plain Python: pyton/test.py runs examples/sql_example.py by both.


def _sq_upper(s):
    out = ""
    for ch in s:
        c = ord(ch)
        if c >= 97 and c <= 122:
            c = c - 32
        out = out + chr(c)
    return out


def _sq_lower(s):
    out = ""
    for ch in s:
        c = ord(ch)
        if c >= 65 and c <= 90:
            c = c + 32
        out = out + chr(c)
    return out


def _sq_tokens(s):
    # the statement cut into pieces: ["w", NAME] a word, ["n", number], ["s", text], ["p", sign]
    out = []
    i = 0
    n = len(s)
    while i < n:
        ch = s[i]
        c = ord(ch)
        if ch in " \t\r\n":
            i = i + 1
        elif (c >= 65 and c <= 90) or (c >= 97 and c <= 122) or ch == "_":
            j = i
            while j < n and ((ord(s[j]) >= 65 and ord(s[j]) <= 90) or (ord(s[j]) >= 97 and ord(s[j]) <= 122) or (ord(s[j]) >= 48 and ord(s[j]) <= 57) or s[j] == "_"):
                j = j + 1
            out.append(["w", _sq_lower(s[i:j])])
            i = j
        elif c >= 48 and c <= 57:
            j = i
            dot = 0
            while j < n and ((ord(s[j]) >= 48 and ord(s[j]) <= 57) or (s[j] == "." and dot == 0)):
                if s[j] == ".":
                    dot = 1
                j = j + 1
            if dot == 1:
                out.append(["n", float(s[i:j])])
            else:
                out.append(["n", int(s[i:j])])
            i = j
        elif ch == "'":
            t = ""
            j = i + 1
            while True:
                if j >= n:
                    raise ValueError("unterminated quoted string")
                if s[j] == "'":
                    if j + 1 < n and s[j + 1] == "'":
                        t = t + "'"
                        j = j + 2
                        continue
                    break
                t = t + s[j]
                j = j + 1
            out.append(["s", t])
            i = j + 1
        else:
            two = s[i:i + 2]
            if two == "<>" or two == "!=" or two == "<=" or two == ">=" or two == "||":
                out.append(["p", two])
                i = i + 2
            elif ch in "(),*=<>+-/;":
                out.append(["p", ch])
                i = i + 1
            else:
                raise ValueError('syntax error at or near "' + ch + '"')
    out.append(["e", ""])
    return out


def _sq_is(p, kind, value):
    t = p[0][p[1]]
    return t[0] == kind and t[1] == value


def _sq_take(p, kind, value):
    if _sq_is(p, kind, value):
        p[1] = p[1] + 1
        return True
    return False


def _sq_near(p):
    t = p[0][p[1]]
    if t[0] == "e":
        raise ValueError("syntax error at end of input")
    raise ValueError('syntax error at or near "' + str(t[1]) + '"')


def _sq_need(p, kind, value):
    if not _sq_take(p, kind, value):
        _sq_near(p)


def _sq_name(p):
    t = p[0][p[1]]
    if t[0] != "w":
        _sq_near(p)
    p[1] = p[1] + 1
    return t[1]


def _sq_primary(p):
    t = p[0][p[1]]
    if t[0] == "n" or t[0] == "s":
        p[1] = p[1] + 1
        return ["v", t[1]]
    if _sq_take(p, "p", "("):
        e = _sq_or(p)
        _sq_need(p, "p", ")")
        return e
    if _sq_take(p, "p", "-"):
        return ["-", ["v", 0], _sq_primary(p)]
    if t[0] == "w":
        p[1] = p[1] + 1
        if t[1] == "null":
            return ["v", None]
        if t[1] == "true":
            return ["v", True]
        if t[1] == "false":
            return ["v", False]
        if t[1] == "count" and _sq_take(p, "p", "("):
            _sq_need(p, "p", "*")
            _sq_need(p, "p", ")")
            return ["count"]
        return ["c", t[1]]
    _sq_near(p)


def _sq_product(p):
    e = _sq_primary(p)
    while _sq_is(p, "p", "*") or _sq_is(p, "p", "/"):
        op = p[0][p[1]][1]
        p[1] = p[1] + 1
        e = [op, e, _sq_primary(p)]
    return e


def _sq_sum(p):
    e = _sq_product(p)
    while _sq_is(p, "p", "+") or _sq_is(p, "p", "-") or _sq_is(p, "p", "||"):
        op = p[0][p[1]][1]
        p[1] = p[1] + 1
        e = [op, e, _sq_product(p)]
    return e


def _sq_compare(p):
    e = _sq_sum(p)
    t = p[0][p[1]]
    if t[0] == "p" and (t[1] == "=" or t[1] == "<>" or t[1] == "!=" or t[1] == "<" or t[1] == "<=" or t[1] == ">" or t[1] == ">="):
        p[1] = p[1] + 1
        return [t[1], e, _sq_sum(p)]
    if _sq_take(p, "w", "is"):
        no = _sq_take(p, "w", "not")
        _sq_need(p, "w", "null")
        if no:
            return ["notnull", e]
        return ["isnull", e]
    if _sq_take(p, "w", "like"):
        return ["like", e, _sq_sum(p)]
    return e


def _sq_not(p):
    if _sq_take(p, "w", "not"):
        return ["not", _sq_not(p)]
    return _sq_compare(p)


def _sq_and(p):
    e = _sq_not(p)
    while _sq_take(p, "w", "and"):
        e = ["and", e, _sq_not(p)]
    return e


def _sq_or(p):
    e = _sq_and(p)
    while _sq_take(p, "w", "or"):
        e = ["or", e, _sq_and(p)]
    return e


def _sq_like(s, pat, i, j):
    # does the text from i on fit the pattern from j on (% any letters, _ one letter)
    while j < len(pat):
        ch = pat[j]
        if ch == "%":
            k = i
            while k <= len(s):
                if _sq_like(s, pat, k, j + 1):
                    return True
                k = k + 1
            return False
        if i >= len(s) or (ch != "_" and ch != s[i]):
            return False
        i = i + 1
        j = j + 1
    return i == len(s)


def _sq_value(e, row, t):
    # what an expression is worth for a row; None stands for NULL - "not known" - and spreads as PostgreSQL has it
    k = e[0]
    if k == "v":
        return e[1]
    if k == "c":
        if e[1] not in t["columns"]:
            raise ValueError('column "' + e[1] + '" does not exist')
        return row[e[1]]
    if k == "isnull":
        return _sq_value(e[1], row, t) is None
    if k == "notnull":
        return _sq_value(e[1], row, t) is not None
    if k == "not":
        a = _sq_value(e[1], row, t)
        if a is None:
            return None
        return not a
    if k == "and":
        a = _sq_value(e[1], row, t)
        b = _sq_value(e[2], row, t)
        if a is False or b is False:
            return False
        if a is None or b is None:
            return None
        return True
    if k == "or":
        a = _sq_value(e[1], row, t)
        b = _sq_value(e[2], row, t)
        if a is True or b is True:
            return True
        if a is None or b is None:
            return None
        return False
    if k == "count":
        raise ValueError("count(*) stands alone in what is selected")
    a = _sq_value(e[1], row, t)
    b = _sq_value(e[2], row, t)
    if a is None or b is None:
        return None
    if k == "||":
        return str(a) + str(b)
    if k == "like":
        return _sq_like(str(a), str(b), 0, 0)
    if isinstance(a, str) != isinstance(b, str):
        raise ValueError("operator does not exist: a text and a number cannot be set against each other with " + k)
    if k == "=":
        return a == b
    if k == "<>" or k == "!=":
        return a != b
    if k == "<":
        return a < b
    if k == "<=":
        return a <= b
    if k == ">":
        return a > b
    if k == ">=":
        return a >= b
    if isinstance(a, str):
        raise ValueError("operator does not exist: text " + k + " text")
    if k == "+":
        return a + b
    if k == "-":
        return a - b
    if k == "*":
        return a * b
    if b == 0:
        raise ValueError("division by zero")
    if isinstance(a, float) or isinstance(b, float):
        return a / b
    q = a // b
    if q < 0 and q * b != a:
        q = q + 1                       # whole numbers divide towards nought, as in PostgreSQL
    return q


def _sq_kind(kind):
    # the family of a column's kind: "i" whole numbers, "f" numbers, "s" texts, "b" true / false, "" anything
    if kind in ["integer", "int", "bigint", "smallint", "serial", "int4", "int8", "int2"]:
        return "i"
    if kind in ["real", "float", "double", "numeric", "decimal", "float4", "float8"]:
        return "f"
    if kind in ["text", "varchar", "char", "character", "name"]:
        return "s"
    if kind in ["boolean", "bool"]:
        return "b"
    return ""


def _sq_fit(t, c, v):
    # in a strict table a value must be of its column's kind (said as PostgreSQL says it)
    if v is None or "strict" not in t or not t["strict"]:
        return v
    k = _sq_kind(t["kinds"][c])
    is_b = v is True or v is False
    is_s = isinstance(v, str)
    is_f = isinstance(v, float)
    have = "integer"
    if is_b:
        have = "boolean"
    elif is_s:
        have = "text"
    elif is_f:
        have = "numeric"
    ok = k == ""
    if k == "i":
        ok = not is_b and not is_s and not is_f
    elif k == "f":
        ok = not is_b and not is_s
    elif k == "s":
        ok = is_s
    elif k == "b":
        ok = is_b
    if not ok:
        raise ValueError('column "' + c + '" is of type ' + t["kinds"][c] + " but expression is of type " + have)
    return v


def _sq_copy(db):
    # the tables as they are now, every row a row of its own
    out = {}
    for name in db:
        if name != "":
            t = db[name]
            rows = []
            for r in t["rows"]:
                new = {}
                for c in t["columns"]:
                    new[c] = r[c]
                rows.append(new)
            n = {"columns": t["columns"], "rows": rows, "next": t["next"]}
            if "kinds" in t:
                n["kinds"] = t["kinds"]
            if "strict" in t:
                n["strict"] = t["strict"]
            out[name] = n
    return out


def _sq_table(db, name):
    if name not in db:
        raise ValueError('relation "' + name + '" does not exist')
    return db[name]


def _sq_where(p):
    if _sq_take(p, "w", "where"):
        return _sq_or(p)
    return None


def _sq_chosen(t, cond):
    out = []
    for r in t["rows"]:
        if cond is None or _sq_value(cond, r, t) is True:
            out.append(r)
    return out


def _sq_before(a, b):
    # ORDER BY: NULL counts as larger than everything, as in PostgreSQL
    if a is None:
        return False
    if b is None:
        return True
    return a < b


def _sq_label(e):
    if e[0] == "c":
        return e[1]
    if e[0] == "count":
        return "count"
    return "?column?"


def sql(db, text):
    p = [_sq_tokens(text), 0]
    what = _sq_name(p)
    out = {"columns": [], "rows": [], "note": ""}
    if what == "create":
        _sq_need(p, "w", "table")
        name = _sq_name(p)
        if name in db:
            raise ValueError('relation "' + name + '" already exists')
        _sq_need(p, "p", "(")
        cols = ["id"]
        kinds = {"id": "serial"}
        while True:
            c = _sq_name(p)
            if c in cols:
                raise ValueError('column "' + c + '" specified more than once')
            kind = "any"
            if p[0][p[1]][0] == "w":
                kind = _sq_name(p)
                if _sq_take(p, "p", "("):           # varchar(40), numeric(8, 2): what stands in the brackets is passed over
                    while not _sq_take(p, "p", ")"):
                        if p[0][p[1]][0] == "e":
                            _sq_near(p)
                        p[1] = p[1] + 1
            cols.append(c)
            kinds[c] = kind
            if not _sq_take(p, "p", ","):
                break
        _sq_need(p, "p", ")")
        strict = _sq_take(p, "w", "strict")
        db[name] = {"columns": cols, "rows": [], "next": 1, "kinds": kinds, "strict": strict}
        out["note"] = "CREATE TABLE"
    elif what == "begin" or what == "start":
        if what == "start":
            _sq_need(p, "w", "transaction")
        if "" in db:
            out["note"] = "WARNING: there is already a transaction in progress"
        else:
            db[""] = _sq_copy(db)
            out["note"] = "BEGIN"
    elif what == "commit" or what == "end":
        if "" in db:
            db.pop("")
            out["note"] = "COMMIT"
        else:
            out["note"] = "WARNING: there is no transaction in progress"
    elif what == "rollback" or what == "abort":
        if "" in db:
            kept = db.pop("")
            names = []
            for name in db:
                names.append(name)
            for name in names:
                db.pop(name)
            for name in kept:
                db[name] = kept[name]
            out["note"] = "ROLLBACK"
        else:
            out["note"] = "WARNING: there is no transaction in progress"
    elif what == "drop":
        _sq_need(p, "w", "table")
        name = _sq_name(p)
        _sq_table(db, name)
        db.pop(name)
        out["note"] = "DROP TABLE"
    elif what == "insert":
        _sq_need(p, "w", "into")
        t = _sq_table(db, _sq_name(p))
        cols = []
        if _sq_take(p, "p", "("):
            while True:
                c = _sq_name(p)
                if c not in t["columns"]:
                    raise ValueError('column "' + c + '" does not exist')
                cols.append(c)
                if not _sq_take(p, "p", ","):
                    break
            _sq_need(p, "p", ")")
        else:
            cols = t["columns"][1:]
        _sq_need(p, "w", "values")
        added = 0
        while True:
            _sq_need(p, "p", "(")
            vals = []
            while True:
                vals.append(_sq_value(_sq_or(p), {}, {"columns": []}))
                if not _sq_take(p, "p", ","):
                    break
            _sq_need(p, "p", ")")
            if len(vals) != len(cols):
                raise ValueError("INSERT has " + str(len(vals)) + " values for " + str(len(cols)) + " columns")
            row = {}
            for c in t["columns"]:
                row[c] = None
            i = 0
            while i < len(cols):
                row[cols[i]] = _sq_fit(t, cols[i], vals[i])
                i = i + 1
            if row["id"] is None:
                row["id"] = t["next"]
            if row["id"] >= t["next"]:
                t["next"] = row["id"] + 1
            t["rows"].append(row)
            added = added + 1
            if not _sq_take(p, "p", ","):
                break
        out["note"] = "INSERT 0 " + str(added)
    elif what == "select":
        exprs = []
        names = []
        star = _sq_take(p, "p", "*")
        while not star:
            e = _sq_or(p)
            label = _sq_label(e)
            if _sq_take(p, "w", "as"):
                label = _sq_name(p)
            exprs.append(e)
            names.append(label)
            if not _sq_take(p, "p", ","):
                break
        _sq_need(p, "w", "from")
        t = _sq_table(db, _sq_name(p))
        rows = _sq_chosen(t, _sq_where(p))
        if _sq_take(p, "w", "order"):
            _sq_need(p, "w", "by")
            c = _sq_name(p)
            if c not in t["columns"]:
                raise ValueError('column "' + c + '" does not exist')
            down = _sq_take(p, "w", "desc")
            if not down:
                _sq_take(p, "w", "asc")
            i = 1
            while i < len(rows):
                r = rows[i]
                j = i - 1
                while j >= 0 and _sq_before(r[c], rows[j][c]):
                    rows[j + 1] = rows[j]
                    j = j - 1
                rows[j + 1] = r
                i = i + 1
            if down:
                back = []
                i = len(rows) - 1
                while i >= 0:
                    back.append(rows[i])
                    i = i - 1
                rows = back
        if _sq_take(p, "w", "limit"):
            n = p[0][p[1]]
            if n[0] != "n":
                _sq_near(p)
            p[1] = p[1] + 1
            rows = rows[0:n[1]]
        if star:
            for c in t["columns"]:
                exprs.append(["c", c])
                names.append(c)
        out["columns"] = names
        if len(exprs) == 1 and exprs[0][0] == "count":
            out["rows"].append([len(rows)])
        else:
            for r in rows:
                line = []
                for e in exprs:
                    line.append(_sq_value(e, r, t))
                out["rows"].append(line)
        out["note"] = "SELECT " + str(len(out["rows"]))
    elif what == "update":
        t = _sq_table(db, _sq_name(p))
        _sq_need(p, "w", "set")
        cols = []
        exprs = []
        while True:
            c = _sq_name(p)
            if c not in t["columns"]:
                raise ValueError('column "' + c + '" does not exist')
            _sq_need(p, "p", "=")
            cols.append(c)
            exprs.append(_sq_or(p))
            if not _sq_take(p, "p", ","):
                break
        rows = _sq_chosen(t, _sq_where(p))
        for r in rows:
            new = []
            i = 0
            for e in exprs:
                new.append(_sq_fit(t, cols[i], _sq_value(e, r, t)))        # every new value from the row as it was
                i = i + 1
            i = 0
            while i < len(cols):
                r[cols[i]] = new[i]
                i = i + 1
        out["note"] = "UPDATE " + str(len(rows))
    elif what == "delete":
        _sq_need(p, "w", "from")
        t = _sq_table(db, _sq_name(p))
        gone = _sq_chosen(t, _sq_where(p))
        kept = []
        for r in t["rows"]:
            if r not in gone:
                kept.append(r)
        t["rows"] = kept
        out["note"] = "DELETE " + str(len(gone))
    else:
        p[1] = 0
        _sq_near(p)
    _sq_take(p, "p", ";")
    if p[0][p[1]][0] != "e":
        _sq_near(p)
    return out
