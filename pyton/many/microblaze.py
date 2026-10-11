# microblaze.py - the back of py2asm for many machines for MicroBlaze (32 bits, big-endian).
#
# The machine: QEMU -M petalogix-s3adsp1800. MicroBlaze is the processor Xilinx gives to be built
# out of the cells of its FPGA chips. Memory at 0x90000000, a serial port (UART Lite: three words -
# what came, what goes, how it stands) at 0x84000000. An instruction carries 16 bits of a number;
# the instruction `imm` before it gives the other 16, so every far place is reached by such a pair.
#   A = r3   B = r4   T = r5, r6   SP = r1   FP = r19   the way back = r15

from . import base
from .base import fits

RRR = {'add': (0x04, 'addk'), 'mul': (0x10, 'mul'), 'or': (0x20, 'or'), 'and': (0x21, 'and'), 'xor': (0x22, 'xor')}
COND = {'eq': 0, 'ne': 1, 'lt': 2, 'le': 3, 'gt': 4, 'ge': 5}

PRELUDE = '''
def __putc(c):
    while peek(0x84000008) & 8 != 0:
        pass
    poke(0x84000004, c)
    return 0


def __getc():
    if peek(0x84000008) & 1 == 0:
        return 0 - 1
    return peek(0x84000000) & 255
'''


