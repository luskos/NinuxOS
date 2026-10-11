# or1k.py - the back of py2asm for many machines for OpenRISC 1000 (32 bits, big-endian).
#
# The machine: QEMU -M or1k-sim: memory from 0, the 16550 serial port at 0x90000000. OpenRISC is
# a processor whose design is open (as RISC-V after it). Every jump carries out the instruction
# after it. A comparison sets one flag, which a jump then asks.
#   A = r11   B = r12   T = r13, r15   SP = r1   FP = r2   the way back = r9

from . import base
from .base import fits

OPS = {'add': 0x000, 'sub': 0x002, 'and': 0x003, 'or': 0x004, 'xor': 0x005, 'mul': 0x306, 'div': 0x309, 'shl': 0x008, 'shr': 0x088}
NAME = {'shl': 'sll', 'shr': 'sra'}
FLAG = {'eq': (0x00, 'eq'), 'ne': (0x01, 'ne'), 'gt': (0x0A, 'gts'), 'ge': (0x0B, 'ges'), 'lt': (0x0C, 'lts'), 'le': (0x0D, 'les')}


class Or1k(base.Back):
    A, B, T, T2, SP, FP = 11, 12, 13, 15, 1, 2
    w = 4
    big = True
    name = 'OpenRISC 1000'
    folder = 'or1k'
    prelude = base.UART16550 % {'uart': '0x90000000', 'step': 1}

    def qemu(self, image):
        return ['qemu-system-or1k', '-M', 'or1k-sim', '-kernel', image, '-m', '64M']

    def imm(self, text, op, d, a, k):
        self.asm.word(text, op << 26 | d << 21 | a << 16 | (k & 0xFFFF))

    def rrr(self, text, d, a, b, op):
        self.asm.word(text, 0x38 << 26 | d << 21 | a << 16 | b << 11 | op)

    def nop(self):
        self.asm.word('l.nop', 0x15000000)

    def li(self, r, v):
        v &= 0xFFFFFFFF
        s = v - (1 << 32) if v >> 31 else v
        if fits(s, 16):
            self.imm('l.addi r%d, r0, %d' % (r, s), 0x27, r, 0, s)
        else:
            self.imm('l.movhi r%d, 0x%x' % (r, v >> 16), 0x06, r, 0, v >> 16)
            if v & 0xFFFF:
                self.imm('l.ori r%d, r%d, 0x%x' % (r, r, v & 0xFFFF), 0x2A, r, r, v)

    def la(self, r, label):
        self.asm.word('l.movhi r%d, hi(%s)' % (r, label), lambda labels, pc: 0x06 << 26 | r << 21 | labels[label] >> 16)
        self.asm.word('l.ori r%d, r%d, lo(%s)' % (r, r, label), lambda labels, pc: 0x2A << 26 | r << 21 | r << 16 | labels[label] & 0xFFFF)

    def ld(self, r, b, off):
        self.imm('l.lwz r%d, %d(r%d)' % (r, off, b), 0x21, r, b, off)

    def store(self, text, op, r, b, off):
        self.asm.word(text, op << 26 | ((off >> 11) & 31) << 21 | b << 16 | r << 11 | (off & 0x7FF))

    def st(self, r, b, off):
        self.store('l.sw %d(r%d), r%d' % (off, b, r), 0x35, r, b, off)

    def ld8(self, r, b):
        self.imm('l.lbz r%d, 0(r%d)' % (r, b), 0x23, r, b, 0)

    def st8(self, r, b):
        self.store('l.sb 0(r%d), r%d' % (b, r), 0x36, r, b, 0)

    def mv(self, d, s):
        self.imm('l.ori r%d, r%d, 0' % (d, s), 0x2A, d, s, 0)

    def addi(self, d, s, imm):
        if fits(imm, 16):
            self.imm('l.addi r%d, r%d, %d' % (d, s, imm), 0x27, d, s, imm)
        else:
            self.li(self.T2, imm)
            self.rrr('l.add r%d, r%d, r%d' % (d, s, self.T2), d, s, self.T2, 0)

    def set_if(self, code, name, a, b):
        A = self.A
        self.asm.word('l.sf%s r%d, r%d' % (name, a, b), 0x39 << 26 | code << 21 | a << 16 | b << 11)
        self.imm('l.addi r%d, r0, 1' % A, 0x27, A, 0, 1)
        self.asm.word('l.bf . + 12', 0x04 << 26 | 3)
        self.nop()
        self.imm('l.addi r%d, r0, 0' % A, 0x27, A, 0, 0)

    def binop(self, op):
        A, B = self.A, self.B
        if op in OPS:
            self.rrr('l.%s r%d, r%d, r%d' % (NAME.get(op, op), A, B, A), A, B, A, OPS[op])
        elif op == 'mod':
            T2 = self.T2
            self.rrr('l.div r%d, r%d, r%d' % (T2, B, A), T2, B, A, 0x309)
            self.rrr('l.mul r%d, r%d, r%d' % (T2, T2, A), T2, T2, A, 0x306)
            self.rrr('l.sub r%d, r%d, r%d' % (A, B, T2), A, B, T2, 0x002)
        else:
            self.set_if(FLAG[op][0], FLAG[op][1], B, A)

    def unop(self, op):
        A = self.A
        if op == 'neg':
            self.rrr('l.sub r%d, r0, r%d' % (A, A), A, 0, A, 0x002)
        elif op == 'inv':
            self.imm('l.xori r%d, r%d, -1' % (A, A), 0x2B, A, A, -1)
        else:
            self.set_if(0x00, 'eq', A, 0)

    def jump(self, text, op, label):
        def enc(labels, pc):
            d = (labels[label] - pc) >> 2
            assert fits(d, 26), 'a jump too far'
            return op << 26 | (d & 0x3FFFFFF)
        self.asm.word('%s %s' % (text, label), enc)
        self.nop()

    def b(self, label):
        self.jump('l.j', 0x00, label)

    def bl(self, label):
        self.jump('l.jal', 0x01, label)

    def bz(self, label):
        self.asm.word('l.sfeq r%d, r0' % self.A, 0x39 << 26 | self.A << 16)
        self.jump('l.bf', 0x04, label)

    def bnz(self, label):
        self.asm.word('l.sfne r%d, r0' % self.A, 0x39 << 26 | 1 << 21 | self.A << 16)
        self.jump('l.bf', 0x04, label)

    def blr(self):
        self.asm.word('l.jalr r%d' % self.A, 0x12 << 26 | self.A << 11)
        self.nop()

    def lr_get(self, r):
        self.mv(r, 9)

    def lr_set(self, r):
        self.mv(9, r)

    def ret(self):
        self.asm.word('l.jr r9', 0x11 << 26 | 9 << 11)
        self.nop()

    def start(self):
        self.imm('l.movhi r0, 0', 0x06, 0, 0, 0)

    def stop(self):
        self.b('halted')

    def build(self, p, title):
        load = 0x10000
        data = self.gen(p, load)
        a = self.asm
        return {'image': base.elf(92, 32, True, load, load, data, a.bss_end - load), 'texts': {'seed.s': a.text(title)}}
