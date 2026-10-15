# screen.py - NinuxOS on a telephone's own Linux kernel: the first program the kernel starts draws on the screen
# (T125, the carry; v3.2.27). Low PyTon for `--target armlinux`:
#
#   python pyton/py2many.py pyton/examples/carry/screen.py --target armlinux --out build/carry
#
# It asks the kernel for its screen (/dev/fb0 - Linux's framebuffer, the same on the Xperia PLAY and in QEMU),
# what the screen is (FBIOGET_VSCREENINFO / FBIOGET_FSCREENINFO), takes its memory into its own (mmap2), draws, and
# tells the screen to show it (FBIOPAN_DISPLAY - the Xperia PLAY's msm_fb shows nothing without it).
# It never ends: the first program of Linux must not.

VI = bytes(160)
FI = bytes(80)
NUM = bytes(16)
TS = bytes(8)
FB = 0
LINE = 0
BYTES = 0
ROFF = 0
RLEN = 0
GOFF = 0
GLEN = 0
BOFF = 0
BLEN = 0

KEYS = "NIUXOSCARY"
GLYPHS = "#...###..##.#.##..###...##...##...#.###...#....#....#....#....#...###.#...##...##...##...##...##...#.###.#...##...#.#.#...#...#.#.#...##...#.###.#...##...##...##...##...#.###..#####....#.....###.....#....#####..###.#...##....#....#....#...#.###..###.#...##...#######...##...##...#####.#...##...#####.#.#..#..#.#...##...##...#.#.#...#....#....#....#.."


def say(t):
    i = 0
    while peek8(t + i) != 0:
        putc(peek8(t + i))
        i = i + 1
    return 0


def num(n):
    if n < 0:
        putc(45)
        n = 0 - n
    i = 15
    poke8(NUM + i, 0)
    i = i - 1
    poke8(NUM + i, 48 + n % 10)
    n = n // 10
    while n > 0:
        i = i - 1
        poke8(NUM + i, 48 + n % 10)
        n = n // 10
    say(NUM + i)
    return 0


def colour(r, g, b):
    return ((r >> (8 - RLEN)) << ROFF) | ((g >> (8 - GLEN)) << GOFF) | ((b >> (8 - BLEN)) << BOFF)


def box(x, y, w, h, c):
    j = 0
    while j < h:
        a = FB + (y + j) * LINE + x * BYTES
        i = 0
        while i < w:
            if BYTES == 4:
                poke(a, c)
            else:
                poke8(a, c & 255)
                poke8(a + 1, (c >> 8) & 255)
                if BYTES == 3:
                    poke8(a + 2, (c >> 16) & 255)
            a = a + BYTES
            i = i + 1
        j = j + 1
    return 0


def letter(ch, x, y, s, c):
    k = 0
    while peek8(KEYS + k) != ch:
        if peek8(KEYS + k) == 0:
            return 0
        k = k + 1
    g = GLYPHS + k * 35
    row = 0
    while row < 7:
        col = 0
        while col < 5:
            if peek8(g + row * 5 + col) == 35:
                box(x + col * s, y + row * s, s, s, c)
            col = col + 1
        row = row + 1
    return 0


def word(t, x, y, s, c):
    i = 0
    while peek8(t + i) != 0:
        letter(peek8(t + i), x + i * 6 * s, y, s, c)
        i = i + 1
    return 0


def opened():
    fd = sys(5, "/dev/fb0", 2, 0)
    if fd < 0:
        fd = sys(5, "/dev/graphics/fb0", 2, 0)
    return fd


def light():
    # the backlight on: without Android nobody turns it on (the Xperia PLAY: /sys/class/leds/lcd-backlight)
    sys6(21, "sysfs", "/sys", "sysfs", 0, 0, 0)
    fd = sys(5, "/sys/class/leds/lcd-backlight/brightness", 1, 0)
    if fd >= 0:
        sys(4, fd, "255", 3)
        sys(6, fd, 0, 0)
        say("the backlight on\n")
    return 0


def drawn(m, w, h, pages, fd):
    global FB
    k = 0
    while k < pages:
        FB = m + k * h * LINE + peek(VI + 16) * BYTES
        box(0, 0, w, h, colour(16, 24, 40))
        s = w // 48
        box(0, h // 3 - s * 2, w, s * 11, colour(40, 70, 120))
        word("NINUXOS", (w - 41 * s) // 2, h // 3, s, colour(255, 255, 255))
        t = s // 2
        word("CARRY", (w - 29 * t) // 2, h // 3 + s * 12, t, colour(255, 190, 60))
        k = k + 1
    sys(54, fd, 17926, VI)
    return 0


def main():
    global FB, LINE, BYTES, ROFF, RLEN, GOFF, GLEN, BOFF, BLEN
    say("NinuxOS - the carry: the first program of this Linux kernel\n")
    light()
    fd = opened()
    if fd < 0:
        say("no screen: /dev/fb0 does not open (")
        num(fd)
        say(")\n")
        while 1:
            sys(29, 0, 0, 0)
    sys(54, fd, 17937, 0)
    sys(54, fd, 17920, VI)
    sys(54, fd, 17922, FI)
    w = peek(VI)
    h = peek(VI + 4)
    BYTES = peek(VI + 24) // 8
    ROFF = peek(VI + 32)
    RLEN = peek(VI + 36)
    GOFF = peek(VI + 44)
    GLEN = peek(VI + 48)
    BOFF = peek(VI + 56)
    BLEN = peek(VI + 60)
    LINE = peek(FI + 44)
    size = peek(FI + 20)
    say("screen ")
    num(w)
    say(" x ")
    num(h)
    say(", ")
    num(BYTES * 8)
    say(" bits, a line of ")
    num(LINE)
    say(" bytes, red at ")
    num(ROFF)
    say(" green at ")
    num(GOFF)
    say(" blue at ")
    num(BOFF)
    say("\n")
    m = sys6(192, 0, size, 3, 1, fd, 0)
    if m < 0:
        if m > 0 - 4096:
            say("the screen's memory is not given (")
            num(m)
            say(")\n")
            while 1:
                sys(29, 0, 0, 0)
    pages = 1
    if peek(VI + 12) >= 2 * h:
        pages = 2                                       # Android turns between two screens' worth of memory
    drawn(m, w, h, pages, fd)
    say("drawn\n")
    if sys(20, 0, 0, 0) != 1:
        # a guest over Android (not the kernel's first program): Android draws over us whenever something of its own
        # changes - so we draw again, four times a second, until NinuxOS is the only one (root stops Android's drawing)
        poke(TS, 0)
        poke(TS + 4, 250000000)
        while 1:
            sys(162, TS, 0, 0)
            drawn(m, w, h, pages, fd)
    while 1:
        sys(29, 0, 0, 0)
    return 0
