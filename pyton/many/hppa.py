# hppa.py - the back of py2asm for many machines for PA-RISC (HP's processor; 32 bits, big-endian).
#
# The machine: QEMU -M B160L (an HP 9000 workstation), the image in the place of its firmware, at
# 0xF0000000; the serial port is the 16550 of the LASI chip, at 0xFFD05800. PA-RISC is spare in an
# unusual way: it has no instruction that multiplies or divides whole numbers, a shift by a count
# wants a register of its own, and a comparison does not set a flag - it makes the processor skip
# the instruction that follows. So here multiplying, dividing and shifting are routines in low
# PyTon (below), built on adding and on one word this machine gives the language: half(x). The
# numbers inside its instructions lie scattered, the sign in the lowest bit. Every jump carries out
# the instruction after it.
#   A = r28   B = r29   T = r1, r31   SP = r30   FP = r3   the way back = r2   (r0 is always nought)

from . import base
from .base import fits

OPS = {'add': 0x08000600, 'sub': 0x08000400, 'and': 0x08000200, 'or': 0x08000240, 'xor': 0x08000280}
SKIP_UNLESS = {'eq': (1, 1, '<>'), 'ne': (1, 0, '='), 'lt': (2, 1, '>='), 'ge': (2, 0, '<'), 'le': (3, 1, '>'), 'gt': (3, 0, '<=')}

PRELUDE = base.UART16550 % {'uart': '0xFFD05800', 'step': 1} + '''
def __shl(a, n):
    while n > 0:
        a = a + a
        n = n - 1
    return a


def __shr(a, n):
    while n > 0:
        a = half(a)
        n = n - 1
    return a


def __mul(a, b):
    r = 0
    for i in range(32):
        if b & 1 != 0:
            r = r + a
        a = a + a
        b = half(b)
    return r


def __div(a, b):
    q = 0
    s = 1
    if b == 0:
        return 0
    while b <= a - b:
        b = b + b
        s = s + s
    while s != 0:
        if a >= b:
            a = a - b
            q = q | s
        b = half(b)
        s = half(s)
    return q


def __mod(a, b):
    return a - __mul(__div(a, b), b)
'''


def low14(v):
    """a number of 14 bits as an instruction keeps it: the sign in the lowest bit"""
    return (v & 0x1FFF) << 1 | (v >> 13 & 1)


def high21(v):
    v &= 0x1FFFFF
    return (v & 0x100000) >> 20 | (v & 0x0FFE00) >> 8 | (v & 0x000180) << 7 | (v & 0x00007C) << 14 | (v & 0x000003) << 12


def far17(v):
    v &= 0x1FFFF
    return (v & 0x10000) >> 16 | (v & 0x0F800) << 5 | (v & 0x00400) >> 8 | (v & 0x003FF) << 3


