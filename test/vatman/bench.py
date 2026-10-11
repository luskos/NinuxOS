#!/usr/bin/env python3
# bench.py - what Vatman could gain, measured on the processor this runs on (T96).
#
#   python test/vatman/bench.py
#
# The owner asked: "the aim is to raise performance with it - will it? how much?" This does not
# answer with a guess: it runs the same work the ways it could be done and says the times.
#
#   rows (a XOR b into c, as the row elements of Vatman do), for a row that fits the first cache,
#   one that fits the last, and one far larger than any cache:
#     1  as Vatman's row loop is written now: a word at a time, the kind looked at for every word
#     2  a plain loop, a word at a time
#     3  the processor's wide instructions (AVX2: 256 bits at once)
#     4  the same on 2, 4 and all threads, the row cut in parts
#   a circuit (the full adder of five gates, driven many ticks):
#     5  element by element, as Vatman drives it now
#     6  the same circuit as straight machine code - what a controller that turns a checked
#        circuit into code would make
#
# The pieces of machine code are in bench.asm beside this file, assembled by NASM (wanted for this
# measure only, as for the proofs of the assembler), put into memory and called. Windows, x86-64.
# What it says is written to test/vatman/RESULTS.md. The numbers are this machine's, this run's.

import ctypes
import os
import platform
import subprocess
import sys
import threading
import time

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.normpath(os.path.join(HERE, '..', '..'))
sys.path.insert(0, os.path.join(ROOT, 'pyton'))
import asm2many                         # noqa: E402  (find_nasm)

NAMES = ['row_vatman', 'row_word', 'row_wide', 'circuit_driven', 'circuit_code']
k32 = ctypes.WinDLL('kernel32', use_last_error=True)
k32.VirtualAlloc.restype = ctypes.c_void_p
k32.VirtualAlloc.argtypes = [ctypes.c_void_p, ctypes.c_size_t, ctypes.c_uint32, ctypes.c_uint32]


def memory(n, run=False):
    p = k32.VirtualAlloc(None, n, 0x3000, 0x40 if run else 0x04)
    if not p:
        sys.exit('bench: no memory (%d bytes)' % n)
    return p


def load():
    """bench.asm assembled; its functions as things that can be called"""
    out = os.path.join(ROOT, 'build', 'work', 'vatman_bench.bin')
    os.makedirs(os.path.dirname(out), exist_ok=True)
    r = subprocess.run([asm2many.find_nasm(), '-f', 'bin', os.path.join(HERE, 'bench.asm'), '-o', out], capture_output=True, text=True)
    if r.returncode != 0:
        sys.exit('bench: NASM stopped\n' + r.stderr)
    code = open(out, 'rb').read()
    at = memory(len(code), True)
    ctypes.memmove(at, code, len(code))
    kind = ctypes.CFUNCTYPE(None, ctypes.c_void_p, ctypes.c_void_p, ctypes.c_void_p, ctypes.c_size_t)
    table = (ctypes.c_uint64 * len(NAMES)).from_address(at)
    f = {name: kind(at + table[i]) for i, name in enumerate(NAMES)}
    f['again'] = ctypes.c_uint64.from_address(at + 8 * len(NAMES))
    return f


def best(work, times=7):
    t = 1e9
    for _ in range(times):
        a = time.perf_counter()
        work()
        t = min(t, time.perf_counter() - a)
    return t


