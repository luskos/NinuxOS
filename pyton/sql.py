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
# v3.1.62: SELECT grown - several tables joined (FROM a [x] JOIN b [y] ON ..., LEFT JOIN; a column said as
#   x.name, or plainly where only one table has it), groups (GROUP BY ..., HAVING ...) with count(*), count(x),
#   sum, avg, min, max; DISTINCT; ORDER BY several things, each ASC or DESC, a thing being a column, a name
#   given with AS, or any expression; OFFSET.
# v3.1.63: indexes and the rules of a column.
#   CREATE [UNIQUE] INDEX [name] ON table (column), DROP INDEX name; in CREATE TABLE a column may say NOT NULL,
#   UNIQUE, PRIMARY KEY (which is both). An index is the column's values kept in order, found by halving -
#   the work PostgreSQL's B-tree does; it is put in order anew after the table was changed, when next asked.
#   It answers WHERE column = value (alone or among ANDs) for SELECT, UPDATE and DELETE, and a join's
#   ON a.x = b.y when b.y has one - the partners are looked up instead of every row being tried.
#   EXPLAIN SELECT ... says which way each table is read: "Index Scan using NAME on TABLE" or "Seq Scan on TABLE".
#   A unique index refuses a second row with the same value (NULL may come many times), a NOT NULL column an
#   empty one - in PostgreSQL's words - and the statement that tried leaves the table as it was.
# v3.1.64: a SELECT inside a statement - (select ...) as one value, x [NOT] IN (select ...), x [NOT] IN (a, b, c),
#   EXISTS (select ...) - worked out once, before the statement it stands in (one that looks at the row outside
#   it, "correlated", is not made yet); UNION and UNION ALL; ALTER TABLE name ADD [COLUMN] c [kind] | DROP
#   [COLUMN] c | RENAME [COLUMN] a TO b | RENAME TO name.
# v3.1.66: CASE [x] WHEN ... THEN ... [ELSE ...] END; [NOT] BETWEEN a AND b; NOT LIKE, ILIKE; the functions upper
#   lower length char_length substr substring trim btrim ltrim rtrim replace strpos left right repeat reverse
#   concat abs sign mod floor ceil ceiling round trunc coalesce nullif greatest least; TRUNCATE [TABLE] a, b;
#   SAVEPOINT name, ROLLBACK TO [SAVEPOINT] name, RELEASE [SAVEPOINT] name (the savepoints are a list under ""
#   inside the transaction's copy).
# v3.1.67: CREATE VIEW name AS SELECT ..., DROP VIEW (a view is a table of one row, the text of its SELECT,
#   marked "view"; a SELECT that names it carries that SELECT out; INSERT, UPDATE, DELETE and the rest refuse it);
#   INSERT ... SELECT; SELECT with no FROM; ORDER BY 2 (a column of the answer by its place).
# v3.1.70: a SELECT inside a statement may look at the row outside it ("correlated"): one that names a column it
#   has not is not carried out when read, but anew for every row of the statement it stands in (the node "sub";
#   the outer row and its source ride in p[3] and become src["outer"], where a column not found is looked for).
# v3.1.71: a column's DEFAULT expression and CHECK (expression) - kept as text in t["defaults"] and t["checks"],
#   read when a row is added or changed; INSERT ... ON CONFLICT DO NOTHING; RETURNING * | expressions after
#   INSERT, UPDATE and DELETE.
# v3.1.73: a column's REFERENCES other [(column)] [ON DELETE RESTRICT | CASCADE | SET NULL] - t["refs"] in the table
#   that points, t["kids"] (names) in the one pointed at, so that a DELETE there knows whom to ask - and a table
#   not fetched yet is named in the refusal 'relation "x" does not exist', on which Base fetches it and asks again.
# v3.1.74: dates - a date is a text written 2026-10-12, a moment 2026-10-12 17:05:09 (so they compare and sort as
#   they are): now() current_timestamp current_date current_time (the clock is handed to sql() with the statement),
#   date + days, date - days, date - date, extract(part from x), date_part('part', x) for year month day hour
#   minute second dow doy epoch, date_trunc('year' | 'month' | 'day', x), make_date(y, m, d).
#   Sequences - CREATE SEQUENCE name [START [WITH] n] [INCREMENT [BY] n], DROP SEQUENCE, nextval('s'), currval('s'),
#   setval('s', n): a table of one row marked "seq", so it is kept like any table.
# Not yet (each is a step of its own): indexes for < and >, indexes of
# several columns. ORDER BY and LIMIT after a UNION belong to its last SELECT here, to the whole in PostgreSQL.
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
            elif ch in "(),*=<>+-/;.":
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


def _sq_two(n):
    if n < 10:
        return "0" + str(n)
    return str(n)


def _sq_is_date(v):
    return isinstance(v, str) and len(v) >= 10 and v[4] == "-" and v[7] == "-"


def _sq_ymd(v):
    # the year, the month and the day of a date written 2026-10-12 (what follows the day is not looked at)
    v = str(v)
    ok = len(v) >= 10 and v[4] == "-" and v[7] == "-"
    if ok:
        for i in [0, 1, 2, 3, 5, 6, 8, 9]:
            c = ord(v[i])
            if c < 48 or c > 57:
                ok = False
    if ok:
        out = [int(v[0:4]), int(v[5:7]), int(v[8:10])]
        if out[1] >= 1 and out[1] <= 12 and out[2] >= 1 and out[2] <= 31:
            return out
    raise ValueError('invalid input syntax for type date: "' + v + '"')


def _sq_days(y, m, d):
    # the days from 1 January 1970 to that day
    a = (14 - m) // 12
    yy = y + 4800 - a
    mm = m + 12 * a - 3
    return d + (153 * mm + 2) // 5 + 365 * yy + yy // 4 - yy // 100 + yy // 400 - 32045 - 2440588


