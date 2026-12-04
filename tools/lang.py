#!/usr/bin/env python3
# lang.py - the languages of the system made into objects of the cabinet (v3.0.97).
#
#   python tools/lang.py             makes build/add/lang_XX.asmo for every lang/XX.tsv that has
#                                    translations in it, and build/add/font.asmo with the letters
#                                    those languages need (the build calls this by itself)
#   python tools/lang.py --show      draws the added letters as dots, to look at
#
# A language is the file lang/XX.tsv (tools/texts.py makes it: mark, English, translation). Here
# it becomes the object lang_XX the kernel reads (kernel/New.kasm, "the system speaks other
# languages"): 'NXLG', how many, then for every translated text the FNV-1a number of its English
# bytes and the place of its translation, in the order of the numbers; then the translations.
#
# Letters. The system draws one byte as one letter, 256 of them, in the order of Windows-1251
# (Latin and Cyrillic): Russian and Bulgarian are there. Spanish wants sixteen letters that order
# has not. They are put in the places of the Serbian and Macedonian letters - no text of the
# system is in those languages - and into two empty places; a text is written to the object with
# those bytes (SPANISH below). The letters themselves are not drawn anew: an accent is laid over
# the letter the font already has, so they look like the rest whatever font is in use. This is
# the way for the languages that fit 256 letters; Mandarin and Hindi do not, and wait for letters
# of more than one byte.

import os
import struct
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.normpath(os.path.join(HERE, '..'))
sys.path.insert(0, HERE)
import build_disk                       # noqa: E402

LANG = os.path.join(ROOT, 'lang')
ADD = os.path.join(ROOT, 'build', 'add')
NAMES = {'es': 'Spanish', 'ru': 'Russian', 'zh': 'Mandarin Chinese', 'hi': 'Hindi', 'bg': 'Bulgarian'}

# a letter -> (the byte it takes in the system, the letter it is made of, what is laid over it)
SPANISH = {'á': (0x90, 'a', 'acute'), 'é': (0x9A, 'e', 'acute'), 'í': (0x9C, 'i', 'acute'), 'ó': (0x9D, 'o', 'acute'),
           'ú': (0x9E, 'u', 'acute'), 'ñ': (0x9F, 'n', 'tilde'), 'ü': (0x83, 'u', 'dots'),
           'Á': (0x80, 'A', 'acute'), 'É': (0x8A, 'E', 'acute'), 'Í': (0x8C, 'I', 'acute'), 'Ó': (0x8D, 'O', 'acute'),
           'Ú': (0x8E, 'U', 'acute'), 'Ñ': (0x8F, 'N', 'tilde'), 'Ü': (0x81, 'U', 'dots'),
           '¿': (0x98, '?', 'turned'), '¡': (0xAD, '!', 'turned')}
MARKS = {'acute': [0b00001100, 0b00011000], 'tilde': [0b00110010, 0b01001100], 'dots': [0b01101100]}


def fnv(data):
    h = 0x811C9DC5
    for b in data:
        h = ((h ^ b) * 0x01000193) & 0xFFFFFFFF
    return h


def in_form(text):
    out, i = '', 0
    while i < len(text):
        if text[i] == '\\' and i + 1 < len(text):
            out += {'n': '\n', 't': '\t', '\\': '\\'}.get(text[i + 1], text[i + 1])
            i += 2
        else:
            out += text[i]
            i += 1
    return out


def to_bytes(text):
    """a text as the bytes the system draws: Windows-1251, the Spanish letters in their places"""
    out = bytearray()
    for ch in text:
        if ch in SPANISH:
            out.append(SPANISH[ch][0])
        else:
            out += ch.encode('cp1251')          # raises for a letter the 256 do not hold
    return bytes(out)


