# xtensa.py - the back of py2asm for many machines for Xtensa (the processor of the ESP32 family).
#
# The machine: QEMU -M sim with the core dc232b (Tensilica's own simulated board); the image lies
# in its memory as the core maps it at reset (0xD0100000). That board has no serial port: its
# console is asked of the simulator by the instruction SIMCALL, for which the language gets a word
# on this machine only:   simcall(number, a, b, c)   (4 = write, 3 = read; a = which file).
# Instructions are three bytes. A number that does not fit an instruction is
# kept in a pool of numbers before the code and fetched from there (l32r); calls are the plain
# ones (call0, ret) - the sliding window of registers Xtensa also has is not used.
#   A = a2   B = a3   T = a4, a5, a6   SP = a1   FP = a7   the way back = a0

import struct

from . import base
from .base import fits, sext

RRR = {'add': (8, 0), 'sub': (12, 0), 'and': (1, 0), 'or': (2, 0), 'xor': (3, 0), 'mul': (8, 2), 'div': (13, 2), 'mod': (15, 2)}
NAME = {'mul': 'mull', 'div': 'quos', 'mod': 'rems'}
BR = {'eq': 1, 'ne': 9, 'lt': 2, 'ge': 10}


PRELUDE = '''
KEY = bytes(4)


def __putc(c):
    poke8(KEY, c)
    simcall(4, 1, KEY, 1)
    return 0


def __getc():
    if simcall(3, 0, KEY, 1) != 1:
        return 0 - 1
    return peek8(KEY)
'''


