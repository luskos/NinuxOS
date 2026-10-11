#!/usr/bin/env python3
# asm.py - the assembler of NinuxOS for x86: it reads what NASM reads and makes the bytes NASM makes.
#
#   python pyton/asm.py prog.asm -o prog.bin [-I folder] [-D NAME[=text]] [--map file]
#   import asm;  code, names = asm.assemble_file(path, include=[...], define=[...])
#
# So that nothing of the system leans on an assembler fetched from somewhere: py2asm's programs with
# their runtime, the kernel, its suits and the boot sector are all written in NASM's syntax, and this
# file turns that text into a flat image (what `nasm -f bin` does) by itself. Three steps:
#   opened()    the preprocessor: %include, %define (with or without arguments), %macro with %1 and
#               %%names, %ifdef / %ifndef / %else / %endif
#   parse()     every line into what it is: a name of a place, a number with a name, data, a
#               directive, an instruction with its operands
#   assemble()  passes over the lines until no place moves any more; an instruction is packed by the
#               first form of the table below that fits, in NASM's order, so the short forms are
#               chosen where NASM chooses them (a jump of two bytes, a number of one byte, mov eax
#               for a small number into rax ...)
# The proof is test/asm/run_asm.py: the same bytes as NASM, for every source of the project.
#
# What is not read is refused with a line that says so; nothing is quietly done differently.

import os
import re
import struct
import sys

M64 = (1 << 64) - 1


class Wrong(Exception):
    pass


# ---------------------------------------------------------------- the preprocessor

NAME = r'[A-Za-z_.?@][\w.?@$#~]*'
WORDS = re.compile(r"'[^']*'|\"[^\"]*\"|;.*|" + NAME)


def no_comment(line):
    if ';' not in line:
        return line
    quote = ''
    for i, ch in enumerate(line):
        if quote:
            if ch == quote:
                quote = ''
        elif ch in '\'"':
            quote = ch
        elif ch == ';':
            return line[:i]
    return line


def split_top(s, sep=','):
    """the pieces of s between separators that lie outside quotes and brackets"""
    out, depth, quote, cur = [], 0, '', ''
    for ch in s:
        if quote:
            cur += ch
            if ch == quote:
                quote = ''
        elif ch in '\'"':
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


def opened(path, include=(), define=()):
    """the lines of a source with its macros and included files opened: [(text, file, line)]"""
    defines = {}                        # a name -> (its arguments or None, its text)
    macros = {}                         # a name -> (how many arguments, its lines)
    for d in define:
        n, _, v = d.partition('=')
        defines[n] = (None, v)
    out = []
    count = [0]

    def expand(line, depth=0):
        if not defines or depth > 30:
            return line
        hit = [False]

        def one(m):
            w = m.group(0)
            if w[0] in '\'";' or w not in defines:
                return w
            args, text = defines[w]
            if args is not None:        # taken with its brackets, below
                return w
            hit[0] = True
            return text
        line = WORDS.sub(one, line)
        for n, (args, text) in defines.items():
            if args is None or n + '(' not in line:
                continue
            at = line.find(n + '(')
            while at >= 0:
                if at and re.match(r'[\w.?@$#~]', line[at - 1]):
                    at = line.find(n + '(', at + 1)
                    continue
                end, deep = at + len(n), 0
                while end < len(line):
                    deep += (line[end] == '(') - (line[end] == ')')
                    end += 1
                    if deep == 0:
                        break
                given = split_top(line[at + len(n) + 1:end - 1])
                if len(given) != len(args):
                    raise Wrong('%s takes %d argument(s)' % (n, len(args)))
                body = re.sub(NAME, lambda m: given[args.index(m.group(0))] if m.group(0) in args else m.group(0), text)
                line = line[:at] + body + line[end:]
                hit[0] = True
                at = line.find(n + '(', at + len(body))
        return expand(line, depth + 1) if hit[0] else line

    def find(name, folder):
        for d in [folder] + list(include):
            p = os.path.join(d, name)
            if os.path.exists(p):
                return p
        raise Wrong('the file %s is not found' % name)

    def feed(lines, file, folder, first=1):
        live = []                       # for every open %if: [is this part read, was a part read, is the outside read]
        making = None                   # the macro being written down: [name, how many arguments, lines]
        for no, raw in enumerate(lines, first):
            s = raw.strip()
            if making is not None:
                if s.lower().startswith('%endmacro'):
                    macros[making[0]] = (making[1], making[2])
                    making = None
                else:
                    making[2].append(raw)
                continue
            if s.startswith('%') and not s.startswith('%%'):
                word = s.split(None, 1)[0].lower()
                rest = no_comment(s[len(word):]).strip()
                on = all(x[0] for x in live)
                if word in ('%ifdef', '%ifndef'):
                    yes = (rest.split()[0] in defines) == (word == '%ifdef')
                    live.append([on and yes, yes, on])
                elif word == '%else':
                    live[-1][0] = live[-1][2] and not live[-1][1]
                elif word == '%endif':
                    live.pop()
                elif not on:
                    pass
                elif word == '%define' or word == '%xdefine':
                    m = re.match(r'(%s)(\(([^)]*)\))?\s*(.*)$' % NAME, rest)
                    if not m:
                        raise Wrong('%s(%d): a %%define that is not read: %s' % (file, no, s))
                    args = [a.strip() for a in m.group(3).split(',')] if m.group(2) else None
                    defines[m.group(1)] = (args, m.group(4))
                elif word == '%undef':
                    defines.pop(rest, None)
                elif word == '%include':
                    p = find(expand(rest).strip().strip('"\''), folder)
                    with open(p, encoding='utf-8', errors='surrogateescape') as f:
                        feed(f.read().split('\n'), p, os.path.dirname(os.path.abspath(p)))
                elif word == '%macro':
                    parts = rest.split()
                    if len(parts) != 2 or not parts[1].isdigit():
                        raise Wrong('%s(%d): a %%macro that is not read: %s' % (file, no, s))
                    making = [parts[0], int(parts[1]), []]
                else:
                    raise Wrong('%s(%d): a line for the preprocessor that is not read: %s' % (file, no, s))
                continue
            if live and not all(x[0] for x in live):
                continue
            if not s or s[0] == ';':
                continue
            line = expand(raw)
            m = re.match(r'\s*(?:(%s):\s*)?(%s)(.*)$' % (NAME, NAME), line) if macros else None
            if m and m.group(2) in macros:
                n, body = macros[m.group(2)]
                given = split_top(no_comment(m.group(3)).strip())
                if len(given) != n:
                    raise Wrong('%s(%d): %s takes %d argument(s)' % (file, no, m.group(2), n))
                count[0] += 1
                mark = '..@%d.' % count[0]
                text = '\n'.join(body)
                text = re.sub(r'%%(\w+)', lambda mm: mark + mm.group(1), text)
                text = re.sub(r'%(\d)', lambda mm: given[int(mm.group(1)) - 1], text)
                if m.group(1):
                    out.append((m.group(1) + ':', file, no))
                feed(text.split('\n'), file, folder, no)
                # the lines of a macro carry the number of the line that asked for it
                continue
            out.append((line, file, no))
        if live or making:
            raise Wrong('%s: an %%if or a %%macro is left open' % file)

    with open(path, encoding='utf-8', errors='surrogateescape') as f:
        feed(f.read().split('\n'), path, os.path.dirname(os.path.abspath(path)))
    return out


# ---------------------------------------------------------------- reading a line

REG = {}                                # a register -> ('r', its kind, its size, its number, 0 | 1 ah..bh | 2 spl..dil)
for _i, _n in enumerate('ax cx dx bx sp bp si di'.split()):
    REG['r' + _n], REG['e' + _n], REG[_n] = ('r', 'g', 64, _i, 0), ('r', 'g', 32, _i, 0), ('r', 'g', 16, _i, 0)
for _i, _n in enumerate('al cl dl bl ah ch dh bh'.split()):
    REG[_n] = ('r', 'g', 8, _i, 1 if _i >= 4 else 0)
for _i, _n in enumerate('spl bpl sil dil'.split()):
    REG[_n] = ('r', 'g', 8, _i + 4, 2)
for _i in range(8, 16):
    REG['r%d' % _i], REG['r%dd' % _i], REG['r%dw' % _i] = ('r', 'g', 64, _i, 0), ('r', 'g', 32, _i, 0), ('r', 'g', 16, _i, 0)
    REG['r%db' % _i] = REG['r%dl' % _i] = ('r', 'g', 8, _i, 0)
for _i, _n in enumerate('es cs ss ds fs gs'.split()):
    REG[_n] = ('r', 's', 16, _i, 0)
for _i in range(16):
    REG['cr%d' % _i], REG['dr%d' % _i], REG['xmm%d' % _i] = ('r', 'c', 0, _i, 0), ('r', 'd', 0, _i, 0), ('r', 'x', 128, _i, 0)
for _i in range(8):
    REG['mm%d' % _i], REG['st%d' % _i] = ('r', 'm', 64, _i, 0), ('r', 'f', 80, _i, 0)

REGNAME = {}                            # a register -> its name as NASM sorts registers
for _n, _r in REG.items():
    REGNAME.setdefault(_r, _n.upper())
SUMMED = [False]                        # were two numbers added while the last address was read

SIZEWORD = {'byte': 8, 'word': 16, 'dword': 32, 'qword': 64, 'tword': 80, 'oword': 128}
PREFIX = {'lock': 0xF0, 'rep': 0xF3, 'repe': 0xF3, 'repz': 0xF3, 'repne': 0xF2, 'repnz': 0xF2}
SEGBYTE = {0: 0x26, 1: 0x2E, 2: 0x36, 3: 0x3E, 4: 0x64, 5: 0x65}
DATA = {'db': 1, 'dw': 2, 'dd': 4, 'dq': 8}
RES = {'resb': 1, 'resw': 2, 'resd': 4, 'resq': 8}
DIRECTIVE = ('bits', 'use16', 'use32', 'use64', 'default', 'org', 'section', 'segment', 'global', 'extern', 'cpu', 'map')

