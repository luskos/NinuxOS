# screen.py - NinuxOS on a telephone's own Linux kernel: the first program the kernel starts. It draws on the
# screen and reads the phone's keys - the D-pad moves a cursor, the four game buttons colour it (T125, the carry;
# v3.2.27, input v3.2.30). Low PyTon for `--target armlinux`:
#
#   python pyton/py2many.py pyton/examples/carry/screen.py --target armlinux --out build/carry
#
# The screen: /dev/fb0 (Linux's framebuffer), FBIOGET_VSCREENINFO/FSCREENINFO for its shape, mmap2 for its memory,
# FBIOPAN_DISPLAY to show a drawing (the Xperia PLAY's msm_fb shows nothing without it). The keys: /dev/input/eventN
# (the nodes tools/carry.py puts in the initramfs), read not-blocking. It never ends: Linux's first program must not.
#
# The Xperia PLAY's key codes, read off the phone itself: D-pad up 106 down 105 left 103 right 108; game buttons
# triangle 308 circle 305 cross 304 square 307; shoulders L 310 R 311; start 28 select 314; back 158 home 102
# menu 139/226; search 217; volume up 115 down 114. The two middle circles are touchpads (EV_ABS, not keys).

VI = bytes(160)
FI = bytes(80)
NUM = bytes(16)
TS = bytes(8)
EV = bytes(16)
FDS = bytes(32)
PATH = bytes(24)
NFD = 0
LASTCODE = 0
CX = 0
CY = 0
CS = 0
STEP = 0
CCOL = 0
W = 0
H = 0
FB = 0
LINE = 0
BYTES = 0
ROFF = 0
RLEN = 0
GOFF = 0
GLEN = 0
BOFF = 0
BLEN = 0

# the D-pad, turned for holding the phone UPRIGHT (portrait): the PLAY is a landscape gamepad, so its raw codes
# (up 106 down 105 left 103 right 108) are rotated 90 degrees here to match what the eye sees in portrait.
K_UP = 103
K_DOWN = 108
K_LEFT = 105
K_RIGHT = 106
K_TRI = 308
K_CIRCLE = 305
K_CROSS = 304
K_SQUARE = 307

KEYS = "NIUXOSCARY0123456789"
GLYPHS = "#...###..##.#.##..###...##...##...#.###...#....#....#....#....#...###.#...##...##...##...##...##...#.###.#...##...#.#.#...#...#.#.#...##...#.###.#...##...##...##...##...#.###..#####....#.....###.....#....#####..###.#...##....#....#....#...#.###..###.#...##...#######...##...##...#####.#...##...#####.#.#..#..#.#...##...##...#.#.#...#....#....#....#...###.#...##..###.#.###..##...#.###...#...##....#....#....#....#...###..###.#...#....#...#...#...#...#####.###.#...#....#..##.....##...#.###....#...##..#.#.#..#.#####...#....#.######....####.....#....##...#.###..###.#....#....####.#...##...#.###.#####....#...#...#...#....#....#....###.#...##...#.###.#...##...#.###..###.#...##...#.####....#....#.###."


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


def shownum(n, x, y, s, c):
    d = 100
    on = 0
    while d > 0:
        k = (n // d) % 10
        if k != 0 or d == 1 or on == 1:
            letter(48 + k, x, y, s, c)
            x = x + 6 * s
            on = 1
        d = d // 10
    return 0


def inputs():
    # open the key devices /dev/input/event0 .. event9, each not blocking (O_NONBLOCK) so one read tells at once
    # whether a key waits, without stopping the drawing. On the Xperia PLAY our initramfs nodes are what work
    # (it has no devtmpfs); eight of them open.
    global NFD
    tmpl = "/dev/input/event0"
    n = 0
    while n < 10:
        i = 0
        while peek8(tmpl + i) != 0:
            poke8(PATH + i, peek8(tmpl + i))
            i = i + 1
        poke8(PATH + i, 0)
        poke8(PATH + i - 1, 48 + n)
        fd = sys(5, PATH, 2048, 0)                  # open(path, O_RDONLY | O_NONBLOCK)
        if fd >= 0:
            poke(FDS + NFD * 4, fd)
            NFD = NFD + 1
        n = n + 1
    return 0


def act(c):
    # do what a key does. 330 is BTN_TOUCH from the two middle touchpads - it chatters, so it is ignored here.
    global LASTCODE, CX, CY, CCOL
    if c == 330:
        return 0
    LASTCODE = c
    if c == K_UP:
        CY = CY - STEP
    if c == K_DOWN:
        CY = CY + STEP
    if c == K_LEFT:
        CX = CX - STEP
    if c == K_RIGHT:
        CX = CX + STEP
    if c == K_CROSS:
        CCOL = colour(240, 70, 70)
    if c == K_CIRCLE:
        CCOL = colour(70, 220, 90)
    if c == K_TRI:
        CCOL = colour(240, 220, 70)
    if c == K_SQUARE:
        CCOL = colour(70, 150, 240)
    if CX < 0:
        CX = 0
    if CY < 0:
        CY = 0
    if CX > W - CS:
        CX = W - CS
    if CY > H - CS:
        CY = H - CS
    return 0


def pump():
    # read and do EVERY key event waiting on EVERY device this tick, so one chatty device (a touchpad) cannot
    # mask the D-pad. An input_event is 16 bytes: 8 of time, type (2 at 8), code (2 at 10), value (4 at 12).
    # EV_KEY is 1; a press or a repeat has value not 0. Returns 1 if a key was acted on.
    hit = 0
    j = 0
    while j < NFD:
        fd = peek(FDS + j * 4)
        while sys(3, fd, EV, 16) == 16:
            t = peek8(EV + 8) | (peek8(EV + 9) << 8)
            if t == 1 and peek(EV + 12) != 0:
                act(peek8(EV + 10) | (peek8(EV + 11) << 8))
                hit = 1
        j = j + 1
    return hit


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
        s = w // 60
        box(0, 0, w, s * 11, colour(40, 70, 120))
        word("NINUXOS", (w - 41 * s) // 2, s * 2, s, colour(255, 255, 255))
        box(CX, CY, CS, CS, CCOL)                   # the cursor: the D-pad moves it, the game buttons colour it
        z = w // 48
        shownum(LASTCODE, z, h - z * 8, z, colour(150, 160, 180))   # the last key's code, small, bottom-left
        k = k + 1
    sys(54, fd, 17926, VI)
    return 0


def main():
    global FB, LINE, BYTES, ROFF, RLEN, GOFF, GLEN, BOFF, BLEN, CX, CY, CS, STEP, CCOL, W, H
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
    W = w
    H = h
    CS = w // 8
    STEP = w // 16
    CX = (w - CS) // 2
    CY = (h - CS) // 2
    CCOL = colour(255, 255, 255)
    inputs()
    say("keys: ")
    num(NFD)
    say(" devices\n")
    drawn(m, w, h, pages, fd)
    say("drawn\n")
    guest = 0
    if sys(20, 0, 0, 0) != 1:
        guest = 1                       # a guest over Android: Android overdraws, so redraw every tick as well
    poke(TS, 0)
    poke(TS + 4, 30000000)              # 30 ms between looks at the keys
    while 1:
        sys(162, TS, 0, 0)
        if pump() == 1:
            drawn(m, w, h, pages, fd)
        else:
            if guest == 1:
                drawn(m, w, h, pages, fd)
    return 0
