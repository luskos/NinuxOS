#!/usr/bin/env python3
# theme_glass.py - the system theme `glass`: the elements of an interface as objects (NinuxOS v3.1.87; standard P1).
#
# The owner (13 October 2026): "for a start make a system theme with elements, based on iOS 26 - so we shall have
# material for Interfacer, and a strictly typed theme for the operating system ... a new design, like Apple's."
# The look is of that family - clear glass over what lies behind, round shapes, a bright rim, one accent colour -
# and every dot of it is reckoned here: no picture of Apple's is used.
#
#   python tools/theme_glass.py            writes docs/theme_glass.png - the elements laid out over a wallpaper, to look at
#   tools/build_disk.py                    takes objects() and puts them into the drawer `glassui` of the image
#
# Every element is a functional object written by docs/PARADIGM.md:
#   type:element   kind: what it is (TYPES below - the kinds and the parts each must have: the typed theme)
#   size:WxH       the size of its pictures
#   parts:         its DATA, one raw block: name=kind@start+length[ !when it is kept], ...
#                  a part of kind `picture` is a picture as the system keeps one: width, height (4 bytes each),
#                  then 4 bytes a dot - so the system draws it straight from where it lies in the object
#   theme:glass    standard:P1
# A picture part (`rgba`) is 4 bytes a dot - blue, green, red, and how solid the dot is (0 clear .. 255 solid) -
# line after line; it is of the object's size unless the part says its own (`rgba:28x28`).
# The numbers of the theme (TOKENS) travel as the object `glass` (type:theme) and as the style sheet `theme_glass`.

import math
import os
import struct
import sys
import zlib

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)

TOKENS = [      # the theme, as numbers: name, value, what it is
    ('accent', '#2F7BFF', 'the one colour that says "this acts": a filled button, a tick, the part of a slider that is full'),
    ('on', '#22C9A0', 'a switch that is on'),
    ('text', '#F4F6FB', 'letters over glass'),
    ('text_dim', '#A9B0C3', 'letters that say less'),
    ('ground', '#10121C', 'what lies behind when nothing else does'),
    ('panel', '#1B1F2E', 'a block that stands out of the ground'),
    ('panel_hi', '#2A3350', 'a block that is marked: a chosen line, the head of a table'),
    ('line', '#3A4160', 'a thin edge'),
    ('warn', '#FFB340', 'a thing to notice'),
    ('bad', '#FF5C5C', 'a thing that went wrong'),
    ('glass', '#FFFFFF38', 'the body of glass: white, a fifth solid'),
    ('glass_down', '#FFFFFF5C', 'glass that is pressed'),
    ('glass_off', '#FFFFFF1A', 'glass that cannot be used now'),
    ('rim', '#FFFFFFC0', 'the bright edge at the top of a piece of glass'),
    ('rim_low', '#FFFFFF40', 'the same edge at its bottom'),
    ('well', '#00000040', 'a place to type in: glass with a shade inside'),
    ('radius', '14', 'how round a corner is, in dots; a button and a switch are round to their half height'),
    ('radius_panel', '28', 'the corner of a panel'),
    ('tall', '44', 'the height of a thing to be pressed'),
    ('gap', '12', 'the room between two things'),
]

TYPES = {       # the kinds of element and the parts each must have, in this order - the typed theme
    'button': ['state', 'up', 'down', 'off'],
    'field': ['state', 'value', 'plain', 'focus'],
    'tick': ['value', 'off', 'on'],
    'switch': ['value', 'off', 'on'],
    'slider': ['value', 'track', 'fill', 'knob'],
    'tab': ['value', 'off', 'on'],
    'panel': ['face'],
    'bar': ['face'],
    'plate': ['face'],
    'frame': ['tl', 't', 'tr', 'l', 'm', 'r', 'bl', 'b', 'br'],        # a panel of any size, from nine pieces
}


def colour(text):
    t = text.lstrip('#')
    r, g, b = int(t[0:2], 16), int(t[2:4], 16), int(t[4:6], 16)
    a = int(t[6:8], 16) if len(t) > 6 else 255
    return r, g, b, a


