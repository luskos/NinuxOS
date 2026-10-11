# m68k.py - the back of py2asm for many machines for Motorola 68000 (here a 68040; 32 bits, big-endian).
#
# The machine: QEMU -M virt of m68k: memory from 0, a console (Goldfish TTY) at 0xFF008000 whose
# registers are words: a letter written to the first goes out; to read, the device is told where
# to put the letters that wait. The 68000 is the processor of the first Macintosh, the Amiga, the
# Atari ST and the Palm. It keeps numbers in d0-d7 and addresses in a0-a7, and its instructions are
# one to five words of 16 bits. A call there leaves the way back on the stack; to keep the frame the
# other machines have, the way back is kept in a5 here instead (lea ..., a5; then the jump).
#   A = d0   B = d1   T = a0 (and a1, d2 for the moment)   SP = a7   FP = a6   the way back = a5

import struct

from . import base

D0, D1, D2 = ('d', 0), ('d', 1), ('d', 2)
A0, A1, A5, A6, A7 = ('a', 0), ('a', 1), ('a', 5), ('a', 6), ('a', 7)
SCC = {'eq': 7, 'ne': 6, 'lt': 0xD, 'ge': 0xC, 'gt': 0xE, 'le': 0xF}

PRELUDE = '''
GF_KEY = bytes(8)


def __putc(c):
    poke(0xFF008000, c)
    return 0


def __getc():
    if peek(0xFF008004) == 0:
        return 0 - 1
    poke(0xFF008010, GF_KEY)
    poke(0xFF008014, 1)
    poke(0xFF008008, 3)
    return peek8(GF_KEY)
'''


def name(r):
    return '%%%s%d' % r


