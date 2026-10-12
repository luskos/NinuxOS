#!/usr/bin/env python3
# check_make.py - the maker of code of `vatman` (kernel/suits/Words.kasm: vat_make) held against driving a
# circuit element by element: the same nests, or one of the two is wrong.
#
#   python test/vatman/check_make.py
#
# The two routines are cut out of the suit's source as they are, assembled by NASM (wanted for this
# check only), put into memory and run on this machine's processor: 400 circuits made at random of
# every kind the maker knows - constants, inputs, and, or, xor, not, add, sub, less, choose, latch -
# each driven 1000 ticks both ways. Windows, x86-64.

import ctypes
import os
import random
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.normpath(os.path.join(HERE, '..', '..'))
sys.path.insert(0, os.path.join(ROOT, 'pyton'))
import asm2many                         # noqa: E402  (find_nasm)

SHIM = '''bits 64
default rel
VAT_BATCH equ 1000
start:
        dq t_make - start, t_code - start, t_driven - start, vat_cells - start, vat_at - start, vat_n - start
%macro WRAP 2
%1:
        push rsi
        push rdi
        call %2
        pop rdi
        pop rsi
        ret
%endmacro
WRAP t_make, vat_make
WRAP t_code, vat_work_code
WRAP t_driven, vat_work_driven
'''
DATA = '''
        align 8, db 0
vat_at: dq 0
vat_n: dq 0
vat_ops: db 0, 0, 0x23, 0x0b, 0x33, 0, 0x03, 0x2b
        align 8, db 0
vat_cells: times 40 * 64 dq 0
vat_code: times 512 db 0xcc
'''


def main():
    s = open(os.path.join(ROOT, 'kernel', 'suits', 'Words.kasm'), encoding='utf-8').read()
    code = s[s.index('; the circuit read through and made into code.'):s.index('; a circuit that remembers: a constant 3')]
    work = os.path.join(ROOT, 'build', 'work')
    os.makedirs(work, exist_ok=True)
    src, out = os.path.join(work, 'vat_make.asm'), os.path.join(work, 'vat_make.bin')
    open(src, 'w', encoding='utf-8').write(SHIM + code.replace('retq', 'ret') + DATA)
    r = subprocess.run([asm2many.find_nasm(), '-f', 'bin', src, '-o', out], capture_output=True, text=True)
    if r.returncode:
        sys.exit('check_make: NASM stopped\n' + r.stderr)
    blob = open(out, 'rb').read()
    k32 = ctypes.WinDLL('kernel32')
    k32.VirtualAlloc.restype = ctypes.c_void_p
    k32.VirtualAlloc.argtypes = [ctypes.c_void_p, ctypes.c_size_t, ctypes.c_uint32, ctypes.c_uint32]
    at = k32.VirtualAlloc(None, len(blob) + 4096, 0x3000, 0x40)
    ctypes.memmove(at, blob, len(blob))
    t = (ctypes.c_uint64 * 6).from_address(at)
    call = ctypes.CFUNCTYPE(ctypes.c_uint64)
    make, as_code, driven = call(at + t[0]), call(at + t[1]), call(at + t[2])
    cells = (ctypes.c_int64 * (5 * 64)).from_address(at + t[3])
    ctypes.c_uint64.from_address(at + t[4]).value = at + t[3]
    count = ctypes.c_uint64.from_address(at + t[5])

    def load(el):
        for i in range(5 * 64):
            cells[i] = 0
        for i, e in enumerate(el):
            for k, v in enumerate(e):
                cells[i * 5 + k] = v
        count.value = len(el)

    def nests(n):
        return [cells[i * 5 + 3] for i in range(n)]

    random.seed(3)
    made = wrong = 0
    for _ in range(400):
        el = []
        for i in range(random.randint(4, 30)):
            if i < 3:
                el.append([random.choice([0, 1]), 0, 0, random.randint(-50, 50), 0])
            else:
                kind = random.choice([2, 3, 4, 5, 6, 7, 8, 9, 10, 10])
                el.append([kind, random.randrange(30) if kind == 10 else random.randrange(i), random.randrange(i), random.randint(-5, 5), 0])
        for e in el:
            if e[0] == 10:
                e[1] %= len(el)
        load(el)
        if make() == 0:
            wrong += 1
            continue
        made += 1
        as_code()
        a = nests(len(el))
        load(el)
        driven()
        if a != nests(len(el)):
            wrong += 1
    print('400 circuits of every kind, 1000 ticks each: %d made into code; refused or different from driven: %d' % (made, wrong))
    load([[0, 0, 0, 3, 0], [10, 2, 0, 0, 0], [6, 1, 0, 0, 0]])
    n = make()
    as_code()
    counted = nests(3)[1]
    print('the counter (a latch and an adder): %d bytes of code; after 1000 ticks the latch holds %d' % (n, counted))
    load([[0, 0, 0, 3, 0], [10, 5, 0, 0, 0], [6, 1, 0, 0, 0]])
    past = make()
    load([[1, 0, 0, 0, 0], [2, 0, 1, 0, 0]])
    forward = make()
    load([[1, 0, 0, 0, 0], [11, 0, 0, 0, 0]])
    unknown = make()
    print('refused (0 bytes): a latch that looks past the row %d, a link to itself %d, a kind not known %d' % (past, forward, unknown))
    ok = wrong == 0 and counted == 3000 and past == forward == unknown == 0
    print('RIGHT' if ok else 'WRONG')
    return 0 if ok else 1


if __name__ == '__main__':
    sys.exit(main())