TOK = {name: value for name, value, what in TOKENS}


def far(px, py, w, h, r):
    """how far the middle of a dot is outside a rectangle with round corners (below 0: inside)"""
    qx = abs(px - w / 2.0) - (w / 2.0 - r)
    qy = abs(py - h / 2.0) - (h / 2.0 - r)
    return math.hypot(max(qx, 0.0), max(qy, 0.0)) + min(max(qx, qy), 0.0) - r


def cut(pic, x, y, w, h):
    return [row[x:x + w] for row in pic[y:y + h]]


def glass(w, h, r, body, rim_top=None, rim_low=None, shine=1.0, inside_shade=0.0, flat=False):
    """a piece of glass: [r, g, b, a] for every dot, line after line"""
    br, bg, bb, ba = colour(body)
    rt = colour(rim_top or TOK['rim'])
    rl = colour(rim_low or TOK['rim_low'])
    out = []
    for y in range(h):
        row = []
        t = y / max(1, h - 1)
        for x in range(w):
            d = far(x + 0.5, y + 0.5, w, h, r)
            cover = min(1.0, max(0.0, 0.5 - d))
            if cover <= 0.0:
                row.append((0, 0, 0, 0))
                continue
            # the body: a little lighter at the top, a little darker at the bottom
            light = 1.0 + 0.10 * (1.0 - t) - 0.10 * t
            if flat:                    # (a piece that is laid side by side with itself: the same from top to bottom)
                light = 1.0
            cr, cg, cb = min(255, br * light), min(255, bg * light), min(255, bb * light)
            ca = ba / 255.0
            # a shine across the upper third, as light lies on glass
            if shine > 0 and t < 0.45:
                s = shine * 0.16 * (1.0 - t / 0.45)
                cr, cg, cb = cr + (255 - cr) * s, cg + (255 - cg) * s, cb + (255 - cb) * s
                ca = min(1.0, ca + s * 0.5)
            # a shade inside (a place to type in)
            if inside_shade > 0:
                ca = min(1.0, ca + 0.0)
                edge = min(1.0, max(0.0, (-d) / 6.0))
                dark = inside_shade * (1.0 - 0.5 * edge)
                cr, cg, cb = cr * (1 - dark), cg * (1 - dark), cb * (1 - dark)
            # the rim: bright at the top, faint at the bottom, a dot and a half wide
            edge = min(1.0, max(0.0, 1.0 - (-d) / 1.6))
            if edge > 0:
                rr = rt[0] + (rl[0] - rt[0]) * t
                rg = rt[1] + (rl[1] - rt[1]) * t
                rb = rt[2] + (rl[2] - rt[2]) * t
                ra = (rt[3] + (rl[3] - rt[3]) * t) / 255.0 * edge
                cr, cg, cb = cr + (rr - cr) * ra, cg + (rg - cg) * ra, cb + (rb - cb) * ra
                ca = ca + (1.0 - ca) * ra
            row.append((int(cr), int(cg), int(cb), int(255 * ca * cover)))
        out.append(row)
    return out


def over(under, top, ox=0, oy=0):
    """one picture laid over another (both lists of rows of [r, g, b, a]); the lower one is changed and given back"""
    for y, row in enumerate(top):
        yy = y + oy
        if yy < 0 or yy >= len(under):
            continue
        for x, (r, g, b, a) in enumerate(row):
            xx = x + ox
            if a == 0 or xx < 0 or xx >= len(under[yy]):
                continue
            ur, ug, ub, ua = under[yy][xx]
            fa = a / 255.0
            na = fa + ua / 255.0 * (1 - fa)
            if na <= 0:
                continue
            nr = (r * fa + ur * ua / 255.0 * (1 - fa)) / na
            ng = (g * fa + ug * ua / 255.0 * (1 - fa)) / na
            nb = (b * fa + ub * ua / 255.0 * (1 - fa)) / na
            under[yy][xx] = (int(nr), int(ng), int(nb), int(255 * na))
    return under


