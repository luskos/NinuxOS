# sh.py - the back of py2asm for many machines for SuperH (SH-4; 32 bits, little-endian).
#
# The machine: QEMU -M r2d (a Renesas board with an SH7751R): the image is plain bytes put at
# 0x0C800000 of memory and entered at 0xAC800000 (the same memory, seen without the cache); the
# console is the second serial port, the SCIF at 0xFFE80000. SuperH is the processor of the Sega
# Saturn and Dreamcast, of Casio's calculators and of many car computers. Every instruction is 16
# bits, so a number of 32 bits does not fit one: it is put together in r0, eight bits at a time
# (which is why r0 is kept for that), and a far place is reached through r0 as well. Every jump
# carries out the instruction after it. SuperH has no instruction that divides: base.SOFT_DIV.
#   A = r1   B = r2   T = r3, r4   SP = r15   FP = r14   the way back = pr   (r0: numbers being made)

import struct

from . import base
from .base import fits

PRELUDE = '''
def __putc(c):
    poke8(0xFFE8000C, c)
    return 0


def __getc():
    poke(0xFFE80008, 0x30)
    if peek(0xFFE8001C) & 31 == 0:
        return 0 - 1
    return peek(0xFFE80014) & 255
'''


class Sh4(base.Back):
    A, B, T, T2, SP, FP = 1, 2, 3, 4, 15, 14
    w = 4
    name = 'SuperH SH-4'
    folder = 'sh4'
    image_name = 'seed.bin'
    prelude = PRELUDE + base.SOFT_DIV
    slow_keys = True                    # the port keeps 16 letters; QEMU drops what comes on top of them

    def qemu(self, image):
        return ['qemu-system-sh4', '-M', 'r2d', '-kernel', image, '-serial', 'null']

    def put(self, text, value):
        self.asm.ins(text, 2, struct.pack('<H', value) if isinstance(value, int) else
                     (lambda labels, pc: struct.pack('<H', value(labels, pc))))

    def nop(self):
        self.put('nop', 0x0009)

    def rr(self, text, op, n, m):
        self.put(text % (m, n), op | n << 8 | m << 4)

    def li(self, r, v):
        v = base.sext(v, 32)
        if fits(v, 8):
            self.put('mov #%d, r%d' % (v, r), 0xE000 | r << 8 | v & 0xFF)
            return
        parts = [(v >> s) & 0xFF for s in (24, 16, 8, 0)]
        while len(parts) > 1 and base.sext(int.from_bytes(bytes(parts[1:]), 'big'), 8 * len(parts) - 8) == v:
            parts = parts[1:]           # the high bytes that say only the sign need not be written
        self.put('mov #%d, r0' % base.sext(parts[0], 8), 0xE000 | parts[0])
        for x in parts[1:]:
            self.put('shll8 r0', 0x4018)
            if x:
                self.put('or #0x%x, r0' % x, 0xCB00 | x)
        if r:
            self.rr('mov r%d, r%d', 0x6003, r, 0)

    def la(self, r, label):
        self.put('mov #(%s >> 24), r0' % label, lambda labels, pc: 0xE000 | labels[label] >> 24 & 0xFF)
        for s in (16, 8, 0):
            self.put('shll8 r0', 0x4018)
            self.put('or #(%s >> %d & 255), r0' % (label, s), (lambda s: lambda labels, pc: 0xCB00 | labels[label] >> s & 0xFF)(s))
        if r:
            self.rr('mov r%d, r%d', 0x6003, r, 0)

    def ld(self, r, b, off):
        if 0 <= off < 64 and off % 4 == 0:
            self.put('mov.l @(%d, r%d), r%d' % (off, b, r), 0x5000 | r << 8 | b << 4 | off >> 2)
        else:
            self.li(0, off)
            self.rr('mov.l @(r0, r%d), r%d', 0x000E, r, b)

    def st(self, r, b, off):
        if 0 <= off < 64 and off % 4 == 0:
            self.put('mov.l r%d, @(%d, r%d)' % (r, off, b), 0x1000 | b << 8 | r << 4 | off >> 2)
        else:
            self.li(0, off)
            self.rr('mov.l r%d, @(r0, r%d)', 0x0006, b, r)

    def ld8(self, r, b):
        self.rr('mov.b @r%d, r%d', 0x6000, r, b)
        self.rr('extu.b r%d, r%d', 0x600C, r, r)

    def st8(self, r, b):
        self.rr('mov.b r%d, @r%d', 0x2000, b, r)

    def mv(self, d, s):
        self.rr('mov r%d, r%d', 0x6003, d, s)

    def addi(self, d, s, imm):
        if d != s:
            self.mv(d, s)
        if fits(imm, 8):
            self.put('add #%d, r%d' % (imm, d), 0x7000 | d << 8 | imm & 0xFF)
        else:
            self.li(0, imm)
            self.rr('add r%d, r%d', 0x300C, d, 0)

    def binop(self, op):
        A, B = self.A, self.B
        if op in ('add', 'and', 'or', 'xor'):
            self.rr(op + ' r%d, r%d', {'add': 0x300C, 'and': 0x2009, 'or': 0x200B, 'xor': 0x200A}[op], A, B)
        elif op == 'sub':
            self.rr('sub r%d, r%d', 0x3008, B, A)
            self.mv(A, B)
        elif op == 'mul':
            self.rr('mul.l r%d, r%d', 0x0007, A, B)
            self.put('sts macl, r%d' % A, 0x001A | A << 8)
        elif op in ('shl', 'shr'):
            if op == 'shr':
                self.rr('neg r%d, r%d', 0x600B, A, A)
            self.rr('shad r%d, r%d', 0x400C, B, A)
            self.mv(A, B)
        elif op in ('div', 'mod'):
            self.soft(op)
        else:                           # the flag T, then it as a number
            if op in ('eq', 'ne'):
                self.rr('cmp/eq r%d, r%d', 0x3000, B, A)
            elif op in ('ge', 'gt'):
                self.rr('cmp/' + op + ' r%d, r%d', 0x3003 if op == 'ge' else 0x3007, B, A)
            else:
                self.rr('cmp/' + ('gt' if op == 'lt' else 'ge') + ' r%d, r%d', 0x3007 if op == 'lt' else 0x3003, A, B)
            self.put('movt r%d' % A, 0x0029 | A << 8)
            if op == 'ne':
                self.put('add #-1, r%d' % A, 0x70FF | A << 8)
                self.rr('neg r%d, r%d', 0x600B, A, A)

    def unop(self, op):
        A = self.A
        if op == 'neg':
            self.rr('neg r%d, r%d', 0x600B, A, A)
        elif op == 'inv':
            self.rr('not r%d, r%d', 0x6007, A, A)
        else:
            self.rr('tst r%d, r%d', 0x2008, A, A)
            self.put('movt r%d' % A, 0x0029 | A << 8)

    def far(self, text, word, label):
        self.la(0, label)
        self.put('%s @r0        ! %s' % (text, label), word)
        self.nop()

    def b(self, label):
        self.far('jmp', 0x402B, label)

    def bl(self, label):
        self.far('jsr', 0x400B, label)

    def bz(self, label):
        self.rr('tst r%d, r%d', 0x2008, self.A, self.A)
        self.put('bf . + 20', 0x8B08)
        self.b(label)

    def bnz(self, label):
        self.rr('tst r%d, r%d', 0x2008, self.A, self.A)
        self.put('bt . + 20', 0x8908)
        self.b(label)

    def blr(self):
        self.put('jsr @r%d' % self.A, 0x400B | self.A << 8)
        self.nop()

    def lr_get(self, r):
        self.put('sts pr, r%d' % r, 0x002A | r << 8)

    def lr_set(self, r):
        self.put('lds r%d, pr' % r, 0x402A | r << 8)

    def ret(self):
        self.put('rts', 0x000B)
        self.nop()

    def stop(self):
        self.put('bra .', 0xAFFE)
        self.nop()

    def build(self, p, title):
        data = self.gen(p, 0xAC800000)
        return {'image': data, 'texts': {'seed.s': self.asm.text(title)}}
