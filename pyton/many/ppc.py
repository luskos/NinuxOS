# ppc.py - the back of py2asm for many machines for PowerPC / POWER (64-bit, big-endian).
#
# The machine: QEMU -M pseries (a logical partition of an IBM POWER server), with the image in
# the place of its firmware: put at address 0 and entered at 0x100, the processor in 64-bit
# mode with addresses taken as they are. Such a partition has no serial port to touch; its
# console is asked of the hypervisor (`sc 1`, the calls H_PUT_TERM_CHAR and H_GET_TERM_CHAR).
# The language gets a word for that on this machine only:
#   hcall(number, a, b, c)   the call made; what came back in r4, r5, r6 lies at 0x80, 0x88, 0x90
#                            (until the next call: the letters that came are copied away at once)
#   A = r3   B = r4   T = r9, r10   SP = r1   FP = r31   the way back = the link register

from . import base
from .base import fits, sext

X31 = {'add': 266, 'mul': 233, 'div': 489, 'and': 28, 'or': 444, 'xor': 316, 'shl': 27, 'shr': 794}
NAME = {'add': 'add', 'mul': 'mulld', 'div': 'divd', 'and': 'and', 'or': 'or', 'xor': 'xor', 'shl': 'sld', 'shr': 'srad'}
BRANCH = {'lt': (12, 0), 'gt': (12, 1), 'eq': (12, 2), 'ne': (4, 2), 'ge': (4, 0), 'le': (4, 1)}

PRELUDE = '''
KEYS = 0
KEY_AT = 0
KEYBUF = bytes(16)


def __putc(c):
    hcall(0x58, 0, 1, c << 56)
    return 0


def __getc():
    global KEYS, KEY_AT
    if KEYS == 0:
        hcall(0x54, 0, 0, 0)
        KEYS = peek(0x80)
        for i in range(16):
            poke8(KEYBUF + i, peek8(0x88 + i))
        KEY_AT = KEYBUF
        if KEYS == 0:
            return 0 - 1
    c = peek8(KEY_AT)
    KEY_AT += 1
    KEYS -= 1
    return c
'''


