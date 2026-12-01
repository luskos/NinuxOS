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
PATH = bytes(64)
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
FCL = bytes(16)
FEV = bytes(16)
EVC = bytes(64)
DEVN = bytes(512)
TOUCHDEV = 0
ACCDEV = 0
P_DIAG = 40
P_TORCH = 41
P_ALSET = 42
P_RING = 43
P_HOME2 = 27
P_STOPW = 28
P_CLOCK = 13
P_SETTINGS = 11
BACKTO = 1
AUTOD = 1
ALM = bytes(8)
DARKT = bytes(16)
ALIDX = 0
RINGT = 0
RUNG = -1
SWRUN = 0
SWACC = 0
SWST = 0
ENT = 0
ED = 0
CDOT = 0
CERR = 0
SLEEP = 0
IDLE = 0
TICK = 0
LASTUP = -100
NFL = 0
LUX = 0
LUY = 0
BTN = 0
PEND = 0
POSF = 0
FPOS = 0
FUP = 0
LPX = 0
LPY = 0
TPX = 0
TPY = 0
SHOWT = 0
TXT = 0
CL = 0
CR = 480
ZM = 256
ZSX = 0
ZSY = 0
ZCX = 0
ZCY = 0
Z0 = 256
D0 = 1
ZT = 0
ZG = 0
ZUSED = 0
COMP = 0
XT = bytes(2048)
FX = bytes(64)
FY = bytes(64)
FID = bytes(64)
NF = 0
SLOTI = 0
MTB = 0
ACCF = bytes(16)
AX = 0
AY = 0
AZ = 0
ACC = 0
ORI = 0
ROT = 0
RWANT = 0
RCNT = 0
NOEDIT = 0
CASTB = bytes(512)
CLN = 0
CASTX = 0
CASTW = 0
CASTSL = -1
CMSG = bytes(64)
CMSGT = 0
NOTES = 0
NCOUNT = 0
NCUR = 0
NMAX = 6
KSH = 0
KNUM = 0
KDOWN = -1
WEX = 0
WEY = 0
P_NOTES = 15
P_NOTE = 23
L0 = "qwertyuiop"
L1 = "asdfghjkl"
L2 = "zxcvbnm"
N0 = "1234567890"
N1 = "-/:;()&@?"
N2 = ".,!'#%+"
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
    while peek8(TXT + i) != 0:
        c = peek8(TXT + i)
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
    while peek8(TXT + i) != 0:
        c = peek8(TXT + i)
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
                        if xx >= CL and xx < CR:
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
    if PAGE >= 40:
        return 0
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


def msnow():
    sys(263, 1, NOW, 0)                                      # CLOCK_MONOTONIC
    return (peek(NOW) % 1000000) * 1000 + peek(NOW + 4) // 1000000


