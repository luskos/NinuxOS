#!/usr/bin/env python3
# texts.py - everything the system writes on the screen, in one file (T26 of the owner's list).
#
#   python tools/texts.py            gathers the texts into lang/texts.tsv and brings the files of the
#                                    languages (lang/es.tsv, ru.tsv, zh.tsv, hi.tsv) up to it
#   python tools/texts.py --count    only says how many there are and where they come from
#
# The system is not to be translated piece by piece: every text it can show is taken out of the
# sources into one list, and a language is one file beside that list.
#
#   lang/texts.tsv     a line a text:   its mark <TAB> where it stands (the first place) <TAB> how many
#                      places <TAB> is it shown (yes / maybe / log: a line of the system's log) <TAB> the text
#   lang/XX.tsv        a line a text:   its mark <TAB> the text in English <TAB> the text in that language
#                      (empty until somebody writes it; what is written is kept when the list is made anew;
#                      a text that left the system goes to the end, under "# no longer in the system")
#
# The mark of a text is the first eight letters of its SHA-1: the same text has the same mark
# wherever it stands, so it is translated once, and the system can find the translation by the
# text itself. In the files a new line is written \n, a tab \t, a backslash \\.
#
# Where the texts are taken from:
#   kernel/*.kasm, kernel/suits/*.kasm, boot/Uefi.kasm, objects/*.kasm    what stands in `db` between
#                                    quotes and reads as words (yes)
#   apps/*.asmo, scripts/*.asmo      the texts between quotes of a PyTon source: with a space in it
#                                    (yes), a single word that begins with a capital (maybe - it may be
#                                    a name of an object, which is not to be translated)
#   pages/*.asmo                     what stands between the tags of a page, and its title (yes)
# What is "maybe" is for a person to look at once: the file lang/not.tsv lists marks that are not
# to be translated (names, formats), and they are left out from then on.

import ast
import glob
import hashlib
import os
import re
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.normpath(os.path.join(HERE, '..'))
LANG = os.path.join(ROOT, 'lang')
LANGUAGES = {'es': 'Spanish', 'ru': 'Russian', 'zh': 'Mandarin Chinese', 'hi': 'Hindi'}
sys.path.insert(0, os.path.join(ROOT, 'pyton'))
import asm                              # noqa: E402  (the lines of assembly cut as the assembler cuts them)


def mark(text):
    return hashlib.sha1(text.encode('utf-8', errors='replace')).hexdigest()[:8]


def out_form(text):
    return text.replace('\\', '\\\\').replace('\t', '\\t').replace('\r', '').replace('\n', '\\n')


def in_form(text):
    return re.sub(r'\\(.)', lambda m: {'n': '\n', 't': '\t', '\\': '\\'}.get(m.group(1), m.group(1)), text)


def words(text):
    """does it read as something said to a person: at least one word of three letters, and little that is not letters"""
    if not re.search(r'[A-Za-z]{3}', text):
        return False
    plain = sum(1 for c in text if c.isalnum() or c in ' .,:;!?()\'"-/\n')
    return plain * 10 >= len(text) * 8


def from_assembly(path):
    """the texts of an assembly source: runs of `db` up to a zero"""
    found = []
    run = bytearray()

    def flush():
        for piece in bytes(run).split(b'\0'):
            try:
                t = piece.decode('utf-8')
            except UnicodeDecodeError:
                t = piece.decode('cp1251', errors='replace')
            if len(t) < 4 or not words(t) or not all(c == '\n' or ' ' <= c for c in t):
                continue
            if re.fullmatch(r'[a-z_]+:\S*\n?', t):            # a line of META (name:calc): not said to anybody
                continue
            if ' ' not in t.strip() and not t[0].isupper():   # one small word: a name, a word of a format
                continue
            found.append((t, True))
        del run[:]
    for raw in open(path, encoding='utf-8', errors='replace'):
        s = asm.no_comment(raw).strip()
        m = re.match(r'(?:[A-Za-z_.?@][\w.?@$]*:?\s+)?db\s+(.*)$', s, re.I)
        if not m or "'" not in s and '"' not in s and not run:
            if not m:
                flush()
                continue
        quoted = False
        piece = bytearray()
        for it in asm.split_top(m.group(1)):
            if len(it) >= 2 and it[0] in '\'"' and it[-1] == it[0]:
                piece += it[1:-1].encode('utf-8')
                quoted = True
            else:
                try:
                    piece.append(int(it, 0) & 255)
                except ValueError:
                    piece.append(0)
        if quoted or run:
            run += piece
        if not quoted and not run:
            flush()
    flush()
    return found


def from_pyton(path):
    """the texts between quotes of a PyTon source"""
    text = open(path, 'rb').read().replace(b'\0', b'').decode('utf-8', errors='replace')
    try:
        strings = [n.value for n in ast.walk(ast.parse(text)) if isinstance(n, ast.Constant) and isinstance(n.value, str)]
    except SyntaxError:
        strings = [m.group(2) for m in re.finditer(r'''(["'])((?:\\.|(?!\1).)*)\1''', text)]
    found = []
    for t in strings:
        t = t.strip('\n')
        if len(t) < 3 or not words(t):
            continue
        if ' ' in t.strip():
            found.append((t, True))
        elif t[0].isupper() and t.isalpha():
            found.append((t, False))
    return found


