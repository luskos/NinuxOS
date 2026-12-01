# phone.py - NinuxOS Mobile on the Xperia PLAY: the owner's mockup as the phone's own face (T125). NinuxOS Mobile has
# its OWN version line (VERSION_MOBILE; docs/MOBILE_CHANGELOG.md), apart from the PC system's v3.x.xx.
#
# M0.2.00: the look is the mockup ITSELF. tools/mobile/build_res.py opens the owner's HTML + CSS in a browser at the
# phone's size (480 x 854) with the font Inter and open colour emoji, photographs every screen and writes the pack
# (build/carry/mobile.res): the pictures (QOI, lossless), the fonts (Inter, as alpha), and the SLOTS - where the live
# things are: a text (the time, the date, the battery ...), a fill (a bar, a slider, today in the calendar), a patch
# (a switch's ON picture), a hit (what a tap there does). This program only shows the pictures and draws the slots, so
# the phone looks as the mockup and every part of it is live. The pack comes over the same cable right after this
# program (python tools/mobile.py sends both) and is kept as /res.pack while the constructor lives.
#
# A construct for the constructor (loader.py), at most 65020 bytes:
#   python pyton/py2many.py pyton/examples/carry/phone.py --target armlinux --out build/ph
# Keys: Home - home; Back - back (on the lock screen: to the constructor); Start - unlock.
# On a PC (qemu-arm -L PREFIX): /dev/fb0 a plain file of 480 x 854 x 4 bytes is the screen, PREFIX/res.pack the pack.

VI = bytes(160)
FI = bytes(80)
EV = bytes(16)
FDS = bytes(40)
PATH = bytes(32)
LNK = bytes(64)
FBUF = bytes(1024)
CALB = bytes(16)
TS = bytes(8)
NOW = bytes(8)
NB = bytes(32)
TB = bytes(64)
QIX = bytes(256)
IMGP = bytes(256)
VARS = bytes(64)
NFD = 0
FB = 0
M = 0
LINE = 0
ROFF = 16
GOFF = 8
BOFF = 0
W = 480
H = 854
SFD = 0
PK = 0
NIMG = 0
OIMG = 0
OPG = 0
OSL = 0
OFN = 0
PRX = 0
PRY = 0
DX = 0
DY = 0
UX = 0
UY = 0
CX = 0
CY = 0
DOWN = 0
DRAG = 0
SCROLL = 0
S0 = 0
CAL = 0
CLX = 0
CRX = 0
CTY = 0
CBY = 0
SX = 0
SY = 0
CN = 0
TX0 = 96
TY0 = 170
TX1 = 384
TY1 = 683
PAGE = 0
LASTMIN = -1
LIGHT = 200
VOL = 58
TZ = 2
CV = 0
CACC = 0
COP = 0
CNEW = 1
CFIRST = 0
CLEN = 30
CTODAY = 0
DAYS = "Thursday|Friday|Saturday|Sunday|Monday|Tuesday|Wednesday|"
MONS = "January|February|March|April|May|June|July|August|September|October|November|December|"


# ---- the screen ---------------------------------------------------------------------------------------------------

def rgb(r, g, b):
    return (r << ROFF) | (g << GOFF) | (b << BOFF)


def mix(c, r, g, b, al):
    # the pixel c (of the screen) and the colour r g b, al / 256 of it
    cr = (c >> ROFF) & 255
    cg = (c >> GOFF) & 255
    cb = (c >> BOFF) & 255
    cr = cr + (((r - cr) * al) >> 8)
    cg = cg + (((g - cg) * al) >> 8)
    cb = cb + (((b - cb) * al) >> 8)
    return (cr << ROFF) | (cg << GOFF) | (cb << BOFF)


def box(x, y, w, h, c):
    if x < 0:
        w = w + x
        x = 0
    if y < 0:
        h = h + y
        y = 0
    if x + w > W:
        w = W - x
    if y + h > H:
        h = H - y
    j = 0
    while j < h:
        a = FB + (y + j) * LINE + x * 4
        e = a + w * 4
        while a < e:
            poke(a, c)
            a = a + 4
        j = j + 1
    return 0


