# arm64.py - the back of py2asm for many machines for ARM64 (AArch64).
#
# The machine: QEMU -M virt with a Cortex-A57; the image is put in its memory (which begins at
# 0x40000000) and entered at EL1; the console is the PL011 serial port at 0x09000000.
#   A = x0   B = x1   T = x9, x10   SP = x28 (not the processor's sp: that one must stay a
#   multiple of 16, and a stack of single words does not)   FP = x29   the way back = x30

from . import base
from .base import fits

COND = {'eq': 0, 'ne': 1, 'ge': 10, 'lt': 11, 'gt': 12, 'le': 13}


class Arm64(base.Back):
    A, B, T, T2, SP, FP = 0, 1, 9, 10, 28, 29
    w = 8
    name = 'ARM64'
    folder = 'arm64'
    prelude = base.PL011 % {'uart': '0x09000000'}

    def qemu(self, image):
        return ['qemu-system-aarch64', '-M', 'virt', '-cpu', 'cortex-a57', '-kernel', image, '-m', '64M']

    def li(self, r, v):
        v &= (1 << 64) - 1
        if v >= (1 << 64) - 65536:
            self.asm.word('mov x%d, #%d' % (r, v - (1 << 64)), 0x92800000 | (~v & 0xFFFF) << 5 | r)
            return
        first = True
        for hw in range(4):
            part = (v >> (16 * hw)) & 0xFFFF
            if part or (v == 0 and hw == 0):
                if first:
                    self.asm.word('movz x%d, #0x%x, lsl #%d' % (r, part, 16 * hw), 0xD2800000 | hw << 21 | part << 5 | r)
                    first = False
                else:
                    self.asm.word('movk x%d, #0x%x, lsl #%d' % (r, part, 16 * hw), 0xF2800000 | hw << 21 | part << 5 | r)

    def la(self, r, label):
        def enc(labels, pc):
            d = labels[label] - pc
            assert fits(d, 21), 'a place too far'
            return 0x10000000 | (d & 3) << 29 | ((d >> 2) & 0x7FFFF) << 5 | r
        self.asm.word('adr x%d, %s' % (r, label), enc)

    def mem(self, name, scaled, unscaled, r, b, off):
        if off >= 0 and off % 8 == 0 and off < 32760:
            self.asm.word('%s x%d, [x%d, #%d]' % (name, r, b, off), scaled | (off // 8) << 10 | b << 5 | r)
        elif -256 <= off < 256:
            self.asm.word('%su%s x%d, [x%d, #%d]' % (name[:-1], name[-1], r, b, off), unscaled | (off & 0x1FF) << 12 | b << 5 | r)
        else:
            self.li(self.T2, off)
            self.asm.word('add x%d, x%d, x%d' % (self.T2, b, self.T2), 0x8B000000 | self.T2 << 16 | b << 5 | self.T2)
            self.asm.word('%s x%d, [x%d]' % (name, r, self.T2), scaled | self.T2 << 5 | r)

    def ld(self, r, b, off):
        self.mem('ldr', 0xF9400000, 0xF8400000, r, b, off)

    def st(self, r, b, off):
        self.mem('str', 0xF9000000, 0xF8000000, r, b, off)

    def ld8(self, r, b):
        self.asm.word('ldrb w%d, [x%d]' % (r, b), 0x39400000 | b << 5 | r)

    def st8(self, r, b):
        self.asm.word('strb w%d, [x%d]' % (r, b), 0x39000000 | b << 5 | r)

    def mv(self, d, s):
        self.asm.word('mov x%d, x%d' % (d, s), 0xAA0003E0 | s << 16 | d)

    def addi(self, d, s, imm):
        if 0 <= imm < 4096:
            self.asm.word('add x%d, x%d, #%d' % (d, s, imm), 0x91000000 | imm << 10 | s << 5 | d)
        elif -4096 < imm < 0:
            self.asm.word('sub x%d, x%d, #%d' % (d, s, -imm), 0xD1000000 | (-imm) << 10 | s << 5 | d)
        else:
            self.li(self.T2, imm)
            self.asm.word('add x%d, x%d, x%d' % (d, s, self.T2), 0x8B000000 | self.T2 << 16 | s << 5 | d)

    def binop(self, op):
        A, B, T2 = self.A, self.B, self.T2
        plain = {'add': ('add', 0x8B000000), 'sub': ('sub', 0xCB000000), 'and': ('and', 0x8A000000), 'or': ('orr', 0xAA000000),
                 'xor': ('eor', 0xCA000000), 'mul': ('mul', 0x9B007C00), 'div': ('sdiv', 0x9AC00C00),
                 'shl': ('lsl', 0x9AC02000), 'shr': ('asr', 0x9AC02800)}
        if op in plain:
            name, code = plain[op]
            self.asm.word('%s x%d, x%d, x%d' % (name, A, B, A), code | A << 16 | B << 5 | A)
        elif op == 'mod':
            self.asm.word('sdiv x%d, x%d, x%d' % (T2, B, A), 0x9AC00C00 | A << 16 | B << 5 | T2)
            self.asm.word('msub x%d, x%d, x%d, x%d' % (A, T2, A, B), 0x9B008000 | A << 16 | B << 10 | T2 << 5 | A)
        else:
            self.asm.word('cmp x%d, x%d' % (B, A), 0xEB00001F | A << 16 | B << 5)
            self.asm.word('cset x%d, %s' % (A, op), 0x9A9F07E0 | (COND[op] ^ 1) << 12 | A)

    def unop(self, op):
        A = self.A
        if op == 'neg':
            self.asm.word('neg x%d, x%d' % (A, A), 0xCB0003E0 | A << 16 | A)
        elif op == 'inv':
            self.asm.word('mvn x%d, x%d' % (A, A), 0xAA2003E0 | A << 16 | A)
        else:
            self.asm.word('cmp x%d, #0' % A, 0xF100001F | A << 5)
            self.asm.word('cset x%d, eq' % A, 0x9A9F07E0 | 1 << 12 | A)

    def jump(self, text, code, label):
        def enc(labels, pc):
            d = labels[label] - pc
            assert fits(d, 28), 'a jump too far'
            return code | ((d >> 2) & 0x3FFFFFF)
        self.asm.word(text + ' ' + label, enc)

    def test(self, text, code, label):
        def enc(labels, pc):
            d = labels[label] - pc
            assert fits(d, 21), 'a jump too far'
            return code | ((d >> 2) & 0x7FFFF) << 5 | self.A
        self.asm.word('%s x%d, %s' % (text, self.A, label), enc)

    def b(self, label):
        self.jump('b', 0x14000000, label)

    def bl(self, label):
        self.jump('bl', 0x94000000, label)

    def bz(self, label):
        self.test('cbz', 0xB4000000, label)

    def bnz(self, label):
        self.test('cbnz', 0xB5000000, label)

    def blr(self):
        self.asm.word('blr x%d' % self.A, 0xD63F0000 | self.A << 5)

    def lr_get(self, r):
        self.mv(r, 30)

    def lr_set(self, r):
        self.mv(30, r)

    def ret(self):
        self.asm.word('ret', 0xD65F03C0)

    def stop(self):
        self.asm.word('wfi', 0xD503207F)
        self.b('halted')

    def build(self, p, title):
        load = 0x40100000
        data = self.gen(p, load)
        a = self.asm
        return {'image': base.elf(183, 64, False, load, load, data, a.bss_end - load), 'texts': {'seed.s': a.text(title)}}
