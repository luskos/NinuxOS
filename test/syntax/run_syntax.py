#!/usr/bin/env python3
# run_syntax.py - programs compiled by py2asm and written anew for the other assemblers of x86.
#
#   python test/syntax/run_syntax.py
#
# For each program below: py2asm writes it for NASM, pyton/asm2many.py reads that text and
# writes it for YASM, FASM, MASM and GNU as (Intel and AT&T) into build/syntax/. What is proved
# here is the reading: the lines read are written back for NASM and must assemble to the very
# bytes of the original. What the other assemblers make of their texts is not proved here -
# none of them is on this machine - and a count is kept of the operands that deserve a look.

import os
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.normpath(os.path.join(HERE, '..', '..'))
sys.path.insert(0, os.path.join(ROOT, 'pyton'))
import asm2many                         # noqa: E402

PROGRAMS = [('pyton/examples/basics.py', 'win64', 'basics'), ('pyton/examples/more.py', 'win64', 'more'),
            ('apps/Layers.asmo', 'ninux', 'layers'), ('apps/Lolz.asmo', 'ninux', 'lolz'), ('apps/Desk2.asmo', 'ninux', 'desk2'),
            ('apps/Acpi.asmo', 'ninux', 'acpi')]


def main():
    out = os.path.join(ROOT, 'build', 'syntax')
    os.makedirs(out, exist_ok=True)
    bad = 0
    lines = []
    for source, target, name in PROGRAMS:
        asm = os.path.join(out, name + '.asm')
        r = subprocess.run([sys.executable, os.path.join(ROOT, 'pyton', 'py2asm.py'), os.path.join(ROOT, source), '--target', target,
                            '--name', name, '-o', asm], capture_output=True, text=True)
        if r.returncode != 0:
            print('%-8s py2asm: %s' % (name, (r.stdout + r.stderr).strip()[:300]))
            bad += 1
            continue
        try:
            made = asm2many.convert(asm, asm2many.SYNTAXES, check=True)
            doubts = max(d for _, _, d in made)
            said = 'ok - %s; written for %s%s' % (made[-1][1], ', '.join(s for s, _, _ in made[1:-1]),
                                                 ('; %d operand(s) made of several places to look at (MASM, GNU as Intel)' % doubts) if doubts else '')
        except asm2many.Wrong as e:
            said = 'WRONG - ' + str(e)[:300]
            bad += 1
        print('%-8s %s' % (name, said))
        lines.append('- **%s** (%s, %s): %s' % (name, source, target, said))
    with open(os.path.join(HERE, 'RESULTS.md'), 'w', encoding='utf-8', newline='\n') as f:
        f.write('# py2asm written for the other assemblers (version %s)\n\n' % open(os.path.join(ROOT, 'VERSION')).read().strip())
        f.write('Made by `python test/syntax/run_syntax.py`. "ok" means: read from NASM\'s text and written back for NASM, the\n'
                'program assembles to the same bytes. The texts for YASM, FASM, MASM and GNU as are in build/syntax/ and are\n'
                'not proved here: none of those assemblers is on this machine.\n\n' + '\n'.join(lines) + '\n')
    return 1 if bad else 0


if __name__ == '__main__':
    sys.exit(main())
