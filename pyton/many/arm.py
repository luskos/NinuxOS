# arm.py - the back of py2asm for many machines for ARM's older instructions (A32, ARMv5: ARM9).
#
# The machine: QEMU -M versatilepb (an ARM926EJ-S - the processor of the phones, players and cameras
# of the 2000s; Thumb-2, which thumb.py writes, came only with ARMv7). Memory from 0, a PL011 serial
# port at 0x101F1000. Every instruction is one word of 32 bits and begins with a condition; a number
# that does not fit an instruction lies in the code right after it and is jumped over. ARM9 has no
# instruction that divides: division is the routine of base.SOFT_DIV, written in low PyTon.
#   A = r0   B = r1   T = r2, r3   SP = r13   FP = r11   the way back = r14

from . import base

OPS = {'add': (0x00800000, 'add'), 'sub': (0x00400000, 'sub'), 'and': (0x00000000, 'and'), 'or': (0x01800000, 'orr'),
       'xor': (0x00200000, 'eor')}
COND = {'eq': 0x0, 'ne': 0x1, 'ge': 0xA, 'lt': 0xB, 'gt': 0xC, 'le': 0xD}


def turned(v):
    """a number as eight bits turned right by an even count, the way an instruction carries one; or None"""
    v &= 0xFFFFFFFF
    for r in range(16):
        x = ((v << 2 * r) | (v >> (32 - 2 * r))) & 0xFFFFFFFF if r else v
        if x < 256:
            return r << 8 | x
    return None


class Arm(base.Back):
    A, B, T, T2, SP, FP = 0, 1, 2, 3, 13, 11
    w = 4
    name = 'ARM 32-bit (ARM926, the older A32 instructions)'
    folder = 'arm9'
    prelude = base.PL011 % {'uart': '0x101F1000'} + base.SOFT_DIV

    def qemu(self, image):
        return ['qemu-system-arm', '-M', 'versatilepb', '-kernel', image, '-m', '64M']

    def word(self, text, value):
        self.asm.word(text, 0xE0000000 | value)

    def li(self, r, v):
        v &= 0xFFFFFFFF
        if turned(v) is not None:
            self.word('mov r%d, #0x%x' % (r, v), 0x03A00000 | r << 12 | turned(v))
        elif turned(~v) is not None:
            self.word('mvn r%d, #0x%x' % (r, ~v & 0xFFFFFFFF), 0x03E00000 | r << 12 | turned(~v))
        else:
            self.word('ldr r%d, [pc]' % r, 0x059F0000 | r << 12)
            self.word('b . + 8', 0x0A000000)
            self.asm.word('.word 0x%x' % v, v)

    def la(self, r, label):
        self.word('ldr r%d, [pc]' % r, 0x059F0000 | r << 12)
        self.word('b . + 8', 0x0A000000)
        self.asm.word('.word ' + label, lambda labels, pc: labels[label])

    def ld(self, r, b, off):
        self.word('ldr r%d, [r%d, #%d]' % (r, b, off), (0x05900000 if off >= 0 else 0x05100000) | b << 16 | r << 12 | abs(off))

    def st(self, r, b, off):
        self.word('str r%d, [r%d, #%d]' % (r, b, off), (0x05800000 if off >= 0 else 0x05000000) | b << 16 | r << 12 | abs(off))

    def ld8(self, r, b):
        self.word('ldrb r%d, [r%d]' % (r, b), 0x05D00000 | b << 16 | r << 12)

    def st8(self, r, b):
        self.word('strb r%d, [r%d]' % (r, b), 0x05C00000 | b << 16 | r << 12)

    def mv(self, d, s):
        self.word('mov r%d, r%d' % (d, s), 0x01A00000 | d << 12 | s)

    def addi(self, d, s, imm):
        if turned(abs(imm)) is not None:
            self.word('%s r%d, r%d, #%d' % ('add' if imm >= 0 else 'sub', d, s, abs(imm)),
                      (0x02800000 if imm >= 0 else 0x02400000) | s << 16 | d << 12 | turned(abs(imm)))
        else:
            self.li(self.T2, imm)
            self.word('add r%d, r%d, r%d' % (d, s, self.T2), 0x00800000 | s << 16 | d << 12 | self.T2)

    def set_if(self, cond, name):
        A = self.A
        self.word('mov r%d, #0' % A, 0x03A00000 | A << 12)
        self.asm.word('mov%s r%d, #1' % (name, A), cond << 28 | 0x03A00001 | A << 12)

    def binop(self, op):
        A, B = self.A, self.B
        if op in OPS:
            self.word('%s r%d, r%d, r%d' % (OPS[op][1], A, B, A), OPS[op][0] | B << 16 | A << 12 | A)
        elif op == 'mul':
            self.word('mul r%d, r%d, r%d' % (A, B, A), 0x00000090 | A << 16 | A << 8 | B)
        elif op in ('shl', 'shr'):
            self.word('mov r%d, r%d, %s r%d' % (A, B, 'lsl' if op == 'shl' else 'asr', A),
                      0x01A00010 | (0x40 if op == 'shr' else 0) | A << 12 | A << 8 | B)
        elif op in ('div', 'mod'):
            self.soft(op)
        else:
            self.word('cmp r%d, r%d' % (B, A), 0x01500000 | B << 16 | A)
            self.set_if(COND[op], op)

    def unop(self, op):
        A = self.A
        if op == 'neg':
            self.word('rsb r%d, r%d, #0' % (A, A), 0x02600000 | A << 16 | A << 12)
        elif op == 'inv':
            self.word('mvn r%d, r%d' % (A, A), 0x01E00000 | A << 12 | A)
        else:
            self.word('cmp r%d, #0' % A, 0x03500000 | A << 16)
            self.set_if(0, 'eq')

    def jump(self, text, op, label):
        self.asm.word('%s %s' % (text, label), lambda labels, pc: op | ((labels[label] - pc - 8) >> 2) & 0xFFFFFF)

    def b(self, label):
        self.jump('b', 0xEA000000, label)

    def bl(self, label):
        self.jump('bl', 0xEB000000, label)

    def bz(self, label):
        self.word('cmp r%d, #0' % self.A, 0x03500000 | self.A << 16)
        self.jump('beq', 0x0A000000, label)

    def bnz(self, label):
        self.word('cmp r%d, #0' % self.A, 0x03500000 | self.A << 16)
        self.jump('bne', 0x1A000000, label)

    def blr(self):
        self.word('blx r%d' % self.A, 0x012FFF30 | self.A)

    def lr_get(self, r):
        self.mv(r, 14)

    def lr_set(self, r):
        self.mv(14, r)

    def ret(self):
        self.word('bx lr', 0x012FFF1E)

    def stop(self):
        self.b('halted')

    def build(self, p, title):
        load = 0x10000
        data = self.gen(p, load)
        a = self.asm
        return {'image': base.elf(40, 32, False, load, load, data, a.bss_end - load, 0x05000000),
                'texts': {'seed.s': a.text(title, ['        .arm'])}}


