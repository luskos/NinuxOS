# front.py - the front of py2asm for many machines: low PyTon -> a small machine-free code.
#
# py2asm (pyton/py2asm.py) writes x86-64 and nothing else, and its runtime is 1200 lines of x86-64
# by hand. To reach other processors the same way would mean writing all of that anew for each.
# Here the road is cut in two: this file turns a program into a code of some thirty simple steps
# that names no processor, and a "back" for each processor (x86.py, riscv.py, ...) turns the steps
# into its instructions. What a back must know is those thirty steps and nothing of PyTon.
#
# The language is low PyTon: the part of PyTon that needs no runtime. Whole numbers of the
# machine's word, functions, if / while / for-range, and memory read and written by address.
# A text between quotes is the address of its bytes (ended by a zero). No objects, no lists, no
# strings that grow - what needs them is written over these (as the kernel's seed does), or waits
# for the full PyTon to be laid over this one.
#
#   NAME = 12                a number known when compiling (if no function says `global NAME`)
#   NAME = 0                 a variable of the program (if some function does)
#   NAME = bytes(256)        256 bytes of memory; NAME is where they begin
#   NAME = "text"            where the bytes of the text begin
#   def f(a, b): ...         a function; f without brackets is where it begins (for call())
#   peek8(a) poke8(a, v)     one byte read / written
#   peek(a)  poke(a, v)      one word read / written (WORD bytes: 8, 4 or 2 by the machine)
#   putc(c)  getc()          a letter to the console / from it (-1: none waiting)
#   call(f, a, ...)          the function that begins at f called
#   halt()                   the machine stops
#   WORD, ARCH               the bytes of a word; the name of the machine (a text)
#   ROOM                     the bytes this machine can give to objects that come later (py2many gives it)
# A program has main(). An object - a program compiled by itself, to be loaded by the seed - has
# socket(text) instead: it is called with what was typed after its name, and comes back.
#
# The code (a list of tuples), one value "at hand" (A) and a stack:
#   ('func', name, params, locals) ... ('endfunc',)
#   ('const', n) ('str', label) ('addr', label) ('faddr', name)     A = ...
#   ('lget', i) ('lset', i)        A = slot i of the function / slot i = A  (the params come first)
#   ('gget', label) ('gset', label)
#   ('push',)                      A onto the stack
#   ('bin', op)                    B = popped; A = B op A      add sub mul div mod and or xor shl shr
#                                                               eq ne lt le gt ge  (1 or 0)
#   ('un', op)                     neg not inv
#   ('peek8',) ('peek',)           A = what lies at A
#   ('poke8',) ('poke',)           B = popped; what lies at B = A
#   ('jmp', L) ('jz', L) ('jnz', L) ('label', L)
#   ('call', name, n)              n values were pushed for it; they are dropped after; A = result
#   ('icall', n)                   the same, the function begins at A
#   ('ret',)  ('putc',) ('getc',) ('halt',)
#   ('sys', name, n)               a word only one machine has (a call into its firmware, say): n values pushed
# Division and the shift to the right are promised for numbers that are not negative only.

import ast

BIN = {ast.Add: 'add', ast.Sub: 'sub', ast.Mult: 'mul', ast.FloorDiv: 'div', ast.Mod: 'mod', ast.BitAnd: 'and',
       ast.BitOr: 'or', ast.BitXor: 'xor', ast.LShift: 'shl', ast.RShift: 'shr'}
CMP = {ast.Eq: 'eq', ast.NotEq: 'ne', ast.Lt: 'lt', ast.LtE: 'le', ast.Gt: 'gt', ast.GtE: 'ge'}
FOLD = {'add': lambda a, b: a + b, 'sub': lambda a, b: a - b, 'mul': lambda a, b: a * b,
        'div': lambda a, b: a // b, 'mod': lambda a, b: a % b, 'and': lambda a, b: a & b, 'or': lambda a, b: a | b,
        'xor': lambda a, b: a ^ b, 'shl': lambda a, b: a << b, 'shr': lambda a, b: a >> b}
BUILT = ('peek8', 'poke8', 'peek', 'poke', 'putc', 'getc', 'halt', 'call', 'ord', 'len', 'bytes')


class Wrong(Exception):
    pass