def clear(w, h):
    return [[(0, 0, 0, 0)] * w for _ in range(h)]


def stroke(pic, points, wide, ink):
    """a line through the points, `wide` dots thick, with soft edges"""
    r, g, b, a = ink
    h, w = len(pic), len(pic[0])
    line = clear(w, h)
    for y in range(h):
        for x in range(w):
            best = 1e9
            for (x0, y0), (x1, y1) in zip(points, points[1:]):
                dx, dy = x1 - x0, y1 - y0
                t = ((x + 0.5 - x0) * dx + (y + 0.5 - y0) * dy) / float(dx * dx + dy * dy)
                t = min(1.0, max(0.0, t))
                best = min(best, math.hypot(x + 0.5 - (x0 + dx * t), y + 0.5 - (y0 + dy * t)))
            cover = min(1.0, max(0.0, wide / 2.0 + 0.5 - best))
            if cover > 0:
                line[y][x] = (r, g, b, int(a * cover))
    return over(pic, line)


def knob(size):
    """the round white thing a switch and a slider are moved by, with a soft shade under it"""
    pic = clear(size, size)
    c = size / 2.0
    for y in range(size):
        for x in range(size):
            d = math.hypot(x + 0.5 - c, y + 0.5 - c + 0.6) - (c - 2.0)
            shade = min(1.0, max(0.0, 1.0 - (d + 1.0) / 2.5)) * 0.35
            if shade > 0:
                pic[y][x] = (0, 0, 0, int(255 * shade))
    top = clear(size, size)
    for y in range(size):
        for x in range(size):
            d = math.hypot(x + 0.5 - c, y + 0.5 - c) - (c - 2.5)
            cover = min(1.0, max(0.0, 0.5 - d))
            if cover > 0:
                v = 255 - int(14 * y / size)
                top[y][x] = (v, v, v, int(255 * cover))
    return over(pic, top)


def raw(pic):
    """the picture as the system keeps one: blue, green, red, how solid - a dot after a dot"""
    out = bytearray()
    for row in pic:
        for r, g, b, a in row:
            out += bytes((b, g, r, a))
    return bytes(out)


def pict(pic):
    """a picture as the system keeps one: its width and its height (4 bytes each), then its dots"""
    return struct.pack('<II', len(pic[0]), len(pic)) + raw(pic)


def element(name, kind, label, w, h, parts):
    """parts: [(name, kind, bytes, when)] in the order TYPES asks -> (name, DATA, the lines of META)"""
    assert [p[0] for p in parts] == TYPES[kind], (name, [p[0] for p in parts], TYPES[kind])
    data = bytearray()
    said = []
    for pname, pkind, pbytes, when in parts:
        said.append('%s=%s@%d+%d%s' % (pname, pkind, len(data), len(pbytes), (' !' + when) if when else ''))
        data += pbytes
    lines = ['type:element', 'name:' + name, 'label:' + label, 'kind:' + kind, 'size:%dx%d' % (w, h),
             'parts:' + ', '.join(said), 'theme:glass', 'standard:P1',
             'data:an element of an interface (docs/PARADIGM.md); its parts are named in parts:', 'made:tools/theme_glass.py']
    return name, bytes(data), lines


def strip(w, h):
    """a piece of a bar that goes from edge to edge: glass with its bright rim along the top"""
    out = []
    for y in range(h):
        t = y / max(1, h - 1)
        a = 0.20 + 0.06 * (1.0 - t)
        edge = max(0.0, 1.0 - y / 1.6)
        a = a + (0.72 - a) * edge
        out.append([(236, 240, 255, int(255 * a))] * w)
    return out


def skins():
    """what the desk of today draws with: pictures (objects of type image, every dot saying how solid it is).
    The elements above are for the pages to come; these are the same glass cut for the taskbar as it is now."""
    acc = TOK['accent']
    return [('gls_bar', strip(64, 34)),                                 # the taskbar: laid side by side across the screen
            ('gls_start', glass(28, 24, 10, acc + 'F0')),
            ('gls_shell', glass(28, 24, 10, '#FFFFFF30')),
            ('gls_chip', glass(104, 24, 12, '#FFFFFF2C')),              # a program that runs
            ('gls_chip_on', glass(104, 24, 12, acc + 'E0')),            # the one that has the keys
            ('gls_clock', glass(160, 24, 12, '#00000040', rim_top='#FFFFFF70', rim_low='#FFFFFF20', shine=0.0))]


