#!/usr/bin/env python3
# run_full.py - the full PyTon on every machine: is it still Python, and is it the same everywhere?
#
#   python test/full/run_full.py [part of a target's name ...]
#
# Every program of pyton/examples/full/ is
#   run by real Python                                  - what it prints is the measure;
#   made low PyTon (pyton/many/full.py) and its steps walked on this machine with a word of 8, 4
#       and 2 bytes (front.run)                         - must print what Python prints;
#   compiled for every target, started in QEMU          - must print, byte for byte, what the walk
#       with that machine's word printed.
# A program ends with the line `the end`; that is how the test knows a machine is done.
# (A line ends \r\n on a serial line and \n in Python; that one difference is put aside.)

import os
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.normpath(os.path.join(HERE, '..', '..'))
sys.path.insert(0, os.path.join(ROOT, 'pyton'))
sys.path.insert(0, os.path.join(ROOT, 'test', 'seed'))
import py2many                          # noqa: E402
import run_seed                         # noqa: E402  (QEMU and its serial line)
from many import front, full, targets   # noqa: E402

EX = os.path.join(ROOT, 'pyton', 'examples', 'full')
DONE = b'the end\r\n'


def main():
    want = sys.argv[1:]
    out = os.path.join(ROOT, 'build', 'full')
    bad = 0
    lines = []
    for file in sorted(f for f in os.listdir(EX) if f.endswith('.py')):
        name = file[:-3]
        path = os.path.join(EX, file)
        python = subprocess.run([sys.executable, path], capture_output=True).stdout.replace(b'\r\n', b'\n')
        walked = {}
        for t in targets().values():
            if (t.w, t.heap) in walked:
                continue
            p = front.compile_source(full.translate(open(path, encoding='utf-8').read(), file, t.heap), t.w, 'this machine', file)
            walked[(t.w, t.heap)] = front.run(p)
        said = []
        for (w, heap), got in sorted(walked.items()):
            same = got.replace(b'\r\n', b'\n') == python
            bad += not same
            said.append('a word of %d bits, %d bytes of heap: %s' % (8 * w, heap, 'the same as Python' if same else 'NOT what Python prints'))
            if not same:
                a, b = got.replace(b'\r\n', b'\n'), python
                n = 0
                while n < min(len(a), len(b)) and a[n] == b[n]:
                    n += 1
                print('    walked: %r\n    python: %r' % (a[max(0, n - 30):n + 60], b[max(0, n - 30):n + 60]))
        print('%s: Python prints %d bytes; walked here - %s' % (file, len(python), '; '.join(said)))
        lines.append('## %s\n\nPython prints %d bytes. The steps walked on this machine: %s.\n' % (file, len(python), '; '.join(said)))
        for tname, t in targets().items():
            if want and not any(x in tname for x in want):
                continue
            try:
                _, image = py2many.build(path, t, os.path.join(out, name, tname), full=True)
            except Exception as e:      # a machine too small for it says so when it is built
                said = 'not built: %s' % str(e)[:160]
                print('%-12s %s' % (tname, said))
                lines.append('- **%s** (%s): %s' % (tname, t.name, said))
                bad += 1
                continue
            cmd = t.qemu(image)
            exe = run_seed.find(cmd[0])
            if exe is None:
                print('%-12s QEMU for it is not on this machine' % tname)
                bad += 1
                continue
            got, why = run_seed.talk([exe] + cmd[1:], typed=[], done=DONE)
            open(os.path.join(out, name, tname, 'serial.log'), 'wb').write(got)
            expect = walked[(t.w, t.heap)]
            if got == expect:
                said = 'ok - %d bytes of image, %d bytes said, the same as walked' % (os.path.getsize(image), len(got))
            else:
                bad += 1
                n = 0
                while n < min(len(got), len(expect)) and got[n] == expect[n]:
                    n += 1
                said = 'WRONG %s- the same for %d bytes of %d; then it said %r, expected %r' % (
                    why + ' ' if why else '', n, len(expect), got[n:n + 50], expect[n:n + 50])
            print('%-12s %s' % (tname, said))
            lines.append('- **%s** (%s, a word of %d bits): %s' % (tname, t.name, 8 * t.w, said))
        lines.append('')
    if not want:
        with open(os.path.join(HERE, 'RESULTS.md'), 'w', encoding='utf-8', newline='\n') as f:
            f.write('# The full PyTon on every machine (version %s)\n\n' % open(os.path.join(ROOT, 'VERSION')).read().strip())
            f.write('Made by `python test/full/run_full.py`: each program run by real Python, walked here as low PyTon, and\n'
                    'started in QEMU on every target; what each printed is compared.\n\n' + '\n'.join(lines) + '\n')
    return 1 if bad else 0


if __name__ == '__main__':
    sys.exit(main())