def _sq_day_text(n):
    # ... and the day that many days after 1 January 1970, written 2026-10-12
    a = n + 2440588 + 32044
    b = (4 * a + 3) // 146097
    c = a - 146097 * b // 4
    d = (4 * c + 3) // 1461
    e = c - 1461 * d // 4
    m = (5 * e + 2) // 153
    day = e - (153 * m + 2) // 5 + 1
    month = m + 3 - 12 * (m // 10)
    year = 100 * b + d - 4800 + m // 10
    return str(year) + "-" + _sq_two(month) + "-" + _sq_two(day)


def _sq_date_fn(name, a):
    n = len(a)
    if name == "make_date":
        if n != 3:
            raise ValueError("function make_date does not exist")
        return _sq_day_text(_sq_days(a[0], a[1], a[2]))
    if n != 2:
        raise ValueError("function " + name + " does not exist")
    part = _sq_lower(str(a[0]))
    v = str(a[1])
    d = _sq_ymd(v)
    if name == "date_trunc":
        if part == "year":
            return str(d[0]) + "-01-01"
        if part == "month":
            return v[0:8] + "01"
        if part == "day":
            return v[0:10]
        raise ValueError('unit "' + part + '" not recognized')
    if part == "year":
        return d[0]
    if part == "month":
        return d[1]
    if part == "day":
        return d[2]
    if part == "hour" or part == "minute" or part == "second":
        if len(v) < 19:
            return 0
        if part == "hour":
            return int(v[11:13])
        if part == "minute":
            return int(v[14:16])
        return int(v[17:19])
    days = _sq_days(d[0], d[1], d[2])
    if part == "dow":                   # Sunday is 0
        x = days + 4
        return x - 7 * (x // 7)
    if part == "doy":
        return days - _sq_days(d[0], 1, 1) + 1
    if part == "epoch":
        return days * 86400
    raise ValueError('unit "' + part + '" not recognized')


def _sq_is_fn(name):
    return name in ["upper", "lower", "length", "char_length", "substr", "substring", "trim", "btrim", "ltrim", "rtrim",
                    "replace", "strpos", "left", "right", "repeat", "reverse", "concat", "abs", "sign", "mod", "floor",
                    "ceil", "ceiling", "round", "trunc", "coalesce", "nullif", "greatest", "least",
                    "date_part", "date_trunc", "make_date"]


def _sq_strip(x, chars, front, back):
    a = 0
    b = len(x)
    if front:
        while a < b and x[a] in chars:
            a = a + 1
    if back:
        while b > a and x[b - 1] in chars:
            b = b - 1
    return x[a:b]


def _sq_fn(name, a):
    # a function of PostgreSQL worked out over its values (None: NULL)
    n = len(a)
    if name == "coalesce":
        for v in a:
            if v is not None:
                return v
        return None
    if name == "concat":
        x = ""
        for v in a:
            if v is not None:
                x = x + str(v)
        return x
    if name == "greatest" or name == "least":
        best = None
        for v in a:
            if v is not None:
                if best is None:
                    best = v
                elif name == "greatest" and v > best:
                    best = v
                elif name == "least" and v < best:
                    best = v
        return best
    if n == 0 or (n < 2 and name in ["nullif", "replace", "strpos", "left", "right", "repeat", "mod"]) or (n < 3 and name == "replace"):
        raise ValueError("function " + name + " does not exist")
    if name == "nullif":
        if a[0] is not None and a[1] is not None and isinstance(a[0], str) == isinstance(a[1], str) and a[0] == a[1]:
            return None
        return a[0]
    for v in a:
        if v is None:
            return None
    if name == "date_part" or name == "date_trunc" or name == "make_date":
        return _sq_date_fn(name, a)
    x = a[0]
    if name in ["abs", "sign", "mod", "floor", "ceil", "ceiling", "round", "trunc"]:
        if isinstance(x, str):
            raise ValueError("function " + name + "(text) does not exist")
        if name == "abs":
            if x < 0:
                return 0 - x
            return x
        if name == "sign":
            if x < 0:
                return -1
            if x > 0:
                return 1
            return 0
        if name == "mod":
            if a[1] == 0:
                raise ValueError("division by zero")
            q = x // a[1]
            if q < 0 and q * a[1] != x:
                q = q + 1
            return x - q * a[1]
        whole = int(x)                  # towards nought
        if name == "trunc" or whole == x:
            return whole
        if name == "floor":
            if x < 0:
                return whole - 1
            return whole
        if name == "ceil" or name == "ceiling":
            if x > 0:
                return whole + 1
            return whole
        if n > 1 and a[1] > 0:          # round(x, places)
            scale = 1
            i = 0
            while i < a[1]:
                scale = scale * 10
                i = i + 1
            if x < 0:
                return (0 - int(0.5 - x * scale)) / scale
            return int(x * scale + 0.5) / scale
        if x < 0:
            return 0 - int(0.5 - x)
        return int(x + 0.5)
    x = str(x)
    if name == "upper":
        return _sq_upper(x)
    if name == "lower":
        return _sq_lower(x)
    if name == "length" or name == "char_length":
        return len(x)
    if name == "substr" or name == "substring":
        if n < 2:
            raise ValueError("function " + name + " does not exist")
        start = a[1] - 1
        end = len(x)
        if n > 2:
            if a[2] < 0:
                raise ValueError("negative substring length not allowed")
            end = start + a[2]
        if start < 0:
            start = 0
        if end < start:
            end = start
        return x[start:end]
    if name == "trim" or name == "btrim" or name == "ltrim" or name == "rtrim":
        chars = " "
        if n > 1:
            chars = str(a[1])
        return _sq_strip(x, chars, name != "rtrim", name != "ltrim")
    if name == "reverse":
        out = ""
        for ch in x:
            out = ch + out
        return out
    y = a[1]
    if name == "left":
        if y < 0:
            y = len(x) + y
            if y < 0:
                y = 0
        return x[0:y]
    if name == "right":
        if y < 0:
            y = len(x) + y
            if y < 0:
                y = 0
        if y > len(x):
            y = len(x)
        return x[len(x) - y:]
    if name == "repeat":
        out = ""
        i = 0
        while i < y:
            out = out + x
            i = i + 1
        return out
    y = str(y)
    if name == "strpos":
        i = 0
        while i + len(y) <= len(x):
            if x[i:i + len(y)] == y:
                return i + 1
            i = i + 1
        return 0
    z = str(a[2])                       # replace
    if len(y) == 0:
        return x
    out = ""
    i = 0
    while i < len(x):
        if x[i:i + len(y)] == y:
            out = out + z
            i = i + len(y)
        else:
            out = out + x[i]
            i = i + 1
    return out


def _sq_case(p):
    # CASE [x] WHEN ... THEN ... [ELSE ...] END: ["case", condition, value, condition, value ..., the ELSE]
    e = ["case"]
    base = None
    if not _sq_is(p, "w", "when"):
        base = _sq_or(p)
    while _sq_take(p, "w", "when"):
        c = _sq_or(p)
        if base is not None:
            c = ["=", base, c]
        _sq_need(p, "w", "then")
        e.append(c)
        e.append(_sq_or(p))
    if len(e) == 1:
        _sq_near(p)
    if _sq_take(p, "w", "else"):
        e.append(_sq_or(p))
    else:
        e.append(["v", None])
    _sq_need(p, "w", "end")
    return e


def _sq_sub(p):
    # a SELECT in brackets, the word SELECT taken: [its answer, 0] - or, if it names a column it has not (one of
    # the statement it stands in), [None, where it begins]: it is then carried out anew for every row outside it
    start = p[1]
    msg = ""
    r = None
    try:
        r = _sq_select(p[2], p, False)
    except ValueError as err:
        msg = str(err)
    if r is not None:
        return [r, 0]
    a = 'column "'
    b = '" does not exist'
    if not (len(msg) > len(a) + len(b) and msg[0:len(a)] == a and msg[len(msg) - len(b):] == b):
        raise ValueError(msg)
    depth = 0
    i = start
    while True:
        tk = p[0][i]
        if tk[0] == "e":
            raise ValueError(msg)
        if tk[0] == "p" and tk[1] == "(":
            depth = depth + 1
        if tk[0] == "p" and tk[1] == ")":
            if depth == 0:
                break
            depth = depth - 1
        i = i + 1
    p[1] = i
    return [None, start]


def _sq_one(r):
    if len(r["columns"]) != 1:
        raise ValueError("subquery must return only one column")
    if len(r["rows"]) > 1:
        raise ValueError("more than one row returned by a subquery used as an expression")
    if len(r["rows"]) == 0:
        return None
    return r["rows"][0][0]


def _sq_primary(p):
    t = p[0][p[1]]
    if t[0] == "n" or t[0] == "s":
        p[1] = p[1] + 1
        return ["v", t[1]]
    if _sq_take(p, "p", "("):
        if _sq_take(p, "w", "select"):  # a SELECT as one value
            got = _sq_sub(p)
            _sq_need(p, "p", ")")
            if got[0] is None:
                return ["sub", ["v", "one"], ["v", p[0]], ["v", got[1]], ["v", p[2]]]
            return ["v", _sq_one(got[0])]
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
        if t[1] == "exists" and _sq_take(p, "p", "("):
            _sq_need(p, "w", "select")
            got = _sq_sub(p)
            _sq_need(p, "p", ")")
            if got[0] is None:
                return ["sub", ["v", "exists"], ["v", p[0]], ["v", got[1]], ["v", p[2]]]
            return ["v", len(got[0]["rows"]) > 0]
        if (t[1] == "count" or t[1] == "sum" or t[1] == "avg" or t[1] == "min" or t[1] == "max") and _sq_take(p, "p", "("):
            if t[1] == "count" and _sq_take(p, "p", "*"):
                _sq_need(p, "p", ")")
                return ["agg", "count", ["v", 1]]
            e = _sq_or(p)
            _sq_need(p, "p", ")")
            return ["agg", t[1], e]
        if t[1] == "case":
            return _sq_case(p)
        if t[1] in ["now", "current_timestamp", "localtimestamp", "current_date", "current_time"]:
            if _sq_take(p, "p", "("):
                _sq_need(p, "p", ")")
            if " " not in p[2]:
                raise ValueError("the clock is not known here: sql(db, text, [year, month, day, hour, minute, second])")
            c = p[2][" "]
            day = str(c[0]) + "-" + _sq_two(c[1]) + "-" + _sq_two(c[2])
            hour = _sq_two(c[3]) + ":" + _sq_two(c[4]) + ":" + _sq_two(c[5])
            if t[1] == "current_date":
                return ["v", day]
            if t[1] == "current_time":
                return ["v", hour]
            return ["v", day + " " + hour]
        if t[1] == "extract" and _sq_take(p, "p", "("):        # extract(year from x) is date_part('year', x)
            part = _sq_name(p)
            _sq_need(p, "w", "from")
            e = ["fn", ["v", "date_part"], ["v", part], _sq_or(p)]
            _sq_need(p, "p", ")")
            return e
        if (t[1] == "nextval" or t[1] == "currval" or t[1] == "setval") and _sq_take(p, "p", "("):
            e = ["seq", ["v", t[1]], ["v", p[2]]]
            while True:
                e.append(_sq_or(p))
                if not _sq_take(p, "p", ","):
                    break
            _sq_need(p, "p", ")")
            return e
        if _sq_is(p, "p", "("):
            if not _sq_is_fn(t[1]):
                raise ValueError("function " + t[1] + " does not exist")
            p[1] = p[1] + 1
            e = ["fn", ["v", t[1]]]
            if not _sq_take(p, "p", ")"):
                while True:
                    e.append(_sq_or(p))
                    if not _sq_take(p, "p", ","):
                        break
                _sq_need(p, "p", ")")
            return e
        if _sq_take(p, "p", "."):
            return ["c", t[1] + "." + _sq_name(p)]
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
    no = False
    if _sq_is(p, "w", "not") and p[1] + 1 < len(p[0]):
        nxt = p[0][p[1] + 1]
        if nxt[0] == "w" and (nxt[1] == "in" or nxt[1] == "like" or nxt[1] == "ilike" or nxt[1] == "between"):
            p[1] = p[1] + 1
            no = True
    if _sq_take(p, "w", "like"):
        e = ["like", e, _sq_sum(p)]
        if no:
            e = ["not", e]
        return e
    if _sq_take(p, "w", "ilike"):       # LIKE that does not tell large letters from small
        e = ["like", ["fn", ["v", "lower"], e], ["fn", ["v", "lower"], _sq_sum(p)]]
        if no:
            e = ["not", e]
        return e
    if _sq_take(p, "w", "between"):
        low = _sq_sum(p)
        _sq_need(p, "w", "and")
        e = ["and", [">=", e, low], ["<=", e, _sq_sum(p)]]
        if no:
            e = ["not", e]
        return e
    if _sq_take(p, "w", "in"):
        _sq_need(p, "p", "(")
        vals = []
        later = None
        if _sq_take(p, "w", "select"):
            got = _sq_sub(p)
            if got[0] is None:
                later = ["sub", ["v", "list"], ["v", p[0]], ["v", got[1]], ["v", p[2]]]
            else:
                r = got[0]
                if len(r["columns"]) != 1:
                    raise ValueError("subquery has too many columns")
                for line in r["rows"]:
                    vals.append(line[0])
        else:
            while True:
                vals.append(_sq_value(_sq_or(p), {}, {"columns": []}))
                if not _sq_take(p, "p", ","):
                    break
        _sq_need(p, "p", ")")
        if later is None:
            later = ["v", vals]
        e = ["in", e, later]
        if no:
            e = ["not", e]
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
        if "amb" in t and e[1] in t["amb"]:
            raise ValueError('column reference "' + e[1] + '" is ambiguous')
        if e[1] not in t["columns"]:
            if "outer" in t:            # a SELECT inside another: the row of the one outside is looked at
                return _sq_value(e, t["outer"][0], t["outer"][1])
            raise ValueError('column "' + e[1] + '" does not exist')
        return row[e[1]]
    if k == "seq":                      # nextval('s'), currval('s'), setval('s', n): the sequence is a table of one row
        name = _sq_value(e[3], row, t)
        st = _sq_table(e[2][1], str(name))
        if "seq" not in st or not st["seq"]:
            raise ValueError('"' + str(name) + '" is not a sequence')
        one = st["rows"][0]
        if e[1][1] == "nextval":
            if one["called"] == 1:
                one["value"] = one["value"] + one["step"]
            one["called"] = 1
        elif e[1][1] == "setval":
            if len(e) < 5:
                raise ValueError("function setval does not exist")
            one["value"] = _sq_value(e[4], row, t)
            one["called"] = 1
        elif one["called"] != 1:
            raise ValueError('currval of sequence "' + str(name) + '" is not yet defined in this session')
        return one["value"]
    if k == "sub":                      # a SELECT that looks at this row: carried out for it
        r = _sq_select(e[4][1], [e[2][1], e[3][1], e[4][1], [row, t]], False)
        if e[1][1] == "one":
            return _sq_one(r)
        if e[1][1] == "exists":
            return len(r["rows"]) > 0
        if len(r["columns"]) != 1:
            raise ValueError("subquery has too many columns")
        vals = []
        for line in r["rows"]:
            vals.append(line[0])
        return vals
    if k == "agg":
        raise ValueError("aggregate functions are not allowed here")
    if k == "in":                       # found: true; not found: false - or "not known" if a NULL was among them
        a = _sq_value(e[1], row, t)
        if a is None:
            return None
        unknown = False
        for v in _sq_value(e[2], row, t):
            if v is None:
                unknown = True
            elif isinstance(v, str) == isinstance(a, str) and v == a:
                return True
        if unknown:
            return None
        return False
    if k == "case":
        i = 1
        while i + 1 < len(e):
            if _sq_value(e[i], row, t) is True:
                return _sq_value(e[i + 1], row, t)
            i = i + 2
        return _sq_value(e[len(e) - 1], row, t)
    if k == "fn":
        a = []
        for part in e[2:]:
            a.append(_sq_value(part, row, t))
        return _sq_fn(e[1][1], a)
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
    a = _sq_value(e[1], row, t)
    b = _sq_value(e[2], row, t)
    if a is None or b is None:
        return None
    if k == "||":
        return str(a) + str(b)
    if k == "like":
        return _sq_like(str(a), str(b), 0, 0)
    if k == "+" or k == "-":            # a date and a number of days; a date less a date
        if _sq_is_date(a) and not isinstance(b, str):
            d = _sq_ymd(a)
            n = _sq_days(d[0], d[1], d[2])
            if k == "+":
                return _sq_day_text(n + b)
            return _sq_day_text(n - b)
        if k == "+" and _sq_is_date(b) and not isinstance(a, str):
            d = _sq_ymd(b)
            return _sq_day_text(_sq_days(d[0], d[1], d[2]) + a)
        if k == "-" and _sq_is_date(a) and _sq_is_date(b):
            d = _sq_ymd(a)
            f = _sq_ymd(b)
            return _sq_days(d[0], d[1], d[2]) - _sq_days(f[0], f[1], f[2])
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
    if kind in ["text", "varchar", "char", "character", "name", "date", "timestamp", "time", "timestamptz"]:
        return "s"
    if kind in ["boolean", "bool"]:
        return "b"
    return ""


def _sq_less(a, b):
    # the order an index keeps: numbers before texts (NULL is not in an index)
    sa = isinstance(a, str)
    sb = isinstance(b, str)
    if sa != sb:
        return sb
    return a < b


def _sq_ix_sorted(pairs):
    # [value, row] pairs put in order by merging
    n = len(pairs)
    if n < 2:
        return pairs
    a = _sq_ix_sorted(pairs[0:n // 2])
    b = _sq_ix_sorted(pairs[n // 2:])
    out = []
    i = 0
    j = 0
    while i < len(a) and j < len(b):
        if _sq_less(b[j][0], a[i][0]):
            out.append(b[j])
            j = j + 1
        else:
            out.append(a[i])
            i = i + 1
    while i < len(a):
        out.append(a[i])
        i = i + 1
    while j < len(b):
        out.append(b[j])
        j = j + 1
    return out


def _sq_ix_get(t, col):
    # the column's values in order, made when first asked for after a change
    if "ix" not in t:
        t["ix"] = {}
    if col not in t["ix"]:
        pairs = []
        for r in t["rows"]:
            if r[col] is not None:
                pairs.append([r[col], r])
        t["ix"][col] = _sq_ix_sorted(pairs)
    return t["ix"][col]


def _sq_ix_find(t, col, v):
    # the rows whose column is v: by halving
    out = []
    if v is None:
        return out
    lst = _sq_ix_get(t, col)
    lo = 0
    hi = len(lst)
    while lo < hi:
        mid = (lo + hi) // 2
        if _sq_less(lst[mid][0], v):
            lo = mid + 1
        else:
            hi = mid
    while lo < len(lst) and lst[lo][0] == v:
        out.append(lst[lo][1])
        lo = lo + 1
    return out


def _sq_ix_name(t, col):
    if "indexes" in t:
        for ix in t["indexes"]:
            if ix[1] == col:
                return ix[0]
    return ""


def _sq_unique(t):
    # after a change: the name of a unique index that holds a value twice, or ""
    t["ix"] = {}
    if "indexes" in t:
        for ix in t["indexes"]:
            if ix[2]:
                lst = _sq_ix_get(t, ix[1])
                i = 1
                while i < len(lst):
                    if lst[i][0] == lst[i - 1][0]:
                        return ix[0]
                    i = i + 1
    return ""


def _sq_col_of(name, t, alias):
    # the column of this table that the name means, or ""
    if name in t["columns"]:
        return name
    pre = alias + "."
    if len(name) > len(pre) and name[0:len(pre)] == pre and name[len(pre):] in t["columns"]:
        return name[len(pre):]
    return ""


def _sq_eq(cond, t, alias):
    # [column, value] if the condition (alone or among ANDs) says an indexed column = a value
    if cond is None:
        return None
    if cond[0] == "and":
        a = _sq_eq(cond[1], t, alias)
        if a is not None:
            return a
        return _sq_eq(cond[2], t, alias)
    if cond[0] == "=":
        for n in [1, 2]:
            x = cond[n]
            y = cond[3 - n]
            if x[0] == "c" and y[0] == "v":
                col = _sq_col_of(x[1], t, alias)
                if col != "" and _sq_ix_name(t, col) != "":
                    return [col, y[1]]
    return None


def _sq_pick(t, cond, plan, tname, alias):
    # the rows worth looking at: those an index gives, or all
    eq = _sq_eq(cond, t, alias)
    if eq is not None:
        plan.append("Index Scan using " + _sq_ix_name(t, eq[0]) + " on " + tname)
        return _sq_ix_find(t, eq[0], eq[1])
    plan.append("Seq Scan on " + tname)
    return t["rows"]


def _sq_fit(t, c, v):
    # in a strict table a value must be of its column's kind (said as PostgreSQL says it)
    if v is None and "notnull" in t and c in t["notnull"]:
        raise ValueError('null value in column "' + c + '" violates not-null constraint')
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
        if name != "" and name != " ":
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
            if "view" in t:
                n["view"] = t["view"]
            if "seq" in t:
                n["seq"] = t["seq"]
            if "defaults" in t:
                n["defaults"] = t["defaults"]
            if "refs" in t:
                n["refs"] = t["refs"]
            if "kids" in t:
                n["kids"] = []
                for kid in t["kids"]:
                    n["kids"].append(kid)
            if "checks" in t:
                n["checks"] = t["checks"]
            if "notnull" in t:
                n["notnull"] = t["notnull"]
            if "indexes" in t:
                n["indexes"] = []
                for ix in t["indexes"]:
                    n["indexes"].append(ix)
            out[name] = n
    return out


def _sq_table(db, name):
    if name not in db:
        raise ValueError('relation "' + name + '" does not exist')
    return db[name]


def _sq_untok(toks, a, b):
    # the words a .. b - 1 of a statement as a text again (a DEFAULT, a CHECK: kept as text, read when needed)
    s = ""
    i = a
    while i < b:
        tk = toks[i]
        if s != "":
            s = s + " "
        if tk[0] == "s":
            q = ""
            for ch in tk[1]:
                if ord(ch) == 39:
                    q = q + "''"
                else:
                    q = q + ch
            s = s + "'" + q + "'"
        else:
            s = s + str(tk[1])
        i = i + 1
    return s


def _sq_same(a, b):
    return isinstance(a, str) == isinstance(b, str) and a == b


def _sq_fk_ready(db, t):
    # the tables this one points at have to be there before a row is touched
    if "refs" in t:
        for r in t["refs"]:
            _sq_table(db, r[1])
    return 0


def _sq_check(db, t, name, row):
    # the CHECK or the FOREIGN KEY this row breaks, as PostgreSQL says it - or ""
    if "checks" in t:
        for ck in t["checks"]:
            if _sq_value(_sq_or([_sq_tokens(ck[1]), 0, db]), row, t) is False:
                return 'new row for relation "' + name + '" violates check constraint "' + ck[0] + '"'
    if "refs" in t:
        for r in t["refs"]:
            v = row[r[0]]
            if v is not None:
                found = False
                for o in db[r[1]]["rows"]:
                    if _sq_same(o[r[2]], v):
                        found = True
                if not found:
                    return 'insert or update on table "' + name + '" violates foreign key constraint "' + name + "_" + r[0] + '_fkey"'
    return ""


def _sq_kids(db, name, t, gone):
    # rows are about to leave a table others point at: refused, or the rows that point go too, or point at nothing
    if "kids" not in t or len(gone) == 0:
        return 0
    for kid in t["kids"]:
        _sq_table(db, kid)
    plan = []
    for kid in t["kids"]:
        kt = db[kid]
        if "refs" in kt:
            for r in kt["refs"]:
                if r[1] == name:
                    hit = []
                    for row in kt["rows"]:
                        v = row[r[0]]
                        found = False
                        if v is not None:
                            for g in gone:
                                if _sq_same(g[r[2]], v):
                                    found = True
                        if found:
                            hit.append(row)
                    if len(hit) > 0 and r[3] == "restrict":
                        raise ValueError('update or delete on table "' + name + '" violates foreign key constraint "' + kid + "_" + r[0] + '_fkey" on table "' + kid + '"')
                    plan.append([kt, hit, r[0], r[3]])
    for pl in plan:
        if pl[3] == "cascade":
            kept = []
            for row in pl[0]["rows"]:
                if row not in pl[1]:
                    kept.append(row)
            pl[0]["rows"] = kept
        else:
            for row in pl[1]:
                row[pl[2]] = None
        pl[0]["ix"] = {}
    return 1


def _sq_returning(p, t, rows, out):
    # RETURNING * | expressions: the rows a statement added, changed or removed, as an answer
    if not _sq_take(p, "w", "returning"):
        return 0
    exprs = []
    names = []
    if _sq_take(p, "p", "*"):
        for c in t["columns"]:
            exprs.append(["c", c])
            names.append(c)
    else:
        while True:
            e = _sq_or(p)
            label = _sq_label(e)
            if _sq_take(p, "w", "as"):
                label = _sq_name(p)
            exprs.append(e)
            names.append(label)
            if not _sq_take(p, "p", ","):
                break
    out["columns"] = names
    for r in rows:
        line = []
        for e in exprs:
            line.append(_sq_value(e, r, t))
        out["rows"].append(line)
    return 1


def _sq_real(db, name):
    t = _sq_table(db, name)
    if ("view" in t and t["view"]) or ("seq" in t and t["seq"]):
        raise ValueError('"' + name + '" is not a table')
    return t


def _sq_where(p):
    if _sq_take(p, "w", "where"):
        return _sq_or(p)
    return None


def _sq_chosen(t, cond):
    out = []
    for r in _sq_pick(t, cond, [], "", ""):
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
        name = e[1]
        i = 0
        while i < len(name):
            if name[i] == ".":
                return name[i + 1:]
            i = i + 1
        return name
    if e[0] == "agg":
        return e[1]
    if e[0] == "fn":
        return e[1][1]
    if e[0] == "case":
        return "case"
    return "?column?"


def _sq_has_agg(e):
    if e[0] == "agg":
        return True
    if e[0] == "v" or e[0] == "c":
        return False
    for part in e[1:]:
        if _sq_has_agg(part):
            return True
    return False


def _sq_fold(e, rows, src):
    # the expression with every count / sum / avg / min / max worked out over these rows
    if e[0] == "v" or e[0] == "c":
        return e
    if e[0] == "agg":
        vals = []
        for r in rows:
            v = _sq_value(e[2], r, src)
            if v is not None:
                vals.append(v)
        if e[1] == "count":
            return ["v", len(vals)]
        if len(vals) == 0:
            return ["v", None]
        best = vals[0]
        total = 0
        for v in vals:
            if e[1] == "min" and v < best:
                best = v
            if e[1] == "max" and v > best:
                best = v
            if e[1] == "sum" or e[1] == "avg":
                total = total + v
        if e[1] == "sum":
            return ["v", total]
        if e[1] == "avg":
            return ["v", total / len(vals)]
        return ["v", best]
    out = [e[0]]
    for part in e[1:]:
        out.append(_sq_fold(part, rows, src))
    return out


def _sq_key(vals):
    # a text that is the same for the same values (for groups and for DISTINCT)
    k = ""
    for v in vals:
        if v is None:
            k = k + "n|"
        elif isinstance(v, str):
            k = k + "s" + str(len(v)) + ":" + v + "|"
        else:
            k = k + "v" + str(v) + "|"
    return k


def _sq_source_add(db, p, src, rows, left, cond_at):
    # one more table into the source: its columns known as alias.column, and plainly where no other has the name
    name = _sq_name(p)
    t = _sq_table(db, name)
    if "view" in t and t["view"]:       # a view: its SELECT is carried out, and what it gives is the table
        r = _sq_select(db, [_sq_tokens(t["rows"][0]["query"]), 1, db], False)
        t = {"columns": r["columns"], "rows": [], "next": 1}
        for line in r["rows"]:
            row = {}
            i = 0
            while i < len(line):
                row[r["columns"][i]] = line[i]
                i = i + 1
            t["rows"].append(row)
    alias = name
    if _sq_take(p, "w", "as"):
        alias = _sq_name(p)
    else:
        nxt = p[0][p[1]]
        if nxt[0] == "w" and nxt[1] not in ["where", "join", "inner", "left", "on", "group", "order", "limit", "offset", "having", "cross", "union"]:
            alias = _sq_name(p)
    for c in t["columns"]:
        src["columns"].append(alias + "." + c)
        src["out"].append([c, alias + "." + c])
        if c in src["plain"]:
            if c not in src["amb"]:
                src["amb"].append(c)
        else:
            src["plain"].append(c)
            src["columns"].append(c)
    out = []
    if not cond_at:                     # the first table: alone, its WHERE may be answered by an index
        base = t["rows"]
        if _sq_is(p, "w", "join") or _sq_is(p, "w", "left") or _sq_is(p, "w", "inner") or _sq_is(p, "w", "cross") or _sq_is(p, "p", ","):
            src["plan"].append("Seq Scan on " + name)
        else:
            w = _sq_where(p)
            if w is not None:
                src["where"] = w
            base = _sq_pick(t, w, src["plan"], name, alias)
        for r in base:
            both = {}
            for c in t["columns"]:
                both[alias + "." + c] = r[c]
                both[c] = r[c]
            out.append(both)
        return out
    cond = ["v", True]                  # FROM a, b and CROSS JOIN: every row with every row
    if cond_at == 1:
        _sq_need(p, "w", "on")
        cond = _sq_or(p)
    col = ""                            # ON x = this table's indexed column: the partners are looked up, not sought
    other = None
    if cond[0] == "=" and len(rows) > 0:
        for n in [1, 2]:
            x = cond[n]
            y = cond[3 - n]
            if col == "" and x[0] == "c":
                c = _sq_col_of(x[1], t, alias)
                if c != "" and x[1] not in rows[0] and _sq_ix_name(t, c) != "" and (y[0] == "v" or (y[0] == "c" and y[1] in rows[0])):
                    col = c
                    other = y
    if col != "":
        src["plan"].append("Index Scan using " + _sq_ix_name(t, col) + " on " + name)
    else:
        src["plan"].append("Seq Scan on " + name)
    for l in rows:
        hit = False
        partners = t["rows"]
        if col != "":
            partners = _sq_ix_find(t, col, _sq_value(other, l, src))
        for r in partners:
            both = {}
            for key in l:
                both[key] = l[key]
            for c in t["columns"]:
                both[alias + "." + c] = r[c]
                both[c] = r[c]
            if _sq_value(cond, both, src) is True:
                out.append(both)
                hit = True
        if left and not hit:
            both = {}
            for key in l:
                both[key] = l[key]
            for c in t["columns"]:
                both[alias + "." + c] = None
                if c not in both:
                    both[c] = None
            out.append(both)
    return out


def _sq_select(db, p, explain):
    # a SELECT carried out from where the reading stands (the word SELECT already taken)
    out = {"columns": [], "rows": [], "note": ""}
    distinct = _sq_take(p, "w", "distinct")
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
    src = {"columns": [], "plain": [], "amb": [], "out": [], "plan": []}
    if len(p) > 3:
        src["outer"] = p[3]
    rows = [{}]                         # no FROM: one row of nothing (select 1 + 1)
    more = False
    if _sq_take(p, "w", "from"):
        rows = _sq_source_add(db, p, src, [{}], False, 0)
        more = True
    while more:
        left = False
        how = 1
        if _sq_take(p, "w", "left"):
            left = True
            _sq_take(p, "w", "outer")
            _sq_need(p, "w", "join")
        elif _sq_take(p, "w", "inner"):
            _sq_need(p, "w", "join")
        elif _sq_take(p, "p", ","):
            how = 2
        elif _sq_take(p, "w", "cross"):
            _sq_need(p, "w", "join")
            how = 2
        elif not _sq_take(p, "w", "join"):
            break
        rows = _sq_source_add(db, p, src, rows, left, how)
    cond = _sq_where(p)
    if "where" in src:
        cond = src["where"]
    if cond is not None:
        kept = []
        for r in rows:
            if _sq_value(cond, r, src) is True:
                kept.append(r)
        rows = kept
    groups = []
    having = None
    grouped = False
    if _sq_take(p, "w", "group"):
        _sq_need(p, "w", "by")
        grouped = True
        while True:
            groups.append(_sq_or(p))
            if not _sq_take(p, "p", ","):
                break
    if _sq_take(p, "w", "having"):
        having = _sq_or(p)
        grouped = True
    if star:
        for pair in src["out"]:
            exprs.append(["c", pair[1]])
            names.append(pair[0])
    for e in exprs:
        if _sq_has_agg(e):
            grouped = True
    order = []
    downs = []
    if _sq_take(p, "w", "order"):
        _sq_need(p, "w", "by")
        while True:
            e = _sq_or(p)
            if e[0] == "v" and isinstance(e[1], int) and e[1] is not True and e[1] is not False:
                if e[1] < 1 or e[1] > len(exprs):       # ORDER BY 2: by the second column of the answer
                    raise ValueError("ORDER BY position " + str(e[1]) + " is not in select list")
                e = exprs[e[1] - 1]
            order.append(e)
            down = _sq_take(p, "w", "desc")
            if not down:
                _sq_take(p, "w", "asc")
            downs.append(down)
            if not _sq_take(p, "p", ","):
                break
    sets = []                       # the rows each line of the answer is made from
    if grouped:
        seen = {}
        for r in rows:
            vals = []
            for g in groups:
                vals.append(_sq_value(g, r, src))
            k = _sq_key(vals)
            if k not in seen:
                seen[k] = len(sets)
                sets.append([])
            sets[seen[k]].append(r)
        if len(groups) == 0 and len(sets) == 0:
            sets.append([])         # no rows and no GROUP BY: still one line (count(*) = 0)
        if having is not None:
            kept = []
            for g in sets:
                first = {}
                if len(g) > 0:
                    first = g[0]
                if _sq_value(_sq_fold(having, g, src), first, src) is True:
                    kept.append(g)
            sets = kept
    else:
        for r in rows:
            sets.append([r])
    lines = []                      # [what is shown, what it is ordered by]
    for g in sets:
        first = {}
        if len(g) > 0:
            first = g[0]
        line = []
        for e in exprs:
            if grouped:
                line.append(_sq_value(_sq_fold(e, g, src), first, src))
            else:
                line.append(_sq_value(e, first, src))
        keys = []
        for o in order:
            if o[0] == "c" and o[1] in names:
                i = 0
                while names[i] != o[1]:
                    i = i + 1
                keys.append(line[i])
            elif grouped:
                keys.append(_sq_value(_sq_fold(o, g, src), first, src))
            else:
                keys.append(_sq_value(o, first, src))
        lines.append([line, keys])
    i = 1
    while i < len(lines):           # by insertion: lines that are equal keep their order
        cur = lines[i]
        j = i - 1
        while j >= 0:
            other = lines[j][1]
            first_wins = False
            n = 0
            while n < len(order):
                a = cur[1][n]
                b = other[n]
                if _sq_before(a, b):
                    first_wins = not downs[n]
                    break
                if _sq_before(b, a):
                    first_wins = downs[n]
                    break
                n = n + 1
            if not first_wins:
                break
            lines[j + 1] = lines[j]
            j = j - 1
        lines[j + 1] = cur
        i = i + 1
    shown = []
    seen = {}
    for pair in lines:
        if distinct:
            k = _sq_key(pair[0])
            if k in seen:
                continue
            seen[k] = 1
        shown.append(pair[0])
    limit = -1
    skip = 0
    while True:
        if _sq_take(p, "w", "limit"):
            n = p[0][p[1]]
            if n[0] != "n":
                _sq_near(p)
            p[1] = p[1] + 1
            limit = n[1]
        elif _sq_take(p, "w", "offset"):
            n = p[0][p[1]]
            if n[0] != "n":
                _sq_near(p)
            p[1] = p[1] + 1
            skip = n[1]
        else:
            break
    shown = shown[skip:]
    if limit >= 0:
        shown = shown[0:limit]
    if explain:
        out["columns"] = ["QUERY PLAN"]
        for line in src["plan"]:
            out["rows"].append([line])
        out["note"] = "EXPLAIN"
    else:
        out["columns"] = names
        out["rows"] = shown
        out["note"] = "SELECT " + str(len(shown))
    if _sq_take(p, "w", "union"):       # the answer of the next SELECT added; without ALL, a line only once
        keep_all = _sq_take(p, "w", "all")
        _sq_need(p, "w", "select")
        more = _sq_select(db, p, False)
        if len(more["columns"]) != len(out["columns"]):
            raise ValueError("each UNION query must have the same number of columns")
        both = []
        seen = {}
        for part in [out["rows"], more["rows"]]:
            for line in part:
                k = _sq_key(line)
                if keep_all or k not in seen:
                    seen[k] = 1
                    both.append(line)
        out["rows"] = both
        out["note"] = "SELECT " + str(len(both))
    return out


def sql(db, text, clock=None):
    # clock: [year, month, day, hour, minute, second] - what now(), current_date ... say; it rides in db[" "]
    # while the statement is carried out
    if clock is not None:
        db[" "] = clock
    msg = ""
    out = None
    try:
        out = _sq_run(db, text)
    except ValueError as err:
        msg = str(err)
    if " " in db:
        db.pop(" ")
    if out is None:
        raise ValueError(msg)
    return out


def _sq_run(db, text):
    p = [_sq_tokens(text), 0, db]
    what = _sq_name(p)
    explain = False
    if what == "explain":
        explain = True
        what = _sq_name(p)
        if what != "select":
            raise ValueError("EXPLAIN is made for SELECT only, so far")
    out = {"columns": [], "rows": [], "note": ""}
    if what == "create" and (_sq_is(p, "w", "unique") or _sq_is(p, "w", "index")):
        uniq = _sq_take(p, "w", "unique")
        _sq_need(p, "w", "index")
        iname = ""
        if not _sq_is(p, "w", "on"):
            iname = _sq_name(p)
        _sq_need(p, "w", "on")
        tname = _sq_name(p)
        t = _sq_real(db, tname)
        _sq_need(p, "p", "(")
        c = _sq_name(p)
        if c not in t["columns"]:
            raise ValueError('column "' + c + '" does not exist')
        _sq_need(p, "p", ")")
        if iname == "":
            iname = tname + "_" + c + "_idx"
        for other in db:
            if other != "" and "indexes" in db[other]:
                for ix in db[other]["indexes"]:
                    if ix[0] == iname:
                        raise ValueError('relation "' + iname + '" already exists')
        if "indexes" not in t:
            t["indexes"] = []
        t["indexes"].append([iname, c, uniq])
        if _sq_unique(t) != "":
            t["indexes"].pop()
            raise ValueError('could not create unique index "' + iname + '"')
        out["note"] = "CREATE INDEX"
    elif what == "drop" and _sq_is(p, "w", "index"):
        _sq_need(p, "w", "index")
        iname = _sq_name(p)
        done = False
        for other in db:
            if other != "" and "indexes" in db[other]:
                kept = []
                for ix in db[other]["indexes"]:
                    if ix[0] == iname:
                        done = True
                    else:
                        kept.append(ix)
                db[other]["indexes"] = kept
        if not done:
            raise ValueError('index "' + iname + '" does not exist')
        out["note"] = "DROP INDEX"
    elif what == "create" and _sq_is(p, "w", "view"):
        # a view is kept as a table of one row - the text of its SELECT - marked "view"
        p[1] = p[1] + 1
        name = _sq_name(p)
        if name in db:
            raise ValueError('relation "' + name + '" already exists')
        _sq_need(p, "w", "as")
        _sq_need(p, "w", "select")
        low = _sq_lower(text)
        at = -1
        i = 0
        while i + 6 <= len(low) and at < 0:
            if low[i:i + 6] == "select" and i > 0 and low[i - 1] in " \t\n" and (i + 6 == len(low) or low[i + 6] in " \t\n*(-'"):
                at = i
            i = i + 1
        if at < 0:
            _sq_near(p)
        query = text[at:]
        _sq_select(db, [_sq_tokens(query), 1, db], False)       # it has to be a SELECT that can be carried out
        db[name] = {"columns": ["id", "query"], "rows": [{"id": 1, "query": query}], "next": 2, "view": True}
        p[1] = len(p[0]) - 1            # (the rest of the statement was the SELECT)
        out["note"] = "CREATE VIEW"
    elif what == "create" and _sq_is(p, "w", "sequence"):
        # a sequence is kept as a table of one row - where it stands, its step, was it asked yet - marked "seq"
        p[1] = p[1] + 1
        name = _sq_name(p)
        if name in db:
            raise ValueError('relation "' + name + '" already exists')
        start = 1
        step = 1
        while True:
            if _sq_take(p, "w", "start"):
                _sq_take(p, "w", "with")
                start = _sq_value(_sq_sum(p), {}, {"columns": []})
            elif _sq_take(p, "w", "increment"):
                _sq_take(p, "w", "by")
                step = _sq_value(_sq_sum(p), {}, {"columns": []})
            else:
                break
        db[name] = {"columns": ["id", "value", "step", "called"], "rows": [{"id": 1, "value": start, "step": step, "called": 0}], "next": 2, "seq": True}
        out["note"] = "CREATE SEQUENCE"
    elif what == "drop" and _sq_is(p, "w", "sequence"):
        p[1] = p[1] + 1
        name = _sq_name(p)
        t = _sq_table(db, name)
        if "seq" not in t or not t["seq"]:
            raise ValueError('"' + name + '" is not a sequence')
        db.pop(name)
        out["note"] = "DROP SEQUENCE"
    elif what == "drop" and _sq_is(p, "w", "view"):
        p[1] = p[1] + 1
        name = _sq_name(p)
        t = _sq_table(db, name)
        if "view" not in t or not t["view"]:
            raise ValueError('"' + name + '" is not a view')
        db.pop(name)
        out["note"] = "DROP VIEW"
    elif what == "create":
        _sq_need(p, "w", "table")
        name = _sq_name(p)
        if name in db:
            raise ValueError('relation "' + name + '" already exists')
        _sq_need(p, "p", "(")
        cols = ["id"]
        kinds = {"id": "serial"}
        notnull = []
        ixs = []
        defaults = {}
        checks = []
        refs = []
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
            while True:                 # the rules of the column
                if _sq_take(p, "w", "not"):
                    _sq_need(p, "w", "null")
                    notnull.append(c)
                elif _sq_take(p, "w", "unique"):
                    ixs.append([name + "_" + c + "_key", c, True])
                elif _sq_take(p, "w", "primary"):
                    _sq_need(p, "w", "key")
                    notnull.append(c)
                    ixs.append([name + "_pkey", c, True])
                elif _sq_take(p, "w", "references"):
                    other = _sq_name(p)
                    ot = _sq_real(db, other)
                    ocol = "id"
                    if _sq_take(p, "p", "("):
                        ocol = _sq_name(p)
                        _sq_need(p, "p", ")")
                    if ocol not in ot["columns"]:
                        raise ValueError('column "' + ocol + '" referenced in foreign key constraint does not exist')
                    action = "restrict"
                    if _sq_take(p, "w", "on"):
                        _sq_need(p, "w", "delete")
                        if _sq_take(p, "w", "cascade"):
                            action = "cascade"
                        elif _sq_take(p, "w", "set"):
                            _sq_need(p, "w", "null")
                            action = "null"
                        else:
                            _sq_need(p, "w", "restrict")
                    refs.append([c, other, ocol, action])
                elif _sq_take(p, "w", "default"):
                    a = p[1]
                    _sq_sum(p)
                    defaults[c] = _sq_untok(p[0], a, p[1])
                elif _sq_take(p, "w", "check"):
                    _sq_need(p, "p", "(")
                    a = p[1]
                    _sq_or(p)
                    checks.append([name + "_" + c + "_check", _sq_untok(p[0], a, p[1])])
                    _sq_need(p, "p", ")")
                else:
                    break
            cols.append(c)
            kinds[c] = kind
            if not _sq_take(p, "p", ","):
                break
        _sq_need(p, "p", ")")
        strict = _sq_take(p, "w", "strict")
        db[name] = {"columns": cols, "rows": [], "next": 1, "kinds": kinds, "strict": strict, "notnull": notnull, "indexes": ixs}
        if len(defaults) > 0:
            db[name]["defaults"] = defaults
        if len(checks) > 0:
            db[name]["checks"] = checks
        if len(refs) > 0:               # and each table pointed at knows who points at it
            db[name]["refs"] = refs
            for r in refs:
                pt = db[r[1]]
                if "kids" not in pt:
                    pt["kids"] = []
                if name not in pt["kids"]:
                    pt["kids"].append(name)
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
    elif what == "savepoint":           # the tables as they are now, kept under a name inside the transaction
        name = _sq_name(p)
        if "" not in db:
            raise ValueError("SAVEPOINT can only be used in transaction blocks")
        if "" not in db[""]:
            db[""][""] = []
        db[""][""].append([name, _sq_copy(db)])
        out["note"] = "SAVEPOINT"
    elif what == "release" or (what == "rollback" and _sq_is(p, "w", "to")):
        back = what == "rollback"
        if back:
            _sq_need(p, "w", "to")
        _sq_take(p, "w", "savepoint")
        name = _sq_name(p)
        if "" not in db:
            if back:
                raise ValueError("ROLLBACK TO SAVEPOINT can only be used in transaction blocks")
            raise ValueError("RELEASE SAVEPOINT can only be used in transaction blocks")
        points = []
        if "" in db[""]:
            points = db[""][""]
        at = len(points) - 1
        while at >= 0 and points[at][0] != name:
            at = at - 1
        if at < 0:
            raise ValueError('savepoint "' + name + '" does not exist')
        if back:                        # the tables as they were then; the savepoint stays, the later ones are gone
            while len(points) > at + 1:
                points.pop()
            names = []
            for n in db:
                if n != "" and n != " ":
                    names.append(n)
            for n in names:
                db.pop(n)
            then = _sq_copy(points[at][1])
            for n in then:
                db[n] = then[n]
            out["note"] = "ROLLBACK"
        else:                           # it and the later ones are forgotten; what was done stays
            while len(points) > at:
                points.pop()
            out["note"] = "RELEASE"
    elif what == "truncate":
        _sq_take(p, "w", "table")
        while True:
            t = _sq_real(db, _sq_name(p))
            t["rows"] = []
            t["ix"] = {}
            if not _sq_take(p, "p", ","):
                break
        out["note"] = "TRUNCATE TABLE"
    elif what == "rollback" or what == "abort":
        if "" in db:
            kept = db.pop("")
            names = []
            for name in db:
                names.append(name)
            for name in names:
                db.pop(name)
            for name in kept:
                if name != "":
                    db[name] = kept[name]
            out["note"] = "ROLLBACK"
        else:
            out["note"] = "WARNING: there is no transaction in progress"
    elif what == "drop":
        _sq_need(p, "w", "table")
        name = _sq_name(p)
        t = _sq_real(db, name)
        if "kids" in t:
            for kid in t["kids"]:
                kt = _sq_table(db, kid)
                if "refs" in kt and kid != name:
                    for r in kt["refs"]:
                        if r[1] == name:
                            raise ValueError('cannot drop table "' + name + '" because other objects depend on it')
        if "refs" in t:
            for r in t["refs"]:
                pt = _sq_table(db, r[1])
                if "kids" in pt:
                    kept = []
                    for k in pt["kids"]:
                        if k != name:
                            kept.append(k)
                    pt["kids"] = kept
        db.pop(name)
        out["note"] = "DROP TABLE"
    elif what == "insert":
        _sq_need(p, "w", "into")
        tname = _sq_name(p)
        t = _sq_real(db, tname)
        _sq_fk_ready(db, t)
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
        tuples = []
        if _sq_take(p, "w", "select"):  # INSERT ... SELECT: the rows a SELECT gives
            tuples = _sq_select(db, p, False)["rows"]
        else:
            _sq_need(p, "w", "values")
            while True:
                _sq_need(p, "p", "(")
                vals = []
                while True:
                    vals.append(_sq_value(_sq_or(p), {}, {"columns": []}))
                    if not _sq_take(p, "p", ","):
                        break
                _sq_need(p, "p", ")")
                tuples.append(vals)
                if not _sq_take(p, "p", ","):
                    break
        skip_dups = False
        if _sq_take(p, "w", "on"):      # ON CONFLICT DO NOTHING: a row that would break a unique rule is left out
            _sq_need(p, "w", "conflict")
            _sq_need(p, "w", "do")
            _sq_need(p, "w", "nothing")
            skip_dups = True
        added = 0
        before = len(t["rows"])
        was_next = t["next"]
        bad = ""
        at = 0
        while at < len(tuples):
            vals = tuples[at]
            at = at + 1
            if len(vals) != len(cols):
                raise ValueError("INSERT has " + str(len(vals)) + " values for " + str(len(cols)) + " columns")
            row = {}
            for c in t["columns"]:
                row[c] = None
                if "defaults" in t and c in t["defaults"] and c not in cols:
                    row[c] = _sq_fit(t, c, _sq_value(_sq_or([_sq_tokens(t["defaults"][c]), 0, db]), {}, {"columns": []}))
            i = 0
            while i < len(cols):
                row[cols[i]] = _sq_fit(t, cols[i], vals[i])
                i = i + 1
            if row["id"] is None:
                row["id"] = t["next"]
            if row["id"] >= t["next"]:
                t["next"] = row["id"] + 1
            bad = ""
            if "notnull" in t:
                for c in t["notnull"]:
                    if row[c] is None:
                        bad = 'null value in column "' + c + '" violates not-null constraint'
            if bad == "":
                bad = _sq_check(db, t, tname, row)
            if bad == "":
                t["rows"].append(row)
                added = added + 1
                if skip_dups:
                    t["ix"] = {}
                    if _sq_unique(t) != "":
                        t["rows"].pop()
                        added = added - 1
                        t["ix"] = {}
            else:
                break
        if bad == "":
            dup = _sq_unique(t)
            if dup != "":
                bad = 'duplicate key value violates unique constraint "' + dup + '"'
        if bad != "":                   # the statement leaves the table as it was
            while len(t["rows"]) > before:
                t["rows"].pop()
            t["next"] = was_next
            t["ix"] = {}
            raise ValueError(bad)
        out["note"] = "INSERT 0 " + str(added)
        _sq_returning(p, t, t["rows"][before:], out)
    elif what == "select":
        out = _sq_select(db, p, explain)
    elif what == "update":
        tname = _sq_name(p)
        t = _sq_real(db, tname)
        _sq_fk_ready(db, t)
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
        news = []
        for r in rows:
            new = []
            i = 0
            for e in exprs:
                new.append(_sq_fit(t, cols[i], _sq_value(e, r, t)))        # every new value from the row as it was
                i = i + 1
            news.append(new)
        olds = []
        n = 0
        for r in rows:
            old = []
            i = 0
            while i < len(cols):
                old.append(r[cols[i]])
                r[cols[i]] = news[n][i]
                i = i + 1
            olds.append(old)
            n = n + 1
        bad = ""
        for r in rows:
            if bad == "":
                bad = _sq_check(db, t, tname, r)
        dup = ""
        if bad == "":
            dup = _sq_unique(t)
            if dup != "":
                bad = 'duplicate key value violates unique constraint "' + dup + '"'
        if bad != "":                   # the statement leaves the table as it was
            n = 0
            for r in rows:
                i = 0
                while i < len(cols):
                    r[cols[i]] = olds[n][i]
                    i = i + 1
                n = n + 1
            t["ix"] = {}
            raise ValueError(bad)
        out["note"] = "UPDATE " + str(len(rows))
        _sq_returning(p, t, rows, out)
    elif what == "alter":
        _sq_need(p, "w", "table")
        name = _sq_name(p)
        t = _sq_real(db, name)
        if _sq_take(p, "w", "add"):
            _sq_take(p, "w", "column")
            c = _sq_name(p)
            if c in t["columns"]:
                raise ValueError('column "' + c + '" of relation "' + name + '" already exists')
            kind = "any"
            if p[0][p[1]][0] == "w":
                kind = _sq_name(p)
                if _sq_take(p, "p", "("):
                    while not _sq_take(p, "p", ")"):
                        if p[0][p[1]][0] == "e":
                            _sq_near(p)
                        p[1] = p[1] + 1
            t["columns"].append(c)
            if "kinds" not in t:
                t["kinds"] = {}
            t["kinds"][c] = kind
            for r in t["rows"]:
                r[c] = None
        elif _sq_take(p, "w", "drop"):
            _sq_take(p, "w", "column")
            c = _sq_name(p)
            if c not in t["columns"]:
                raise ValueError('column "' + c + '" of relation "' + name + '" does not exist')
            if c == "id":
                raise ValueError('the column "id" is the row itself and stays')
            kept = []
            for x in t["columns"]:
                if x != c:
                    kept.append(x)
            t["columns"] = kept
            for r in t["rows"]:
                r.pop(c)
            if "notnull" in t:
                kept = []
                for x in t["notnull"]:
                    if x != c:
                        kept.append(x)
                t["notnull"] = kept
            if "indexes" in t:
                kept = []
                for ix in t["indexes"]:
                    if ix[1] != c:
                        kept.append(ix)
                t["indexes"] = kept
        elif _sq_take(p, "w", "rename"):
            if _sq_take(p, "w", "to"):
                new = _sq_name(p)
                if new in db:
                    raise ValueError('relation "' + new + '" already exists')
                db.pop(name)
                db[new] = t
            else:
                _sq_take(p, "w", "column")
                c = _sq_name(p)
                _sq_need(p, "w", "to")
                new = _sq_name(p)
                if c not in t["columns"]:
                    raise ValueError('column "' + c + '" does not exist')
                if new in t["columns"]:
                    raise ValueError('column "' + new + '" of relation "' + name + '" already exists')
                if c == "id":
                    raise ValueError('the column "id" is the row itself and keeps its name')
                kept = []
                for x in t["columns"]:
                    if x == c:
                        kept.append(new)
                    else:
                        kept.append(x)
                t["columns"] = kept
                for r in t["rows"]:
                    r[new] = r.pop(c)
                if "kinds" in t and c in t["kinds"]:
                    t["kinds"][new] = t["kinds"].pop(c)
                if "notnull" in t:
                    kept = []
                    for x in t["notnull"]:
                        if x == c:
                            kept.append(new)
                        else:
                            kept.append(x)
                    t["notnull"] = kept
                if "indexes" in t:
                    for ix in t["indexes"]:
                        if ix[1] == c:
                            ix[1] = new
        else:
            _sq_near(p)
        t["ix"] = {}
        out["note"] = "ALTER TABLE"
    elif what == "delete":
        _sq_need(p, "w", "from")
        tname = _sq_name(p)
        t = _sq_real(db, tname)
        gone = _sq_chosen(t, _sq_where(p))
        _sq_kids(db, tname, t, gone)
        kept = []
        for r in t["rows"]:
            if r not in gone:
                kept.append(r)
        t["rows"] = kept
        t["ix"] = {}
        out["note"] = "DELETE " + str(len(gone))
        _sq_returning(p, t, gone, out)
    else:
        p[1] = 0
        _sq_near(p)
    _sq_take(p, "p", ";")
    if p[0][p[1]][0] != "e":
        _sq_near(p)
    return out
