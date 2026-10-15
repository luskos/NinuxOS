# base.py - what the backs of py2asm for many machines share.
#
# No assembler for any processor but x86 is on the machine this was written on, so each back
# writes the bytes of its instructions itself: for every instruction it uses, a few lines that
# pack its fields, and beside the bytes the same instruction as text in the syntax of GNU as.
#   Asm    instructions and data gathered, names of places resolved, bytes and text written out
#   elf    the image as an ELF file, the form QEMU's -kernel takes for most machines
#   Back   the thirty steps of front.py turned into calls of some twenty small things a
#          processor must be able to do (load a number, load and store a word, add, compare,
#          jump, call ...). A back says how its processor does each; that is all it says.
#
# The machine as the steps see it, on every processor: A the value at hand, B the second, T a
# register for the moment, SP the stack of words (growing down), FP the foot of a function's
# slots. A call leaves the address to come back to where the processor does; a function keeps
# it in its frame:   [FP] = the caller's FP   [FP + W] = where to come back   above: what was
# pushed for it (the last pushed lowest); below FP: its own slots.
#
# The console: a back names a prelude, low PyTon compiled before the program, that gives
# __putc(c) and __getc() for its machine - a serial port is two addresses, so that is PyTon too.

import struct


class Asm:
    def __init__(self, base, big=False):
        self.base, self.big = base, big
        self.items = []                 # ('label', n) | ('ins', size, bytes or f(labels, pc), text) | ('align', n)
        self.bss = []                   # (label, size)
        self.labels = {}

    def label(self, name):
        self.items.append(('label', name))

    def ins(self, text, size, enc):
        self.items.append(('ins', size, enc, text))

    def word(self, text, value):
        """one 32-bit instruction: a number, or a function of (the places, where this one lies)"""
        self.items.append(('ins', 4, value, text))

    def data(self, text, data):
        self.items.append(('ins', len(data), bytes(data), text))

    def align(self, n):
        self.items.append(('align', n))

    def link(self, bss_base=None, bss_align=16):
        pc = self.base
        for it in self.items:
            if it[0] == 'label':
                self.labels[it[1]] = pc
            elif it[0] == 'align':
                pc = (pc + it[1] - 1) & ~(it[1] - 1)
            else:
                pc += it[1]
        self.end = pc
        at = ((pc + bss_align - 1) & ~(bss_align - 1)) if bss_base is None else bss_base
        self.bss_start = at
        for name, size in self.bss:
            self.labels[name] = at
            at += size
        self.bss_end = at
        self.labels['bss_end'] = at
        out = bytearray()
        pc = self.base
        for it in self.items:
            if it[0] == 'align':
                new = (pc + it[1] - 1) & ~(it[1] - 1)
                out += bytes(new - pc)
                pc = new
            elif it[0] == 'ins':
                enc = it[2]
                if callable(enc):
                    enc = enc(self.labels, pc)
                if isinstance(enc, int):
                    enc = struct.pack('>I' if self.big else '<I', enc & 0xFFFFFFFF)
                assert len(enc) == it[1], (it[3], len(enc), it[1])
                out += enc
                pc += it[1]
        return bytes(out)

    def text(self, title, head=()):
        say = ['# ' + title, '# written by py2asm for many machines (pyton/py2many.py), in the syntax of GNU as.',
               '# The bytes of the image were packed by the same back that wrote this text.', ''] + list(head) + ['        .text']
        for it in self.items:
            if it[0] == 'label':
                say.append(it[1] + ':')
            elif it[0] == 'align':
                say.append('        .balign %d' % it[1])
            else:
                say.append('        ' + it[3])
        say += ['', '        .bss']
        for name, size in self.bss:
            say.append('%s: .skip %d' % (name, size))
        return '\n'.join(say) + '\n'


def ascii_text(data):
    """bytes as a line of GNU as: .ascii for what can be read, .byte for the rest"""
    parts = []
    run = ''
    for ch in data:
        if 32 <= ch < 127 and ch not in (34, 92):
            run += chr(ch)
        else:
            if run:
                parts.append('.ascii "%s"' % run)
                run = ''
            parts.append('.byte %d' % ch)
    if run:
        parts.append('.ascii "%s"' % run)
    return '; '.join(parts)


