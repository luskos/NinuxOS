#!/usr/bin/env python3
# run_asm.py - the assembler of NinuxOS (pyton/asm.py) against NASM: the same bytes, or it is wrong.
#
#   python test/asm/run_asm.py
#
# Every source of the project that is assembled is made twice - by pyton/asm.py and by NASM - and
# the two images are compared byte for byte:
#   the boot sector, the kernel (as it is built and with PLAIN_KERNEL), its suits, the UEFI start
#   (if a build left its letters in build/work), the objects written as source (objects/*.kasm),
#   and programs compiled by py2asm: the examples for Windows and the programs of apps/py2asm.txt.
# NASM is wanted for this proof only; the build itself no longer calls it. What comes out is
# written to test/asm/RESULTS.md.

import glob
import os
import subprocess
import sys
import time

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.normpath(os.path.join(HERE, '..', '..'))
sys.path.insert(0, os.path.join(ROOT, 'pyton'))
import asm                              # noqa: E402
import asm2many                         # noqa: E402  (find_nasm)

OUT = os.path.join(ROOT, 'build', 'asm')


def by_nasm(nasm, src, include, define):
    out = os.path.join(OUT, 'nasm.bin')
    cmd = [nasm, '-f', 'bin', '-w-all'] + ['-D' + d for d in define]
    for d in list(include) + [os.path.dirname(os.path.abspath(src))]:
        cmd += ['-I', d + os.sep]
    r = subprocess.run(cmd + ['-o', out, src], capture_output=True, text=True)
    if r.returncode != 0:
        return None, r.stderr.strip().split('\n')[0][:200]
    return open(out, 'rb').read(), ''


def sources():
    """(what it is, the source, folders for %include, names defined)"""
    yield 'the boot sector', 'boot/Boot.kasm', [], []
    yield 'the kernel', 'kernel/Kernel.kasm', [], []
    yield 'the kernel, plain', 'kernel/Kernel.kasm', [], ['PLAIN_KERNEL']
    for f in sorted(glob.glob(os.path.join(ROOT, 'kernel', 'suits', '*.kasm'))):
        yield 'a suit', os.path.relpath(f, ROOT).replace(os.sep, '/'), [], []
    if os.path.exists(os.path.join(ROOT, 'build', 'work', 'uefi_font.bin')):
        yield 'the UEFI start', 'boot/Uefi.kasm', [os.path.join(ROOT, 'build', 'work')], ['FONT_FILE="uefi_font.bin"']
    for f in sorted(glob.glob(os.path.join(ROOT, 'objects', '*.kasm'))):
        yield 'an object', os.path.relpath(f, ROOT).replace(os.sep, '/'), [], []
    programs = [('pyton/examples/%s.py' % n, 'win64', n) for n in ('basics', 'more', 'garbage')]
    listing = os.path.join(ROOT, 'apps', 'py2asm.txt')
    for line in open(listing).read().splitlines() if os.path.exists(listing) else []:
        p = line.split('#')[0].split()
        if len(p) == 2:
            programs.append(('apps/' + p[0], 'ninux', p[1]))
    for source, target, name in programs:
        text = os.path.join(OUT, name + '.asm')
        r = subprocess.run([sys.executable, os.path.join(ROOT, 'pyton', 'py2asm.py'), os.path.join(ROOT, source), '--target', target,
                            '--name', name, '-o', text], capture_output=True, text=True)
        if r.returncode != 0:
            yield 'a program', source, None, [(r.stdout + r.stderr).strip()[:200]]
        else:
            yield 'a program for %s (%s)' % ('Windows' if target == 'win64' else 'NinuxOS', source), text, [os.path.join(ROOT, 'pyton')], []


def main():
    os.makedirs(OUT, exist_ok=True)
    nasm = asm2many.find_nasm()
    bad = same = skipped = 0
    lines = []
    ours_time = nasm_time = 0.0
    for what, src, include, define in sources():
        name = os.path.relpath(src, ROOT).replace(os.sep, '/') if os.path.isabs(src) else src
        if include is None:
            said = 'py2asm stopped: ' + define[0]
            bad += 1
        else:
            path = src if os.path.isabs(src) else os.path.join(ROOT, src)
            t = time.time()
            want, why = by_nasm(nasm, path, include, define)
            nasm_time += time.time() - t
            if want is None:
                said = 'NASM refuses it too (%s) - not compared' % why
                skipped += 1
            else:
                t = time.time()
                try:
                    got = asm.assemble_file(path, include, define)[0]
                except asm.Wrong as e:
                    got = None
                    said = 'REFUSED - ' + str(e).replace('\n', ' ')[:300]
                ours_time += time.time() - t
                if got == want:
                    said = 'the same %d bytes' % len(got)
                    same += 1
                else:
                    if got is not None:
                        n = 0
                        while n < min(len(got), len(want)) and got[n] == want[n]:
                            n += 1
                        said = 'DIFFERENT - %d bytes and NASM\'s %d, the same for the first %d' % (len(got), len(want), n)
                    bad += 1
        print('%-44s %s' % (name, said))
        lines.append('- %s, `%s`: %s' % (what, name, said))
    total = '%d sources the same as NASM\'s, %d different or refused, %d NASM does not take either' % (same, bad, skipped)
    took = 'pyton/asm.py took %.1f s for all of them, NASM %.1f s' % (ours_time, nasm_time)
    print(total + '; ' + took)
    with open(os.path.join(HERE, 'RESULTS.md'), 'w', encoding='utf-8', newline='\n') as f:
        f.write('# The assembler of NinuxOS against NASM (version %s)\n\n' % open(os.path.join(ROOT, 'VERSION')).read().strip())
        f.write('Made by `python test/asm/run_asm.py`: every source assembled by pyton/asm.py and by NASM, the images compared\n'
                'byte for byte.\n\n**%s.** %s.\n\n' % (total, took) + '\n'.join(lines) + '\n')
    return 1 if bad else 0


if __name__ == '__main__':
    sys.exit(main())
