# sparc.py - the back of py2asm for many machines for SPARC (V8, 32 bits, big-endian).
#
# The machine: QEMU -M leon3_generic (a LEON3, the SPARC that flies in satellites): memory at
# 0x40000000, a serial port (APBUART) at 0x80000100 whose registers are whole words. SPARC is
# known for its sliding windows of registers; they are not used here - a function keeps what it
# needs in its frame, as on the other machines. Every jump carries out the instruction after it.
#   A = %o0   B = %o1   T = %g1, %g2   SP = %g3   FP = %g4   the way back = %o7

from . import base
from .base import fits

N = {'g0': 0, 'g1': 1, 'g2': 2, 'g3': 3, 'g4': 4, 'o0': 8, 'o1': 9, 'o7': 15}
OP3 = {'add': 0x00, 'and': 0x01, 'or': 0x02, 'xor': 0x03, 'sub': 0x04, 'mul': 0x0B, 'shl': 0x25, 'shr': 0x27}
NAME = {'mul': 'smul', 'shl': 'sll', 'shr': 'sra'}
COND = {'eq': 1, 'ne': 9, 'lt': 3, 'ge': 11, 'gt': 10, 'le': 2}

PRELUDE = '''
def __putc(c):
    poke(0x80000108, 3)
    poke(0x80000100, c)
    return 0


def __getc():
    poke(0x80000108, 3)
    if peek(0x80000104) & 1 == 0:
        return 0 - 1
    return peek(0x80000100) & 255
'''