TOKEN = re.compile(r"\s*(?:(\d+\.\d*(?:[eE][-+]?\d+)?)|(0[xX][0-9a-fA-F_]+|[0-9][0-9a-fA-F_]*[hH]\b|0[bB][01_]+|[01][01_]*[bB]\b"
                   r"|[0-7]+[oOqQ]\b|\d[\d_]*)|('[^']*'|\"[^\"]*\")|(%s)|(\$\$|\$|<<|>>|//|%%%%|[-+*/%%&|^~!()\[\]:,]))" % NAME)


def tokens(s):
    """a text of operands cut into (kind, value): n number, f fraction, t text, w word, o sign"""
    out, at = [], 0
    s = s.rstrip()
    while at < len(s):
        m = TOKEN.match(s, at)
        if not m:
            raise Wrong('a piece that is not read: %r' % s[at:])
        at = m.end()
        if m.group(2):
            t = m.group(2).replace('_', '').lower()
            if t.startswith('0x'):
                v = int(t, 16)
            elif t[-1] == 'h':
                v = int(t[:-1], 16)
            elif t.startswith('0b'):
                v = int(t[2:], 2)
            elif t[-1] == 'b':
                v = int(t[:-1], 2)
            elif t[-1] in 'oq':
                v = int(t[:-1], 8)
            else:
                v = int(t)
            out.append(('n', v))
        elif m.group(1):
            out.append(('f', float(m.group(1))))
        elif m.group(3):
            out.append(('t', m.group(3)[1:-1]))
        elif m.group(4):
            out.append(('w', m.group(4)))
        else:
            out.append(('o', m.group(5)))
    return out


def fold(op, x, y):
    if op == '+':
        return x + y
    if op == '-':
        return x - y
    if op == '*':
        return x * y
    if op == '<<':
        return (x << y) & M64 if 0 <= y < 64 else 0
    if op == '>>':
        return (x & M64) >> y if 0 <= y < 64 else 0
    if op == '&':
        return x & y
    if op == '|':
        return x | y
    if op == '^':
        return x ^ y
    if y == 0:
        raise Wrong('a division by nought')
    if op == '/':
        return (x & M64) // (y & M64)
    if op == '%':
        return (x & M64) % (y & M64)
    if op == '//':
        return abs(x) // abs(y) * (1 if (x < 0) == (y < 0) else -1)
    if op == '%%':
        return abs(x) % abs(y) * (1 if x >= 0 else -1)
    raise Wrong('a sign that is not known: ' + op)


LEVELS = (('|',), ('^',), ('&',), ('<<', '>>'), ('+', '-'), ('*', '/', '//', '%', '%%'))


def expression(toks, at, scope, level=0):
    """tokens from `at` read as an expression: (its tree, where it ends). A tree is ('n', number)
    ('s', name) ('h',) here ('H',) the beginning of the section ('u', sign, tree) ('b', sign, tree, tree)"""
    if level == len(LEVELS):
        if at >= len(toks):
            raise Wrong('an expression that ends too early')
        k, v = toks[at]
        if k == 'n':
            return ('n', v), at + 1
        if k == 'f':
            return ('f', v), at + 1
        if k == 't':
            if len(v) > 8:
                raise Wrong('a text of more than eight letters as a number: %r' % v)
            return ('n', int.from_bytes(v.encode('latin-1', errors='replace'), 'little')), at + 1
        if k == 'w':
            if v.lower() in REG or v.lower() in SIZEWORD:
                raise Wrong('%s stands where a number is expected' % v)
            if v[0] == '.' and v[:2] != '..':
                v = scope + v
            return ('s', v), at + 1
        if v == '$':
            return ('h',), at + 1
        if v == '$$':
            return ('H',), at + 1
        if v == '(':
            a, at = expression(toks, at + 1, scope)
            if at >= len(toks) or toks[at] != ('o', ')'):
                raise Wrong('a bracket that is not closed')
            return a, at + 1
        if v in ('-', '+', '~', '!'):
            a, at = expression(toks, at + 1, scope, level)
            if a[0] == 'n':
                return ('n', -a[1] if v == '-' else a[1] if v == '+' else ~a[1] if v == '~' else int(not a[1])), at
            if a[0] == 'f' and v in '-+':
                return ('f', -a[1] if v == '-' else a[1]), at
            return (a if v == '+' else ('u', v, a)), at
        raise Wrong('%s stands where a number is expected' % v)
    a, at = expression(toks, at, scope, level + 1)
    while at < len(toks) and toks[at][0] == 'o' and toks[at][1] in LEVELS[level]:
        op = toks[at][1]
        b, at = expression(toks, at + 1, scope, level + 1)
        if op in '+-' and a != ('n', 0) and b != ('n', 0) and (a[0] != 'n' or b[0] != 'n' or fold(op, a[1], b[1])):
            SUMMED[0] = True
        a = ('n', fold(op, a[1], b[1])) if a[0] == 'n' and b[0] == 'n' else ('b', op, a, b)
    return a, at


def whole(toks, scope):
    a, at = expression(toks, 0, scope)
    if at != len(toks):
        raise Wrong('something is left after an expression: %r' % (toks[at][1],))
    return a


def operand(text, scope):
    """one operand: ('r', kind, size, number, flag)  ('m', size, segment, base, index, scale, distance, rel, far)
    ('i', tree, size, strict, hint)  ('F', tree of the segment, tree of the place, size)"""
    toks = tokens(text)
    size, strict, hint, at = None, False, None, 0
    while at < len(toks) and toks[at][0] == 'w':
        w = toks[at][1].lower()
        if w in SIZEWORD:
            size = SIZEWORD[w]
        elif w == 'strict':
            strict = True
        elif w in ('short', 'near', 'far'):
            hint = w
        elif w not in ('ptr', 'to'):
            break
        at += 1
    toks = toks[at:]
    if not toks:
        raise Wrong('an operand with nothing in it: ' + text)
    if toks[0] == ('o', '['):
        if toks[-1] != ('o', ']'):
            raise Wrong('an address that is not closed: ' + text)
        toks = toks[1:-1]
        rel = seg = base = index = None
        scale, split = 1, True
        while toks and toks[0][0] == 'w' and toks[0][1].lower() in ('rel', 'abs', 'byte', 'word', 'dword', 'qword', 'nosplit'):
            w = toks[0][1].lower()
            if w in ('rel', 'abs'):
                rel = w
            elif w == 'nosplit':
                split = False
            else:
                raise Wrong('a size inside an address is not read: ' + text)
            toks = toks[1:]
        if len(toks) > 1 and toks[1] == ('o', ':') and toks[0][0] == 'w' and REG.get(toks[0][1].lower(), ' x')[1] == 's':
            seg = REG[toks[0][1].lower()][3]
            toks = toks[2:]
        terms, term, sign, depth = [], [], 1, 0
        if any(t[0] == 'o' and t[1] in ('|', '^', '&', '<<', '>>') for t in toks):
            terms = [(1, toks)]
        else:
            for t in toks + [('o', '+')]:
                if t[0] == 'o' and t[1] in '+-' and depth == 0:
                    if term:
                        terms.append((sign, term))
                        sign, term = (1 if t[1] == '+' else -1), []
                    elif t[1] == '-':
                        sign = -sign
                else:
                    depth += (t == ('o', '(')) - (t == ('o', ')'))
                    term.append(t)
        # NASM's way of choosing which register is the base, kept to the letter (the bytes depend on it):
        # the registers are taken in the order of their names; the first written is wished for as the base
        # unless it was multiplied; and once two numbers were added in the address, the wish is forgotten
        disp, regs, wish, kind = None, {}, None, ''
        SUMMED[0] = False
        for sign, term in terms:
            r = [REG.get(t[1].lower()) if t[0] == 'w' else None for t in term]
            if len(term) == 1 and r[0]:
                reg, n = r[0], sign
            elif len(term) == 3 and term[1] == ('o', '*') and (r[0] or r[2]):
                reg, n = (r[0], term[2]) if r[0] else (r[2], term[0])
                if n[0] != 'n':
                    raise Wrong('a register is multiplied by a plain number: ' + text)
                n = n[1] * sign
            else:
                if any(r):
                    raise Wrong('a register where it cannot stand in an address: ' + text)
                a = whole(term, scope)
                if sign < 0:
                    a = ('n', -a[1]) if a[0] == 'n' else ('u', '-', a)
                if disp is None:
                    disp = a
                else:
                    disp = ('n', disp[1] + a[1]) if disp[0] == 'n' and a[0] == 'n' else ('b', '+', disp, a)
                    if disp != ('n', 0):
                        SUMMED[0] = True
                continue
            if wish is None:
                wish, kind = reg, 'base'
            if len(term) == 3 and reg == wish and kind == 'base':
                kind = 'not base'
            if reg in regs:
                SUMMED[0] = True
            regs[reg] = regs.get(reg, 0) + n
        if SUMMED[0]:
            kind = 'summed'
        for reg in sorted((r for r in regs if regs[r]), key=lambda r: REGNAME[r]):
            if base is None and index is None and regs[reg] == 1:
                base = reg
            elif index is None and (base is not None or regs[reg] != 1):
                index, scale = reg, regs[reg]
            elif base is None and regs[reg] == 1:
                base = reg
            else:
                raise Wrong('these registers do not make an address: ' + text)
        if scale == 1 and base and index and ((wish == base and kind == 'not base') or (wish == index and kind == 'base')):
            base, index = index, base
        if base is None and index and scale == 1:
            base, index = index, None
        if base is None and index and ((scale == 2 and index[3] != 4 and (split or kind == 'summed')) or scale in (3, 5, 9)):
            base, scale = index, scale - 1
        if scale not in (1, 2, 4, 8):
            raise Wrong('a register is multiplied by 1, 2, 4 or 8: ' + text)
        for r in (base, index):
            if r and (r[1] != 'g' or r[2] == 8):
                raise Wrong('a register that cannot hold an address: ' + text)
        if base and index and base[2] != index[2]:
            raise Wrong('registers of two sizes in one address: ' + text)
        return ('m', size, seg, base, index, scale, disp, rel, hint == 'far')
    if len(toks) == 1 and toks[0][0] == 'w' and toks[0][1].lower() in REG:
        return REG[toks[0][1].lower()]
    depth = 0
    for i, t in enumerate(toks):
        depth += (t == ('o', '(')) - (t == ('o', ')'))
        if t == ('o', ':') and depth == 0:
            rest = toks[i + 1:]
            while rest and rest[0][0] == 'w' and rest[0][1].lower() in SIZEWORD:
                size = SIZEWORD[rest[0][1].lower()]
                rest = rest[1:]
            return ('F', whole(toks[:i], scope), whole(rest, scope), size)
    return ('i', whole(toks, scope), size, strict, hint)