def table(code):
    """lang/XX.tsv -> (the DATA of the object, how many texts, the lines that could not be written)"""
    path = os.path.join(LANG, code + '.tsv')
    pairs = {}
    bad = []
    for line in open(path, encoding='utf-8'):
        p = line.rstrip('\n').split('\t')
        if len(p) < 3 or p[0][:1] == '#' or not p[2]:
            continue
        english, said = in_form(p[1]), in_form(p[2])
        try:
            key, value = fnv(english.encode('utf-8')), to_bytes(said)
        except UnicodeEncodeError as e:
            bad.append('%s: a letter the system cannot draw yet (%s)' % (p[0], said[e.start:e.start + 1]))
            continue
        if key in pairs and pairs[key][0] != english:
            bad.append('%s: two texts with one number - one of them is left out' % p[0])
            continue
        pairs[key] = (english, value)
    keys = sorted(pairs)
    at = 8 + 8 * len(keys)
    head, body = b'', b''
    for k in keys:
        head += struct.pack('<II', k, at + len(body))
        body += pairs[k][1] + b'\0'
    return b'NXLG' + struct.pack('<I', len(keys)) + head + body, len(keys), bad


def out_form(text):
    """in_form's other way: a new line written \\n, a tab \\t, a backslash \\\\"""
    return text.replace('\\', '\\\\').replace('\n', '\\n').replace('\t', '\\t')


def program_of(where):
    """apps/Npad.asmo -> npad, objects/chronos.asmo.kasm -> chronos, kernel/... -> kernel, pages/Guide.asmo -> guide"""
    if where.startswith('kernel/') or where.startswith('boot/'):
        return 'kernel'
    return os.path.basename(where).split('.')[0].lower()


def tree(code):
    """v3.3.30 (T156): the language as a TREE the user can change - a text object, a section a program, a line a text:
    the English, a tab, the text in that language (empty: not written yet, shown in English). Langley (T157) opens it,
    changes a line and makes the table lang_XX anew from it; Npad can open it too. The bytes are the system's
    (Windows-1251, the Spanish letters in their places); a new line inside a text is written \\n, a tab \\t."""
    shown = {}
    for line in open(os.path.join(LANG, 'texts.tsv'), encoding='utf-8'):
        p = line.rstrip('\n').split('\t')
        if len(p) >= 5 and p[0][:1] != '#' and p[3] == 'yes':
            shown[p[0]] = program_of(p[1])
    said = {}
    for line in open(os.path.join(LANG, code + '.tsv'), encoding='utf-8'):
        p = line.rstrip('\n').split('\t')
        if len(p) >= 2 and p[0][:1] != '#' and p[0] in shown:
            said.setdefault(shown[p[0]], []).append((p[1], p[2] if len(p) > 2 else ''))
    name = NAMES.get(code, code)
    out = bytearray(('# The texts of NinuxOS in %s (%s): a language tree. [a program], then a line a text - the English,\n'
                     '# a tab, the text in %s; an empty one is shown in English. Langley changes it (or Npad).\n'
                     % (name, code, name)).encode('cp1251'))
    for prog in sorted(said):
        out += ('[%s]\n' % prog).encode('cp1251')
        for english, other in said[prog]:
            try:
                tail = to_bytes(other)          # (already written as \n, \t, \\ in lang/XX.tsv - kept so)
            except UnicodeEncodeError:
                tail = b''
            out += english.encode('cp1251', 'replace') + b'\t' + tail + b'\n'
    return bytes(out)


def letters(font):
    """the font (256 x 16 bytes) with the Spanish letters put together in their places"""
    font = bytearray(font)
    for ch, (code, of, how) in SPANISH.items():
        rows = list(font[ord(of) * 16:ord(of) * 16 + 16])
        if how == 'turned':                     # the same sign upside down, standing lower as it does in print
            ink = [i for i, r in enumerate(rows) if r]
            turned = [int('{:08b}'.format(rows[i])[::-1], 2) for i in reversed(ink)]
            left = min(('{:08b}'.format(r).find('1') for r in rows if r), default=0)
            new_left = min(('{:08b}'.format(r).find('1') for r in turned if r), default=0)
            shift = new_left - left             # kept where the sign stood from left to right
            turned = [(r << shift) & 255 if shift > 0 else r >> -shift for r in turned]
            rows = [0] * 16
            top = min(ink[0] + 2, 16 - len(turned))
            rows[top:top + len(turned)] = turned
        else:
            first = min(i for i, r in enumerate(rows) if r)
            if of == 'i':                       # its own dot goes: the accent stands there
                body = [i for i, r in enumerate(rows) if r]
                gap = next((i for i in range(body[0], body[-1]) if not rows[i]), None)
                if gap is not None:
                    for i in range(body[0], gap):
                        rows[i] = 0
                    first = gap + 1
            mark = MARKS[how]
            top = max(0, first - 1 - len(mark))
            for i, r in enumerate(mark):
                rows[top + i] = r
        font[code * 16:code * 16 + 16] = bytes(rows)
    return bytes(font)


