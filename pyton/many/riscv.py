# riscv.py - the back of py2asm for many machines for RISC-V: RV64IM and RV32IM.
#
# The machine: QEMU -M virt, started at the beginning of its memory (0x80000000) with no firmware
# before it; the console is the 16550 serial port at 0x10000000.
#   A = a0   B = a1   T = t0, t1   SP = sp   FP = s0   the way back = ra

from . import base
from .base import fits, sext

X = {'zero': 0, 'ra': 1, 'sp': 2, 't0': 5, 't1': 6, 's0': 8, 'a0': 10, 'a1': 11}


class RiscV(base.Back):
    A, B, T, T2, SP, FP = 'a0', 'a1', 't0', 't1', 'sp', 's0'

    def __init__(self, bits):
        self.bits = bits
        self.w = bits // 8
        self.name = 'RISC-V %d' % bits
        self.folder = 'riscv%d' % bits
        self.prelude = base.UART16550 % {'uart': '0x10000000', 'step': 1}

    def qemu(self, image):
        return ['qemu-system-riscv%d' % self.bits, '-M', 'virt', '-bios', 'none', '-kernel', image, '-m', '64M']

    # ---- the instructions
    def r(self, text, f7, rs2, rs1, f3, rd, op=0x33):
        self.asm.word(text, f7 << 25 | X[rs2] << 20 | X[rs1] << 15 | f3 << 12 | X[rd] << 7 | op)

    def i(self, text, imm, rs1, f3, rd, op):
        self.asm.word(text, (imm & 0xFFF) << 20 | X[rs1] << 15 | f3 << 12 | X[rd] << 7 | op)

    def s(self, text, imm, rs2, rs1, f3):
        self.asm.word(text, ((imm >> 5) & 0x7F) << 25 | X[rs2] << 20 | X[rs1] << 15 | f3 << 12 | (imm & 0x1F) << 7 | 0x23)

    def addi(self, d, s, imm):
        if fits(imm, 12):
            self.i('addi %s, %s, %d' % (d, s, imm), imm, s, 0, d, 0x13)
        else:
            self.li(self.T2, imm)
            self.r('add %s, %s, %s' % (d, s, self.T2), 0, self.T2, s, 0, d)

    def li(self, r, v):
        v = sext(v, self.bits)
        if fits(v, 12):
            self.i('li %s, %d' % (r, v), v, 'zero', 0, r, 0x13)
        elif fits(v, 32):
            lo = sext(v, 12)
            hi = ((v - lo) >> 12) & 0xFFFFF
            self.asm.word('lui %s, 0x%x' % (r, hi), hi << 12 | X[r] << 7 | 0x37)
            if lo:
                if self.bits == 64:
                    self.i('addiw %s, %s, %d' % (r, r, lo), lo, r, 0, r, 0x1B)
                else:
                    self.i('addi %s, %s, %d' % (r, r, lo), lo, r, 0, r, 0x13)
        else:
            lo = sext(v, 12)
            self.li(r, (v - lo) >> 12)
            self.i('slli %s, %s, 12' % (r, r), 12, r, 1, r, 0x13)
            if lo:
                self.i('addi %s, %s, %d' % (r, r, lo), lo, r, 0, r, 0x13)

    def la(self, r, label):
        def hi(labels, pc):
            d = labels[label] - pc
            return (((d + 0x800) >> 12) & 0xFFFFF) << 12 | X[r] << 7 | 0x17

        def lo(labels, pc):
            d = labels[label] - (pc - 4)
            return (sext(d, 12) & 0xFFF) << 20 | X[r] << 15 | X[r] << 7 | 0x13
        self.asm.word('la %s, %s' % (r, label), hi)
        self.asm.word('', lo)

    def ld(self, r, b, off):
        self.i('%s %s, %d(%s)' % ('ld' if self.w == 8 else 'lw', r, off, b), off, b, 3 if self.w == 8 else 2, r, 0x03)

    def st(self, r, b, off):
        self.s('%s %s, %d(%s)' % ('sd' if self.w == 8 else 'sw', r, off, b), off, r, b, 3 if self.w == 8 else 2)

    def ld8(self, r, b):
        self.i('lbu %s, 0(%s)' % (r, b), 0, b, 4, r, 0x03)

    def st8(self, r, b):
        self.s('sb %s, 0(%s)' % (r, b), 0, r, b, 0)

    def mv(self, d, s):
        self.i('mv %s, %s' % (d, s), 0, s, 0, d, 0x13)

    def binop(self, op):
        A, B = self.A, self.B
        plain = {'add': (0, 0), 'sub': (0x20, 0), 'mul': (1, 0), 'div': (1, 4), 'mod': (1, 6), 'and': (0, 7), 'or': (0, 6),
                 'xor': (0, 4), 'shl': (0, 1), 'shr': (0x20, 5)}
        names = {'mod': 'rem', 'shl': 'sll', 'shr': 'sra'}
        if op in plain:
            f7, f3 = plain[op]
            self.r('%s %s, %s, %s' % (names.get(op, op), A, B, A), f7, A, B, f3, A)
        elif op in ('lt', 'ge'):
            self.r('slt %s, %s, %s' % (A, B, A), 0, A, B, 2, A)
        elif op in ('gt', 'le'):
            self.r('slt %s, %s, %s' % (A, A, B), 0, B, A, 2, A)
        else:
            self.r('sub %s, %s, %s' % (A, B, A), 0x20, A, B, 0, A)
            if op == 'eq':
                self.i('seqz %s, %s' % (A, A), 1, A, 3, A, 0x13)
            else:
                self.r('snez %s, %s' % (A, A), 0, A, 'zero', 3, A)
        if op in ('ge', 'le'):
            self.i('xori %s, %s, 1' % (A, A), 1, A, 4, A, 0x13)

    def unop(self, op):
        A = self.A
        if op == 'neg':
            self.r('neg %s, %s' % (A, A), 0x20, A, 'zero', 0, A)
        elif op == 'inv':
            self.i('not %s, %s' % (A, A), -1, A, 4, A, 0x13)
        else:
            self.i('seqz %s, %s' % (A, A), 1, A, 3, A, 0x13)

    def jal(self, text, rd, label):
        def enc(labels, pc):
            d = labels[label] - pc
            assert fits(d, 21), 'a jump too far'
            return ((d >> 20) & 1) << 31 | ((d >> 1) & 0x3FF) << 21 | ((d >> 11) & 1) << 20 | ((d >> 12) & 0xFF) << 12 | X[rd] << 7 | 0x6F
        self.asm.word(text, enc)

    def b(self, label):
        self.jal('j ' + label, 'zero', label)

    def skip_if(self, text, f3):
        # a branch over the one instruction that follows: taken when A is (f3 = 0) or is not (f3 = 1) nothing
        self.asm.word(text, 8 << 7 | X[self.A] << 15 | f3 << 12 | 0x63)

    def bz(self, label):
        self.skip_if('bnez %s, . + 8' % self.A, 1)
        self.b(label)

    def bnz(self, label):
        self.skip_if('beqz %s, . + 8' % self.A, 0)
        self.b(label)

    def bl(self, label):
        self.jal('call ' + label, 'ra', label)

    def blr(self):
        self.i('jalr %s' % self.A, 0, self.A, 0, 'ra', 0x67)

    def lr_get(self, r):
        self.mv(r, 'ra')

    def lr_set(self, r):
        self.mv('ra', r)

    def ret(self):
        self.i('ret', 0, 'ra', 0, 'zero', 0x67)

    def stop(self):
        self.asm.word('wfi', 0x10500073)
        self.b('halted')

    def build(self, p, title):
        load = 0x80000000
        data = self.gen(p, load)
        a = self.asm
        image = base.elf(243, self.bits, False, load, load, data, a.bss_end - load)
        return {'image': image, 'texts': {'seed.s': a.text(title)}}
