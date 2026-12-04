#!/usr/bin/env python3
# to_look.py - a program's own colours turned into roles of the system's look (NinuxOS v3.1.89).
#
#   python tools/to_look.py apps/NAME.asmo [...]     rewrites the sources where they stand; says what it did
#
# The owner: "if the programs have to be rewritten by the standard for this to happen by itself, then you will
# rewrite them." A program must not carry colours: it asks the look for a role (pyton/look.ptn). This goes through a
# PyTon source and
#   - puts in `from look import ...`, the list LK and the two functions _c(role) and _look_new();
#   - turns every colour it knows (MAP below) into _c("role") - everywhere but in draw(), the program's own icon,
#     and, for white, only where it is the ink of a text (a white piece of chess stays white);
#   - where the program has _resized(), makes it draw itself anew when Settings changes the look.
# A colour it does not know it leaves and names: that is content (the squares of a board, the suits of cards) or a
# number someone has to give a role by hand.

import re
import sys

MAP = {}
for role, colours in {
    'ground': '0C0B16 12101E 0A0A14 12131C 0E0D18 101018 0B0A14 0F0E1A',
    'panel': '1C1A32 1E1C30 1A1828 1D1D27 1C1A28 181626 16152A 202020',
    'panel_hi': '262440 2A2840 33305A 1F4D3A 2C2A44 3A3A3A',
    'line': '3A3550 55526E 4A4760',
    'accent': '7B5CFF',
    'on': '00D6B4',
    'warn': 'FFB020',
    'bad': 'FF5C5C FF8A80',
    'text_dim': '7A8794 C9CEDE 9AA0B6 9B9DB2',
}.items():
    for c in colours.split():
        MAP[c] = role
INK = {'ECECF5': 'text', 'FFFFFF': 'text', 'F5F4FF': 'text'}     # only as the ink of a text

HEAD = '''LK = []         # the look of the system, as it was last read (pyton/look.ptn): no colour here is this program's own


def _c(role):
    if len(LK) == 0:
        LK.append(look_load())
    return look_colour(LK[0], role)


def _look_new():
    # has Settings changed the look since it was read: then it is read anew, and 1
    if len(LK) == 0:
        LK.append(look_load())
        return 0
    if look_changed(LK[0]):
        LK.pop()
        LK.append(look_load())
        return 1
    return 0

'''


def turn(path):
    s = open(path, encoding='latin-1').read()
    if 'look_load' in s:
        return path + ': already by the look'
    lines = s.split('\n')
    m = next((i for i, l in enumerate(lines) if l.startswith('META = ')), None)
    if m is None:
        return path + ': no META line - left as it is'
    out = []
    in_draw = False
    turned = 0
    left = {}
    for i, l in enumerate(lines):
        if l.startswith('def '):
            in_draw = l.startswith('def draw(')
        if not in_draw and not l.lstrip().startswith('#'):
            code, sep, note = l.partition('  #')

            def one(mo):
                nonlocal turned
                c = mo.group(1).upper()
                if c in MAP:
                    turned += 1
                    return '_c("%s")' % MAP[c]
                if c in INK and re.search(r'\btext(_big)?\(', code):
                    turned += 1
                    return '_c("%s")' % INK[c]
                if c not in ('000000',):
                    left[c] = left.get(c, 0) + 1
                return mo.group(0)
            code = re.sub(r'0x([0-9A-Fa-f]{6})\b', one, code)
            l = code + sep + note
        out.append(l)
    lines = out
    # the import, the list and the two functions
    lines.insert(m, 'from look import look_load, look_changed, look_colour, look_element, look_size, look_slider, look_frame, look_fit')
    m += 1
    k = m + 1
    while k < len(lines) and lines[k].strip() != '':
        k += 1
    lines[k + 1:k + 1] = HEAD.split('\n')
    s = '\n'.join(lines)
    live = 'opened anew'
    if 'def _resized():' in s:
        a = s.find('def open(')
        mo = re.search(r'\n( +)e = poll\(\)\n', s[a:])
        if mo:
            at = a + mo.end()
            ind = mo.group(1)
            s = s[:at] + ind + 'if _look_new() == 1:              # Settings changed the look: everything anew\n' + ind + '    _resized()\n' + s[at:]
            live = 'at once'
    open(path, 'w', encoding='latin-1', newline='\n').write(s)
    rest = ', '.join('%s x%d' % kv for kv in sorted(left.items(), key=lambda kv: -kv[1])[:8])
    return '%s: %d colours are roles now; follows a change of look %s; left as content: %s' % (path, turned, live, rest or '-')


for p in sys.argv[1:]:
    print(turn(p))