def base_font():
    """the font the build is about to put in: the one make_font.py chose, else the one of v2.9.59"""
    for path in (os.path.join(ROOT, 'build', 'font', 'chosen.asmo'), os.path.join(ROOT, 'build', 'objects', 'font.asmo')):
        if os.path.exists(path):
            return build_disk.object_data(open(path, 'rb').read()), path
    sys.exit('lang: build/objects/font.asmo is not there')


def make(default=None, say=print):
    """the objects of every language that has texts; default: that one also as the object `lang`, the language at the start"""
    os.makedirs(ADD, exist_ok=True)
    made = []
    for name in sorted(os.listdir(LANG)) if os.path.isdir(LANG) else []:
        code = name[:-4]
        if not name.endswith('.tsv') or code in ('texts', 'not'):
            continue
        data, count, bad = table(code)
        out = os.path.join(ADD, 'lang_%s.asmo' % code)
        for b in bad[:5]:
            say('lang: %s: %s' % (code, b))
        if len(bad) > 5:
            say('lang: %s: ... and %d more lines not written' % (code, len(bad) - 5))
        if count == 0:
            if os.path.exists(out):
                os.remove(out)
            continue
        meta = ['type:data', 'name:lang_%s' % code, 'kind:language',
                'data:the texts of the system in %s: %d of them' % (NAMES.get(code, code), count), 'desktop:no', 'made:lang.py']
        open(out, 'wb').write(build_disk.make_object(data, meta))
        made.append((code, count))
        tmeta = ['type:text', 'name:tree_%s' % code, 'kind:langtree', 'lang:%s' % code,
                 'data:the language tree of %s - every program, its texts and theirs (Langley changes it)' % NAMES.get(code, code),
                 'desktop:no', 'made:lang.py']
        open(os.path.join(ADD, 'lang_tree_%s.asmo' % code), 'wb').write(build_disk.make_object(tree(code), tmeta))
        if code == default:
            meta[1] = 'name:lang'
            open(os.path.join(ADD, 'lang.asmo'), 'wb').write(build_disk.make_object(data, meta))
    if default is None and os.path.exists(os.path.join(ADD, 'lang.asmo')):
        os.remove(os.path.join(ADD, 'lang.asmo'))
    if default and default not in [c for c, _ in made]:
        sys.exit('lang: no texts are written in lang/%s.tsv - it cannot be the language at the start' % default)
    font, path = base_font()
    used = os.path.join(ADD, 'font.asmo')
    if os.path.exists(used) and not os.path.exists(os.path.join(ROOT, 'build', 'font', 'chosen.asmo')):
        made_by = build_disk.meta(open(used, 'rb').read(), 'made') or ''
        if made_by != 'lang.py':                # a font put there by make_font.py --use: kept beside, and built upon
            os.makedirs(os.path.dirname(os.path.join(ROOT, 'build', 'font', 'chosen.asmo')), exist_ok=True)
            os.replace(used, os.path.join(ROOT, 'build', 'font', 'chosen.asmo'))
            font, path = base_font()
    obj = build_disk.make_object(letters(font), [
        'type:font', 'name:font', 'kind:font',
        "data:the system's letters: 256 x 8x16 pixels, Windows-1251 with the Spanish letters (tools/lang.py)",
        'desktop:no', 'made:lang.py'])
    open(used, 'wb').write(obj)
    return made


def main():
    if '--show' in sys.argv:
        font = letters(base_font()[0])
        chars = list(SPANISH)
        for part in (chars[:8], chars[8:]):
            for r in range(16):
                print(' '.join(''.join('#' if font[SPANISH[c][0] * 16 + r] & (0x80 >> x) else '.' for x in range(8)) for c in part))
            print(' '.join(c.ljust(8) for c in part) + '\n')
        return 0
    for code, count in make():
        print('lang: build/add/lang_%s.asmo - %d texts in %s' % (code, count, NAMES.get(code, code)))
    print('lang: build/add/font.asmo - the letters, with the Spanish ones')
    return 0


if __name__ == '__main__':
    sys.exit(main())
