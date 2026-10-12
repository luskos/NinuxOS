# eu.py - the instructions of the execution units of Intel's graphics chip, ninth generation (T92).
# The seed of a back for the chip: an instruction said in words comes out as its four numbers of 32 bits.
# Where each part lies is the maker's own (Mesa: src/intel/compiler/brw_inst.h, brw_eu_defines.h, brw_eu.h,
# brw_eu_emit.c); the kernels of `chips kernel` and `chips memory`, which the owner's Y520 carried out,
# come out of this byte for byte (python pyton/eu.py proves it and prints a kernel as lines for a .kasm;
# python pyton/eu.py time prints the kernel of `chips time`, python pyton/eu.py circuit that of `chips circuit`:
# Vatman's adder, element by element - the first kernel made from a circuit and not by hand).
# No classes: a register is a tuple (file, number, part in bytes, vstride, width, hstride, type).

MOV, NOT, AND, OR, XOR, SHR, SHL, SEND, ADD, MUL = 1, 4, 5, 6, 7, 8, 9, 49, 64, 65
SEL, CMP, WHILE, MATH = 2, 16, 39, 56
ARF, GRF, IMM = 0, 1, 3
UD, D, UW, F = 0, 1, 2, 7               # F: a fraction of 32 bits
EQUAL, NOT_EQUAL, GREATER, NOT_LESS, LESS, NOT_GREATER = 1, 2, 3, 4, 5, 6   # how two are compared (the flag's bits)
INV, SQRT, RSQ = 1, 4, 5                # what `math` reckons: 1 / x, the root, 1 / the root
EXEC = {1: 0, 2: 1, 4: 2, 8: 3, 16: 4}
THREAD_SPAWNER, DATA_CACHE_1 = 7, 12
UNTYPED_READ, UNTYPED_WRITE = 1, 9
END_OF_THREAD = 0x82000010              # to the thread spawner: this thread is done


def g(n, part=0, kind=UD):              # eight numbers of register n: g1<8,8,1>
    return (GRF, n, part * 4, 4, 3, 1, kind)


def g1(n, part=0, kind=UD):             # one number, the same for every place: g0.1<0,1,0>
    return (GRF, n, part * 4, 0, 0, 0, kind)


def null(kind=UW):
    return (ARF, 0, 0, 4, 3, 1, kind)


def imm(v, kind=UD):
    return (IMM, v & 0xffffffff, 0, 0, 0, 0, kind)


def region(r):
    return r[2] | r[1] << 5 | r[5] << 16 | r[4] << 18 | r[3] << 21


def fraction(v):                        # a fraction as a number in an instruction
    import struct
    return (IMM, struct.unpack('<I', struct.pack('<f', v))[0], 0, 0, 0, 0, F)


def inst(op, size, dst, a, b=None, all_places=True, service=0, flagged=0):
    # service: the one a message goes to; for cmp / sel / add it is how to compare, for math what to reckon
    # (the same four bits). flagged = 1: done only at the places whose bit of the flag is set.
    w0 = op | EXEC[size] << 21 | service << 24 | flagged << 16
    w1 = (4 if all_places else 0) | dst[0] << 3 | dst[6] << 5 | a[0] << 9 | a[6] << 11
    w1 |= (dst[2] | dst[1] << 5) << 16 | 1 << 29
    if a[0] == IMM:                     # a number as the only source lies in the last word
        return [w0, w1, 0, a[1]]
    w2 = region(a)
    if b is None:
        return [w0, w1, w2, 0]
    w2 |= b[0] << 25 | b[6] << 27
    return [w0, w1, w2, b[1] if b[0] == IMM else region(b)]


def message(mlen, rlen, kind, control, surface=0, head=0):
    return mlen << 25 | rlen << 20 | head << 19 | kind << 14 | control << 8 | surface


def surface_rw(kind, channels, mlen, rlen, surface=0, width=8):    # a 1 bit leaves a channel out; then how many
    return message(mlen, rlen, kind, (0xf & (0xf << channels)) | (2 if width == 8 else 1) << 4, surface)   # places at once: 2 is eight, 1 sixteen


def end():                              # the two instructions that end a thread
    return [inst(MOV, 8, g(127), g(0)),
            inst(SEND, 8, null(), g(127, kind=UW), imm(END_OF_THREAD, D), service=THREAD_SPAWNER)]


