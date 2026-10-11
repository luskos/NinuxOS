# x86.py - the back of py2asm for many machines for x86: 64-bit and 32-bit, in six ways of writing.
#
# The steps of front.py become instructions kept as they are (a name and its operands), not as
# text; the text is written from them at the end, once for each assembler:
#   nasm       NASM
#   yasm       YASM                     (reads what NASM reads)
#   fasm       flat assembler
#   masm       Microsoft MASM / ml64    (Intel syntax, PTR and OFFSET)
#   gas-intel  GNU as, .intel_syntax noprefix
#   gas-att    GNU as, AT&T syntax      (source first, % and $, a letter for the size)
# The image itself is packed here (encode, own_bytes) - no assembler is called; the texts are for
# people and for those assemblers, and test/seed/run_seed.py tries each with its own where it is found.
# The image starts by the multiboot rule (QEMU -kernel): a table at its beginning, 32-bit
# protected mode at its entry. The 64-bit one carries 140 bytes that build the page tables and
# switch to long mode; they are the same whatever the program, and stand in every text as bytes.
#
# The machine as the steps see it: A = rax, B = rbx, the stack is the processor's own, a function
# keeps rbp as the foot of its slots. The console is the first serial port (0x3F8).

import os
import subprocess
import tempfile

LOAD = 0x100000
REG = {8: {'a': 'rax', 'b': 'rbx', 'c': 'rcx', 'd': 'rdx', 'sp': 'rsp', 'bp': 'rbp'},
       4: {'a': 'eax', 'b': 'ebx', 'c': 'ecx', 'd': 'edx', 'sp': 'esp', 'bp': 'ebp'}}
SIZE = {}
for _n in ('rax', 'rbx', 'rcx', 'rdx', 'rsp', 'rbp'):
    SIZE[_n] = 8
for _n in ('eax', 'ebx', 'ecx', 'edx', 'esp', 'ebp'):
    SIZE[_n] = 4
SIZE.update({'dx': 2, 'ax': 2, 'al': 1, 'cl': 1})
SYNTAXES = ('nasm', 'yasm', 'fasm', 'masm', 'gas-intel', 'gas-att')
SETCC = {'eq': 'sete', 'ne': 'setne', 'lt': 'setl', 'le': 'setle', 'gt': 'setg', 'ge': 'setge'}

STUB64 = '''bits 32
org 0x100020
        cli
        mov edi, 0x10000                ; three pages of tables in low memory, emptied
        xor eax, eax
        mov ecx, 0x3000 / 4
        rep stosd
        mov dword [0x10000], 0x11003
        mov dword [0x11000], 0x12003
        mov edi, 0x12000                ; the first gigabyte, as it lies, in pages of 2 MB
        mov eax, 0x83
        mov ecx, 512
table:  mov [edi], eax
        mov dword [edi + 4], 0
        add eax, 0x200000
        add edi, 8
        loop table
        mov eax, 0x10000
        mov cr3, eax
        mov eax, cr4
        or eax, 0x20
        mov cr4, eax
        mov ecx, 0xC0000080
        rdmsr
        or eax, 0x100
        wrmsr
        mov eax, cr0
        or eax, 0x80000001
        mov cr0, eax
        lgdt [gdt_ptr]
        jmp 0x08:in_long
        align 8
gdt:    dq 0, 0x00209A0000000000, 0x0000920000000000
gdt_ptr: dw 23
        dd gdt
bits 64
in_long: xor eax, eax
        mov ds, ax
        mov es, ax
        mov ss, ax
        align 16, nop
'''


# What NASM makes of the lines above, kept here so that the back needs no assembler of anybody's:
STUB64_BYTES = bytes.fromhex(
    'fabf0000010031c0b9000c0000f3abc7050000010003100100c7050010010003200100bf00200100b883000000b9000200008907'
    'c7470400000000050000200083c708e2edb8000001000f22d80f20e083c8200f22e0b9800000c00f320d000100000f300f20c00d'
    '010000800f22c00f0115b8001000eabe0010000800909090000000000000000000000000009a2000000000000092000017'
    '00a000100031c08ed88ec08ed090909090909090909090')
NUM = {'rax': 0, 'rcx': 1, 'rdx': 2, 'rbx': 3, 'rsp': 4, 'rbp': 5, 'eax': 0, 'ecx': 1, 'edx': 2, 'ebx': 3, 'esp': 4, 'ebp': 5,
       'al': 0, 'cl': 1, 'dx': 2, 'ax': 0}
