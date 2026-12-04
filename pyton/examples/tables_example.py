# tables_example.py - the tables of pyton/tables.ptn: made, changed, searched, sorted, written and read back.
# Runs the same under real Python (see pyton/test.py).
from tables import table_new, table_add, table_get, table_set, table_del, table_find, table_where, table_sort, table_count, table_columns, table_text, table_from


def names(rows):
    out = []
    for r in rows:
        out.append(r["name"])
    return out


t = table_new(["name", "kind", "size", "note"])
print("columns:", table_columns(t))
a = table_add(t, {"name": "Files", "kind": "app", "size": 261})
b = table_add(t, {"name": "Npad", "kind": "app", "size": 846, "note": "reads a letter\tat a time\nat one place \\ of the screen"})
c = table_add(t, {"name": "Taskbar", "kind": "page", "size": 40})
d = table_add(t, {"name": "ratio", "kind": "number", "size": 1.5})
e = table_add(t, {"name": "nothing"})
print("numbers given:", a, b, c, d, e, " rows:", table_count(t))
print("row 2:", table_get(t, 2)["name"], table_get(t, 2)["size"])
print("row 9:", table_get(t, 9))
print("apps:", names(table_find(t, "kind", "app")))
print("larger than 100:", names(table_where(t, lambda r: r["size"] is not None and r["size"] > 100)))
print("by size:", names(table_sort(t, "size")))
print("by size, down:", names(table_sort(t, "size", True)))
print("by name:", names(table_sort(t, "name")))
print("set:", table_set(t, 3, "size", 44), table_set(t, 3, "id", 7), table_set(t, 77, "size", 1), table_get(t, 3)["size"])
print("del:", table_del(t, 1), table_del(t, 1), table_count(t))
f = table_add(t, {"name": "new", "kind": "app", "size": 0, "note": True})
print("the next number is not used twice:", f)
text = table_text(t)
print(text)
u = table_from(text)
print("read back the same:", table_text(u) == text, table_count(u), table_columns(u))
print("a number is a number:", table_get(u, 3)["size"] + 1, table_get(u, 4)["size"] * 2)
print("a text with a tab and a line:", table_get(u, 2)["note"] == table_get(t, 2)["note"])
print("True, None:", table_get(u, 6)["note"], table_get(u, 5)["kind"])
print("the next after reading:", table_add(u, {"name": "after"}))
try:
    table_from("table 3\tid\tname\ni1\n")
except ValueError as err:
    print("refused:", err)
