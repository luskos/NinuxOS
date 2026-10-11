# formats.py - JSON, CSV and XML for PyTon (NinuxOS v3.1.03; T12, T13, T14).
#
# Three formats the world writes its data in, read into the values PyTon has and written back:
#
#   json_read(text)             -> a dict, a list, a text, a number, True, False or None
#   json_write(value, indent=0) -> the text; indent > 0: every value on a line of its own
#   csv_read(text, sep=",")     -> a list of rows, every row a list of texts
#   csv_write(rows, sep=",")    -> the text, a row a line
#   xml_read(text)              -> an element: {"tag": its name, "attrs": {name: value},
#                                  "children": [elements], "text": the letters that stand in it}
#   xml_write(element, indent=0)-> the text
#   xml_element(tag, attrs, children, text)   an element made by hand
#   xml_find(element, tag)      -> its first child of that name, or None
#   xml_all(element, tag)       -> all its children of that name
#
# A program says  from formats import json_read, json_write  (or any of the names) and py2asm
# puts in the functions that are called - nothing of this file reaches a program that does not ask.
# The file is plain PyTon and plain Python: pyton/test.py runs examples/formats.py by both.
# What is wrong in a text is said with the place: ValueError("... at letter N").
# XML: the letters of an element are kept together as its text, in front of its children - the
# order between letters and children is not kept (a description of an interface has none).


def _js_fail(what, at):
    raise ValueError(what + " at letter " + str(at))


def _js_space(s, i):
    n = len(s)
    while i < n and s[i] in " \t\r\n":
        i = i + 1
    return i