def from_page(path):
    """what a page says: its title, and what stands between its tags"""
    text = open(path, 'rb').read().replace(b'\0', b'').decode('utf-8', errors='replace')
    found = []
    for script in re.findall(r'(?is)<script[^>]*>(.*?)</script>', text):
        for m in re.finditer(r'''(["'])((?:\\.|(?!\1).)*)\1''', script):
            if ' ' in m.group(2).strip() and words(m.group(2)):
                found.append((m.group(2), True))
    text = re.sub(r'(?is)<(style|script)[^>]*>.*?</\1>', ' ', text)
    text = re.sub(r'(?s)<!--.*?-->', ' ', text)
    for piece in re.split(r'<[^>]*>', text):
        t = re.sub(r'\s+', ' ', piece).strip()
        if len(t) >= 2 and words(t):
            found.append((t, True))
    return found


def gather():
    """{mark: [text, first place, places, surely shown]} and the count of each kind of source"""
    texts = {}
    kinds = {}
    sources = []
    for pattern, reader, kind in (('kernel/*.kasm', from_assembly, 'the kernel'), ('kernel/suits/*.kasm', from_assembly, 'the suits'),
                                  ('boot/Uefi.kasm', from_assembly, 'the start'), ('objects/*.kasm', from_assembly, 'compiled objects'),
                                  ('apps/*.asmo', from_pyton, 'programs'), ('scripts/*.asmo', from_pyton, 'scripts'),
                                  ('pages/*.asmo', from_page, 'pages')):
        for path in sorted(glob.glob(os.path.join(ROOT, pattern))):
            sources.append((path, reader, kind))
    for path, reader, kind in sources:
        where = os.path.relpath(path, ROOT).replace(os.sep, '/')
        for text, sure in reader(path):
            k = mark(text)
            if k not in texts:
                texts[k] = [text, where, 0, sure]
                kinds[kind] = kinds.get(kind, 0) + 1
            texts[k][2] += 1
            texts[k][3] = texts[k][3] or sure
    return texts, kinds


def main():
    texts, kinds = gather()
    letters = sum(len(t[0]) for t in texts.values())
    print('%d different texts, %d letters in all; by where they were first met:' % (len(texts), letters))
    for kind, n in kinds.items():
        print('  %-18s %d' % (kind, n))
    print('  surely shown: %d; to be looked at (one word with a capital): %d' % (
        sum(1 for t in texts.values() if t[3]), sum(1 for t in texts.values() if not t[3])))
    if '--count' in sys.argv:
        return 0
    os.makedirs(LANG, exist_ok=True)
    never = set()
    not_file = os.path.join(LANG, 'not.tsv')
    if os.path.exists(not_file):
        never = {line.split('\t')[0] for line in open(not_file, encoding='utf-8') if line.strip() and line[0] != '#'}
    else:
        with open(not_file, 'w', encoding='utf-8', newline='\n') as f:
            f.write('# marks of texts that are not to be translated (names of objects, formats): a line a mark, then anything\n')
    order = sorted((k for k in texts if k not in never), key=lambda k: (texts[k][1], texts[k][0]))
    with open(os.path.join(LANG, 'texts.tsv'), 'w', encoding='utf-8', newline='\n') as f:
        f.write('# everything the system writes on the screen - made by tools/texts.py, not by hand\n# mark\twhere\tplaces\tshown\ttext\n')
        for k in order:
            t = texts[k]
            shown = 'log' if t[0].lstrip().startswith('[') else 'yes' if t[3] else 'maybe'
            f.write('%s\t%s\t%d\t%s\t%s\n' % (k, t[1], t[2], shown, out_form(t[0])))
    for code, name in LANGUAGES.items():
        path = os.path.join(LANG, code + '.tsv')
        have = {}
        if os.path.exists(path):
            for line in open(path, encoding='utf-8'):
                p = line.rstrip('\n').split('\t')
                if len(p) >= 3 and p[0][:1] != '#' and p[2]:
                    have[p[0]] = (p[1], p[2])
        with open(path, 'w', encoding='utf-8', newline='\n') as f:
            f.write('# %s - the third column is the text in that language; an empty one is not translated yet\n# mark\tEnglish\t%s\n' % (name, name))
            for k in order:
                f.write('%s\t%s\t%s\n' % (k, out_form(texts[k][0]), have[k][1] if k in have else ''))
            gone = [k for k in have if k not in texts or k in never]
            if gone:
                f.write('# no longer in the system\n')
                for k in gone:
                    f.write('%s\t%s\t%s\n' % (k, have[k][0], have[k][1]))
        done = sum(1 for k in order if k in have)
        print('  lang/%s.tsv: %d of %d written in %s' % (code, done, len(order), name))
    return 0


if __name__ == '__main__':
    sys.exit(main())
