# avr.py - the back of py2asm for many machines for AVR (8-bit: the ATmega2560 of an Arduino Mega).
#
# The machine: QEMU -M mega2560: 256 KB of flash where the program lies, 8 KB of memory
# (0x200 - 0x21FF), a serial port (USART0: its data at 0xC6, its state at 0xC0). The processor
# is of 8 bits, so a word of the language is two registers: 16 bits. The program and its data
# live in different memories, so the texts are copied from the flash into memory at the start.
# This back does not use the common walk of base.py - too little here is like the others.
#   A = r25:r24   B = r23:r22   the stack is the processor's own (a byte at a time)
#   Y (r29:r28) = the foot of a function's slots   Z (r31:r30) = the address being read or written
# A function's frame, from Y up: its slots, the caller's Y, the way back (3 bytes), what was
# pushed for it. All of it must lie within 63 bytes of Y - 28 slots and values together.

import struct

from . import base

RAM = 0x200
RAM_END = 0x21FF
OP2 = {'add': 0x0C00, 'adc': 0x1C00, 'sub': 0x1800, 'sbc': 0x0800, 'and': 0x2000, 'or': 0x2800, 'eor': 0x2400, 'cp': 0x1400,
       'cpc': 0x0400, 'mov': 0x2C00, 'mul': 0x9C00}
OP1 = {'com': 0x9400, 'neg': 0x9401, 'inc': 0x9403, 'asr': 0x9405, 'lsr': 0x9406, 'ror': 0x9407, 'dec': 0x940A,
       'push': 0x920F, 'pop': 0x900F}

PRELUDE = '''
def __putc(c):
    poke8(0xC1, 0x18)
    while peek8(0xC0) & 32 == 0:
        pass
    poke8(0xC6, c)
    return 0


def __getc():
    poke8(0xC1, 0x18)
    if peek8(0xC0) & 128 == 0:
        return 0 - 1
    return peek8(0xC6)
'''