class Sparc(base.Back):
    A, B, T, T2, SP, FP = 'o0', 'o1', 'g1', 'g2', 'g3', 'g4'
    w = 4
    big = True
    name = 'SPARC V8 (LEON3)'
    folder = 'sparc'
    prelude = PRELUDE

    def qemu(self, image):
        return ['qemu-system-sparc', '-M', 'leon3_generic', '-kernel', image]

    def f3(self, text, op, rd, op3, rs1, rs2=None, imm=None):
        word = op << 30 | N[rd] << 25 | op3 << 19 | N[rs1] << 14
        self.asm.word(text, word | (N[rs2] if imm is None else 1 << 13 | (imm & 0x1FFF)))

    def nop(self):
        self.asm.word('nop', 0x01000000)

    def li(self, r, v):
        v &= 0xFFFFFFFF
        s = v - (1 << 32) if v >> 31 else v
        if fits(s, 13):
            self.f3('mov %d, %%%s' % (s, r), 2, r, 0x02, 'g0', imm=s)
        else:
            self.asm.word('sethi %%hi(0x%x), %%%s' % (v, r), N[r] << 25 | 4 << 22 | v >> 10)
            if v & 0x3FF:
                self.f3('or %%%s, 0x%x, %%%s' % (r, v & 0x3FF, r), 2, r, 0x02, r, imm=v & 0x3FF)

    def la(self, r, label):
        self.asm.word('sethi %%hi(%s), %%%s' % (label, r), lambda labels, pc: N[r] << 25 | 4 << 22 | labels[label] >> 10)
        self.asm.word('or %%%s, %%lo(%s), %%%s' % (r, label, r),
                      lambda labels, pc: 2 << 30 | N[r] << 25 | 0x02 << 19 | N[r] << 14 | 1 << 13 | labels[label] & 0x3FF)

    def ld(self, r, b, off):
        self.f3('ld [%%%s + %d], %%%s' % (b, off, r), 3, r, 0x00, b, imm=off)

    def st(self, r, b, off):
        self.f3('st %%%s, [%%%s + %d]' % (r, b, off), 3, r, 0x04, b, imm=off)

    def ld8(self, r, b):
        self.f3('ldub [%%%s], %%%s' % (b, r), 3, r, 0x01, b, imm=0)

    def st8(self, r, b):
        self.f3('stb %%%s, [%%%s]' % (r, b), 3, r, 0x05, b, imm=0)

    def mv(self, d, s):
        self.f3('mov %%%s, %%%s' % (s, d), 2, d, 0x02, 'g0', s)

    def addi(self, d, s, imm):
        if fits(imm, 13):
            self.f3('add %%%s, %d, %%%s' % (s, imm, d), 2, d, 0x00, s, imm=imm)
        else:
            self.li(self.T2, imm)
            self.f3('add %%%s, %%%s, %%%s' % (s, self.T2, d), 2, d, 0x00, s, self.T2)

    def set_if(self, cond, name):
        A = self.A
        self.f3('mov 1, %%%s' % A, 2, A, 0x02, 'g0', imm=1)
        self.asm.word('b%s . + 12' % name, cond << 25 | 2 << 22 | 3)
        self.nop()
        self.f3('mov 0, %%%s' % A, 2, A, 0x02, 'g0', imm=0)

    def divide(self, rd):
        A, B = self.A, self.B
        self.f3('wr %g0, %g0, %y', 2, 'g0', 0x30, 'g0', 'g0')
        for _ in range(3):
            self.nop()
        self.f3('sdiv %%%s, %%%s, %%%s' % (B, A, rd), 2, rd, 0x0F, B, A)

    def binop(self, op):
        A, B, T2 = self.A, self.B, self.T2
        if op in OP3:
            self.f3('%s %%%s, %%%s, %%%s' % (NAME.get(op, op), B, A, A), 2, A, OP3[op], B, A)
        elif op == 'div':
            self.divide(A)
        elif op == 'mod':
            self.divide(T2)
            self.f3('smul %%%s, %%%s, %%%s' % (T2, A, T2), 2, T2, 0x0B, T2, A)
            self.f3('sub %%%s, %%%s, %%%s' % (B, T2, A), 2, A, 0x04, B, T2)
        else:
            self.f3('cmp %%%s, %%%s' % (B, A), 2, 'g0', 0x14, B, A)
            self.set_if(COND[op], {'eq': 'e', 'lt': 'l', 'gt': 'g'}.get(op, op))

    def unop(self, op):
        A = self.A
        if op == 'neg':
            self.f3('neg %%%s' % A, 2, A, 0x04, 'g0', A)
        elif op == 'inv':
            self.f3('not %%%s' % A, 2, A, 0x07, A, 'g0')
        else:
            self.f3('cmp %%%s, 0' % A, 2, 'g0', 0x14, A, imm=0)
            self.set_if(1, 'e')

    def branch(self, text, cond, label):
        def enc(labels, pc):
            d = (labels[label] - pc) >> 2
            assert fits(d, 22), 'a jump too far'
            return cond << 25 | 2 << 22 | (d & 0x3FFFFF)
        self.asm.word('%s %s' % (text, label), enc)
        self.nop()

    def b(self, label):
        self.branch('ba', 8, label)

    def bz(self, label):
        self.f3('cmp %%%s, 0' % self.A, 2, 'g0', 0x14, self.A, imm=0)
        self.branch('be', 1, label)

    def bnz(self, label):
        self.f3('cmp %%%s, 0' % self.A, 2, 'g0', 0x14, self.A, imm=0)
        self.branch('bne', 9, label)

    def bl(self, label):
        self.asm.word('call ' + label, lambda labels, pc: 1 << 30 | ((labels[label] - pc) >> 2) & 0x3FFFFFFF)
        self.nop()

    def blr(self):
        self.f3('call %%%s' % self.A, 2, 'o7', 0x38, self.A, imm=0)
        self.nop()

    def lr_get(self, r):
        self.mv(r, 'o7')

    def lr_set(self, r):
        self.mv('o7', r)

    def ret(self):
        self.f3('retl', 2, 'g0', 0x38, 'o7', imm=8)
        self.nop()

    def stop(self):
        self.b('halted')

    def build(self, p, title):
        load = 0x40000000
        data = self.gen(p, load)
        a = self.asm
        return {'image': base.elf(2, 32, True, load, load, data, a.bss_end - load), 'texts': {'seed.s': a.text(title)}}