def steady(o):
    """does an operand say the same wherever the instruction lies and whatever the names are"""
    if o[0] == 'i':
        return o[1][0] == 'n'
    if o[0] == 'm':
        return (o[6] is None or o[6][0] == 'n') and (o[3] is not None or o[4] is not None)
    return o[0] == 'r'


def statement(s, scope):
    """one line without its name: a tuple (see assemble for the kinds)"""
    word = s.split(None, 1)[0].lower()
    rest = s[len(word):].strip()
    if word == 'times':
        at = 0                          # the count ends where a word that begins a statement stands
        while at < len(rest):
            m = TOKEN.match(rest, at)
            if not m:
                break
            if m.group(4) and at and (m.group(4).lower() in TABLE or m.group(4).lower() in PSEUDO):
                return ('times', whole(tokens(rest[:m.start(4)]), scope), statement(rest[m.start(4):], scope))
            at = m.end()
        raise Wrong('times without what is repeated: ' + s)
    if word in DATA:
        items = []
        for it in split_top(rest):
            u = re.fullmatch(r'''__utf16(?:le)?__\(\s*(['"])(.*)\1\s*\)''', it)
            if u:
                items.append(u.group(2).encode('utf-16-le'))
            elif len(it) >= 2 and it[0] in '\'"' and it[-1] == it[0] and it.count(it[0]) == 2:
                items.append(it[1:-1].encode('utf-8', errors='surrogateescape'))
            else:
                items.append(whole(tokens(it), scope))
        if not items:
            raise Wrong('data with nothing in it: ' + s)
        return ('data', DATA[word], items)
    if word in RES:
        return ('times', whole(tokens(rest), scope), ('data', RES[word], [('n', 0)]))
    if word == 'align':
        parts = split_top(rest)
        n = '(' + parts[0] + ')'
        return ('times', whole(tokens('((%s - (($-$$) %% %s)) %% %s)' % (n, n, n)), scope), statement(parts[1] if len(parts) > 1 else 'nop', scope))
    if word == 'incbin':
        parts = split_top(rest)
        return ('incbin', parts[0].strip('"\''), [whole(tokens(p), scope) for p in parts[1:]])
    prefix = []
    while word in PREFIX or word in ('o16', 'o32', 'a16', 'a32'):
        prefix.append(word)
        if not rest:
            return ['ins', prefix, '', [], None, None, False]
        word = rest.split(None, 1)[0].lower()
        rest = rest[len(word):].strip()
    if word not in TABLE:
        raise Wrong('an instruction that is not known: ' + word)
    ops = [operand(o, scope) for o in split_top(rest)] if rest else []
    still = all(steady(o) for o in ops) and not any(o[0] == 'i' for o in ops if word in BRANCH)
    return ['ins', prefix, word, ops, None, None, still]


def parse(lines):
    """the opened lines read: [(statement, file, line)]. A statement is ('label', name) ('equ', name, tree)
    ('bits', n) ('rel', yes) ('org', tree) ('section', name, {what is said of it}) ('data', size, items)
    ('times', tree, statement) ('incbin', file, trees) or a list ['ins', prefixes, name, operands, ...]"""
    out = []
    scope = ['']

    def one(text):
        s = no_comment(text).strip()
        if not s:
            return
        if s[0] == '[' and s[-1] == ']' and re.match(r'\[\s*[A-Za-z]', s):
            s = s[1:-1].strip()
            if s.split(None, 1)[0].lower() not in DIRECTIVE:
                raise Wrong('a line in brackets that is not read: ' + s)
        m = re.match(r'(%s)\s*(:?)' % NAME, s)
        if m and not m.group(2) and m.group(1).lower() in DIRECTIVE:
            word, rest = m.group(1).lower(), s[m.end():].strip()
            if word == 'bits':
                yield ('bits', int(rest))
            elif word[:3] == 'use':
                yield ('bits', int(word[3:]))
            elif word == 'default':
                yield ('rel', rest.lower() == 'rel')
            elif word == 'org':
                yield ('org', whole(tokens(rest), ''))
            elif word in ('section', 'segment'):
                parts = rest.split()
                said = {}
                for p in parts[1:]:
                    k, _, v = p.partition('=')
                    said[k.lower()] = v
                yield ('section', parts[0], said)
            return
        if m and (m.group(2) or (m.group(1).lower() not in TABLE and m.group(1).lower() not in PSEUDO)):
            name, s = m.group(1), s[m.end():].strip()
            if name.lower() in REG:
                raise Wrong('a register stands where a line begins: ' + name)
            full = scope[0] + name if name[0] == '.' and name[:2] != '..' else name
            e = re.match(r'equ\b\s*(.*)$', s, re.I)
            if e:
                yield ('equ', full, whole(tokens(e.group(1)), scope[0]))
                return
            if name[0] != '.':
                scope[0] = name
            yield ('label', full)
            if not s:
                return
        yield statement(s, scope[0])

    for text, file, no in lines:
        try:
            for st in one(text):
                out.append((st, file, no))
        except Wrong as e:
            raise Wrong('%s(%d): %s\n    %s' % (file, no, e, text.strip()))
    return out


# ---------------------------------------------------------------- the forms of the instructions

TABLE = {}                              # a name -> its forms, in the order they are tried
PSEUDO = ('times', 'db', 'dw', 'dd', 'dq', 'resb', 'resw', 'resd', 'resq', 'align', 'incbin', 'equ') + tuple(PREFIX) + ('o16', 'o32', 'a16', 'a32')
CLASS = {'m': ('M', 0), 'mu': ('MU',), 'i32s': ('I32S',), 'iz': ('IZ',), 's8': ('S8',), 'u32': ('U32',), 's32': ('S32',), '1': ('ONE',),
         'rel8': ('REL8',), 'relv': ('RELV',), 'sreg': ('K', 's'), 'cr': ('K', 'c'), 'dr': ('K', 'd'), 'x': ('K', 'x'),
         'mm': ('K', 'm'), 'st': ('K', 'f'), 'xm': ('XM', 0), 'far': ('FAR',), 'mfar': ('MFAR',),
         'al': ('FIX', 'g', 8, 0), 'cl': ('FIX', 'g', 8, 1), 'ax': ('FIX', 'g', 16, 0), 'dx': ('FIX', 'g', 16, 2),
         'eax': ('FIX', 'g', 32, 0), 'rax': ('FIX', 'g', 64, 0), 'st0': ('FIX', 'f', 80, 0)}
for _n in (8, 16, 32, 64, 80):
    CLASS['r%d' % _n], CLASS['rm%d' % _n], CLASS['m%d' % _n] = ('R', _n), ('RM', _n), ('M', _n)
    CLASS['i%d' % _n], CLASS['xm%d' % _n], CLASS['moffs%d' % _n] = ('I', _n), ('XM', _n), ('MOFFS', _n)
for _i, _n in enumerate('es cs ss ds fs gs'.split()):
    CLASS[_n] = ('FIX', 's', 16, _i)
VSIZE = {16: {'rv': 'r16', 'rmv': 'rm16', 'mv': 'm16', 'acv': 'ax', 'iv': 'i16', 'moffsv': 'moffs16'},
         32: {'rv': 'r32', 'rmv': 'rm32', 'mv': 'm32', 'acv': 'eax', 'iv': 'i32', 'moffsv': 'moffs32'},
         64: {'rv': 'r64', 'rmv': 'rm64', 'mv': 'm64', 'acv': 'rax', 'iv': 'i32s', 'moffsv': 'moffs64'}}
IMMS = ('I', 'S8', 'U32', 'S32', 'ONE', 'I32S', 'IZ', 'REL8', 'RELV')
BRANCH = set()                          # the instructions whose number is a place to go to


