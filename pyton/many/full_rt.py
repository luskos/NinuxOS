# full_rt.py - what the full PyTon stands on, on every machine: written in low PyTon.
#
# pyton/many/full.py turns a program of PyTon (texts, lists, dicts, tuples, numbers, True False
# None) into low PyTon: every `a + b` there becomes rt_add(a, b) here, every `x[i]` rt_getitem.
# This file is put before the program and compiled with it by front.py - so it runs wherever a
# back exists, and nothing of it is written for one processor.
#
# A value is one word of the machine:
#   an odd word        a whole number: n is kept as n + n + 1
#   0  2  4            None  False  True
#   another even word  where an object lies:  [kind] [how long] ...
#       a text   1: its bytes follow, and a zero after them
#       a list   2, a tuple 5: [room] [where its values lie]
#       a dict   3: [0] [the list of its keys] [the list of its values]
# Memory is taken from HEAP one piece after another and not given back yet (no collector here:
# a program that makes more than the heap holds stops with a line that says so).
# Functions here speak in two kinds of numbers: plain ones of the machine ("low": counts, places,
# 1 / 0 for yes / no) and values as above; what each takes and gives is said where it matters.

HEAPSIZE = 24000
HEAP = bytes(HEAPSIZE)
HP = 0
SINK = 0
OUT = 0


def rt_out(c):
    global OUT
    if SINK == 0:
        putc(c)
    else:
        if OUT - HEAP >= HEAPSIZE - 1:
            rt_die("no memory left")
        poke8(OUT, c)
        OUT = OUT + 1
    return 0


def rt_outz(z):
    while peek8(z) != 0:
        rt_out(peek8(z))
        z += 1
    return 0


def rt_die(z):
    global SINK
    SINK = 0
    rt_outz("PyTon stops: ")
    rt_outz(z)
    rt_out(13)
    rt_out(10)
    halt()
    return 0


def rt_alloc(n):
    global HP
    n = (n + WORD - 1) & (0 - WORD)
    if HP + n > HEAPSIZE:
        rt_die("no memory left")
    p = HEAP + HP
    HP = HP + n
    return p


def rt_n(x):
    if x < 0:
        return 0 - ((1 - x) >> 1)
    return x >> 1


def rt_tag(n):
    return n + n + 1


def rt_bool(yes):
    if yes:
        return 4
    return 2


def rt_type(x):
    if x & 1:
        return 0
    if x == 0:
        return 6
    if x == 2 or x == 4:
        return 7
    return peek(x)


# ---------------------------------------------------------------- texts

def rt_new_str(n):
    p = rt_alloc(2 * WORD + n + 1)
    poke(p, 1)
    poke(p + WORD, n)
    poke8(p + 2 * WORD + n, 0)
    return p


def rt_copy(to, of, n):
    for i in range(n):
        poke8(to + i, peek8(of + i))
    return 0


def rt_text(z):
    n = 0
    while peek8(z + n) != 0:
        n += 1
    p = rt_new_str(n)
    rt_copy(p + 2 * WORD, z, n)
    return p


def rt_char(c):
    p = rt_new_str(1)
    poke8(p + 2 * WORD, c)
    return p


def rt_sub(s, a, b):
    p = rt_new_str(b - a)
    rt_copy(p + 2 * WORD, s + 2 * WORD + a, b - a)
    return p


def rt_begin():
    global SINK, OUT
    SINK = 1
    OUT = HEAP + HP + 2 * WORD
    return 0


def rt_end():
    global SINK
    SINK = 0
    return rt_new_str(OUT - HEAP - HP - 2 * WORD)


def rt_outs(s):
    n = peek(s + WORD)
    for i in range(n):
        rt_out(peek8(s + 2 * WORD + i))
    return 0