def places(width=8):                    # g1 = 0, 4 .. 28 (and g2 = 32 .. 60 when sixteen are worked at once)
    return [inst(MOV, 1, g(1 + n // 8, n % 8), imm(4 * n)) for n in range(width)]


def kernel_nothing():
    return end()


def kernel_letters(text=b'The units of the chip wrote this'):
    k = places()
    k += [inst(MOV, 1, g(2, n), imm(int.from_bytes(text[4 * n:4 * n + 4], 'little'))) for n in range(8)]
    k.append(inst(SEND, 8, null(), g(1), imm(surface_rw(UNTYPED_WRITE, 1, 2, 0), D), all_places=False, service=DATA_CACHE_1))
    return k + end()


def kernel_xor(row=0x1000):
    # thread N of the walker (its number comes in g0.1) works numbers 8N .. 8N+7 of three rows that lie one
    # after another in one buffer: the third = the first XOR the second
    read = imm(surface_rw(UNTYPED_READ, 1, 1, 1), D)
    k = places()
    k.append(inst(SHL, 1, g(3), g1(0, 1), imm(5)))                      # g3.0 = N * 32
    k.append(inst(ADD, 8, g(1), g(1), g1(3)))                           # g1 = where in the first row
    k.append(inst(SEND, 8, g(4, kind=UW), g(1), read, all_places=False, service=DATA_CACHE_1))
    k.append(inst(ADD, 8, g(5), g(1), imm(row)))                        # g5 = where in the second
    k.append(inst(SEND, 8, g(6, kind=UW), g(5), read, all_places=False, service=DATA_CACHE_1))
    k.append(inst(ADD, 8, g(7), g(1), imm(2 * row)))                    # g7 = where in the third; g8 = what
    k.append(inst(XOR, 8, g(8), g(4), g(6)))
    k.append(inst(SEND, 8, null(), g(7), imm(surface_rw(UNTYPED_WRITE, 1, 2, 0), D), all_places=False, service=DATA_CACHE_1))
    return k + end()


def kernel_xor_many(row=0x100000, pieces=16):
    # the same, a thread working `pieces` times eight numbers one after another: 512 bytes a thread, so that
    # starting a thread costs less of the whole. No jumps yet: the pieces are written out.
    read = imm(surface_rw(UNTYPED_READ, 1, 1, 1), D)
    write = imm(surface_rw(UNTYPED_WRITE, 1, 2, 0), D)
    k = places()
    k.append(inst(SHL, 1, g(3), g1(0, 1), imm((pieces * 32).bit_length() - 1)))
    k.append(inst(ADD, 8, g(1), g(1), g1(3)))
    for piece in range(pieces):
        if piece:
            k.append(inst(ADD, 8, g(1), g(1), imm(32)))
        k.append(inst(SEND, 8, g(4, kind=UW), g(1), read, all_places=False, service=DATA_CACHE_1))
        k.append(inst(ADD, 8, g(5), g(1), imm(row)))
        k.append(inst(SEND, 8, g(6, kind=UW), g(5), read, all_places=False, service=DATA_CACHE_1))
        k.append(inst(ADD, 8, g(7), g(1), imm(2 * row)))
        k.append(inst(XOR, 8, g(8), g(4), g(6)))
        k.append(inst(SEND, 8, null(), g(7), write, all_places=False, service=DATA_CACHE_1))
    return k + end()


# Vatman's circuit: elements (what, link a, link b), the kinds numbered as Vatman numbers them.
ADDER = [(1, 0, 0), (1, 0, 0), (1, 0, 0), (4, 0, 1), (4, 3, 2), (2, 0, 1), (2, 3, 2), (3, 5, 6)]    # vat_circuit
ADDER_OUT = [4, 7]                      # the sum, the carry
KINDS = {2: AND, 3: OR, 4: XOR, 6: ADD}


def kernel_circuit(circuit=ADDER, outs=ADDER_OUT, row=0x100000, pieces=8, width=8):
    # A circuit worked on rows: every input is a row of numbers, every element named in `outs` a row written;
    # the rows lie one after another in one buffer, the inputs first. Element N lives in register g(20 + N),
    # eight numbers at once; a thread works `pieces` times eight numbers. Kinds made: input, and, or, xor,
    # not, add. The others (sub, less, choose, latch) are refused with a line - nothing is quietly left out.
    # width 16 (v3.1.35): sixteen numbers at once - every value is two registers side by side, an instruction
    # works both, a message carries both (the maker's driver does the same when it compiles sixteen wide).
    w = width // 8

    def e(n):
        return 20 + n * w
    read = imm(surface_rw(UNTYPED_READ, 1, w, w, width=width), D)
    write = imm(surface_rw(UNTYPED_WRITE, 1, 2 * w, 0, width=width), D)
    ins = [n for n, e in enumerate(circuit) if e[0] == 1]
    assert len(circuit) <= 100, 'the circuit has more elements than the registers kept for them'
    k = places(width)
    k.append(inst(SHL, 1, g(3), g1(0, 1), imm((pieces * 4 * width).bit_length() - 1)))
    k.append(inst(ADD, width, g(1), g(1), g1(3)))
    for piece in range(pieces):
        if piece:
            k.append(inst(ADD, width, g(1), g(1), imm(4 * width)))
        for at, n in enumerate(ins):
            if at:
                k.append(inst(ADD, width, g(5), g(1), imm(at * row)))
            k.append(inst(SEND, width, g(e(n), kind=UW), g(5 if at else 1), read, all_places=False, service=DATA_CACHE_1))
        for n, (what, a, b) in enumerate(circuit):
            if what == 1:
                continue
            assert a < n and (b < n or what == 5), 'element %d links to one that comes after it' % n
            if what == 5:
                k.append(inst(NOT, width, g(e(n)), g(e(a))))
            elif what in KINDS:
                k.append(inst(KINDS[what], width, g(e(n)), g(e(a)), g(e(b))))
            else:
                raise SystemExit('eu.py does not make an element of kind %d yet' % what)
        for at, n in enumerate(outs):
            k.append(inst(ADD, width, g(7), g(1), imm((len(ins) + at) * row)))
            k.append(inst(MOV, width, g(7 + w), g(e(n))))
            k.append(inst(SEND, width, null(), g(7), write, all_places=False, service=DATA_CACHE_1))
    return k + end()


def kernel_circuit_16():
    return kernel_circuit(pieces=4, width=16)


# What `chips units` tries, one after another, each written into its own row of sixteen numbers as soon as
# it is reckoned (v3.1.37): if the units stop at one, the rows before it still say how far they came.
TRY = [('a number written, sixteen wide', 0x11111111),
       ('fractions: 1.5 * 2.5 + 0.25 = 4.0', 0x40800000),
       ('the root of 9.0 = 3.0', 0x40400000),
       ('1 / 4.0 = 0.25', 0x3e800000),
       ('the number 7 made a fraction: 7.0', 0x40e00000),
       ('the fraction 3.7 made a number: 3', 0x00000003),
       ('the lesser of 2.0 and 5.0: 2.0', 0x40000000),
       ('the greater of 2.0 and 5.0: 5.0', 0x40a00000),
       ('compare, then choose by the flag', 0xaaaaaaaa),
       ('a loop: 10 + 9 + ... + 1 = 55', 0x00000037),
       ('the end reached after the loop', 0x444f4e45)]


def kernel_try():
    write = imm(surface_rw(UNTYPED_WRITE, 1, 4, 0, width=16), D)
    k = places(16)
    row = [0]

    def out(reg, kind=UD):              # the sixteen numbers of a register into the next row
        k.append(inst(ADD, 16, g(7), g(1), imm(64 * row[0])))
        k.append(inst(MOV, 16, g(9, kind=kind), g(reg, kind=kind)))
        k.append(inst(SEND, 16, null(), g(7), write, all_places=False, service=DATA_CACHE_1))
        row[0] += 1

    def f(n):
        return g(n, kind=F)
    k.append(inst(MOV, 16, g(20), imm(0x11111111)))
    out(20)
    k.append(inst(MOV, 16, f(22), fraction(1.5)))
    k.append(inst(MUL, 16, f(24), f(22), fraction(2.5)))
    k.append(inst(ADD, 16, f(26), f(24), fraction(0.25)))
    out(26, F)
    k.append(inst(MOV, 16, f(28), fraction(9.0)))
    k.append(inst(MATH, 16, f(30), f(28), null(F), service=SQRT))
    out(30, F)
    k.append(inst(MATH, 16, f(32), f(26), null(F), service=INV))
    out(32, F)
    k.append(inst(MOV, 16, g(34), imm(7)))
    k.append(inst(MOV, 16, f(36), g(34)))
    out(36, F)
    k.append(inst(MOV, 16, f(38), fraction(3.7)))
    k.append(inst(MOV, 16, g(40), f(38)))
    out(40)
    k.append(inst(MOV, 16, f(42), fraction(2.0)))
    k.append(inst(MOV, 16, f(44), fraction(5.0)))
    k.append(inst(SEL, 16, f(46), f(42), f(44), service=LESS))
    out(46, F)
    k.append(inst(SEL, 16, f(48), f(42), f(44), service=NOT_LESS))
    out(48, F)
    k.append(inst(MOV, 16, g(50), imm(0xaaaaaaaa)))
    k.append(inst(MOV, 16, g(52), imm(0x55555555)))
    k.append(inst(CMP, 16, null(F), f(42), f(44), service=LESS))
    k.append(inst(SEL, 16, g(54), g(50), g(52), flagged=1))
    out(54)
    k.append(inst(MOV, 16, g(56, kind=D), imm(0, D)))                   # the sum
    k.append(inst(MOV, 16, g(58, kind=D), imm(10, D)))                  # the counter
    do = len(k)
    k.append(inst(ADD, 16, g(56, kind=D), g(56, kind=D), g(58, kind=D), all_places=False))
    k.append(inst(ADD, 16, g(58, kind=D), g(58, kind=D), imm(-1, D), all_places=False, service=NOT_EQUAL))
    k.append(inst(WHILE, 16, null(D), imm(16 * (do - len(k)), D), all_places=False, flagged=1))    # back, in bytes
    out(56)
    k.append(inst(MOV, 16, g(60), imm(0x444f4e45)))
    out(60)
    assert row[0] == len(TRY)
    return k + end()


# ---- the rays of `shapes` as a kernel (v3.1.38): the first work the chip is to do faster than the processor.
# A thread draws sixteen dots of one line of a picture SHAPES_W x SHAPES_H: the walker starts W / 16 threads
# across and H down, and tells each which it is (g0.1 across, g0.6 down). For every dot a ray steps by the
# distance to the nearest of three spheres joined smoothly, at most 28 times - a loop the dots leave one by
# one; where it hits, the slope of the distance gives the light and the colour. It is kernel/suits/Words.kasm's
# shp_band, instruction for instruction where that can be; the three centres are numbers in nine instructions,
# which the word writes anew for every picture (kernel_shapes says which: SHAPES_CENTRES).
SHAPES_W, SHAPES_H = 320, 200
SHAPES_CENTRES = []                     # the nine instructions that hold the centres, each with its sign turned


def bits(u):                            # a fraction given by its 32 bits
    return (IMM, u, 0, 0, 0, 0, F)


def kernel_shapes(centres=(0.0,) * 9):
    k = places(16)
    del SHAPES_CENTRES[:]
    inside = [True]                     # False within the loop: there only the dots still in it are worked

    def f(n):
        return g(n, kind=F)

    def o(op, d, a, b=None, **more):    # fractions, sixteen wide: d = a op b (b a register or a number)
        k.append(inst(op, 16, f(d), f(a), b if (b is None or isinstance(b, tuple)) else f(b), all_places=inside[0], **more))

    def i(op, d, a, b=None, **more):    # whole numbers, sixteen wide
        k.append(inst(op, 16, g(d), g(a), b if (b is None or isinstance(b, tuple)) else g(b), all_places=inside[0], **more))

    def one(op, part, a, b):            # one whole number in g3
        k.append(inst(op, 1, g(3, part), a, b))
    (IDX, XI, YI, Z0, DX, DY, DZ, T, PX, PY, PZ, D0, CNT, LIVE, A, B, C, S, ZERO, NEAR, QX, D1, D2, D3, RI, GI, MISS) = range(10, 64, 2)
    NC = [[64 + 2 * (3 * n + m) for m in range(3)] for n in range(3)]
    OFF, OUT = 100, 102
    radius = (0x3f1eb852, 0x3f0ccccd, 0x3ef5c28f)
    minus = fraction(-1.0)

    def far(out, px, py, pz):           # out = how far the nearest surface is from the point
        k.append(inst(MOV, 16, f(out), fraction(7.0), all_places=inside[0]))
        for n in range(3):
            o(ADD, A, px, NC[n][0])
            o(MUL, A, A, A)
            o(ADD, B, py, NC[n][1])
            o(MUL, B, B, B)
            o(ADD, A, A, B)
            o(ADD, B, pz, NC[n][2])
            o(MUL, B, B, B)
            o(ADD, A, A, B)
            o(MATH, S, A, null(F), service=SQRT)
            o(ADD, S, S, bits(radius[n] ^ 0x80000000))          # how far this sphere is
            o(MUL, A, S, minus)
            o(ADD, A, out, A)
            o(MUL, B, A, minus)
            o(SEL, A, A, B, service=NOT_LESS)                   # without its sign
            o(MUL, A, A, minus)
            o(ADD, A, A, bits(0x3f0ccccd))
            o(SEL, A, A, ZERO, service=NOT_LESS)
            o(MUL, A, A, bits(0x3fe8ba2f))
            o(MUL, A, A, A)
            o(MUL, A, A, bits(0x3e0ccccd ^ 0x80000000))
            o(SEL, out, out, S, service=LESS)                   # the smooth least of it and what was found so far
            o(ADD, out, out, A)
    for n in range(3):
        for m in range(3):
            SHAPES_CENTRES.append(len(k))
            k.append(inst(MOV, 16, f(NC[n][m]), fraction(-centres[3 * n + m])))
    k.append(inst(MOV, 16, f(ZERO), fraction(0.0)))
    k.append(inst(MOV, 16, f(NEAR), bits(0x3b83126f)))
    k.append(inst(MOV, 16, g(Z0), imm(0)))
    i(SHR, IDX, 1, imm(2))                                      # which dot of the sixteen
    one(SHL, 0, g1(0, 1), imm(4))
    i(ADD, XI, IDX, g1(3, 0))
    k.append(inst(MOV, 16, f(DX), g(XI)))
    i(ADD, YI, Z0, g1(0, 6))
    k.append(inst(MOV, 16, f(DY), g(YI)))
    o(ADD, DX, DX, fraction(-SHAPES_W / 2))                     # the ray through the dot, made one long
    o(MUL, DX, DX, bits(0x3ba3d70a))
    o(ADD, DY, DY, fraction(-SHAPES_H / 2))
    o(MUL, DY, DY, bits(0x3ba3d70a))
    o(MUL, A, DX, DX)
    o(MUL, B, DY, DY)
    o(ADD, A, A, B)
    o(ADD, A, A, fraction(1.0))
    o(MATH, S, A, null(F), service=SQRT)
    o(MATH, DZ, S, null(F), service=INV)
    o(MUL, DX, DX, DZ)
    o(MUL, DY, DY, DZ)
    k.append(inst(MOV, 16, f(T), fraction(0.0)))
    k.append(inst(MOV, 16, f(CNT), fraction(28.0)))
    inside[0] = False
    do = len(k)
    o(MUL, PX, DX, T)                                           # the point on the ray: the eye stands 3 before the middle
    o(MUL, PY, DY, T)
    o(MUL, PZ, DZ, T)
    o(ADD, PZ, PZ, fraction(-3.0))
    far(D0, PX, PY, PZ)
    o(ADD, LIVE, D0, bits(0x3b83126f ^ 0x80000000))             # below nought: a hit
    o(ADD, T, T, D0)
    o(MUL, B, T, minus)
    o(ADD, B, B, fraction(7.0))                                 # below nought: far, the dark behind
    o(SEL, LIVE, LIVE, B, service=LESS)
    o(ADD, CNT, CNT, minus)
    o(ADD, B, CNT, fraction(-0.5))                              # below nought: 28 steps done
    o(SEL, LIVE, LIVE, B, service=LESS)
    k.append(inst(CMP, 16, null(F), f(LIVE), f(ZERO), all_places=False, service=NOT_LESS))
    k.append(inst(WHILE, 16, null(D), imm(16 * (do - len(k)), D), all_places=False, flagged=1))
    inside[0] = True
    o(MUL, C, D0, minus)                                        # which way the surface faces
    o(ADD, QX, PX, bits(0x3b03126f))
    far(D1, QX, PY, PZ)
    o(ADD, D1, D1, C)
    o(ADD, QX, PY, bits(0x3b03126f))
    far(D2, PX, QX, PZ)
    o(ADD, D2, D2, C)
    o(ADD, QX, PZ, bits(0x3b03126f))
    far(D3, PX, PY, QX)
    o(ADD, D3, D3, C)
    o(MUL, A, D1, D1)
    o(MUL, B, D2, D2)
    o(ADD, A, A, B)
    o(MUL, B, D3, D3)
    o(ADD, A, A, B)
    o(ADD, A, A, bits(0x2b8cbccc))
    o(MATH, S, A, null(F), service=SQRT)
    o(MATH, B, S, null(F), service=INV)
    o(MUL, D1, D1, B)
    o(MUL, D2, D2, B)
    o(MUL, D3, D3, B)
    o(MUL, A, D1, bits(0xbf00a514))                             # the light: from the upper left, before the picture
    o(MUL, B, D2, bits(0xbf341a50))
    o(ADD, A, A, B)
    o(MUL, B, D3, bits(0xbf00a514))
    o(ADD, A, A, B)
    o(SEL, A, A, ZERO, service=NOT_LESS)
    o(MUL, A, A, bits(0x3f51eb85))
    o(ADD, A, A, bits(0x3e3851ec))
    o(MUL, A, A, bits(0x437f0000))                              # how bright
    for at, (n, half) in enumerate(((D1, 0.5), (D2, -0.5), (D3, -0.5))):    # the colour: the way it faces
        o(MUL, B, n, fraction(half))
        o(ADD, B, B, fraction(0.5))
        o(MUL, B, B, A)
        k.append(inst(MOV, 16, g(GI if at else RI), f(B)))
        if at == 0:
            i(SHL, RI, RI, imm(16))
        elif at == 1:
            i(SHL, GI, GI, imm(8))
        if at:
            i(OR, RI, RI, GI)
    one(SHR, 2, g1(0, 6), imm(3))                               # the dark behind: a little lighter downward
    one(ADD, 2, g1(3, 2), imm(0x0c))
    one(SHL, 3, g1(3, 2), imm(8))
    one(OR, 4, g1(3, 2), g1(3, 3))
    one(SHL, 3, g1(3, 3), imm(8))
    one(OR, 4, g1(3, 4), g1(3, 3))
    one(ADD, 4, g1(3, 4), imm(0x000408))
    i(ADD, MISS, Z0, g1(3, 4))
    k.append(inst(CMP, 16, null(F), f(D0), f(NEAR), service=LESS))
    k.append(inst(SEL, 16, g(OUT), g(RI), g(MISS), flagged=1))
    one(SHL, 5, g1(0, 6), imm(10))                              # where in the picture: (line * W + dot) * 4
    one(SHL, 6, g1(0, 6), imm(8))
    one(ADD, 5, g1(3, 5), g1(3, 6))
    one(SHL, 6, g1(0, 1), imm(6))
    one(ADD, 5, g1(3, 5), g1(3, 6))
    i(ADD, OFF, 1, g1(3, 5))
    k.append(inst(SEND, 16, null(), g(OFF), imm(surface_rw(UNTYPED_WRITE, 1, 4, 0, width=16), D), all_places=False, service=DATA_CACHE_1))
    return k + end()


def lines(k):
    return '\n'.join('        dd ' + ', '.join('0x%08x' % w for w in i) for i in k)


SEEN = [[0x00600001, 0x2fe0020c, 0x008d0000, 0x00000000], [0x07600031, 0x20001244, 0x0e8d0fe0, 0x82000010]]
SEEN_WRITE = [0x0c600031, 0x20000240, 0x0e8d0020, 0x04026e00]

if __name__ == '__main__':
    assert kernel_nothing() == SEEN, 'the kernel of `chips kernel` comes out otherwise'
    k = kernel_letters()
    assert k[0] == [1, 0x2020060c, 0, 0] and k[15] == [1, 0x205c060c, 0, 0x73696874], 'mov (1) comes out otherwise'
    assert k[16] == SEEN_WRITE and k[17:] == SEEN, 'the kernel of `chips memory` comes out otherwise'
    SEEN_XOR = [[0x00000009, 0x2060020c, 0x06000004, 0x00000005], [0x00600040, 0x2020020c, 0x028d0020, 0x00000060],
                [0x0c600031, 0x20800248, 0x0e8d0020, 0x02106e00], [0x00600040, 0x20a0020c, 0x068d0020, 0x00001000],
                [0x0c600031, 0x20c00248, 0x0e8d00a0, 0x02106e00], [0x00600040, 0x20e0020c, 0x068d0020, 0x00002000],
                [0x00600007, 0x2100020c, 0x028d0080, 0x008d00c0], [0x0c600031, 0x20000240, 0x0e8d00e0, 0x04026e00]]
    assert kernel_xor()[8:16] == SEEN_XOR, 'the kernel of `chips xor` comes out otherwise'
    import sys
    k = {'time': kernel_xor_many, 'circuit': kernel_circuit, 'sixteen': kernel_circuit_16, 'try': kernel_try, 'shapes': kernel_shapes}.get((sys.argv[1:] + [''])[0], kernel_xor)()
    print('; the kernels the Y520 carried out come out the same. The kernel asked for, %d instructions:' % len(k))
    print(lines(k))
