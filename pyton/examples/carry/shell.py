# shell.py - the first NinuxOS shell on the Xperia PLAY (T125): a construct, fed to the constructor (loader.py) over
# the cable. The PLAY has no QWERTY - it slides out a gamepad - so the shell draws its own keyboard on the screen:
# tap a key, or move the highlight with the D-pad and press cross (square deletes, triangle is a space, Start is
# Enter, Back leaves). The answer is printed on a scrolling console above the keyboard.
# Words: HELP VER BAT MEM UP LS CLEAR RECAL EXIT.
# The touchscreen is calibrated once (tap the two corners, twice each) and kept in /cal while the constructor lives.
#   python pyton/py2many.py pyton/examples/carry/shell.py --target armlinux --out build/carry
#   then: python tools/pipe_send.py build/carry/armlinux/ninux_arm

VI = bytes(160)
FI = bytes(80)
FONT = bytes(252)
EV = bytes(16)
FDS = bytes(40)
PATH = bytes(24)
FBUF = bytes(2048)
LINEB = bytes(64)
CON = bytes(1200)
CALB = bytes(16)
TS = bytes(8)
NFD = 0
LLEN = 0
CROW = 0
CCOL = 0
ROWS = 20
COLS = 30
S = 2
M = 0
W = 0
H = 0
PAGES = 1
SFD = 0
KY = 0
KH = 56
UNIT = 48
SELR = 1
SELC = 0
PRX = 0
PRY = 0
CAL = 0
CLX = 0
CRX = 0
CTY = 0
CBY = 0
SX = 0
SY = 0
CN = 0
TX0 = 0
TY0 = 0
TX1 = 0
TY1 = 0
FB = 0
LINE = 0
BYTES = 0
ROFF = 0
RLEN = 0
GOFF = 0
GLEN = 0
BOFF = 0
BLEN = 0

KEYS = "NIUXOSCARY0123456789BDEFGHJKLMPQTVWZ"
HEXF = "111915131111110E04040404040E1111111111110E11110A040A11110E11111111110E0F10100E01011E0E11101010110E0E11111F1111111E11111E14121111110A040404040E11131519110E040C040404040E0E11010204081F0E11010601110E02060A121F02021F101E0101110E0E10101E11110E1F0102040808080E11110E11110E0E11110F01010E1E11111E11111E1E11111111111E1F10101E10101F1F10101E1010100E11101711110E1111111F1111110702020202120C111214181412111010101010101F111B15151111111E11111E1010100E11111115120D1F04040404040411111111110A0411111115151B111F01020408101F"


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


def hexval(ch):
    if ch <= 57:
        return ch - 48
    return ch - 55


def fontload():
    i = 0
    while i < 252:
        poke8(FONT + i, hexval(peek8(HEXF + i * 2)) * 16 + hexval(peek8(HEXF + i * 2 + 1)))
        i = i + 1
    return 0


def letter(ch, x, y, s, c):
    k = 0
    while peek8(KEYS + k) != ch:
        if peek8(KEYS + k) == 0:
            return 0
        k = k + 1
    g = FONT + k * 7
    row = 0
    while row < 7:
        b = peek8(g + row)
        col = 0
        while col < 5:
            if ((b >> (4 - col)) & 1) != 0:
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


def upper(ch):
    if ch >= 97:
        if ch <= 122:
            return ch - 32
    return ch


# --- the console -------------------------------------------------------------------------------------------------

def newline():
    global CROW, CCOL
    CCOL = 0
    CROW = CROW + 1
    if CROW >= ROWS:
        i = 0
        while i < (ROWS - 1) * COLS:
            poke8(CON + i, peek8(CON + i + COLS))
            i = i + 1
        i = 0
        while i < COLS:
            poke8(CON + (ROWS - 1) * COLS + i, 32)
            i = i + 1
        CROW = ROWS - 1
    return 0


def putch(ch):
    global CCOL
    if ch == 10:
        newline()
        return 0
    if ch < 32:
        return 0
    poke8(CON + CROW * COLS + CCOL, upper(ch))
    CCOL = CCOL + 1
    if CCOL >= COLS:
        newline()
    return 0


def pstr(t):
    i = 0
    while peek8(t + i) != 0:
        putch(peek8(t + i))
        i = i + 1
    return 0


