# look.py - the look of the system, asked for by role: no program carries colours of its own (NinuxOS v3.1.89).
#
# The owner (13 October 2026): "if I have a system theme, why is it not updated automatically everywhere? ... with
# a few clicks in Settings everything that uses it must switch to the other by itself."
# One place says what the system looks like: the style object `theme` - the one Settings already changes
# (use_theme). Its first lines name the theme and give its numbers by ROLE:
#     /* look: glass
#     prefix: gl
#     accent: #2F7BFF
#     ground: #10121C
#     ... */
# A program asks for a role - "accent", "ground", "text" - never for a number, and draws an element by its kind -
# "button", "field", "tick" - never by hand. The elements are the objects of the theme (docs/PARADIGM.md, 5.8):
# PREFIX_KIND, their pictures the parts named in their `parts:`. A theme that has no such objects (the looks of
# before: night, day, ocean) still works - the element is drawn from the theme's colours.
#
#   L = look_load()                     the look as it is now
#   look_changed(L)                     has Settings changed it since: then load again and draw everything anew
#   look_c(LK, role)                    a colour, from LK = [] kept by the program (loaded the first time asked)
#   look_renew(LK)                      Settings changed the look: LK holds the new one, and 1; else 0
#                                       (v3.2.18: these two were copied into 34 programs as _c and _look_new)
#   look_colour(L, role)                a colour, 0xRRGGBB
#   look_element(L, x, y, kind, state)  an element drawn: button, go, field, tick, switch, tab, panel, bar, plate
#   look_size(L, kind)                  [wide, tall] of that element in this theme
#   look_slider(L, x, y, value)         a slider at value 0 .. 1000
#   look_frame(L, x, y, w, h)           a panel of any size (w, h as look_fit gives them)
#   look_fit(n)                         a width or a height a frame can have: the next that fits its pieces
#
# This file is compiled into the programs that name it: the standard asks for a function of the system instead
# (PARADIGM 6.3) - it becomes one when the shower of pages is written (T123). Until then it is the one place.


def _lk_hex(t):
    n = 0
    i = 1
    while i < 7 and i < len(t):
        c = ord(t[i])
        v = 0
        if c >= 48 and c <= 57:
            v = c - 48
        elif c >= 65 and c <= 70:
            v = c - 55
        elif c >= 97 and c <= 102:
            v = c - 87
        n = n * 16 + v
        i = i + 1
    return n


def _lk_trim(t):
    a = 0
    b = len(t)
    while a < b and (t[a] == " " or t[a] == "/" or t[a] == "*" or ord(t[a]) == 13 or ord(t[a]) == 9):
        a = a + 1
    while b > a and (t[b - 1] == " " or ord(t[b - 1]) == 13 or ord(t[b - 1]) == 9):
        b = b - 1
    return t[a:b]


def _lk_number(t):
    n = 0
    for ch in t:
        c = ord(ch)
        if c >= 48 and c <= 57:
            n = n * 10 + c - 48
    return n


def _lk_head():
    # the first comment of the theme (the style object `theme`, or the system's own glass): its lines say the look
    css = ""
    if meta_of("theme", "type") != "":
        css = load_text("theme")
    elif meta_of("theme_glass", "type") != "":  # no look was chosen yet on this machine: the system's own, glass
        css = load_text("theme_glass")
    e = css.find("*/")
    if e < 0:
        return css
    return css[0:e]


def look_load():
    c = {"accent": 0x7B5CFF, "on": 0x00D6B4, "text": 0xECECF5, "text_dim": 0x9AA0B6, "ground": 0x0C0B16,
         "panel": 0x1C1A32, "panel_hi": 0x2A2840, "warn": 0xFFB020, "bad": 0xFF5C5C, "line": 0x3A3550}
    L = {"name": "", "prefix": "", "c": c, "raw": "", "stamp": cabinet_changes(), "parts": {}}
    head = _lk_head()
    L["raw"] = head
    for line in head.split("\n"):
        k = line.find(":")
        if k >= 0:
            key = _lk_trim(line[0:k])
            val = _lk_trim(line[k + 1:])
            if key == "look":
                L["name"] = val
            elif key == "prefix":
                L["prefix"] = val
            elif len(val) > 0 and val[0] == "#":
                c[key] = _lk_hex(val)
    return L