class MicroBlaze(base.Back):
    A, B, T, T2, SP, FP = 3, 4, 5, 6, 1, 19
    w = 4
    big = True
    name = 'MicroBlaze'
    folder = 'microblaze'
    prelude = PRELUDE

    def qemu(self, image):
        return ['qemu-system-microblaze', '-M', 'petalogix-s3adsp1800', '-kernel', image]

    def rrr(self, text, op, d, a, b, low=0):
        self.asm.word(text, op << 26 | d << 21 | a << 16 | b << 11 | low)

    def rri(self, text, op, d, a, k):
        self.asm.word(text, op << 26 | d << 21 | a << 16 | (k & 0xFFFF))

    def nop(self):
        self.asm.word('nop', 0x80000000)

    def li(self, r, v):
        v &= 0xFFFFFFFF
        s = v - (1 << 32) if v >> 31 else v
        if not fits(s, 16):
            self.rri('imm 0x%x' % (v >> 16), 0x2C, 0, 0, v >> 16)
        self.rri('addik r%d, r0, %d' % (r, base.sext(v, 16)), 0x0C, r, 0, v)

    def far(self, text, word, label, relative):
        """an instruction with its `imm` before it, that carries a place: where it is, or how far"""
        def value(labels, pc):
            return labels[label] - (pc if relative else 0)
        self.asm.word('imm %s@h' % label, lambda labels, pc: 0x2C << 26 | (value(labels, pc + 4) >> 16) & 0xFFFF)
        self.asm.word(text, lambda labels, pc: word | value(labels, pc) & 0xFFFF)

    def la(self, r, label):
        self.far('addik r%d, r0, %s@l' % (r, label), 0x0C << 26 | r << 21, label, False)

    def ld(self, r, b, off):
        self.rri('lwi r%d, r%d, %d' % (r, b, off), 0x3A, r, b, off)

    def st(self, r, b, off):
        self.rri('swi r%d, r%d, %d' % (r, b, off), 0x3E, r, b, off)

    def ld8(self, r, b):
        self.rri('lbui r%d, r%d, 0' % (r, b), 0x38, r, b, 0)

    def st8(self, r, b):
        self.rri('sbi r%d, r%d, 0' % (r, b), 0x3C, r, b, 0)

    def mv(self, d, s):
        self.rrr('or r%d, r%d, r0' % (d, s), 0x20, d, s, 0)

    def addi(self, d, s, imm):
        if not fits(imm, 16):
            self.rri('imm 0x%x' % ((imm >> 16) & 0xFFFF), 0x2C, 0, 0, imm >> 16)
        self.rri('addik r%d, r%d, %d' % (d, s, base.sext(imm, 16)), 0x0C, d, s, imm)

    def set_if(self, cond, name, r):
        """A = 1 if the register stands so to nought, else 0"""
        A = self.A
        if r == A:
            self.mv(self.T, A)
            r = self.T
        self.rri('addik r%d, r0, 1' % A, 0x0C, A, 0, 1)
        self.rri('b%si r%d, . + 8' % (name, r), 0x2F, cond, r, 8)
        self.rri('addik r%d, r0, 0' % A, 0x0C, A, 0, 0)

    def binop(self, op):
        A, B, T = self.A, self.B, self.T
        if op in RRR:
            self.rrr('%s r%d, r%d, r%d' % (RRR[op][1], A, B, A), RRR[op][0], A, B, A)
        elif op == 'sub':
            self.rrr('rsubk r%d, r%d, r%d' % (A, A, B), 0x05, A, A, B)
        elif op == 'div':
            self.rrr('idiv r%d, r%d, r%d' % (A, A, B), 0x12, A, A, B)
        elif op == 'mod':
            self.rrr('idiv r%d, r%d, r%d' % (T, A, B), 0x12, T, A, B)
            self.rrr('mul r%d, r%d, r%d' % (T, T, A), 0x10, T, T, A)
            self.rrr('rsubk r%d, r%d, r%d' % (A, T, B), 0x05, A, T, B)
        elif op in ('shl', 'shr'):
            self.rrr('%s r%d, r%d, r%d' % ('bsll' if op == 'shl' else 'bsra', A, B, A), 0x11, A, B, A, 0x400 if op == 'shl' else 0x200)
        elif op in ('eq', 'ne'):
            self.rrr('xor r%d, r%d, r%d' % (T, B, A), 0x22, T, B, A)
            self.set_if(COND[op], op, T)
        elif op in ('lt', 'ge'):        # cmp: the second less the first, its sign set right whatever overflows
            self.rrr('cmp r%d, r%d, r%d' % (T, A, B), 0x05, T, A, B, 1)
            self.set_if(COND[op], op, T)
        else:
            self.rrr('cmp r%d, r%d, r%d' % (T, B, A), 0x05, T, B, A, 1)
            self.set_if(COND['lt' if op == 'gt' else 'ge'], 'lt' if op == 'gt' else 'ge', T)

    def unop(self, op):
        A = self.A
        if op == 'neg':
            self.rrr('rsubk r%d, r%d, r0' % (A, A), 0x05, A, A, 0)
        elif op == 'inv':
            self.rri('xori r%d, r%d, -1' % (A, A), 0x2A, A, A, -1)
        else:
            self.set_if(0, 'eq', A)

    def b(self, label):
        self.far('bri ' + label, 0x2E << 26, label, True)

    def bz(self, label):
        self.far('beqi r%d, %s' % (self.A, label), 0x2F << 26 | self.A << 16, label, True)

    def bnz(self, label):
        self.far('bnei r%d, %s' % (self.A, label), 0x2F << 26 | 1 << 21 | self.A << 16, label, True)

    def bl(self, label):
        self.far('brlid r15, ' + label, 0x2E << 26 | 15 << 21 | 0x14 << 16, label, True)
        self.nop()

    def blr(self):
        self.rrr('brald r15, r%d' % self.A, 0x26, 15, 0x1C, self.A)
        self.nop()

    def lr_get(self, r):
        self.mv(r, 15)

    def lr_set(self, r):
        self.mv(15, r)

    def ret(self):
        self.rri('rtsd r15, 8', 0x2D, 0x10, 15, 8)
        self.nop()

    def stop(self):
        self.b('halted')

    def build(self, p, title):
        load = 0x90000000
        data = self.gen(p, load)
        a = self.asm
        return {'image': base.elf(189, 32, True, load, load, data, a.bss_end - load), 'texts': {'seed.s': a.text(title)}}