def isq(n):
    r = 0
    while (r + 1) * (r + 1) <= n:
        r = r + 1
    return r


def inset(j, h, rad):
    # how far row j of a rounded box of height h is pulled in at each side
    d = -1
    if j < rad:
        d = rad - j
    if j >= h - rad:
        d = j - (h - rad) + 1
    if d < 0:
        return 0
    return rad - isq(rad * rad - d * d)


def glass(x, y, w, h, rad, col, al, top):
    # a rounded box of the colour col (0xRRGGBB), al / 256 of it over what is there; rows above top are not touched
    r = (col >> 16) & 255
    g = (col >> 8) & 255
    b = col & 255
    if rad * 2 > h:
        rad = h // 2
    j = 0
    while j < h:
        if y + j >= top and y + j < H:
            k = inset(j, h, rad)
            x0 = x + k
            x1 = x + w - k
            if x0 < 0:
                x0 = 0
            if x1 > W:
                x1 = W
            a = FB + (y + j) * LINE + x0 * 4
            e = FB + (y + j) * LINE + x1 * 4
            while a < e:
                poke(a, mix(peek(a), r, g, b, al))
                a = a + 4
        j = j + 1
    return 0


# ---- texts ----------------------------------------------------------------------------------------------------------

def nth(t, i):
    # the i-th piece of a text cut by |
    while i > 0:
        while peek8(t) != 124:
            t = t + 1
        t = t + 1
        i = i - 1
    return t


def numtext(n, two):
    # n as digits in NB (two: at least two of them)
    i = 30
    poke8(NB + 31, 0)
    neg = 0
    if n < 0:
        neg = 1
        n = 0 - n
    poke8(NB + i, 48 + n % 10)
    n = n // 10
    while n > 0 or (two == 1 and i > 29):
        i = i - 1
        poke8(NB + i, 48 + n % 10)
        n = n // 10
    if neg == 1:
        i = i - 1
        poke8(NB + i, 45)
    return NB + i


TL = 0


def tput(s):
    # s (ending in 0 or |) added to the text being made in TB
    global TL
    i = 0
    while peek8(s + i) != 0 and peek8(s + i) != 124 and TL < 62:
        poke8(TB + TL, peek8(s + i))
        TL = TL + 1
        i = i + 1
    poke8(TB + TL, 0)
    return 0


def tnum(n, two):
    tput(numtext(n, two))
    return 0


def tclear():
    global TL
    TL = 0
    poke8(TB, 0)
    return 0


# ---- the pack -------------------------------------------------------------------------------------------------------

def slot(i, k):
    return peek(PK + OSL + i * 48 + k * 4)


def fontat(f):
    return PK + peek(PK + OFN + f * 4)


def twidth(f):
    fb = fontat(f)
    w = 0
    i = 0
    while peek8(TB + i) != 0:
        c = peek8(TB + i)
        if c > 127:
            c = 127
        w = w + peek(fb + 16 + c * 24)
        i = i + 1
    return w


def tdraw(f, x, y, align, col, al, top):
    # the text in TB in the font f, its baseline at y; align 0 left, 1 centre, 2 right of x
    fb = fontat(f)
    data = fb + peek(fb + 4)
    if align == 1:
        x = x - twidth(f) // 2
    if align == 2:
        x = x - twidth(f)
    r = (col >> 16) & 255
    g = (col >> 8) & 255
    b = col & 255
    i = 0
    while peek8(TB + i) != 0:
        c = peek8(TB + i)
        if c > 127:
            c = 127
        gl = fb + 16 + c * 24
        bw = peek(gl + 12)
        bh = peek(gl + 16)
        gx = x + peek(gl + 4)
        gy = y + peek(gl + 8)
        src = data + peek(gl + 20)
        j = 0
        while j < bh:
            yy = gy + j
            if yy >= top and yy < H:
                k = 0
                row = FB + yy * LINE
                while k < bw:
                    a = peek8(src + j * bw + k)
                    if a != 0:
                        xx = gx + k
                        if xx >= 0 and xx < W:
                            a = (a * al) >> 8
                            p = row + xx * 4
                            poke(p, mix(peek(p), r, g, b, a))
                    k = k + 1
            j = j + 1
        x = x + peek(gl)
        i = i + 1
    return 0