class Xtensa(base.Back):
    A, B, T, T2, T3, SP, FP = 2, 3, 4, 5, 6, 1, 7
    w = 4
    name = 'Xtensa'
    folder = 'xtensa'
    prelude = PRELUDE
    serial_pace = (16, 0.003)           # much sent at once to its console in QEMU is lost or stalls: a little at a time
    builtins = {'simcall': 4}

    def qemu(self, image):
        return ['qemu-system-xtensa', '-M', 'sim', '-cpu', 'dc232b', '-semihosting', '-kernel', image]

    def sys(self, name, n):
        SP = self.SP
        for i, r in enumerate((5, 4, 3, 2)):
            self.ld(r, SP, 4 * i)
        self.addi(SP, SP, 16)
        self.i24('simcall', 0x5100)

    def i24(self, text, value):
        if callable(value):
            self.asm.ins(text, 3, lambda labels, pc: struct.pack('<I', value(labels, pc) & 0xFFFFFF)[:3])
        else:
            self.asm.ins(text, 3, struct.pack('<I', value & 0xFFFFFF)[:3])

    def rrr(self, text, op2, op1, r, s, t):
        self.i24(text, op2 << 20 | op1 << 16 | r << 12 | s << 8 | t << 4)

    def literal(self, r, key, text):
        if key not in self.pool:
            self.pool[key] = '.Lit%d' % len(self.pool)
        name = self.pool[key]

        def enc(labels, pc):
            d = labels[name] - ((pc + 3) & ~3)
            assert d < 0 and d % 4 == 0 and d >= -0x40000, 'the pool of numbers is out of reach'
            return ((d >> 2) & 0xFFFF) << 8 | r << 4 | 1
        self.i24('l32r a%d, %s        # %s' % (r, name, text), enc)

    def li(self, r, v):
        v = sext(v, 32)
        if fits(v, 12):
            self.i24('movi a%d, %d' % (r, v), (v & 0xFF) << 16 | 0xA << 12 | ((v >> 8) & 15) << 8 | r << 4 | 2)
        else:
            self.literal(r, v & 0xFFFFFFFF, '0x%x' % (v & 0xFFFFFFFF))

    def la(self, r, label):
        self.literal(r, label, label)

    def near(self, b, off, step):
        """a register and a small distance that reach the place b + off"""
        if 0 <= off <= 255 * step and off % step == 0:
            return b, off
        self.addi(self.T3, b, off)
        return self.T3, 0

    def ld(self, r, b, off):
        b, off = self.near(b, off, 4)
        self.i24('l32i a%d, a%d, %d' % (r, b, off), (off >> 2) << 16 | 2 << 12 | b << 8 | r << 4 | 2)

    def st(self, r, b, off):
        b, off = self.near(b, off, 4)
        self.i24('s32i a%d, a%d, %d' % (r, b, off), (off >> 2) << 16 | 6 << 12 | b << 8 | r << 4 | 2)

    def ld8(self, r, b):
        self.i24('l8ui a%d, a%d, 0' % (r, b), b << 8 | r << 4 | 2)

    def st8(self, r, b):
        self.i24('s8i a%d, a%d, 0' % (r, b), 4 << 12 | b << 8 | r << 4 | 2)

    def mv(self, d, s):
        self.rrr('mov a%d, a%d' % (d, s), 2, 0, d, s, s)

    def addi(self, d, s, imm):
        if fits(imm, 8):
            self.i24('addi a%d, a%d, %d' % (d, s, imm), (imm & 0xFF) << 16 | 0xC << 12 | s << 8 | d << 4 | 2)
        else:
            self.li(self.T3, imm)
            self.rrr('add a%d, a%d, a%d' % (d, s, self.T3), 8, 0, d, s, self.T3)

    def set_if(self, text, value):
        A, T2 = self.A, self.T2
        self.li(T2, 1)
        self.i24(text + ', . + 6', value)
        self.li(T2, 0)
        self.mv(A, T2)

    def binop(self, op):
        A, B = self.A, self.B
        if op in RRR:
            self.rrr('%s a%d, a%d, a%d' % (NAME.get(op, op), A, B, A), RRR[op][0], RRR[op][1], A, B, A)
        elif op == 'shl':
            self.rrr('ssl a%d' % A, 4, 0, 1, A, 0)
            self.rrr('sll a%d, a%d' % (A, B), 10, 1, A, B, 0)
        elif op == 'shr':
            self.rrr('ssr a%d' % A, 4, 0, 0, A, 0)
            self.rrr('sra a%d, a%d' % (A, B), 11, 1, A, 0, B)
        else:
            s, t = (A, B) if op in ('gt', 'le') else (B, A)
            kind = {'gt': 'lt', 'le': 'ge'}.get(op, op)
            self.set_if('b%s a%d, a%d' % (kind, s, t), 2 << 16 | BR[kind] << 12 | s << 8 | t << 4 | 7)

    def unop(self, op):
        A, T2 = self.A, self.T2
        if op == 'neg':
            self.rrr('neg a%d, a%d' % (A, A), 6, 0, A, 0, A)
        elif op == 'inv':
            self.li(T2, -1)
            self.rrr('xor a%d, a%d, a%d' % (A, A, T2), 3, 0, A, A, T2)
        else:
            self.set_if('beqz a%d' % A, 2 << 12 | A << 8 | 0x16)

    def b(self, label):
        def enc(labels, pc):
            d = labels[label] - (pc + 4)
            assert fits(d, 18), 'a jump too far'
            return (d & 0x3FFFF) << 6 | 6
        self.i24('j ' + label, enc)

    def bz(self, label):
        self.i24('bnez a%d, . + 6' % self.A, 2 << 12 | self.A << 8 | 0x56)
        self.b(label)

    def bnz(self, label):
        self.i24('beqz a%d, . + 6' % self.A, 2 << 12 | self.A << 8 | 0x16)
        self.b(label)

    def bl(self, label):
        def enc(labels, pc):
            d = labels[label] - ((pc & ~3) + 4)
            assert d % 4 == 0 and fits(d >> 2, 18), 'a call that cannot be made'
            return ((d >> 2) & 0x3FFFF) << 6 | 5
        self.i24('call0 ' + label, enc)

    def blr(self):
        self.i24('callx0 a%d' % self.A, self.A << 8 | 0xC0)

    def lr_get(self, r):
        self.mv(r, 0)

    def lr_set(self, r):
        self.mv(0, r)

    def ret(self):
        self.i24('ret', 0x80)

    def stop(self):
        self.b('halted')

    def start(self):
        self.pool = {}
        self.b('after_pool')
        self.asm.align(4)
        self.pool_at = len(self.asm.items)
        self.asm.label('after_pool')

    def start_object(self):             # an object has its pool of numbers too
        self.start()

    def before_func(self):
        self.asm.align(4)               # call0 reaches places that divide by four only

    def finish(self):
        items = []
        for key, name in self.pool.items():
            items.append(('label', name))
            if isinstance(key, int):
                items.append(('ins', 4, struct.pack('<I', key), '.word 0x%x' % key))
            else:
                items.append(('ins', 4, (lambda k: lambda labels, pc: struct.pack('<I', labels[k]))(key), '.word ' + key))
        self.asm.items[self.pool_at:self.pool_at] = items

    def build(self, p, title):
        load = 0xD0100000
        data = self.gen(p, load)
        a = self.asm
        # the processor begins at 0xFE000000, in the board's ROM: there, a jump to the image
        #   j 1f ; a word: where the image begins ; 1: l32r a0, that word ; jx a0
        reset = bytes([0x06, 0x01, 0x00, 0x00]) + struct.pack('<I', load) + bytes([0x01, 0xFF, 0xFF, 0xA0, 0x00, 0x00])
        return {'image': base.elf(94, 32, False, load, load, data, a.bss_end - load, 0, [(0xFE000000, reset)]),
                'texts': {'seed.s': a.text(title)}}
