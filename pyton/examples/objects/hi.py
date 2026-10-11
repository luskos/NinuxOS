# hi.py - a small object for the seed, in low PyTon: compiled by itself, sent to a running machine.
#
#   python pyton/py2many.py pyton/examples/objects/hi.py --target riscv64 --object hi --at PLACE
#
# An object has socket(text) where a program has main(): the seed calls it with what was typed
# after its name. It carries its own way to the console (putc is this machine's, compiled in).

CALLS = 0


def puts(s):
    while peek8(s) != 0:
        putc(peek8(s))
        s += 1
    return 0


def putn(n):
    if n >= 10:
        putn(n // 10)
    putc(48 + n % 10)
    return 0


def socket(text):
    global CALLS
    CALLS += 1
    puts("Hi from an object that came later, on ")
    puts(ARCH)
    puts(" (a word of ")
    putn(WORD * 8)
    puts(" bits). You typed: [")
    puts(text)
    puts("]")
    putc(13)
    putc(10)
    return CALLS
