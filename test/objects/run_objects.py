#!/usr/bin/env python3
# run_objects.py - objects compiled by themselves, sent to a running seed, called there.
#
#   python test/objects/run_objects.py [part of a target's name ...]
#
# For each target the seed is started in QEMU and spoken to as a person would:
#   room            it says where an object that comes now is to lie, and how much is free
#   (here the object is compiled for that very place: pyton/py2many.py build_object)
#   load            the object is sent through the serial line, two hex letters a byte
#   list            its name must stand in the cabinet
#   NAME text       it is called: what it says must be, byte for byte, what the same program says
#                   when its steps are walked on this machine (front.run)
#   banks, check    Trainman must show a bank of locked code for each, and find no fault
#   drop NAME       the first leaves: gone from the cabinet, its bank nobody's again, still no fault
# Three objects: hi (low PyTon), greet (the full PyTon, with the text typed after its name) and first
# (pyton/examples/full/first.py - one of everything). An object too large for a machine's room is
# said so and passed over; an AVR takes none (its code lies in flash).

import os
import re
import socket
import subprocess
import sys
import time

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.normpath(os.path.join(HERE, '..', '..'))
sys.path.insert(0, os.path.join(ROOT, 'pyton'))
sys.path.insert(0, os.path.join(ROOT, 'test', 'seed'))
import py2many                          # noqa: E402
import run_seed                         # noqa: E402
from many import front, full, targets   # noqa: E402

PROMPT = b'ninux> '
OBJECTS = [('hi', 'pyton/examples/objects/hi.py', False, 'said by an object that came later', 'there, seed'),
           ('greet', 'pyton/examples/objects/greet.py', True, 'a greeting in the full PyTon', 'Ann bob ann Cid'),
           ('first', 'pyton/examples/full/first.py', True, 'one of everything the full PyTon reads', '')]


class Machine:
    """QEMU with its serial line on a socket"""

    def __init__(self, cmd, slow, pace=(256, 0.0)):
        s = socket.socket()
        s.bind(('127.0.0.1', 0))
        port = s.getsockname()[1]
        s.close()
        self.slow = slow
        self.pace = (8, 0.004) if slow else pace     # how many letters at once, and the wait after them
        self.all = b''
        self.proc = subprocess.Popen(cmd + ['-display', 'none', '-no-reboot', '-monitor', 'none',
                                            '-serial', 'tcp:127.0.0.1:%d,server=on,wait=on' % port],
                                     stdout=subprocess.PIPE, stderr=subprocess.PIPE)
        self.c = None
        for _ in range(100):
            try:
                self.c = socket.create_connection(('127.0.0.1', port), timeout=5)
                break
            except OSError:
                time.sleep(0.1)
        if self.c is None:
            raise OSError('QEMU did not open its serial line')
        self.c.settimeout(0.3)

    def until(self, mark, seconds=60):
        """what it says up to and with the mark"""
        got = b''
        end = time.time() + seconds
        while mark not in got:
            if time.time() > end:
                raise TimeoutError('waited for %r, got %r' % (mark, got[-120:]))
            try:
                part = self.c.recv(65536)
            except socket.timeout:
                continue
            if not part:
                raise TimeoutError('the machine closed its line; it said %r' % got[-120:])
            got += part
        self.all += got
        return got

    def send(self, data):
        piece, pause = self.pace
        for i in range(0, len(data), piece):
            self.c.sendall(data[i:i + piece])
            if pause:
                time.sleep(pause)

    def ask(self, line, seconds=60):
        """a line typed; what the machine says after the line itself, up to the next prompt"""
        if self.slow:
            for ch in line.encode() + b'\r':
                self.c.sendall(bytes([ch]))
                time.sleep(0.02)
        else:
            self.c.sendall(line.encode() + b'\r')
        got = self.until(PROMPT, seconds)
        return got[got.index(b'\r\n') + 2:len(got) - len(PROMPT)]

    def close(self):
        self.proc.kill()
        self.proc.wait()


