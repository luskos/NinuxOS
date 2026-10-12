# tables.py - tables for PyTon: the system's own small database (NinuxOS v3.1.44; T108).
#
# "We need support for databases." This is the store of the system's own kind: a table is a value of
# PyTon (a dict), its rows are dicts, and the whole table is one text - so it is kept as one object of
# the cabinet (save_text(name, table_text(t)), table_from(load_text(name))). Nothing is installed, no
# server runs; a program asks for what it uses:
#
#   from tables import table_new, table_add, table_find
#
#   table_new(columns)              -> a table with these columns (a list of names)
#   table_add(t, row)               -> the number the new row got (row: a dict; missing columns are None)
#   table_get(t, number)            -> the row with that number, or None
#   table_set(t, number, column, value)  -> True if there is such a row
#   table_del(t, number)            -> True if there was such a row
#   table_find(t, column, value)    -> the rows where the column is that value
#   table_where(t, test)            -> the rows for which test(row) is true
#   table_sort(t, column, down=False)    -> all rows by that column (None first), the table untouched
#   table_count(t)                  -> how many rows
#   table_columns(t)                -> the names of the columns
#   table_text(t)                   -> the table as a text (a line of names, then a row a line)
#   table_from(text)                -> the table back; ValueError says the line that is wrong
#
# Every row has the column "id": its number, given by the table, never used twice.
# Values: whole numbers, fractions, texts, True, False, None. In the text a value says its kind by its
# first letter (i 12, f 1.5, s text, t, n, -), so a number comes back a number; a tab, a new line and a
# backslash inside a text are written \t, \n, \\.
# The file is plain PyTon and plain Python: pyton/test.py runs examples/tables_example.py by both.


def table_new(columns):
    cols = ["id"]
    for c in columns:
        if c != "id" and c not in cols:
            cols.append(c)
    return {"columns": cols, "rows": [], "next": 1}


def table_columns(t):
    return t["columns"]


def table_count(t):
    return len(t["rows"])


def table_add(t, row):
    new = {}
    for c in t["columns"]:
        if c in row:
            new[c] = row[c]
        else:
            new[c] = None
    new["id"] = t["next"]
    t["next"] = t["next"] + 1
    t["rows"].append(new)
    return new["id"]


def table_get(t, number):
    for r in t["rows"]:
        if r["id"] == number:
            return r
    return None


def table_set(t, number, column, value):
    r = table_get(t, number)
    if r is None or column == "id" or column not in t["columns"]:
        return False
    r[column] = value
    return True


def table_del(t, number):
    rows = t["rows"]
    i = 0
    while i < len(rows):
        if rows[i]["id"] == number:
            rows.pop(i)
            return True
        i = i + 1
    return False


def table_find(t, column, value):
    out = []
    for r in t["rows"]:
        if r[column] == value:
            out.append(r)
    return out


def table_where(t, test):
    out = []
    for r in t["rows"]:
        if test(r):
            out.append(r)
    return out


def _tb_before(a, b):
    # does value a stand before value b: None first, then numbers, then texts
    if a is None:
        return b is not None
    if b is None:
        return False
    ta = isinstance(a, str)
    tb = isinstance(b, str)
    if ta != tb:
        return tb
    return a < b


def table_sort(t, column, down=False):
    out = []
    for r in t["rows"]:
        out.append(r)
    i = 1
    while i < len(out):                 # by insertion: rows that are equal keep their order
        r = out[i]
        j = i - 1
        while j >= 0 and _tb_before(r[column], out[j][column]):
            out[j + 1] = out[j]
            j = j - 1
        out[j + 1] = r
        i = i + 1
    if down:
        back = []
        i = len(out) - 1
        while i >= 0:
            back.append(out[i])
            i = i - 1
        return back
    return out


def _tb_cell(v):
    if v is None:
        return "-"
    if v is True:
        return "t"
    if v is False:
        return "n"
    if isinstance(v, str):
        s = "s"
        for ch in v:
            if ch == "\\":
                s = s + "\\\\"
            elif ch == "\t":
                s = s + "\\t"
            elif ch == "\n":
                s = s + "\\n"
            else:
                s = s + ch
        return s
    if isinstance(v, float):
        return "f" + str(v)
    return "i" + str(v)


def _tb_value(s, line):
    if s == "-":
        return None
    if s == "t":
        return True
    if s == "n":
        return False
    if len(s) == 0:
        raise ValueError("an empty value in line " + str(line))
    kind = s[0]
    rest = s[1:]
    if kind == "i":
        return int(rest)
    if kind == "f":
        return float(rest)
    if kind == "s":
        out = ""
        i = 0
        while i < len(rest):
            ch = rest[i]
            if ch == "\\" and i + 1 < len(rest):
                i = i + 1
                nxt = rest[i]
                if nxt == "t":
                    out = out + "\t"
                elif nxt == "n":
                    out = out + "\n"
                else:
                    out = out + nxt
            else:
                out = out + ch
            i = i + 1
        return out
    raise ValueError("a value of no known kind in line " + str(line))


def _tb_split(s, sep):
    out = []
    part = ""
    for ch in s:
        if ch == sep:
            out.append(part)
            part = ""
        else:
            part = part + ch
    out.append(part)
    return out