def form(names, pattern, enc):
    """forms written down: names, the kinds of the operands, and how the bytes are made:
    two hex digits a byte; p66 pF2 pF3 a byte that goes before everything; W the wide mark;
    /r the first operand in the middle of the byte of operands and the second as register-or-memory, /m the
    other way round, /rr the first as both, /0../7 that digit with the first register-or-memory;
    +r a register added to the last byte; ib iw id iq iv iz a number; cb cv a distance to a place;
    far a place with its segment; mo a bare address;
    o16 o32 o64 the size of the operation; d64: 64 bits wide by itself in long mode; dz: of the mode's own
    size; x64 only in long mode; n64 not in long mode; A16 A32 the size of the address it counts with"""
    pats = pattern.split(',') if pattern else []
    for v in ((16, 32, 64) if any(p in VSIZE[16] for p in pats) else (None,)):
        cls = tuple(CLASS[VSIZE[v].get(p, p) if v else p] for p in pats)
        opsize, flags, steps, dyn = v, set(), [], []
        if 'moffsv' in pats and v == 64:
            continue
        rm = next((i for i, c in enumerate(cls) if c[0] in ('RM', 'M', 'MU', 'XM', 'MFAR')), None)
        if rm is None:
            rm = next((i for i, c in enumerate(cls) if c[0] in ('R', 'K')), None)
        plus = next((i for i, c in enumerate(cls) if c[0] == 'R' or c == ('K', 'f')), None)
        imm = next((i for i, c in enumerate(cls) if c[0] in IMMS), None)
        for t in enc.split():
            if re.fullmatch('[0-9A-F]{2}', t):
                if steps and steps[-1][0] == 'b':
                    steps[-1] = ('b', steps[-1][1] + bytes([int(t, 16)]))
                else:
                    steps.append(('b', bytes([int(t, 16)])))
            elif t[0] == 'p':
                steps.append(('p', int(t[1:], 16)))
            elif t == 'W':
                steps.append(('W', None))
            elif t in ('/r', '/m', '/rr'):
                steps.append(('mr', {'/r': (0, 1), '/m': (1, 0), '/rr': (0, 0)}[t]))
            elif t[0] == '/':
                steps.append(('md', (int(t[1]), rm)))
            elif t == '+r':
                steps.append(('+r', plus))
            elif t in ('ib', 'iw', 'id', 'iq'):
                steps.append(('i', (imm, {'b': 1, 'w': 2, 'd': 4, 'q': 8}[t[1]])))
            elif t == 'iv':
                steps.append(('i', (imm, 2 if v == 16 else 4)))
            elif t == 'iz':
                steps.append(('i', (imm, 0)))
            elif t == 'cb':
                steps.append(('c', (imm, 1)))
            elif t == 'cv':
                steps.append(('c', (imm, 0)))
            elif t == 'far':
                steps.append(('far', 0))
            elif t == 'mo':
                steps.append(('mo', next(i for i, c in enumerate(cls) if c[0] == 'MOFFS')))
            elif t in ('o16', 'o32', 'o64'):
                opsize = int(t[1:])
            else:
                flags.add(t)
        for i, c in enumerate(cls):
            if c[0] in ('S8', 'U32', 'S32', 'ONE'):
                dyn.append((i, c[0]))
        tied = frozenset(c[1] if c[0] == 'R' else c[2] for c in cls if c[0] == 'R' or (c[0] == 'FIX' and c[1] == 'g'))
        memsize = next((c[1] for c in cls if c[0] in ('RM', 'M', 'XM', 'MOFFS')), None)
        for n in names.split():
            TABLE.setdefault(n, []).append((cls, tuple(steps), opsize, frozenset(flags), tied, memsize, tuple(dyn)))
            if imm is not None and cls[imm][0] in ('REL8', 'RELV'):
                BRANCH.add(n)


