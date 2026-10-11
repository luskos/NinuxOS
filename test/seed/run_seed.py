#!/usr/bin/env python3
# run_seed.py - the seed of the kernel compiled for every machine and started on each in QEMU.
#
#   python test/seed/run_seed.py [part of a target's name ...]
#
# For each target: kernel/seed/Seed.asmo is compiled (pyton/py2many.py), QEMU of that processor
# starts the image with its serial line on a socket, the lines below are typed into its shell,
# and everything it wrote is compared, byte for byte, with what the same program writes when its
# steps are walked on this machine (front.run) with a word of the same size. So a difference
# is a fault of that back, not of the program.

import os
import socket
import subprocess
import sys
import time

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.normpath(os.path.join(HERE, '..', '..'))
sys.path.insert(0, os.path.join(ROOT, 'pyton'))
import py2many                          # noqa: E402
from many import front, targets         # noqa: E402

TYPED = ['help', 'list', 'show readme', 'meta hanoi', 'fib', 'run sort ninuxos', 'echo one two  three', 'show fib',
         'nosuch', '', 'bits', 'trainman', 'vatman', 'banks', 'check', 'off']
QEMU_DIRS = (os.environ.get('QEMU_DIR', ''), r'C:\Program Files\qemu', r'C:\msys64\mingw64\bin')


def find(exe):
    import shutil
    p = shutil.which(exe)
    if p:
        return p
    for d in QEMU_DIRS:
        if d and os.path.exists(os.path.join(d, exe + '.exe')):
            return os.path.join(d, exe + '.exe')
    return None


def talk(cmd, seconds=40, slow=False, typed=None, done=b'The machine stops.'):
    """QEMU started with its serial line on a socket; the lines typed one by one; all it wrote.
    slow: letter by letter - for a port that keeps few letters and drops the rest (SuperH's keeps 16)"""
    s = socket.socket()
    s.bind(('127.0.0.1', 0))
    port = s.getsockname()[1]
    s.close()
    proc = subprocess.Popen(cmd + ['-display', 'none', '-no-reboot', '-monitor', 'none',
                                   '-serial', 'tcp:127.0.0.1:%d,server=on,wait=on' % port],
                            stdout=subprocess.PIPE, stderr=subprocess.PIPE)
    got = b''
    try:
        c = None
        for _ in range(100):
            try:
                c = socket.create_connection(('127.0.0.1', port), timeout=5)
                break
            except OSError:
                time.sleep(0.1)
        if c is None:
            return got, 'QEMU did not open its serial line: ' + proc.stderr.read().decode('latin-1')[:300]
        c.settimeout(0.5)
        end = time.time() + seconds
        todo = list(TYPED if typed is None else typed)
        prompts = 0
        while time.time() < end:
            try:
                part = c.recv(4096)
            except socket.timeout:
                part = b''
            except OSError:
                break
            got += part
            if any(d in got for d in ((done,) if isinstance(done, bytes) else done)):
                time.sleep(0.3)
                try:
                    got += c.recv(4096)
                except OSError:
                    pass
                break
            if got.count(b'ninux> ') > prompts and todo:
                prompts += 1
                line = todo.pop(0).encode() + b'\r'
                if slow:
                    for ch in line:
                        c.sendall(bytes([ch]))
                        time.sleep(0.02)
                else:
                    c.sendall(line)
            if proc.poll() is not None and not part:
                break
        return got, ''
    finally:
        proc.kill()
        proc.wait()


def main():
    want = sys.argv[1:]
    bad = 0
    out = os.path.join(ROOT, 'build', 'seed')
    lines = []
    for name, t in targets().items():
        if want and not any(w in name for w in want):
            continue
        program, image = py2many.build(os.path.join(ROOT, 'kernel', 'seed', 'Seed.asmo'), t, os.path.join(out, name))
        expect = front.run(program, ''.join(x + '\r' for x in TYPED).encode())
        cmd = t.qemu(image)
        exe = find(cmd[0])
        if exe is None:
            print('%-12s QEMU for it is not on this machine (%s)' % (name, cmd[0]))
            bad += 1
            continue
        got, why = talk([exe] + cmd[1:], slow=getattr(t, 'slow_keys', False))
        open(os.path.join(out, name, 'serial.log'), 'wb').write(got)
        open(os.path.join(out, name, 'expected.log'), 'wb').write(expect)
        if got == expect:
            said = 'ok - %d bytes of image, %d bytes said, the same as expected' % (os.path.getsize(image), len(got))
        else:
            bad += 1
            n = 0
            while n < min(len(got), len(expect)) and got[n] == expect[n]:
                n += 1
            said = 'WRONG %s- the same for %d bytes of %d; then it said %r, expected %r' % (
                why + ' ' if why else '', n, len(expect), got[n:n + 40], expect[n:n + 40])
        print('%-12s %s' % (name, said))
        lines.append('- **%s** (%s, a word of %d bits): %s' % (name, t.name, 8 * t.w, said))
        if name.startswith('x86'):
            # the same seed from its texts for the other assemblers, each assembled by its own and started
            import asm2many
            for syntax in ('nasm', 'yasm', 'fasm', 'gas-intel', 'gas-att'):
                text = os.path.join(out, name, 'seed.%s.%s' % (syntax, 's' if syntax.startswith('gas') else 'asm'))
                if not asm2many.have(syntax):
                    said = 'its assembler is not on this machine'
                else:
                    other = os.path.join(out, name, 'seed.%s.bin' % syntax)
                    if syntax == 'nasm':
                        why = ''
                        open(other, 'wb').write(asm2many.assemble(text, other))
                    else:
                        why = asm2many.other(syntax, text, other, t.bits, 0x100000, 'boot')
                    if why:
                        said = 'DOES NOT ASSEMBLE - ' + why[:200]
                        bad += 1
                    else:
                        got, _ = talk([exe] + t.qemu(other)[1:])
                        said = 'ok - assembled by its own assembler, started, said the same' if got == expect else 'WRONG - it starts differently'
                        bad += got != expect
                print('%-12s %s' % ('  ' + syntax, said))
                lines.append('  - the text for %s: %s' % (syntax, said))
    if not want:
        with open(os.path.join(HERE, 'RESULTS.md'), 'w', encoding='utf-8', newline='\n') as f:
            f.write('# The seed of the kernel on every machine (version %s)\n\n' % open(os.path.join(ROOT, 'VERSION')).read().strip())
            f.write('Made by `python test/seed/run_seed.py`: compiled, started in QEMU, typed to, and what it wrote compared\n'
                    'with what the same steps write when walked on this machine.\n\n' + '\n'.join(lines) + '\n')
    return 1 if bad else 0


if __name__ == '__main__':
    sys.exit(main())