def _tb_hide(s, back):
    # a text made one word for the table's first line (a space and a colon stand as two letters never typed), and back
    out = ""
    for ch in s:
        c = ord(ch)
        if back:
            if c == 1:
                out = out + " "
            elif c == 2:
                out = out + ":"
            else:
                out = out + ch
        elif c == 32 or c == 9:
            out = out + chr(1)
        elif c == 58:
            out = out + chr(2)
        else:
            out = out + ch
    return out


def table_text(t):
    # v3.1.61: a table made by sql.py has kinds of columns and may be strict - they are kept in the first line
    # ("table 7 strict", "age:integer"); a table without them is written as before
    s = "table " + str(t["next"])
    if "strict" in t and t["strict"]:
        s = s + " strict"
    if "view" in t and t["view"]:       # v3.1.67: a view of sql.py - its one row is the text of its SELECT
        s = s + " view"
    if "seq" in t and t["seq"]:         # v3.1.74: a sequence of sql.py - its one row is where it stands
        s = s + " seq"
    if "indexes" in t:                  # v3.1.63: its indexes - "ix:name:column:u" (u: unique, n: not)
        for ix in t["indexes"]:
            s = s + " ix:" + ix[0] + ":" + ix[1]
            if ix[2]:
                s = s + ":u"
            else:
                s = s + ":n"
    if "defaults" in t:                 # v3.1.71: "df:column:expression", "ck:name:expression"
        for c in t["defaults"]:
            s = s + " df:" + c + ":" + _tb_hide(t["defaults"][c], False)
    if "checks" in t:
        for ck in t["checks"]:
            s = s + " ck:" + ck[0] + ":" + _tb_hide(ck[1], False)
    if "refs" in t:                     # v3.1.73: "fk:column:table:its column:what a delete there does", "kid:table"
        for r in t["refs"]:
            s = s + " fk:" + r[0] + ":" + r[1] + ":" + r[2] + ":" + r[3]
    if "kids" in t:
        for kid in t["kids"]:
            s = s + " kid:" + kid
    for c in t["columns"]:
        s = s + "\t" + c
        must = "notnull" in t and c in t["notnull"]
        if c != "id" and ((("kinds" in t) and c in t["kinds"] and t["kinds"][c] != "any") or must):
            kind = "any"
            if "kinds" in t and c in t["kinds"]:
                kind = t["kinds"][c]
            s = s + ":" + kind
            if must:
                s = s + "!"             # a column that may not be empty
    s = s + "\n"
    for r in t["rows"]:
        first = True
        for c in t["columns"]:
            if not first:
                s = s + "\t"
            first = False
            s = s + _tb_cell(r[c])
        s = s + "\n"
    return s


def table_from(text):
    lines = _tb_split(text, "\n")
    head = _tb_split(lines[0], "\t")
    if len(head) < 2 or head[0][0:6] != "table " or head[1] != "id":
        raise ValueError("not a table: line 1")
    first = _tb_split(head[0], " ")
    cols = []
    kinds = {}
    notnull = []
    for h in head[1:]:
        parts = _tb_split(h, ":")
        cols.append(parts[0])
        kind = "any"
        if len(parts) > 1:
            kind = parts[1]
            if len(kind) > 0 and kind[len(kind) - 1] == "!":
                kind = kind[0:len(kind) - 1]
                notnull.append(parts[0])
        kinds[parts[0]] = kind
    kinds["id"] = "serial"
    strict = False
    view = False
    seq = False
    defaults = {}
    checks = []
    refs = []
    kids = []
    indexes = []
    for w in first[2:]:
        if w == "strict":
            strict = True
        elif w == "view":
            view = True
        elif w == "seq":
            seq = True
        elif w[0:3] == "df:":
            parts = _tb_split(w, ":")
            if len(parts) == 3:
                defaults[parts[1]] = _tb_hide(parts[2], True)
        elif w[0:3] == "fk:":
            parts = _tb_split(w, ":")
            if len(parts) == 5:
                refs.append([parts[1], parts[2], parts[3], parts[4]])
        elif w[0:4] == "kid:":
            kids.append(w[4:])
        elif w[0:3] == "ck:":
            parts = _tb_split(w, ":")
            if len(parts) == 3:
                checks.append([parts[1], _tb_hide(parts[2], True)])
        elif w[0:3] == "ix:":
            parts = _tb_split(w, ":")
            if len(parts) == 4:
                indexes.append([parts[1], parts[2], parts[3] == "u"])
    t = {"columns": cols, "rows": [], "next": int(first[1]), "kinds": kinds, "strict": strict, "notnull": notnull, "indexes": indexes}
    if view:
        t["view"] = True
    if seq:
        t["seq"] = True
    if len(defaults) > 0:
        t["defaults"] = defaults
    if len(checks) > 0:
        t["checks"] = checks
    if len(refs) > 0:
        t["refs"] = refs
    if len(kids) > 0:
        t["kids"] = kids
    n = 1
    while n < len(lines):
        if len(lines[n]) > 0:
            cells = _tb_split(lines[n], "\t")
            if len(cells) != len(t["columns"]):
                raise ValueError("line " + str(n + 1) + " has " + str(len(cells)) + " values, the table has " + str(len(t["columns"])) + " columns")
            r = {}
            i = 0
            while i < len(cells):
                r[t["columns"][i]] = _tb_value(cells[i], n + 1)
                i = i + 1
            t["rows"].append(r)
        n = n + 1
    return t