class Avr:
    w = 2
    heap = 3500                         # of its 8 KB of memory, for the values of the full PyTon
    room = 2                            # no object can come later: the code of an AVR lies in flash, apart from its memory
    image_name = 'seed.bin'
    prelude = PRELUDE
    builtins = {}

    def __init__(self, chip='mega2560'):
        # the ATmega2560 has more than 128 KB of flash, so a call leaves three bytes of the way back; the 1280 two
        self.chip = chip
        self.back_bytes = 3 if chip == 'mega2560' else 2
        self.name = 'AVR (AT%s)' % chip
        self.folder = 'avr' if chip == 'mega2560' else 'avr_' + chip

    def qemu(self, image):
        return ['qemu-system-avr', '-M', 'mega' if self.chip == 'mega1280' else self.chip, '-bios', image]

    # ---- the instructions
    def w16(self, text, word):
        self.asm.ins(text, 2, struct.pack('<H', word))

    def two(self, name, d, r):
        self.w16('%s r%d, r%d' % (name, d, r), OP2[name] | (r & 16) << 5 | d << 4 | (r & 15))

    def one(self, name, d):
        self.w16('%s r%d' % (name, d), OP1[name] | d << 4)

    def ldi(self, d, k, text=None):
        k &= 255
        self.w16('ldi r%d, %s' % (d, text or k), 0xE000 | (k & 0xF0) << 4 | (d - 16) << 4 | (k & 15))

    def imm(self, name, code, d, k):
        k &= 255
        self.w16('%s r%d, %d' % (name, d, k), code | (k & 0xF0) << 4 | (d - 16) << 4 | (k & 15))

    def movw(self, d, r):
        self.w16('movw r%d, r%d' % (d, r), 0x0100 | (d // 2) << 4 | (r // 2))

    def ldd(self, d, q, z=False):
        self.w16('ldd r%d, %s+%d' % (d, 'Z' if z else 'Y', q), 0x8000 | (0 if z else 8) | (q & 32) << 8 | (q & 24) << 7 | d << 4 | (q & 7))

    def std(self, q, r, z=False):
        self.w16('std %s+%d, r%d' % ('Z' if z else 'Y', q, r), 0x8200 | (0 if z else 8) | (q & 32) << 8 | (q & 24) << 7 | r << 4 | (q & 7))

    def lds(self, d, k):
        self.asm.ins('lds r%d, 0x%x' % (d, k), 4, struct.pack('<HH', 0x9000 | d << 4, k))

    def sts(self, k, r):
        self.asm.ins('sts 0x%x, r%d' % (k, r), 4, struct.pack('<HH', 0x9200 | r << 4, k))

    def port_in(self, d, a):
        self.w16('in r%d, 0x%x' % (d, a), 0xB000 | (a & 0x30) << 5 | d << 4 | (a & 15))

    def port_out(self, a, r):
        self.w16('out 0x%x, r%d' % (a, r), 0xB800 | (a & 0x30) << 5 | r << 4 | (a & 15))

    def wide(self, name, code, d, k):
        self.w16('%s r%d, %d' % (name, d, k), code | (k & 0x30) << 2 | ((d - 24) // 2) << 4 | (k & 15))

    def far(self, name, code, label):
        def enc(labels, pc):
            k = labels[label] >> 1
            return struct.pack('<HH', code | ((k >> 17) & 31) << 4 | (k >> 16) & 1, k & 0xFFFF)
        self.asm.ins('%s %s' % (name, label), 4, enc)

    def skip(self, name, set_, bit, words):
        """a branch over the `words` words that follow, taken if the flag is (set_) or is not set"""
        self.w16('%s . + %d' % (name, 2 * words + 2), (0xF000 if set_ else 0xF400) | words << 3 | bit)

    def back(self, name, set_, bit, label):
        def enc(labels, pc):
            k = (labels[label] - (pc + 2)) >> 1
            assert -64 <= k < 64
            return struct.pack('<H', (0xF000 if set_ else 0xF400) | (k & 0x7F) << 3 | bit)
        self.asm.ins('%s %s' % (name, label), 2, enc)

    def code_address(self, label):
        """the address of a function into A: counted in instructions, as icall wants it"""
        for d, shift in ((24, 0), (25, 8)):
            def enc(labels, pc, d=d, shift=shift):
                k = ((labels[label] >> 1) >> shift) & 255
                return struct.pack('<H', 0xE000 | (k & 0xF0) << 4 | (d - 16) << 4 | (k & 15))
            self.asm.ins('ldi r%d, %s8(gs(%s))' % (d, 'lo' if shift == 0 else 'hi', label), 2, enc)

    def set_if(self, name, set_, bit):
        self.ldi(24, 1)
        self.ldi(25, 0)
        self.skip(name, set_, bit, 1)
        self.ldi(24, 0)

    def made_object(self, p, at, name, kind, meta, data):
        raise ValueError('an AVR runs code from its flash only: an object cannot be loaded into its memory')

    # ---- the program
    def gen(self, p):
        a = self.asm = base.Asm(0)
        where = {}
        at = RAM
        for lab, data in p.strings:
            where[lab] = at
            at += len(data)
        texts = at - RAM
        for lab, size in p.buffers:
            where[lab] = at
            at += size
        for lab, _ in p.globals:
            where[lab] = at
            at += 2
        if at + 1500 > RAM_END:
            raise ValueError('the texts and the memory of this program leave no room for a stack in 8 KB')
        self.far('jmp', 0x940C, 'boot')
        a.label('boot')
        self.ldi(28, RAM_END & 255)
        self.port_out(0x3D, 28)
        self.ldi(28, RAM_END >> 8)
        self.port_out(0x3E, 28)
        for d, shift in ((30, 0), (31, 8)):
            def enc(labels, pc, d=d, shift=shift):
                k = (labels['rodata'] >> shift) & 255
                assert labels['rodata'] + texts < 0x10000, 'the texts lie too far in the flash'
                return struct.pack('<H', 0xE000 | (k & 0xF0) << 4 | (d - 16) << 4 | (k & 15))
            a.ins('ldi r%d, %s8(rodata)' % (d, 'lo' if shift == 0 else 'hi'), 2, enc)
        self.ldi(26, RAM & 255)
        self.ldi(27, RAM >> 8)
        self.ldi(24, texts & 255)
        self.ldi(25, texts >> 8)
        a.label('copy')
        self.w16('lpm r0, Z+', 0x9005)
        self.w16('st X+, r0', 0x920D)
        self.wide('sbiw', 0x9700, 24, 1)
        self.back('brne', False, 1, 'copy')
        self.far('call', 0x940E, 'f___start')
        a.label('halted')
        self.far('jmp', 0x940C, 'halted')
        # what the processor has no instruction for
        a.label('rt_mul')                       # A = B * A
        self.two('mul', 22, 24)
        self.movw(18, 0)
        self.two('mul', 22, 25)
        self.two('add', 19, 0)
        self.two('mul', 23, 24)
        self.two('add', 19, 0)
        self.movw(24, 18)
        self.w16('ret', 0x9508)
        a.label('rt_div')                       # B / A: what comes out in B, what is left in X (r27:r26)
        self.two('eor', 26, 26)
        self.two('eor', 27, 27)
        self.ldi(18, 16)
        a.label('rt_div_bit')
        self.two('add', 22, 22)
        self.two('adc', 23, 23)
        self.two('adc', 26, 26)
        self.two('adc', 27, 27)
        self.two('cp', 26, 24)
        self.two('cpc', 27, 25)
        self.skip('brcs', True, 0, 3)
        self.two('sub', 26, 24)
        self.two('sbc', 27, 25)
        self.one('inc', 22)
        self.one('dec', 18)
        self.back('brne', False, 1, 'rt_div_bit')
        self.w16('ret', 0x9508)
        for name in ('rt_shl', 'rt_shr'):       # A = B shifted by A
            a.label(name)
            a.label(name + '_bit')
            self.two('and', 24, 24)
            self.skip('breq', True, 1, 4)
            if name == 'rt_shl':
                self.two('add', 22, 22)
                self.two('adc', 23, 23)
            else:
                self.one('asr', 23)
                self.one('ror', 22)
            self.one('dec', 24)
            self.back('brne', False, 1, name + '_bit')
            self.movw(24, 22)
            self.w16('ret', 0x9508)
        params = slots = 0

        def q(i):
            v = 2 * slots + 3 + self.back_bytes + 2 * (params - 1 - i) if i < params else 1 + 2 * (i - params)
            if v + 1 > 63:
                raise ValueError('a function with more slots and values than this back reaches (28)')
            return v
        for s in p.code:
            k = s[0]
            if k == 'func':
                params, slots = s[2], s[3]
                a.label('f_' + s[1])
                self.one('push', 28)
                self.one('push', 29)
                self.port_in(28, 0x3D)
                self.port_in(29, 0x3E)
                if slots:
                    if 2 * slots > 63:
                        raise ValueError('a function with more slots than this back reaches')
                    self.wide('sbiw', 0x9700, 28, 2 * slots)
                    self.port_out(0x3E, 29)
                    self.port_out(0x3D, 28)
            elif k == 'endfunc':
                pass
            elif k == 'const':
                self.ldi(24, s[1])
                self.ldi(25, s[1] >> 8)
            elif k in ('str', 'addr'):
                self.ldi(24, where[s[1]], 'lo8(%s)' % s[1])
                self.ldi(25, where[s[1]] >> 8, 'hi8(%s)' % s[1])
            elif k == 'faddr':
                self.code_address('f_' + s[1])
            elif k == 'lget':
                self.ldd(25, q(s[1]))
                self.ldd(24, q(s[1]) + 1)
            elif k == 'lset':
                self.std(q(s[1]), 25)
                self.std(q(s[1]) + 1, 24)
            elif k == 'gget':
                self.lds(24, where[s[1]])
                self.lds(25, where[s[1]] + 1)
            elif k == 'gset':
                self.sts(where[s[1]], 24)
                self.sts(where[s[1]] + 1, 25)
            elif k == 'push':
                self.one('push', 24)
                self.one('push', 25)
            elif k == 'bin':
                op = s[1]
                self.one('pop', 23)
                self.one('pop', 22)
                if op == 'add':
                    self.two('add', 24, 22)
                    self.two('adc', 25, 23)
                elif op == 'sub':
                    self.two('sub', 22, 24)
                    self.two('sbc', 23, 25)
                    self.movw(24, 22)
                elif op in ('and', 'or', 'xor'):
                    name = 'eor' if op == 'xor' else op
                    self.two(name, 24, 22)
                    self.two(name, 25, 23)
                elif op == 'mul':
                    self.far('call', 0x940E, 'rt_mul')
                elif op in ('div', 'mod'):
                    self.far('call', 0x940E, 'rt_div')
                    self.movw(24, 22 if op == 'div' else 26)
                elif op in ('shl', 'shr'):
                    self.far('call', 0x940E, 'rt_' + op)
                else:
                    if op in ('gt', 'le'):
                        self.two('cp', 24, 22)
                        self.two('cpc', 25, 23)
                    else:
                        self.two('cp', 22, 24)
                        self.two('cpc', 23, 25)
                    name, set_, bit = {'eq': ('breq', True, 1), 'ne': ('brne', False, 1), 'lt': ('brlt', True, 4),
                                       'gt': ('brlt', True, 4), 'ge': ('brge', False, 4), 'le': ('brge', False, 4)}[op]
                    self.set_if(name, set_, bit)
            elif k == 'un':
                if s[1] == 'neg':
                    self.one('com', 25)
                    self.one('neg', 24)
                    self.imm('sbci', 0x4000, 25, 255)
                elif s[1] == 'inv':
                    self.one('com', 24)
                    self.one('com', 25)
                else:
                    self.two('or', 24, 25)
                    self.set_if('breq', True, 1)
            elif k == 'peek8':
                self.movw(30, 24)
                self.ldd(24, 0, True)
                self.ldi(25, 0)
            elif k == 'peek':
                self.movw(30, 24)
                self.ldd(24, 0, True)
                self.ldd(25, 1, True)
            elif k in ('poke8', 'poke'):
                self.one('pop', 31)
                self.one('pop', 30)
                self.std(0, 24, True)
                if k == 'poke':
                    self.std(1, 25, True)
            elif k == 'jmp':
                self.far('jmp', 0x940C, s[1])
            elif k in ('jz', 'jnz'):
                self.two('mov', 18, 24)
                self.two('or', 18, 25)
                if k == 'jz':
                    self.skip('brne', False, 1, 2)
                else:
                    self.skip('breq', True, 1, 2)
                self.far('jmp', 0x940C, s[1])
            elif k == 'label':
                a.label(s[1])
            elif k in ('call', 'icall'):
                if k == 'call':
                    self.far('call', 0x940E, 'f_' + s[1])
                    n = s[2]
                else:
                    self.movw(30, 24)
                    self.w16('icall', 0x9509)
                    n = s[1]
                for _ in range(2 * n):
                    self.one('pop', 0)
            elif k == 'ret':
                if slots:
                    self.wide('adiw', 0x9600, 28, 2 * slots)
                    self.port_out(0x3E, 29)
                    self.port_out(0x3D, 28)
                self.one('pop', 29)
                self.one('pop', 28)
                self.w16('ret', 0x9508)
            elif k == 'putc':
                self.one('push', 24)
                self.one('push', 25)
                self.far('call', 0x940E, 'f___putc')
                self.one('pop', 0)
                self.one('pop', 0)
            elif k == 'getc':
                self.far('call', 0x940E, 'f___getc')
            elif k == 'halt':
                self.far('jmp', 0x940C, 'halted')
            else:
                raise ValueError(k)
        a.label('rodata')
        for lab, data in p.strings:
            a.label(lab + '_in_flash')
            a.data(base.ascii_text(data), data)
        return a.link()

    def build(self, p, title):
        data = self.gen(p)
        return {'image': data, 'texts': {'seed.s': self.asm.text(title)}}