def _js_letter(code):
    # the letter with this number. A text of PyTon is bytes (UTF-8); a text of Python is letters.
    if code < 128 or len("я") == 1:
        return chr(code)
    if code < 0x800:
        return chr(0xC0 + code // 64) + chr(0x80 + code % 64)
    if code < 0x10000:
        return chr(0xE0 + code // 4096) + chr(0x80 + (code // 64) % 64) + chr(0x80 + code % 64)
    return chr(0xF0 + code // 262144) + chr(0x80 + (code // 4096) % 64) + chr(0x80 + (code // 64) % 64) + chr(0x80 + code % 64)


def _js_text(s, i):
    # s[i] is the quote a text begins with -> [the text, the place after it]
    n = len(s)
    first = i
    i = i + 1
    parts = []
    start = i
    while True:
        if i >= n:
            _js_fail("a text is not closed", first)
        c = s[i]
        if c == '"':
            parts.append(s[start:i])
            return ["".join(parts), i + 1]
        if c == "\\":
            parts.append(s[start:i])
            if i + 1 >= n:
                _js_fail("a text is not closed", first)
            e = s[i + 1]
            i = i + 2
            if e == "n":
                parts.append("\n")
            elif e == "t":
                parts.append("\t")
            elif e == "r":
                parts.append("\r")
            elif e == "b":
                parts.append(chr(8))
            elif e == "f":
                parts.append(chr(12))
            elif e == "u":
                if i + 4 > n:
                    _js_fail("four letters are wanted after \\u", i)
                parts.append(_js_letter(int(s[i:i + 4], 16)))
                i = i + 4
            else:
                parts.append(e)
            start = i
        else:
            i = i + 1


def _js_number(s, i):
    n = len(s)
    start = i
    whole = True
    if i < n and s[i] == "-":
        i = i + 1
    while i < n and s[i] in "0123456789.eE+-":
        if s[i] in ".eE":
            whole = False
        i = i + 1
    t = s[start:i]
    if len(t) == 0 or t == "-":
        _js_fail("a value is wanted", start)
    if whole:
        return [int(t), i]
    return [float(t), i]


def _js_value(s, i):
    i = _js_space(s, i)
    n = len(s)
    if i >= n:
        _js_fail("a value is wanted", i)
    c = s[i]
    if c == "{":
        d = {}
        i = _js_space(s, i + 1)
        if i < n and s[i] == "}":
            return [d, i + 1]
        while True:
            i = _js_space(s, i)
            if i >= n or s[i] != '"':
                _js_fail("a name in quotes is wanted", i)
            k = _js_text(s, i)
            i = _js_space(s, k[1])
            if i >= n or s[i] != ":":
                _js_fail("a colon is wanted", i)
            v = _js_value(s, i + 1)
            d[k[0]] = v[0]
            i = _js_space(s, v[1])
            if i < n and s[i] == ",":
                i = i + 1
            elif i < n and s[i] == "}":
                return [d, i + 1]
            else:
                _js_fail("a comma or } is wanted", i)
    if c == "[":
        l = []
        i = _js_space(s, i + 1)
        if i < n and s[i] == "]":
            return [l, i + 1]
        while True:
            v = _js_value(s, i)
            l.append(v[0])
            i = _js_space(s, v[1])
            if i < n and s[i] == ",":
                i = i + 1
            elif i < n and s[i] == "]":
                return [l, i + 1]
            else:
                _js_fail("a comma or ] is wanted", i)
    if c == '"':
        return _js_text(s, i)
    if s[i:i + 4] == "true":
        return [True, i + 4]
    if s[i:i + 5] == "false":
        return [False, i + 5]
    if s[i:i + 4] == "null":
        return [None, i + 4]
    return _js_number(s, i)


def json_read(text):
    v = _js_value(text, 0)
    i = _js_space(text, v[1])
    if i < len(text):
        _js_fail("something stands after the end", i)
    return v[0]


def _js_quote(t):
    digits = "0123456789abcdef"
    parts = ['"']
    start = 0
    i = 0
    n = len(t)
    while i < n:
        c = t[i]
        o = ord(c)
        e = ""
        if c == '"':
            e = '\\"'
        elif c == "\\":
            e = "\\\\"
        elif c == "\n":
            e = "\\n"
        elif c == "\r":
            e = "\\r"
        elif c == "\t":
            e = "\\t"
        elif o < 32:
            e = "\\u00" + digits[o // 16] + digits[o % 16]
        if len(e) > 0:
            parts.append(t[start:i])
            parts.append(e)
            start = i + 1
        i = i + 1
    parts.append(t[start:n])
    parts.append('"')
    return "".join(parts)


def _js_line(indent, depth, parts):
    if indent > 0:
        parts.append("\n" + " " * (indent * depth))
    return 0


def _js_out(v, indent, depth, parts):
    if v is None:
        parts.append("null")
    elif isinstance(v, bool):
        if v:
            parts.append("true")
        else:
            parts.append("false")
    elif isinstance(v, (int, float)):
        parts.append(str(v))
    elif isinstance(v, str):
        parts.append(_js_quote(v))
    elif isinstance(v, (list, tuple)):
        if len(v) == 0:
            parts.append("[]")
            return 0
        parts.append("[")
        k = 0
        while k < len(v):
            if k > 0:
                parts.append(",")
            _js_line(indent, depth + 1, parts)
            _js_out(v[k], indent, depth + 1, parts)
            k = k + 1
        _js_line(indent, depth, parts)
        parts.append("]")
    elif isinstance(v, dict):
        names = list(v.keys())
        if len(names) == 0:
            parts.append("{}")
            return 0
        parts.append("{")
        k = 0
        while k < len(names):
            if k > 0:
                parts.append(",")
            _js_line(indent, depth + 1, parts)
            parts.append(_js_quote(str(names[k])))
            if indent > 0:
                parts.append(": ")
            else:
                parts.append(":")
            _js_out(v[names[k]], indent, depth + 1, parts)
            k = k + 1
        _js_line(indent, depth, parts)
        parts.append("}")
    else:
        raise ValueError("json_write: JSON has no such kind of value")
    return 0


def json_write(value, indent=0):
    parts = []
    _js_out(value, indent, 0, parts)
    return "".join(parts)


# ---------------------------------------------------------------- CSV

def csv_read(text, sep=","):
    rows = []
    row = []
    parts = []
    quoted = False
    i = 0
    n = len(text)
    while i < n:
        c = text[i]
        if quoted:
            if c == '"':
                if i + 1 < n and text[i + 1] == '"':
                    parts.append('"')
                    i = i + 1
                else:
                    quoted = False
            else:
                parts.append(c)
        elif c == '"':
            quoted = True
        elif c == sep:
            row.append("".join(parts))
            parts = []
        elif c == "\n":
            row.append("".join(parts))
            parts = []
            rows.append(row)
            row = []
        elif c != "\r":
            parts.append(c)
        i = i + 1
    if len(parts) > 0 or len(row) > 0:
        row.append("".join(parts))
        rows.append(row)
    return rows


def _csv_field(v, sep):
    t = v
    if not isinstance(v, str):
        t = str(v)
    if sep in t or '"' in t or "\n" in t or "\r" in t:
        return '"' + t.replace('"', '""') + '"'
    return t


def csv_write(rows, sep=","):
    lines = []
    for row in rows:
        fields = []
        for v in row:
            fields.append(_csv_field(v, sep))
        if len(fields) == 1 and len(fields[0]) == 0:
            fields[0] = '""'                    # one empty field: not an empty line
        lines.append(sep.join(fields))
    if len(lines) == 0:
        return ""
    return "\n".join(lines) + "\n"


# ---------------------------------------------------------------- XML

def xml_element(tag, attrs=None, children=None, text=""):
    if attrs is None:
        attrs = {}
    if children is None:
        children = []
    return {"tag": tag, "attrs": attrs, "children": children, "text": text}


def xml_find(element, tag):
    for c in element["children"]:
        if c["tag"] == tag:
            return c
    return None


def xml_all(element, tag):
    found = []
    for c in element["children"]:
        if c["tag"] == tag:
            found.append(c)
    return found


def _xml_plain(t):
    # &lt; &amp; &#65; ... back into the letters they stand for
    if not ("&" in t):
        return t
    parts = []
    i = 0
    n = len(t)
    while i < n:
        c = t[i]
        r = ""
        j = -1
        if c == "&":
            j = t.find(";", i)
        if j > i and j - i <= 10:
            name = t[i + 1:j]
            if name == "lt":
                r = "<"
            elif name == "gt":
                r = ">"
            elif name == "amp":
                r = "&"
            elif name == "quot":
                r = '"'
            elif name == "apos":
                r = "'"
            elif name[:2] == "#x" and len(name) > 2:
                r = _js_letter(int(name[2:], 16))
            elif name[:1] == "#" and len(name) > 1:
                r = _js_letter(int(name[1:]))
        if len(r) > 0:
            parts.append(r)
            i = j + 1
        else:
            parts.append(c)
            i = i + 1
    return "".join(parts)


def _xml_name_end(s, i):
    n = len(s)
    while i < n and not (s[i] in " \t\r\n/>="):
        i = i + 1
    return i


def _xml_element(s, i):
    # s[i] is the "<" an element begins with -> [the element, the place after it]
    n = len(s)
    first = i
    j = _xml_name_end(s, i + 1)
    if j == i + 1:
        _js_fail("a name is wanted after <", i)
    tag = s[i + 1:j]
    attrs = {}
    el = {"tag": tag, "attrs": attrs, "children": [], "text": ""}
    i = j
    inside = True
    while inside:
        i = _js_space(s, i)
        if i >= n:
            _js_fail("<" + tag + " is not closed", first)
        if s[i] == ">":
            i = i + 1
            inside = False
        elif s[i] == "/":
            if i + 1 < n and s[i + 1] == ">":
                return [el, i + 2]
            _js_fail("/> is wanted", i)
        else:
            j = _xml_name_end(s, i)
            if j == i:
                _js_fail("a name is wanted", i)
            name = s[i:j]
            i = _js_space(s, j)
            value = ""
            if i < n and s[i] == "=":
                i = _js_space(s, i + 1)
                if i >= n or not (s[i] in "\"'"):
                    _js_fail("the value of " + name + " is wanted in quotes", i)
                j = s.find(s[i], i + 1)
                if j < 0:
                    _js_fail("the value of " + name + " is not closed", i)
                value = _xml_plain(s[i + 1:j])
                i = j + 1
            attrs[name] = value
    parts = []
    while True:
        j = s.find("<", i)
        if j < 0:
            _js_fail("<" + tag + "> is not closed", first)
        if j > i:
            parts.append(_xml_plain(s[i:j]))
        if s[j:j + 2] == "</":
            k = s.find(">", j)
            if k < 0 or s[j + 2:k].strip() != tag:
                _js_fail("</" + tag + "> is wanted", j)
            el["text"] = "".join(parts).strip()
            return [el, k + 1]
        if s[j:j + 4] == "<!--":
            k = s.find("-->", j)
            if k < 0:
                _js_fail("a comment is not closed", j)
            i = k + 3
        elif s[j:j + 9] == "<![CDATA[":
            k = s.find("]]>", j)
            if k < 0:
                _js_fail("CDATA is not closed", j)
            parts.append(s[j + 9:k])
            i = k + 3
        elif s[j:j + 2] == "<?":
            k = s.find("?>", j)
            if k < 0:
                _js_fail("<? is not closed", j)
            i = k + 2
        else:
            c = _xml_element(s, j)
            el["children"].append(c[0])
            i = c[1]


def xml_read(text):
    n = len(text)
    i = 0
    while True:
        i = _js_space(text, i)
        if i >= n or text[i] != "<":
            _js_fail("an element is wanted", i)
        if text[i:i + 2] == "<?":
            k = text.find("?>", i)
            if k < 0:
                _js_fail("<? is not closed", i)
            i = k + 2
        elif text[i:i + 4] == "<!--":
            k = text.find("-->", i)
            if k < 0:
                _js_fail("a comment is not closed", i)
            i = k + 3
        elif text[i:i + 2] == "<!":
            k = text.find(">", i)
            if k < 0:
                _js_fail("<! is not closed", i)
            i = k + 1
        else:
            return _xml_element(text, i)[0]


def _xml_safe(t, quoted):
    t = t.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")
    if quoted:
        t = t.replace('"', "&quot;")
    return t


def _xml_out(el, indent, depth, parts):
    pad = ""
    if indent > 0:
        pad = " " * (indent * depth)
    tag = el["tag"]
    parts.append(pad + "<" + tag)
    attrs = el["attrs"]
    for name in list(attrs.keys()):
        parts.append(" " + name + '="' + _xml_safe(str(attrs[name]), True) + '"')
    kids = el["children"]
    t = el["text"]
    if len(kids) == 0 and len(t) == 0:
        parts.append("/>")
    elif len(kids) == 0:
        parts.append(">" + _xml_safe(t, False) + "</" + tag + ">")
    else:
        parts.append(">")
        if len(t) > 0:
            if indent > 0:
                parts.append("\n" + pad + " " * indent)
            parts.append(_xml_safe(t, False))
        for kid in kids:
            if indent > 0:
                parts.append("\n")
            _xml_out(kid, indent, depth + 1, parts)
        if indent > 0:
            parts.append("\n" + pad)
        parts.append("</" + tag + ">")
    return 0


def xml_write(element, indent=0):
    parts = []
    _xml_out(element, indent, 0, parts)
    return "".join(parts)