ALU = {'add': 0x01, 'or': 0x09, 'and': 0x21, 'sub': 0x29, 'xor': 0x31, 'cmp': 0x39, 'test': 0x85, 'xchg': 0x87, 'mov': 0x89}
SET = {'sete': 0x94, 'setne': 0x95, 'setl': 0x9C, 'setge': 0x9D, 'setle': 0x9E, 'setg': 0x9F}


def encode(m, ops, bits):
    """the bytes of one instruction of those this back writes - and no others; a label's place is left as a
    function of (the places, where the instruction lies). Returns (how long, bytes or that function)."""
    import struct
    kinds = [o[0] for o in ops]

    def rex(*regs):
        return b'\x48' if any(o[0] == 'r' and SIZE[o[1]] == 8 for o in regs) or any(o[0] == 'm' and o[3] == 8 for o in regs) else b''

    def modrm(reg, o):
        """the bytes that name a register (reg) and the other operand: a register or [base + distance]"""
        if o[0] == 'r':
            return bytes([0xC0 | reg << 3 | NUM[o[1]]])
        base, disp = NUM[o[1]], o[2]
        sib = b'\x24' if base == 4 else b''
        if disp == 0 and base != 5:
            return bytes([reg << 3 | base]) + sib
        if -128 <= disp < 128:
            return bytes([0x40 | reg << 3 | base]) + sib + struct.pack('<b', disp)
        return bytes([0x80 | reg << 3 | base]) + sib + struct.pack('<i', disp)
    if not ops:
        return {'ret': b'\xC3', 'hlt': b'\xF4', 'cqo': b'\x48\x99', 'cdq': b'\x99'}[m]
    if kinds == ['j']:
        code = {'jmp': b'\xE9', 'call': b'\xE8', 'jz': b'\x0F\x84', 'jnz': b'\x0F\x85'}[m]
        label = ops[0][1]
        return len(code) + 4, lambda labels, pc: code + struct.pack('<i', labels[label] - (pc + len(code) + 4))
    a = ops[0]
    b = ops[1] if len(ops) > 1 else None
    if m == 'push':
        return bytes([0x50 + NUM[a[1]]])
    if m == 'pop':
        return bytes([0x58 + NUM[a[1]]])
    if m == 'call':
        return bytes([0xFF, 0xD0 + NUM[a[1]]])
    if m in ('neg', 'not', 'idiv'):
        return rex(a) + bytes([0xF7, {'not': 0xD0, 'neg': 0xD8, 'idiv': 0xF8}[m] + NUM[a[1]]])
    if m in SET:
        return bytes([0x0F, SET[m], 0xC0])
    if m == 'in':
        return b'\xEC'
    if m == 'out':
        return b'\xEE'
    if m in ('shl', 'sar'):
        return rex(a) + bytes([0xD3, (0xE0 if m == 'shl' else 0xF8) + NUM[a[1]]])
    if m == 'movzx':
        return rex(a) + b'\x0F\xB6' + modrm(NUM[a[1]], b)
    if m == 'imul':
        return rex(a) + b'\x0F\xAF' + modrm(NUM[a[1]], b)
    if m == 'test' and b[0] == 'i':
        return bytes([0xA8, b[1] & 255])
    if m == 'mov' and b[0] == 'l':
        label = b[1]
        if SIZE[a[1]] == 8:
            return 10, lambda labels, pc: bytes([0x48, 0xB8 + NUM[a[1]]]) + struct.pack('<Q', labels[label])
        return 5, lambda labels, pc: bytes([0xB8 + NUM[a[1]]]) + struct.pack('<I', labels[label])
    if m == 'mov' and b[0] == 'i':
        v = b[1]
        if SIZE[a[1]] == 8:
            if -2 ** 31 <= v < 2 ** 31:
                return bytes([0x48, 0xC7, 0xC0 + NUM[a[1]]]) + struct.pack('<i', v)
            return bytes([0x48, 0xB8 + NUM[a[1]]]) + struct.pack('<Q', v & (2 ** 64 - 1))
        return bytes([0xB8 + NUM[a[1]]]) + struct.pack('<I', v & 0xFFFFFFFF)
    if m in ('add', 'sub') and b[0] == 'i':
        ext = 0xC0 if m == 'add' else 0xE8
        if -128 <= b[1] < 128:
            return rex(a) + bytes([0x83, ext + NUM[a[1]]]) + struct.pack('<b', b[1])
        return rex(a) + bytes([0x81, ext + NUM[a[1]]]) + struct.pack('<i', b[1])
    if m == 'mov' and a[0] == 'r' and b[0] == 'm':
        return rex(a) + b'\x8B' + modrm(NUM[a[1]], b)
    if m == 'mov' and a[0] == 'm' and SIZE[b[1]] == 1:
        return b'\x88' + modrm(NUM[b[1]], a)
    if m in ALU and b[0] == 'r':
        return rex(a, b) + bytes([ALU[m]]) + modrm(NUM[b[1]], a)
    raise ValueError('an instruction this back does not pack: %s %r' % (m, ops))