def rows(f, say):
    threads_all = os.cpu_count() or 1
    for label, size in (('a row of 16 KB (fits the first cache)', 16 << 10), ('a row of 1 MB (fits the last cache)', 1 << 20),
                        ('a row of 256 MB (far larger than any cache)', 256 << 20)):
        a, b, c = memory(size), memory(size), memory(size)
        ctypes.memset(a, 0x5A, size)
        ctypes.memset(b, 0xC3, size)
        ctypes.memset(c, 0, size)
        words = size // 8
        again = max(1, (64 << 20) // size)              # small rows are worked many times, so that the time can be read

        f['again'].value = again                        # the repeating is done inside the machine code, not here

        def one(fn):
            def work():
                fn(c, a, b, words)
            return work

        def many(n):
            part = (words // n) & ~3

            def work():
                def piece(i):
                    f['row_wide'](c + i * part * 8, a + i * part * 8, b + i * part * 8, part)
                ts = [threading.Thread(target=piece, args=(i,)) for i in range(n)]
                for t in ts:
                    t.start()
                for t in ts:
                    t.join()
            return work
        say('')
        say('**%s**' % label)
        say('')
        say('| how | GB a second | against the plain loop |')
        say('|---|---|---|')
        done = size * again / (1 << 30)
        plain = best(one(f['row_word']))
        ways = [('as Vatman\'s row loop is written now', best(one(f['row_vatman']))), ('a plain loop, a word at a time', plain),
                ('wide instructions (256 bits)', best(one(f['row_wide'])))]
        for n in sorted(set(x for x in (2, 4, threads_all) if x <= threads_all and x > 1)):
            ways.append(('wide instructions on %d threads' % n, best(many(n), 5)))
        for how, t in ways:
            say('| %s | %.1f | %.1f times |' % (how, done / t, plain / t))
        got = (ctypes.c_ubyte * 16).from_address(c)
        if bytes(got) != bytes([0x5A ^ 0xC3]) * 16:
            sys.exit('bench: the row is wrong')


def circuit(f, say):
    # the full adder of the seed's `vatman`: eight elements of five words (what, link a, link b, nest, next)
    el = [(1, 0, 0), (1, 0, 0), (1, 0, 0), (4, 0, 1), (4, 3, 2), (2, 0, 1), (2, 3, 2), (3, 5, 6)]
    at = memory(8 * 40)
    words = (ctypes.c_uint64 * 40).from_address(at)
    for i, (what, a, b) in enumerate(el):
        words[i * 5], words[i * 5 + 1], words[i * 5 + 2] = what, a, b
    words[3], words[8], words[13] = 12, 10, 0
    ticks = 20_000_000
    driven = best(lambda: f['circuit_driven'](at, 8, ticks, 0), 5)
    if (words[4 * 5 + 3], words[7 * 5 + 3]) != (6, 8):
        sys.exit('bench: the circuit is wrong')
    words[4 * 5 + 3] = words[7 * 5 + 3] = 0
    code = best(lambda: f['circuit_code'](at, ticks, 0, 0), 5)
    if (words[4 * 5 + 3], words[7 * 5 + 3]) != (6, 8):
        sys.exit('bench: the circuit as code is wrong')
    say('')
    say('**a circuit: the full adder of five gates, %d million ticks**' % (ticks // 1_000_000))
    say('')
    say('| how | million ticks a second | billionths of a second for an element |')
    say('|---|---|---|')
    say('| element by element, as Vatman drives it now | %.0f | %.2f |' % (ticks / driven / 1e6, driven / ticks / 5 * 1e9))
    say('| the same circuit as straight machine code | %.0f | %.2f |' % (ticks / code / 1e6, code / ticks / 5 * 1e9))
    say('')
    say('The circuit as code is %.1f times faster than driven element by element.' % (driven / code))


def main():
    if os.name != 'nt' or platform.machine().lower() not in ('amd64', 'x86_64'):
        sys.exit('bench: written for Windows on x86-64')
    lines = []

    def say(s):
        print(s)
        lines.append(s)
    f = load()
    say('# What Vatman could gain: measured')
    say('')
    say('`python test/vatman/bench.py` on %s, %d threads, %s. Each number is the best of several runs; they are this' % (
        platform.processor() or 'this processor', os.cpu_count() or 1, time.strftime('%d %B %Y')))
    say('machine\'s and this run\'s, taken under Windows with other programs open - a measure, not a promise.')
    rows(f, say)
    circuit(f, say)
    open(os.path.join(HERE, 'RESULTS.md'), 'w', encoding='utf-8', newline='\n').write('\n'.join(lines) + '\n')
    return 0


if __name__ == '__main__':
    sys.exit(main())