class Program:
    def __init__(self):
        self.code = []          # the steps of every function, `__start` first
        self.strings = []       # (label, bytes with the ending zero)
        self.buffers = []       # (label, size): memory that begins as zeros
        self.globals = []       # (label, first value): one word each
        self.word = 8
        self.arch = ''


def compile_source(source, word, arch, name='<source>', prelude='', extra=None, numbers=None):
    """prelude: low PyTon of the machine itself (its console), compiled before the program;
    extra: words only this machine has (a name -> how many values it takes), each a ('sys', name, n) step"""
    extra = extra or {}
    tree = ast.parse(source, name)
    if prelude:
        tree.body = ast.parse(prelude, '<the prelude of %s>' % arch).body + tree.body
    p = Program()
    p.word, p.arch = word, arch
    consts = {'WORD': word, 'True': 1, 'False': 0, 'None': 0}
    consts.update(numbers or {})
    texts = {}                  # a name -> the label of a text
    buffers = {}                # a name -> the label of a buffer
    gvars = {}                  # a name -> the label of a variable
    funcs = {}                  # a name -> how many params
    strings = {}                # bytes -> label
    counter = [0]

    def fail(node, why):
        raise Wrong('%s, line %d: %s' % (name, getattr(node, 'lineno', 0), why))

    def text_label(s):
        b = s.encode('utf-8') + b'\0'
        if b not in strings:
            strings[b] = 's_%d' % len(strings)
            p.strings.append((strings[b], b))
        return strings[b]

    texts['ARCH'] = text_label(arch)

    def const_of(node):
        """the number a piece of the program is, if that is known now; else None"""
        if isinstance(node, ast.Constant):
            if isinstance(node.value, bool):
                return int(node.value)
            if isinstance(node.value, int):
                return node.value
            if node.value is None:
                return 0
            return None
        if isinstance(node, ast.Name):
            return consts.get(node.id)
        if isinstance(node, ast.UnaryOp):
            v = const_of(node.operand)
            if v is None:
                return None
            if isinstance(node.op, ast.USub):
                return -v
            if isinstance(node.op, ast.Invert):
                return ~v
            if isinstance(node.op, ast.Not):
                return int(not v)
            return None
        if isinstance(node, ast.BinOp) and type(node.op) in BIN:
            a, b = const_of(node.left), const_of(node.right)
            if a is None or b is None:
                return None
            op = BIN[type(node.op)]
            if op in ('div', 'mod') and b == 0:
                return None
            return FOLD[op](a, b)
        if isinstance(node, ast.Call) and isinstance(node.func, ast.Name) and len(node.args) == 1:
            arg = node.args[0]
            if node.func.id == 'ord' and isinstance(arg, ast.Constant) and isinstance(arg.value, str) and len(arg.value) == 1:
                return ord(arg.value)
            if node.func.id == 'len' and isinstance(arg, ast.Constant) and isinstance(arg.value, str):
                return len(arg.value.encode('utf-8'))
        return None

    # ---- what the top of the file names
    written = set()             # names some function writes by `global`
    for node in ast.walk(tree):
        if isinstance(node, ast.Global):
            written.update(node.names)
    for node in tree.body:
        if isinstance(node, ast.FunctionDef):
            if node.name in BUILT:
                fail(node, 'the name %s is taken by the language' % node.name)
            funcs[node.name] = len(node.args.args)
    for node in tree.body:
        if isinstance(node, ast.FunctionDef) or (isinstance(node, ast.Expr) and isinstance(node.value, ast.Constant)):
            continue
        if not (isinstance(node, ast.Assign) and len(node.targets) == 1 and isinstance(node.targets[0], ast.Name)):
            fail(node, 'at the top of a file: NAME = a number, bytes(N) or a text; and functions')
        nm, v = node.targets[0].id, node.value
        if isinstance(v, ast.Call) and isinstance(v.func, ast.Name) and v.func.id == 'bytes' and len(v.args) == 1:
            size = const_of(v.args[0])
            if size is None or size < 1:
                fail(node, 'bytes(N): N must be a number known now')
            buffers[nm] = 'b_' + nm
            p.buffers.append((buffers[nm], size))
        elif isinstance(v, ast.Constant) and isinstance(v.value, str):
            texts[nm] = text_label(v.value)
        elif const_of(v) is not None:
            if nm in written:
                gvars[nm] = 'g_' + nm
                p.globals.append((gvars[nm], const_of(v)))
            else:
                consts[nm] = const_of(v)
        else:
            fail(node, 'at the top of a file only what is known when compiling can be given')

    # ---- a function
    def function(fn):
        params = [a.arg for a in fn.args.args]
        globs = set()
        for node in ast.walk(fn):
            if isinstance(node, ast.Global):
                globs.update(node.names)
        slots = {nm: i for i, nm in enumerate(params)}

        def slot(nm):
            if nm not in slots:
                slots[nm] = len(slots)
            return slots[nm]
        for node in ast.walk(fn):
            targets = []
            if isinstance(node, ast.Assign):
                targets = node.targets
            elif isinstance(node, (ast.AugAssign, ast.For)):
                targets = [node.target]
            for t in targets:
                if not isinstance(t, ast.Name):
                    fail(node, 'only a plain name can be given a value')
                if t.id not in globs:
                    slot(t.id)
        out = []
        loops = []              # (where `continue` goes, where `break` goes)

        def new_label():
            counter[0] += 1
            return 'L%d' % counter[0]

        def expr(node):
            c = const_of(node)
            if c is not None:
                out.append(('const', c))
                return
            if isinstance(node, ast.Constant) and isinstance(node.value, str):
                out.append(('str', text_label(node.value)))
            elif isinstance(node, ast.Name):
                nm = node.id
                if nm in slots:
                    out.append(('lget', slots[nm]))
                elif nm in gvars:
                    out.append(('gget', gvars[nm]))
                elif nm in texts:
                    out.append(('str', texts[nm]))
                elif nm in buffers:
                    out.append(('addr', buffers[nm]))
                elif nm in funcs:
                    out.append(('faddr', nm))
                else:
                    fail(node, 'the name %s is not known' % nm)
            elif isinstance(node, ast.BinOp) and type(node.op) in BIN:
                expr(node.left)
                out.append(('push',))
                expr(node.right)
                out.append(('bin', BIN[type(node.op)]))
            elif isinstance(node, ast.Compare) and len(node.ops) == 1 and type(node.ops[0]) in CMP:
                expr(node.left)
                out.append(('push',))
                expr(node.comparators[0])
                out.append(('bin', CMP[type(node.ops[0])]))
            elif isinstance(node, ast.UnaryOp) and isinstance(node.op, (ast.USub, ast.Not, ast.Invert)):
                expr(node.operand)
                out.append(('un', {ast.USub: 'neg', ast.Not: 'not', ast.Invert: 'inv'}[type(node.op)]))
            elif isinstance(node, ast.BoolOp):
                end = new_label()
                for i, v in enumerate(node.values):
                    expr(v)
                    if i < len(node.values) - 1:
                        out.append(('jz' if isinstance(node.op, ast.And) else 'jnz', end))
                out.append(('label', end))
            elif isinstance(node, ast.IfExp):
                other, end = new_label(), new_label()
                expr(node.test)
                out.append(('jz', other))
                expr(node.body)
                out.append(('jmp', end))
                out.append(('label', other))
                expr(node.orelse)
                out.append(('label', end))
            elif isinstance(node, ast.Call) and isinstance(node.func, ast.Name):
                nm, args = node.func.id, node.args
                if node.keywords:
                    fail(node, 'a call names no arguments here')
                want = {'peek8': 1, 'peek': 1, 'poke8': 2, 'poke': 2, 'putc': 1, 'getc': 0, 'halt': 0}
                if nm in want:
                    if len(args) != want[nm]:
                        fail(node, '%s takes %d value(s)' % (nm, want[nm]))
                    if nm in ('poke8', 'poke'):
                        expr(args[0])
                        out.append(('push',))
                        expr(args[1])
                    elif args:
                        expr(args[0])
                    out.append((nm,))
                elif nm == 'call':
                    if not args:
                        fail(node, 'call(f, ...) needs the function')
                    for a in args[1:]:
                        expr(a)
                        out.append(('push',))
                    expr(args[0])
                    out.append(('icall', len(args) - 1))
                elif nm in extra:
                    if len(args) != extra[nm]:
                        fail(node, '%s takes %d value(s)' % (nm, extra[nm]))
                    for a in args:
                        expr(a)
                        out.append(('push',))
                    out.append(('sys', nm, len(args)))
                elif nm in funcs:
                    if len(args) != funcs[nm]:
                        fail(node, '%s takes %d value(s), %d given' % (nm, funcs[nm], len(args)))
                    for a in args:
                        expr(a)
                        out.append(('push',))
                    out.append(('call', nm, len(args)))
                else:
                    fail(node, 'no function named %s' % nm)
            else:
                fail(node, 'this is not in low PyTon: ' + type(node).__name__)

        def store(nm, node):
            if nm in globs:
                if nm not in gvars:
                    fail(node, '%s is said global but the top of the file does not give it a number' % nm)
                out.append(('gset', gvars[nm]))
            else:
                out.append(('lset', slots[nm]))

        def block(body):
            for st in body:
                statement(st)

        def statement(st):
            if isinstance(st, ast.Expr):
                if isinstance(st.value, ast.Constant):
                    return
                expr(st.value)
            elif isinstance(st, ast.Assign):
                expr(st.value)
                store(st.targets[0].id, st)
            elif isinstance(st, ast.AugAssign) and type(st.op) in BIN:
                expr(ast.Name(id=st.target.id, ctx=ast.Load(), lineno=st.lineno))
                out.append(('push',))
                expr(st.value)
                out.append(('bin', BIN[type(st.op)]))
                store(st.target.id, st)
            elif isinstance(st, ast.If):
                other, end = new_label(), new_label()
                expr(st.test)
                out.append(('jz', other))
                block(st.body)
                if st.orelse:
                    out.append(('jmp', end))
                out.append(('label', other))
                if st.orelse:
                    block(st.orelse)
                    out.append(('label', end))
            elif isinstance(st, ast.While):
                top, end = new_label(), new_label()
                out.append(('label', top))
                if const_of(st.test) is None or not const_of(st.test):
                    expr(st.test)
                    out.append(('jz', end))
                loops.append((top, end))
                block(st.body)
                loops.pop()
                out.append(('jmp', top))
                out.append(('label', end))
            elif isinstance(st, ast.For):
                it = st.iter
                if not (isinstance(it, ast.Call) and isinstance(it.func, ast.Name) and it.func.id == 'range' and 1 <= len(it.args) <= 2):
                    fail(st, 'for goes over range(n) or range(a, b)')
                i = slots[st.target.id]
                limit = slot('.limit%d' % st.lineno + '.%d' % st.col_offset)
                if len(it.args) == 2:
                    expr(it.args[0])
                else:
                    out.append(('const', 0))
                out.append(('lset', i))
                expr(it.args[-1])
                out.append(('lset', limit))
                top, step, end = new_label(), new_label(), new_label()
                out.extend([('label', top), ('lget', i), ('push',), ('lget', limit), ('bin', 'lt'), ('jz', end)])
                loops.append((step, end))
                block(st.body)
                loops.pop()
                out.extend([('label', step), ('lget', i), ('push',), ('const', 1), ('bin', 'add'), ('lset', i),
                            ('jmp', top), ('label', end)])
            elif isinstance(st, ast.Break):
                out.append(('jmp', loops[-1][1]))
            elif isinstance(st, ast.Continue):
                out.append(('jmp', loops[-1][0]))
            elif isinstance(st, ast.Return):
                if st.value is None:
                    out.append(('const', 0))
                else:
                    expr(st.value)
                out.append(('ret',))
            elif isinstance(st, (ast.Pass, ast.Global)):
                pass
            else:
                fail(st, 'this is not in low PyTon: ' + type(st).__name__)
        block(fn.body)
        out.extend([('const', 0), ('ret',)])
        p.code.append(('func', fn.name, len(params), len(slots) - len(params)))
        p.code.extend(out)
        p.code.append(('endfunc',))

    is_object = funcs.get('socket') == 1 and 'main' not in funcs
    if not is_object and funcs.get('main') != 0:
        raise Wrong('%s: a function main() is needed (or, for an object, socket(text))' % name)
    p.code.append(('func', '__start', 1 if is_object else 0, 0))
    for label, value in p.globals:
        if value or is_object:          # an object begins anew every time it is called
            p.code.extend([('const', value), ('gset', label)])
    if is_object:
        p.code.extend([('lget', 0), ('push',), ('call', 'socket', 1), ('ret',), ('endfunc',)])
    else:
        p.code.extend([('call', 'main', 0), ('halt',), ('endfunc',)])
    for node in tree.body:
        if isinstance(node, ast.FunctionDef):
            function(node)
    return p