def _table():
    for n, name in enumerate('add or adc sbb and sub xor cmp'.split()):
        b = n * 8
        form(name, 'rm8,r8', '%02X /m' % b)
        form(name, 'rmv,rv', '%02X /m' % (b + 1))
        form(name, 'r8,m8', '%02X /r' % (b + 2))
        form(name, 'rv,mv', '%02X /r' % (b + 3))
        form(name, 'rmv,s8', '83 /%d ib' % n)
        form(name, 'al,i8', '%02X ib' % (b + 4))
        form(name, 'acv,iv', '%02X iv' % (b + 5))
        form(name, 'rm8,i8', '80 /%d ib' % n)
        form(name, 'rmv,iv', '81 /%d iv' % n)
    form('mov', 'm,sreg', '8C /m')
    form('mov', 'r16,sreg', '8C /m o16')
    form('mov', 'r32,sreg', '8C /m o32')
    form('mov', 'r64,sreg', '8C /m x64')
    form('mov', 'sreg,m', '8E /r')
    form('mov', 'sreg,r16', '8E /r')
    form('mov', 'sreg,r32', '8E /r')
    form('mov', 'sreg,r64', '8E /r x64')
    form('mov', 'al,moffs8', 'A0 mo')
    form('mov', 'acv,moffsv', 'A1 mo')
    form('mov', 'moffs8,al', 'A2 mo')
    form('mov', 'moffsv,acv', 'A3 mo')
    form('mov', 'r32,cr', '0F 20 /m n64')
    form('mov', 'r64,cr', '0F 20 /m x64')
    form('mov', 'cr,r32', '0F 22 /r n64')
    form('mov', 'cr,r64', '0F 22 /r x64')
    form('mov', 'r32,dr', '0F 21 /m n64')
    form('mov', 'r64,dr', '0F 21 /m x64')
    form('mov', 'dr,r32', '0F 23 /r n64')
    form('mov', 'dr,r64', '0F 23 /r x64')
    form('mov', 'rm8,r8', '88 /m')
    form('mov', 'rmv,rv', '89 /m')
    form('mov', 'r8,m8', '8A /r')
    form('mov', 'rv,mv', '8B /r')
    form('mov', 'r8,i8', 'B0 +r ib')
    form('mov', 'r16,i16', 'B8 +r iw o16')
    form('mov', 'r32,i32', 'B8 +r id o32')
    form('mov', 'r64,u32', 'B8 +r id o32 x64')
    form('mov', 'r64,s32', 'C7 /0 id o64')
    form('mov', 'r64,i64', 'B8 +r iq o64')
    form('mov', 'rm8,i8', 'C6 /0 ib')
    form('mov', 'rmv,iv', 'C7 /0 iv')
    form('test', 'rm8,r8', '84 /m')
    form('test', 'rmv,rv', '85 /m')
    form('test', 'r8,m8', '84 /r')
    form('test', 'rv,mv', '85 /r')
    form('test', 'al,i8', 'A8 ib')
    form('test', 'acv,iv', 'A9 iv')
    form('test', 'rm8,i8', 'F6 /0 ib')
    form('test', 'rmv,iv', 'F7 /0 iv')
    form('xchg', 'eax,eax', '87 C0 x64')
    form('xchg', 'acv,rv', '90 +r')
    form('xchg', 'rv,acv', '90 +r')
    form('xchg', 'r8,m8', '86 /r')
    form('xchg', 'r8,r8', '86 /r')
    form('xchg', 'rv,mv', '87 /r')
    form('xchg', 'rv,rv', '87 /r')
    form('xchg', 'm8,r8', '86 /m')
    form('xchg', 'mv,rv', '87 /m')
    form('lea', 'rv,m', '8D /r')
    form('push', 'rv', '50 +r d64')
    form('push', 'm', 'FF /6 dz')
    form('push', 'rmv', 'FF /6 d64')
    form('push', 's8', '6A ib dz')
    form('push', 'iz', '68 iz dz')
    form('push', 'i16', '68 iw o16')
    form('push', 'i32', '68 id o32 n64')
    form('pop', 'rv', '58 +r d64')
    form('pop', 'm', '8F /0 dz')
    form('pop', 'rmv', '8F /0 d64')
    for i, (s, a, b) in enumerate((('es', '06 n64', '07 n64'), ('cs', '0E n64', ''), ('ss', '16 n64', '17 n64'), ('ds', '1E n64', '1F n64'),
                                   ('fs', '0F A0', '0F A1'), ('gs', '0F A8', '0F A9'))):
        form('push', s, a)
        if b:
            form('pop', s, b)
    form('inc', 'r16', '40 +r o16 n64')
    form('inc', 'r32', '40 +r o32 n64')
    form('dec', 'r16', '48 +r o16 n64')
    form('dec', 'r32', '48 +r o32 n64')
    for n, name in enumerate('inc dec'.split()):
        form(name, 'rm8', 'FE /%d' % n)
        form(name, 'rmv', 'FF /%d' % n)
    for n, name in ((2, 'not'), (3, 'neg'), (4, 'mul'), (5, 'imul'), (6, 'div'), (7, 'idiv')):
        form(name, 'rm8', 'F6 /%d' % n)
        form(name, 'rmv', 'F7 /%d' % n)
    form('imul', 'rv,rmv', '0F AF /r')
    form('imul', 'rv,rmv,s8', '6B /r ib')
    form('imul', 'rv,rmv,iv', '69 /r iv')
    form('imul', 'rv,s8', '6B /rr ib')
    form('imul', 'rv,iv', '69 /rr iv')
    for n, name in ((0, 'rol'), (1, 'ror'), (2, 'rcl'), (3, 'rcr'), (4, 'shl'), (4, 'sal'), (5, 'shr'), (7, 'sar')):
        form(name, 'rm8,1', 'D0 /%d' % n)
        form(name, 'rm8,cl', 'D2 /%d' % n)
        form(name, 'rm8,i8', 'C0 /%d ib' % n)
        form(name, 'rmv,1', 'D1 /%d' % n)
        form(name, 'rmv,cl', 'D3 /%d' % n)
        form(name, 'rmv,i8', 'C1 /%d ib' % n)
    form('shld', 'rmv,rv,i8', '0F A4 /m ib')
    form('shld', 'rmv,rv,cl', '0F A5 /m')
    form('shrd', 'rmv,rv,i8', '0F AC /m ib')
    form('shrd', 'rmv,rv,cl', '0F AD /m')
    form('movzx', 'rv,rm8', '0F B6 /r')
    form('movzx', 'r32,rm16', '0F B7 /r o32')
    form('movzx', 'r64,rm16', '0F B7 /r o64')
    form('movsx', 'rv,rm8', '0F BE /r')
    form('movsx', 'r32,rm16', '0F BF /r o32')
    form('movsx', 'r64,rm16', '0F BF /r o64')
    form('movsx movsxd', 'r64,rm32', '63 /r o64')
    cc = (('o',), ('no',), ('b', 'c', 'nae'), ('nb', 'nc', 'ae'), ('e', 'z'), ('ne', 'nz'), ('be', 'na'), ('a', 'nbe'), ('s',), ('ns',),
          ('p', 'pe'), ('np', 'po'), ('l', 'nge'), ('ge', 'nl'), ('le', 'ng'), ('g', 'nle'))
    for n, names in enumerate(cc):
        form(' '.join('j' + c for c in names), 'rel8', '%02X cb' % (0x70 + n))
        form(' '.join('j' + c for c in names), 'relv', '0F %02X cv' % (0x80 + n))
        form(' '.join('set' + c for c in names), 'rm8', '0F %02X /0' % (0x90 + n))
        form(' '.join('cmov' + c for c in names), 'rv,rmv', '0F %02X /r' % (0x40 + n))
    form('jmp', 'rel8', 'EB cb')
    form('jmp', 'relv', 'E9 cv')
    form('jmp', 'far', 'EA far n64')
    form('jmp', 'mfar', 'FF /5')
    form('jmp', 'm', 'FF /4 dz')
    form('jmp', 'rmv', 'FF /4 d64')
    form('call', 'relv', 'E8 cv')
    form('call', 'far', '9A far n64')
    form('call', 'mfar', 'FF /3')
    form('call', 'm', 'FF /2 dz')
    form('call', 'rmv', 'FF /2 d64')
    form('ret retn retq', '', 'C3')
    form('ret retn retq', 'i16', 'C2 iw')
    form('retf', '', 'CB')
    form('retf', 'i16', 'CA iw')
    form('retfq', '', 'CB o64')
    form('loop', 'rel8', 'E2 cb')
    form('loope loopz', 'rel8', 'E1 cb')
    form('loopne loopnz', 'rel8', 'E0 cb')
    form('jcxz', 'rel8', 'E3 cb A16 n64')
    form('jecxz', 'rel8', 'E3 cb A32')
    form('jrcxz', 'rel8', 'E3 cb x64')
    for name, b in (('movs', 0xA4), ('cmps', 0xA6), ('stos', 0xAA), ('lods', 0xAC), ('scas', 0xAE), ('ins', 0x6C), ('outs', 0x6E)):
        form(name + 'b', '', '%02X' % b)
        form(name + 'w', '', '%02X o16' % (b + 1))
        form(name + 'd', '', '%02X o32' % (b + 1))
        if b >= 0xA0:
            form(name + 'q', '', '%02X o64' % (b + 1))
    form('in', 'al,i8', 'E4 ib')
    form('in', 'ax,i8', 'E5 ib o16')
    form('in', 'eax,i8', 'E5 ib o32')
    form('in', 'al,dx', 'EC')
    form('in', 'ax,dx', 'ED o16')
    form('in', 'eax,dx', 'ED o32')
    form('out', 'i8,al', 'E6 ib')
    form('out', 'i8,ax', 'E7 ib o16')
    form('out', 'i8,eax', 'E7 ib o32')
    form('out', 'dx,al', 'EE')
    form('out', 'dx,ax', 'EF o16')
    form('out', 'dx,eax', 'EF o32')
    form('int', 'i8', 'CD ib')
    for names, enc in (('nop', '90'), ('hlt', 'F4'), ('cli', 'FA'), ('sti', 'FB'), ('cld', 'FC'), ('std', 'FD'), ('clc', 'F8'), ('stc', 'F9'),
                       ('cmc', 'F5'), ('pause', 'F3 90'), ('cpuid', '0F A2'), ('rdtsc', '0F 31'), ('rdtscp', '0F 01 F9'), ('rdmsr', '0F 32'),
                       ('wrmsr', '0F 30'), ('rdpmc', '0F 33'), ('wbinvd', '0F 09'), ('invd', '0F 08'), ('ud2', '0F 0B'),
                       ('mfence', '0F AE F0'), ('lfence', '0F AE E8'), ('sfence', '0F AE F8'), ('int3', 'CC'), ('int1 icebp', 'F1'),
                       ('into', 'CE n64'), ('iret', 'CF'), ('iretw', 'CF o16'), ('iretd', 'CF o32'), ('iretq', 'CF o64'),
                       ('cbw', '98 o16'), ('cwde', '98 o32'), ('cdqe', '98 o64'), ('cwd', '99 o16'), ('cdq', '99 o32'), ('cqo', '99 o64'),
                       ('pushf', '9C'), ('pushfw', '9C o16'), ('pushfd', '9C o32 n64'), ('pushfq', '9C x64'),
                       ('popf', '9D'), ('popfw', '9D o16'), ('popfd', '9D o32 n64'), ('popfq', '9D x64'),
                       ('pusha', '60 n64'), ('pushaw', '60 o16 n64'), ('pushad', '60 o32 n64'),
                       ('popa', '61 n64'), ('popaw', '61 o16 n64'), ('popad', '61 o32 n64'),
                       ('lahf', '9F'), ('sahf', '9E'), ('leave', 'C9'), ('xlatb xlat', 'D7'), ('syscall', '0F 05'), ('sysret', '0F 07'),
                       ('sysenter', '0F 34'), ('sysexit', '0F 35'), ('swapgs', '0F 01 F8 x64'), ('clts', '0F 06'), ('emms', '0F 77'),
                       ('wait fwait', '9B'), ('xgetbv', '0F 01 D0'), ('xsetbv', '0F 01 D1'), ('aaa', '37 n64'), ('aas', '3F n64'),
                       ('daa', '27 n64'), ('das', '2F n64'),
                       ('fnop', 'D9 D0'), ('fchs', 'D9 E0'), ('fabs', 'D9 E1'), ('ftst', 'D9 E4'), ('fxam', 'D9 E5'), ('fld1', 'D9 E8'),
                       ('fldl2t', 'D9 E9'), ('fldl2e', 'D9 EA'), ('fldpi', 'D9 EB'), ('fldlg2', 'D9 EC'), ('fldln2', 'D9 ED'),
                       ('fldz', 'D9 EE'), ('f2xm1', 'D9 F0'), ('fyl2x', 'D9 F1'), ('fptan', 'D9 F2'), ('fpatan', 'D9 F3'),
                       ('fxtract', 'D9 F4'), ('fprem1', 'D9 F5'), ('fdecstp', 'D9 F6'), ('fincstp', 'D9 F7'), ('fprem', 'D9 F8'),
                       ('fyl2xp1', 'D9 F9'), ('fsqrt', 'D9 FA'), ('fsincos', 'D9 FB'), ('frndint', 'D9 FC'), ('fscale', 'D9 FD'),
                       ('fsin', 'D9 FE'), ('fcos', 'D9 FF'), ('fninit', 'DB E3'), ('finit', '9B DB E3'), ('fnclex', 'DB E2'),
                       ('fclex', '9B DB E2'), ('fucompp', 'DA E9'), ('fcompp', 'DE D9'), ('fxch', 'D9 C9'),
                       ('faddp', 'DE C1'), ('fmulp', 'DE C9'), ('fsubp', 'DE E9'), ('fsubrp', 'DE E1'), ('fdivp', 'DE F9'),
                       ('fdivrp', 'DE F1')):
        form(names, '', enc)
    form('lgdt', 'm', '0F 01 /2')
    form('lidt', 'm', '0F 01 /3')
    form('sgdt', 'm', '0F 01 /0')
    form('sidt', 'm', '0F 01 /1')
    form('invlpg', 'm', '0F 01 /7')
    for n, name in ((2, 'lldt'), (3, 'ltr'), (4, 'verr'), (5, 'verw')):
        form(name, 'rm16', '0F 00 /%d' % n)
        form(name, 'r32', '0F 00 /%d' % n)
        form(name, 'r64', '0F 00 /%d x64' % n)
    form('str', 'r16', '0F 00 /1 o16')
    form('str', 'r32', '0F 00 /1 o32')
    form('str', 'r64', '0F 00 /1 o64')
    form('str', 'm', '0F 00 /1')
    form('sldt', 'r16', '0F 00 /0 o16')
    form('sldt', 'm', '0F 00 /0')
    for name, a, n in (('bt', 0xA3, 4), ('bts', 0xAB, 5), ('btr', 0xB3, 6), ('btc', 0xBB, 7)):
        form(name, 'rmv,rv', '0F %02X /m' % a)
        form(name, 'rmv,i8', '0F BA /%d ib' % n)
    form('bsf', 'rv,rmv', '0F BC /r')
    form('bsr', 'rv,rmv', '0F BD /r')
    form('popcnt', 'rv,rmv', 'pF3 0F B8 /r')
    form('lzcnt', 'rv,rmv', 'pF3 0F BD /r')
    form('tzcnt', 'rv,rmv', 'pF3 0F BC /r')
    form('bswap', 'r32', '0F C8 +r o32')
    form('bswap', 'r64', '0F C8 +r o64')
    form('xadd', 'rm8,r8', '0F C0 /m')
    form('xadd', 'rmv,rv', '0F C1 /m')
    form('cmpxchg', 'rm8,r8', '0F B0 /m')
    form('cmpxchg', 'rmv,rv', '0F B1 /m')
    form('cmpxchg8b', 'm', '0F C7 /1')
    form('rdrand', 'rv', '0F C7 /6')
    form('rdseed', 'rv', '0F C7 /7')
    for n, name in enumerate('fxsave fxrstor ldmxcsr stmxcsr xsave xrstor'.split()):
        form(name, 'm', '0F AE /%d' % n)
    form('clflush', 'm', '0F AE /7')
    # SSE and SSE2
    for name, b in (('sqrt', 0x51), ('rsqrt', 0x52), ('rcp', 0x53), ('and', 0x54), ('andn', 0x55), ('or', 0x56), ('xor', 0x57),
                    ('add', 0x58), ('mul', 0x59), ('sub', 0x5C), ('min', 0x5D), ('div', 0x5E), ('max', 0x5F)):
        form(name + 'ps', 'x,xm', '0F %02X /r' % b)
        if b not in (0x52, 0x53):
            form(name + 'pd', 'x,xm', 'p66 0F %02X /r' % b)
        if b < 0x54 or b > 0x57:
            form(name + 'ss', 'x,xm', 'pF3 0F %02X /r' % b)
            if b not in (0x52, 0x53):
                form(name + 'sd', 'x,xm', 'pF2 0F %02X /r' % b)
    for name, p, a, b in (('movaps', '', 0x28, 0x29), ('movapd', 'p66 ', 0x28, 0x29), ('movups', '', 0x10, 0x11), ('movupd', 'p66 ', 0x10, 0x11),
                          ('movss', 'pF3 ', 0x10, 0x11), ('movsd', 'pF2 ', 0x10, 0x11), ('movdqa', 'p66 ', 0x6F, 0x7F),
                          ('movdqu', 'pF3 ', 0x6F, 0x7F)):
        form(name, 'x,xm', '%s0F %02X /r' % (p, a))
        form(name, 'm,x', '%s0F %02X /m' % (p, b))
    form('movd', 'x,rm32', 'p66 0F 6E /r')
    form('movd', 'rm32,x', 'p66 0F 7E /m')
    form('movq', 'x,xm', 'pF3 0F 7E /r')
    form('movq', 'm,x', 'p66 0F D6 /m')
    form('movq movd', 'x,rm64', 'p66 W 0F 6E /r x64')
    form('movq movd', 'rm64,x', 'p66 W 0F 7E /m x64')
    for name, enc in (('comiss', '0F 2F'), ('ucomiss', '0F 2E'), ('comisd', 'p66 0F 2F'), ('ucomisd', 'p66 0F 2E'),
                      ('cvtss2sd', 'pF3 0F 5A'), ('cvtsd2ss', 'pF2 0F 5A'), ('cvtdq2ps', '0F 5B'), ('cvtps2dq', 'p66 0F 5B'),
                      ('cvttps2dq', 'pF3 0F 5B'), ('cvtdq2pd', 'pF3 0F E6'), ('cvtpd2ps', 'p66 0F 5A'), ('cvtps2pd', '0F 5A'),
                      ('movhlps', '0F 12'), ('movlhps', '0F 16'), ('unpcklps', '0F 14'), ('unpckhps', '0F 15'),
                      ('unpcklpd', 'p66 0F 14'), ('unpckhpd', 'p66 0F 15')):
        form(name, 'x,xm', enc + ' /r')
    for name, p in (('cvtsi2ss', 'pF3'), ('cvtsi2sd', 'pF2')):
        form(name, 'x,mu', p + ' 0F 2A /r')
        form(name, 'x,rm32', p + ' 0F 2A /r')
        form(name, 'x,rm64', p + ' W 0F 2A /r x64')
    for name, p, b in (('cvttss2si', 'pF3', 0x2C), ('cvtss2si', 'pF3', 0x2D), ('cvttsd2si', 'pF2', 0x2C), ('cvtsd2si', 'pF2', 0x2D)):
        form(name, 'r32,xm', '%s 0F %02X /r' % (p, b))
        form(name, 'r64,xm', '%s W 0F %02X /r x64' % (p, b))
    for name, b in (('pxor', 0xEF), ('por', 0xEB), ('pand', 0xDB), ('pandn', 0xDF), ('paddb', 0xFC), ('paddw', 0xFD), ('paddd', 0xFE),
                    ('paddq', 0xD4), ('psubb', 0xF8), ('psubw', 0xF9), ('psubd', 0xFA), ('psubq', 0xFB), ('pcmpeqb', 0x74),
                    ('pcmpeqw', 0x75), ('pcmpeqd', 0x76), ('pcmpgtb', 0x64), ('pcmpgtw', 0x65), ('pcmpgtd', 0x66),
                    ('punpcklbw', 0x60), ('punpcklwd', 0x61), ('punpckldq', 0x62), ('punpcklqdq', 0x6C), ('punpckhbw', 0x68),
                    ('punpckhwd', 0x69), ('punpckhdq', 0x6A), ('punpckhqdq', 0x6D), ('packsswb', 0x63), ('packuswb', 0x67),
                    ('packssdw', 0x6B), ('pmullw', 0xD5), ('pmuludq', 0xF4), ('pmaddwd', 0xF5), ('paddusb', 0xDC), ('paddusw', 0xDD),
                    ('psubusb', 0xD8), ('psubusw', 0xD9), ('pavgb', 0xE0), ('pminub', 0xDA), ('pmaxub', 0xDE), ('pmulhw', 0xE5),
                    ('psllw', 0xF1), ('pslld', 0xF2), ('psllq', 0xF3), ('psrlw', 0xD1), ('psrld', 0xD2), ('psrlq', 0xD3),
                    ('psraw', 0xE1), ('psrad', 0xE2)):
        form(name, 'x,xm', 'p66 0F %02X /r' % b)
    for name, b, n in (('psllw', 0x71, 6), ('pslld', 0x72, 6), ('psllq', 0x73, 6), ('psrlw', 0x71, 2), ('psrld', 0x72, 2),
                       ('psrlq', 0x73, 2), ('psraw', 0x71, 4), ('psrad', 0x72, 4), ('pslldq', 0x73, 7), ('psrldq', 0x73, 3)):
        form(name, 'x,i8', 'p66 0F %02X /%d ib' % (b, n))
    form('pshufd', 'x,xm,i8', 'p66 0F 70 /r ib')
    form('pshuflw', 'x,xm,i8', 'pF2 0F 70 /r ib')
    form('pshufhw', 'x,xm,i8', 'pF3 0F 70 /r ib')
    form('shufps', 'x,xm,i8', '0F C6 /r ib')
    form('shufpd', 'x,xm,i8', 'p66 0F C6 /r ib')
    form('roundss', 'x,xm,i8', 'p66 0F 3A 0A /r ib')
    form('roundsd', 'x,xm,i8', 'p66 0F 3A 0B /r ib')
    form('movmskps', 'r32,x', '0F 50 /r')
    form('movmskpd', 'r32,x', 'p66 0F 50 /r')
    form('pmovmskb', 'r32,x', 'p66 0F D7 /r')
    # the x87
    form('fld', 'm32', 'D9 /0')
    form('fld', 'm64', 'DD /0')
    form('fld', 'm80', 'DB /5')
    form('fld', 'st', 'D9 C0 +r')
    form('fst', 'm32', 'D9 /2')
    form('fst', 'm64', 'DD /2')
    form('fst', 'st', 'DD D0 +r')
    form('fstp', 'm32', 'D9 /3')
    form('fstp', 'm64', 'DD /3')
    form('fstp', 'm80', 'DB /7')
    form('fstp', 'st', 'DD D8 +r')
    form('fild', 'm16', 'DF /0')
    form('fild', 'm32', 'DB /0')
    form('fild', 'm64', 'DF /5')
    form('fist', 'm16', 'DF /2')
    form('fist', 'm32', 'DB /2')
    form('fistp', 'm16', 'DF /3')
    form('fistp', 'm32', 'DB /3')
    form('fistp', 'm64', 'DF /7')
    form('fisttp', 'm16', 'DF /1')
    form('fisttp', 'm32', 'DB /1')
    form('fisttp', 'm64', 'DD /1')
    for n, name in enumerate('fadd fmul fcom fcomp fsub fsubr fdiv fdivr'.split()):
        form(name, 'm32', 'D8 /%d' % n)
        form(name, 'm64', 'DC /%d' % n)
        form(name, 'st', 'D8 %02X +r' % (0xC0 + n * 8))
        form(name, 'st0,st', 'D8 %02X +r' % (0xC0 + n * 8))
    for name, b in (('fadd', 0xC0), ('fmul', 0xC8), ('fsubr', 0xE0), ('fsub', 0xE8), ('fdivr', 0xF0), ('fdiv', 0xF8)):
        form(name, 'st,st0', 'DC %02X +r' % b)
        form(name + 'p', 'st', 'DE %02X +r' % b)
        form(name + 'p', 'st,st0', 'DE %02X +r' % b)
    for n, name in enumerate('fiadd fimul ficom ficomp fisub fisubr fidiv fidivr'.split()):
        form(name, 'm32', 'DA /%d' % n)
        form(name, 'm16', 'DE /%d' % n)
    form('fxch', 'st', 'D9 C8 +r')
    form('ffree', 'st', 'DD C0 +r')
    form('fucom', 'st', 'DD E0 +r')
    form('fucomp', 'st', 'DD E8 +r')
    for name, enc in (('fcomi', 'DB F0'), ('fcomip', 'DF F0'), ('fucomi', 'DB E8'), ('fucomip', 'DF E8')):
        form(name, 'st', enc + ' +r')
        form(name, 'st0,st', enc + ' +r')
    form('fldcw', 'm', 'D9 /5')
    form('fnstcw', 'm', 'D9 /7')
    form('fstcw', 'm', '9B D9 /7')
    form('fnstsw', 'ax', 'DF E0')
    form('fnstsw', 'm', 'DD /7')
    form('fstsw', 'ax', '9B DF E0')
    form('fstsw', 'm', '9B DD /7')
    form('fnsave', 'm', 'DD /6')
    form('frstor', 'm', 'DD /4')
    form('fldenv', 'm', 'D9 /4')
    form('fnstenv', 'm', 'D9 /6')


