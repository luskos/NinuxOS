#!/usr/bin/env python3
# py2many.py - py2asm for many machines: a program in low PyTon compiled for a processor of your choice.
#
#   python pyton/py2many.py SOURCE [--target NAME | all] [--out FOLDER] [--list]
#
# For each target the folder gets: the image that starts on that machine (QEMU -kernel / -bios),
# and the program as assembly text - for x86 in six ways of writing (NASM, YASM, FASM, MASM, GNU as
# in Intel and in AT&T syntax), for the others in the syntax of GNU as. What the language is:
# pyton/many/front.py. What is compiled first of all with it: the seed of the kernel,
# kernel/seed/Seed.asmo.

import argparse
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from many import targets                # noqa: E402
from many import front                  # noqa: E402


def build(source_path, target, out):
    source = open(source_path, encoding='utf-8').read()
    program = front.compile_source(source, target.w, target.name, os.path.basename(source_path),
                                   getattr(target, 'prelude', ''), getattr(target, 'builtins', None))
    made = target.build(program, '%s for %s' % (os.path.basename(source_path), target.name))
    os.makedirs(out, exist_ok=True)
    image = os.path.join(out, target.image_name)
    open(image, 'wb').write(made['image'])
    for name, text in made['texts'].items():
        open(os.path.join(out, name), 'w', encoding='utf-8', newline='\n').write(text)
    return program, image


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('source', nargs='?')
    ap.add_argument('--target', default='all')
    ap.add_argument('--out', default=None)
    ap.add_argument('--list', action='store_true')
    a = ap.parse_args()
    known = targets()
    if a.list or not a.source:
        for name, t in known.items():
            print('%-12s %s, a word of %d bits' % (name, t.name, 8 * t.w))
        return 0
    names = list(known) if a.target == 'all' else [a.target]
    for name in names:
        if name not in known:
            sys.exit('py2many: no back for %s (--list names them)' % name)
        out = a.out or os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'build', 'seed')
        folder = os.path.normpath(os.path.join(out, name))
        try:
            _, image = build(a.source, known[name], folder)
        except front.Wrong as e:
            sys.exit('py2many: ' + str(e))
        print('%-12s %s (%d bytes)' % (name, image, os.path.getsize(image)))
    return 0


if __name__ == '__main__':
    sys.exit(main())
