# thumb.py - the back of py2asm for many machines for ARM Cortex-M (Thumb-2, ARMv7-M).
#
# The machine: QEMU -M lm3s6965evb, a Cortex-M3 microcontroller: 256 KB of flash at 0, where the
# image lies and runs, 64 KB of memory at 0x20000000, a serial port at 0x4000C000. A Cortex-M
# starts by a table at the beginning of the flash: the first word is the stack, the second where
# to begin. Instructions are 16 or 32 bits; an address of code carries a 1 in its lowest bit.
#   A = r0   B = r1   T = r2, r3   SP = sp   FP = r7   the way back = lr

import struct

from . import base
from .base import fits

COND = {'eq': 0, 'ne': 1, 'ge': 10, 'lt': 11, 'gt': 12, 'le': 13}
W3 = {'add': ('add.w', 0xEB00), 'sub': ('sub.w', 0xEBA0), 'and': ('and.w', 0xEA00), 'or': ('orr.w', 0xEA40), 'xor': ('eor.w', 0xEA80)}


class Thumb(base.Back):
    A, B, T, T2, SP, FP = 0, 1, 2, 3, 13, 7
    w = 4
    name = 'ARM Cortex-M3'
    folder = 'cortex_m'
    image_name = 'seed.bin'
    stack_size = 0x4000
    room = 0x8000                       # of 64 KB of memory
    prelude = base.PL011 % {'uart': '0x4000C000'}

    def qemu(self, image):
        return ['qemu-system-arm', '-M', 'lm3s6965evb', '-kernel', image]

    def reg(self, r):
        return {13: 'sp', 14: 'lr'}.get(r, 'r%d' % r)

    def t16(self, text, hw):
        self.asm.ins(text, 2, struct.pack('<H', hw))

    def t32(self, text, hw1, hw2):
        self.asm.ins(text, 4, struct.pack('<HH', hw1, hw2))

    def wide_imm(self, text, code, r, v):
        v &= 0xFFFF
        self.t32(text, code | ((v >> 11) & 1) << 10 | (v >> 12), ((v >> 8) & 7) << 12 | r << 8 | (v & 0xFF))

    def li(self, r, v):
        v &= 0xFFFFFFFF
        self.wide_imm('movw %s, #0x%x' % (self.reg(r), v & 0xFFFF), 0xF240, r, v)
        if v >> 16:
            self.wide_imm('movt %s, #0x%x' % (self.reg(r), v >> 16), 0xF2C0, r, v >> 16)

    def la(self, r, label):
        if r == 13:
            self.la(self.T, label)
            self.mv(13, self.T)
            return
        odd = 1 if label.startswith('f_') else 0

        def part(code, shift):
            def enc(labels, pc):
                v = ((labels[label] | odd) >> shift) & 0xFFFF
                return struct.pack('<HH', code | ((v >> 11) & 1) << 10 | (v >> 12), ((v >> 8) & 7) << 12 | r << 8 | (v & 0xFF))
            return enc
        self.asm.ins('movw %s, #:lower16:%s' % (self.reg(r), label), 4, part(0xF240, 0))
        self.asm.ins('movt %s, #:upper16:%s' % (self.reg(r), label), 4, part(0xF2C0, 16))

    def mem(self, name, plus, minus, r, b, off):
        text = '%s %s, [%s, #%d]' % (name, self.reg(r), self.reg(b), off)
        if 0 <= off < 4096:
            self.t32(text, plus | b, r << 12 | off)
        else:
            assert -256 < off < 0, 'a slot too far from the foot of its function'
            self.t32(text, minus | b, r << 12 | 0xC00 | -off)

    def ld(self, r, b, off):
        self.mem('ldr', 0xF8D0, 0xF850, r, b, off)

    def st(self, r, b, off):
        self.mem('str', 0xF8C0, 0xF840, r, b, off)

    def ld8(self, r, b):
        self.t32('ldrb %s, [%s]' % (self.reg(r), self.reg(b)), 0xF890 | b, r << 12)

    def st8(self, r, b):
        self.t32('strb %s, [%s]' % (self.reg(r), self.reg(b)), 0xF880 | b, r << 12)

    def mv(self, d, s):
        self.t16('mov %s, %s' % (self.reg(d), self.reg(s)), 0x4600 | (d & 8) << 4 | s << 3 | (d & 7))

    def addi(self, d, s, imm):
        assert -4096 < imm < 4096
        name, code, v = ('addw', 0xF200, imm) if imm >= 0 else ('subw', 0xF2A0, -imm)
        self.t32('%s %s, %s, #%d' % (name, self.reg(d), self.reg(s), v), code | ((v >> 11) & 1) << 10 | s, ((v >> 8) & 7) << 12 | d << 8 | (v & 0xFF))

    def set_if(self, cond, name):
        A = self.A
        self.t32('mov.w r%d, #1' % A, 0xF04F, A << 8 | 1)
        self.t16('b%s . + 6' % name, 0xD000 | cond << 8 | 1)
        self.t32('mov.w r%d, #0' % A, 0xF04F, A << 8)

    def binop(self, op):
        A, B, T2 = self.A, self.B, self.T2
        if op in W3:
            self.t32('%s r%d, r%d, r%d' % (W3[op][0], A, B, A), W3[op][1] | B, A << 8 | A)
        elif op == 'mul':
            self.t32('mul r%d, r%d, r%d' % (A, B, A), 0xFB00 | B, 0xF000 | A << 8 | A)
        elif op == 'div':
            self.t32('sdiv r%d, r%d, r%d' % (A, B, A), 0xFB90 | B, 0xF0F0 | A << 8 | A)
        elif op == 'mod':
            self.t32('sdiv r%d, r%d, r%d' % (T2, B, A), 0xFB90 | B, 0xF0F0 | T2 << 8 | A)
            self.t32('mls r%d, r%d, r%d, r%d' % (A, T2, A, B), 0xFB00 | T2, B << 12 | A << 8 | 0x10 | A)
        elif op in ('shl', 'shr'):
            self.t32('%s r%d, r%d, r%d' % ('lsl.w' if op == 'shl' else 'asr.w', A, B, A), (0xFA00 if op == 'shl' else 0xFA40) | B, 0xF000 | A << 8 | A)
        else:
            self.t16('cmp r%d, r%d' % (B, A), 0x4280 | A << 3 | B)
            self.set_if(COND[op], op)

    def unop(self, op):
        A = self.A
        if op == 'neg':
            self.t32('rsb.w r%d, r%d, #0' % (A, A), 0xF1C0 | A, A << 8)
        elif op == 'inv':
            self.t32('mvn.w r%d, r%d' % (A, A), 0xEA6F, A << 8 | A)
        else:
            self.t16('cmp r%d, #0' % A, 0x2800 | A << 8)
            self.set_if(0, 'eq')

    def jump(self, text, low, label):
        def enc(labels, pc):
            d = labels[label] - (pc + 4)
            assert fits(d, 25), 'a jump too far'
            s = (d >> 24) & 1
            i1, i2 = (d >> 23) & 1, (d >> 22) & 1
            j1, j2 = (i1 ^ 1) ^ s, (i2 ^ 1) ^ s
            return struct.pack('<HH', 0xF000 | s << 10 | (d >> 12) & 0x3FF, low | j1 << 13 | j2 << 11 | (d >> 1) & 0x7FF)
        self.asm.ins(text + ' ' + label, 4, enc)

    def b(self, label):
        self.jump('b.w', 0x9000, label)

    def bl(self, label):
        self.jump('bl', 0xD000, label)

    def bz(self, label):
        self.t16('cmp r%d, #0' % self.A, 0x2800 | self.A << 8)
        self.t16('bne . + 6', 0xD100 | 1)
        self.b(label)

    def bnz(self, label):
        self.t16('cmp r%d, #0' % self.A, 0x2800 | self.A << 8)
        self.t16('beq . + 6', 0xD000 | 1)
        self.b(label)

    def blr(self):
        self.t16('blx r%d' % self.A, 0x4780 | self.A << 3)

    def lr_get(self, r):
        self.mv(r, 14)

    def lr_set(self, r):
        self.mv(14, r)

    def ret(self):
        self.t16('bx lr', 0x4770)

    def stop(self):
        self.b('halted')

    def code_address(self, a):
        return a | 1

    def build(self, p, title):
        data = self.gen(p, 0x40, 0x20000000)
        lab = self.asm.labels
        table = struct.pack('<II', lab['boot_stack_top'], lab['boot'] | 1) + struct.pack('<I', lab['halted'] | 1) * 14
        head = ['        .syntax unified', '        .thumb', '        .word boot_stack_top, boot + 1    @ the table a Cortex-M starts by',
                '        .rept 14', '        .word halted + 1', '        .endr']
        return {'image': table + data, 'texts': {'seed.s': self.asm.text(title, head)}}


class ArmA(Thumb):
    """ARM of 32 bits as in phones and boards before ARM64 (ARMv7-A, here a Cortex-A15 on QEMU's virt): the
    same Thumb-2 instructions - such a processor runs them as well as its older A32 ones - but the machine
    is another: memory at 0x40000000, the image an ELF entered in Thumb state, a PL011 port at 0x09000000."""
    name = 'ARM 32-bit (Cortex-A15, Thumb-2)'
    folder = 'arm32'
    image_name = 'seed.elf'
    stack_size = 0x10000
    room = 0x40000
    prelude = base.PL011 % {'uart': '0x09000000'}

    def qemu(self, image):
        return ['qemu-system-arm', '-M', 'virt', '-cpu', 'cortex-a15', '-kernel', image, '-m', '64M']

    def build(self, p, title):
        load = 0x40100000
        data = self.gen(p, load)
        a = self.asm
        return {'image': base.elf(40, 32, False, load | 1, load, data, a.bss_end - load, 0x05000000),
                'texts': {'seed.s': a.text(title, ['        .syntax unified', '        .thumb'])}}