def rt_outn(n):
    if n < 0:
        rt_out(45)
        n = 0 - n
    if n >= 10:
        rt_outn(n // 10)
    rt_out(48 + n % 10)
    return 0


def rt_find(s, sub, start):
    n = peek(s + WORD)
    m = peek(sub + WORD)
    i = start
    while i + m <= n:
        j = 0
        while j < m and peek8(s + 2 * WORD + i + j) == peek8(sub + 2 * WORD + j):
            j += 1
        if j == m:
            return i
        i += 1
    return 0 - 1


# ---------------------------------------------------------------- lists, tuples, dicts

def rt_new_list(room):
    if room < 4:
        room = 4
    p = rt_alloc(4 * WORD)
    poke(p, 2)
    poke(p + WORD, 0)
    poke(p + 2 * WORD, room)
    poke(p + 3 * WORD, rt_alloc(room * WORD))
    return p


def rt_lat(l, i):
    return peek(peek(l + 3 * WORD) + i * WORD)


def rt_lput(l, i, v):
    poke(peek(l + 3 * WORD) + i * WORD, v)
    return 0


def rt_push(l, v):
    n = peek(l + WORD)
    room = peek(l + 2 * WORD)
    if n == room:
        more = rt_alloc(2 * room * WORD)
        was = peek(l + 3 * WORD)
        for i in range(n):
            poke(more + i * WORD, peek(was + i * WORD))
        poke(l + 2 * WORD, 2 * room)
        poke(l + 3 * WORD, more)
    poke(peek(l + 3 * WORD) + n * WORD, v)
    poke(l + WORD, n + 1)
    return l


def rt_tuple(l):
    poke(l, 5)
    return l


def rt_part(l, a, b, kind):
    p = rt_new_list(b - a)
    i = a
    while i < b:
        rt_push(p, rt_lat(l, i))
        i += 1
    poke(p, kind)
    return p


def rt_new_dict():
    p = rt_alloc(4 * WORD)
    poke(p, 3)
    poke(p + WORD, 0)
    poke(p + 2 * WORD, rt_new_list(4))
    poke(p + 3 * WORD, rt_new_list(4))
    return p


def rt_dfind(d, k):
    keys = peek(d + 2 * WORD)
    n = peek(keys + WORD)
    for i in range(n):
        if rt_eq(rt_lat(keys, i), k):
            return i
    return 0 - 1


def rt_dput(d, k, v):
    i = rt_dfind(d, k)
    if i < 0:
        rt_push(peek(d + 2 * WORD), k)
        rt_push(peek(d + 3 * WORD), v)
    else:
        rt_lput(peek(d + 3 * WORD), i, v)
    return d


# ---------------------------------------------------------------- asking a value

def rt_len(x):
    t = rt_type(x)
    if t == 1 or t == 2 or t == 5:
        return peek(x + WORD)
    if t == 3:
        return peek(peek(x + 2 * WORD) + WORD)
    rt_die("this has no length")
    return 0


def rt_truth(x):
    if x & 1:
        return x != 1
    if x == 0 or x == 2:
        return 0
    if x == 4:
        return 1
    return rt_len(x) != 0


def rt_eq(a, b):
    if a == b:
        return 1
    ta = rt_type(a)
    if ta != rt_type(b):
        return 0
    if ta == 1:
        n = peek(a + WORD)
        if n != peek(b + WORD):
            return 0
        for i in range(n):
            if peek8(a + 2 * WORD + i) != peek8(b + 2 * WORD + i):
                return 0
        return 1
    if ta == 2 or ta == 5:
        n = peek(a + WORD)
        if n != peek(b + WORD):
            return 0
        for i in range(n):
            if rt_eq(rt_lat(a, i), rt_lat(b, i)) == 0:
                return 0
        return 1
    return 0


def rt_lt(a, b):
    if a & b & 1:
        return a < b
    if rt_type(a) == 1 and rt_type(b) == 1:
        na = peek(a + WORD)
        nb = peek(b + WORD)
        i = 0
        while i < na and i < nb:
            ca = peek8(a + 2 * WORD + i)
            cb = peek8(b + 2 * WORD + i)
            if ca != cb:
                return ca < cb
            i += 1
        return na < nb
    rt_die("these two cannot be put in order")
    return 0


def rt_gt(a, b):
    return rt_lt(b, a)


def rt_le(a, b):
    return rt_lt(b, a) == 0


def rt_ge(a, b):
    return rt_lt(a, b) == 0


def rt_in(x, c):
    t = rt_type(c)
    if t == 1:
        if rt_type(x) != 1:
            rt_die("only a text can be looked for in a text")
        return rt_find(c, x, 0) >= 0
    if t == 3:
        return rt_dfind(c, x) >= 0
    if t == 2 or t == 5:
        n = peek(c + WORD)
        for i in range(n):
            if rt_eq(rt_lat(c, i), x):
                return 1
        return 0
    rt_die("nothing can be looked for in this")
    return 0


def rt_index(i, n):
    if i & 1 == 0:
        rt_die("a place in a list is a whole number")
    k = rt_n(i)
    if k < 0:
        k = k + n
    if k < 0 or k >= n:
        rt_die("there is no such place (index out of range)")
    return k


def rt_getitem(o, i):
    t = rt_type(o)
    if t == 1:
        return rt_char(peek8(o + 2 * WORD + rt_index(i, peek(o + WORD))))
    if t == 2 or t == 5:
        return rt_lat(o, rt_index(i, peek(o + WORD)))
    if t == 3:
        k = rt_dfind(o, i)
        if k < 0:
            rt_die("the dict has no such key")
        return rt_lat(peek(o + 3 * WORD), k)
    rt_die("this has no places to take from")
    return 0


def rt_setitem(o, i, v):
    t = rt_type(o)
    if t == 2:
        rt_lput(o, rt_index(i, peek(o + WORD)), v)
    elif t == 3:
        rt_dput(o, i, v)
    else:
        rt_die("nothing can be put into this")
    return 0


def rt_edge(i, n, none):
    if i == 0:
        return none
    if i & 1 == 0:
        rt_die("a place in a list is a whole number")
    k = rt_n(i)
    if k < 0:
        k = k + n
    if k < 0:
        k = 0
    if k > n:
        k = n
    return k


def rt_slice(o, a, b):
    t = rt_type(o)
    if t != 1 and t != 2 and t != 5:
        rt_die("this cannot be cut")
    n = peek(o + WORD)
    lo = rt_edge(a, n, 0)
    hi = rt_edge(b, n, n)
    if hi < lo:
        hi = lo
    if t == 1:
        return rt_sub(o, lo, hi)
    return rt_part(o, lo, hi, t)


def rt_iter(x):
    t = rt_type(x)
    if t == 3:
        return peek(x + 2 * WORD)
    if t != 1 and t != 2 and t != 5:
        rt_die("this cannot be gone over")
    return x


def rt_at(s, i):
    if peek(s) == 1:
        return rt_char(peek8(s + 2 * WORD + i))
    return rt_lat(s, i)


# ---------------------------------------------------------------- showing

def rt_show(x, quoted):
    t = rt_type(x)
    if t == 0:
        rt_outn(rt_n(x))
    elif t == 1:
        if quoted:
            rt_out(39)
        rt_outs(x)
        if quoted:
            rt_out(39)
    elif t == 6:
        rt_outz("None")
    elif t == 7:
        if x == 4:
            rt_outz("True")
        else:
            rt_outz("False")
    elif t == 3:
        keys = peek(x + 2 * WORD)
        n = peek(keys + WORD)
        rt_out(123)
        for i in range(n):
            if i:
                rt_outz(", ")
            rt_show(rt_lat(keys, i), 1)
            rt_outz(": ")
            rt_show(rt_lat(peek(x + 3 * WORD), i), 1)
        rt_out(125)
    else:
        n = peek(x + WORD)
        rt_out(91 if t == 2 else 40)
        for i in range(n):
            if i:
                rt_outz(", ")
            rt_show(rt_lat(x, i), 1)
        if t == 5 and n == 1:
            rt_out(44)
        rt_out(93 if t == 2 else 41)
    return 0


def rt_str(x):
    if rt_type(x) == 1:
        return x
    rt_begin()
    rt_show(x, 0)
    return rt_end()


def rt_repr(x):
    rt_begin()
    rt_show(x, 1)
    return rt_end()


def rt_int(x):
    t = rt_type(x)
    if t == 0:
        return x
    if t == 7:
        return 3 if x == 4 else 1
    if t != 1:
        rt_die("this cannot be made a whole number")
    n = peek(x + WORD)
    i = 0
    while i < n and peek8(x + 2 * WORD + i) == 32:
        i += 1
    minus = 0
    if i < n and (peek8(x + 2 * WORD + i) == 45 or peek8(x + 2 * WORD + i) == 43):
        minus = peek8(x + 2 * WORD + i) == 45
        i += 1
    v = 0
    some = 0
    while i < n and peek8(x + 2 * WORD + i) >= 48 and peek8(x + 2 * WORD + i) <= 57:
        v = v * 10 + peek8(x + 2 * WORD + i) - 48
        some = 1
        i += 1
    while i < n and peek8(x + 2 * WORD + i) == 32:
        i += 1
    if some == 0 or i != n:
        rt_die("the text is not a whole number")
    if minus:
        v = 0 - v
    return rt_tag(v)


def rt_ord(s):
    if rt_type(s) != 1 or peek(s + WORD) != 1:
        rt_die("ord takes a text of one letter")
    return rt_tag(peek8(s + 2 * WORD))


def rt_chr(n):
    return rt_char(rt_n(n) & 255)


# ---------------------------------------------------------------- counting

def rt_num(x):
    if x & 1 == 0:
        rt_die("a whole number is expected here")
    return rt_n(x)


def rt_add(a, b):
    if a & b & 1:
        return a + b - 1
    ta = rt_type(a)
    tb = rt_type(b)
    if ta == 1 and tb == 1:
        na = peek(a + WORD)
        nb = peek(b + WORD)
        p = rt_new_str(na + nb)
        rt_copy(p + 2 * WORD, a + 2 * WORD, na)
        rt_copy(p + 2 * WORD + na, b + 2 * WORD, nb)
        return p
    if ta == tb and (ta == 2 or ta == 5):
        p = rt_part(a, 0, peek(a + WORD), ta)
        n = peek(b + WORD)
        for i in range(n):
            rt_push(p, rt_lat(b, i))
        return p
    rt_die("these two cannot be added")
    return 0


def rt_sub2(a, b):
    if a & b & 1:
        return a - b + 1
    rt_die("these two cannot be taken one from the other")
    return 0


def rt_mul(a, b):
    if a & b & 1:
        return rt_tag(rt_n(a) * rt_n(b))
    if a & 1:
        t = a
        a = b
        b = t
    ta = rt_type(a)
    k = rt_num(b)
    if ta == 1:
        rt_begin()
        for i in range(k):
            rt_outs(a)
        return rt_end()
    if ta == 2 or ta == 5:
        p = rt_new_list(4)
        n = peek(a + WORD)
        for i in range(k):
            for j in range(n):
                rt_push(p, rt_lat(a, j))
        poke(p, ta)
        return p
    rt_die("these two cannot be multiplied")
    return 0


def rt_div(x, y):
    if y == 0:
        rt_die("division by nought")
    ax = x
    ay = y
    if ax < 0:
        ax = 0 - ax
    if ay < 0:
        ay = 0 - ay
    q = ax // ay
    if (x < 0) != (y < 0):
        q = 0 - q
        if q * y != x:
            q = q - 1
    return q


def rt_floordiv(a, b):
    return rt_tag(rt_div(rt_num(a), rt_num(b)))


def rt_mod(a, b):
    x = rt_num(a)
    y = rt_num(b)
    return rt_tag(x - rt_div(x, y) * y)


def rt_pow(a, b):
    x = rt_num(a)
    k = rt_num(b)
    if k < 0:
        rt_die("a power below nought gives a fraction")
    r = 1
    for i in range(k):
        r = r * x
    return rt_tag(r)


def rt_neg(a):
    return rt_tag(0 - rt_num(a))


def rt_inv(a):
    return rt_tag(0 - rt_num(a) - 1)


def rt_abs(a):
    x = rt_num(a)
    if x < 0:
        x = 0 - x
    return rt_tag(x)


def rt_and(a, b):
    rt_num(a)
    rt_num(b)
    return a & b


def rt_or(a, b):
    rt_num(a)
    rt_num(b)
    return a | b


def rt_xor(a, b):
    rt_num(a)
    rt_num(b)
    return (a ^ b) | 1


def rt_shl(a, b):
    return rt_tag(rt_num(a) << rt_num(b))


def rt_shr(a, b):
    x = rt_num(a)
    k = rt_num(b)
    if x < 0:
        return rt_tag(0 - ((0 - x - 1) >> k) - 1)
    return rt_tag(x >> k)


def rt_min2(a, b):
    if rt_lt(b, a):
        return b
    return a


def rt_max2(a, b):
    if rt_lt(a, b):
        return b
    return a


def rt_most(l, big):
    l = rt_iter(l)
    n = peek(l + WORD)
    if n == 0:
        rt_die("nothing to choose from")
    best = rt_at(l, 0)
    for i in range(n):
        v = rt_at(l, i)
        if (big and rt_lt(best, v)) or (big == 0 and rt_lt(v, best)):
            best = v
    return best


def rt_sum(l):
    l = rt_iter(l)
    n = peek(l + WORD)
    r = 1
    for i in range(n):
        r = rt_add(r, rt_at(l, i))
    return r


# ---------------------------------------------------------------- what lists do

def rt_islist(l):
    if rt_type(l) != 2:
        rt_die("a list is expected here")
    return 0


def rt_append(l, v):
    rt_islist(l)
    rt_push(l, v)
    return 0


def rt_pop(l, i):
    rt_islist(l)
    n = peek(l + WORD)
    k = rt_index(i, n)
    v = rt_lat(l, k)
    while k < n - 1:
        rt_lput(l, k, rt_lat(l, k + 1))
        k += 1
    poke(l + WORD, n - 1)
    return v


def rt_insert(l, i, v):
    rt_islist(l)
    n = peek(l + WORD)
    k = rt_edge(i, n, 0)
    rt_push(l, 0)
    j = n
    while j > k:
        rt_lput(l, j, rt_lat(l, j - 1))
        j = j - 1
    rt_lput(l, k, v)
    return 0


def rt_where(o, v):
    if rt_type(o) == 1:
        k = rt_find(o, v, 0)
        if k < 0:
            rt_die("the text is not in it")
        return rt_tag(k)
    n = rt_len(o)
    for i in range(n):
        if rt_eq(rt_lat(o, i), v):
            return rt_tag(i)
    rt_die("the value is not in the list")
    return 0


def rt_sort(l):
    rt_islist(l)
    n = peek(l + WORD)
    for i in range(1, n):
        v = rt_lat(l, i)
        j = i
        while j > 0 and rt_lt(v, rt_lat(l, j - 1)):
            rt_lput(l, j, rt_lat(l, j - 1))
            j = j - 1
        rt_lput(l, j, v)
    return 0


def rt_list(x):
    x = rt_iter(x)
    n = peek(x + WORD)
    p = rt_new_list(n)
    for i in range(n):
        rt_push(p, rt_at(x, i))
    return p


def rt_sorted(x):
    p = rt_list(x)
    rt_sort(p)
    return p


def rt_range(a, b, step):
    lo = rt_num(a)
    hi = rt_num(b)
    d = rt_num(step)
    if d == 0:
        rt_die("a range cannot go by nought")
    p = rt_new_list(4)
    while (d > 0 and lo < hi) or (d < 0 and lo > hi):
        rt_push(p, rt_tag(lo))
        lo = lo + d
    return p


def rt_get(d, k, other):
    if rt_type(d) != 3:
        rt_die("a dict is expected here")
    i = rt_dfind(d, k)
    if i < 0:
        return other
    return rt_lat(peek(d + 3 * WORD), i)


def rt_keys(d, which):
    if rt_type(d) != 3:
        rt_die("a dict is expected here")
    keys = peek(d + 2 * WORD)
    vals = peek(d + 3 * WORD)
    n = peek(keys + WORD)
    if which == 0:
        return rt_part(keys, 0, n, 2)
    if which == 1:
        return rt_part(vals, 0, n, 2)
    p = rt_new_list(n)
    for i in range(n):
        rt_push(p, rt_tuple(rt_push(rt_push(rt_new_list(2), rt_lat(keys, i)), rt_lat(vals, i))))
    return p


# ---------------------------------------------------------------- what texts do

def rt_istext(s):
    if rt_type(s) != 1:
        rt_die("a text is expected here")
    return 0


def rt_join(sep, l):
    rt_istext(sep)
    l = rt_iter(l)
    if peek(l) == 1:
        l = rt_list(l)
    n = peek(l + WORD)
    for i in range(n):
        rt_istext(rt_lat(l, i))
    rt_begin()
    for i in range(n):
        if i:
            rt_outs(sep)
        rt_outs(rt_lat(l, i))
    return rt_end()


def rt_split(s, sep):
    rt_istext(s)
    n = peek(s + WORD)
    p = rt_new_list(4)
    i = 0
    if sep == 0:
        while i < n:
            while i < n and peek8(s + 2 * WORD + i) <= 32:
                i += 1
            j = i
            while j < n and peek8(s + 2 * WORD + j) > 32:
                j += 1
            if j > i:
                rt_push(p, rt_sub(s, i, j))
            i = j
        return p
    rt_istext(sep)
    m = peek(sep + WORD)
    if m == 0:
        rt_die("a text cannot be cut by an empty text")
    while 1:
        j = rt_find(s, sep, i)
        if j < 0:
            rt_push(p, rt_sub(s, i, n))
            return p
        rt_push(p, rt_sub(s, i, j))
        i = j + m
    return p


def rt_case(s, up):
    rt_istext(s)
    n = peek(s + WORD)
    p = rt_new_str(n)
    for i in range(n):
        c = peek8(s + 2 * WORD + i)
        if up and c >= 97 and c <= 122:
            c = c - 32
        elif up == 0 and c >= 65 and c <= 90:
            c = c + 32
        poke8(p + 2 * WORD + i, c)
    return p


def rt_findv(s, sub):
    rt_istext(s)
    rt_istext(sub)
    return rt_tag(rt_find(s, sub, 0))


def rt_starts(s, a, at_end):
    rt_istext(s)
    rt_istext(a)
    n = peek(s + WORD)
    m = peek(a + WORD)
    if m > n:
        return 2
    lo = 0
    if at_end:
        lo = n - m
    for i in range(m):
        if peek8(s + 2 * WORD + lo + i) != peek8(a + 2 * WORD + i):
            return 2
    return 4


def rt_strip(s):
    rt_istext(s)
    n = peek(s + WORD)
    i = 0
    while i < n and peek8(s + 2 * WORD + i) <= 32:
        i += 1
    while n > i and peek8(s + 2 * WORD + n - 1) <= 32:
        n = n - 1
    return rt_sub(s, i, n)


def rt_replace(s, a, b):
    rt_istext(s)
    rt_istext(a)
    rt_istext(b)
    n = peek(s + WORD)
    m = peek(a + WORD)
    if m == 0:
        return s
    rt_begin()
    i = 0
    while i < n:
        j = rt_find(s, a, i)
        if j < 0:
            j = n
        while i < j:
            rt_out(peek8(s + 2 * WORD + i))
            i += 1
        if j < n:
            rt_outs(b)
            i = j + m
    return rt_end()


def rt_isdigit(s):
    rt_istext(s)
    n = peek(s + WORD)
    for i in range(n):
        if peek8(s + 2 * WORD + i) < 48 or peek8(s + 2 * WORD + i) > 57:
            return 2
    return rt_bool(n != 0)
