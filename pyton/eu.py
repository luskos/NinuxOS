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
    k = {'time': kernel_xor_many, 'circuit': kernel_circuit, 'sixteen': kernel_circuit_16, 'try': kernel_try}.get((sys.argv[1:] + [''])[0], kernel_xor)()
    print('; the kernels the Y520 carried out come out the same. The kernel asked for, %d instructions:' % len(k))
    print(lines(k))
