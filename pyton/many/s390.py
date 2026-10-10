# s390.py - the back of py2asm for many machines for s390x (IBM Z, z/Architecture, big-endian).
#
# The machine: QEMU -M s390-ccw-virtio. A mainframe has no serial port either: its console is
# asked of the service element by the instruction SERVC, with a block of memory (an SCCB) that
# says what is wanted. The language gets a word for that on this machine only:
#   servc(command, block)
# and the prelude below writes and reads the console's letters with it.
#   A = r2   B = r3   T = r1, r6   (r4, r5: the pair a division needs)   SP = r15   FP = r11
#   the way back = r14.   Instructions are 2, 4 or 6 bytes long.

import struct

from . import base
from .base import fits, sext

RRE = {'add': ('agr', 0xB908), 'mul': ('msgr', 0xB90C), 'and': ('ngr', 0xB980), 'or': ('ogr', 0xB981), 'xor': ('xgr', 0xB982)}
MASK = {'eq': 8, 'ne': 6, 'lt': 4, 'gt': 2, 'le': 12, 'ge': 10}

PRELUDE = '''
SCCB = bytes(12288)
SCLP_ON = 0
KEYS = 0
KEY_AT = 0


def __block(n):
    p = ((SCCB + 4095) & (0 - 4096)) + n * 4096
    for i in range(32):
        poke8(p + i, 0)
    return p


def __sclp():
    global SCLP_ON
    SCLP_ON = 1
    p = __block(0)
    poke8(p + 1, 28)
    poke8(p + 11, 4)
    poke8(p + 15, 64)
    poke8(p + 19, 64)
    servc(0x00780005, p)
    return 0


def __putc(c):
    if SCLP_ON == 0:
        __sclp()
    p = __block(0)
    poke8(p + 1, 15)
    poke8(p + 9, 7)
    poke8(p + 10, 26)
    poke8(p + 14, c)
    servc(0x00760005, p)
    return 0


def __getc():
    global KEYS, KEY_AT
    if SCLP_ON == 0:
        __sclp()
    if KEYS == 0:
        p = __block(1)
        poke8(p, 16)
        poke8(p + 5, 128)
        servc(0x00770005, p)
        if peek8(p + 6) != 0 or peek8(p + 7) != 32 or peek8(p + 10) != 26:
            return 0 - 1
        KEYS = peek8(p + 8) * 256 + peek8(p + 9) - 6
        KEY_AT = p + 14
        if KEYS <= 0:
            KEYS = 0
            return 0 - 1
    c = peek8(KEY_AT)
    KEY_AT += 1
    KEYS -= 1
    return c
'''


