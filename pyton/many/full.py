# full.py - the full PyTon laid over low PyTon: a program with texts, lists, dicts and tuples
# turned into low PyTon, which front.py and the backs take to every machine.
#
#   text = full.translate(source)        low PyTon: full_rt.py, then the program
#   python pyton/py2many.py prog.py --full --target riscv64
#
# Nothing here knows a processor. A value becomes one word (full_rt.py says how), and what the
# program does with values becomes calls of the functions there:
#   a + b            rt_add(a, b)             x[i]         rt_getitem(x, i)
#   [1, 2]           rt_push(rt_push(rt_new_list(2), 3), 5)        (1 is kept as 3, 2 as 5)
#   if a < b:        if rt_lt(a, b):          "text"       K_0 - made once, when the program starts
#   for x in l:      a while over the places of l          print(a, b)   rt_show(a, 0) ... a new line
# A name of the program gets u_ in front, so that it meets no name of full_rt.py or of low PyTon.
# What is at the top of the file outside functions becomes main(); names given a value there are
# the variables of the program.
#
# What is read: whole numbers, texts (bytes: a letter outside ASCII is several), True False None,
# lists, tuples, dicts; functions with values by place and by default; if while for break continue
# return global; + - * // % ** & | ^ << >> ~ and or not, comparisons and chains of them, in, is;
# x[i], x[a:b], a, b = ...; f"...{x}..."; print len str repr int ord chr abs min max sum sorted
# list tuple dict bool range enumerate; .append .pop .insert .sort .index .join .split .upper .lower
# .find .startswith .endswith .strip .replace .isdigit .get .keys .values .items.
# What is not: fractions, classes (never), try, lambda, a list made by a for inside brackets,
# functions inside functions, arguments by name, a step in a cut. Each is refused with a line.
# A whole number is a word of the machine less one bit, and wraps around there.

import ast
import os
import re

from .front import Wrong

HERE = os.path.dirname(os.path.abspath(__file__))
BINOPS = {ast.Add: 'rt_add', ast.Sub: 'rt_sub2', ast.Mult: 'rt_mul', ast.FloorDiv: 'rt_floordiv', ast.Mod: 'rt_mod',
          ast.Pow: 'rt_pow', ast.BitAnd: 'rt_and', ast.BitOr: 'rt_or', ast.BitXor: 'rt_xor', ast.LShift: 'rt_shl',
          ast.RShift: 'rt_shr'}
ORDER = {ast.Lt: 'rt_lt', ast.Gt: 'rt_gt', ast.LtE: 'rt_le', ast.GtE: 'rt_ge'}
ONE = {'str': 'rt_str', 'repr': 'rt_repr', 'int': 'rt_int', 'ord': 'rt_ord', 'chr': 'rt_chr', 'abs': 'rt_abs', 'sum': 'rt_sum',
       'sorted': 'rt_sorted'}
METHODS = {'append': (1, 1), 'pop': (0, 1), 'insert': (2, 2), 'sort': (0, 0), 'index': (1, 1), 'join': (1, 1), 'split': (0, 1),
           'upper': (0, 0), 'lower': (0, 0), 'find': (1, 1), 'startswith': (1, 1), 'endswith': (1, 1), 'strip': (0, 0),
           'replace': (2, 2), 'isdigit': (0, 0), 'get': (1, 2), 'keys': (0, 0), 'values': (0, 0), 'items': (0, 0)}


def N(name):
    return ast.Name(id=name, ctx=ast.Load())


def K(v):
    return ast.Constant(value=v)


def C(fn, *args):
    return ast.Call(func=N(fn), args=list(args), keywords=[])


def num(n):
    """a whole number as a value"""
    return K(n + n + 1)


def low_is(a, op, b):
    return ast.Compare(left=a, ops=[op], comparators=[b])


def let(name, value):
    return ast.Assign(targets=[ast.Name(id=name, ctx=ast.Store())], value=value)