class Ppc64(base.Back):
    A, B, T, T2, SP, FP = 3, 4, 9, 10, 1, 31
    w = 8
    big = True
    name = 'PowerPC64 (POWER)'
    folder = 'ppc64'
    image_name = 'seed.bin'
    prelude = PRELUDE
    builtins = {'hcall': 4}

    def qemu(self, image):
        return ['qemu-system-ppc64', '-M', 'pseries', '-bios', image, '-m', '256M']

    def x(self, text, a, b, c, xo):
        self.asm.word(text, 31 << 26 | a << 21 | b << 16 | c << 11 | xo << 1)

    def d(self, text, op, a, b, imm):
        self.asm.word(text, op << 26 | a << 21 | b << 16 | (imm & 0xFFFF))

    def li(self, r, v):
        v = sext(v, 64)
        if fits(v, 16):
            self.d('li %d, %d' % (r, v), 14, r, 0, v)
        elif fits(v, 32):
            self.d('lis %d, 0x%x' % (r, (v >> 16) & 0xFFFF), 15, r, 0, v >> 16)
            if v & 0xFFFF:
                self.d('ori %d, %d, 0x%x' % (r, r, v & 0xFFFF), 24, r, r, v)
        else:
            self.li(r, v >> 32)
            self.asm.word('sldi %d, %d, 32' % (r, r), 30 << 26 | r << 21 | r << 16 | 62 << 5 | 1 << 2 | 1 << 1)
            if (v >> 16) & 0xFFFF:
                self.d('oris %d, %d, 0x%x' % (r, r, (v >> 16) & 0xFFFF), 25, r, r, v >> 16)
            if v & 0xFFFF:
                self.d('ori %d, %d, 0x%x' % (r, r, v & 0xFFFF), 24, r, r, v)

    def la(self, r, label):
        self.asm.word('lis %d, %s@h' % (r, label), lambda labels, pc: 15 << 26 | r << 21 | (labels[label] >> 16) & 0xFFFF)
        self.asm.word('ori %d, %d, %s@l' % (r, r, label), lambda labels, pc: 24 << 26 | r << 21 | r << 16 | labels[label] & 0xFFFF)

    def ld(self, r, b, off):
        self.asm.word('ld %d, %d(%d)' % (r, off, b), 58 << 26 | r << 21 | b << 16 | (off & 0xFFFC))

    def st(self, r, b, off):
        self.asm.word('std %d, %d(%d)' % (r, off, b), 62 << 26 | r << 21 | b << 16 | (off & 0xFFFC))

    def ld8(self, r, b):
        self.d('lbz %d, 0(%d)' % (r, b), 34, r, b, 0)

    def st8(self, r, b):
        self.d('stb %d, 0(%d)' % (r, b), 38, r, b, 0)

    def mv(self, d, s):
        self.x('mr %d, %d' % (d, s), s, d, s, 444)

    def addi(self, d, s, imm):
        if fits(imm, 16):
            self.d('addi %d, %d, %d' % (d, s, imm), 14, d, s, imm)
        else:
            self.li(self.T2, imm)
            self.x('add %d, %d, %d' % (d, s, self.T2), d, s, self.T2, 266)

    def set_if(self, bo, bi):
        A = self.A
        self.d('li %d, 1' % A, 14, A, 0, 1)
        self.asm.word('bc %d, %d, . + 8' % (bo, bi), 16 << 26 | bo << 21 | bi << 16 | 8)
        self.d('li %d, 0' % A, 14, A, 0, 0)

    def binop(self, op):
        A, B, T2 = self.A, self.B, self.T2
        if op in ('add', 'mul', 'div'):
            self.x('%s %d, %d, %d' % (NAME[op], A, B, A), A, B, A, X31[op])
        elif op in ('and', 'or', 'xor', 'shl', 'shr'):
            self.x('%s %d, %d, %d' % (NAME[op], A, B, A), B, A, A, X31[op])
        elif op == 'sub':
            self.x('subf %d, %d, %d' % (A, A, B), A, A, B, 40)
        elif op == 'mod':
            self.x('divd %d, %d, %d' % (T2, B, A), T2, B, A, 489)
            self.x('mulld %d, %d, %d' % (T2, T2, A), T2, T2, A, 233)
            self.x('subf %d, %d, %d' % (A, T2, B), A, T2, B, 40)
        else:
            self.asm.word('cmpd %d, %d' % (B, A), 31 << 26 | 1 << 21 | B << 16 | A << 11)
            self.set_if(*BRANCH[op])

    def unop(self, op):
        A = self.A
        if op == 'neg':
            self.x('neg %d, %d' % (A, A), A, A, 0, 104)
        elif op == 'inv':
            self.x('not %d, %d' % (A, A), A, A, A, 124)
        else:
            self.asm.word('cmpdi %d, 0' % A, 11 << 26 | 1 << 21 | A << 16)
            self.set_if(12, 2)

    def jump(self, text, link, label):
        def enc(labels, pc):
            d = labels[label] - pc
            assert fits(d, 26), 'a jump too far'
            return 18 << 26 | (d & 0x03FFFFFC) | link
        self.asm.word(text + ' ' + label, enc)

    def b(self, label):
        self.jump('b', 0, label)

    def bl(self, label):
        self.jump('bl', 1, label)

    def bz(self, label):
        self.asm.word('cmpdi %d, 0' % self.A, 11 << 26 | 1 << 21 | self.A << 16)
        self.asm.word('bne . + 8', 16 << 26 | 4 << 21 | 2 << 16 | 8)
        self.b(label)

    def bnz(self, label):
        self.asm.word('cmpdi %d, 0' % self.A, 11 << 26 | 1 << 21 | self.A << 16)
        self.asm.word('beq . + 8', 16 << 26 | 12 << 21 | 2 << 16 | 8)
        self.b(label)

    def blr(self):
        self.x('mtctr %d' % self.A, self.A, 9, 0, 467)
        self.asm.word('bctrl', 0x4E800421)

    def lr_get(self, r):
        self.x('mflr %d' % r, r, 8, 0, 339)

    def lr_set(self, r):
        self.x('mtlr %d' % r, r, 8, 0, 467)

    def ret(self):
        self.asm.word('blr', 0x4E800020)

    def stop(self):
        self.b('halted')

    def sys(self, name, n):
        SP = self.SP
        for i, r in enumerate((6, 5, 4, 3)):
            self.ld(r, SP, 8 * i)
        self.addi(SP, SP, 32)
        self.asm.word('sc 1', 0x44000022)
        for i, r in enumerate((4, 5, 6)):
            self.asm.word('std %d, 0x%x(0)' % (r, 0x80 + 8 * i), 62 << 26 | r << 21 | (0x80 + 8 * i))

    def build(self, p, title):
        data = self.gen(p, 0x100)
        return {'image': bytes(0x100) + data, 'texts': {'seed.s': self.asm.text(title, ['        .org 0x100'])}}