LINUX_PRELUDE = '''
KEY = bytes(4)


def __putc(c):
    poke8(KEY, c)
    sys(4, 1, KEY, 1)
    return 0


def __getc():
    if sys(3, 0, KEY, 1) != 1:
        return 0 - 1
    return peek8(KEY)
'''


class ArmLinux(Arm):
    """v3.2.27 (T125, the carry): the same A32 code, but a program of Linux on ARM - the kernel of an Android telephone
    (the Xperia PLAY: Linux 2.6.32, ARMv7) runs it, and NinuxOS talks to that kernel by its calls (svc #0: the call's
    number in r7, its values in r0 .. r5, the answer in r0). A letter out is write(1, ...), in is read(0, ...); the end
    is exit. In the language: sys(N, a, b, c) and sys6(N, a, b, c, d, e, f) (mmap2 of the framebuffer wants six)."""
    name = 'ARM 32-bit on Linux (a program of an Android telephone\'s kernel - the carry)'
    folder = 'armlinux'
    prelude = LINUX_PRELUDE + base.SOFT_DIV
    builtins = {'sys': 4, 'sys6': 7}
    image_name = 'ninux_arm'

    def build(self, p, title):
        load = 0x10000
        data = self.gen(p, load)
        a = self.asm
        return {'image': base.elf(40, 32, False, load, load, data, a.bss_end - load, 0x05000000, paged=True),
                'texts': {'seed.s': a.text(title, ['        .arm'])}}

    def qemu(self, image):
        return ['qemu-arm', image]      # (on a Linux host; on Windows: a Linux kernel in qemu-system-arm, see TODO T125)

    def sys(self, name, n):
        SP = self.SP
        self.ld(7, SP, 4 * (n - 1))     # the first value is the call's number - pushed first, so deepest
        for i in range(1, n):
            self.ld(i - 1, SP, 4 * (n - 1 - i))
        self.addi(SP, SP, 4 * n)
        self.word('svc #0', 0x0F000000)  # (word() adds the condition: always)

    def stop(self):
        self.li(0, 0)
        self.li(7, 1)                   # exit(0)
        self.word('svc #0', 0x0F000000)