def qoi(src, n, dst):
    # a QOI picture (qoiformat.org) into dst, in the screen's own colour order
    w = (peek8(src + 4) << 24) | (peek8(src + 5) << 16) | (peek8(src + 6) << 8) | peek8(src + 7)
    h = (peek8(src + 8) << 24) | (peek8(src + 9) << 16) | (peek8(src + 10) << 8) | peek8(src + 11)
    i = 0
    while i < 64:
        poke(QIX + i * 4, 0)
        i = i + 1
    p = src + 14
    r = 0
    g = 0
    b = 0
    a = 255
    run = 0
    d = dst
    e = dst + w * h * 4
    while d < e:
        if run > 0:
            run = run - 1
        else:
            b1 = peek8(p)
            p = p + 1
            if b1 == 254:
                r = peek8(p)
                g = peek8(p + 1)
                b = peek8(p + 2)
                p = p + 3
            elif b1 == 255:
                r = peek8(p)
                g = peek8(p + 1)
                b = peek8(p + 2)
                a = peek8(p + 3)
                p = p + 4
            else:
                t = b1 & 192
                if t == 0:
                    v = peek(QIX + b1 * 4)
                    r = v & 255
                    g = (v >> 8) & 255
                    b = (v >> 16) & 255
                    a = (v >> 24) & 255
                elif t == 64:
                    r = (r + ((b1 >> 4) & 3) - 2) & 255
                    g = (g + ((b1 >> 2) & 3) - 2) & 255
                    b = (b + (b1 & 3) - 2) & 255
                elif t == 128:
                    b2 = peek8(p)
                    p = p + 1
                    vg = (b1 & 63) - 32
                    r = (r + vg - 8 + ((b2 >> 4) & 15)) & 255
                    g = (g + vg) & 255
                    b = (b + vg - 8 + (b2 & 15)) & 255
                else:
                    run = b1 & 63
            poke(QIX + ((r * 3 + g * 5 + b * 7 + a * 11) & 63) * 4, r | (g << 8) | (b << 16) | (a << 24))
        poke(d, (r << ROFF) | (g << GOFF) | (b << BOFF))
        d = d + 4
    return 0


def image(i):
    # the picture i, decoded once (on its first showing) into memory of its own
    m = peek(IMGP + i * 4)
    if m != 0:
        return m
    e = PK + OIMG + i * 16
    m = sys6(192, 0, peek(e) * peek(e + 4) * 4, 3, 34, -1, 0)
    qoi(PK + peek(e + 8), peek(e + 12), m)
    poke(IMGP + i * 4, m)
    return m


def blit(i, x, y, srow, top, bottom):
    # the picture i at x, y on the screen, from its row srow on; only screen rows top .. bottom - 1
    e = PK + OIMG + i * 16
    w = peek(e)
    h = peek(e + 4)
    m = image(i)
    j = srow
    while j < h:
        yy = y + j - srow
        if yy >= bottom:
            return 0
        if yy >= top:
            s = m + j * w * 4
            se = s + w * 4
            d = FB + yy * LINE + x * 4
            while s < se:
                poke(d, peek(s))
                s = s + 4
                d = d + 4
        j = j + 1
    return 0


def pagedata(k):
    return peek(PK + OPG + PAGE * 32 + k * 4)


# ---- the live values ------------------------------------------------------------------------------------------------

def now():
    sys(263, 0, NOW, 0)
    return peek(NOW) + TZ * 3600


