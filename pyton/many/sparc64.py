# sparc64.py - the back of py2asm for many machines for SPARC of 64 bits (V9, UltraSPARC; big-endian).
#
# The machine: QEMU -M sun4u (a Sun Ultra workstation), the image in the place of its firmware:
# plain bytes at 0x1FFF0000000, entered 0x20 bytes in, the way the processor comes out of a
# power-on; what is written to lies in memory, at 0x400000. The serial port is a 16550 behind the
# PCI bridge, at 0x1FE020003F8. Addresses there are 41 bits, so a place is put together from two
# halves of 32 bits. The instructions are those of sparc.py with the 64-bit ones in their places
# (ldx, stx, mulx, sdivx, sllx, srax) and jumps that ask the flags of the whole 64 bits.
#   A = %o0   B = %o1   T = %g1, %g2   SP = %g3   FP = %g4   the way back = %o7   (%g5: halves of places)

from . import base, sparc
from .base import fits
from .sparc import N, COND

N['g5'] = 5
OP3 = {'add': (0x00, 'add'), 'and': (0x01, 'and'), 'or': (0x02, 'or'), 'xor': (0x03, 'xor'), 'sub': (0x04, 'sub'),
       'mul': (0x09, 'mulx'), 'div': (0x2D, 'sdivx')}
ROM, RAM = 0x1FFF0000000, 0x400000


class Sparc64(sparc.Sparc):
    w = 8
    name = 'SPARC V9 (UltraSPARC, sun4u)'
    folder = 'sparc64'
    image_name = 'seed.bin'
    prelude = base.UART16550 % {'uart': '0x1FE020003F8', 'step': 1}

    def qemu(self, image):
        return ['qemu-system-sparc64', '-M', 'sun4u', '-bios', image, '-m', '256M']

    def half(self, r, v):
        """a number of 32 bits, not negative"""
        if v < 0x400:
            self.f3('mov %d, %%%s' % (v, r), 2, r, 0x02, 'g0', imm=v)
        else:
            self.asm.word('sethi %%hi(0x%x), %%%s' % (v, r), N[r] << 25 | 4 << 22 | v >> 10)
            if v & 0x3FF:
                self.f3('or %%%s, 0x%x, %%%s' % (r, v & 0x3FF, r), 2, r, 0x02, r, imm=v & 0x3FF)

    def sllx(self, d, s, n):
        self.f3('sllx %%%s, %d, %%%s' % (s, n, d), 2, d, 0x25, s, imm=0x1000 | n)

    def li(self, r, v):
        v = base.sext(v, 64)
        if fits(v, 13):
            self.f3('mov %d, %%%s' % (v, r), 2, r, 0x02, 'g0', imm=v)
        elif 0 <= v < 1 << 32:
            self.half(r, v)
        else:
            self.half(r, (v >> 32) & 0xFFFFFFFF)
            self.sllx(r, r, 32)
            if v & 0xFFFFFFFF:
                self.half('g5', v & 0xFFFFFFFF)
                self.f3('or %%%s, %%g5, %%%s' % (r, r), 2, r, 0x02, r, 'g5')

    def la(self, r, label):
        def hi(reg, shift):
            return lambda labels, pc: N[reg] << 25 | 4 << 22 | (labels[label] >> shift & 0xFFFFFFFF) >> 10

        def lo(reg, shift):
            return lambda labels, pc: 2 << 30 | N[reg] << 25 | 0x02 << 19 | N[reg] << 14 | 1 << 13 | labels[label] >> shift & 0x3FF
        self.asm.word('sethi %%hh(%s), %%%s' % (label, r), hi(r, 32))
        self.asm.word('or %%%s, %%hm(%s), %%%s' % (r, label, r), lo(r, 32))
        self.sllx(r, r, 32)
        self.asm.word('sethi %%lm(%s), %%g5' % label, hi('g5', 0))
        self.asm.word('or %%g5, %%lo(%s), %%g5' % label, lo('g5', 0))
        self.f3('or %%%s, %%g5, %%%s' % (r, r), 2, r, 0x02, r, 'g5')

    def ld(self, r, b, off):
        self.f3('ldx [%%%s + %d], %%%s' % (b, off, r), 3, r, 0x0B, b, imm=off)

    def st(self, r, b, off):
        self.f3('stx %%%s, [%%%s + %d]' % (r, b, off), 3, r, 0x0E, b, imm=off)

    def set_if(self, cond, name):
        A = self.A
        self.f3('mov 1, %%%s' % A, 2, A, 0x02, 'g0', imm=1)
        self.asm.word('b%s %%xcc, . + 12' % name, cond << 25 | 1 << 22 | 2 << 20 | 1 << 19 | 3)
        self.nop()
        self.f3('mov 0, %%%s' % A, 2, A, 0x02, 'g0', imm=0)

    def binop(self, op):
        A, B, T2 = self.A, self.B, self.T2
        if op in OP3:
            self.f3('%s %%%s, %%%s, %%%s' % (OP3[op][1], B, A, A), 2, A, OP3[op][0], B, A)
        elif op in ('shl', 'shr'):
            self.asm.word('%s %%%s, %%%s, %%%s' % ('sllx' if op == 'shl' else 'srax', B, A, A),
                          2 << 30 | N[A] << 25 | (0x25 if op == 'shl' else 0x27) << 19 | N[B] << 14 | 1 << 12 | N[A])
        elif op == 'mod':
            self.f3('sdivx %%%s, %%%s, %%%s' % (B, A, T2), 2, T2, 0x2D, B, A)
            self.f3('mulx %%%s, %%%s, %%%s' % (T2, A, T2), 2, T2, 0x09, T2, A)
            self.f3('sub %%%s, %%%s, %%%s' % (B, T2, A), 2, A, 0x04, B, T2)
        else:
            self.f3('cmp %%%s, %%%s' % (B, A), 2, 'g0', 0x14, B, A)
            self.set_if(COND[op], {'eq': 'e', 'lt': 'l', 'gt': 'g'}.get(op, op))

    def branch(self, text, cond, label):
        def enc(labels, pc):
            d = (labels[label] - pc) >> 2
            assert fits(d, 19), 'a jump too far'
            return cond << 25 | 1 << 22 | 2 << 20 | 1 << 19 | (d & 0x7FFFF)
        self.asm.word('%s %%xcc, %s' % (text, label), enc)
        self.nop()

    def build(self, p, title):
        data = self.gen(p, ROM + 0x20, RAM)
        return {'image': bytes(0x20) + data, 'texts': {'seed.s': self.asm.text(title)}}
