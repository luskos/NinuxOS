#!/usr/bin/env python3
# asm2many.py - what py2asm wrote for NASM, written anew for another assembler.
#
#   python pyton/asm2many.py prog.asm [--syntax nasm|yasm|fasm|masm|gas-intel|gas-att|all] [-o OUT] [--check]
#   python pyton/py2asm.py prog.py --syntax fasm          (py2asm calls this itself)
#
# py2asm writes NASM: its own lines, and under them a runtime and a platform file written by
# hand, with macros. Here NASM's own preprocessor is asked to open all of that into plain lines
# (nasm -E), each line is read into what it is - a name of a place, data, an instruction with
# its operands - and written out in the other syntax:
#   yasm       YASM reads NASM's syntax; the lines are the same, opened
#   fasm       flat assembler: use64, `=` for a number with a name, no `rel` (it is its habit)
#   masm       Microsoft ml64: QWORD PTR, OFFSET, DUP, 0FFh
#   gas-intel  GNU as with .intel_syntax noprefix: PTR, [rip + place], OFFSET, .byte / .quad
#   gas-att    GNU as, AT&T: the source first, %register, $number, place(%rip), a letter for the size
# --check proves the reading: the lines read are written back for NASM, assembled, and the bytes
# compared with what NASM makes of the original. That is the only proof there is on a machine
# without the other assemblers: what they make of their texts is to be tried where they are.
#
# NASM lets a program lie in several sections that follow one another (py2asm builds a Windows
# program that way: a header, the code, the data, each beginning at a multiple of 4096). The
# other texts hold one flat run: the sections one after another in that order, each aligned as
# NASM was told. A name beginning with a dot belongs to the place named before it; here every
# such name is written whole (place.name), since the order of lines changes.

import argparse
import os
import re
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
SYNTAXES = ('nasm', 'yasm', 'fasm', 'masm', 'gas-intel', 'gas-att')
EXT = {'nasm': '.nasm.asm', 'yasm': '.yasm.asm', 'fasm': '.fasm.asm', 'masm': '.masm.asm', 'gas-intel': '.gas-intel.s', 'gas-att': '.gas-att.s'}
DATA = {'db': 1, 'dw': 2, 'dd': 4, 'dq': 8}
SIZES = {'byte': 1, 'word': 2, 'dword': 4, 'qword': 8}
PREFIX = ('rep', 'repe', 'repz', 'repne', 'repnz', 'lock')
REG = {}
for _i, _n in enumerate(('ax', 'cx', 'dx', 'bx', 'sp', 'bp', 'si', 'di')):
    REG['r' + _n], REG['e' + _n], REG[_n] = 8, 4, 2
for _n in ('al', 'cl', 'dl', 'bl', 'ah', 'ch', 'dh', 'bh', 'spl', 'bpl', 'sil', 'dil'):
    REG[_n] = 1
for _i in range(8, 16):
    REG['r%d' % _i], REG['r%dd' % _i], REG['r%dw' % _i], REG['r%db' % _i] = 8, 4, 2, 1
for _i in range(16):
    REG['xmm%d' % _i] = 0
REG['rip'] = 8
JUMPS = ('jmp', 'call', 'loop', 'jrcxz', 'jecxz')
SSE = ('movsd', 'addsd', 'subsd', 'mulsd', 'divsd', 'sqrtsd', 'ucomisd', 'comisd', 'pxor', 'xorpd', 'andpd', 'movq', 'movd',
       'movaps', 'movapd', 'movups', 'cvttsd2si', 'cvtsd2si', 'roundsd')
ATT_NAME = {'cqo': 'cqto', 'cdq': 'cltd', 'cdqe': 'cltq', 'cwde': 'cwtl', 'movsd': 'movsl'}
NAME = r'[A-Za-z_.$?@][\w.$?@]*'


class Wrong(Exception):
    pass


def find_nasm():
    import shutil
    p = shutil.which('nasm')
    if p:
        return p
    for d in (os.environ.get('NASM_DIR', ''), os.path.expandvars(r'%LOCALAPPDATA%\bin\NASM'),
              r'C:\msys64\mingw64\bin', r'C:\msys64\ucrt64\bin', r'C:\Program Files\NASM'):
        if d and os.path.exists(os.path.join(d, 'nasm.exe')):
            return os.path.join(d, 'nasm.exe')
    raise Wrong('nasm is not found (put it on the PATH or set NASM_DIR)')