_table()


def fits(t, ops, bits, loose):
    """does a form take these operands, as far as that is seen without the numbers"""
    cls, opsize, flags, tied = t[0], t[2], t[3], t[4]
    if len(cls) != len(ops):
        return False
    if bits == 64:
        if 'n64' in flags or ('d64' in flags and opsize == 32):
            return False
    elif opsize == 64 or 'x64' in flags:
        return False
    for c, o in zip(cls, ops):
        k, ok = c[0], o[0]
        if k == 'R':
            good = ok == 'r' and o[1] == 'g' and o[2] == c[1]
        elif k in ('RM', 'M'):
            if ok == 'm':
                good = not o[8] and (c[1] == 0 or o[1] == c[1] or (o[1] is None and (loose or c[1] in tied)))
            else:
                good = k == 'RM' and ok == 'r' and o[1] == 'g' and o[2] == c[1]
        elif k == 'MU':                 # memory whose size is not said
            good = ok == 'm' and o[1] is None
        elif k == 'FIX':
            good = ok == 'r' and o[1] == c[1] and o[2] == c[2] and o[3] == c[3] and o[4] == 0
        elif k == 'K':
            good = ok == 'r' and o[1] == c[1]
        elif k == 'XM':
            good = (ok == 'r' and o[1] == 'x') or (ok == 'm' and (c[1] == 0 or o[1] is None or o[1] == c[1]))
        elif k == 'I':
            good = ok == 'i' and (o[2] is None or o[2] == c[1]) and o[4] is None
        elif k == 'S8':
            good = ok == 'i' and o[4] is None and (o[2] is None or o[2] == 8 or (not o[3] and o[2] == (opsize or bits)))
        elif k in ('U32', 'S32'):
            good = ok == 'i' and o[2] is None and not o[3] and o[4] is None
        elif k == 'I32S':
            good = ok == 'i' and o[2] in (None, 32, 64) and o[4] is None
        elif k == 'IZ':
            good = ok == 'i' and o[2] in (None, bits) and o[4] is None
        elif k == 'ONE':
            good = ok == 'i' and o[2] in (None, 8) and not o[3] and o[4] is None
        elif k == 'REL8':
            good = ok == 'i' and o[4] in (None, 'short')
        elif k == 'RELV':
            good = ok == 'i' and o[4] in (None, 'near')
        elif k == 'FAR':
            good = ok == 'F'
        elif k == 'MFAR':
            good = ok == 'm' and o[8]
        elif k == 'MOFFS':
            good = ok == 'm' and bits != 64 and o[3] is None and o[4] is None and (o[1] is None or o[1] == c[1]) and not o[8]
        else:
            good = False
        if not good:
            return False
    return True