def elf(machine, bits, big, entry, addr, data, memsz, flags=0, more=(), paged=False):
    """an ELF file: `data` lies at `addr`, and memory up to addr + memsz is the program's;
    more: other pieces, each (where it lies, its bytes); paged: each piece lies in the file at the same place in its
    page as in memory - Linux maps a program's file by pages and refuses it otherwise"""
    e = '>' if big else '<'
    ident = bytes([0x7F, 0x45, 0x4C, 0x46, 2 if bits == 64 else 1, 2 if big else 1, 1, 0]) + bytes(8)
    pieces = [(addr, data, memsz)] + [(a, d, len(d)) for a, d in more]
    n = len(pieces)
    if bits == 64:
        off = 64 + 56 * n
        head = struct.pack(e + 'HHIQQQIHHHHHH', 2, machine, 1, entry, 64, 0, flags, 64, 56, n, 0, 0, 0)
    else:
        off = 52 + 32 * n
        head = struct.pack(e + 'HHIIIIIHHHHHH', 2, machine, 1, entry, 52, 0, flags, 52, 32, n, 0, 0, 0)
    ph = body = b''
    if paged:
        body = bytes((addr - off) % 0x1000)
    for a, d, size in pieces:
        if bits == 64:
            ph += struct.pack(e + 'IIQQQQQQ', 1, 7, off + len(body), a, a, len(d), size, 0x1000)
        else:
            ph += struct.pack(e + 'IIIIIIII', 1, off + len(body), a, a, len(d), size, 7, 0x1000)
        body += d
    return ident + head + ph + body


# An object of the seed (pyton/py2many.py --object): a program compiled by itself, with all it needs inside
# - the machine's console, its own memory - and made to lie at one place, the one the seed says is free.
#   8 bytes   'OMSA', the bytes of a word, 1 if the high byte comes first, 1 (the version), 0
#   8 words   where it lies; its bytes; its bytes with the memory it wants after them (begun as zeros);
#             its socket (called with the text typed after its name); its name, type, META, DATA (texts)
#   then the code and the texts.
def head_size(w):
    return 8 + 8 * w


def pack_object(w, big, at, code, end, socket, lab):
    words = [at, head_size(w) + len(code), end - at, socket, lab['o_name'], lab['o_kind'], lab['o_meta'], lab['o_data']]
    return b'OMSA' + bytes([w, int(big), 1, 0]) + b''.join((v & ((1 << 8 * w) - 1)).to_bytes(w, 'big' if big else 'little') for v in words) + code


def sext(v, bits):
    v &= (1 << bits) - 1
    return v - (1 << bits) if v >> (bits - 1) else v


def fits(v, bits):
    return -(1 << (bits - 1)) <= v < (1 << (bits - 1))