def split_top(s, sep=','):
    """the pieces of s between separators that lie outside quotes, brackets and round brackets"""
    out, depth, quote, cur = [], 0, '', ''
    for ch in s:
        if quote:
            cur += ch
            if ch == quote:
                quote = ''
        elif ch in '\'"`':
            quote = ch
            cur += ch
        elif ch in '([':
            depth += 1
            cur += ch
        elif ch in ')]':
            depth -= 1
            cur += ch
        elif ch == sep and depth == 0:
            out.append(cur.strip())
            cur = ''
        else:
            cur += ch
    if cur.strip() or out:
        out.append(cur.strip())
    return out


def no_comment(line):
    quote = ''
    for i, ch in enumerate(line):
        if quote:
            if ch == quote:
                quote = ''
        elif ch in '\'"`':
            quote = ch
        elif ch == ';':
            return line[:i]
    return line


TOKEN = re.compile(r"\s*(0[xX][0-9a-fA-F]+|\d+|'[^']*'|\"[^\"]*\"|\$\$|\$|<<|>>|%s|[-+*/%%&|^~()])" % NAME)


def tokens(s):
    out, at = [], 0
    s = s.strip()
    while at < len(s):
        m = TOKEN.match(s, at)
        if not m:
            raise Wrong('a piece of an expression that is not read: %r' % s[at:])
        out.append(m.group(1))
        at = m.end()
    return out


class Program:
    def __init__(self):
        self.bits = 64
        self.org = None
        self.sections = []              # [name, what NASM was told of it, lines]
        self.consts = {}                # a name -> its number, where that is known
        self.places = set()             # every name of a place

    def section(self, name, attrs=None):
        for s in self.sections:
            if s[0] == name:
                if attrs:
                    s[1] = attrs
                return s
        self.sections.append([name, attrs or '', []])
        return self.sections[-1]


