#!/usr/bin/env python3
# make_bible.py - the King James Bible as a text object of the cabinet (NinuxOS v3.2.17; T38).
#
#   python tools/make_bible.py --use      build/add/bible_text.asmo (the next build puts it in)
#
# assets/bible/kjv_pg10.txt is the King James Version exactly as Project Gutenberg gives it
# (ebook #10, in the public domain: "You may copy it, give it away or re-use it ... with almost
# no restrictions whatsoever" - its own header says so). This reads it once, finds the 66 books
# by their table-of-contents titles, and lays the text out afresh as one flat object the app
# apps/Bible.asmo reads directly with load_text("bible_text") and searches with PyTon's own
# string finding - no parsing at runtime, and nothing of the text itself is changed, only its
# shape on the disk: a line `\xa7BookName` before each book, then one line per verse,
# `chapter:verse text`, the verse's own line breaks joined into one line. A typographic
# apostrophe (the only letter outside plain ASCII in the whole text) is turned into a plain one,
# so the object fits the system's one-byte encoding; no word is added, removed or changed.

import argparse
import os
import re
import struct
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.normpath(os.path.join(HERE, '..'))
SRC = os.path.join(ROOT, 'assets', 'bible', 'kjv_pg10.txt')
ADD = os.path.join(ROOT, 'build', 'add')

sys.path.insert(0, HERE)
import build_disk                                                    # noqa: E402

SHORT = ['Genesis', 'Exodus', 'Leviticus', 'Numbers', 'Deuteronomy', 'Joshua', 'Judges', 'Ruth',
    '1 Samuel', '2 Samuel', '1 Kings', '2 Kings', '1 Chronicles', '2 Chronicles', 'Ezra', 'Nehemiah',
    'Esther', 'Job', 'Psalms', 'Proverbs', 'Ecclesiastes', 'Song of Solomon', 'Isaiah', 'Jeremiah',
    'Lamentations', 'Ezekiel', 'Daniel', 'Hosea', 'Joel', 'Amos', 'Obadiah', 'Jonah', 'Micah', 'Nahum',
    'Habakkuk', 'Zephaniah', 'Haggai', 'Zechariah', 'Malachi',
    'Matthew', 'Mark', 'Luke', 'John', 'Acts', 'Romans', '1 Corinthians', '2 Corinthians', 'Galatians',
    'Ephesians', 'Philippians', 'Colossians', '1 Thessalonians', '2 Thessalonians', '1 Timothy',
    '2 Timothy', 'Titus', 'Philemon', 'Hebrews', 'James', '1 Peter', '2 Peter', '1 John', '2 John',
    '3 John', 'Jude', 'Revelation']


def parse(path):
    """the raw text from Project Gutenberg -> [{"name": a short name, "chapters": [[verse, ...], ...]}]"""
    lines = open(path, encoding='utf-8').read().split('\n')
    start = next(i for i, l in enumerate(lines) if l.startswith('*** START OF'))
    end = next(i for i, l in enumerate(lines) if l.startswith('*** END OF'))
    body = lines[start + 1:end]

    i = 0
    while body[i].strip() == '':
        i += 1
    if body[i] != 'The Old Testament of the King James Version of the Bible':
        sys.exit('make_bible: the table of contents is not where it was - has the source text changed shape?')
    i += 1
    toc = []
    while body[i] != 'The New Testament of the King James Bible':
        if body[i].strip():
            toc.append(body[i].strip())
        i += 1
    i += 1
    while True:
        if body[i].strip():
            if body[i].strip() == 'The Old Testament of the King James Version of the Bible':
                break
            toc.append(body[i].strip())
        i += 1
    if len(toc) != 66:
        sys.exit('make_bible: found %d book titles, not 66 - has the source text changed shape?' % len(toc))

    def flush(name, raw_lines, books):
        text = '\n'.join(raw_lines)
        chapters = {}
        parts = re.split(r'(\d+):(\d+)\s+', text)
        j = 1
        while j < len(parts):
            c, v, t = int(parts[j]), int(parts[j + 1]), parts[j + 2]
            chapters.setdefault(c, {})[v] = ' '.join(t.split())
            j += 3
        maxc = max(chapters) if chapters else 0
        chaplist = []
        for c in range(1, maxc + 1):
            vs = chapters.get(c, {})
            maxv = max(vs) if vs else 0
            chaplist.append([vs.get(v, '') for v in range(1, maxv + 1)])
        books.append({'name': name, 'chapters': chaplist})

    titles_left = list(toc)
    books = []
    cur_lines = []
    current_title = None
    n = len(body)
    while i < n:
        line = body[i].strip()
        if titles_left and line == titles_left[0]:
            if current_title is not None:
                flush(SHORT[len(books)], cur_lines, books)
            current_title = titles_left.pop(0)
            cur_lines = []
        elif current_title is not None:
            cur_lines.append(body[i])
        i += 1
    if current_title is not None:
        flush(SHORT[len(books)], cur_lines, books)
    if len(books) != 66:
        sys.exit('make_bible: found %d books, not 66' % len(books))
    missing = [(b['name'], ci + 1, vi + 1) for b in books for ci, ch in enumerate(b['chapters'])
               for vi, v in enumerate(ch) if v == '']
    if missing:
        sys.exit('make_bible: %d verses came out empty (a line the parser did not expect) - first: %s'
                  % (len(missing), missing[0]))
    return books


def flatten(books):
    """books -> the one text the app reads: a line marking each book, then one line a verse"""
    lines = []
    for b in books:
        lines.append('\xa7' + b['name'])
        for ci, ch in enumerate(b['chapters']):
            for vi, v in enumerate(ch):
                lines.append('%d:%d %s' % (ci + 1, vi + 1, v))
    return '\n'.join(lines).replace('’', "'")


def main():
    ap = argparse.ArgumentParser(description='the King James Bible as a text object of the cabinet (T38)')
    ap.add_argument('--use', action='store_true', help='write build/add/bible_text.asmo (the next build puts it in)')
    a = ap.parse_args()
    if not os.path.exists(SRC):
        sys.exit('make_bible: %s is not there (fetch Project Gutenberg ebook #10, the King James Bible, public '
                  'domain, and put it there unchanged)' % SRC)
    books = parse(SRC)
    verses = sum(len(c) for b in books for c in b['chapters'])
    chapters = sum(len(b['chapters']) for b in books)
    blob = flatten(books)
    print('make_bible: %d books, %d chapters, %d verses, %d bytes' % (len(books), chapters, verses, len(blob)))
    raw = blob.encode('cp1251')
    data = struct.pack('<QQ', 1, len(raw)) + raw                          # T_STR (pyton/runtime.inc): a plain text
    obj = build_disk.make_object(data, ['type:text', 'name:bible_text',
        'label:the King James Bible (Project Gutenberg ebook #10, public domain)'])
    if a.use:
        os.makedirs(ADD, exist_ok=True)
        out = os.path.join(ADD, 'bible_text.asmo')
        open(out, 'wb').write(obj)
        print('make_bible: -> %s (%d bytes) - the next build puts it into the cabinet' % (out, len(obj)))
    else:
        print('make_bible: %d bytes made, not written (--use writes build/add/bible_text.asmo)' % len(obj))


if __name__ == '__main__':
    main()