def own_bytes(items, bits, load=LOAD, asm=None):
    """the image, packed here: what nasm -f bin makes of the NASM text, without NASM
    (asm: a list that is given the places, for who wants them)"""
    import struct
    from . import base
    a = base.Asm(load)
    if asm is not None:
        asm.append(a)
    in_bss = False
    for it in items:
        k = it[0]
        if k == 'label':
            if in_bss:
                a.bss.append((it[1], 0))
            else:
                a.label(it[1])
        elif k == 'ins':
            enc = encode(it[1], it[2], bits)
            if isinstance(enc, tuple):
                a.ins(it[1], enc[0], enc[1])
            else:
                a.ins(it[1], len(enc), enc)
        elif k == 'dd':
            a.label(it[2])
            for v in it[1]:
                a.ins('dd', 4, (lambda v: lambda labels, pc: struct.pack('<I', v if isinstance(v, int) else labels[v]))(v))
        elif k == 'bytes':
            a.data('', it[1])
        elif k == 'ascii':
            a.label(it[1])
            a.data('', it[2])
        elif k == 'bss':
            in_bss = True
        elif k == 'zero':
            a.bss.append((it[1], it[2]))
    return a.link(bss_align=4)


def find_nasm():
    import shutil
    p = shutil.which('nasm')
    if p:
        return p
    for d in (os.environ.get('NASM_DIR', ''), os.path.expandvars(r'%LOCALAPPDATA%\bin\NASM'),
              r'C:\msys64\mingw64\bin', r'C:\msys64\ucrt64\bin', r'C:\Program Files\NASM'):
        if d and os.path.exists(os.path.join(d, 'nasm.exe')):
            return os.path.join(d, 'nasm.exe')
    raise RuntimeError('nasm is not found (put it on the PATH or set NASM_DIR)')


def nasm_bytes(text):
    with tempfile.TemporaryDirectory() as d:
        src, out = os.path.join(d, 'a.asm'), os.path.join(d, 'a.bin')
        open(src, 'w', encoding='utf-8', newline='\n').write(text)
        r = subprocess.run([find_nasm(), '-f', 'bin', src, '-o', out], capture_output=True, text=True)
        if r.returncode != 0:
            raise RuntimeError('nasm: ' + r.stderr[:2000])
        return open(out, 'rb').read()


def R(name):
    return ('r', name)


def I(n):
    return ('i', n)


def L(label):
    return ('l', label)


def M(base, disp, size):
    return ('m', base, disp, size)


def J(label):
    return ('j', label)