def pnum(n):
    if n < 0:
        putch(45)
        n = 0 - n
    d = 1000000000
    on = 0
    while d > 0:
        k = (n // d) % 10
        if k != 0 or d == 1 or on == 1:
            putch(48 + k)
            on = 1
        d = d // 10
    return 0


def cls():
    global CROW, CCOL
    i = 0
    while i < ROWS * COLS:
        poke8(CON + i, 32)
        i = i + 1
    CROW = 0
    CCOL = 0
    return 0


# --- the keyboard on the screen ----------------------------------------------------------------------------------

def rowstr(r):
    if r == 0:
        return "1234567890"
    if r == 1:
        return "QWERTYUIOP"
    if r == 2:
        return "ASDFGHJKL"
    return "ZXCVBNM"


def rowlen(r):
    if r == 4:
        return 3
    t = rowstr(r)
    n = 0
    while peek8(t + n) != 0:
        n = n + 1
    return n


def keyx(r, i):
    # left edge of key i in row r; row 4 is DEL (3 units), SPACE (4), ENTER (3)
    if r == 4:
        if i == 0:
            return 0
        if i == 1:
            return 3 * UNIT
        return 7 * UNIT
    return (10 - rowlen(r)) * UNIT // 2 + i * UNIT


def keyw(r, i):
    if r == 4:
        if i == 1:
            return 4 * UNIT
        return 3 * UNIT
    return UNIT


def drawkeys():
    r = 0
    while r < 5:
        n = rowlen(r)
        i = 0
        while i < n:
            x = keyx(r, i)
            y = KY + r * KH
            c = colour(40, 52, 76)
            if r == SELR:
                if i == SELC:
                    c = colour(70, 120, 200)
            box(x + 2, y + 2, keyw(r, i) - 4, KH - 4, c)
            if r == 4:
                if i == 0:
                    word("DEL", x + 20, y + 18, 3, colour(255, 255, 255))
                if i == 1:
                    word("SPACE", x + 20, y + 18, 3, colour(255, 255, 255))
                if i == 2:
                    word("ENTER", x + 12, y + 18, 3, colour(255, 255, 255))
            else:
                letter(peek8(rowstr(r) + i), x + 16, y + 18, 3, colour(255, 255, 255))
            i = i + 1
        r = r + 1
    return 0


def draw():
    global FB
    cw = 6 * S
    ch = 9 * S
    k = 0
    while k < PAGES:
        FB = M + k * H * LINE + peek(VI + 16) * BYTES
        box(0, 0, W, H, colour(10, 14, 24))
        if CAL < 2:
            # calibration: a crosshair at the corner to tap (top-left, then bottom-right), twice each
            tx = TX0
            ty = TY0
            if CAL == 1:
                tx = TX1
                ty = TY1
            box(tx - 24, ty - 4, 48, 8, colour(240, 90, 90))
            box(tx - 4, ty - 24, 8, 48, colour(240, 90, 90))
            if CN > 0:
                box(tx + 12, ty + 12, 12, 12, colour(90, 220, 120))
            word("TAP THE CROSS TWICE", 30, H // 2, 3, colour(200, 200, 200))
        else:
            r = 0
            while r < ROWS:
                c = 0
                while c < COLS:
                    v = peek8(CON + r * COLS + c)
                    if v > 32:
                        letter(v, 6 + c * cw, 6 + r * ch, S, colour(220, 225, 235))
                    c = c + 1
                r = r + 1
            y = KY - 2 * ch
            box(0, y - 4, W, 2 * ch, colour(30, 40, 60))
            box(6, y + 2, cw - 4, 7 * S, colour(120, 220, 120))
            i = 0
            while i < LLEN:
                letter(peek8(LINEB + i), 6 + (i + 1) * cw, y + 2, S, colour(255, 255, 255))
                i = i + 1
            box(6 + (LLEN + 1) * cw, y + 2 + 7 * S, cw - 2, S, colour(255, 255, 255))
            drawkeys()
        k = k + 1
    sys(54, SFD, 17926, VI)
    return 0


# --- files -------------------------------------------------------------------------------------------------------

def readfile(path):
    fd = sys(5, path, 0, 0)
    if fd < 0:
        return fd
    n = sys(3, fd, FBUF, 2000)
    sys(6, fd, 0, 0)
    return n


def pline(n):
    i = 0
    while i < n:
        c = peek8(FBUF + i)
        if c == 10:
            return 0
        putch(c)
        i = i + 1
    return 0


def plines(n, most):
    i = 0
    lines = 0
    while i < n:
        c = peek8(FBUF + i)
        putch(c)
        if c == 10:
            lines = lines + 1
            if lines >= most:
                return 0
        i = i + 1
    return 0


def lsdir(path):
    fd = sys(5, path, 0, 0)
    if fd < 0:
        pstr("CANNOT OPEN ")
        pnum(fd)
        return 0
    n = sys(217, fd, FBUF, 2000)
    sys(6, fd, 0, 0)
    if n <= 0:
        pstr("NO ENTRIES ")
        pnum(n)
        return 0
    off = 0
    while off < n:
        rl = peek8(FBUF + off + 16) | (peek8(FBUF + off + 17) << 8)
        if rl <= 0:
            return 0
        nm = FBUF + off + 19
        if peek8(nm) != 46:
            pstr(nm)
            putch(32)
            putch(32)
        off = off + rl
    return 0


# --- the words ---------------------------------------------------------------------------------------------------

def is_word(t):
    i = 0
    while i < LLEN:
        if peek8(t + i) != peek8(LINEB + i):
            return 0
        i = i + 1
    if peek8(t + LLEN) != 0:
        return 0
    return 1


def run():
    global LLEN, CAL, CN, SX, SY
    putch(32)
    putch(32)
    i = 0
    while i < LLEN:
        putch(peek8(LINEB + i))
        i = i + 1
    newline()
    if LLEN == 0:
        return 0
    if is_word("HELP") == 1:
        pstr("HELP VER BAT MEM UP LS\nMODEM CLEAR RECAL EXIT\n")
    elif is_word("MODEM") == 1:
        tmpl = "/dev/smd0"
        n = 0
        while n < 8:
            poke8(tmpl + 8, 48 + n)                         # /dev/smd0 .. smd7
            sys(10, tmpl, 0, 0)
            sys(14, tmpl, 8576, 37 * 256 + n)               # mknod char 37 (smd_tty) minor n
            fd = sys(5, tmpl, 2048, 0)                      # O_RDWR? try O_RDONLY|O_NONBLOCK
            pstr("SMD")
            pnum(n)
            putch(32)
            pnum(fd)
            putch(32)
            if fd >= 0:
                sys(6, fd, 0, 0)
            n = n + 1
        newline()
    else:
        if is_word("VER") == 1:
            pstr("NINUXOS V3 2 33 ON XPERIA PLAY\n")
        else:
            if is_word("BAT") == 1:
                n = readfile("/sys/class/power_supply/battery/capacity")
                pstr("BATTERY ")
                if n > 0:
                    pline(n)
                else:
                    pnum(n)
                newline()
            else:
                if is_word("MEM") == 1:
                    n = readfile("/proc/meminfo")
                    if n > 0:
                        plines(n, 3)
                    else:
                        pnum(n)
                        newline()
                else:
                    if is_word("UP") == 1:
                        n = readfile("/proc/uptime")
                        pstr("UP SECONDS ")
                        if n > 0:
                            pline(n)
                        newline()
                    else:
                        if is_word("LS") == 1:
                            lsdir("/")
                            newline()
                        else:
                            if is_word("CLEAR") == 1:
                                cls()
                            else:
                                if is_word("RECAL") == 1:
                                    sys(10, "/cal", 0, 0)
                                    CAL = 0
                                    CN = 0
                                    SX = 0
                                    SY = 0
                                else:
                                    if is_word("EXIT") == 1:
                                        sys(1, 0, 0, 0)
                                    else:
                                        pstr("NO SUCH WORD - TRY HELP\n")
    LLEN = 0
    return 0


def typekey(r, i):
    global LLEN
    if r == 4:
        if i == 0:
            if LLEN > 0:
                LLEN = LLEN - 1
            return 0
        if i == 1:
            if LLEN < COLS - 2:
                poke8(LINEB + LLEN, 32)
                LLEN = LLEN + 1
            return 0
        run()
        return 0
    if LLEN < COLS - 2:
        poke8(LINEB + LLEN, peek8(rowstr(r) + i))
        LLEN = LLEN + 1
    return 0


def fixsel():
    global SELC
    if SELC >= rowlen(SELR):
        SELC = rowlen(SELR) - 1
    if SELC < 0:
        SELC = 0
    return 0


def onkey(code):
    global SELR, SELC
    if code == 158:
        sys(1, 0, 0, 0)                          # Back: back to the constructor
    if CAL < 2:
        return 0
    if code == 28:
        run()
        return 1
    if code == 103:                              # D-pad up (turned for portrait)
        if SELR > 0:
            SELR = SELR - 1
        fixsel()
        return 1
    if code == 108:                              # down
        if SELR < 4:
            SELR = SELR + 1
        fixsel()
        return 1
    if code == 105:                              # left
        if SELC > 0:
            SELC = SELC - 1
        return 1
    if code == 106:                              # right
        if SELC < rowlen(SELR) - 1:
            SELC = SELC + 1
        return 1
    if code == 304:                              # cross: type the highlighted key
        typekey(SELR, SELC)
        return 1
    if code == 307:                              # square: delete
        typekey(4, 0)
        return 1
    if code == 308:                              # triangle: space
        typekey(4, 1)
        return 1
    return 0


# --- the touchscreen ---------------------------------------------------------------------------------------------

def savecal():
    poke(CALB, CLX)
    poke(CALB + 4, CRX)
    poke(CALB + 8, CTY)
    poke(CALB + 12, CBY)
    fd = sys(5, "/cal", 577, 420)
    if fd >= 0:
        sys(4, fd, CALB, 16)
        sys(6, fd, 0, 0)
    return 0


def loadcal():
    global CAL, CLX, CRX, CTY, CBY
    fd = sys(5, "/cal", 0, 0)
    if fd < 0:
        return 0
    n = sys(3, fd, CALB, 16)
    sys(6, fd, 0, 0)
    if n == 16:
        CLX = peek(CALB)
        CRX = peek(CALB + 4)
        CTY = peek(CALB + 8)
        CBY = peek(CALB + 12)
        if CRX != CLX:
            if CBY != CTY:
                CAL = 2
    return 0


def caltap():
    global CAL, CLX, CRX, CTY, CBY, SX, SY, CN
    SX = SX + PRX
    SY = SY + PRY
    CN = CN + 1
    if CN < 2:
        return 0
    ax = SX // CN
    ay = SY // CN
    SX = 0
    SY = 0
    CN = 0
    if CAL == 0:
        CLX = ax
        CTY = ay
        CAL = 1
    else:
        CRX = ax
        CBY = ay
        CAL = 2
        savecal()
    return 0


def tap():
    # a finger lifted: find the key under it and type it
    global SELR, SELC
    x = (PRX - CLX) * (TX1 - TX0) // (CRX - CLX) + TX0
    y = (PRY - CTY) * (TY1 - TY0) // (CBY - CTY) + TY0
    if y < KY:
        return 0
    r = (y - KY) // KH
    if r > 4:
        return 0
    if r == 4:
        i = 2
        if x < 3 * UNIT:
            i = 0
        else:
            if x < 7 * UNIT:
                i = 1
    else:
        i = (x - keyx(r, 0)) // UNIT
        if i < 0:
            return 0
        if i >= rowlen(r):
            return 0
    SELR = r
    SELC = i
    typekey(r, i)
    return 0


# --- the input devices -------------------------------------------------------------------------------------------

def inputs():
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
        fd = sys(5, PATH, 2048, 0)
        if fd >= 0:
            poke(FDS + NFD * 4, fd)
            NFD = NFD + 1
        n = n + 1
    return 0


def pump():
    global PRX, PRY
    hit = 0
    j = 0
    while j < NFD:
        fd = peek(FDS + j * 4)
        while sys(3, fd, EV, 16) == 16:
            t = peek8(EV + 8) | (peek8(EV + 9) << 8)
            co = peek8(EV + 10) | (peek8(EV + 11) << 8)
            v = peek(EV + 12)
            if t == 3:
                if co == 53:
                    PRX = v
                if co == 54:
                    PRY = v
            if t == 1:
                if co == 330:
                    if v == 0:                           # finger up: a tap
                        if CAL < 2:
                            caltap()
                        else:
                            tap()
                        hit = 1
                else:
                    if v == 1:
                        if onkey(co) == 1:
                            hit = 1
        j = j + 1
    return hit


def main():
    global FB, LINE, BYTES, ROFF, RLEN, GOFF, GLEN, BOFF, BLEN, M, W, H, PAGES, SFD, COLS, ROWS, KY, UNIT, TX0, TY0, TX1, TY1
    fontload()
    sys(39, "/proc", 493, 0)
    sys6(21, "proc", "/proc", "proc", 0, 0, 0)
    sys6(21, "sysfs", "/sys", "sysfs", 0, 0, 0)
    SFD = sys(5, "/dev/fb0", 2, 0)
    if SFD < 0:
        SFD = sys(5, "/dev/graphics/fb0", 2, 0)
    sys(54, SFD, 17920, VI)
    sys(54, SFD, 17922, FI)
    W = peek(VI)
    H = peek(VI + 4)
    BYTES = peek(VI + 24) // 8
    ROFF = peek(VI + 32)
    RLEN = peek(VI + 36)
    GOFF = peek(VI + 44)
    GLEN = peek(VI + 48)
    BOFF = peek(VI + 56)
    BLEN = peek(VI + 60)
    LINE = peek(FI + 44)
    M = sys6(192, 0, peek(FI + 20), 3, 1, SFD, 0)
    if peek(VI + 12) >= 2 * H:
        PAGES = 2
    UNIT = W // 10
    KY = H - 5 * KH - 6
    COLS = (W - 12) // (6 * S)
    if COLS > 30:
        COLS = 30
    ROWS = (KY - 3 * 9 * S) // (9 * S)
    if ROWS > 40:
        ROWS = 40
    TX0 = W // 5
    TY0 = H // 5
    TX1 = W - W // 5
    TY1 = H - H // 5
    cls()
    loadcal()
    inputs()
    pstr("NINUXOS SHELL ON XPERIA PLAY\n")
    pstr("TAP THE KEYS OR USE THE PAD\n")
    pstr("HELP LISTS THE WORDS\n\n")
    draw()
    poke(TS, 0)
    poke(TS + 4, 30000000)
    while 1:
        sys(162, TS, 0, 0)
        if pump() == 1:
            draw()
    return 0