def translate(source, name='<source>', heap=24000, as_object=False):
    """a program of PyTon as a text of low PyTon (full_rt.py before it). as_object: not main() but
    socket(text) - the program runs anew, with all its memory, every time the seed calls it, and `arg`
    is the text typed after its name"""
    tree = ast.parse(source, name)
    funcs = {}                  # a function of the program -> (its names, their defaults: trees)
    texts = {}                  # a text -> its number
    count = [0]

    def fail(node, why):
        raise Wrong('%s, line %d: %s' % (name, getattr(node, 'lineno', 0), why))

    def temp():
        count[0] += 1
        return 't_%d' % count[0]

    def stored(nodes):
        """the names given a value in these statements, not looking into functions"""
        found = []

        def target(t):
            if isinstance(t, ast.Name):
                if t.id not in found:
                    found.append(t.id)
            elif isinstance(t, (ast.Tuple, ast.List)):
                for e in t.elts:
                    target(e)

        def walk(st):
            if isinstance(st, ast.FunctionDef):
                return
            if isinstance(st, ast.Assign):
                for t in st.targets:
                    target(t)
            elif isinstance(st, (ast.AugAssign, ast.For)):
                target(st.target)
            for part in ('body', 'orelse'):
                for inner in getattr(st, part, []):
                    walk(inner)
        for st in nodes:
            walk(st)
        return found

    top = [st for st in tree.body if not isinstance(st, ast.FunctionDef)]
    program_names = stored(top)
    if as_object and 'arg' not in program_names:
        program_names.append('arg')
    for st in tree.body:
        if isinstance(st, ast.FunctionDef):
            a = st.args
            if a.vararg or a.kwarg or a.kwonlyargs or a.posonlyargs or st.decorator_list:
                fail(st, 'a function takes its values by place here: no *, no **, no decorators')
            funcs[st.name] = ([x.arg for x in a.args], a.defaults)

    def unit(body, known, where):
        """statements of one function (or of the top of the file) made low; known: the names it may read"""

        def text(s):
            if s not in texts:
                texts[s] = len(texts)
            return N('K_%d' % texts[s])

        def simple(node):
            return isinstance(node, (ast.Name, ast.Constant))

        def boolish(node):
            return (isinstance(node, ast.Compare) or (isinstance(node, ast.UnaryOp) and isinstance(node.op, ast.Not))
                    or (isinstance(node, ast.BoolOp) and all(boolish(v) for v in node.values))
                    or (isinstance(node, ast.Constant) and isinstance(node.value, bool)))

        def T(node):
            """a yes or no of low PyTon"""
            if isinstance(node, ast.Compare):
                parts = []
                left = node.left
                for i, (op, right) in enumerate(zip(node.ops, node.comparators)):
                    if i and not simple(left):
                        fail(node, 'in a chain of comparisons the middle is a plain name or number here')
                    a, b = E(left), E(right)
                    if type(op) in ORDER:
                        parts.append(C(ORDER[type(op)], a, b))
                    elif isinstance(op, ast.Eq):
                        parts.append(C('rt_eq', a, b))
                    elif isinstance(op, ast.NotEq):
                        parts.append(low_is(C('rt_eq', a, b), ast.Eq(), K(0)))
                    elif isinstance(op, ast.Is):
                        parts.append(low_is(a, ast.Eq(), b))
                    elif isinstance(op, ast.IsNot):
                        parts.append(low_is(a, ast.NotEq(), b))
                    elif isinstance(op, ast.In):
                        parts.append(C('rt_in', a, b))
                    else:
                        parts.append(low_is(C('rt_in', a, b), ast.Eq(), K(0)))
                    left = right
                return parts[0] if len(parts) == 1 else ast.BoolOp(op=ast.And(), values=parts)
            if isinstance(node, ast.BoolOp):
                return ast.BoolOp(op=node.op, values=[T(v) for v in node.values])
            if isinstance(node, ast.UnaryOp) and isinstance(node.op, ast.Not):
                return low_is(T(node.operand), ast.Eq(), K(0))
            if isinstance(node, ast.Constant) and isinstance(node.value, bool):
                return K(int(node.value))
            return C('rt_truth', E(node))

        def call(node):
            f, args = node.func, node.args
            if node.keywords or any(isinstance(a, ast.Starred) for a in args):
                fail(node, 'a call gives its values by place here')
            if isinstance(f, ast.Attribute):
                m = f.attr
                if m not in METHODS:
                    fail(node, 'what .%s does is not written yet' % m)
                if not METHODS[m][0] <= len(args) <= METHODS[m][1]:
                    fail(node, '.%s takes %d value(s)' % (m, METHODS[m][0]))
                o = E(f.value)
                a = [E(x) for x in args]
                if m == 'append':
                    return C('rt_append', o, a[0])
                if m == 'pop':
                    return C('rt_pop', o, a[0] if a else num(-1))
                if m == 'insert':
                    return C('rt_insert', o, a[0], a[1])
                if m == 'sort':
                    return C('rt_sort', o)
                if m == 'index':
                    return C('rt_where', o, a[0])
                if m == 'join':
                    return C('rt_join', o, a[0])
                if m == 'split':
                    return C('rt_split', o, a[0] if a else K(0))
                if m in ('upper', 'lower'):
                    return C('rt_case', o, K(int(m == 'upper')))
                if m == 'find':
                    return C('rt_findv', o, a[0])
                if m in ('startswith', 'endswith'):
                    return C('rt_starts', o, a[0], K(int(m == 'endswith')))
                if m == 'strip':
                    return C('rt_strip', o)
                if m == 'replace':
                    return C('rt_replace', o, a[0], a[1])
                if m == 'isdigit':
                    return C('rt_isdigit', o)
                if m == 'get':
                    return C('rt_get', o, a[0], a[1] if len(a) > 1 else K(0))
                return C('rt_keys', o, K(('keys', 'values', 'items').index(m)))
            if not isinstance(f, ast.Name):
                fail(node, 'only a function by its name can be called')
            nm = f.id
            if nm in funcs:
                names, defaults = funcs[nm]
                if not len(names) - len(defaults) <= len(args) <= len(names):
                    fail(node, '%s takes %d value(s), %d given' % (nm, len(names), len(args)))
                rest = defaults[len(defaults) - (len(names) - len(args)):] if len(args) < len(names) else []
                return C('u_' + nm, *[E(x) for x in list(args) + list(rest)])
            n = len(args)

            def want(lo, hi=None):
                if not lo <= n <= (hi or lo):
                    fail(node, '%s takes %d value(s)' % (nm, lo))
            if nm in ONE:
                want(1)
                return C(ONE[nm], E(args[0]))
            if nm == 'len':
                want(1)
                return C('rt_tag', C('rt_len', E(args[0])))
            if nm == 'bool':
                want(1)
                return C('rt_bool', T(args[0]))
            if nm in ('min', 'max'):
                if n == 1:
                    return C('rt_most', E(args[0]), K(int(nm == 'max')))
                if n < 2:
                    fail(node, nm + ' takes a list or two values and more')
                out = E(args[0])
                for x in args[1:]:
                    out = C('rt_' + nm + '2', out, E(x))
                return out
            if nm == 'range':
                want(1, 3)
                return C('rt_range', E(args[0]) if n > 1 else num(0), E(args[1] if n > 1 else args[0]), E(args[2]) if n > 2 else num(1))
            if nm == 'list':
                want(0, 1)
                if n and isinstance(args[0], ast.Call) and isinstance(args[0].func, ast.Name) and args[0].func.id == 'range':
                    return E(args[0])
                return C('rt_list', E(args[0])) if n else C('rt_new_list', K(4))
            if nm == 'tuple':
                want(0, 1)
                return C('rt_tuple', C('rt_list', E(args[0])) if n else C('rt_new_list', K(4)))
            if nm == 'dict':
                want(0)
                return C('rt_new_dict')
            if nm == 'print':
                fail(node, 'print stands as a line of its own')
            fail(node, 'no function named %s' % nm)

        def E(node):
            """a value"""
            if isinstance(node, ast.Constant):
                v = node.value
                if isinstance(v, bool):
                    return K(4 if v else 2)
                if v is None:
                    return K(0)
                if isinstance(v, int):
                    return num(v)
                if isinstance(v, str):
                    return text(v)
                fail(node, 'fractions are not in the PyTon of many machines yet')
            if isinstance(node, ast.Name):
                if node.id not in known:
                    fail(node, 'the name %s is not known' % node.id)
                return N('u_' + node.id)
            if isinstance(node, ast.BinOp):
                if type(node.op) not in BINOPS:
                    fail(node, '/ gives a fraction, and fractions are not here yet: write //')
                return C(BINOPS[type(node.op)], E(node.left), E(node.right))
            if isinstance(node, ast.UnaryOp):
                if isinstance(node.op, ast.Not):
                    return C('rt_bool', T(node))
                if isinstance(node.op, ast.USub):
                    if isinstance(node.operand, ast.Constant) and type(node.operand.value) is int:
                        return num(-node.operand.value)
                    return C('rt_neg', E(node.operand))
                if isinstance(node.op, ast.Invert):
                    return C('rt_inv', E(node.operand))
                return E(node.operand)
            if isinstance(node, ast.Compare):
                return C('rt_bool', T(node))
            if isinstance(node, ast.BoolOp):
                if boolish(node):
                    return C('rt_bool', T(node))
                out = E(node.values[-1])
                for v in reversed(node.values[:-1]):
                    if not simple(v):
                        fail(node, 'the value of `and` / `or` is taken only when what stands before it is a plain name: use if')
                    yes, no = (E(v), out) if isinstance(node.op, ast.Or) else (out, E(v))
                    out = ast.IfExp(test=T(v), body=yes, orelse=no)
                return out
            if isinstance(node, ast.IfExp):
                return ast.IfExp(test=T(node.test), body=E(node.body), orelse=E(node.orelse))
            if isinstance(node, ast.Call):
                return call(node)
            if isinstance(node, ast.Subscript):
                s = node.slice
                if isinstance(s, ast.Slice):
                    if s.step is not None:
                        fail(node, 'a cut with a step is not written yet')
                    return C('rt_slice', E(node.value), E(s.lower) if s.lower else K(0), E(s.upper) if s.upper else K(0))
                return C('rt_getitem', E(node.value), E(s))
            if isinstance(node, (ast.List, ast.Tuple)):
                out = C('rt_new_list', K(len(node.elts)))
                for e in node.elts:
                    if isinstance(e, ast.Starred):
                        fail(node, 'a * inside a list is not written yet')
                    out = C('rt_push', out, E(e))
                return C('rt_tuple', out) if isinstance(node, ast.Tuple) else out
            if isinstance(node, ast.Dict):
                out = C('rt_new_dict')
                for k, v in zip(node.keys, node.values):
                    if k is None:
                        fail(node, 'a ** inside a dict is not written yet')
                    out = C('rt_dput', out, E(k), E(v))
                return out
            if isinstance(node, ast.JoinedStr):
                out = None
                for v in node.values:
                    if isinstance(v, ast.Constant):
                        part = text(v.value)
                    elif v.format_spec is not None or v.conversion not in (-1, 114, 115):
                        fail(node, 'a format after : in an f-text is not written yet')
                    else:
                        part = C('rt_repr' if v.conversion == 114 else 'rt_str', E(v.value))
                    out = part if out is None else C('rt_add', out, part)
                return out if out is not None else text('')
            fail(node, 'this is not in the PyTon of many machines yet: ' + type(node).__name__)

        def give(target, value):
            """the statements that put a value (a low tree) where the target says"""
            if isinstance(target, ast.Name):
                return [let('u_' + target.id, value)]
            if isinstance(target, ast.Subscript):
                if isinstance(target.slice, ast.Slice):
                    fail(target, 'a cut cannot be given a value yet')
                return [ast.Expr(C('rt_setitem', E(target.value), E(target.slice), value))]
            if isinstance(target, (ast.Tuple, ast.List)):
                t = temp()
                out = [let(t, value)]
                for i, e in enumerate(target.elts):
                    out += give(e, C('rt_getitem', N(t), num(i)))
                return out
            fail(target, 'this cannot be given a value')

        def block(sts):
            out = []
            for st in sts:
                out += S(st)
            return out or [ast.Pass()]

        def loop(st):
            if st.orelse:
                fail(st, 'else after a loop is not written yet')
            it = st.iter
            body = block(st.body)
            if isinstance(it, ast.Call) and isinstance(it.func, ast.Name) and it.func.id == 'range' and not it.keywords:
                a = it.args
                if not 1 <= len(a) <= 3:
                    fail(st, 'range takes one to three values')
                step = 1
                if len(a) == 3:
                    s = a[2]
                    if isinstance(s, ast.UnaryOp) and isinstance(s.op, ast.USub) and isinstance(s.operand, ast.Constant):
                        step = -s.operand.value
                    elif isinstance(s, ast.Constant) and type(s.value) is int:
                        step = s.value
                    else:
                        fail(st, 'the step of a range in a for is a number written there')
                    if step == 0:
                        fail(st, 'a range cannot go by nought')
                lo = C('rt_num', E(a[0])) if len(a) > 1 else K(0)
                hi = C('rt_num', E(a[1] if len(a) > 1 else a[0]))
                i = temp()
                if step == 1:
                    return [ast.For(target=ast.Name(id=i, ctx=ast.Store()), iter=C('range', lo, hi),
                                    body=give(st.target, C('rt_tag', N(i))) + body, orelse=[])]
                end = temp()
                return [let(i, lo), let(end, hi),
                        ast.While(test=low_is(N(i), ast.Lt() if step > 0 else ast.Gt(), N(end)),
                                  body=give(st.target, C('rt_tag', N(i))) + [let(i, ast.BinOp(N(i), ast.Add(), K(step)))] + body, orelse=[])]
            s, i = temp(), temp()
            both = (isinstance(it, ast.Call) and isinstance(it.func, ast.Name) and it.func.id == 'enumerate' and len(it.args) == 1
                    and isinstance(st.target, ast.Tuple) and len(st.target.elts) == 2)
            if both:
                head = give(st.target.elts[0], C('rt_tag', N(i))) + give(st.target.elts[1], C('rt_at', N(s), N(i)))
                it = it.args[0]
            else:
                head = give(st.target, C('rt_at', N(s), N(i)))
            return [let(s, C('rt_iter', E(it))), let(i, K(0)),
                    ast.While(test=low_is(N(i), ast.Lt(), C('rt_len', N(s))),
                              body=head + [let(i, ast.BinOp(N(i), ast.Add(), K(1)))] + body, orelse=[])]

        def show(node):
            sep, end = ' ', '\n'
            for k in node.keywords:
                if k.arg not in ('sep', 'end') or not (isinstance(k.value, ast.Constant) and isinstance(k.value.value, str)):
                    fail(node, 'print takes sep= and end= as texts written there')
                if k.arg == 'sep':
                    sep = k.value.value
                else:
                    end = k.value.value
            out = []
            for i, a in enumerate(node.args):
                if i and sep:
                    out.append(ast.Expr(C('rt_outz', K(sep))))
                out.append(ast.Expr(C('rt_show', E(a), K(0))))
            if end:
                out.append(ast.Expr(C('rt_outz', K(end.replace('\n', '\r\n')))))
            return out

        def S(st):
            if isinstance(st, ast.Expr):
                v = st.value
                if isinstance(v, ast.Constant):
                    return []
                if isinstance(v, ast.Call) and isinstance(v.func, ast.Name) and v.func.id == 'print' and 'print' not in funcs:
                    return show(v)
                return [ast.Expr(E(v))]
            if isinstance(st, ast.Assign):
                if len(st.targets) == 1 and isinstance(st.targets[0], ast.Tuple) and isinstance(st.value, ast.Tuple) \
                        and len(st.targets[0].elts) == len(st.value.elts):
                    names = [temp() for _ in st.value.elts]         # a, b = b, a: every value first, then every name
                    out = [let(n, E(v)) for n, v in zip(names, st.value.elts)]
                    for t, n in zip(st.targets[0].elts, names):
                        out += give(t, N(n))
                    return out
                if len(st.targets) == 1:
                    return give(st.targets[0], E(st.value))
                t = temp()
                out = [let(t, E(st.value))]
                for target in st.targets:
                    out += give(target, N(t))
                return out
            if isinstance(st, ast.AugAssign):
                if type(st.op) not in BINOPS:
                    fail(st, '/ gives a fraction, and fractions are not here yet: write //')
                t = st.target
                if isinstance(t, ast.Subscript) and not (simple(t.value) and simple(t.slice)):
                    fail(st, 'x[i] += ... wants x and i to be plain names here')
                now = ast.Name(id=t.id, ctx=ast.Load()) if isinstance(t, ast.Name) else ast.Subscript(value=t.value, slice=t.slice, ctx=ast.Load())
                ast.copy_location(now, st)
                return give(t, C(BINOPS[type(st.op)], E(now), E(st.value)))
            if isinstance(st, ast.If):
                if isinstance(st.test, ast.Compare) and isinstance(st.test.left, ast.Name) and st.test.left.id == '__name__':
                    return block(st.body)
                return [ast.If(test=T(st.test), body=block(st.body), orelse=block(st.orelse) if st.orelse else [])]
            if isinstance(st, ast.While):
                if st.orelse:
                    fail(st, 'else after a loop is not written yet')
                return [ast.While(test=T(st.test), body=block(st.body), orelse=[])]
            if isinstance(st, ast.For):
                return loop(st)
            if isinstance(st, ast.Return):
                if where is None:
                    fail(st, 'return stands in a function')
                return [ast.Return(value=E(st.value) if st.value else K(0))]
            if isinstance(st, (ast.Break, ast.Continue, ast.Pass)):
                return [st]
            if isinstance(st, ast.Global):
                for n in st.names:
                    if n not in program_names:
                        fail(st, '%s is said global but the top of the file gives it no value' % n)
                return [ast.Global(names=['u_' + n for n in st.names])]
            if isinstance(st, ast.FunctionDef):
                fail(st, 'a function inside a function is not written yet')
            if isinstance(st, ast.ClassDef):
                fail(st, 'PyTon has no classes: a program is objects, not classes')
            fail(st, 'this is not in the PyTon of many machines yet: ' + type(st).__name__)

        return block(body)

    def function(name_, params, body):
        f = ast.parse('def %s(%s):\n    pass\n' % (name_, ', '.join(params))).body[0]
        f.body = body
        return f

    out = []
    for st in tree.body:
        if isinstance(st, ast.FunctionDef):
            names = funcs[st.name][0]
            known = set(names) | set(stored(st.body)) | set(program_names)
            out.append(function('u_' + st.name, ['u_' + n for n in names], unit(st.body, known, st.name)))
    main = unit(top, set(program_names), None)
    head = [let('u_' + n, K(0)) for n in program_names] + [let('K_%d' % i, K(0)) for i in range(len(texts))]
    said = [ast.Global(names=['K_%d' % i for i in range(len(texts))])] if texts else []
    out.append(function('rt_texts', [], said + [let('K_%d' % i, C('rt_text', K(s))) for s, i in texts.items()] + [ast.Return(value=K(0))]))
    said = [ast.Global(names=['u_' + n for n in program_names] + (['HP', 'SINK'] if as_object else []))] if program_names or as_object else []
    if as_object:
        fresh = [let('HP', K(0)), let('SINK', K(0))] + [let('u_' + n, K(0)) for n in program_names]
        out.append(function('socket', ['z'], said + fresh + [ast.Expr(C('rt_texts')), let('u_arg', C('rt_text', N('z')))] + main
                            + [ast.Return(value=K(0))]))
    else:
        out.append(function('main', [], said + [ast.Expr(C('rt_texts'))] + main + [ast.Expr(C('halt'))]))
    module = ast.Module(body=head + out, type_ignores=[])
    ast.fix_missing_locations(module)
    rt = open(os.path.join(HERE, 'full_rt.py'), encoding='utf-8').read()
    rt = re.sub(r'(?m)^HEAPSIZE = \d+$', 'HEAPSIZE = %d' % heap, rt)
    return rt + '\n\n# ---------------------------------------------------------------- the program (%s), made low by full.py\n\n' % name \
        + ast.unparse(module) + '\n'