def candidates(name, ops, bits):
    forms = TABLE[name]
    sure = [t for t in forms if fits(t, ops, bits, False)]
    if sure:
        return sure
    may = [t for t in forms if fits(t, ops, bits, True)]
    if may and len(set(t[5] for t in may)) == 1:
        return may
    raise Wrong('the size of the operation is not said' if may else 'this instruction does not take such operands (in %d bits)' % bits)


RM16 = {(3, 6): 0, (3, 7): 1, (5, 6): 2, (5, 7): 3, (6, None): 4, (7, None): 5, (5, None): 6, (3, None): 7}


# ---------------------------------------------------------------- the passes

def assemble(stmts, include=()):
    """the statements made into a flat image; returns (the bytes, {a name: its number})"""
    sym = {}                            # a name -> (its number, None: a plain number | 'odd') or (its distance into a section, the section)
    secs = []                           # [name, what is said of it, where its names begin, where it lies, its bytes]
    S = {'bits': 16, 'rel': False, 'sec': None, 'org': 0, 'pass': 0, 'moved': False}

    def section(name, said=None):
        for i, s in enumerate(secs):
            if s[0] == name:
                if said:
                    s[1].update(said)
                return i
        secs.append([name, dict(said or {}), 0, 0, bytearray()])
        return len(secs) - 1

    def ev(a):
        k = a[0]
        if k == 'n':
            return a[1], None
        if k == 's':
            v = sym.get(a[1])
            if v is None:
                if S['pass'] > 1:
                    raise Wrong('the name %s is nowhere' % a[1])
                return 0, 'unk'
            if v[1].__class__ is int:   # a place is kept as its distance from where its section begins
                return v[0] + secs[v[1]][2], v[1]
            return v
        if k == 'h':
            s = secs[S['sec']]
            return s[2] + len(s[4]), S['sec']
        if k == 'H':
            return secs[S['sec']][2], S['sec']
        if k == 'u':
            x, xs = ev(a[2])
            if a[1] == '-':
                return -x, (xs if xs in (None, 'unk') else 'odd')
            return (~x if a[1] == '~' else int(not x)), (xs if xs in (None, 'unk') else 'odd')
        if k == 'f':
            raise Wrong('a fraction stands where a whole number is expected')
        op = a[1]
        x, xs = ev(a[2])
        y, ys = ev(a[3])
        if xs == 'unk' or ys == 'unk':
            if op in ('/', '%', '//', '%%') and y == 0:
                return 0, 'unk'
            return fold(op, x, y), 'unk'
        if op == '+':
            return x + y, (ys if xs is None else xs if ys is None else 'odd')
        if op == '-':
            return x - y, (xs if ys is None else None if (xs == ys and xs != 'odd') else 'odd')
        return fold(op, x, y), (None if xs is None and ys is None else 'odd')

    def address(o, regf, bits):
        """the bytes that name a place in memory: (bytes, the mark's two low bits, is the address of the other size,
        where the distance to the place lies | None, the place)"""
        base, index, scale = o[3], o[4], o[5]
        dn, ds = ev(o[6]) if o[6] is not None else (0, None)
        size = base[2] if base else index[2] if index else bits
        if size == 16:
            if index is not None and scale != 1:
                raise Wrong('an address of 16 bits has no scaled register')
            key = (base[3] if base else None, index[3] if index else None)
            if key not in RM16 and (key[1], key[0]) in RM16:
                key = (key[1], key[0])
            if base is None and index is None:
                return bytes([regf << 3 | 6]) + struct.pack('<H', dn & 0xFFFF), 0, bits != 16, None, 0
            if key not in RM16:
                raise Wrong('these registers do not make an address of 16 bits')
            rm = RM16[key]
            d = ((dn + 0x8000) & 0xFFFF) - 0x8000
            if ds is None and d == 0 and rm != 6:
                return bytes([regf << 3 | rm]), 0, bits != 16, None, 0
            if ds is None and -128 <= d <= 127:
                return bytes([0x40 | regf << 3 | rm, d & 255]), 0, bits != 16, None, 0
            return bytes([0x80 | regf << 3 | rm]) + struct.pack('<H', dn & 0xFFFF), 0, bits != 16, None, 0
        other = size != bits
        if base is None and index is None:
            if bits == 64:
                if ds is not None and (o[7] == 'rel' or (o[7] is None and S['rel'] and o[2] not in (4, 5))):
                    return bytes([regf << 3 | 5, 0, 0, 0, 0]), 0, False, 1, dn
                return bytes([regf << 3 | 4, 0x25]) + struct.pack('<I', dn & 0xFFFFFFFF), 0, False, None, 0
            return bytes([regf << 3 | 5]) + struct.pack('<I', dn & 0xFFFFFFFF), 0, other, None, 0
        if index is not None and (index[3] & 15) == 4:
            if scale != 1 or base is None or (base[3] & 15) == 4:
                raise Wrong('the stack register cannot be scaled')
            base, index = index, base
        if base is None:
            sib = {1: 0, 2: 0x40, 4: 0x80, 8: 0xC0}[scale] | (index[3] & 7) << 3 | 5
            return bytes([regf << 3 | 4, sib]) + struct.pack('<I', dn & 0xFFFFFFFF), (2 if index[3] > 7 else 0), other, None, 0
        rex = (1 if base[3] > 7 else 0) | (2 if index is not None and index[3] > 7 else 0)
        b = base[3] & 7
        d = ((dn + 0x80000000) & 0xFFFFFFFF) - 0x80000000 if size == 32 else dn
        if ds is None and d == 0 and b != 5:
            mod, tail = 0, b''
        elif ds is None and -128 <= d <= 127:
            mod, tail = 0x40, bytes([d & 255])
        else:
            mod, tail = 0x80, struct.pack('<I', dn & 0xFFFFFFFF)
        if index is None:
            return bytes([mod | regf << 3 | b]) + (b'\x24' if b == 4 else b'') + tail, rex, other, None, 0
        sib = {1: 0, 2: 0x40, 4: 0x80, 8: 0xC0}[scale] | (index[3] & 7) << 3 | b
        return bytes([mod | regf << 3 | 4, sib]) + tail, rex, other, None, 0

    def emit(st, t, here):
        """the bytes of an instruction by one form, or None if its numbers do not fit that form"""
        ops = st[3]
        cls, steps, opsize, flags = t[0], t[1], t[2], t[3]
        bits = S['bits']
        for i, kind in t[6]:
            o = ops[i]
            n, sg = ev(o[1])
            if sg == 'unk' or (kind == 'S8' and o[2] == 8):
                continue
            if sg is not None:
                return None
            if kind == 'S8':
                if ((n + 128) & (0xFFFF if (opsize or bits) == 16 else 0xFFFFFFFF)) > 255:
                    return None
            elif kind == 'U32':
                if (n & M64) > 0xFFFFFFFF:
                    return None
            elif kind == 'S32':
                if ((n + 0x80000000) & M64) > 0xFFFFFFFF:
                    return None
            elif n != 1:
                return None
        rex, need, high, seg, other, mand = 0, False, False, None, False, None
        op, tail = bytearray(), bytearray()
        rip = jump = None
        for code, arg in steps:
            if code == 'b':
                op += arg
            elif code == 'mr' or code == 'md':
                if code == 'mr':
                    r = ops[arg[0]]
                    regf = r[3] & 7
                    if r[3] > 7:
                        rex |= 4
                    if r[4]:
                        high, need = high or r[4] == 1, need or r[4] == 2
                else:
                    regf = arg[0]
                o = ops[arg[1]]
                if o[0] == 'r':
                    tail.append(0xC0 | regf << 3 | (o[3] & 7))
                    if o[3] > 7:
                        rex |= 1
                    if o[4]:
                        high, need = high or o[4] == 1, need or o[4] == 2
                else:
                    b, x, oth, where, target = address(o, regf, bits)
                    rex |= x
                    other = other or oth
                    seg = o[2]
                    if where is not None:
                        rip = (len(tail) + where, target)
                    tail += b
            elif code == '+r':
                r = ops[arg]
                op[-1] += r[3] & 7
                if r[3] > 7:
                    rex |= 1
                if r[4]:
                    high, need = high or r[4] == 1, need or r[4] == 2
            elif code == 'i':
                n = ev(ops[arg[0]][1])[0]
                size = arg[1] or (2 if bits == 16 else 4)
                tail += (n & ((1 << size * 8) - 1)).to_bytes(size, 'little')
            elif code == 'c':
                o = ops[arg[0]]
                size = arg[1] or (2 if bits == 16 else 4)
                n, sg = ev(o[1])
                jump = (len(tail), size, n, sg, o[4] == 'short')
                tail += bytes(size)
            elif code == 'p':
                mand = arg
            elif code == 'W':
                rex |= 8
            elif code == 'far':
                o = ops[arg]
                size = o[3] or bits
                if (size == 16) != (bits == 16):
                    opsize = size
                tail += (ev(o[2])[0] & ((1 << size) - 1)).to_bytes(size // 8, 'little') + struct.pack('<H', ev(o[1])[0] & 0xFFFF)
            elif code == 'mo':
                o = ops[arg]
                seg = o[2]
                tail += (ev(o[6])[0] & ((1 << bits) - 1)).to_bytes(bits // 8, 'little') if o[6] is not None else bytes(bits // 8)
        pre = bytearray()
        for p in st[1]:
            if p in PREFIX:
                pre.append(PREFIX[p])
            elif (p == 'o16') != (bits == 16) and p[0] == 'o':
                pre.append(0x66)
            elif p[0] == 'a' and (p == 'a16') != (bits == 16) and (bits != 64 or p == 'a32'):
                pre.append(0x67)
        if seg is not None:
            pre.append(SEGBYTE[seg])
        if 'A16' in flags:
            other = bits != 16
        elif 'A32' in flags:
            other = bits != 32
        if other:
            pre.append(0x67)
        if opsize == 64:
            if 'd64' not in flags:
                rex |= 8
        elif opsize is not None and (opsize == 16) != (bits == 16):
            pre.append(0x66)
        if mand is not None:
            pre.append(mand)
        if rex or need:
            if bits != 64:
                raise Wrong('a register that is there only in long mode')
            if high:
                raise Wrong('ah, bh, ch and dh cannot stand with the registers of long mode')
            pre.append(0x40 | rex)
        pre += op
        at = len(pre)
        pre += tail
        if rip is not None:
            pre[at + rip[0]:at + rip[0] + 4] = struct.pack('<I', (rip[1] - (here + len(pre))) & 0xFFFFFFFF)
        if jump is not None:
            where, size, n, sg, short = jump
            if sg == 'unk':
                return bytes(pre)
            d = n - (here + len(pre))
            if size == 1:
                if not -128 <= d <= 127 or (sg != S['sec'] and not short):
                    if short:
                        raise Wrong('a short jump does not reach (%d bytes)' % d)
                    return None
            pre[at + where:at + where + size] = (d & ((1 << size * 8) - 1)).to_bytes(size, 'little')
        return bytes(pre)

    def one(st, buf, base):
        """the bytes of a statement that makes bytes"""
        k = st[0]
        if k == 'ins':
            if st[5] is not None:
                return st[5]
            if not st[2]:
                return bytes(PREFIX[p] for p in st[1])
            if st[4] is None:
                st[4] = candidates(st[2], st[3], S['bits'])
            here = base + len(buf)
            for t in st[4]:
                b = emit(st, t, here)
                if b is not None:
                    if st[6]:
                        st[5] = b
                    return b
            raise Wrong('no form of this instruction takes such numbers')
        if k == 'data':
            size = st[1]
            out = bytearray()
            for it in st[2]:
                if isinstance(it, bytes):
                    out += it + bytes(-len(it) % size)
                elif it[0] == 'f':
                    if size not in (4, 8):
                        raise Wrong('a fraction is kept in four or eight bytes')
                    out += struct.pack('<f' if size == 4 else '<d', it[1])
                else:
                    out += (ev(it)[0] & ((1 << size * 8) - 1)).to_bytes(size, 'little')
            return bytes(out)
        if k == 'incbin':
            for d in include:
                p = os.path.join(d, st[1])
                if os.path.exists(p):
                    data = open(p, 'rb').read()
                    skip = ev(st[2][0])[0] if st[2] else 0
                    return data[skip:skip + ev(st[2][1])[0]] if len(st[2]) > 1 else data[skip:]
            raise Wrong('the file %s is not found' % st[1])
        raise Wrong('a line of no kind: %r' % (st,))

    def lay():
        """where every section lies, by what is said of it and by how long the others are"""
        placed = {}
        last = None
        left = list(range(len(secs)))
        for _ in range(len(secs) + 1):
            for i in list(left):
                s = secs[i]
                said = s[1]
                step = int(said.get('align', '1' if (last is None and 'follows' not in said) else '4'), 0)
                if 'start' in said:
                    start = int(said['start'], 0)
                elif 'follows' in said:
                    f = section(said['follows'])
                    if f not in placed:
                        continue
                    start = placed[f] + len(secs[f][4])
                    start += -start % step
                elif last is None:
                    start = S['org']
                else:
                    start = placed[last] + len(secs[last][4])
                    start += -start % step
                if 'start' not in said and 'follows' not in said:
                    last = i
                placed[i] = start
                left.remove(i)
        if left:
            raise Wrong('a section follows one that is nowhere: ' + secs[left[0]][0])
        for i, s in enumerate(secs):
            v = int(s[1]['vstart'], 0) if 'vstart' in s[1] else placed[i]
            if v != s[2] or placed[i] != s[3]:
                S['moved'] = True
            s[2], s[3] = v, placed[i]

    twice = set()
    for number in range(1, 200):
        S.update(bits=16, rel=False, sec=None, org=0, moved=False)
        S['pass'] = number
        for s in secs:
            s[4] = bytearray()
        buf, base = None, 0
        try:
            for st, file, no in stmts:
                k = st[0]
                if buf is None and k not in ('section', 'bits', 'rel', 'org', 'equ'):
                    S['sec'] = section('.text')
                    buf, base = secs[S['sec']][4], secs[S['sec']][2]
                if k == 'ins':
                    b = st[5]
                    buf += b if b is not None else one(st, buf, base)
                elif k == 'label':
                    v = (len(buf), S['sec'])
                    if number == 1:             # a name that stands at two places would never come to rest
                        if st[1] in twice:
                            raise Wrong('the name %s stands at two places' % st[1])
                        twice.add(st[1])
                    if sym.get(st[1]) != v:
                        sym[st[1]] = v
                        S['moved'] = True
                elif k == 'data':
                    buf += one(st, buf, base)
                elif k == 'equ':
                    v = ev(st[2])
                    if v[1].__class__ is int:
                        v = (v[0] - secs[v[1]][2], v[1])
                    if sym.get(st[1]) != v:
                        sym[st[1]] = v
                        S['moved'] = True
                elif k == 'times':
                    n = ev(st[1])[0]
                    if n < 0:
                        raise Wrong('times of a number below nought (%d)' % n)
                    inner = st[2]
                    if inner[0] == 'data' or (inner[0] == 'ins' and inner[6]):
                        buf += one(inner, buf, base) * n
                    else:
                        for _ in range(n):
                            buf += one(inner, buf, base)
                elif k == 'incbin':
                    buf += one(st, buf, base)
                elif k == 'bits':
                    S['bits'] = st[1]
                elif k == 'rel':
                    S['rel'] = st[1]
                elif k == 'org':
                    S['org'] = ev(st[1])[0]
                elif k == 'section':
                    S['sec'] = section(st[1], st[2])
                    buf, base = secs[S['sec']][4], secs[S['sec']][2]
        except Wrong as e:
            raise Wrong('%s(%d): %s' % (file, no, e))
        lay()
        if not S['moved']:
            break
    else:
        raise Wrong('the places do not come to rest after 200 passes')
    out = bytearray()
    for s in sorted(secs, key=lambda s: s[3]):
        if 'nobits' in s[1] or not s[4]:
            continue
        at = s[3] - S['org']
        if at < len(out):
            raise Wrong('the section %s lies over another' % s[0])
        out += bytes(at - len(out)) + s[4]
    return bytes(out), {n: v[0] + (secs[v[1]][2] if v[1].__class__ is int else 0) for n, v in sym.items()}


def assemble_file(path, include=(), define=()):
    """a source made into a flat image, as `nasm -f bin` makes it; returns (the bytes, {a name: its number})"""
    folders = [os.path.dirname(os.path.abspath(path))] + list(include)
    return assemble(parse(opened(path, include, define)), folders)


def main():
    import argparse
    ap = argparse.ArgumentParser(description='the assembler of NinuxOS for x86: NASM\'s syntax in, a flat image out')
    ap.add_argument('source')
    ap.add_argument('-o', '--out')
    ap.add_argument('-I', dest='include', action='append', default=[])
    ap.add_argument('-D', dest='define', action='append', default=[])
    ap.add_argument('--map', help='write every name and its number to this file')
    a = ap.parse_args()
    try:
        code, names = assemble_file(a.source, a.include, a.define)
    except Wrong as e:
        sys.exit('asm: ' + str(e))
    out = a.out or os.path.splitext(a.source)[0] + '.bin'
    with open(out, 'wb') as f:
        f.write(code)
    if a.map:
        with open(a.map, 'w', encoding='utf-8', newline='\n') as f:
            for n in sorted(names, key=lambda n: (names[n], n)):
                f.write('%016X  %s\n' % (names[n] & M64, n))
    print('%s: %d bytes' % (out, len(code)))
    return 0


if __name__ == '__main__':
    sys.exit(main())