def read(text):
    """the opened text of NASM read into a Program: lines as ('label', name) ('equ', name, expr)
    ('data', size, items) ('times', count, line) ('align', n) ('ins', prefix, name, operands)"""
    p = Program()
    cur = None                          # the section lines go to; `.text` if the file names none
    scope = ''

    def whole(name):
        return scope + name if name.startswith('.') and not name.startswith('..') else name

    def expr(s):
        return [whole(t) if re.fullmatch(NAME, t) and t.lower() not in REG and t not in ('$', '$$') else t for t in tokens(s)]

    def operand(s):
        s = s.strip()
        size = None
        hint = ''
        while True:
            m = re.match(r'(byte|word|dword|qword|strict|short|near|ptr)\b\s*', s, re.I)
            if not m:
                break
            w = m.group(1).lower()
            if w in SIZES:
                size = SIZES[w]
            elif w in ('short', 'near', 'strict'):
                hint = hint or w
            s = s[m.end():]
        if s.startswith('['):
            inner = s[1:s.rindex(']')].strip()
            rel = None
            m = re.match(r'(rel|abs)\b\s*', inner, re.I)
            if m:
                rel = m.group(1).lower()
                inner = inner[m.end():]
            base = index = None
            scale = 1
            disp = []
            sign = '+'
            term = []
            terms = []
            depth = 0
            for t in tokens(inner) + ['+']:
                if t in ('+', '-') and depth == 0 and term:
                    terms.append((sign, term))
                    sign, term = t, []
                elif t in ('+', '-') and depth == 0:
                    sign = '-' if (sign == '-') != (t == '-') else '+'
                else:
                    depth += (t == '(') - (t == ')')
                    term.append(t)
            for sg, tm in terms:
                low = [x.lower() for x in tm]
                if len(tm) == 1 and low[0] in REG and sg == '+':
                    if base is None:
                        base = low[0]
                    elif index is None:
                        index = low[0]
                    else:
                        raise Wrong('three registers in one address: ' + s)
                elif len(tm) == 3 and tm[1] == '*' and sg == '+' and (low[0] in REG or low[2] in REG):
                    r, n = (low[0], tm[2]) if low[0] in REG else (low[2], tm[0])
                    if index is not None:
                        if base is None and scale == 1:
                            base = index
                        else:
                            raise Wrong('two scaled registers in one address: ' + s)
                    index, scale = r, int(n, 0)
                else:
                    disp.append((sg, [whole(x) if re.fullmatch(NAME, x) else x for x in tm]))
            return ('mem', size, rel, base, index, scale, disp)
        if s.lower() in REG:
            return ('reg', s.lower())
        return ('imm', expr(s), size, hint)

    def statement(s):
        """one line without its name: a tuple"""
        m = re.match(r'times\b\s*(.*)$', s, re.I)
        if m:
            rest = m.group(1)
            depth = 0
            whole_now = False               # the count is whole: the next word begins what is repeated
            for mm in re.finditer(r'[()]|0[xX][0-9a-fA-F]+|\d+|\$\$|\$|[A-Za-z_.][\w.]*|[-+*/%&|^~<>]', rest):
                w = mm.group(0)
                if w == '(':
                    depth += 1
                    whole_now = False
                elif w == ')':
                    depth -= 1
                    whole_now = True
                elif w[0] in '-+*/%&|^~<>':
                    whole_now = False
                elif depth == 0 and whole_now and re.fullmatch(r'[A-Za-z_]\w*', w):
                    count, inner = rest[:mm.start()].strip(), rest[mm.start():]
                    pad = re.fullmatch(r'\(\(\((.+)\) - \(\(\$-\$\$\) % \((.+)\)\)\) % \((.+)\)\)', count)
                    if pad and pad.group(1) == pad.group(2) == pad.group(3) and inner.replace(' ', '').lower() in ('db0', 'nop'):
                        return ('align', expr(pad.group(1)), 0 if inner.strip().lower() != 'nop' else 0x90)
                    return ('times', expr(count), statement(inner))
                else:
                    whole_now = True
            raise Wrong('times without what is repeated: ' + s)
        word = s.split(None, 1)[0].lower()
        rest = s[len(word):].strip()
        if word in DATA:
            items = []
            for it in split_top(rest):
                if len(it) >= 2 and it[0] in '\'"' and it[-1] == it[0]:
                    items.append(('text', it[1:-1]))
                else:
                    items.append(('expr', expr(it)))
            return ('data', DATA[word], items)
        if word in ('resb', 'resw', 'resd', 'resq'):
            return ('times', expr(rest), ('data', {'b': 1, 'w': 2, 'd': 4, 'q': 8}[word[3]], [('expr', ['0'])]))
        if word == 'align':
            return ('align', expr(split_top(rest)[0]), 0x90)
        prefix = ''
        if word in PREFIX:
            prefix = word
            word = rest.split(None, 1)[0].lower()
            rest = rest[len(word):].strip()
        return ('ins', prefix, word, [operand(o) for o in split_top(rest)] if rest else [])

    for raw in text.split('\n'):
        s = no_comment(raw).strip()
        if not s or s.startswith('%line'):
            continue
        if s.startswith('['):
            inner = s[1:s.rindex(']')].strip()
            word = inner.split(None, 1)[0].lower()
            rest = inner[len(word):].strip()
        else:
            word = s.split(None, 1)[0].lower()
            rest = s[len(word):].strip() if word in ('bits', 'default', 'section', 'segment', 'org', 'global', 'extern', 'sectalign', 'cpu') else None
            if rest is None:
                word = ''
        if word:
            if word == 'bits':
                p.bits = int(rest)
            elif word == 'org':
                p.org = rest
            elif word in ('section', 'segment'):
                parts = rest.split(None, 1)
                cur = p.section(parts[0], parts[1] if len(parts) > 1 else None)
            elif word not in ('default', 'global', 'extern', 'sectalign', 'cpu'):
                raise Wrong('a line of NASM that is not read: ' + s)
            continue
        if cur is None:
            cur = p.section('.text')
        m = re.match(r'(%s)\s*:(?!:)\s*(.*)$' % NAME, s)
        name = None
        if m and m.group(1).lower() not in REG:
            name, s = m.group(1), m.group(2).strip()
        else:
            m = re.match(r'(%s)\s+(equ|db|dw|dd|dq|resb|resw|resd|resq|times)\b' % NAME, s, re.I)
            if m and m.group(1).lower() not in PREFIX and m.group(1).lower() not in DATA and m.group(1).lower() != 'times':
                name, s = m.group(1), s[m.end(1):].strip()
        if name is not None:
            m = re.match(r'equ\b\s*(.*)$', s, re.I)
            full = whole(name)
            if m:
                cur[2].append(('equ', full, expr(m.group(1))))
                continue
            if not name.startswith('.'):
                scope = name
            p.places.add(full)
            cur[2].append(('label', full))
            if not s:
                continue
        cur[2].append(statement(s))
    p.sections = [s for s in p.sections if s[2] or s[1]]
    # the numbers with names, where they are plain numbers
    for sec in p.sections:
        for ln in sec[2]:
            if ln[0] == 'equ':
                try:
                    code = ' '.join('//' if t == '/' else (str(p.consts[t]) if t in p.consts else t) for t in ln[2])
                    if re.fullmatch(r'[\dxXa-fA-F\s()+\-*/%&|^~<>]+', code):
                        p.consts[ln[1]] = eval(code, {'__builtins__': {}})
                except Exception:
                    pass
    return p