def pictures():
    """every picture of the theme: {name: rows}"""
    p = {}
    line = int(TOK['tall'])
    half = line // 2
    acc = TOK['accent']
    # a button of glass, and one filled with the accent
    p['button_up'] = glass(160, line, half, TOK['glass'])
    p['button_down'] = glass(160, line, half, TOK['glass_down'], shine=0.4)
    p['button_off'] = glass(160, line, half, TOK['glass_off'], rim_top='#FFFFFF50', rim_low='#FFFFFF20', shine=0.0)
    p['go_up'] = glass(160, line, half, acc + 'E6')
    p['go_down'] = glass(160, line, half, '#1F5FD6F2', shine=0.3)
    p['go_off'] = glass(160, line, half, acc + '55', rim_top='#FFFFFF50', rim_low='#FFFFFF20', shine=0.0)
    # a field to type in
    p['field_plain'] = glass(240, line, int(TOK['radius']), '#FFFFFF24', inside_shade=0.55, shine=0.0)
    p['field_focus'] = glass(240, line, int(TOK['radius']), '#FFFFFF30', rim_top=acc + 'FF', rim_low=acc + 'C0', inside_shade=0.45, shine=0.0)
    # a tick
    p['tick_off'] = glass(28, 28, 8, TOK['glass'])
    p['tick_on'] = stroke(glass(28, 28, 8, acc + 'F0'), [(7.5, 14.5), (12.0, 19.0), (20.5, 9.0)], 2.6, (255, 255, 255, 255))
    # a switch
    p['switch_off'] = over(glass(52, 32, 16, TOK['glass'], shine=0.3), knob(28), 2, 2)
    p['switch_on'] = over(glass(52, 32, 16, TOK['on'] + 'F0', shine=0.3), knob(28), 22, 2)
    # a slider: its groove, the same groove full, the knob
    groove = clear(220, 28)
    p['slider_track'] = over(groove, glass(220, 6, 3, '#FFFFFF40', shine=0.0), 0, 11)
    p['slider_fill'] = over(clear(220, 28), glass(220, 6, 3, acc + 'FF', shine=0.0), 0, 11)
    p['slider_knob'] = knob(28)
    # one of several to choose from
    p['tab_off'] = glass(96, 36, 18, '#FFFFFF14', rim_top='#FFFFFF40', rim_low='#FFFFFF18', shine=0.0)
    p['tab_on'] = glass(96, 36, 18, '#FFFFFF66')
    # the large pieces
    p['panel'] = glass(320, 200, int(TOK['radius_panel']), '#FFFFFF2A', shine=0.5)
    p['bar'] = glass(640, 56, 28, '#FFFFFF30', shine=0.6)
    p['plate'] = glass(64, 64, 16, '#FFFFFF33')
    p['frame'] = glass(72, 72, 20, '#141A30D8', rim_top='#FFFFFFA0', rim_low='#FFFFFF38', shine=0.0, flat=True)
    return p