class M68k(base.Back):
    A, B, T, SP, FP = D0, D1, A0, A7, A6
    w = 4
    big = True
    name = 'Motorola 68040'
    folder = 'm68k'
    prelude = PRELUDE
    serial_pace = (16, 0.003)           # much sent at once to its console in QEMU is lost or stalls: a little at a time

    def qemu(self, image):
        return ['qemu-system-m68k', '-M', 'virt', '-kernel', image, '-m', '64M']

    def put(self, text, *words):
        """an instruction: words of 16 bits, and after them what else it carries, as bytes or as a function"""
        head = b''.join(struct.pack('>H', x) for x in words if isinstance(x, int))
        rest = [x for x in words if not isinstance(x, int)]
        if not rest:
            self.asm.ins(text, len(head), head)
        else:
            f = rest[0]
            self.asm.ins(text, len(head) + 4, lambda labels, pc: head + struct.pack('>I', f(labels, pc) & 0xFFFFFFFF))

    def move(self, size, src, dst, text):
        """move: a register, ('m', address register, distance) or ('i', number) -> a register or such a place"""
        def ea(o):
            if o[0] == 'd':
                return 0, o[1], []
            if o[0] == 'a':
                return 1, o[1], []
            if o[0] == 'm':
                return 5, o[1][1], [o[2] & 0xFFFF]
            return 7, 4, [(o[1] >> 16) & 0xFFFF, o[1] & 0xFFFF]
        sm, sr, sx = ea(src)
        dm, dr, dx = ea(dst)
        self.put(text, (0x2000 if size == 4 else 0x1000) | dr << 9 | dm << 6 | sm << 3 | sr, *(sx + dx))

    def li(self, r, v):
        v = base.sext(v, 32)
        if r[0] == 'd' and -128 <= v <= 127:
            self.put('moveq #%d, %s' % (v, name(r)), 0x7000 | r[1] << 9 | v & 0xFF)
        else:
            self.move(4, ('i', v & 0xFFFFFFFF), r, 'move.l #0x%x, %s' % (v & 0xFFFFFFFF, name(r)))

    def la(self, r, label):
        self.put('move.l #%s, %s' % (label, name(r)), 0x2000 | r[1] << 9 | (1 if r[0] == 'a' else 0) << 6 | 0x3C,
                 lambda labels, pc: labels[label])

    def at(self, b):
        """the register as one that can hold an address"""
        if b[0] == 'a':
            return b
        self.move(4, b, A1, 'movea.l %s, %%a1' % name(b))
        return A1

    def ld(self, r, b, off):
        b = self.at(b)
        self.move(4, ('m', b, off), r, 'move.l %d(%s), %s' % (off, name(b), name(r)))

    def st(self, r, b, off):
        b = self.at(b)
        self.move(4, r, ('m', b, off), 'move.l %s, %d(%s)' % (name(r), off, name(b)))

    def ld8(self, r, b):
        b = self.at(b)
        self.put('moveq #0, %s' % name(r), 0x7000 | r[1] << 9)
        self.move(1, ('m', b, 0), r, 'move.b 0(%s), %s' % (name(b), name(r)))

    def st8(self, r, b):
        b = self.at(b)
        self.move(1, r, ('m', b, 0), 'move.b %s, 0(%s)' % (name(r), name(b)))

    def mv(self, d, s):
        self.move(4, s, d, 'move.l %s, %s' % (name(s), name(d)))

    def addi(self, d, s, imm):
        assert d[0] == 'a' and s[0] == 'a' and base.fits(imm, 16)
        self.put('lea %d(%s), %s' % (imm, name(s), name(d)), 0x41E8 | d[1] << 9 | s[1], imm & 0xFFFF)

    def set_if(self, cond, text):
        self.put('s%s %%d0' % text, 0x50C0 | cond << 8)
        self.put('andi.l #1, %d0', 0x0280, 0, 1)

    def binop(self, op):
        if op == 'add':
            self.put('add.l %d1, %d0', 0xD081)
        elif op == 'and':
            self.put('and.l %d1, %d0', 0xC081)
        elif op == 'or':
            self.put('or.l %d1, %d0', 0x8081)
        elif op == 'xor':
            self.put('eor.l %d1, %d0', 0xB380)
        elif op == 'mul':
            self.put('muls.l %d1, %d0', 0x4C01, 0x0800)
        elif op in ('eq', 'ne', 'lt', 'le', 'gt', 'ge'):
            self.put('cmp.l %d0, %d1', 0xB280)
            self.set_if(SCC[op], op)
        else:
            if op == 'sub':
                self.put('sub.l %d0, %d1', 0x9280)
            elif op == 'div':
                self.put('divs.l %d0, %d1', 0x4C40, 0x1801)
            elif op == 'mod':
                self.put('divsl.l %d0, %d2:%d1', 0x4C40, 0x1802)
            elif op == 'shl':
                self.put('lsl.l %d0, %d1', 0xE1A9)
            else:
                self.put('asr.l %d0, %d1', 0xE0A1)
            self.mv(D0, D2 if op == 'mod' else D1)

    def unop(self, op):
        if op == 'neg':
            self.put('neg.l %d0', 0x4480)
        elif op == 'inv':
            self.put('not.l %d0', 0x4680)
        else:
            self.put('tst.l %d0', 0x4A80)
            self.set_if(7, 'eq')

    def jump(self, text, word, label):
        self.put('%s %s' % (text, label), word, lambda labels, pc: labels[label] - (pc + 2))

    def b(self, label):
        self.jump('bra.l', 0x60FF, label)

    def bz(self, label):
        self.put('tst.l %d0', 0x4A80)
        self.jump('beq.l', 0x67FF, label)

    def bnz(self, label):
        self.put('tst.l %d0', 0x4A80)
        self.jump('bne.l', 0x66FF, label)

    def bl(self, label):
        self.put('lea 8(%pc), %a5', 0x4BFA, 8)
        self.jump('bra.l', 0x60FF, label)

    def blr(self):
        self.move(4, D0, A1, 'movea.l %d0, %a1')
        self.put('lea 4(%pc), %a5', 0x4BFA, 4)
        self.put('jmp (%a1)', 0x4ED1)

    def lr_get(self, r):
        self.mv(r, A5)

    def lr_set(self, r):
        self.mv(A5, r)

    def ret(self):
        self.put('jmp (%a5)', 0x4ED5)

    def stop(self):
        self.b('halted')

    def build(self, p, title):
        load = 0x10000
        data = self.gen(p, load)
        a = self.asm
        return {'image': base.elf(4, 32, True, load, load, data, a.bss_end - load), 'texts': {'seed.s': a.text(title)}}