def one(tname, t, out):
    """the three objects on one machine: (how many went wrong, lines to say)"""
    said = []
    bad = 0
    taken = []
    if t.room < 256:
        return 0, ['takes no objects: its code lies where nothing can be written']
    program, image = py2many.build(os.path.join(ROOT, 'kernel', 'seed', 'Seed.asmo'), t, os.path.join(ROOT, 'build', 'seed', tname))
    cmd = t.qemu(image)
    exe = run_seed.find(cmd[0])
    if exe is None:
        return 1, ['QEMU for it is not on this machine']
    m = Machine([exe] + cmd[1:], getattr(t, 'slow_keys', False), getattr(t, 'serial_pace', (256, 0.0)))
    try:
        m.until(PROMPT)
        for name, source, is_full, meta, typed in OBJECTS:
            path = os.path.join(ROOT, source)
            where = re.search(rb'lie at (-?\d+); (\d+) bytes', m.ask('room'))
            at, free = int(where.group(1)) & ((1 << 8 * t.w) - 1), int(where.group(2))
            obj = py2many.build_object(path, t, at, name, meta, is_full)
            whole = int.from_bytes(obj[8 + 2 * t.w:8 + 3 * t.w], 'big' if t.big else 'little')
            if whole > free:
                said.append('%s: %d bytes with its memory, %d free - too large for this machine, passed over' % (name, whole, free))
                continue
            open(os.path.join(out, '%s.%s.asmo' % (name, tname)), 'wb').write(obj)
            low = open(path, encoding='utf-8').read()
            if is_full:
                low = full.translate(low, os.path.basename(path), t.heap, True)
            walked = front.run(front.compile_source(low, t.w, t.name, name, numbers={'ROOM': t.room}), text=typed.encode())
            m.c.sendall(b'load\r') if not m.slow else [(m.c.sendall(bytes([ch])), time.sleep(0.02)) for ch in b'load\r']
            m.until(b'after the last.\r\n')
            m.send(obj.hex().encode() + b'.')
            answer = m.until(PROMPT, 180)
            if b'Taken into the cabinet: ' + name.encode() not in answer:
                bad += 1
                said.append('%s: NOT TAKEN - %r' % (name, answer[:100]))
                continue
            listed = b'  ' + name.encode() + b' ' in m.ask('list')
            got = m.ask((name + ' ' + typed).strip(), 120)
            again = m.ask((name + ' ' + typed).strip(), 120) if name != 'hi' else got
            shown = m.ask('show ' + name, 120)
            first_line = open(path, encoding='utf-8').read().split('\n')[0].encode()
            taken.append(name)
            if got == walked and again == walked and listed and first_line in shown:
                said.append('%s: ok - %d bytes sent to lie at 0x%X, called twice, said the %d bytes walked here; `show` shows its source'
                            % (name, len(obj), at, len(got)))
            else:
                bad += 1
                n = 0
                while n < min(len(got), len(walked)) and got[n] == walked[n]:
                    n += 1
                said.append('%s: WRONG - listed %s, shown %s, the same for %d bytes of %d; then %r, expected %r'
                            % (name, listed, first_line in shown, n, len(walked), got[n:n + 50], walked[n:n + 50]))
        if taken:
            banks = m.ask('banks', 120)
            faults = m.ask('check', 120)
            gone = m.ask('drop ' + taken[0], 120)
            after = m.ask('banks', 120)
            good = (banks.count(b'code locked, for good') == len(taken) and faults.startswith(b'0 faults')
                    and b'Gone from the cabinet' in gone and after.count(b'code locked, for good') == len(taken) - 1
                    and b'  ' + taken[0].encode() + b' ' not in m.ask('list') and m.ask('check', 120).startswith(b'0 faults'))
            bad += not good
            said.append('Trainman: %s' % ('ok - a locked bank of code for each of the %d, no fault; `drop %s` gave its bank back'
                                          % (len(taken), taken[0]) if good else 'WRONG - %r / %r / %r' % (banks[:200], faults[:80], gone[:80])))
    except (TimeoutError, OSError, AttributeError) as e:
        bad += 1
        said.append('STOPPED - %s' % str(e)[:200])
    finally:
        m.close()
        open(os.path.join(out, tname + '.serial.log'), 'wb').write(m.all)
    return bad, said


def main():
    want = sys.argv[1:]
    out = os.path.join(ROOT, 'build', 'objects')
    os.makedirs(out, exist_ok=True)
    bad = 0
    lines = []
    for tname, t in targets().items():
        if want and not any(x in tname for x in want):
            continue
        wrong, said = one(tname, t, out)
        bad += wrong
        print('%-12s %s' % (tname, ('\n' + ' ' * 13).join(said)))
        lines.append('- **%s** (%s, a word of %d bits):\n' % (tname, t.name, 8 * t.w) + '\n'.join('  - ' + x for x in said))
    if not want:
        with open(os.path.join(HERE, 'RESULTS.md'), 'w', encoding='utf-8', newline='\n') as f:
            f.write('# Objects sent to a running seed (version %s)\n\n' % open(os.path.join(ROOT, 'VERSION')).read().strip())
            f.write('Made by `python test/objects/run_objects.py`: on each machine the seed is asked where an object is to lie,\n'
                    'the object is compiled for that place, sent through the serial line, and called; what it says is\n'
                    'compared with what its steps say when walked here.\n\n' + '\n'.join(lines) + '\n')
    return 1 if bad else 0


if __name__ == '__main__':
    sys.exit(main())