class Back:
    w = 8
    big = False
    stack_size = 0x10000
    heap = 24000                        # bytes the full PyTon (full_rt.py) may take for its values
    room = 0x40000                      # bytes the seed keeps on this machine for objects that come later
    prelude = ''
    builtins = {}                       # extra words of the language this machine gives: a name -> how many values
    image_name = 'seed.elf'
    text_align = 1                      # s390x reaches a place by halves of its distance: its texts lie at even addresses

    def gen(self, p, base, bss_base=None, as_object=False):
        w = self.w
        a = self.asm = Asm(base, self.big)
        A, B, T, SP, FP = self.A, self.B, self.T, self.SP, self.FP
        if not as_object:               # an object is called by the seed: it has no start and no stack of its own
            a.label('boot')
            self.start()
            self.la(SP, 'boot_stack_top')
            self.bl('f___start')
            a.label('halted')
            self.stop()
        else:
            self.start_object()
        params = 0

        def off(i):
            return 2 * w + (params - 1 - i) * w if i < params else -(i - params + 1) * w

        def push():
            self.addi(SP, SP, -w)
            self.st(A, SP, 0)

        def pop_b():
            self.ld(B, SP, 0)
            self.addi(SP, SP, w)
        for s in p.code:
            k = s[0]
            if k == 'func':
                params = s[2]
                self.before_func()
                a.label('f_' + s[1])
                self.addi(SP, SP, -2 * w)
                self.lr_get(T)
                self.st(T, SP, w)
                self.st(FP, SP, 0)
                self.mv(FP, SP)
                if s[3]:
                    self.addi(SP, SP, -s[3] * w)
            elif k == 'endfunc':
                self.endfunc()
            elif k == 'const':
                self.li(A, s[1])
            elif k in ('str', 'addr'):
                self.la(A, s[1])
            elif k == 'faddr':
                self.la(A, 'f_' + s[1])
            elif k == 'lget':
                self.ld(A, FP, off(s[1]))
            elif k == 'lset':
                self.st(A, FP, off(s[1]))
            elif k == 'gget':
                self.la(T, s[1])
                self.ld(A, T, 0)
            elif k == 'gset':
                self.la(T, s[1])
                self.st(A, T, 0)
            elif k == 'push':
                push()
            elif k == 'bin':
                pop_b()
                self.binop(s[1])
            elif k == 'un':
                self.unop(s[1])
            elif k == 'peek8':
                self.ld8(A, A)
            elif k == 'peek':
                self.ld(A, A, 0)
            elif k == 'poke8':
                pop_b()
                self.st8(A, B)
            elif k == 'poke':
                pop_b()
                self.st(A, B, 0)
            elif k == 'jmp':
                self.b(s[1])
            elif k == 'jz':
                self.bz(s[1])
            elif k == 'jnz':
                self.bnz(s[1])
            elif k == 'label':
                a.label(s[1])
            elif k == 'call':
                self.bl('f_' + s[1])
                if s[2]:
                    self.addi(SP, SP, s[2] * w)
            elif k == 'icall':
                self.blr()
                if s[1]:
                    self.addi(SP, SP, s[1] * w)
            elif k == 'ret':
                self.mv(SP, FP)
                self.ld(FP, SP, 0)
                self.ld(T, SP, w)
                self.lr_set(T)
                self.addi(SP, SP, 2 * w)
                self.ret()
            elif k == 'putc':
                push()
                self.bl('f___putc')
                self.addi(SP, SP, w)
            elif k == 'getc':
                self.bl('f___getc')
            elif k == 'halt':
                self.b('halted')
            elif k == 'sys':
                self.sys(s[1], s[2])
            else:
                raise ValueError(k)
        if as_object:
            a.label('halted')
            self.stop()
        self.finish()
        a.align(8)
        for lab, data in p.strings:
            if self.text_align > 1:
                a.align(self.text_align)
            a.label(lab)
            a.data(ascii_text(data), data)
        a.align(8)
        a.label('load_end')
        for lab, size in p.buffers:
            a.bss.append((lab, (size + 7) & ~7))
        for lab, _ in p.globals:
            a.bss.append((lab, 8))
        if not as_object:
            a.bss.append(('boot_stack', self.stack_size))
            a.bss.append(('boot_stack_top', 0))
        return a.link(bss_base)

    def made_object(self, p, at, name, kind, meta, data):
        """the program as an object for the seed, to lie at `at`: see pack_object"""
        p.strings += [('o_name', name + b'\0'), ('o_kind', kind + b'\0'), ('o_meta', meta + b'\0'), ('o_data', data + b'\0')]
        code = self.gen(p, at + head_size(self.w), None, True)
        lab = self.asm.labels
        return pack_object(self.w, self.big, at, code, self.asm.bss_end, self.code_address(lab['f___start']), lab)

    def code_address(self, a):
        """a place of code as a number that can be called (an ARM in Thumb state wants it odd)"""
        return a

    # what a back may leave as it is
    def start(self):
        pass

    def start_object(self):
        pass

    def endfunc(self):
        pass

    def before_func(self):
        pass

    def finish(self):
        pass

    def sys(self, name, n):
        raise ValueError('this machine has no ' + name)

    def soft(self, op):
        """A = B div A or B mod A by the routine of SOFT_DIV (the back's prelude must carry it)"""
        w = self.w
        self.addi(self.SP, self.SP, -2 * w)
        self.st(self.B, self.SP, w)
        self.st(self.A, self.SP, 0)
        self.bl('f___' + op)
        self.addi(self.SP, self.SP, 2 * w)


UART16550 = '''
def __putc(c):
    while peek8(%(uart)s + 5 * %(step)d) & 32 == 0:
        pass
    poke8(%(uart)s, c)
    return 0


def __getc():
    if peek8(%(uart)s + 5 * %(step)d) & 1 == 0:
        return 0 - 1
    return peek8(%(uart)s)
'''

PL011 = '''
def __putc(c):
    while peek8(%(uart)s + 24) & 32 != 0:
        pass
    poke8(%(uart)s, c)
    return 0


def __getc():
    if peek8(%(uart)s + 24) & 16 != 0:
        return 0 - 1
    return peek8(%(uart)s)
'''

# For a processor with no instruction that divides: division written in low PyTon itself (by
# shifting and taking away), for numbers that are not negative - which is all the language promises.
SOFT_DIV = """
def __div(a, b):
    q = 0
    s = 1
    if b == 0:
        return 0
    while b <= a - b:
        b = b << 1
        s = s << 1
    while s != 0:
        if a >= b:
            a = a - b
            q = q | s
        b = b >> 1
        s = s >> 1
    return q


def __mod(a, b):
    return a - __div(a, b) * b
"""