class S390(base.Back):
    A, B, T, T2, SP, FP = 2, 3, 1, 6, 15, 11
    w = 8
    big = True
    name = 's390x (IBM Z)'
    folder = 's390x'
    prelude = PRELUDE
    builtins = {'servc': 2}
    text_align = 2

    def qemu(self, image):
        return ['qemu-system-s390x', '-M', 's390-ccw-virtio', '-kernel', image, '-m', '64M']

    def put(self, text, data):
        self.asm.ins(text, len(data), bytes(data))

    def rre(self, text, code, r1, r2):
        self.put(text, [code >> 8, code & 255, 0, r1 << 4 | r2])

    def ri(self, text, op, r, sub, imm):
        self.put(text, bytes([op, r << 4 | sub]) + struct.pack('>h', imm))

    def ril(self, text, op, r, sub, imm):
        self.put(text, bytes([op, r << 4 | sub]) + struct.pack('>I', imm & 0xFFFFFFFF))

    def ril_to(self, text, op, r, sub, label):
        self.asm.ins(text, 6, lambda labels, pc: bytes([op, r << 4 | sub]) + struct.pack('>i', (labels[label] - pc) // 2))

    def rxy(self, text, r, b, d, op2):
        self.put(text, [0xE3, r << 4, b << 4 | (d >> 8) & 15, d & 255, (d >> 12) & 255, op2])

    def li(self, r, v):
        v = sext(v, 64)
        if fits(v, 16):
            self.ri('lghi %%r%d, %d' % (r, v), 0xA7, r, 9, v)
        elif fits(v, 32):
            self.ril('lgfi %%r%d, %d' % (r, v), 0xC0, r, 1, v)
        else:
            self.ril('llilf %%r%d, 0x%x' % (r, v & 0xFFFFFFFF), 0xC0, r, 15, v)
            self.ril('iihf %%r%d, 0x%x' % (r, (v >> 32) & 0xFFFFFFFF), 0xC0, r, 8, v >> 32)

    def la(self, r, label):
        self.ril_to('larl %%r%d, %s' % (r, label), 0xC0, r, 0, label)

    def ld(self, r, b, off):
        self.rxy('lg %%r%d, %d(%%r%d)' % (r, off, b), r, b, off, 0x04)

    def st(self, r, b, off):
        self.rxy('stg %%r%d, %d(%%r%d)' % (r, off, b), r, b, off, 0x24)

    def ld8(self, r, b):
        self.rxy('llgc %%r%d, 0(%%r%d)' % (r, b), r, b, 0, 0x90)

    def st8(self, r, b):
        self.put('stc %%r%d, 0(%%r%d)' % (r, b), [0x42, r << 4, b << 4, 0])

    def mv(self, d, s):
        self.rre('lgr %%r%d, %%r%d' % (d, s), 0xB904, d, s)

    def addi(self, d, s, imm):
        if d != s:
            self.mv(d, s)
        if fits(imm, 16):
            self.ri('aghi %%r%d, %d' % (d, imm), 0xA7, d, 11, imm)
        else:
            self.ril('agfi %%r%d, %d' % (d, imm), 0xC2, d, 8, imm)

    def set_if(self, mask):
        A = self.A
        self.ri('lghi %%r%d, 1' % A, 0xA7, A, 9, 1)
        self.ri('brc %d, . + 8' % mask, 0xA7, mask, 4, 4)
        self.ri('lghi %%r%d, 0' % A, 0xA7, A, 9, 0)

    def binop(self, op):
        A, B = self.A, self.B
        if op in RRE:
            self.rre('%s %%r%d, %%r%d' % (RRE[op][0], A, B), RRE[op][1], A, B)
        elif op == 'sub':
            self.rre('sgr %%r%d, %%r%d' % (B, A), 0xB909, B, A)
            self.mv(A, B)
        elif op in ('div', 'mod'):
            self.mv(5, B)
            self.rre('dsgr %%r4, %%r%d' % A, 0xB90D, 4, A)
            self.mv(A, 5 if op == 'div' else 4)
        elif op in ('shl', 'shr'):
            self.put('%s %%r%d, %%r%d, 0(%%r%d)' % ('sllg' if op == 'shl' else 'srag', A, B, A),
                     [0xEB, A << 4 | B, A << 4, 0, 0, 0x0D if op == 'shl' else 0x0A])
        else:
            self.rre('cgr %%r%d, %%r%d' % (B, A), 0xB920, B, A)
            self.set_if(MASK[op])

    def unop(self, op):
        A, T2 = self.A, self.T2
        if op == 'neg':
            self.rre('lcgr %%r%d, %%r%d' % (A, A), 0xB903, A, A)
        elif op == 'inv':
            self.li(T2, -1)
            self.rre('xgr %%r%d, %%r%d' % (A, T2), 0xB982, A, T2)
        else:
            self.rre('ltgr %%r%d, %%r%d' % (A, A), 0xB902, A, A)
            self.set_if(8)

    def b(self, label):
        self.ril_to('jg ' + label, 0xC0, 15, 4, label)

    def bz(self, label):
        self.rre('ltgr %%r%d, %%r%d' % (self.A, self.A), 0xB902, self.A, self.A)
        self.ril_to('jgz ' + label, 0xC0, 8, 4, label)

    def bnz(self, label):
        self.rre('ltgr %%r%d, %%r%d' % (self.A, self.A), 0xB902, self.A, self.A)
        self.ril_to('jgnz ' + label, 0xC0, 7, 4, label)

    def bl(self, label):
        self.ril_to('brasl %r14, ' + label, 0xC0, 14, 5, label)

    def blr(self):
        self.put('basr %%r14, %%r%d' % self.A, [0x0D, 14 << 4 | self.A])

    def lr_get(self, r):
        self.mv(r, 14)

    def lr_set(self, r):
        self.mv(14, r)

    def ret(self):
        self.put('br %r14', [0x07, 0xFE])

    def start(self):
        self.put('sam64', [0x01, 0x0E])

    def stop(self):
        self.b('halted')

    def sys(self, name, n):
        SP, T, T2 = self.SP, self.T, self.T2
        self.ld(T2, SP, 0)
        self.ld(T, SP, 8)
        self.addi(SP, SP, 16)
        self.put('servc %%r%d, %%r%d' % (T, T2), [0xB2, 0x20, 0x00, T << 4 | T2])
        self.li(self.A, 0)

    def build(self, p, title):
        load = 0x20000
        data = self.gen(p, load)
        a = self.asm
        return {'image': base.elf(22, 64, True, load, load, data, a.bss_end - load), 'texts': {'seed.s': a.text(title)}}
