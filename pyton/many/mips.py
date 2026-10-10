# mips.py - the back of py2asm for many machines for MIPS (MIPS32, big-endian).
#
# The machine: QEMU -M malta; the image lies in kseg0 (0x80100000) and QEMU's own few
# instructions at the reset address jump to it; the console is the 16550 serial port of the
# board's ISA bus, seen at 0xB80003F8.
#   A = v0   B = v1   T = t0, t1   SP = sp   FP = fp   the way back = ra
# Every jump of MIPS carries out the instruction after it before it lands; a nop is put there.

from . import base
from .base import fits, sext

N = {'zero': 0, 'v0': 2, 'v1': 3, 't0': 8, 't1': 9, 'sp': 29, 'fp': 30, 'ra': 31}


class Mips(base.Back):
    A, B, T, T2, SP, FP = 'v0', 'v1', 't0', 't1', 'sp', 'fp'
    w = 4
    big = True
    name = 'MIPS32'
    folder = 'mips'
    prelude = base.UART16550 % {'uart': '0xB80003F8', 'step': 1}

    def qemu(self, image):
        return ['qemu-system-mips', '-M', 'malta', '-kernel', image, '-m', '64M']

    def r3(self, text, rs, rt, rd, funct, op=0):
        self.asm.word(text, op << 26 | N[rs] << 21 | N[rt] << 16 | N[rd] << 11 | funct)

    def imm(self, text, op, rs, rt, value):
        self.asm.word(text, op << 26 | N[rs] << 21 | N[rt] << 16 | (value & 0xFFFF))

    def nop(self):
        self.asm.word('nop', 0)

    def li(self, r, v):
        v = sext(v, 32)
        if fits(v, 16):
            self.imm('li $%s, %d' % (r, v), 9, 'zero', r, v)
        elif 0 <= v < 65536:
            self.imm('li $%s, %d' % (r, v), 0xD, 'zero', r, v)
        else:
            self.imm('lui $%s, 0x%x' % (r, (v >> 16) & 0xFFFF), 0xF, 'zero', r, v >> 16)
            if v & 0xFFFF:
                self.imm('ori $%s, $%s, 0x%x' % (r, r, v & 0xFFFF), 0xD, r, r, v)

    def la(self, r, label):
        self.asm.word('la $%s, %s' % (r, label), lambda labels, pc: 0xF << 26 | N[r] << 16 | (labels[label] >> 16) & 0xFFFF)
        self.asm.word('', lambda labels, pc: 0xD << 26 | N[r] << 21 | N[r] << 16 | labels[label] & 0xFFFF)

    def ld(self, r, b, off):
        self.imm('lw $%s, %d($%s)' % (r, off, b), 0x23, b, r, off)

    def st(self, r, b, off):
        self.imm('sw $%s, %d($%s)' % (r, off, b), 0x2B, b, r, off)

    def ld8(self, r, b):
        self.imm('lbu $%s, 0($%s)' % (r, b), 0x24, b, r, 0)

    def st8(self, r, b):
        self.imm('sb $%s, 0($%s)' % (r, b), 0x28, b, r, 0)

    def mv(self, d, s):
        self.r3('move $%s, $%s' % (d, s), s, 'zero', d, 0x21)

    def addi(self, d, s, imm):
        if fits(imm, 16):
            self.imm('addiu $%s, $%s, %d' % (d, s, imm), 9, s, d, imm)
        else:
            self.li(self.T2, imm)
            self.r3('addu $%s, $%s, $%s' % (d, s, self.T2), s, self.T2, d, 0x21)

    def binop(self, op):
        A, B = self.A, self.B
        plain = {'add': ('addu', 0x21), 'sub': ('subu', 0x23), 'and': ('and', 0x24), 'or': ('or', 0x25), 'xor': ('xor', 0x26)}
        if op in plain:
            self.r3('%s $%s, $%s, $%s' % (plain[op][0], A, B, A), B, A, A, plain[op][1])
        elif op == 'mul':
            self.r3('mul $%s, $%s, $%s' % (A, B, A), B, A, A, 2, 0x1C)
        elif op in ('div', 'mod'):
            self.r3('div $zero, $%s, $%s' % (B, A), B, A, 'zero', 0x1A)
            self.r3('%s $%s' % ('mflo' if op == 'div' else 'mfhi', A), 'zero', 'zero', A, 0x12 if op == 'div' else 0x10)
        elif op in ('shl', 'shr'):
            self.r3('%s $%s, $%s, $%s' % ('sllv' if op == 'shl' else 'srav', A, B, A), A, B, A, 4 if op == 'shl' else 7)
        elif op in ('lt', 'ge'):
            self.r3('slt $%s, $%s, $%s' % (A, B, A), B, A, A, 0x2A)
        elif op in ('gt', 'le'):
            self.r3('slt $%s, $%s, $%s' % (A, A, B), A, B, A, 0x2A)
        else:
            self.r3('xor $%s, $%s, $%s' % (A, B, A), B, A, A, 0x26)
            if op == 'eq':
                self.imm('sltiu $%s, $%s, 1' % (A, A), 0xB, A, A, 1)
            else:
                self.r3('sltu $%s, $zero, $%s' % (A, A), 'zero', A, A, 0x2B)
        if op in ('ge', 'le'):
            self.imm('xori $%s, $%s, 1' % (A, A), 0xE, A, A, 1)

    def unop(self, op):
        A = self.A
        if op == 'neg':
            self.r3('negu $%s, $%s' % (A, A), 'zero', A, A, 0x23)
        elif op == 'inv':
            self.r3('not $%s, $%s' % (A, A), A, 'zero', A, 0x27)
        else:
            self.imm('sltiu $%s, $%s, 1' % (A, A), 0xB, A, A, 1)

    def b(self, label):
        self.asm.word('j ' + label, lambda labels, pc: 2 << 26 | (labels[label] >> 2) & 0x3FFFFFF)
        self.nop()

    def bl(self, label):
        self.asm.word('jal ' + label, lambda labels, pc: 3 << 26 | (labels[label] >> 2) & 0x3FFFFFF)
        self.nop()

    def branch(self, text, op, label):
        def enc(labels, pc):
            d = (labels[label] - (pc + 4)) >> 2
            assert fits(d, 16), 'a jump too far'
            return op << 26 | N[self.A] << 21 | (d & 0xFFFF)
        self.asm.word('%s $%s, %s' % (text, self.A, label), enc)
        self.nop()

    def bz(self, label):
        self.branch('beqz', 4, label)

    def bnz(self, label):
        self.branch('bnez', 5, label)

    def blr(self):
        self.asm.word('jalr $%s' % self.A, N[self.A] << 21 | 31 << 11 | 9)
        self.nop()

    def lr_get(self, r):
        self.mv(r, 'ra')

    def lr_set(self, r):
        self.mv('ra', r)

    def ret(self):
        self.asm.word('jr $ra', 31 << 21 | 8)
        self.nop()

    def stop(self):
        self.b('halted')

    def build(self, p, title):
        load = 0x80100000
        data = self.gen(p, load)
        a = self.asm
        return {'image': base.elf(8, 32, True, load, load, data, a.bss_end - load, 0x70001000),
                'texts': {'seed.s': a.text(title, ['        .set noreorder', '        .set noat'])}}