class Hppa(base.Back):
    A, B, T, T2, SP, FP = 28, 29, 1, 31, 30, 3
    w = 4
    big = True
    name = 'PA-RISC (HP 9000 B160L)'
    folder = 'hppa'
    prelude = PRELUDE
    builtins = {'half': 1}

    def qemu(self, image):
        return ['qemu-system-hppa', '-M', 'B160L', '-bios', image, '-m', '64M']

    def word(self, text, value):
        self.asm.word(text, value)

    def nop(self):
        self.word('nop', 0x08000240)

    def ldo(self, d, s, imm):
        self.word('ldo %d(%%r%d), %%r%d' % (imm, s, d), 0x34000000 | s << 21 | d << 16 | low14(imm))

    def li(self, r, v):
        v = base.sext(v, 32)
        if fits(v, 14):
            self.ldo(r, 0, v)
        else:
            self.word('ldil L%%0x%x, %%r%d' % (v & 0xFFFFFFFF, r), 0x20000000 | r << 21 | high21(v >> 11))
            if v & 0x7FF:
                self.ldo(r, r, v & 0x7FF)

    def la(self, r, label):
        self.asm.word('ldil L%%%s, %%r%d' % (label, r), lambda labels, pc: 0x20000000 | r << 21 | high21(labels[label] >> 11))
        self.asm.word('ldo R%%%s(%%r%d), %%r%d' % (label, r, r),
                      lambda labels, pc: 0x34000000 | r << 21 | r << 16 | low14(labels[label] & 0x7FF))

    def mem(self, text, op, r, b, off):
        assert fits(off, 14)
        self.word('%s %s' % (text, '%d(%%r%d)' % (off, b)), op << 26 | b << 21 | r << 16 | low14(off))

    def ld(self, r, b, off):
        self.mem('ldw -> %%r%d:' % r, 0x12, r, b, off)

    def st(self, r, b, off):
        self.mem('stw %%r%d ->' % r, 0x1A, r, b, off)

    def ld8(self, r, b):
        self.mem('ldb -> %%r%d:' % r, 0x10, r, b, 0)

    def st8(self, r, b):
        self.mem('stb %%r%d ->' % r, 0x18, r, b, 0)

    def rrr(self, name, op, r1, r2, t):
        self.word('%s %%r%d, %%r%d, %%r%d' % (name, r1, r2, t), op | r2 << 21 | r1 << 16 | t)

    def mv(self, d, s):
        self.rrr('or', 0x08000240, s, 0, d)

    def addi(self, d, s, imm):
        if fits(imm, 14):
            self.ldo(d, s, imm)
        else:
            self.li(self.T2, imm)
            self.rrr('add', 0x08000600, s, self.T2, d)

    def skip_unless(self, op, r1, r2, t):
        """the next instruction is skipped unless r1 stands so to r2; t becomes nought either way"""
        c, f, sign = SKIP_UNLESS[op]
        self.word('comclr,%s %%r%d, %%r%d, %%r%d' % (sign, r1, r2, t), 0x08000880 | r2 << 21 | r1 << 16 | c << 13 | f << 12 | t)

    def binop(self, op):
        A, B = self.A, self.B
        if op in OPS:
            self.rrr(op, OPS[op], B, A, A)
        elif op in ('mul', 'div', 'mod', 'shl', 'shr'):
            self.soft(op)
        else:
            self.mv(self.T, A)
            self.skip_unless(op, B, self.T, A)
            self.ldo(A, 0, 1)

    def unop(self, op):
        A = self.A
        if op == 'neg':
            self.rrr('sub', 0x08000400, 0, A, A)
        elif op == 'inv':
            self.ldo(self.T, 0, -1)
            self.rrr('xor', 0x08000280, A, self.T, A)
        else:
            self.mv(self.T, A)
            self.skip_unless('eq', self.T, 0, A)
            self.ldo(A, 0, 1)

    def jump(self, text, link, label):
        def enc(labels, pc):
            d = (labels[label] - pc - 8) >> 2
            assert fits(d, 17), 'a jump too far'
            return 0xE8000000 | link << 21 | far17(d)
        self.asm.word('%s %s' % (text, label), enc)
        self.nop()

    def b(self, label):
        self.jump('b', 0, label)

    def bl(self, label):
        self.jump('bl %r2,', 2, label)

    def bz(self, label):
        self.skip_unless('eq', self.A, 0, 0)
        self.jump('b', 0, label)

    def bnz(self, label):
        self.skip_unless('ne', self.A, 0, 0)
        self.jump('b', 0, label)

    def blr(self):
        self.word('bl . + 8, %r2', 0xE8000000 | 2 << 21)
        self.nop()
        self.ldo(2, 2, 12)
        self.word('bv %%r0(%%r%d)' % self.A, 0xE800C000 | self.A << 21)
        self.nop()

    def lr_get(self, r):
        self.mv(r, 2)

    def lr_set(self, r):
        self.mv(2, r)

    def ret(self):
        self.word('bv %r0(%r2)', 0xE840C000)
        self.nop()

    def sys(self, name, n):
        A = self.A
        self.ld(A, self.SP, 0)
        self.addi(self.SP, self.SP, self.w)
        self.word('extrs %%r%d, 30, 31, %%r%d' % (A, A), 0xD0001C00 | A << 21 | A << 16 | 30 << 5 | 1)

    def stop(self):
        self.b('halted')

    def build(self, p, title):
        load = 0xF0000000
        data = self.gen(p, load)
        a = self.asm
        return {'image': base.elf(15, 32, True, load, load, data, a.bss_end - load), 'texts': {'seed.s': a.text(title)}}