def objects():
    """(name, DATA, META lines) for every object of the theme - the elements, the numbers, the style sheet"""
    p = pictures()
    one = b'\0'
    line = int(TOK['tall'])
    out = [
        element('gl_button', 'button', 'Button', 160, line,
                [('state', 'byte', one, ''), ('up', 'picture', pict(p['button_up']), ''), ('down', 'picture', pict(p['button_down']), ''), ('off', 'picture', pict(p['button_off']), '')]),
        element('gl_go', 'button', 'Button, the one that acts', 160, line,
                [('state', 'byte', one, ''), ('up', 'picture', pict(p['go_up']), ''), ('down', 'picture', pict(p['go_down']), ''), ('off', 'picture', pict(p['go_off']), '')]),
        element('gl_field', 'field', 'Field', 240, line,
                [('state', 'byte', one, ''), ('value', 'text', bytes(128), 'leave'), ('plain', 'picture', pict(p['field_plain']), ''), ('focus', 'picture', pict(p['field_focus']), '')]),
        element('gl_tick', 'tick', 'Tick', 28, 28,
                [('value', 'byte', one, 'leave'), ('off', 'picture', pict(p['tick_off']), ''), ('on', 'picture', pict(p['tick_on']), '')]),
        element('gl_switch', 'switch', 'Switch', 52, 32,
                [('value', 'byte', one, 'leave'), ('off', 'picture', pict(p['switch_off']), ''), ('on', 'picture', pict(p['switch_on']), '')]),
        element('gl_slider', 'slider', 'Slider', 220, 28,
                [('value', 'number', struct.pack('<q', 500), 'leave'), ('track', 'picture', pict(p['slider_track']), ''), ('fill', 'picture', pict(p['slider_fill']), ''),
                 ('knob', 'picture', pict(p['slider_knob']), '')]),
        element('gl_tab', 'tab', 'Tab', 96, 36,
                [('value', 'byte', one, 'leave'), ('off', 'picture', pict(p['tab_off']), ''), ('on', 'picture', pict(p['tab_on']), '')]),
        element('gl_panel', 'panel', 'Panel', 320, 200, [('face', 'picture', pict(p['panel']), '')]),
        element('gl_bar', 'bar', 'Bar', 640, 56, [('face', 'picture', pict(p['bar']), '')]),
        element('gl_plate', 'plate', 'Plate', 64, 64, [('face', 'picture', pict(p['plate']), '')]),
        element('gl_frame', 'frame', 'Frame', 24, 24,
                [(n, 'picture', pict(cut(p['frame'], fx, fy, 24, 24)), '') for n, fx, fy in
                 (('tl', 0, 0), ('t', 24, 0), ('tr', 48, 0), ('l', 0, 24), ('m', 24, 24), ('r', 48, 24),
                  ('bl', 0, 48), ('b', 24, 48), ('br', 48, 48))]),
    ]
    for name, pic in skins():
        h, w = len(pic), len(pic[0])
        out.append((name, pict(pic),
                    ['type:image', 'name:' + name, 'kind:image', 'alpha:yes', 'data:image %dx%d, the theme glass' % (w, h),
                     'theme:glass', 'standard:P1', 'made:tools/theme_glass.py']))
    numbers = ''.join('%s:%s\n' % (name, value) for name, value, what in TOKENS).encode('latin-1')
    out.append(('glass', numbers, ['type:theme', 'name:glass', 'label:Glass', 'kind:theme', 'standard:P1',
                                   'elements:' + ','.join(o[0] for o in out if o[2][0] == 'type:element'),
                                   'data:the numbers of the theme glass, a line name:value each', 'made:tools/theme_glass.py']))
    css = look_head('glass', 'gl', TOK) + '''/* theme_glass - the look of the theme glass, for the pages NET shows (use_theme("theme_glass")).
   NET has no round corners and no see-through yet: this is the theme's colours, not its glass. */
body { background: %(ground)s; color: %(text)s; margin: 0; }
.top { background: #1B1F2E; padding: 14px 24px; border-bottom: 2px solid %(accent)s; }
.top h1 { color: %(text)s; margin: 0; }
.muted { color: %(text_dim)s; }
.wrap { padding: 8px 24px; }
.cards { display: flex; gap: 16px; }
.card { border-radius: 28px; background: #1B1F2E; border: 1px solid #3A4160; padding: 12px; width: 300px; }
.card h3 { color: %(accent)s; margin-top: 0; }
button { border-radius: 22px; background: %(accent)s; color: #FFFFFF; border: 1px solid #8FB6FF; }
a { color: %(accent)s; }
.gold { color: %(on)s; }
input { border-radius: 14px; background: #0B0D15; color: %(text)s; border: 1px solid #3A4160; }
''' % TOK
    out.append(('theme_glass', css.encode('latin-1'), ['type:style', 'name:theme_glass', 'label:Glass', 'kind:style', 'lang:css',
                                                        'data:CSS style sheet', 'standard:P1', 'made:tools/theme_glass.py']))
    return out


