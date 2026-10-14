# vex_bytes.py - a suit written with instructions our assembler (pyton/asm.py) does not know yet (AVX, FMA,
# SSE stores past the caches, fences) is kept as NAME.src; the lines marked ;VEX are turned into their bytes by
# NASM, each with the instruction as its comment, and NAME.kasm is written - what the build assembles. Run it when
# the .src changes:  python tools/vex_bytes.py kernel/suits/Bench.src
# (Vatman did the same by hand, v3.1.08. When asm.py learns these instructions, the .src is the .kasm.)
import os, re, subprocess, sys, tempfile

NASM = os.path.join(os.environ.get('LOCALAPPDATA', ''), 'bin', 'NASM', 'nasm.exe')


def bytes_of(instr):
    with tempfile.TemporaryDirectory() as d:
        src = os.path.join(d, 'one.asm')
        out = os.path.join(d, 'one.bin')
        open(src, 'w').write('bits 64\n' + instr + '\n')
        r = subprocess.run([NASM, '-f', 'bin', '-o', out, src], capture_output=True, text=True)
        if r.returncode != 0:
            raise SystemExit('NASM refused `%s`: %s' % (instr, r.stderr.strip()))
        return open(out, 'rb').read()


def main(path):
    out = []
    n = 0
    for line in open(path, encoding='utf-8').read().split('\n'):
        m = re.match(r'^(\s*)([^;]+?)\s*;VEX\s*$', line)
        if m:
            b = bytes_of(m.group(2))
            out.append('%sdb %s ; %s' % (m.group(1), ', '.join('0x%02x' % x for x in b), m.group(2)))
            n += 1
        else:
            out.append(line)
    text = '\n'.join(out)
    text = text.replace('(This file is Bench.src: the build makes Bench.kasm of it,',
                        '(Made from Bench.src by tools/vex_bytes.py:')
    dst = path[:-4] + '.kasm'
    open(dst, 'w', encoding='utf-8').write(text)
    print('%s: %d lines turned into bytes -> %s' % (path, n, dst))


if __name__ == '__main__':
    main(sys.argv[1])
