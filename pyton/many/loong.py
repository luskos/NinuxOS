# loong.py - the back of py2asm for many machines for LoongArch (64-bit).
#
# The machine: QEMU -M virt; the image lies low in memory (0x200000) and is entered with
# addresses taken as they are; the console is the 16550 serial port at 0x1FE001E0.
#   A = $a0   B = $a1   T = $t0, $t1   SP = $sp   FP = $fp   the way back = $ra

from . import base
from .base import fits, sext

N = {'zero': 0, 'ra': 1, 'sp': 3, 'a0': 4, 'a1': 5, 't0': 12, 't1': 13, 'fp': 22}
OP3 = {'add': ('add.d', 0x00108000), 'sub': ('sub.d', 0x00118000), 'mul': ('mul.d', 0x001D8000), 'div': ('div.d', 0x00220000),
       'mod': ('mod.d', 0x00228000), 'and': ('and', 0x00148000), 'or': ('or', 0x00150000), 'xor': ('xor', 0x00158000),
       'shl': ('sll.d', 0x00188000), 'shr': ('sra.d', 0x00198000)}


class Loong(base.Back):
    A, B, T, T2, SP, FP = 'a0', 'a1', 't0', 't1', 'sp', 'fp'
    w = 8
    name = 'LoongArch64'
    folder = 'loongarch64'
    prelude = base.UART16550 % {'uart': '0x1FE001E0', 'step': 1}

    def qemu(self, image):
        return ['qemu-system-loongarch64', '-M', 'virt', '-kernel', image, '-m', '1G']

    def r3(self, text, code, rk, rj, rd):
        self.asm.word(text, code | N[rk] << 10 | N[rj] << 5 | N[rd])

    def i12(self, text, code, imm, rj, rd):
        self.asm.word(text, code | (imm & 0xFFF) << 10 | N[rj] << 5 | N[rd])

    def li(self, r, v):
        v = sext(v, 64)
        if fits(v, 12):
            self.i12('addi.d $%s, $zero, %d' % (r, v), 0x02C00000, v, 'zero', r)
            return
        if 0 <= v < 4096:
            self.i12('ori $%s, $zero, %d' % (r, v), 0x03800000, v, 'zero', r)
            return
        self.asm.word('lu12i.w $%s, 0x%x' % (r, (v >> 12) & 0xFFFFF), 0x14000000 | ((v >> 12) & 0xFFFFF) << 5 | N[r])
        if v & 0xFFF:
            self.i12('ori $%s, $%s, 0x%x' % (r, r, v & 0xFFF), 0x03800000, v, r, r)
        if not fits(v, 32):
            self.asm.word('lu32i.d $%s, 0x%x' % (r, (v >> 32) & 0xFFFFF), 0x16000000 | ((v >> 32) & 0xFFFFF) << 5 | N[r])
            self.i12('lu52i.d $%s, $%s, 0x%x' % (r, r, (v >> 52) & 0xFFF), 0x03000000, v >> 52, r, r)

    def la(self, r, label):
        def hi(labels, pc):
            d = labels[label] - pc
            return 0x1C000000 | (((d + 0x800) >> 12) & 0xFFFFF) << 5 | N[r]

        def lo(labels, pc):
            d = labels[label] - (pc - 4)
            return 0x02C00000 | (sext(d, 12) & 0xFFF) << 10 | N[r] << 5 | N[r]
        self.asm.word('la.pcrel $%s, %s' % (r, label), hi)
        self.asm.word('', lo)

    def ld(self, r, b, off):
        self.i12('ld.d $%s, $%s, %d' % (r, b, off), 0x28C00000, off, b, r)

    def st(self, r, b, off):
        self.i12('st.d $%s, $%s, %d' % (r, b, off), 0x29C00000, off, b, r)

    def ld8(self, r, b):
        self.i12('ld.bu $%s, $%s, 0' % (r, b), 0x2A000000, 0, b, r)

    def st8(self, r, b):
        self.i12('st.b $%s, $%s, 0' % (r, b), 0x29000000, 0, b, r)

    def mv(self, d, s):
        self.r3('move $%s, $%s' % (d, s), 0x00150000, 'zero', s, d)

    def addi(self, d, s, imm):
        if fits(imm, 12):
            self.i12('addi.d $%s, $%s, %d' % (d, s, imm), 0x02C00000, imm, s, d)
        else:
            self.li(self.T2, imm)
            self.r3('add.d $%s, $%s, $%s' % (d, s, self.T2), 0x00108000, self.T2, s, d)

    def binop(self, op):
        A, B = self.A, self.B
        if op in OP3:
            self.r3('%s $%s, $%s, $%s' % (OP3[op][0], A, B, A), OP3[op][1], A, B, A)
        elif op in ('lt', 'ge'):
            self.r3('slt $%s, $%s, $%s' % (A, B, A), 0x00120000, A, B, A)
        elif op in ('gt', 'le'):
            self.r3('slt $%s, $%s, $%s' % (A, A, B), 0x00120000, B, A, A)
        else:
            self.r3('xor $%s, $%s, $%s' % (A, B, A), 0x00158000, A, B, A)
            if op == 'eq':
                self.i12('sltui $%s, $%s, 1' % (A, A), 0x02400000, 1, A, A)
            else:
                self.r3('sltu $%s, $zero, $%s' % (A, A), 0x00128000, A, 'zero', A)
        if op in ('ge', 'le'):
            self.i12('xori $%s, $%s, 1' % (A, A), 0x03C00000, 1, A, A)

    def unop(self, op):
        A = self.A
        if op == 'neg':
            self.r3('sub.d $%s, $zero, $%s' % (A, A), 0x00118000, A, 'zero', A)
        elif op == 'inv':
            self.r3('nor $%s, $%s, $zero' % (A, A), 0x00140000, 'zero', A, A)
        else:
            self.i12('sltui $%s, $%s, 1' % (A, A), 0x02400000, 1, A, A)

    def jump(self, text, code, label):
        def enc(labels, pc):
            o = (labels[label] - pc) >> 2
            assert fits(o, 26), 'a jump too far'
            return code | (o & 0xFFFF) << 10 | (o >> 16) & 0x3FF
        self.asm.word(text + ' ' + label, enc)

    def test(self, text, code, label):
        def enc(labels, pc):
            o = (labels[label] - pc) >> 2
            assert fits(o, 21), 'a jump too far'
            return code | (o & 0xFFFF) << 10 | N[self.A] << 5 | (o >> 16) & 0x1F
        self.asm.word('%s $%s, %s' % (text, self.A, label), enc)

    def b(self, label):
        self.jump('b', 0x50000000, label)

    def bl(self, label):
        self.jump('bl', 0x54000000, label)

    def bz(self, label):
        self.test('beqz', 0x40000000, label)

    def bnz(self, label):
        self.test('bnez', 0x44000000, label)

    def blr(self):
        self.asm.word('jirl $ra, $%s, 0' % self.A, 0x4C000000 | N[self.A] << 5 | 1)

    def lr_get(self, r):
        self.mv(r, 'ra')

    def lr_set(self, r):
        self.mv('ra', r)

    def ret(self):
        self.asm.word('jr $ra', 0x4C000020)

    def stop(self):
        self.asm.word('idle 0', 0x06488000)
        self.b('halted')

    def build(self, p, title):
        load = 0x200000
        data = self.gen(p, load)
        a = self.asm
        return {'image': base.elf(258, 64, False, load, load, data, a.bss_end - load), 'texts': {'seed.s': a.text(title)}}