def look_head(name, prefix, numbers):
    """the first lines of a style sheet: the name of the look and its colours by role (pyton/look.ptn reads them)"""
    roles = ('accent', 'on', 'text', 'text_dim', 'ground', 'panel', 'panel_hi', 'line', 'warn', 'bad')
    s = '/* look: %s' % name + chr(10) + 'prefix: %s' % prefix + chr(10)
    for r in roles:
        s += '%s: %s' % (r, numbers[r][:7]) + chr(10)
    return s + '*/' + chr(10)


def png(path, pic):
    h, w = len(pic), len(pic[0])
    rows = b''.join(b'\0' + bytes(v for dot in row for v in dot[:3]) for row in pic)

    def chunk(kind, body):
        return struct.pack('>I', len(body)) + kind + body + struct.pack('>I', zlib.crc32(kind + body) & 0xFFFFFFFF)
    open(path, 'wb').write(b'\x89PNG\r\n\x1a\n' + chunk(b'IHDR', struct.pack('>IIBBBBB', w, h, 8, 2, 0, 0, 0))
                           + chunk(b'IDAT', zlib.compress(rows, 9)) + chunk(b'IEND', b''))


def sheet():
    """the elements laid out over a wallpaper like the system's, to look at"""
    w, h = 960, 600
    back = []
    for y in range(h):
        row = []
        for x in range(w):
            u, v = x / w, y / h
            r = int(150 * (1 - u) * (1 - v) + 40 * u * (1 - v) + 190 * (1 - u) * v + 70 * u * v)
            g = int(20 * (1 - u) * (1 - v) + 120 * u * (1 - v) + 110 * (1 - u) * v + 40 * u * v)
            b = int(90 * (1 - u) * (1 - v) + 110 * u * (1 - v) + 20 * (1 - u) * v + 210 * u * v)
            row.append((r, g, b, 255))
        back.append(row)
    p = pictures()
    over(back, p['bar'], 160, 24)
    over(back, p['tab_on'], 180, 34)
    over(back, p['tab_off'], 284, 34)
    over(back, p['tab_off'], 388, 34)
    over(back, p['panel'], 40, 110)
    over(back, p['button_up'], 64, 134)
    over(back, p['button_down'], 64, 190)
    over(back, p['button_off'], 64, 246)
    over(back, p['panel'], 400, 110)
    over(back, p['go_up'], 424, 134)
    over(back, p['go_down'], 424, 190)
    over(back, p['go_off'], 424, 246)
    over(back, p['field_plain'], 40, 340)
    over(back, p['field_focus'], 300, 340)
    over(back, p['tick_off'], 580, 346)
    over(back, p['tick_on'], 620, 346)
    over(back, p['switch_off'], 670, 344)
    over(back, p['switch_on'], 736, 344)
    over(back, p['slider_track'], 40, 420)
    over(back, p['slider_fill'][:], 40, 420)
    cut = [[dot if x < 130 else (0, 0, 0, 0) for x, dot in enumerate(row)] for row in p['slider_fill']]
    over(back, p['slider_track'], 300, 420)
    over(back, cut, 300, 420)
    over(back, p['slider_knob'], 416, 420)
    for i in range(6):
        over(back, p['plate'], 560 + i * 0, 0, ) if False else None
    for i in range(5):
        over(back, p['plate'], 40 + i * 80, 500)
    over(back, p['panel'], 600, 380)
    return back


if __name__ == '__main__':
    out = os.path.join(ROOT, 'docs', 'theme_glass.png')
    png(out, sheet())
    total = 0
    for name, data, lines in objects():
        total += len(data)
        print('%-12s %7d bytes  %s' % (name, len(data), [l for l in lines if l.startswith(('kind:', 'size:'))]))
    print('written', out, '-', total, 'bytes of DATA in all')
