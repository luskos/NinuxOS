#!/usr/bin/env python3
# dump_source.py - the whole source of NinuxOS in ONE text file: every text file of the project, one after
# another, each under a line that says where it lies in the project (NinuxOS v3.2.02).
#
#   python tools/dump_source.py [OUT]        default: build/source/NinuxOS_source.txt
#
# The owner (14 October 2026): "the simplest: one text file that is a dump of all the files of the operating
# system and their code and where they would lie in the project ... one after another, as text, as the source
# is. In one single file."
# The files are the ones the locked texts of the image hold (tools/source_container.py: what git knows and is a
# text, without build/ and backup/). At the top stands a list: every file with the line of the dump it begins at.
# The file is NOT locked - it is the source in the clear: it stays on the PC (build/source/ is not in git and
# is not put on a stick).

import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.normpath(os.path.join(HERE, '..'))
sys.path.insert(0, HERE)
import source_container as sc          # noqa: E402

OUT = os.path.join(ROOT, 'build', 'source', 'NinuxOS_source.txt')
BAR = '=' * 100


def text_of(path):
    raw = open(path, 'rb').read().rstrip(b'\0')
    try:
        t = raw.decode('utf-8')
    except UnicodeDecodeError:
        t = raw.decode('cp1251', 'replace')
    t = t.replace('\r\n', '\n').replace('\r', '\n')
    return t if t.endswith('\n') or not t else t + '\n'


def dump(out=OUT):
    files = []
    for f in sc.tracked_files():
        path = os.path.join(ROOT, f)
        if not os.path.isfile(path) or f.startswith(sc.NOT_TEXTS) or f.startswith('build/source/'):
            continue
        if os.path.getsize(path) >= sc.TEXT_UP_TO or not sc.is_text(path):
            continue
        files.append((f, text_of(path)))
    version = open(os.path.join(ROOT, 'VERSION')).read().strip()
    head = ['NinuxOS v%s - the whole source in one file: %d files, one after another.' % (version, len(files)),
            'Each file begins with a bar, a line FILE: where it lies in the project, and a bar.',
            'Made by tools/dump_source.py. Look for "FILE: name" to jump to a file.',
            '',
            'THE FILES (the line of this dump each begins at, its lines, its place in the project):',
            '']
    at = len(head) + len(files) + 2 + 3         # the first line of the first file's text: after the list, an empty line, its three head lines
    index = []
    for name, t in files:
        n = t.count('\n')
        index.append('%9d %8d  %s' % (at, n, name))
        at += 4 + n                             # bar, FILE, bar, the text, an empty line
    os.makedirs(os.path.dirname(out), exist_ok=True)
    with open(out, 'w', encoding='utf-8', newline='\n') as o:
        o.write('\n'.join(head + index) + '\n\n')
        for name, t in files:
            o.write('%s\nFILE: %s\n%s\n%s\n' % (BAR, name, BAR, t))
    print('dump: %d files, %d lines, %d bytes -> %s' % (len(files), at - 1, os.path.getsize(out), os.path.relpath(out, ROOT)))
    return out


if __name__ == '__main__':
    dump(sys.argv[1] if len(sys.argv) > 1 else OUT)