def look_changed(L):
    now = cabinet_changes()
    if now == L["stamp"]:
        return False
    L["stamp"] = now
    head = _lk_head()
    return head != L["raw"]


def look_c(LK, role):
    if len(LK) == 0:
        LK.append(look_load())
    return look_colour(LK[0], role)


def look_renew(LK):
    if len(LK) == 0:
        LK.append(look_load())
        return 0
    if look_changed(LK[0]):
        LK.pop()
        LK.append(look_load())
        return 1
    return 0


def look_dropdown(L, x, y, w, label, opened):
    # v3.2.23: a dropdown, closed: a box of the theme with the chosen value and an arrow (26 tall). The owner (14 Oct):
    # "a dropdown is missing - a button that changes when pressed is not serious where a dropdown or a slider can be"
    c = L["c"]
    edge = c["line"]
    if opened:
        edge = c["accent"]
    fill_round(x, y, w, 26, edge, 8)
    fill_round(x + 1, y + 1, w - 2, 24, c["panel_hi"], 7)
    text(x + 8, y + 5, label[0:(w - 30) // 8], c["text"])
    ax = x + w - 18                     # the arrow: down while closed, up while open
    i = 0
    while i < 5:
        if opened:
            fill(ax + 4 - i, y + 10 + i, 1 + 2 * i, 1, c["text_dim"])
        else:
            fill(ax + i, y + 10 + i, 9 - 2 * i, 1, c["text_dim"])
        i = i + 1
    return 26


def look_list(L, x, y, w, items, chosen):
    # the open list under a dropdown: a row (22 tall) an item, the chosen one lit; -> its height. A program keeps what
    # lay under it (rect_save) and finds the row clicked as (mouse y - y - 2) // 22
    c = L["c"]
    h = len(items) * 22 + 4
    fill_round(x, y, w, h, c["line"], 8)
    fill_round(x + 1, y + 1, w - 2, h - 2, c["panel"], 7)
    i = 0
    while i < len(items):
        if i == chosen:
            fill_round(x + 3, y + 2 + i * 22, w - 6, 22, c["accent"], 6)
        text(x + 8, y + 5 + i * 22, items[i][0:(w - 16) // 8], c["text"])
        i = i + 1
    return h


def look_colour(L, role):
    if role in L["c"]:
        return L["c"][role]
    return L["c"]["text"]


def _lk_parts(L, name):
    # the pictures of an element object, in their order: [start, wide, tall] each
    if name in L["parts"]:
        return L["parts"][name]
    out = []
    size = meta_of(name, "size")
    w = 0
    h = 0
    k = 0
    while k < len(size) and size[k] != "x":
        k = k + 1
    if k < len(size):
        w = _lk_number(size[0:k])
        h = _lk_number(size[k + 1:])
    one = ""
    for ch in meta_of(name, "parts") + ",":
        if ch != ",":
            one = one + ch
        else:
            a = 0
            while a < len(one) and one[a] != "=":
                a = a + 1
            b = a
            while b < len(one) and one[b] != "@":
                b = b + 1
            p = b
            while p < len(one) and one[p] != "+":
                p = p + 1
            if b < len(one) and one[a + 1:b] == "picture":
                out.append([_lk_number(one[b + 1:p]), w, h])
            one = ""
    L["parts"][name] = out
    return out


def look_size(L, kind):
    name = L["prefix"] + "_" + kind
    if L["prefix"] != "" and meta_of(name, "type") == "element":
        p = _lk_parts(L, name)
        if len(p) > 0:
            return [p[0][1], p[0][2]]
    if kind == "field":
        return [240, 44]
    if kind == "tick":
        return [28, 28]
    if kind == "switch":
        return [52, 32]
    if kind == "slider":
        return [220, 28]
    if kind == "tab":
        return [96, 36]
    if kind == "panel":
        return [320, 200]
    if kind == "bar":
        return [640, 56]
    if kind == "plate":
        return [64, 64]
    return [160, 44]


def look_element(L, x, y, kind, state):
    name = L["prefix"] + "_" + kind
    if L["prefix"] != "" and meta_of(name, "type") == "element":
        p = _lk_parts(L, name)
        if len(p) > 0:
            if state >= len(p):
                state = len(p) - 1
            if state < 0:
                state = 0
            image_part(x, y, name, p[state][0])
            return 1
    # a theme with no such object: the element from the theme's colours
    c = L["c"]
    s = look_size(L, kind)
    w = s[0]
    h = s[1]
    if kind == "button" or kind == "go" or kind == "tab":
        ink = c["panel_hi"]
        if kind == "go" or (kind == "tab" and state == 1):
            ink = c["accent"]
        if state == 1 and kind != "tab":
            ink = c["line"]
        if state == 2:
            ink = c["panel"]
        fill_round(x, y, w, h, ink, 10)
    elif kind == "field":
        ink = c["line"]
        if state == 1:
            ink = c["accent"]
        fill_round(x, y, w, h, ink, 8)
        fill_round(x + 1, y + 1, w - 2, h - 2, c["ground"], 7)
    elif kind == "tick":
        fill_round(x, y, w, h, c["line"], 6)
        if state == 1:
            fill_round(x + 2, y + 2, w - 4, h - 4, c["accent"], 5)
        else:
            fill_round(x + 2, y + 2, w - 4, h - 4, c["panel"], 5)
    elif kind == "switch":
        if state == 1:
            fill_round(x, y, w, h, c["on"], h // 2)
            fill_round(x + w - h + 3, y + 3, h - 6, h - 6, c["text"], (h - 6) // 2)
        else:
            fill_round(x, y, w, h, c["panel_hi"], h // 2)
            fill_round(x + 3, y + 3, h - 6, h - 6, c["text"], (h - 6) // 2)
    else:
        fill_round(x, y, w, h, c["line"], 12)
        fill_round(x + 1, y + 1, w - 2, h - 2, c["panel"], 11)
    return 0


def look_slider(L, x, y, value):
    c = L["c"]
    if value < 0:
        value = 0
    if value > 1000:
        value = 1000
    name = L["prefix"] + "_slider"
    if L["prefix"] != "" and meta_of(name, "type") == "element":
        p = _lk_parts(L, name)
        if len(p) >= 3:
            w = p[0][1]
            image_part(x, y, name, p[0][0])
            full = (value * w) // 1000
            if full > 6:
                fill_round(x, y + p[0][2] // 2 - 3, full, 6, c["accent"], 3)
            image_part(x + (value * (w - p[0][2])) // 1000, y, name, p[2][0])
            return 1
    fill_round(x, y + 11, 220, 6, c["panel_hi"], 3)
    full = (value * 220) // 1000
    if full > 6:
        fill_round(x, y + 11, full, 6, c["accent"], 3)
    fill_round(x + (value * 192) // 1000, y, 28, 28, c["text"], 14)
    return 0


def look_fit(n):
    if n < 48:
        return 48
    return 48 + ((n - 48 + 23) // 24) * 24


def look_frame(L, x, y, w, h):
    # a panel of any size: four corners, four edges and the middle, each 24 dots, laid side by side
    c = L["c"]
    name = L["prefix"] + "_frame"
    if L["prefix"] == "" or meta_of(name, "type") != "element":
        fill_round(x, y, w, h, c["line"], 10)
        fill_round(x + 1, y + 1, w - 2, h - 2, c["panel"], 9)
        return 0
    p = _lk_parts(L, name)
    if len(p) < 9:
        return 0
    across = (w - 48) // 24
    down = (h - 48) // 24
    row = 0
    while row < down + 2:
        py = y + row * 24
        base = 3
        if row == 0:
            base = 0
        elif row == down + 1:
            base = 6
        image_part(x, py, name, p[base][0])
        col = 0
        while col < across:
            image_part(x + 24 + col * 24, py, name, p[base + 1][0])
            col = col + 1
        image_part(x + 24 + across * 24, py, name, p[base + 2][0])
        row = row + 1
    return 1