class Writer:
    def __init__(self, p, syntax, title):
        self.p, self.syntax, self.title = p, syntax, title
        self.intel = syntax != 'gas-att'
        self.gas = syntax.startswith('gas')
        self.masm = syntax == 'masm'
        self.nasm = syntax in ('nasm', 'yasm')
        self.sec_start = '__start'
        self.doubts = 0

    # ---- names and expressions
    def name(self, n):
        if self.masm:
            n = n.replace('.', '__').replace('$', '_S_')
            if n.lower() in ('str', 'length', 'size', 'type', 'name', 'ptr', 'end', 'loop', 'stack', 'ends', 'page', 'width', 'this'):
                n += '_'
        return n

    def expr(self, toks, fold=False):
        if fold:
            try:
                code = ' '.join('//' if t == '/' else (str(self.p.consts[t]) if t in self.p.consts else t) for t in toks)
                if re.fullmatch(r'[\dxXa-fA-F\s()+\-*/%&|^~<>]+', code):
                    return str(eval(code, {'__builtins__': {}}))
            except Exception:
                pass
        words = {'fasm': {'<<': 'shl', '>>': 'shr', '%': 'mod', '&': 'and', '|': 'or', '^': 'xor', '~': 'not'},
                 'masm': {'<<': 'SHL', '>>': 'SHR', '%': 'MOD', '&': 'AND', '|': 'OR', '^': 'XOR', '~': 'NOT'}}.get(self.syntax, {})
        out = []
        for t in toks:
            if t == '$$':
                out.append('$$' if self.nasm else self.sec_start)
            elif t == '$':
                out.append('.' if self.gas else '$')
            elif t in words:
                out.append(words[t])
            elif re.fullmatch(r'0[xX][0-9a-fA-F]+', t):
                out.append('0%sh' % t[2:].upper() if self.masm else t)
            elif t[0] in '\'"':
                out.append(str(ord(t[1])) if len(t) == 3 and (self.gas or self.masm) else t)
            elif re.fullmatch(NAME, t):
                out.append(self.name(t))
            else:
                out.append(t)
        s = ' '.join(out)
        return s.replace('( ', '(').replace(' )', ')')

    def has_place(self, toks):
        if self.masm:                   # for MASM a name given by EQU is a number, whatever it was counted from
            return any(t in self.p.places for t in toks)
        return any(re.fullmatch(NAME, t) and t not in self.p.consts for t in toks if t not in ('$', '$$'))

    # ---- operands
    def mem_intel(self, o):
        _, size, rel, base, index, scale, disp = o
        parts = []
        if rel == 'rel' and base is None and index is None:
            if self.nasm:
                parts.append('rel')
            elif self.syntax == 'gas-intel':
                parts.append('rip +')
        elif rel == 'abs' and self.nasm:
            parts.append('abs')
        body = []
        if base:
            body.append(('+', base))
        if index:
            body.append(('+', index if scale == 1 else '%s*%d' % (index, scale)))
        for sg, tm in disp:
            body.append((sg, self.expr(tm)))
        text = ''
        for i, (sg, t) in enumerate(body):
            text += (t if sg == '+' else '-' + t) if i == 0 else ' %s %s' % (sg, t)
        inner = ' '.join(parts + [text]).strip()
        ptr = ''
        if size:
            ptr = ({1: 'BYTE', 2: 'WORD', 4: 'DWORD', 8: 'QWORD'}[size] + ' PTR ') if (self.masm or self.gas) else \
                {1: 'byte', 2: 'word', 4: 'dword', 8: 'qword'}[size] + ' '
        return '%s[%s]' % (ptr, inner)

    def mem_att(self, o):
        _, size, rel, base, index, scale, disp = o
        text = ''
        for i, (sg, tm) in enumerate(disp):
            t = self.expr(tm)
            text += (t if sg == '+' else '-' + t) if i == 0 else ' %s %s' % (sg, t)
        if base is None and index is None:
            return text + ('(%rip)' if rel == 'rel' else '')
        inside = '%' + base if base else ''
        if index:
            inside += ',%%%s,%d' % (index, scale)
        return '%s(%s)' % (text, inside)

    def instruction(self, prefix, m, ops):
        if not self.intel:
            return self.att(prefix, m, ops)
        out = []
        jump = m in JUMPS or (m.startswith('j') and m != 'jmp')
        for i, o in enumerate(ops):
            if o[0] == 'reg':
                out.append(o[1])
            elif o[0] == 'mem':
                if jump and o[1] is None and (self.masm or self.syntax in ('gas-intel', 'fasm')):
                    o = (o[0], self.p.bits // 8) + o[2:]
                out.append(self.mem_intel(o))
            else:
                toks, size, hint = o[1], o[2], o[3]
                if jump:
                    h = ''
                    if hint in ('short', 'near') and self.syntax != 'gas-intel':
                        h = (hint.upper() if self.masm else hint) + ' '
                    out.append(h + self.expr(toks))
                    continue
                text = self.expr(toks, fold=self.gas)
                if self.has_place(toks) and (self.masm or self.syntax == 'gas-intel') and not text.lstrip('-').isdigit():
                    if len([t for t in toks if re.fullmatch(NAME, t)]) > 1 or len(toks) > 1:
                        self.doubts += 1
                    text = 'OFFSET ' + text
                pre = ''
                if self.nasm:
                    pre = ('strict ' if hint == 'strict' else '') + ({1: 'byte ', 2: 'word ', 4: 'dword ', 8: 'qword '}[size] if size else '')
                out.append(pre + text)
        name = m
        if self.syntax == 'gas-intel' and m == 'mov' and len(ops) == 2 and ops[0][0] == 'reg' and REG[ops[0][1]] == 8 and ops[1][0] == 'imm':
            v = self.expr(ops[1][1], fold=True)
            if self.has_place(ops[1][1]) or (v.lstrip('-').isdigit() and not -2 ** 31 <= int(v) < 2 ** 32):
                name = 'movabs'
        return ((prefix + ' ') if prefix else '') + (name + ' ' + ', '.join(out)).strip()

    def att(self, prefix, m, ops):
        letter = {1: 'b', 2: 'w', 4: 'l', 8: 'q'}

        def one(o):
            if o[0] == 'reg':
                return '%' + o[1]
            if o[0] == 'mem':
                return self.mem_att(o)
            return '$' + self.expr(o[1], fold=True)

        def size_of(o):
            if o[0] == 'reg':
                return REG[o[1]] or None
            if o[0] == 'mem':
                return o[1]
            return o[2]
        pre = (prefix + ' ') if prefix else ''
        if not ops:
            return pre + ATT_NAME.get(m, m)
        if m in JUMPS or (m.startswith('j') and m != 'jmp'):
            o = ops[0]
            return pre + '%s %s' % (m, self.expr(o[1]) if o[0] == 'imm' else '*' + one(o))
        if m == 'ret':
            return 'ret ' + one(ops[0])
        xmm = any(o[0] == 'reg' and REG[o[1]] == 0 for o in ops)
        if m in ('movzx', 'movsx', 'movsxd'):
            src = size_of(ops[1]) or 1
            return '%s%s%s %s, %s' % ('movz' if m == 'movzx' else 'movs', letter[src], letter[REG[ops[0][1]]], one(ops[1]), one(ops[0]))
        if m in ('cvtsi2sd', 'cvtsi2ss'):
            return '%s%s %s, %s' % (m, letter[size_of(ops[1]) or 8], one(ops[1]), one(ops[0]))
        if m.startswith('set') or xmm or m in SSE:
            return pre + '%s %s' % (m, ', '.join(one(o) for o in reversed(ops)))
        size = size_of(ops[0]) if m in ('shl', 'shr', 'sar', 'sal', 'rol', 'ror') else None
        for o in ops:
            if size is None and o[0] == 'reg':
                size = REG[o[1]]
        for o in ops:
            if size is None and o[0] == 'mem':
                size = o[1]
        if size is None:
            size = ops[0][2] if ops[0][0] == 'imm' and ops[0][2] else (8 if m in ('push', 'pop') else None)
        name = m
        if m == 'mov' and size == 8 and ops[0][0] == 'reg' and ops[1][0] == 'imm':
            v = self.expr(ops[1][1], fold=True)
            if self.has_place(ops[1][1]) or (v.lstrip('-').isdigit() and not -2 ** 31 <= int(v) < 2 ** 31):
                name = 'movabs'
        return pre + '%s%s %s' % (name, letter.get(size, ''), ', '.join(one(o) for o in reversed(ops)))

    # ---- lines
    def data(self, size, items):
        word = {'masm': {1: 'DB', 2: 'DW', 4: 'DD', 8: 'DQ'}, 'gas': {1: '.byte', 2: '.short', 4: '.long', 8: '.quad'}}.get(
            'gas' if self.gas else self.syntax, {1: 'db', 2: 'dw', 4: 'dd', 8: 'dq'})[size]
        out = []
        run = []

        def flush():
            if run:
                out.append('%s %s' % (word, ', '.join(run)))
                del run[:]
        for kind, v in items:
            if kind == 'text':
                if self.gas:
                    flush()
                    if size == 1:
                        out.append('.ascii "%s"' % v.replace('\\', '\\\\').replace('"', '\\"'))
                    else:
                        out.append('%s %s' % (word, ', '.join(str(ord(c)) for c in v)))
                elif self.masm and "'" in v:
                    run.append('"%s"' % v)
                else:
                    run.append("'%s'" % v if "'" not in v else '"%s"' % v)
            else:
                run.append(self.expr(v))
        flush()
        return out

    def line(self, ln):
        k = ln[0]
        if k == 'label':
            return [self.name(ln[1]) + ':']
        if k == 'equ':
            n, e = self.name(ln[1]), self.expr(ln[2])
            if self.nasm:
                return ['%s equ %s' % (n, e)]
            if self.syntax == 'fasm':
                return ['%s = %s' % (n, e)]
            if self.masm:
                return ['%s EQU %s' % (n, e)]
            return ['.set %s, %s' % (n, e)]
        if k == 'data':
            return ['        ' + s for s in self.data(ln[1], ln[2])]
        if k == 'align':
            n = self.expr(ln[1], fold=True)
            what = 'db 0' if ln[2] == 0 else 'nop'
            if self.nasm:
                return ['        times (((%s) - (($-$$) %% (%s))) %% (%s)) %s' % (n, n, n, what)]
            if self.gas:
                return ['        .balign %s, %d' % (n, ln[2])]
            if self.syntax == 'fasm':
                return ['        times ((%s) - (($ - %s) mod (%s))) mod (%s) %s' % (n, self.sec_start, n, n, what)]
            return ['        DB (((%s) - (($ - %s) MOD (%s))) MOD (%s)) DUP (%s)' % (n, self.sec_start, n, n, '0' if ln[2] == 0 else '090h')]
        if k == 'times':
            count, inner = self.expr(ln[1], fold=not self.nasm and self.syntax != 'fasm'), ln[2]
            body = self.line(inner)
            if self.nasm or self.syntax == 'fasm':
                return ['        times %s %s' % (count, b.strip()) for b in body]
            if inner[0] == 'data' and len(inner[2]) == 1 and inner[2][0][0] == 'expr':
                v = self.expr(inner[2][0][1])
                if self.masm:
                    return ['        %s %s DUP (%s)' % ({1: 'DB', 2: 'DW', 4: 'DD', 8: 'DQ'}[inner[1]], count, v)]
                if v.lstrip('-').isdigit() or v.startswith('0x'):
                    return ['        .fill %s, %d, %s' % (count, inner[1], v)]
                return ['        .rept ' + count] + body + ['        .endr']      # .fill wants a number known at once
            if self.masm:
                return ['        REPEAT ' + count] + body + ['        ENDM']
            return ['        .rept ' + count] + body + ['        .endr']
        if k == 'ins':
            return ['        ' + self.instruction(ln[1], ln[2], ln[3])]
        raise Wrong('a line of no kind: %r' % (ln,))

    def text(self):
        p = self.p
        note = '#' if self.gas else ';'
        how = {'nasm': 'NASM:  nasm -f bin', 'yasm': 'YASM:  yasm -f bin', 'fasm': 'flat assembler:  fasm',
               'masm': 'Microsoft MASM (ml64); to be linked as one flat piece that begins at 0',
               'gas-intel': 'GNU as, Intel syntax (as --divide); to be linked as one flat piece that begins at 0 (ld -Ttext=0 --oformat binary)',
               'gas-att': 'GNU as, AT&T syntax (as --divide); to be linked as one flat piece that begins at 0 (ld -Ttext=0 --oformat binary)'}[self.syntax]
        out = ['%s %s' % (note, self.title), '%s written anew by pyton/asm2many.py from what py2asm wrote for NASM, for %s' % (note, how)]
        if not self.nasm:
            out.append('%s Not tried with that assembler where this was written: none but NASM was there.' % note)
        out.append('')
        if self.nasm:
            out += ['bits %d' % p.bits, 'default rel']
            if p.org is not None:
                out.append('org ' + p.org)
            for name, attrs, _ in p.sections:
                if attrs:
                    out.append('section %s %s' % (name, attrs))
        elif self.syntax == 'fasm':
            out += ['format binary', 'use%d' % p.bits, 'org ' + (p.org or '0')]
        elif self.masm:
            out += ['.code']
        else:
            out += (['.intel_syntax noprefix'] if self.syntax == 'gas-intel' else []) + ['.code%d' % p.bits, '.text']
        if not self.nasm:
            out.append(self.sec_start + ':')
        for name, attrs, lines in p.sections:
            out.append('')
            if self.nasm:
                out.append('section ' + name)
            else:
                out.append('%s the section %s of NASM%s' % (note, name, (' (' + attrs + ')') if attrs else ''))
                m = re.search(r'\balign=(\w+)', attrs or '')
                if m:
                    out += self.line(('align', [m.group(1)], 0))
            for ln in lines:
                out += self.line(ln)
        if self.masm:
            out += ['', 'END']
        return '\n'.join(out) + '\n'


def opened(path, include=()):
    """what NASM's preprocessor makes of a file: its macros and included files opened into plain lines"""
    cmd = [find_nasm(), '-E']
    for d in list(include) + [HERE + os.sep, os.path.dirname(os.path.abspath(path)) + os.sep]:
        cmd += ['-I', d if d.endswith(('/', os.sep)) else d + os.sep]
    r = subprocess.run(cmd + [path], capture_output=True, text=True, encoding='utf-8', errors='surrogateescape')
    if r.returncode != 0:
        raise Wrong('nasm -E: ' + r.stderr[:1500])
    return r.stdout


def assemble(path, out, include=()):
    cmd = [find_nasm(), '-f', 'bin']
    for d in list(include) + [HERE + os.sep, os.path.dirname(os.path.abspath(path)) + os.sep]:
        cmd += ['-I', d if d.endswith(('/', os.sep)) else d + os.sep]
    r = subprocess.run(cmd + [path, '-o', out], capture_output=True, text=True)
    if r.returncode != 0:
        raise Wrong('nasm: ' + r.stderr[:1500])
    return open(out, 'rb').read()


def tool(name):
    """where an assembler or a tool of GNU binutils is, or None"""
    import shutil
    p = shutil.which(name)
    if p:
        return p
    for d in (os.environ.get('MSYS_BIN', ''), r'C:\msys64\mingw64\bin', r'C:\msys64\ucrt64\bin', r'C:\fasm', r'C:\Program Files\fasm',
              os.environ.get('FASM_DIR', ''), os.path.join(HERE, '..', '..', 'FASM', 'win')):
        if d and os.path.exists(os.path.join(d, name + '.exe')):
            return os.path.join(d, name + '.exe')
    return None


def have(syntax):
    """is the assembler of that syntax on this machine (and, for GNU as, what makes a flat image of its work)"""
    if syntax == 'nasm':
        return True
    if syntax == 'yasm':
        return tool('yasm') is not None
    if syntax == 'fasm':
        return tool('fasm') is not None
    if syntax == 'masm':
        return False                    # ml64 makes objects for Microsoft's linker only; not tried
    return all(tool(t) for t in ('as', 'ld', 'objcopy'))


def other(syntax, src, out, bits=64, base=0, entry=None):
    """a text assembled by its own assembler into a flat image at `out`; returns '' or what went wrong"""
    def run(cmd):
        r = subprocess.run(cmd, capture_output=True, text=True)
        return '' if r.returncode == 0 else ' '.join(os.path.basename(c) for c in cmd[:1]) + ': ' + (r.stderr + r.stdout).strip()[:400]
    if syntax == 'yasm':
        return run([tool('yasm'), '-f', 'bin', src, '-o', out])
    if syntax == 'fasm':
        return run([tool('fasm'), src, out])
    obj = out + '.o'
    why = run([tool('as'), '--divide', '--64' if bits == 64 else '--32', src, '-o', obj])
    if why:
        return why
    if base == 0:                       # one piece that begins at 0: the object holds it as it is
        return run([tool('objcopy'), '-O', 'binary', '-j', '.text', obj, out])
    pe = out + '.pe'
    why = run([tool('ld'), '-m', 'i386pep' if bits == 64 else 'i386pe', '--image-base', '0', '-Ttext', hex(base)]
              + (['-e', entry] if entry else []) + ['-o', pe, obj])
    return why or run([tool('objcopy'), '-O', 'binary', '-j', '.text', pe, out])


def convert(path, syntaxes, out_base=None, include=(), check=False):
    """the file written for each syntax beside it (or at out_base); returns what was written"""
    p = read(opened(path, include))
    base = out_base or os.path.splitext(path)[0]
    made = []
    title = os.path.basename(path)
    for s in syntaxes:
        w = Writer(p, s, title)
        text = w.text()
        name = base + EXT[s]
        open(name, 'w', encoding='utf-8', errors='surrogateescape', newline='\n').write(text)
        made.append((s, name, w.doubts))
    if check:
        w = Writer(p, 'nasm', title)
        again = base + '.again.asm'
        open(again, 'w', encoding='utf-8', errors='surrogateescape', newline='\n').write(w.text())
        a = assemble(path, base + '.check1.bin', include)
        b = assemble(again, base + '.check2.bin', include)
        for f in (again, base + '.check1.bin', base + '.check2.bin'):
            os.remove(f)
        if a != b:
            n = 0
            while n < min(len(a), len(b)) and a[n] == b[n]:
                n += 1
            raise Wrong('the lines read and written back for NASM do not give the same bytes (%d and %d; the same for %d)' % (len(a), len(b), n))
        made.append(('check', '%d bytes, the same as from the original' % len(a), 0))
    return made


def main():
    ap = argparse.ArgumentParser(description='what py2asm wrote for NASM, written anew for another assembler')
    ap.add_argument('source')
    ap.add_argument('--syntax', default='all')
    ap.add_argument('-o', '--out', help='the name to write to, without its ending')
    ap.add_argument('-I', dest='include', action='append', default=[])
    ap.add_argument('--check', action='store_true')
    a = ap.parse_args()
    wanted = SYNTAXES if a.syntax == 'all' else tuple(a.syntax.split(','))
    for s in wanted:
        if s not in SYNTAXES:
            sys.exit('asm2many: the syntaxes are ' + ', '.join(SYNTAXES))
    try:
        for s, name, doubts in convert(a.source, wanted, a.out, a.include, a.check):
            print('%-10s %s%s' % (s, name, ('   (%d operand(s) made of several places: to be looked at)' % doubts) if doubts else ''))
    except Wrong as e:
        sys.exit('asm2many: ' + str(e))
    return 0


if __name__ == '__main__':
    sys.exit(main())
