#!/usr/bin/env python3
# run_syntax.py - programs compiled by py2asm and written anew for the other assemblers of x86.
#
#   python test/syntax/run_syntax.py
#
# For each program below: py2asm writes it for NASM, pyton/asm2many.py reads that text and
# writes it for YASM, FASM, MASM and GNU as (Intel and AT&T) into build/syntax/. Proved:
#   the reading - the lines read are written back for NASM and must assemble to the very bytes
#       of the original;
#   each text whose assembler is on this machine (YASM, GNU as; FASM if it is found) - it must
#       assemble, and a program for Windows so made is run and must print what NASM's prints.
#       (The bytes are not compared: assemblers choose different encodings of one instruction.)
# An object of NinuxOS is assembled, not run, here. MASM is not tried.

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
            said = 'ok - read and written back for NASM: ' + made[-1][1]
            want = None
            if target == 'win64':
                exe = os.path.join(out, name + '.nasm.exe')
                open(exe, 'wb').write(asm2many.assemble(asm, exe + '.bin'))
                want = subprocess.run([exe], capture_output=True, timeout=60).stdout
            for syntax, text, _ in made[1:-1]:
                if not asm2many.have(syntax):
                    said += '; %s: not on this machine' % syntax
                    continue
                exe = os.path.join(out, '%s.%s.exe' % (name, syntax))
                why = asm2many.other(syntax, text, exe)
                if why:
                    said += '; %s: DOES NOT ASSEMBLE - %s' % (syntax, why[:200])
                    bad += 1
                elif want is None:
                    said += '; %s: assembles' % syntax
                else:
                    got = subprocess.run([exe], capture_output=True, timeout=60).stdout
                    if got == want and want:
                        said += '; %s: runs and prints the same %d bytes' % (syntax, len(want))
                    else:
                        said += '; %s: RUNS DIFFERENTLY' % syntax
                        bad += 1
        except (asm2many.Wrong, subprocess.TimeoutExpired, OSError) as e:
            said = 'WRONG - ' + str(e)[:300]
            bad += 1
        print('%-8s %s' % (name, said))
        lines.append('- **%s** (%s, %s): %s' % (name, source, target, said))
    with open(os.path.join(HERE, 'RESULTS.md'), 'w', encoding='utf-8', newline='\n') as f:
        f.write('# py2asm written for the other assemblers (version %s)\n\n' % open(os.path.join(ROOT, 'VERSION')).read().strip())
        f.write('Made by `python test/syntax/run_syntax.py`. Each text is assembled by its own assembler where that one is on\n'
                'this machine; a program for Windows so made is run and must print what NASM\'s prints. MASM is not tried.\n\n'
                + '\n'.join(lines) + '\n')
    return 1 if bad else 0


if __name__ == '__main__':
    sys.exit(main())