class Halt(Exception):
    pass


def run(p, keys=b'', limit=50_000_000, text=b''):
    """the code walked on this machine, as a machine of p.word bytes would: what it wrote to the console"""
    w = p.word
    bits = 8 * w
    mem = bytearray(1 << 16 if w == 2 else 1 << 20)
    where = {}
    at = 0x100
    for label, data in p.strings:
        where[label] = at
        mem[at:at + len(data)] = data
        at += len(data)
    at = (at + 15) & ~15
    for label, size in p.buffers:
        where[label] = at
        at += (size + w - 1) & ~(w - 1)
    for label, _ in p.globals:
        where[label] = at
        at += w
    funcs, faddr = {}, {}
    for i, step in enumerate(p.code):
        if step[0] == 'func':
            funcs[step[1]] = i
            faddr[2 * len(funcs)] = step[1]
    fnum = {name: n for n, name in faddr.items()}
    labels = {step[1]: i for i, step in enumerate(p.code) if step[0] == 'label'}
    out = bytearray()
    keys = list(keys)
    steps = [0]

    def wrap(v):
        v &= (1 << bits) - 1
        return v - (1 << bits) if v >> (bits - 1) else v

    def call(name, args):
        pc = funcs[name]
        slots = list(args) + [0] * p.code[pc][3]
        stack = []
        a = 0
        pc += 1
        while True:
            steps[0] += 1
            if steps[0] > limit:
                raise Halt('too many steps')
            s = p.code[pc]
            k = s[0]
            pc += 1
            if k == 'const':
                a = wrap(s[1])
            elif k in ('str', 'addr'):
                a = where[s[1]]
            elif k == 'faddr':
                a = fnum[s[1]]
            elif k == 'lget':
                a = slots[s[1]]
            elif k == 'lset':
                slots[s[1]] = a
            elif k == 'gget':
                a = wrap(int.from_bytes(mem[where[s[1]]:where[s[1]] + w], 'little'))
            elif k == 'gset':
                mem[where[s[1]]:where[s[1]] + w] = (a & ((1 << bits) - 1)).to_bytes(w, 'little')
            elif k == 'push':
                stack.append(a)
            elif k == 'bin':
                b = stack.pop()
                op = s[1]
                if op in FOLD:
                    a = wrap(FOLD[op](b, a))
                else:
                    a = int({'eq': b == a, 'ne': b != a, 'lt': b < a, 'le': b <= a, 'gt': b > a, 'ge': b >= a}[op])
            elif k == 'un':
                a = wrap(-a) if s[1] == 'neg' else (int(a == 0) if s[1] == 'not' else wrap(~a))
            elif k == 'peek8':
                a = mem[a]
            elif k == 'peek':
                a = wrap(int.from_bytes(mem[a:a + w], 'little'))
            elif k == 'poke8':
                mem[stack.pop()] = a & 255
            elif k == 'poke':
                b = stack.pop()
                mem[b:b + w] = (a & ((1 << bits) - 1)).to_bytes(w, 'little')
            elif k == 'jmp':
                pc = labels[s[1]]
            elif k == 'jz':
                if a == 0:
                    pc = labels[s[1]]
            elif k == 'jnz':
                if a != 0:
                    pc = labels[s[1]]
            elif k == 'call':
                args2 = stack[len(stack) - s[2]:] if s[2] else []
                del stack[len(stack) - s[2]:]
                a = call(s[1], args2)
            elif k == 'icall':
                args2 = stack[len(stack) - s[1]:] if s[1] else []
                del stack[len(stack) - s[1]:]
                a = call(faddr[a], args2)
            elif k == 'ret':
                return a
            elif k == 'putc':
                out.append(a & 255)
            elif k == 'getc':
                if not keys:
                    raise Halt('waiting for a key')
                a = keys.pop(0)
            elif k == 'halt':
                raise Halt('halt')
            elif k == 'endfunc':
                return a
    try:
        if p.code[funcs['__start']][2]:          # an object: called with a text
            mem[at:at + len(text) + 1] = text + b'\0'
            call('__start', [at])
        else:
            call('__start', [])
    except Halt:
        pass
    return bytes(out)