def civil(days):
    # days since 1 Jan 1970 -> year * 10000 + month * 100 + day
    z = days + 719468
    era = z // 146097
    doe = z - era * 146097
    yoe = (doe - doe // 1460 + doe // 36524 - doe // 146096) // 365
    doy = doe - (365 * yoe + yoe // 4 - yoe // 100)
    mp = (5 * doy + 2) // 153
    d = doy - (153 * mp + 2) // 5 + 1
    mo = mp + 3
    y = yoe + era * 400
    if mo > 12:
        mo = mo - 12
        y = y + 1
    return y * 10000 + mo * 100 + d


def daysof(y, m, d):
    # the other way: a date -> days since 1 Jan 1970
    if m <= 2:
        y = y - 1
    era = y // 400
    yoe = y - era * 400
    mp = m + 9
    if m > 2:
        mp = m - 3
    doy = (153 * mp + 2) // 5 + d - 1
    doe = yoe * 365 + yoe // 4 - yoe // 100 + doy
    return era * 146097 + doe - 719468


def month():
    # the calendar of this month: CFIRST - the cell of the 1st (Sunday first), CLEN days, CTODAY's cell
    global CFIRST, CLEN, CTODAY
    t = now() // 86400
    c = civil(t)
    y = c // 10000
    m = (c // 100) % 100
    d1 = daysof(y, m, 1)
    if m == 12:
        d2 = daysof(y + 1, 1, 1)
    else:
        d2 = daysof(y, m + 1, 1)
    CFIRST = (d1 + 4) % 7
    CLEN = d2 - d1
    CTODAY = CFIRST + (c % 100) - 1
    return c


def readfile(path):
    fd = sys(5, path, 0, 0)
    if fd < 0:
        return 0
    n = sys(3, fd, FBUF, 1000)
    sys(6, fd, 0, 0)
    if n < 0:
        return 0
    poke8(FBUF + n, 0)
    return n


def numat(p):
    v = 0
    while peek8(p) == 32:
        p = p + 1
    while peek8(p) >= 48 and peek8(p) <= 57:
        v = v * 10 + peek8(p) - 48
        p = p + 1
    return v


def battery():
    if readfile("/sys/class/power_supply/battery/capacity") == 0:
        return 82
    return numat(FBUF)


def meminfo(which):
    # /proc/meminfo: which 0 - free + cached (kB), 1 - the whole (kB)
    if readfile("/proc/meminfo") == 0:
        return 0
    total = 0
    free = 0
    i = 0
    while peek8(FBUF + i) != 0:
        if i == 0 or peek8(FBUF + i - 1) == 10:
            c0 = peek8(FBUF + i)
            c3 = peek8(FBUF + i + 3)
            if c0 == 77 and c3 == 84:                           # MemTotal
                total = numat(FBUF + i + 9)
            if c0 == 77 and c3 == 70:                           # MemFree
                free = free + numat(FBUF + i + 8)
            if c0 == 67 and peek8(FBUF + i + 1) == 97:          # Cached
                free = free + numat(FBUF + i + 7)
        i = i + 1
    if which == 1:
        return total
    return free


def setlight(v):
    global LIGHT
    if v < 10:
        v = 10
    if v > 255:
        v = 255
    LIGHT = v
    fd = sys(5, "/sys/class/leds/lcd-backlight/brightness", 1, 0)
    if fd >= 0:
        p = numtext(v, 0)
        n = 0
        while peek8(p + n) != 0:
            n = n + 1
        sys(4, fd, p, n)
        sys(6, fd, 0, 0)
    return 0


def value(v, cell):
    # the text of the slot's value into TB; 0 if there is none
    tclear()
    t = now()
    if v == 1:
        tnum((t // 3600) % 24, 0)
        tput(":")
        tnum((t // 60) % 60, 1)
    elif v == 2 or v == 3 or v == 4 or v == 7 or v == 11:
        c = civil(t // 86400)
        if v == 2 or v == 3:
            tput(nth(DAYS, (t // 86400) % 7))
        if v == 2:
            tput(", ")
        if v == 2 or v == 7 or v == 11:
            tput(nth(MONS, (c // 100) % 100 - 1))
        if v == 2:
            tput(" ")
        if v == 2 or v == 4:
            tnum(c % 100, 0)
        if v == 7:
            tput(" ")
            tnum(c // 10000, 0)
    elif v == 5:
        tnum(battery(), 0)
        tput("%")
    elif v == 6:
        tnum(CV, 0)
    elif v == 8:
        d = cell - CFIRST + 1
        if d >= 1 and d <= CLEN:
            tnum(d, 0)
    elif v == 9:
        tnum(meminfo(0) // 1024, 0)
        tput(" MB")
    elif v == 10:
        u = 0
        if readfile("/proc/uptime") > 0:
            u = numat(FBUF)
        if u >= 86400:
            tnum(u // 86400, 0)
            tput("d ")
        tnum((u // 3600) % 24, 0)
        tput("h ")
        tnum((u // 60) % 60, 0)
        tput("m")
    elif v == 12:
        tnum(LIGHT * 100 // 255, 0)
        tput("%")
    return TL


def fillof(v):
    # how full a bar is, of 100
    if v == 20:
        return battery()
    if v == 21:
        return LIGHT * 100 // 255
    if v == 22:
        return VOL
    if v == 23:
        t = meminfo(1)
        if t > 0:
            return meminfo(0) * 100 // t
    return 0


# ---- drawing a page -------------------------------------------------------------------------------------------------

def draw():
    global FB
    FB = M + peek(VI + 20) * LINE + peek(VI + 16) * 4
    if CAL < 2:
        calscreen()
        sys(54, SFD, 17926, VI)
        return 0
    month()
    top = pagedata(1)
    if top > 0:
        blit(pagedata(0), 0, 0, 0, 0, top)                  # the header, fixed
        blit(pagedata(0), 0, top, top + SCROLL, top, H)     # the part under it, scrolled
    else:
        blit(pagedata(0), 0, 0, 0, 0, H)
    first = pagedata(3)
    n = pagedata(4)
    i = first
    while i < first + n:
        k = slot(i, 0)
        x = slot(i, 2)
        y = slot(i, 3)
        if top > 0 and y >= top:
            y = y - SCROLL
        if k == 4:
            if peek8(VARS + slot(i, 6)) == 1:
                blit(slot(i, 7), x, y, 0, top, H)
        elif k == 2:
            v = slot(i, 6)
            if slot(i, 10) == 1:
                if slot(i, 11) == CTODAY:
                    glass(x, y, slot(i, 4), slot(i, 5), slot(i, 8), slot(i, 7), 256, top)
            else:
                w = slot(i, 4) * fillof(v) // 100
                if w > 0:
                    glass(x, y, w, slot(i, 5), slot(i, 8), slot(i, 7), slot(i, 9) + 1, top)
        elif k == 1:
            if value(slot(i, 6), slot(i, 11) >> 8) > 0:
                if slot(i, 11) & 1:
                    j = 0
                    while j < TL:
                        c = peek8(TB + j)
                        if c >= 97 and c <= 122:
                            poke8(TB + j, c - 32)
                        j = j + 1
                tdraw(slot(i, 7), x, y, slot(i, 8), slot(i, 9), slot(i, 10) + 1, top)
        i = i + 1
    sys(54, SFD, 17926, VI)
    return 0


def calscreen():
    box(0, 0, W, H, rgb(14, 19, 26))
    tx = TX0
    ty = TY0
    if CAL == 1:
        tx = TX1
        ty = TY1
    box(tx - 24, ty - 2, 48, 4, rgb(255, 69, 58))
    box(tx - 2, ty - 24, 4, 48, rgb(255, 69, 58))
    if CN > 0:
        glass(tx + 14, ty + 14, 14, 14, 7, 0x30D158, 256, 0)
    tclear()
    tput("Tap the red cross twice")
    tdraw(0, W // 2, H // 2, 1, 0xFFFFFF, 256, 0)
    tclear()
    tput("NinuxOS Mobile - the touch")
    tdraw(0, W // 2, H // 2 + 40, 1, 0x8E8E93, 256, 0)
    return 0


# ---- what a touch does ----------------------------------------------------------------------------------------------

def calcpress(k):
    global CV, CACC, COP, CNEW
    if k >= 48 and k <= 57:
        if CNEW == 1:
            CV = 0
            CNEW = 0
        if CV < 100000000 and CV > -100000000:
            CV = CV * 10 + (k - 48)
        return 0
    if k == 67:                                              # AC
        CV = 0
        CACC = 0
        COP = 0
        CNEW = 1
        return 0
    if k == 110:                                             # +/-
        CV = 0 - CV
        return 0
    if k == 37:                                              # %
        CV = CV // 100
        return 0
    if k == 46:                                              # . (whole numbers for now)
        return 0
    if COP == 43:
        CV = CACC + CV
    if COP == 45:
        CV = CACC - CV
    if COP == 42:
        CV = CACC * CV
    if COP == 47:
        if CV != 0:
            CV = CACC // CV
    COP = 0
    if k != 61:
        COP = k
    CACC = CV
    CNEW = 1
    return 0


def goto(p):
    global PAGE, SCROLL
    PAGE = p
    SCROLL = 0
    return 1


def act(a, arg, x, sx, sw):
    global VOL
    if a == 1:
        return goto(arg)
    if a == 2:
        return goto(pagedata(2))
    if a == 3:
        poke8(VARS + arg, 1 - peek8(VARS + arg))
        if arg == 0 and peek8(VARS) == 1:                    # airplane: the radios off
            poke8(VARS + 1, 0)
            poke8(VARS + 2, 0)
            poke8(VARS + 3, 0)
        return 1
    if a == 4:
        v = (x - sx) * 100 // sw
        if v < 0:
            v = 0
        if v > 100:
            v = 100
        if arg == 21:
            setlight(v * 255 // 100)
        if arg == 22:
            VOL = v
        return 1
    if a == 5:
        calcpress(arg)
        return 1
    if a == 6:
        return goto(0)
    if a == 7:
        recal()
        return 1
    return 0


def tapat(x, y):
    top = pagedata(1)
    yy = y
    if top > 0 and y >= top:
        yy = y + SCROLL
    first = pagedata(3)
    n = pagedata(4)
    i = first
    while i < first + n:
        if slot(i, 0) == 3:
            sx = slot(i, 2)
            sy = slot(i, 3)
            sw = slot(i, 4)
            sh = slot(i, 5)
            ty = yy
            if top > 0 and sy < top:
                ty = y
            if x >= sx and x < sx + sw and ty >= sy and ty < sy + sh:
                return act(slot(i, 6), slot(i, 7), x, sx, sw)
        i = i + 1
    return 0


def finger():
    # the finger lifted: a swipe or a tap
    dy = UY - DY
    dx = UX - DX
    if DRAG == 1:
        return 0
    if PAGE == 0:
        if dy < -100 or DY > H - 150:
            return goto(1)
        if DY < 90 and dy > 60:
            if DX > W // 2:
                return goto(2)
            return goto(3)
        return tapat(UX, UY)
    if PAGE == 1 or PAGE == 0:
        if DY < 90 and dy > 60:
            if DX > W // 2:
                return goto(2)
            return goto(3)
        if DY < 56 and dy < 20 and dy > -20 and dx < 20 and dx > -20:
            if DX > W // 2:
                return goto(2)
            return goto(3)
    if DY > H - 60 and dy < -60:                              # up from the home bar
        if PAGE == 1:
            return goto(0)
        return goto(1)
    if (PAGE == 2 or PAGE == 3) and dy < -60:
        return goto(1)
    return tapat(UX, UY)


def moved():
    # the finger moves while down: a page taller than the screen scrolls under its header
    global DRAG, SCROLL
    top = pagedata(1)
    if top == 0:
        return 0
    e = PK + OIMG + pagedata(0) * 16
    hmax = peek(e + 4) - H
    if hmax <= 0:
        return 0
    d = CY - DY
    if DRAG == 0 and (d > 14 or d < -14):
        DRAG = 1
    if DRAG == 0:
        return 0
    s = S0 - d
    if s < 0:
        s = 0
    if s > hmax:
        s = hmax
    if s == SCROLL:
        return 0
    SCROLL = s
    return 1


# ---- the touchscreen and the keys -----------------------------------------------------------------------------------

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
        if CRX != CLX and CBY != CTY:
            CAL = 2
    return 0


def recal():
    # Settings - Display: the two crosses again (the old calibration is replaced when both are tapped)
    global CAL, SX, SY, CN
    CAL = 0
    SX = 0
    SY = 0
    CN = 0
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
        poke(CALB, CLX)
        poke(CALB + 4, CRX)
        poke(CALB + 8, CTY)
        poke(CALB + 12, CBY)
        fd = sys(5, "/cal", 577, 420)
        if fd >= 0:
            sys(4, fd, CALB, 16)
            sys(6, fd, 0, 0)
    return 0


def onkey(code):
    if code == 158:                                          # Back
        if PAGE == 0:
            sys(1, 0, 0, 0)                                  # on the lock screen: to the constructor
        if PAGE == 1:
            return goto(0)
        return goto(pagedata(2))
    if code == 102:                                          # Home
        return goto(1)
    if code == 28 and PAGE == 0:                             # Start
        return goto(1)
    return 0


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
    global PRX, PRY, DOWN, DX, DY, UX, UY, CX, CY, DRAG, S0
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
                if CAL == 2 and DOWN == 1:
                    CX = (PRX - CLX) * (TX1 - TX0) // (CRX - CLX) + TX0
                    CY = (PRY - CTY) * (TY1 - TY0) // (CBY - CTY) + TY0
                    if moved() == 1:
                        hit = 1
            if t == 1:
                if co == 330:
                    if CAL < 2:
                        if v == 0:
                            caltap()
                            hit = 1
                    else:
                        x = (PRX - CLX) * (TX1 - TX0) // (CRX - CLX) + TX0
                        y = (PRY - CTY) * (TY1 - TY0) // (CBY - CTY) + TY0
                        if v == 1:
                            DOWN = 1
                            DRAG = 0
                            S0 = SCROLL
                            DX = x
                            DY = y
                            CX = x
                            CY = y
                        else:
                            DOWN = 0
                            UX = x
                            UY = y
                            if finger() == 1:
                                hit = 1
                            DRAG = 0
                else:
                    if v == 1:
                        if onkey(co) == 1:
                            hit = 1
        j = j + 1
    return hit


# ---- the pack: over the cable (or from /res.pack) -------------------------------------------------------------------

def adbfd():
    # the constructor's pipe, which this program inherited (/dev/android_adb); on a PC the file itself
    fd = 3
    while fd < 16:
        tmpl = "/proc/self/fd/"
        i = 0
        while peek8(tmpl + i) != 0:
            poke8(PATH + i, peek8(tmpl + i))
            i = i + 1
        if fd >= 10:
            poke8(PATH + i, 49)
            i = i + 1
        poke8(PATH + i, 48 + fd % 10)
        poke8(PATH + i + 1, 0)
        n = sys(85, PATH, LNK, 60)
        if n > 10:
            if peek8(LNK + n - 1) == 98 and peek8(LNK + n - 2) == 100 and peek8(LNK + n - 3) == 97:   # ...adb
                return fd
        fd = fd + 1
    return sys(5, "/dev/android_adb", 0, 0)


def bar(done, tot):
    box(60, H // 2 - 3, W - 120, 6, rgb(44, 44, 46))
    if tot > 0:
        box(60, H // 2 - 3, (W - 120) * (done // 1024) // (tot // 1024 + 1), 6, rgb(10, 132, 255))
    sys(54, SFD, 17926, VI)
    return 0


def receive():
    # 4 bytes of length, then the pack - read in whole 512-byte packets, as this phone's USB wants
    global PK
    dv = adbfd()
    if dv < 0:
        return 0
    head = FBUF
    got = 0
    while got < 4:
        n = sys(3, dv, head + got, 512)
        if n <= 0:
            return 0
        got = got + n
    ln = peek(head)
    if ln < 48 or ln > 64000000:
        return 0
    PK = sys6(192, 0, ln + 1024, 3, 34, -1, 0)
    i = 4
    while i < got:
        poke8(PK + i - 4, peek8(head + i))
        i = i + 1
    got = got - 4
    step = 0
    while got < ln:
        n = sys(3, dv, PK + got, 512)
        if n <= 0:
            return 0
        got = got + n
        step = step + n
        if step >= 65536:
            step = 0
            bar(got, ln)
    fd = sys(5, "/res.pack", 577, 420)                     # kept while the constructor lives
    if fd >= 0:
        sys(4, fd, PK, ln)
        sys(6, fd, 0, 0)
    return ln


def loadpack():
    global PK
    fd = sys(5, "/res.pack", 0, 0)
    if fd >= 0:
        n = sys(3, fd, FBUF, 48)
        if n == 48 and peek(FBUF) == 827480142:
            ln = peek(FBUF + 36)
            PK = sys6(192, 0, ln + 1024, 3, 34, -1, 0)
            sys(19, fd, 0, 0)                                # lseek to 0
            got = 0
            while got < ln:
                want = ln - got
                if want > 65536:
                    want = 65536
                n = sys(3, fd, PK + got, want)
                if n <= 0:
                    n = ln
                got = got + n
            sys(6, fd, 0, 0)
            return ln
        sys(6, fd, 0, 0)
    return receive()


def main():
    global FB, LINE, ROFF, GOFF, BOFF, M, W, H, SFD, LASTMIN, NIMG, OIMG, OPG, OSL, OFN
    sys(39, "/proc", 493, 0)
    sys6(21, "proc", "/proc", "proc", 0, 0, 0)
    sys6(21, "sysfs", "/sys", "sysfs", 0, 0, 0)
    SFD = sys(5, "/dev/fb0", 2, 0)
    if SFD < 0:
        SFD = sys(5, "/dev/graphics/fb0", 2, 0)
    LINE = W * 4
    if sys(54, SFD, 17920, VI) >= 0:
        sys(54, SFD, 17922, FI)
        W = peek(VI)
        H = peek(VI + 4)
        ROFF = peek(VI + 32)
        GOFF = peek(VI + 44)
        BOFF = peek(VI + 56)
        LINE = peek(FI + 44)
        M = sys6(192, 0, peek(FI + 20), 3, 1, SFD, 0)
    else:
        M = sys6(192, 0, LINE * H, 3, 1, SFD, 0)              # a PC: the file is the screen
    FB = M + peek(VI + 20) * LINE
    setlight(200)
    box(0, 0, W, H, rgb(0, 0, 0))
    bar(0, 0)
    if loadpack() == 0 or peek(PK) != 827480142:
        box(0, 0, W, H, rgb(120, 20, 20))                   # no pack: red - Back returns to the constructor
        sys(54, SFD, 17926, VI)
        inputs()
        poke(TS + 4, 50000000)
        while 1:
            sys(162, TS, 0, 0)
            pump()
    NIMG = peek(PK + 4)
    OIMG = peek(PK + 20)
    OPG = peek(PK + 24)
    OSL = peek(PK + 28)
    OFN = peek(PK + 32)
    poke8(VARS + 3, 1)                                       # cellular on, the alarm of the morning on
    poke8(VARS + 7, 1)
    loadcal()
    inputs()
    draw()
    poke(TS, 0)
    poke(TS + 4, 30000000)
    while 1:
        sys(162, TS, 0, 0)
        hit = pump()
        m = now() // 60
        if m != LASTMIN:
            LASTMIN = m
            hit = 1
        if hit == 1:
            draw()
    return 0