class Ppc32(Ppc64):
    """PowerPC of 32 bits: the processor of the Macs before Intel, of game consoles and of many a router.
    The machine: QEMU -M 40p (an IBM PReP board with a 604), the image in the place of its firmware - it lies
    at 0xFFF00000 and the processor begins at 0xFFF00100 with addresses taken as they are. The 16550 serial
    port of the board is at 0x800003F8. What is written to goes to memory (from 1 MB up); the code and the
    texts stay in the ROM."""
    w = 4
    name = 'PowerPC 32-bit'
    folder = 'ppc32'
    prelude = base.UART16550 % {'uart': '0x800003F8', 'step': 1}
    builtins = {}

    def qemu(self, image):
        return ['qemu-system-ppc', '-M', '40p', '-bios', image, '-m', '64M']

    def li(self, r, v):
        v = sext(v, 32)
        if fits(v, 16):
            self.d('li %d, %d' % (r, v), 14, r, 0, v)
        else:
            self.d('lis %d, 0x%x' % (r, (v >> 16) & 0xFFFF), 15, r, 0, v >> 16)
            if v & 0xFFFF:
                self.d('ori %d, %d, 0x%x' % (r, r, v & 0xFFFF), 24, r, r, v)

    def ld(self, r, b, off):
        self.d('lwz %d, %d(%d)' % (r, off, b), 32, r, b, off)

    def st(self, r, b, off):
        self.d('stw %d, %d(%d)' % (r, off, b), 36, r, b, off)

    def binop(self, op):
        A, B, T2 = self.A, self.B, self.T2
        if op == 'mul':
            self.x('mullw %d, %d, %d' % (A, B, A), A, B, A, 235)
        elif op == 'div':
            self.x('divw %d, %d, %d' % (A, B, A), A, B, A, 491)
        elif op == 'mod':
            self.x('divw %d, %d, %d' % (T2, B, A), T2, B, A, 491)
            self.x('mullw %d, %d, %d' % (T2, T2, A), T2, T2, A, 235)
            self.x('subf %d, %d, %d' % (A, T2, B), A, T2, B, 40)
        elif op == 'shl':
            self.x('slw %d, %d, %d' % (A, B, A), B, A, A, 24)
        elif op == 'shr':
            self.x('sraw %d, %d, %d' % (A, B, A), B, A, A, 792)
        elif op in ('add', 'sub', 'and', 'or', 'xor'):
            Ppc64.binop(self, op)
        else:
            self.asm.word('cmpw %d, %d' % (B, A), 31 << 26 | B << 16 | A << 11)
            self.set_if(*BRANCH[op])

    def unop(self, op):
        if op == 'not':
            self.asm.word('cmpwi %d, 0' % self.A, 11 << 26 | self.A << 16)
            self.set_if(12, 2)
        else:
            Ppc64.unop(self, op)

    def bz(self, label):
        self.asm.word('cmpwi %d, 0' % self.A, 11 << 26 | self.A << 16)
        self.asm.word('bne . + 8', 16 << 26 | 4 << 21 | 2 << 16 | 8)
        self.b(label)

    def bnz(self, label):
        self.asm.word('cmpwi %d, 0' % self.A, 11 << 26 | self.A << 16)
        self.asm.word('beq . + 8', 16 << 26 | 12 << 21 | 2 << 16 | 8)
        self.b(label)

    def build(self, p, title):
        data = self.gen(p, 0xFFF00100, 0x100000)
        return {'image': bytes(0x100) + data, 'texts': {'seed.s': self.asm.text(title, ['        .org 0x100'])}}