class X86:
    def __init__(self, bits):
        self.bits = bits
        self.w = bits // 8
        self.name = 'x86-64' if bits == 64 else 'x86-32'
        self.folder = 'x86_64' if bits == 64 else 'x86_32'
        self.image_name = 'seed.bin'
        self.syntaxes = SYNTAXES
        self.heap = 24000               # bytes the full PyTon may take for its values (base.Back says the same)
        self.room = 0x40000             # bytes the seed keeps for objects that come later
        self.big = False

    def qemu(self, image):
        return ['qemu-system-x86_64' if self.bits == 64 else 'qemu-system-i386', '-kernel', image, '-m', '64M']

    # ---- the steps to instructions
    def lines(self, p, as_object=False):
        w = self.w
        r = REG[w]
        a, b, c, d, sp, bp = R(r['a']), R(r['b']), R(r['c']), R(r['d']), R(r['sp']), R(r['bp'])
        al, cl, dx, edx = R('al'), R('cl'), R('dx'), R('edx')
        out = []

        def ins(m, *ops):
            out.append(('ins', m, list(ops)))

        def label(n):
            out.append(('label', n))
        if not as_object:               # an object is called by the seed: no table, no start, no stack of its own
            out.append(('dd', [0x1BADB002, 0x00010000, (-(0x1BADB002 + 0x00010000)) & 0xFFFFFFFF, 'mb_header', 'mb_header',
                               'load_end', 'bss_end', 'boot'], 'mb_header'))
            label('boot')
            if self.bits == 64:
                out.append(('bytes', STUB64_BYTES, 'to long mode: page tables for the first gigabyte, then 64 bits'))
            ins('mov', sp, L('boot_stack_top'))
            ins('call', J('f___start'))
        label('halted')
        ins('hlt')
        ins('jmp', J('halted'))
        # the console: the first serial port
        label('rt_putc')
        ins('mov', c, a)
        label('rt_putc_wait')
        ins('mov', edx, I(0x3FD))
        ins('in', al, dx)
        ins('test', al, I(0x20))
        ins('jz', J('rt_putc_wait'))
        ins('mov', a, c)
        ins('mov', edx, I(0x3F8))
        ins('out', dx, al)
        ins('ret')
        label('rt_getc')
        ins('mov', edx, I(0x3FD))
        ins('in', al, dx)
        ins('test', al, I(1))
        ins('jz', J('rt_getc_none'))
        ins('mov', edx, I(0x3F8))
        ins('in', al, dx)
        ins('movzx', a, al)
        ins('ret')
        label('rt_getc_none')
        ins('mov', a, I(-1))
        ins('ret')
        params = 0

        def slot(i):
            if i < params:
                return M(r['bp'], 2 * w + (params - 1 - i) * w, w)
            return M(r['bp'], -(i - params + 1) * w, w)
        for s in p.code:
            k = s[0]
            if k == 'func':
                params = s[2]
                label('f_' + s[1])
                ins('push', bp)
                ins('mov', bp, sp)
                if s[3]:
                    ins('sub', sp, I(s[3] * w))
            elif k == 'endfunc':
                pass
            elif k == 'const':
                ins('mov', a, I(s[1]))
            elif k in ('str', 'addr'):
                ins('mov', a, L(s[1]))
            elif k == 'faddr':
                ins('mov', a, L('f_' + s[1]))
            elif k == 'lget':
                ins('mov', a, slot(s[1]))
            elif k == 'lset':
                ins('mov', slot(s[1]), a)
            elif k == 'gget':
                ins('mov', b, L(s[1]))
                ins('mov', a, M(r['b'], 0, w))
            elif k == 'gset':
                ins('mov', b, L(s[1]))
                ins('mov', M(r['b'], 0, w), a)
            elif k == 'push':
                ins('push', a)
            elif k == 'bin':
                op = s[1]
                ins('pop', b)
                if op in ('add', 'and', 'or', 'xor'):
                    ins(op, a, b)
                elif op == 'mul':
                    ins('imul', a, b)
                elif op == 'sub':
                    ins('sub', b, a)
                    ins('mov', a, b)
                elif op in ('div', 'mod'):
                    ins('xchg', a, b)
                    ins('cqo' if w == 8 else 'cdq')
                    ins('idiv', b)
                    if op == 'mod':
                        ins('mov', a, d)
                elif op in ('shl', 'shr'):
                    ins('mov', c, a)
                    ins('mov', a, b)
                    ins('shl' if op == 'shl' else 'sar', a, cl)
                else:
                    ins('cmp', b, a)
                    ins(SETCC[op], al)
                    ins('movzx', a, al)
            elif k == 'un':
                if s[1] == 'neg':
                    ins('neg', a)
                elif s[1] == 'inv':
                    ins('not', a)
                else:
                    ins('test', a, a)
                    ins('sete', al)
                    ins('movzx', a, al)
            elif k == 'peek8':
                ins('movzx', a, M(r['a'], 0, 1))
            elif k == 'peek':
                ins('mov', a, M(r['a'], 0, w))
            elif k == 'poke8':
                ins('pop', b)
                ins('mov', M(r['b'], 0, 1), al)
            elif k == 'poke':
                ins('pop', b)
                ins('mov', M(r['b'], 0, w), a)
            elif k == 'jmp':
                ins('jmp', J(s[1]))
            elif k in ('jz', 'jnz'):
                ins('test', a, a)
                ins(k, J(s[1]))
            elif k == 'label':
                label(s[1])
            elif k == 'call':
                ins('call', J('f_' + s[1]))
                if s[2]:
                    ins('add', sp, I(s[2] * w))
            elif k == 'icall':
                ins('call', a)
                if s[1]:
                    ins('add', sp, I(s[1] * w))
            elif k == 'ret':
                ins('mov', sp, bp)
                ins('pop', bp)
                ins('ret')
            elif k == 'putc':
                ins('call', J('rt_putc'))
            elif k == 'getc':
                ins('call', J('rt_getc'))
            elif k == 'halt':
                ins('jmp', J('halted'))
            else:
                raise ValueError(k)
        for lab, data in p.strings:
            out.append(('ascii', lab, data))
        label('load_end')
        out.append(('bss',))
        for lab, size in p.buffers:
            out.append(('zero', lab, (size + w - 1) & ~(w - 1)))
        for lab, _ in p.globals:
            out.append(('zero', lab, w))
        if not as_object:
            out.append(('zero', 'boot_stack', 0x10000))
            label('boot_stack_top')
        label('bss_end')
        return out

    # ---- the instructions to text
    def text(self, items, syntax, title):
        w = self.w
        intel_ptr = {1: 'BYTE PTR ', 2: 'WORD PTR ', 4: 'DWORD PTR ', 8: 'QWORD PTR '}
        nasm_ptr = {1: 'byte ', 2: 'word ', 4: 'dword ', 8: 'qword '}
        att = syntax == 'gas-att'
        gas = syntax in ('gas-intel', 'gas-att')
        note = '#' if gas else ';'
        say = [note + ' ' + title, note + ' written by py2asm for many machines (pyton/py2many.py) for ' + {
            'nasm': 'NASM:  nasm -f bin seed.nasm.asm -o seed.bin',
            'yasm': 'YASM:  yasm -f bin seed.yasm.asm -o seed.bin',
            'fasm': 'flat assembler:  fasm seed.fasm.asm seed.bin',
            'masm': 'MASM (%s); to be linked to begin at 0x100000' % ('ml64' if w == 8 else 'ml'),
            'gas-intel': 'GNU as, Intel syntax; to be linked with -Ttext=0x100000 and written out as a flat binary',
            'gas-att': 'GNU as, AT&T syntax; to be linked with -Ttext=0x100000 and written out as a flat binary'}[syntax], '']
        if syntax in ('nasm', 'yasm'):
            say += ['bits %d' % self.bits, 'org 0x%X' % LOAD, 'section .text', '']
        elif syntax == 'fasm':
            say += ['format binary', 'use%d' % self.bits, 'org 0x%X' % LOAD, '']
        elif syntax == 'masm':
            say += (['.686p', '.model flat'] if w == 4 else []) + ['.code', '']
        elif syntax == 'gas-intel':
            say += ['.intel_syntax noprefix', '.code%d' % self.bits, '.text', '.globl boot', '']
        else:
            say += ['.code%d' % self.bits, '.text', '.globl boot', '']

        def num(n):
            return str(n) if -256 < n < 256 else ('-' if n < 0 else '') + ('0%Xh' % abs(n) if syntax == 'masm' else '0x%X' % abs(n))

        def op_intel(o, big_address=False):
            k = o[0]
            if k == 'r':
                return o[1]
            if k == 'i':
                return num(o[1])
            if k == 'l':
                return ('OFFSET ' if syntax in ('masm', 'gas-intel') else '') + o[1]
            if k == 'j':
                return o[1]
            disp = '' if o[2] == 0 else ('%+d' % o[2])
            ptr = (intel_ptr if syntax in ('masm', 'gas-intel') else nasm_ptr)[o[3]]
            return '%s[%s%s]' % (ptr, o[1], disp)

        def op_att(o):
            k = o[0]
            if k == 'r':
                return '%' + o[1]
            if k == 'i':
                return '$' + num(o[1])
            if k == 'l':
                return '$' + o[1]
            if k == 'j':
                return o[1]
            return '%s(%%%s)' % ('' if o[2] == 0 else str(o[2]), o[1])

        def size_of(ops):
            for o in ops:
                if o[0] == 'r':
                    return SIZE[o[1]]
            for o in ops:
                if o[0] == 'm':
                    return o[3]
            return w

        def one_att(m, ops):
            suffix = {1: 'b', 2: 'w', 4: 'l', 8: 'q'}
            if not ops:
                return {'cqo': 'cqto', 'cdq': 'cltd'}.get(m, m)
            if ops[0][0] == 'j':
                return '%s %s' % (m, ops[0][1])
            if m == 'call':
                return 'call *' + op_att(ops[0])
            if m.startswith('set'):
                return '%s %s' % (m, op_att(ops[0]))
            if m == 'movzx':
                src = ops[1][3] if ops[1][0] == 'm' else SIZE[ops[1][1]]
                return 'movz%s%s %s, %s' % (suffix[src], suffix[SIZE[ops[0][1]]], op_att(ops[1]), op_att(ops[0]))
            if m in ('in', 'out'):
                return '%sb %s, %s' % (m, op_att(ops[1]), op_att(ops[0]))
            size = SIZE[ops[0][1]] if ops[0][0] == 'r' else size_of(ops)
            if m == 'mov' and ops[0][0] == 'r' and SIZE[ops[0][1]] == 8 and (
                    ops[1][0] == 'l' or (ops[1][0] == 'i' and not -0x80000000 <= ops[1][1] < 0x80000000)):
                return 'movabsq %s, %s' % (op_att(ops[1]), op_att(ops[0]))
            return '%s%s %s' % (m, suffix[size], ', '.join(op_att(o) for o in reversed(ops)))

        def one_intel(m, ops):
            if syntax == 'gas-intel' and m == 'mov' and len(ops) == 2 and ops[0][0] == 'r' and SIZE[ops[0][1]] == 8 and (
                    ops[1][0] == 'l' or (ops[1][0] == 'i' and not -0x80000000 <= ops[1][1] < 0x80000000)):
                m = 'movabs'
            return (m + ' ' + ', '.join(op_intel(o) for o in ops)).strip()

        def data_bytes(data):
            parts = []
            run = ''
            for ch in data:
                if 32 <= ch < 127 and ch not in (34, 39, 92):
                    run += chr(ch)
                else:
                    if run:
                        parts.append(('t', run))
                        run = ''
                    parts.append(('n', ch))
            if run:
                parts.append(('t', run))
            return parts
        for it in items:
            k = it[0]
            if k == 'label':
                say.append(it[1] + ':')
            elif k == 'ins':
                say.append('        ' + (one_att(it[1], it[2]) if att else one_intel(it[1], it[2])))
            elif k == 'dd':
                word = {'masm': 'DD', 'gas-intel': '.long', 'gas-att': '.long'}.get(syntax, 'dd')
                say.append(it[2] + ':')
                say.append('        %s %s' % (word, ', '.join(num(v) if isinstance(v, int) else v for v in it[1])))
            elif k == 'bytes':
                say.append('        %s %s' % (note, it[2]))
                word = {'masm': 'DB', 'gas-intel': '.byte', 'gas-att': '.byte'}.get(syntax, 'db')
                for i in range(0, len(it[1]), 16):
                    say.append('        %s %s' % (word, ', '.join(num(v) for v in it[1][i:i + 16])))
            elif k == 'ascii':
                parts = data_bytes(it[2])
                if gas:
                    say.append(it[1] + ':')
                    for kind, v in parts:
                        say.append('        ' + ('.ascii "%s"' % v if kind == 't' else '.byte %d' % v))
                else:
                    word = 'DB' if syntax == 'masm' else 'db'
                    line = ', '.join("'%s'" % v if kind == 't' else str(v) for kind, v in parts)
                    say.append('%s%s %s %s' % (it[1], '' if syntax == 'masm' else ':', word, line))
            elif k == 'bss':
                say.append('')
                if syntax in ('nasm', 'yasm'):
                    say.append('section .bss')
                elif syntax == 'masm':
                    say.append('.data?')
                elif gas:
                    say.append('.bss')
            elif k == 'zero':
                if syntax in ('nasm', 'yasm'):
                    say.append('%s: resb %d' % (it[1], it[2]))
                elif syntax == 'fasm':
                    say.append('%s: rb %d' % (it[1], it[2]))
                elif syntax == 'masm':
                    say.append('%s DB %d DUP (?)' % (it[1], it[2]))
                else:
                    say.append('%s: .skip %d' % (it[1], it[2]))
        if syntax == 'masm':
            say.append('END')
        return '\n'.join(say) + '\n'

    def made_object(self, p, at, name, kind, meta, data):
        from . import base
        p.strings += [('o_name', name + b'\0'), ('o_kind', kind + b'\0'), ('o_meta', meta + b'\0'), ('o_data', data + b'\0')]
        asm = []
        code = own_bytes(self.lines(p, True), self.bits, at + base.head_size(self.w), asm)
        lab = asm[0].labels
        return base.pack_object(self.w, False, at, code, lab['bss_end'], lab['f___start'], lab)

    def build(self, p, title):
        items = self.lines(p)
        texts = {s: self.text(items, s, title) for s in SYNTAXES}
        return {'image': own_bytes(items, self.bits), 'texts': {'seed.%s.%s' % (s, 's' if s.startswith('gas') else 'asm'): t
                                                               for s, t in texts.items()}}