def value(v, cell):
    # the text of the slot's value into TB; 0 if there is none
    global TL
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
        calctext()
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
    elif v == 13:
        if peek8(VARS + cell) == 1:
            tput("On")
        else:
            tput("Off")
    elif v == 14:
        tput(nth("30 s|90 s|5 min|Never|", AUTOD))
    elif v == 15:
        n = readfile("/proc/version")
        k = 0
        sp = 0
        while k < n and sp < 2:
            if peek8(FBUF + k) == 32:
                sp = sp + 1
            k = k + 1
        i = 0
        while k + i < n and peek8(FBUF + k + i) != 32 and i < 30:
            poke8(TB + i, peek8(FBUF + k + i))
            i = i + 1
        poke8(TB + i, 0)
        TL = i
    elif v == 16:
        m = peek(ALM + cell * 4)
        tnum(m // 60, 1)
        tput(":")
        tnum(m % 60, 1)
    elif v == 17:
        e = SWACC
        if SWRUN == 1:
            e = e + msnow() - SWST
        cs = e // 10
        tnum(cs // 6000, 0)
        tput(":")
        tnum((cs // 100) % 60, 1)
        tput(".")
        tnum(cs % 100, 1)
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
    global FB, LINE, CASTSL
    real = M + peek(VI + 20) * LINE + peek(VI + 16) * 4
    FB = real
    CASTSL = -1
    if SLEEP == 1:
        box(0, 0, W, H, 0)
        sys(54, SFD, 17926, VI)
        return 0
    if CAL < 2:
        calscreen()
        sys(54, SFD, 17926, VI)
        return 0
    if PAGE >= 40:
        if PAGE == P_DIAG:
            diag()
        if PAGE == P_TORCH:
            torch()
        if PAGE == P_ALSET:
            alset()
        if PAGE == P_RING:
            ringpage()
        sys(54, SFD, 17926, VI)
        return 0
    if ROT != 0:
        editor()
        sys(54, SFD, 17926, VI)
        return 0
    keep = LINE
    if ZM > 256:
        FB = COMP                                            # zoomed: the page is made here, then magnified
        LINE = W * 4
    CASTSL = -1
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
        elif k == 5:
            CASTSL = i
        i = i + 1
    if PAGE == P_NOTES:
        noteslist(top)
    if PAGE == P_NOTE:
        noteview(top)
    if CASTSL >= 0:
        castdraw()
    if SHOWT > 0 and peek8(VARS + 10) == 1:
        glass(TPX - 16, TPY - 16, 32, 32, 16, 0xFFFFFF, 90, 0)
        glass(TPX - 5, TPY - 5, 10, 10, 5, 0x0A84FF, 256, 0)
    if ZM > 256:
        LINE = keep
        FB = real
        zoomblit()
    sys(54, SFD, 17926, VI)
    return 0


def torch():
    # no flash on the Xperia PLAY: the screen itself, white and at full light
    box(0, 0, W, H, rgb(255, 255, 255))
    tclear()
    tput("Tap to turn the torch off")
    tdraw(2, W // 2, H - 40, 1, 0x8E8E93, 256, 0)
    return 0


def button(x, y, w, h, label, col, tcol):
    glass(x, y, w, h, h // 2, col, 256, 0)
    tclear()
    tput(label)
    tdraw(0, x + w // 2, y + h // 2 + 7, 1, tcol, 256, 0)
    return 0


def alset():
    # setting an alarm: the time big, an hour or ten minutes either way, Done
    box(0, 0, W, H, 0)
    tclear()
    tput("< Clock")
    tdraw(0, 20, 50, 0, 0x0A84FF, 256, 0)
    tclear()
    if ALIDX == 0:
        tput("Morning")
    else:
        tput("Coffee")
    tdraw(1, W // 2, 140, 1, 0xFFFFFF, 256, 0)
    value(16, ALIDX)
    tdraw(3, W // 2, 300, 1, 0xFFFFFF, 256, 0)
    button(30, 380, 190, 64, "- 1 hour", 0x2C2C2E, 0xFFFFFF)
    button(260, 380, 190, 64, "+ 1 hour", 0x2C2C2E, 0xFFFFFF)
    button(30, 470, 190, 64, "- 10 min", 0x2C2C2E, 0xFFFFFF)
    button(260, 470, 190, 64, "+ 10 min", 0x2C2C2E, 0xFFFFFF)
    button(30, 600, 420, 64, "Set the alarm", 0x0A84FF, 0xFFFFFF)
    return 0


def ringpage():
    box(0, 0, W, H, rgb(255, 149, 0))
    tclear()
    tput("Alarm")
    tdraw(1, W // 2, 220, 1, 0xFFFFFF, 256, 0)
    value(16, RINGT)
    tdraw(3, W // 2, 360, 1, 0xFFFFFF, 256, 0)
    tclear()
    tput("Tap anywhere to stop")
    tdraw(0, W // 2, 600, 1, 0xFFFFFF, 256, 0)
    return 0


def ringstop():
    vibrate(0)
    return goto(BACKTO)


def codetap(x, y):
    # a tap on a page the program draws itself
    global ALM
    if PAGE == P_DIAG:
        if y < 120:
            return goto(BACKTO)
        return 1
    if PAGE == P_TORCH or PAGE == P_RING:
        if PAGE == P_RING:
            return ringstop()
        return goto(BACKTO)
    if PAGE == P_ALSET:
        m = peek(ALM + ALIDX * 4)
        if y < 120:
            return goto(P_CLOCK)
        if y >= 380 and y < 444:
            if x < 240:
                m = m - 60
            else:
                m = m + 60
        if y >= 470 and y < 534:
            if x < 240:
                m = m - 10
            else:
                m = m + 10
        if y >= 600 and y < 664:
            poke8(VARS + 7 + ALIDX, 1)
            cast("Alarm set")
            return goto(P_CLOCK)
        m = (m + 1440) % 1440
        poke(ALM + ALIDX * 4, m)
        return 1
    return 0


def alarms():
    # at every new minute: an alarm on, its time now - it rings (the phone woken)
    global RINGT, RUNG
    t = now()
    m = (t // 60) % 1440
    if m == RUNG:
        return 0
    k = 0
    while k < 2:
        if peek8(VARS + 7 + k) == 1 and peek(ALM + k * 4) == m:
            RUNG = m
            RINGT = k
            if SLEEP == 1:
                wake()
            goto(P_RING)
            return 1
        k = k + 1
    return 0


def dline(y, f, col):
    tdraw(f, 20, y, 0, col, 256, 0)
    return y + 26


def diag():
    # Settings - General: what the phone's senses tell, live - photographed, it shows what to mend
    global TXT
    TXT = TB
    box(0, 0, W, H, 0)
    tclear()
    tput("< Settings")
    tdraw(0, 20, 50, 0, 0x0A84FF, 256, 0)
    tclear()
    tput("The phone's senses - M0.4.00")
    y = dline(100, 1, 0xFFFFFF)
    tclear()
    tput("Touch raw ")
    tnum(PRX, 0)
    tput(" ")
    tnum(PRY, 0)
    tput("  -> screen ")
    tnum(scx(PRX), 0)
    tput(" ")
    tnum(scy(PRY), 0)
    y = dline(y + 8, 2, 0xE5E5EA)
    tclear()
    tput("fingers ")
    tnum(NFL, 0)
    tput("  protocol ")
    if MTB == 1:
        tput("B")
    else:
        tput("A")
    tput("  touch device ")
    tnum(TOUCHDEV, 0)
    y = dline(y, 2, 0xE5E5EA)
    tclear()
    tput("Calibration L ")
    tnum(CLX, 0)
    tput(" R ")
    tnum(CRX, 0)
    tput(" T ")
    tnum(CTY, 0)
    tput(" B ")
    tnum(CBY, 0)
    y = dline(y, 2, 0xE5E5EA)
    tclear()
    if ACC == 0:
        tput("Tilt: no accelerometer heard from")
    else:
        tput("Tilt X ")
        tnum(AX, 0)
        tput(" Y ")
        tnum(AY, 0)
        tput(" Z ")
        tnum(AZ, 0)
        tput("  -> ")
        if RWANT == 0:
            tput("upright")
        else:
            tput("sideways ")
            tnum(RWANT, 0)
    if peek8(VARS + 5) == 1:
        tput(" (locked)")
    y = dline(y, 2, 0xE5E5EA)
    tclear()
    tput("Input devices (event, role, events, name):")
    y = dline(y + 12, 1, 0xFFFFFF)
    j = 0
    while j < NFD:
        tclear()
        tnum(peek8(FEV + j), 0)
        c = peek8(FCL + j)
        if c == 1:
            tput("  touch  ")
        elif c == 2:
            tput("  tilt  ")
        elif c == 3:
            tput("  pad  ")
        elif c == 4:
            tput("  sensor  ")
        else:
            tput("  keys  ")
        tnum(peek(EVC + j * 4), 0)
        tput("  ")
        tput(DEVN + j * 32)
        y = dline(y, 2, 0xC7C7CC)
        j = j + 1
    tclear()
    tput("Photograph this page for the fixes")
    tdraw(2, W // 2, H - 30, 1, 0x8E8E93, 256, 0)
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
    k = 0
    while k < CN:
        glass(tx + 14 + k * 20, ty + 14, 14, 14, 7, 0x30D158, 256, 0)
        k = k + 1
    tclear()
    tput("Tap the middle of the red cross 3 times")
    tdraw(0, W // 2, H // 2, 1, 0xFFFFFF, 256, 0)
    tclear()
    tput("NinuxOS Mobile - the touch")
    tdraw(0, W // 2, H // 2 + 40, 1, 0x8E8E93, 256, 0)
    return 0


# ---- what a touch does ----------------------------------------------------------------------------------------------

def p10(n):
    if n == 0:
        return 1
    if n == 1:
        return 10
    return 100


def cmul(a, b):
    # a * b of hundredths, exact; CERR when too big
    global CERR
    neg = 0
    if a < 0:
        a = 0 - a
        neg = 1 - neg
    if b < 0:
        b = 0 - b
        neg = 1 - neg
    hi = a // 100
    lo = a % 100
    if hi > 0 and b > 2000000000 // hi:
        CERR = 1
        return 0
    r = hi * b
    if lo > 0 and b > 2000000000 // lo:
        CERR = 1
        return 0
    r2 = lo * b // 100
    if r > 2000000000 - r2:
        CERR = 1
        return 0
    r = r + r2
    if neg == 1:
        return 0 - r
    return r


def cdiv(a, b):
    # a / b of hundredths, to the hundredth (rounded down)
    global CERR
    if b == 0:
        CERR = 1
        return 0
    neg = 0
    if a < 0:
        a = 0 - a
        neg = 1 - neg
    if b < 0:
        b = 0 - b
        neg = 1 - neg
    q = a // b
    r = a % b
    if q > 20000000:
        CERR = 1
        return 0
    if b <= 20000000:
        f = r * 100 // b
    else:
        f = r // (b // 100)
    q = q * 100 + f
    if neg == 1:
        return 0 - q
    return q


def calctext():
    # CV (hundredths) as it is read: 3.5, 12, -0.25, Error; while a number is typed, as typed (3. / 3.50)
    if CERR == 1:
        tput("Error")
        return 0
    v = CV
    if v < 0:
        tput("-")
        v = 0 - v
    tnum(v // 100, 0)
    f = v % 100
    d = 0
    if CNEW == 0 and CDOT == 1:
        d = ED
        tput(".")
    elif f != 0:
        d = 2
        if f % 10 == 0:
            d = 1
        tput(".")
    if d == 1:
        tnum(f // 10, 0)
    if d == 2:
        tnum(f, 1)
    return 0


def calcpress(k):
    global CV, CACC, COP, CNEW, ENT, ED, CDOT, CERR
    if CERR == 1 and k != 67:
        return 0
    if k >= 48 and k <= 57:
        if CNEW == 1:
            ENT = 0
            ED = 0
            CDOT = 0
            CNEW = 0
        if CDOT == 0:
            if ENT * 10 + (k - 48) < 10000000:
                ENT = ENT * 10 + (k - 48)
        elif ED < 2:
            ENT = ENT * 10 + (k - 48)
            ED = ED + 1
        CV = ENT * (100 // p10(ED))
        return 0
    if k == 46:                                              # .
        if CNEW == 1:
            ENT = 0
            ED = 0
            CNEW = 0
            CV = 0
        CDOT = 1
        return 0
    if k == 67:                                              # AC
        CV = 0
        CACC = 0
        COP = 0
        CNEW = 1
        CERR = 0
        CDOT = 0
        return 0
    if k == 110:                                             # +/-
        CV = 0 - CV
        ENT = 0 - ENT
        return 0
    if k == 37:                                              # %
        CV = CV // 100
        CNEW = 1
        return 0
    if COP == 43:
        CV = CACC + CV
    if COP == 45:
        CV = CACC - CV
    if COP == 42:
        CV = cmul(CACC, CV)
    if COP == 47:
        CV = cdiv(CACC, CV)
    if CV > 2000000000 or CV < -2000000000:
        CERR = 1
    COP = 0
    if k != 61:
        COP = k
    CACC = CV
    CNEW = 1
    CDOT = 0
    return 0


def goto(p):
    global PAGE, SCROLL, BACKTO
    if p >= 40 and PAGE < 40:
        BACKTO = PAGE
    if p == P_TORCH:
        blight(255)
    if PAGE == P_TORCH and p != P_TORCH:
        blight(LIGHT)
    PAGE = p
    SCROLL = 0
    return 1


def vibrate(ms):
    fd = sys(5, "/sys/class/timed_output/vibrator/enable", 1, 0)
    if fd >= 0:
        p = numtext(ms, 0)
        sys(4, fd, p, nlen(p))
        sys(6, fd, 0, 0)
    return 0


def act(a, arg, x, sx, sw):
    global VOL, AUTOD, SWRUN, SWACC, SWST, ALIDX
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
    if a == 8:
        AUTOD = (AUTOD + 1) % 4
        return 1
    if a == 9:
        vibrate(400)
        return 1
    if a == 10:
        notessave()
        sys(1, 0, 0, 0)                                      # to the constructor
    if a == 11:
        if SWRUN == 1:
            SWACC = SWACC + msnow() - SWST
            SWRUN = 0
        else:
            SWST = msnow()
            SWRUN = 1
        return 1
    if a == 12:
        SWRUN = 0
        SWACC = 0
        return 1
    if a == 13:
        ALIDX = arg
        return goto(P_ALSET)
    return 0


def tapat(x, y):
    global NCUR
    if ZM > 256:
        x = pgx(x)
        y = pgy(y)
    top = pagedata(1)
    if PAGE == P_NOTES and y >= top:
        r = (y - top - 20) // 99
        if r == 0:
            n = newnote()
            if n >= 0:
                NCUR = n
                return goto(P_NOTE)
            return 1
        if r >= 1 and r <= NCOUNT and r <= NMAX:
            NCUR = NCOUNT - r
            return goto(P_NOTE)
        return 0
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
    if ROT != 0:
        return edtap(UX, UY)
    if PAGE >= 40:
        return codetap(UX, UY)
    if DRAG == 1:
        return 0
    if PAGE == 1 and dx < -80 and iabs(dy) < 70:
        return goto(P_HOME2)                                 # home: its second page, to the left
    if PAGE == P_HOME2 and dx > 80 and iabs(dy) < 70:
        return goto(1)
    if PAGE == 0:
        if dy < -100:
            return goto(1)
        if DY < 90 and dy > 60:
            if DX > W // 2:
                return goto(2)
            return goto(3)
        return tapat(UX, UY)
    if PAGE == 1 or PAGE == 0 or PAGE == P_HOME2:
        if DY < 90 and dy > 60:
            if DX > W // 2:
                return goto(2)
            return goto(3)
        if DY < 56 and dy < 20 and dy > -20 and dx < 20 and dx > -20:
            if DX > W // 2:
                return goto(2)
            return goto(3)
    if DY > H - 60 and dy < -60:                              # up from the home bar
        if PAGE == 1 or PAGE == P_HOME2:
            return goto(0)
        return goto(1)
    if (PAGE == 2 or PAGE == 3) and dy < -60:
        return goto(1)
    if iabs(dx) > 36 or iabs(dy) > 36:
        return 0                                             # a slide that is no gesture is not a tap
    return tapat(UX, UY)


def moved():
    # the finger moves while down: a page taller than the screen scrolls under its header
    global DRAG, SCROLL
    if PAGE >= 40:
        return 0
    top = pagedata(1)
    if top == 0 or ZM > 256 or ZG == 1 or ROT != 0:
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
    if CN < 3:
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
        if iabs(CRX - CLX) < 150 or iabs(CBY - CTY) < 150:
            CAL = 0                                          # the two crosses felt too close: again
            return 0
        poke(CALB, CLX)
        poke(CALB + 4, CRX)
        poke(CALB + 8, CTY)
        poke(CALB + 12, CBY)
        fd = sys(5, "/cal", 577, 420)
        if fd >= 0:
            sys(4, fd, CALB, 16)
            sys(6, fd, 0, 0)
    return 0


def blight(v):
    # the backlight to v (0: off)
    fd = sys(5, "/sys/class/leds/lcd-backlight/brightness", 1, 0)
    if fd >= 0:
        p = numtext(v, 0)
        sys(4, fd, p, nlen(p))
        sys(6, fd, 0, 0)
    return 0


def gosleep():
    global SLEEP, ZM, ZG
    SLEEP = 1
    ZM = 256
    ZG = 0
    blight(0)
    return 1


def wake():
    global SLEEP, PAGE, IDLE, ROT
    SLEEP = 0
    IDLE = 0
    if ROT != 0:
        notessave()
        ROT = 0
    PAGE = 0                                                 # awake on the lock screen, as a phone
    blight(LIGHT)
    return 1


def onkey(code):
    global ROT, NOEDIT, PAGE
    if code == 116:                                          # Power: dark / awake
        if SLEEP == 1:
            return wake()
        return gosleep()
    if SLEEP == 1:
        if code == 102 or code == 158 or code == 28:         # Home, Back, Start wake it too
            return wake()
        return 0
    if PAGE == P_RING:
        return ringstop()
    if PAGE >= 40 and code == 158:
        if PAGE == P_ALSET:
            return goto(P_CLOCK)
        return goto(BACKTO)
    if code == 102 and PAGE == P_TORCH:
        blight(LIGHT)
    if ROT != 0 and (code == 158 or code == 102):            # Back / Home while writing: kept, the keyboard closed
        notessave()
        ROT = 0
        NOEDIT = 1
        PAGE = P_NOTE
        cast("Note saved")
        return 1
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


def mkpath(a, n, b):
    # a + the number n + b into PATH
    i = 0
    while peek8(a + i) != 0:
        poke8(PATH + i, peek8(a + i))
        i = i + 1
    d = numtext(n, 0)
    k = 0
    while peek8(d + k) != 0:
        poke8(PATH + i, peek8(d + k))
        i = i + 1
        k = k + 1
    k = 0
    while peek8(b + k) != 0:
        poke8(PATH + i, peek8(b + k))
        i = i + 1
        k = k + 1
    poke8(PATH + i, 0)
    return PATH


def has(p, w):
    # does the text at p hold the word w (w in small letters; p of any case)
    i = 0
    while peek8(p + i) != 0:
        k = 0
        ok = 1
        while ok == 1 and peek8(w + k) != 0:
            c = peek8(p + i + k)
            if c >= 65 and c <= 90:
                c = c + 32
            if c != peek8(w + k):
                ok = 0
            else:
                k = k + 1
        if ok == 1:
            return 1
        i = i + 1
    return 0


def classify(p):
    # 1 the touchscreen, 2 the accelerometer, 3 a touchpad / keypad, 4 another sensor (its X/Y/Z are not the tilt)
    if has(p, "pad") == 1:
        return 3
    if has(p, "akm") == 1 or has(p, "compass") == 1 or has(p, "mag") == 1 or has(p, "prox") == 1 or has(p, "light") == 1:
        return 4
    if has(p, "bma") == 1 or has(p, "accel") == 1 or has(p, "lis3") == 1 or has(p, "kxt") == 1 or has(p, "mma") == 1:
        return 2
    if has(p, "touch") == 1 or has(p, "cyttsp") == 1 or has(p, "clearpad") == 1 or has(p, "_ts") == 1:
        return 1
    return 0


def inputs():
    # every input device the kernel has (/sys/class/input/eventN: its number and its name) - its node made if the
    # image has none (the image has event0..7 only; the PLAY has more), opened, and given its role by its name
    global NFD, TOUCHDEV, ACCDEV
    n = 0
    while n < 32 and NFD < 16:
        fd = sys(5, mkpath("/dev/input/event", n, ""), 2048, 0)
        if fd < 0:
            if readfile(mkpath("/sys/class/input/event", n, "/dev")) > 0:
                maj = numat(FBUF)
                i = 0
                while peek8(FBUF + i) != 58 and peek8(FBUF + i) != 0:
                    i = i + 1
                mino = numat(FBUF + i + 1)
                mkpath("/dev/input/event", n, "")
                sys(14, PATH, 8576, maj * 256 + mino)               # mknod, a character device
                fd = sys(5, PATH, 2048, 0)
        if fd >= 0:
            poke(FDS + NFD * 4, fd)
            poke8(FEV + NFD, n)
            nm = DEVN + NFD * 32
            poke8(nm, 0)
            k = readfile(mkpath("/sys/class/input/event", n, "/device/name"))
            i = 0
            while i < k and i < 31 and peek8(FBUF + i) != 10:
                poke8(nm + i, peek8(FBUF + i))
                i = i + 1
            poke8(nm + i, 0)
            c = classify(nm)
            poke8(FCL + NFD, c)
            if c == 1:
                TOUCHDEV = 1
            if c == 2:
                ACCDEV = 1
            NFD = NFD + 1
        n = n + 1
    return 0


def pump():
    # the touchscreen is read frame by frame (a frame ends with SYN_REPORT): the finger's place is known only at the
    # frame's end - the phone sends "touched" BEFORE "where" - so a press and a lift are handled there, not at once
    global PRX, PRY, DOWN, DX, DY, UX, UY, CX, CY, DRAG, S0, NF, SLOTI, MTB, AX, AY, AZ, ACC, ZUSED, KDOWN
    global BTN, PEND, POSF, FPOS, FUP, LPX, LPY, TPX, TPY, SHOWT, IDLE, TOUCHDEV, ACCDEV, NFL
    hit = 0
    j = 0
    while j < NFD:
        fd = peek(FDS + j * 4)
        while sys(3, fd, EV, 16) == 16:
            t = peek8(EV + 8) | (peek8(EV + 9) << 8)
            co = peek8(EV + 10) | (peek8(EV + 11) << 8)
            v = peek(EV + 12)
            poke(EVC + j * 4, peek(EVC + j * 4) + 1)
            cl = peek8(FCL + j)
            if t == 1:
                IDLE = 0                                     # a key or a finger: the phone is in use
            if cl == 0 and TOUCHDEV == 0 and ((t == 3 and co >= 47) or (t == 1 and co == 330)):
                poke8(FCL + j, 1)                            # no touchscreen by name: the first with fingers
                TOUCHDEV = 1
                cl = 1
            if cl == 0 and t == 3 and co == 2 and ACCDEV == 0:
                poke8(FCL + j, 2)                            # no accelerometer by name: the first with Z
                ACCDEV = 1
                cl = 2
            if t == 3 and cl != 1 and cl != 2:
                t = 99                                       # the touchpads', the compass's: not ours
            if t == 0 and cl != 1:
                t = 99
            if t == 1 and co == 330 and cl != 1:
                t = 99
            if t == 3 and cl == 2:
                co = co + 1000                               # the tilt (below)
            if t == 3:
                if co >= 1000:                               # the tilt: the accelerometer's X, Y, Z
                    co = co - 1000
                    ACC = 1
                    poke8(ACCF + j, 1)
                    if co <= 2:
                        if co == 0:
                            AX = v
                        if co == 1:
                            AY = v
                        if co == 2:
                            AZ = v
                else:
                    idx = NF
                    if MTB == 1:
                        idx = SLOTI
                    if idx > 15:
                        idx = 15
                    if co == 47:
                        SLOTI = v
                        MTB = 1
                    if co == 57:
                        MTB = 1
                        if v < 0:
                            poke(FID + SLOTI * 4, 0)
                        else:
                            poke(FID + SLOTI * 4, 1)
                    if (co == 48 or co == 58) and v == 0:   # pressure / size 0: this finger is not on the glass
                        FUP = 1
                    if co == 53:
                        poke(FX + idx * 4, v)
                        FPOS = 1
                        if idx == 0:
                            PRX = v
                            POSF = 1
                    if co == 54:
                        poke(FY + idx * 4, v)
                        FPOS = 1
                        if idx == 0:
                            PRY = v
                            POSF = 1
            if t == 0:
                if co == 2:                                  # the end of one finger (protocol A)
                    if FPOS == 1 and FUP == 0:
                        NF = NF + 1
                    FPOS = 0
                    FUP = 0
                if co == 0:                                  # the end of a frame
                    n = NF
                    if MTB == 1:
                        n = 0
                        k = 0
                        while k < 16:
                            n = n + peek(FID + k * 4)
                            k = k + 1
                    if n == 0 and POSF == 1 and BTN == 1 and FUP == 0:
                        n = 1                                # a driver without SYN_MT_REPORT
                    if n >= 1 and POSF == 1:
                        LPX = PRX
                        LPY = PRY
                    NFL = n
                    if frame(n) == 1:
                        hit = 1
                    if touch() == 1:
                        hit = 1
                    NF = 0
                    POSF = 0
                    FPOS = 0
                    FUP = 0
            if t == 1:
                if co == 330:
                    if v == 1:
                        BTN = 1
                        PEND = 1
                    else:
                        BTN = 0
                        if PEND == 1:
                            PEND = 3                         # down and up in one frame: a quick tap
                        else:
                            PEND = 2
                elif v == 1:
                    if onkey(co) == 1:
                        hit = 1
        j = j + 1
    return hit


def touch():
    # at a frame's end: a press, a move, a lift - with the place this frame told
    global DOWN, DX, DY, UX, UY, CX, CY, DRAG, S0, PEND, ZUSED, KDOWN, TPX, TPY, SHOWT, LASTUP, LUX, LUY
    hit = 0
    if CAL < 2:
        if PEND >= 2:
            caltap()
            hit = 1
        PEND = 0
        return hit
    x = scx(LPX)
    y = scy(LPY)
    if PEND == 1 or PEND == 3:
        DOWN = 1
        DRAG = 0
        S0 = SCROLL
        DX = x
        DY = y
        CX = x
        CY = y
        if ROT != 0:
            KDOWN = keyat(lxof(x, y), lyof(x, y))
            hit = 1
        if PEND == 1:
            PEND = 0
            return hit
        PEND = 2
    if PEND == 2 and SLEEP == 1:
        PEND = 0
        DOWN = 0
        if TICK - LASTUP < 18 and iabs(x - LUX) < 90 and iabs(y - LUY) < 90:
            LASTUP = -100
            return wake()                                    # a double tap on the dark screen: awake
        LASTUP = TICK
        LUX = x
        LUY = y
        return 0
    if PEND == 2:
        PEND = 0
        if DOWN == 0:                                        # a lift with no press seen: a tap where it is
            DX = x
            DY = y
        DOWN = 0
        UX = x
        UY = y
        KDOWN = -1
        TPX = x
        TPY = y
        SHOWT = 12                                           # the dot where the phone felt the finger, 0.4 s
        if ZUSED == 1:
            ZUSED = 0                                        # a pinch is not a tap
            hit = 1
        elif finger() == 1:
            hit = 1
            if peek8(VARS + 11) == 1:
                vibrate(15)
        else:
            hit = 1                                          # (the dot is drawn anyway)
        DRAG = 0
        return hit
    if DOWN == 1:
        if CX != x or CY != y:
            CX = x
            CY = y
            if moved() == 1:
                hit = 1
    return hit


def scx(raw):
    return (raw - CLX) * (TX1 - TX0) // (CRX - CLX) + TX0


def scy(raw):
    return (raw - CTY) * (TY1 - TY0) // (CBY - CTY) + TY0


def iabs(n):
    if n < 0:
        return 0 - n
    return n


# ---- two fingers: the zoom, and back elastically ---------------------------------------------------------------------

def pgx(sx):
    return ZCX + (sx - ZSX) * 256 // ZM


def pgy(sy):
    return ZCY + (sy - ZSY) * 256 // ZM


def frame(n):
    # one frame of the touchscreen with n fingers: two of them pinch the page bigger (up to 3 times)
    global ZG, ZM, Z0, D0, ZCX, ZCY, ZSX, ZSY, ZT, ZUSED
    if CAL < 2 or ROT != 0:
        return 0
    if n < 2:
        ZG = 0
        return 0
    x0 = scx(peek(FX))
    y0 = scy(peek(FY))
    x1 = scx(peek(FX + 4))
    y1 = scy(peek(FY + 4))
    d = iabs(x1 - x0) + iabs(y1 - y0)
    if d < 30:
        d = 30
    mx = (x0 + x1) // 2
    my = (y0 + y1) // 2
    if ZG == 0:
        ZG = 1
        D0 = d
        Z0 = ZM
        ZCX = pgx(mx)
        ZCY = pgy(my)
        ZSX = mx
        ZSY = my
    else:
        z = Z0 * d // D0
        if z < 256:
            z = 256
        if z > 768:
            z = 768
        ZM = z
        ZSX = mx
        ZSY = my
    ZT = 55                                                  # 55 x 30 ms: held 1.6 s after the fingers go
    ZUSED = 1
    return 1


def elastic():
    # after the fingers go: held a moment, then back to the whole page, easing
    global ZM, ZSX, ZSY, ZT
    if ZG == 1 or ZM <= 256:
        return 0
    if ZT > 0:
        ZT = ZT - 1
        return 0
    ZM = 256 + (ZM - 256) * 3 // 4
    ZSX = ZSX + (ZCX - ZSX) // 3
    ZSY = ZSY + (ZCY - ZSY) // 3
    if ZM <= 262:
        ZM = 256
        ZSX = ZCX
        ZSY = ZCY
    return 1


def zoomblit():
    # COMP (the page) magnified onto the screen around the fingers
    sx = 0
    while sx < W:
        px = pgx(sx)
        if px < 0:
            px = 0
        if px >= W:
            px = W - 1
        poke(XT + sx * 4, px * 4)
        sx = sx + 1
    sy = 0
    while sy < H:
        py = pgy(sy)
        if py < 0:
            py = 0
        if py >= H:
            py = H - 1
        s = COMP + py * W * 4
        d = FB + sy * LINE
        e = d + W * 4
        t = XT
        while d < e:
            poke(d, peek(s + peek(t)))
            d = d + 4
            t = t + 4
        sy = sy + 1
    return 0


# ---- the cast: the island's ticker -----------------------------------------------------------------------------------

def cput(src):
    global CLN
    i = 0
    while peek8(src + i) != 0 and peek8(src + i) != 124 and CLN < 500:
        poke8(CASTB + CLN, peek8(src + i))
        CLN = CLN + 1
        i = i + 1
    poke8(CASTB + CLN, 0)
    return 0


def csep():
    # "   ·   " between the casts (the dot is glyph 127)
    global CLN
    poke8(CASTB + CLN, 32)
    poke8(CASTB + CLN + 1, 32)
    poke8(CASTB + CLN + 2, 32)
    poke8(CASTB + CLN + 3, 127)
    poke8(CASTB + CLN + 4, 32)
    poke8(CASTB + CLN + 5, 32)
    poke8(CASTB + CLN + 6, 32)
    CLN = CLN + 7
    poke8(CASTB + CLN, 0)
    return 0


def cast(msg):
    # a message for the cast now: it runs first, once
    global CMSGT, CASTW
    i = 0
    while peek8(msg + i) != 0 and i < 62:
        poke8(CMSG + i, peek8(msg + i))
        i = i + 1
    poke8(CMSG + i, 0)
    CMSGT = 1
    CASTW = 0
    return 0


def castmake():
    # what the cast says: the news first, then the phone's own state, round and round
    global CLN, CMSGT, CASTW, TXT
    CLN = 0
    poke8(CASTB, 0)
    if CMSGT == 1:
        cput(CMSG)
        csep()
        CMSGT = 0
    cput("NinuxOS Mobile")
    csep()
    value(1, 0)
    cput(TB)
    cput("  ")
    value(2, 0)
    cput(TB)
    csep()
    cput("Battery ")
    value(5, 0)
    cput(TB)
    csep()
    if peek8(VARS) == 1:
        cput("Airplane mode on")
        csep()
    cput("Notes: ")
    cput(numtext(NCOUNT, 0))
    if NCOUNT > 0:
        cput(" - ")
        firstline(NOTES + (NCOUNT - 1) * 1024, 30)
        cput(TB)
    csep()
    if PAGE == P_NOTES or PAGE == P_NOTE:
        cput("Turn the phone sideways to type")
        csep()
    if peek8(VARS + 5) == 1:
        cput("Rotation locked")
        csep()
    cput("Free memory ")
    value(9, 0)
    cput(TB)
    csep()
    cput("Up ")
    value(10, 0)
    cput(TB)
    csep()
    TXT = CASTB
    CASTW = twidth(1)
    TXT = TB
    return 0


def pagerect(x, y, w, h):
    # a part of the page's own picture back on the screen (where the cast runs)
    i = pagedata(0)
    e = PK + OIMG + i * 16
    iw = peek(e)
    m = image(i)
    j = 0
    while j < h:
        s = m + ((y + j) * iw + x) * 4
        d = FB + (y + j) * LINE + x * 4
        se = s + w * 4
        while s < se:
            poke(d, peek(s))
            s = s + 4
            d = d + 4
        j = j + 1
    return 0


def castdraw():
    global CASTX, CL, CR, TXT
    if CASTSL < 0:
        return 0
    x = slot(CASTSL, 2)
    y = slot(CASTSL, 3)
    w = slot(CASTSL, 4)
    h = slot(CASTSL, 5)
    pagerect(x, y, w, h)
    if CASTW == 0 or CASTX < 0 - CASTW:
        castmake()
        CASTX = w
    CL = x
    CR = x + w
    TXT = CASTB
    tdraw(1, x + CASTX, y + h // 2 + 7, 0, 0xFFFFFF, 256, 0)
    TXT = TB
    CL = 0
    CR = W
    CASTX = CASTX - 2
    return 0


# ---- Notes: real notes, written sideways ------------------------------------------------------------------------------

def notesload():
    global NCOUNT
    fd = sys(5, "/notes.dat", 0, 0)
    if fd >= 0:
        sys(3, fd, NOTES, NMAX * 1024)
        sys(6, fd, 0, 0)
    NCOUNT = 0
    while NCOUNT < NMAX and peek8(NOTES + NCOUNT * 1024) != 0:
        NCOUNT = NCOUNT + 1
    return 0


def notessave():
    # the empty notes taken out, the rest kept in /notes.dat (while the constructor runs)
    global NCOUNT, NCUR
    i = 0
    k = 0
    while i < NCOUNT:
        if peek8(NOTES + i * 1024) != 0:
            if k != i:
                j = 0
                while j < 1024:
                    poke8(NOTES + k * 1024 + j, peek8(NOTES + i * 1024 + j))
                    j = j + 1
                if NCUR == i:
                    NCUR = k
            k = k + 1
        i = i + 1
    while i < NMAX:
        poke8(NOTES + i * 1024, 0)
        i = i + 1
    j = k
    while j < NCOUNT:
        poke8(NOTES + j * 1024, 0)
        j = j + 1
    NCOUNT = k
    fd = sys(5, "/notes.dat", 577, 420)
    if fd >= 0:
        sys(4, fd, NOTES, NMAX * 1024)
        sys(6, fd, 0, 0)
    return 0


def newnote():
    global NCOUNT
    if NCOUNT >= NMAX:
        cast("Notes are full - six for now")
        return -1
    n = NCOUNT
    poke8(NOTES + n * 1024, 0)
    NCOUNT = NCOUNT + 1
    return n


def nlen(p):
    n = 0
    while peek8(p + n) != 0:
        n = n + 1
    return n


def firstline(p, most):
    # the first line of a note into TB (at most most letters)
    tclear()
    i = 0
    while peek8(p + i) != 0 and peek8(p + i) != 10 and i < most:
        poke8(TB + i, peek8(p + i))
        i = i + 1
    poke8(TB + i, 0)
    return i


def noteicon():
    first = pagedata(3)
    i = first
    while i < first + pagedata(4):
        if slot(i, 0) == 6:
            return slot(i, 6)
        i = i + 1
    return -1


def noterow(y, top, title, sub, ic):
    glass(25, y, 430, 84, 17, 0x1C1C1E, 256, top)
    if ic >= 0:
        blit(ic, 44, y + 16, 0, top, H)
    tclear()
    tput(title)
    tdraw(1, 109, y + 38, 0, 0xFFFFFF, 256, top)
    tclear()
    tput(sub)
    tdraw(2, 109, y + 63, 0, 0x8E8E93, 256, top)
    return 0


def noteslist(top):
    ic = noteicon()
    noterow(top + 20, top, "New note", "Turn the phone sideways to write", ic)
    r = 1
    while r <= NCOUNT and r <= NMAX:
        p = NOTES + (NCOUNT - r) * 1024
        y = top + 20 + r * 99
        glass(25, y, 430, 84, 17, 0x1C1C1E, 256, top)
        if ic >= 0:
            blit(ic, 44, y + 16, 0, top, H)
        firstline(p, 26)
        tdraw(1, 109, y + 38, 0, 0xFFFFFF, 256, top)
        tclear()
        tnum(nlen(p), 0)
        tput(" letters - tap to read, sideways to edit")
        tdraw(2, 109, y + 63, 0, 0x8E8E93, 256, top)
        r = r + 1
    return 0


def wrap(p, f, maxw, x, y, lh, skip, most, col, mode):
    # the text at p, word-wrapped to maxw: lines skip .. skip + most - 1 drawn (mode 0 upright, 1 sideways, -1 none);
    # returns how many lines; WEX, WEY: where the text ends
    global WEX, WEY, TXT
    fb = fontat(f)
    line = 0
    s = 0
    i = 0
    wl = 0
    sp = -1
    WEX = x
    WEY = y
    while 1:
        c = peek8(p + i)
        brk = -1
        if c == 0 or c == 10:
            brk = i
        else:
            cc = c
            if cc > 127:
                cc = 127
            wl = wl + peek(fb + 16 + cc * 24)
            if c == 32:
                sp = i
            if wl > maxw:
                brk = i
                if sp > s:
                    brk = sp
        if brk >= 0:
            if line >= skip and line < skip + most and mode >= 0:
                n = brk - s
                if n > 62:
                    n = 62
                k = 0
                while k < n:
                    poke8(TB + k, peek8(p + s + k))
                    k = k + 1
                poke8(TB + n, 0)
                yy = y + (line - skip) * lh
                if mode == 0:
                    tdraw(f, x, yy, 0, col, 256, 0)
                else:
                    ltdraw(f, x, yy, 0, col)
                WEX = x + twidth(f)
                WEY = yy
            if c == 0:
                return line + 1
            line = line + 1
            s = brk
            if peek8(p + s) == 32 or peek8(p + s) == 10:
                s = s + 1
            i = s
            wl = 0
            sp = -1
            if line >= skip + most and mode >= 0:
                WEX = x
                WEY = y + (most - 1) * lh
        else:
            i = i + 1
    return line


def noteview(top):
    p = NOTES + NCUR * 1024
    if peek8(p) == 0:
        tclear()
        tput("An empty note.")
        tdraw(0, 25, top + 50, 0, 0x8E8E93, 256, top)
    else:
        wrap(p, 0, 430, 25, top + 50, 30, 0, (H - top - 120) // 30, 0xFFFFFF, 0)
    tclear()
    tput("Turn the phone sideways to type")
    tdraw(2, W // 2, H - 40, 1, 0x8E8E93, 256, 0)
    return 0


# ---- sideways: the screen turned, the keyboard -----------------------------------------------------------------------

def lad(lx, ly):
    # a point of the sideways screen (854 x 480) -> its address in the screen's memory
    if ROT == 1:
        return FB + (H - 1 - lx) * LINE + ly * 4
    return FB + lx * LINE + (W - 1 - ly) * 4


def lxof(x, y):
    if ROT == 1:
        return H - 1 - y
    return y


def lyof(x, y):
    if ROT == 1:
        return x
    return W - 1 - x


def lrect(lx, ly, w, h, rad, col):
    c = rgb((col >> 16) & 255, (col >> 8) & 255, col & 255)
    st = LINE
    if ROT == 1:
        st = 0 - LINE
    j = 0
    while j < h:
        k = inset(j, h, rad)
        a = lad(lx + k, ly + j)
        n = w - 2 * k
        while n > 0:
            poke(a, c)
            a = a + st
            n = n - 1
        j = j + 1
    return 0


def ltdraw(f, x, y, align, col):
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
    while peek8(TXT + i) != 0:
        c = peek8(TXT + i)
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
            if yy >= 0 and yy < W:
                k = 0
                while k < bw:
                    a = peek8(src + j * bw + k)
                    xx = gx + k
                    if a != 0 and xx >= 0 and xx < H:
                        q = lad(xx, yy)
                        poke(q, mix(peek(q), r, g, b, a + 1))
                    k = k + 1
            j = j + 1
        x = x + peek(gl)
        i = i + 1
    return 0


KX = 0
KY = 0
KW = 0


def keyrect(id):
    # where key id is on the sideways keyboard: KX, KY, KW (all 60 high)
    global KX, KY, KW
    KW = 78
    if id < 10:
        KX = 10 + id * 84
        KY = 204
    elif id < 19:
        KX = 52 + (id - 10) * 84
        KY = 270
    elif id < 26:
        KX = 136 + (id - 19) * 84
        KY = 336
    elif id == 26:
        KX = 12
        KY = 336
        KW = 118
    elif id == 27:
        KX = 724
        KY = 336
        KW = 118
    elif id == 28:
        KX = 12
        KY = 402
        KW = 118
    elif id == 29:
        KX = 136
        KY = 402
        KW = 540
    else:
        KX = 682
        KY = 402
        KW = 160
    return 0


def keyat(lx, ly):
    id = 0
    while id < 31:
        keyrect(id)
        if lx >= KX - 3 and lx < KX + KW + 3 and ly >= KY - 3 and ly < KY + 63:
            return id
        id = id + 1
    return -1


def keychar(id):
    # the letter of a key (0: not a letter key)
    if id < 10:
        if KNUM == 1:
            return peek8(N0 + id)
        c = peek8(L0 + id)
    elif id < 19:
        if KNUM == 1:
            return peek8(N1 + id - 10)
        c = peek8(L1 + id - 10)
    elif id < 26:
        if KNUM == 1:
            return peek8(N2 + id - 19)
        c = peek8(L2 + id - 19)
    else:
        return 0
    if KSH == 1:
        c = c - 32
    return c


def keylabel(id):
    tclear()
    c = keychar(id)
    if c != 0:
        poke8(TB, c)
        poke8(TB + 1, 0)
    elif id == 26:
        tput("shift")
    elif id == 27:
        tput("delete")
    elif id == 28:
        if KNUM == 1:
            tput("ABC")
        else:
            tput("123")
    elif id == 29:
        tput("space")
    else:
        tput("return")
    return 0


def editor():
    # the note being written, the phone sideways: the bar (Delete, Note, Done), the text, the keyboard
    global TXT
    TXT = TB
    lrect(0, 0, H, W, 0, 0x000000)
    lrect(0, 0, H, 52, 0, 0x1C1C1E)
    tclear()
    tput("Delete")
    ltdraw(0, 18, 34, 0, 0xFF453A)
    tclear()
    tput("Note")
    ltdraw(1, H // 2, 34, 1, 0xFFFFFF)
    tclear()
    tput("Done")
    ltdraw(0, H - 18, 34, 2, 0x0A84FF)
    p = NOTES + NCUR * 1024
    if peek8(p) == 0:
        tclear()
        tput("Write here ...")
        ltdraw(0, 18, 86, 0, 0x636366)
        ex = 18
        ey = 86
    else:
        n = wrap(p, 0, 818, 18, 86, 28, 0, 0, 0, -1)
        skip = n - 4
        if skip < 0:
            skip = 0
        wrap(p, 0, 818, 18, 86, 28, skip, 4, 0xFFFFFF, 1)
        ex = WEX
        ey = WEY
    lrect(ex + 2, ey - 20, 3, 26, 0, 0x0A84FF)                # the caret
    lrect(0, 196, H, W - 196, 0, 0x161618)
    id = 0
    while id < 31:
        keyrect(id)
        c = 0x48484A
        if id >= 26:
            c = 0x2C2C2E
        if id == 26 and KSH == 1:
            c = 0xE5E5EA
        if id == KDOWN:
            c = 0x8E8E93
        lrect(KX, KY, KW, 60, 9, c)
        keylabel(id)
        col = 0xFFFFFF
        if id == 26 and KSH == 1:
            col = 0x000000
        ltdraw(0, KX + KW // 2, KY + 38, 1, col)
        id = id + 1
    return 0


def edtap(x, y):
    # a tap on the sideways screen
    global KSH, KNUM, ROT, NOEDIT, PAGE
    lx = lxof(x, y)
    ly = lyof(x, y)
    p = NOTES + NCUR * 1024
    n = nlen(p)
    if ly < 56:
        if lx < 140:
            poke8(p, 0)                                      # Delete: the note emptied, then taken out
            notessave()
            cast("Note deleted")
            ROT = 0
            NOEDIT = 1
            PAGE = P_NOTES
            return 1
        if lx > H - 140:
            notessave()
            cast("Note saved")
            ROT = 0
            NOEDIT = 1
            PAGE = P_NOTE
            return 1
        return 0
    id = keyat(lx, ly)
    if id < 0:
        return 0
    c = keychar(id)
    if id == 26:
        KSH = 1 - KSH
        return 1
    if id == 28:
        KNUM = 1 - KNUM
        return 1
    if id == 27:
        if n > 0:
            poke8(p + n - 1, 0)
        return 1
    if id == 29:
        c = 32
    if id == 30:
        c = 10
    if c != 0 and n < 1000:
        poke8(p + n, c)
        poke8(p + n + 1, 0)
        KSH = 0
        if c == 10 or (c == 32 and n > 0 and peek8(p + n - 1) == 46):
            KSH = 1                                          # a capital after a full stop or a new line
    return 1


def orient():
    # the tilt, every frame: sideways (1 or 2) or upright (0), held a quarter of a second before it counts
    global RWANT, RCNT, ORI, ROT, NOEDIT, NCUR, KSH, KNUM, PAGE
    if ACC == 0:
        return 0
    want = ORI
    ax = iabs(AX)
    ay = iabs(AY)
    if peek8(VARS + 5) == 1:
        want = 0
    elif ax > ay * 2 and ax * 3 > iabs(AZ) * 2:
        want = 1
        if AX < 0:
            want = 2
    elif ay > ax * 2:
        want = 0
    if want != RWANT:
        RWANT = want
        RCNT = 0
        return 0
    RCNT = RCNT + 1
    if RCNT != 8 or RWANT == ORI:
        return 0
    ORI = RWANT
    if ORI == 0:
        NOEDIT = 0
        if ROT != 0:
            notessave()
            ROT = 0
            PAGE = P_NOTE
            cast("Note saved")
        return 1
    if NOEDIT == 0 and (PAGE == P_NOTES or PAGE == P_NOTE):
        if PAGE == P_NOTES:
            n = newnote()
            if n < 0:
                return 1
            NCUR = n
        PAGE = P_NOTE
        ROT = ORI
        KNUM = 0
        KSH = 0
        if peek8(NOTES + NCUR * 1024) == 0:
            KSH = 1
        return 1
    return 0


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
    global TICK, IDLE, SHOWT, FB, LINE, ROFF, GOFF, BOFF, M, W, H, SFD, LASTMIN, NIMG, OIMG, OPG, OSL, OFN, TXT, CR, COMP, NOTES
    TXT = TB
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
    CR = W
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
    poke8(VARS + 10, 1)                                      # show touches: on (for now, to see the touch)
    poke(ALM, 390)                                           # the alarms: 06:30, 09:00
    poke(ALM + 4, 540)
    poke(DARKT, 1000)                                        # dark after 30 s, 90 s, 5 min, never
    poke(DARKT + 4, 3000)
    poke(DARKT + 8, 10000)
    poke(DARKT + 12, 0)
    COMP = sys6(192, 0, W * H * 4, 3, 34, -1, 0)            # where a zoomed page is made
    NOTES = sys6(192, 0, NMAX * 1024 + 1024, 3, 34, -1, 0)
    notesload()
    loadcal()
    inputs()
    draw()
    poke(TS, 0)
    poke(TS + 4, 30000000)
    while 1:
        sys(162, TS, 0, 0)
        TICK = TICK + 1
        IDLE = IDLE + 1
        hit = pump()
        if SLEEP == 1:
            if hit == 1:
                draw()
            continue
        lim = peek(DARKT + AUTOD * 4)
        if lim > 0 and IDLE > lim and PAGE < 40 and CAL == 2 and SWRUN == 0:   # untouched: dark (Power / double tap)
            gosleep()
            draw()
            continue
        if PAGE == P_DIAG and TICK % 5 == 0:
            hit = 1
        if PAGE == P_STOPW and SWRUN == 1 and TICK % 3 == 0:
            hit = 1
        if PAGE == P_RING and TICK % 40 == 0:
            vibrate(700)
        if alarms() == 1:
            hit = 1
        if orient() == 1:
            hit = 1
        if elastic() == 1:
            hit = 1
        if SHOWT > 0:
            SHOWT = SHOWT - 1
            if SHOWT == 0:
                hit = 1
        m = now() // 60
        if m != LASTMIN:
            LASTMIN = m
            hit = 1
        if hit == 1:
            draw()
        elif CASTSL >= 0 and ROT == 0 and ZM == 256:
            castdraw()                                       # the cast runs on, alone
    return 0
