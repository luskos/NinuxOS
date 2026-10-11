# alpha.py - the back of py2asm for many machines for DEC Alpha (64 bits, little-endian).
#
# The machine: QEMU -M clipper (an AlphaServer DP264), the image in the place of its PALcode - the
# layer of firmware an Alpha always starts in, where memory is reached as it lies, through the
# addresses that begin 0xFFFFFC. The serial port is a 16550 behind the PCI bridge, at
# 0xFFFFFD01FC0003F8. Alpha was the first processor of 64 bits in wide use (1992) and the
# plainest: 32 registers, every instruction 32 bits, no flags - a comparison leaves 1 or 0 in a
# register. A number of 64 bits is put together from four pieces of 16. It has no instruction that
# divides: base.SOFT_DIV.
#   A = r0   B = r1   T = r2, r3   SP = r30   FP = r15   the way back = r26   (r31 is always nought)

from . import base
from .base import fits, sext

OPS = {'add': (0x10, 0x20, 'addq'), 'sub': (0x10, 0x29, 'subq'), 'mul': (0x13, 0x20, 'mulq'), 'and': (0x11, 0x00, 'and'),
       'or': (0x11, 0x20, 'bis'), 'xor': (0x11, 0x40, 'xor'), 'shl': (0x12, 0x39, 'sll'), 'shr': (0x12, 0x3C, 'sra')}
LOAD = 0xFFFFFC0000010000


def pieces(v):
    """a number as four pieces of 16 bits, each taken with its sign, highest first"""
    out = []
    v = sext(v, 64)
    for _ in range(4):
        c = sext(v, 16)
        out.append(c)
        v = (v - c) >> 16
    return out[::-1]


class Alpha(base.Back):
    A, B, T, T2, SP, FP = 0, 1, 2, 3, 30, 15
    w = 8
    name = 'DEC Alpha (EV67)'
    folder = 'alpha'
    prelude = base.UART16550 % {'uart': '0xFFFFFD01FC0003F8', 'step': 1} + base.SOFT_DIV

    def qemu(self, image):
        return ['qemu-system-alpha', '-M', 'clipper', '-bios', image, '-m', '128M']

    def mem(self, text, op, ra, rb, disp):
        self.asm.word(text, op << 26 | ra << 21 | rb << 16 | (disp & 0xFFFF))

    def opr(self, text, op, func, ra, rb, rc):
        self.asm.word(text, op << 26 | ra << 21 | rb << 16 | func << 5 | rc)

    def opl(self, text, op, func, ra, lit, rc):
        self.asm.word(text, op << 26 | ra << 21 | lit << 13 | 1 << 12 | func << 5 | rc)

    def li(self, r, v):
        v = sext(v, 64)
        if fits(v, 16):
            self.mem('lda $%d, %d($31)' % (r, v), 0x08, r, 31, v)
            return
        p = pieces(v)
        while p[0] == 0 and len(p) > 1:
            p = p[1:]
        self.mem('lda $%d, %d($31)' % (r, p[0]), 0x08, r, 31, p[0])
        for c in p[1:]:
            self.opl('sll $%d, 16, $%d' % (r, r), 0x12, 0x39, r, 16, r)
            if c:
                self.mem('lda $%d, %d($%d)' % (r, c, r), 0x08, r, r, c)

    def la(self, r, label):
        for i in range(4):
            if i:
                self.opl('sll $%d, 16, $%d' % (r, r), 0x12, 0x39, r, 16, r)
            self.asm.word('lda $%d, piece %d of %s' % (r, 3 - i, label),
                          (lambda i: lambda labels, pc: 0x08 << 26 | r << 21 | (r if i else 31) << 16 | pieces(labels[label])[i] & 0xFFFF)(i))

    def ld(self, r, b, off):
        self.mem('ldq $%d, %d($%d)' % (r, off, b), 0x29, r, b, off)

    def st(self, r, b, off):
        self.mem('stq $%d, %d($%d)' % (r, off, b), 0x2D, r, b, off)

    def ld8(self, r, b):
        self.mem('ldbu $%d, 0($%d)' % (r, b), 0x0A, r, b, 0)

    def st8(self, r, b):
        self.mem('stb $%d, 0($%d)' % (r, b), 0x0E, r, b, 0)

    def mv(self, d, s):
        self.opr('mov $%d, $%d' % (s, d), 0x11, 0x20, 31, s, d)

    def addi(self, d, s, imm):
        if fits(imm, 16):
            self.mem('lda $%d, %d($%d)' % (d, imm, s), 0x08, d, s, imm)
        else:
            self.li(self.T2, imm)
            self.opr('addq $%d, $%d, $%d' % (s, self.T2, d), 0x10, 0x20, s, self.T2, d)

    def binop(self, op):
        A, B = self.A, self.B
        if op in OPS:
            o, f, n = OPS[op]
            self.opr('%s $%d, $%d, $%d' % (n, B, A, A), o, f, B, A, A)
        elif op in ('div', 'mod'):
            self.soft(op)
        elif op in ('eq', 'ne'):
            self.opr('cmpeq $%d, $%d, $%d' % (B, A, A), 0x10, 0x2D, B, A, A)
            if op == 'ne':
                self.opl('xor $%d, 1, $%d' % (A, A), 0x11, 0x40, A, 1, A)
        else:
            f, n = (0x4D, 'cmplt') if op in ('lt', 'gt') else (0x6D, 'cmple')
            x, y = (B, A) if op in ('lt', 'le') else (A, B)
            self.opr('%s $%d, $%d, $%d' % (n, x, y, A), 0x10, f, x, y, A)

    def unop(self, op):
        A = self.A
        if op == 'neg':
            self.opr('negq $%d, $%d' % (A, A), 0x10, 0x29, 31, A, A)
        elif op == 'inv':
            self.opr('not $%d, $%d' % (A, A), 0x11, 0x28, 31, A, A)
        else:
            self.opr('cmpeq $%d, $31, $%d' % (A, A), 0x10, 0x2D, A, 31, A)

    def jump(self, text, op, ra, label):
        def enc(labels, pc):
            d = (labels[label] - pc - 4) >> 2
            assert fits(d, 21), 'a jump too far'
            return op << 26 | ra << 21 | (d & 0x1FFFFF)
        self.asm.word('%s %s' % (text, label), enc)

    def b(self, label):
        self.jump('br', 0x30, 31, label)

    def bl(self, label):
        self.jump('bsr $26,', 0x34, 26, label)

    def bz(self, label):
        self.jump('beq $%d,' % self.A, 0x39, self.A, label)

    def bnz(self, label):
        self.jump('bne $%d,' % self.A, 0x3D, self.A, label)

    def blr(self):
        self.asm.word('jsr $26, ($%d)' % self.A, 0x1A << 26 | 26 << 21 | self.A << 16 | 1 << 14)

    def lr_get(self, r):
        self.mv(r, 26)

    def lr_set(self, r):
        self.mv(26, r)

    def ret(self):
        self.asm.word('ret $31, ($26)', 0x1A << 26 | 31 << 21 | 26 << 16 | 2 << 14)

    def stop(self):
        self.b('halted')

    def build(self, p, title):
        data = self.gen(p, LOAD)
        a = self.asm
        return {'image': base.elf(0x9026, 64, False, LOAD, LOAD, data, a.bss_end - LOAD), 'texts': {'seed.s': a.text(title)}}
