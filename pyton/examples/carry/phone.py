# phone.py - NinuxOS Mobile on the Xperia PLAY: the phone's own face (T125). NinuxOS Mobile has its OWN version line
# (VERSION_MOBILE, M0.1.03 here; docs/MOBILE_CHANGELOG.md) - separate from the PC system's v3.x.xx. Raise it with
# every change to the phone; it is shown on the lock screen, in the control centre and at the foot of Settings.
#
# The owner (1 December 2026) gave a mockup of a phone's interface (HTML + CSS, after iOS 17) as "a healthy backbone
# for starting - the interfaces done, only the functional ASMO objects missing to attach them to functions". This is
# that interface drawn by NinuxOS itself on the phone's framebuffer - no browser, no Android: a lock screen (the time,
# the date, widgets, swipe up), a home screen (a grid of apps, a dock, the page dots, the home bar), an app's own view
# (a header with the way back), the control centre (tap the right of the status bar) and the notifications (the left).
# What already works for real: the clock (the phone's own), the battery (sysfs), the brightness (the backlight),
# Settings (airplane / Wi-Fi / Bluetooth switches kept, the time zone, About: the kernel, the memory), Clock and a
# Calculator. Every other app is its shape, waiting for its ASMO object. The names are NinuxOS's, not Apple's.
#
# A construct for the constructor (loader.py): python pyton/py2many.py pyton/examples/carry/phone.py --target armlinux
# then python tools/pipe_send.py build/carry/armlinux/ninux_arm - or inside the boot image (tools/carry.py bootimg).
# The touchscreen's calibration is shell.py's (/cal); without one it is asked first (tap the cross twice, two corners).
# Keys: Home (102) - home; Back (158) - back (on the lock screen: back to the constructor); Start (28) - unlock.
# On a PC (qemu-arm): /dev/fb0 a plain file of 480 x 854 x 4 bytes is used as the screen (the ioctls fail on it).

VI = bytes(160)
FI = bytes(80)
FONT = bytes(336)
EV = bytes(16)
FDS = bytes(40)
PATH = bytes(24)
FBUF = bytes(1024)
CALB = bytes(16)
TS = bytes(8)
NOW = bytes(8)
NB = bytes(32)
APPC = bytes(128)
DISP = bytes(24)
NFD = 0
FB = 0
M = 0
LINE = 0
BYTES = 4
ROFF = 16
GOFF = 8
BOFF = 0
RLEN = 8
GLEN = 8
BLEN = 8
W = 480
H = 854
SFD = 0
WALL = 0
PRX = 0
PRY = 0
DX = 0
DY = 0
UX = 0
UY = 0
DOWN = 0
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
SCR = 0
APP = 0
LASTMIN = -1
AIR = 0
WIFI = 0
BT = 0
CELL = 1
LIGHT = 200
TZ = 2
CV = 0
CACC = 0
COP = 0
CNEW = 1

KEYS = "NIUXOSCARY0123456789BDEFGHJKLMPQTVWZ:.-%<>+/*="
HEXF = "111915131111110E04040404040E1111111111110E11110A040A11110E11111111110E0F10100E01011E0E11101010110E0E11111F1111111E11111E14121111110A040404040E11131519110E040C040404040E0E11010204081F0E11010601110E02060A121F02021F101E0101110E0E10101E11110E1F0102040808080E11110E11110E0E11110F01010E1E11111E11111E1E11111111111E1F10101E10101F1F10101E1010100E11101711110E1111111F1111110702020202120C111214181412111010101010101F111B15151111111E11111E1010100E11111115120D1F04040404040411111111110A0411111115151B111F01020408101F000C0C000C0C0000000000000C0C0000001F0000001819020408130302040810080402080402010204080004041F0404000101020408101000150E1F0E150000001F001F0000"
NAMES = "PHONE|MESSAGES|NET|MUSIC|CAMERA|PHOTOS|MAIL|SETTINGS|WEATHER|CLOCK|MAPS|NOTES|CALC|CALENDAR|HEALTH|WALLET|"
SHORT = "PHMSNTMUCAPHMLSTWECLMPNOCCCAHEWA"
COLS = "30D15828A74534C75930B04C0A84FF0066CCFF375FE0304F636366484848FF9500FFCC000A84FF007AFF8E8E936363660A84FF5AC8FA1C1C1E2C2C2E30D15830B04CFFD60AFF9500636366333333FF3B30FF6B5AFF375FFF6B8A2C2C2E484848"
DAYS = "THURSDAY|FRIDAY|SATURDAY|SUNDAY|MONDAY|TUESDAY|WEDNESDAY|"
MONS = "JANUARY|FEBRUARY|MARCH|APRIL|MAY|JUNE|JULY|AUGUST|SEPTEMBER|OCTOBER|NOVEMBER|DECEMBER|"
CALK = "789/456*123-C0=+"


# ---- the screen ---------------------------------------------------------------------------------------------------

def rgb(r, g, b):
    return ((r >> (8 - RLEN)) << ROFF) | ((g >> (8 - GLEN)) << GOFF) | ((b >> (8 - BLEN)) << BOFF)


def hexrgb(c):
    return rgb((c >> 16) & 255, (c >> 8) & 255, c & 255)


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


def mix(c, r, g, b, al):
    # the pixel c (of the screen) and the colour r g b, al / 256 of it
    cr = (c >> ROFF) & 255
    cg = (c >> GOFF) & 255
    cb = (c >> BOFF) & 255
    cr = cr + (((r - cr) * al) >> 8)
    cg = cg + (((g - cg) * al) >> 8)
    cb = cb + (((b - cb) * al) >> 8)
    return (cr << ROFF) | (cg << GOFF) | (cb << BOFF)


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


def rbox(x, y, w, h, rad, c):
    j = 0
    while j < h:
        k = inset(j, h, rad)
        box(x + k, y + j, w - 2 * k, 1, c)
        j = j + 1
    return 0


def gbox(x, y, w, h, rad, c1, c2):
    # a rounded box, its colour from c1 at the top to c2 at the bottom (0xRRGGBB)
    j = 0
    while j < h:
        k = inset(j, h, rad)
        r = ((c1 >> 16) & 255) + ((((c2 >> 16) & 255) - ((c1 >> 16) & 255)) * j) // h
        g = ((c1 >> 8) & 255) + ((((c2 >> 8) & 255) - ((c1 >> 8) & 255)) * j) // h
        b = (c1 & 255) + (((c2 & 255) - (c1 & 255)) * j) // h
        box(x + k, y + j, w - 2 * k, 1, rgb(r, g, b))
        j = j + 1
    return 0


def glass(x, y, w, h, rad, r, g, b, al):
    # a rounded box of glass: what lies under it shows through, tinted
    j = 0
    while j < h:
        if y + j >= 0 and y + j < H:
            k = inset(j, h, rad)
            a = FB + (y + j) * LINE + (x + k) * 4
            e = a + (w - 2 * k) * 4
            while a < e:
                poke(a, mix(peek(a), r, g, b, al))
                a = a + 4
        j = j + 1
    return 0


def disc(cx, cy, rad, r, g, b, al):
    j = 0 - rad
    while j <= rad:
        k = isq(rad * rad - j * j)
        y = cy + j
        if y >= 0 and y < H:
            x0 = cx - k
            x1 = cx + k
            if x0 < 0:
                x0 = 0
            if x1 > W:
                x1 = W
            a = FB + y * LINE + x0 * 4
            e = FB + y * LINE + x1 * 4
            while a < e:
                poke(a, mix(peek(a), r, g, b, al))
                a = a + 4
        j = j + 1
    return 0


# ---- letters --------------------------------------------------------------------------------------------------------

def hexval(ch):
    if ch <= 57:
        return ch - 48
    return ch - 55


def fontload():
    i = 0
    while i < 322:
        poke8(FONT + i, hexval(peek8(HEXF + i * 2)) * 16 + hexval(peek8(HEXF + i * 2 + 1)))
        i = i + 1
    i = 0
    while i < 32:
        v = 0
        k = 0
        while k < 6:
            v = v * 16 + hexval(peek8(COLS + i * 6 + k))
            k = k + 1
        poke(APPC + i * 4, v)
        i = i + 1
    return 0


def letter(ch, x, y, s, c):
    if ch >= 97 and ch <= 122:
        ch = ch - 32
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


def tlen(t):
    n = 0
    while peek8(t + n) != 0 and peek8(t + n) != 124:
        n = n + 1
    return n


def text(t, x, y, s, c):
    # a text (ended by 0 or |); x < 0: centred on the screen
    n = tlen(t)
    if x < 0:
        x = (W - n * 6 * s) // 2
    i = 0
    while i < n:
        letter(peek8(t + i), x + i * 6 * s, y, s, c)
        i = i + 1
    return 0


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


def white():
    return rgb(255, 255, 255)


def dim():
    return rgb(150, 155, 170)


# ---- the time and the machine ---------------------------------------------------------------------------------------

def now():
    sys(263, 0, NOW, 0)
    return peek(NOW) + TZ * 3600


def hhmm(t, x, y, s, c):
    m = (t // 60) % 60
    h = (t // 3600) % 24
    p = numtext(h, 0)
    n = tlen(p)
    poke8(DISP, peek8(p))
    if n > 1:
        poke8(DISP + 1, peek8(p + 1))
    poke8(DISP + n, 58)
    p = numtext(m, 1)
    poke8(DISP + n + 1, peek8(p))
    poke8(DISP + n + 2, peek8(p + 1))
    poke8(DISP + n + 3, 0)
    text(DISP, x, y, s, c)
    return 0


def datetext(t, y, s, c):
    days = t // 86400
    wd = days % 7
    z = days + 719468
    era = z // 146097
    doe = z - era * 146097
    yoe = (doe - doe // 1460 + doe // 36524 - doe // 146096) // 365
    doy = doe - (365 * yoe + yoe // 4 - yoe // 100)
    mp = (5 * doy + 2) // 153
    d = doy - (153 * mp + 2) // 5 + 1
    mo = mp + 3
    if mo > 12:
        mo = mo - 12
    w1 = nth(DAYS, wd)
    w2 = nth(MONS, mo - 1)
    n1 = tlen(w1)
    p = numtext(d, 0)
    n2 = tlen(p)
    n3 = tlen(w2)
    x = (W - (n1 + 1 + n2 + 1 + n3) * 6 * s) // 2
    text(w1, x, y, s, c)
    text(p, x + (n1 + 1) * 6 * s, y, s, c)
    text(w2, x + (n1 + n2 + 2) * 6 * s, y, s, c)
    return 0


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


def battery():
    if readfile("/sys/class/power_supply/battery/capacity") == 0:
        return 82
    v = 0
    i = 0
    while peek8(FBUF + i) >= 48 and peek8(FBUF + i) <= 57:
        v = v * 10 + peek8(FBUF + i) - 48
        i = i + 1
    return v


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
        sys(4, fd, p, tlen(p))
        sys(6, fd, 0, 0)
    return 0


# ---- what is drawn --------------------------------------------------------------------------------------------------

def wallpaper():
    # once, into its own memory: a deep blue gradient and three soft blobs (the mockup's), then copied for each frame
    global FB
    keep = FB
    FB = WALL
    j = 0
    while j < H:
        box(0, j, W, 1, rgb(43 - 29 * j // H, 58 - 39 * j // H, 79 - 53 * j // H))
        j = j + 1
    k = 0
    while k < 6:
        disc(40, 60, 210 - k * 30, 58, 95, 138, 22)
        disc(450, 600, 200 - k * 28, 106, 61, 138, 18)
        disc(150, 420, 150 - k * 22, 42, 122, 90, 14)
        k = k + 1
    FB = keep
    return 0


def ground():
    a = 0
    n = LINE * H
    while a < n:
        poke(FB + a, peek(WALL + a))
        a = a + 4
    return 0


def batteryicon(x, y, pc):
    rbox(x, y, 30, 15, 4, white())
    rbox(x + 2, y + 2, 26, 11, 3, rgb(30, 34, 44))
    c = white()
    if pc < 20:
        c = rgb(255, 69, 58)
    box(x + 3, y + 3, 24 * pc // 100, 9, c)
    box(x + 31, y + 4, 3, 7, white())
    return 0


def statusbar():
    t = now()
    hhmm(t, 26, 16, 2, white())
    pc = battery()
    p = numtext(pc, 0)
    text(p, W - 78 - tlen(p) * 12, 16, 2, white())
    text("%", W - 78, 16, 2, white())
    batteryicon(W - 58, 15, pc)
    j = 0
    while j < 4:                                            # the signal: four bars
        c = white()
        if j == 3:
            c = dim()
        if CELL == 0 or AIR == 1:
            c = dim()
        box(W - 170 + j * 6, 30 - j * 4, 4, 4 + j * 4, c)
        j = j + 1
    rbox(W // 2 - 70, 10, 140, 34, 17, rgb(0, 0, 0))         # the island
    return 0


def lockscreen():
    t = now()
    datetext(t, 120, 2, white())
    hhmm(t, -1, 160, 13, white())
    glass(24, 300, 210, 110, 24, 255, 255, 255, 26)
    text("BATTERY", 44, 318, 2, dim())
    pc = battery()
    p = numtext(pc, 0)
    text(p, 44, 346, 5, white())
    text("%", 44 + tlen(p) * 30 + 6, 360, 3, white())
    rbox(44, 392, 170, 6, 3, rgb(70, 74, 90))
    rbox(44, 392, 170 * pc // 100, 6, 3, white())
    glass(246, 300, 210, 110, 24, 255, 255, 255, 26)
    text("NINUXOS", 266, 318, 2, dim())
    text("MOBILE", 266, 348, 3, white())
    text("M0.1.03", 266, 382, 2, dim())                          # NinuxOS Mobile's own version (VERSION_MOBILE)
    glass(24, 430, 432, 92, 24, 255, 255, 255, 26)
    rbox(42, 450, 52, 52, 14, rgb(10, 132, 255))
    text("N", 58, 462, 4, white())
    text("NINUXOS", 110, 452, 2, dim())
    text("WELCOME - SWIPE UP", 110, 476, 2, white())
    text("NO ANDROID UNDER IT", 110, 498, 2, dim())
    glass(52, 700, 64, 64, 32, 255, 255, 255, 34)
    text("+", 72, 720, 4, white())
    glass(W - 116, 700, 64, 64, 32, 255, 255, 255, 34)
    text("C", W - 96, 720, 4, white())
    text("SWIPE UP TO UNLOCK", -1, 800, 2, dim())
    rbox(W // 2 - 70, 836, 140, 6, 3, white())
    return 0


def icon(i, x, y, sz):
    c1 = peek(APPC + i * 8)
    c2 = peek(APPC + i * 8 + 4)
    gbox(x, y + 4, sz, sz, sz * 22 // 100, 0, 0)               # its shadow
    gbox(x, y, sz, sz, sz * 22 // 100, c1, c2)
    poke8(DISP, peek8(SHORT + i * 2))
    poke8(DISP + 1, peek8(SHORT + i * 2 + 1))
    poke8(DISP + 2, 0)
    s = sz // 19
    text(DISP, x + (sz - 11 * s) // 2, y + (sz - 7 * s) // 2, s, white())
    if i == 1:                                                # a badge: three messages
        rbox(x + sz - 18, y - 6, 26, 26, 13, rgb(255, 59, 48))
        text("3", x + sz - 10, y + 1, 2, white())
    return 0


def homescreen():
    glass(20, 60, W - 40, 40, 20, 255, 255, 255, 30)
    text("SEARCH", -1, 74, 2, dim())
    i = 0
    while i < 12:
        x = 24 + (i % 4) * 112
        y = 124 + (i // 4) * 130
        icon(i + 4, x + 6, y, 76)
        p = nth(NAMES, i + 4)
        n = tlen(p)
        text(p, x + 44 - n * 6, y + 86, 2, white())
        i = i + 1
    box(W // 2 - 14, 532, 8, 8, white())
    box(W // 2 + 6, 532, 8, 8, dim())
    glass(14, 640, W - 28, 120, 34, 255, 255, 255, 40)
    i = 0
    while i < 4:
        icon(i, 34 + i * 112, 662, 76)
        i = i + 1
    rbox(W // 2 - 70, 836, 140, 6, 3, white())
    return 0


def header(t):
    box(0, 0, W, H, rgb(0, 0, 0))
    box(0, 52, W, 64, rgb(20, 20, 24))
    text("<", 16, 74, 3, rgb(10, 132, 255))
    text("HOME", 40, 76, 2, rgb(10, 132, 255))
    text(t, -1, 74, 3, white())
    return 0


def row(n, label, value, c):
    y = 136 + n * 62
    rbox(16, y, W - 32, 56, 12, rgb(28, 28, 30))
    rbox(30, y + 12, 32, 32, 8, c)
    text(label, 76, y + 21, 2, white())
    if value != 0:
        text(value, W - 40 - tlen(value) * 12, y + 21, 2, dim())
    return 0


def toggle(n, on):
    y = 136 + n * 62 + 12
    c = rgb(58, 58, 60)
    if on == 1:
        c = rgb(48, 209, 88)
    rbox(W - 100, y, 64, 32, 16, c)
    k = W - 98
    if on == 1:
        k = W - 66
    rbox(k, y + 2, 28, 28, 14, white())
    return 0


def slider(y, v):
    rbox(40, y, W - 80, 10, 5, rgb(58, 58, 60))
    rbox(40, y, (W - 80) * v // 255, 10, 5, white())
    rbox(40 + (W - 80) * v // 255 - 12, y - 7, 24, 24, 12, white())
    return 0


def settings():
    header("SETTINGS")
    row(0, "AIRPLANE MODE", 0, rgb(255, 149, 0))
    toggle(0, AIR)
    row(1, "WI-FI", 0, rgb(10, 132, 255))
    toggle(1, WIFI)
    row(2, "BLUETOOTH", 0, rgb(10, 132, 255))
    toggle(2, BT)
    row(3, "CELLULAR", 0, rgb(48, 209, 88))
    toggle(3, CELL)
    row(4, "BRIGHTNESS", 0, rgb(99, 99, 102))
    slider(136 + 5 * 62 - 20, LIGHT)
    p = numtext(TZ, 0)
    row(6, "TIME ZONE  -  +", p, rgb(90, 200, 250))
    p = numtext(battery(), 0)
    row(7, "BATTERY %", p, rgb(48, 209, 88))
    row(8, "CALIBRATE TOUCH", ">", rgb(142, 142, 147))
    n = readfile("/proc/version")
    if n > 0:
        poke8(FBUF + 34, 0)
        text(FBUF, 30, 136 + 9 * 62 + 4, 2, dim())
    text("NINUXOS MOBILE M0.1.03 - XPERIA PLAY", -1, 136 + 9 * 62 + 34, 2, dim())
    return 0


def clockapp():
    header("CLOCK")
    t = now()
    hhmm(t, -1, 260, 12, white())
    datetext(t, 400, 2, dim())
    p = numtext(TZ, 0)
    text("UTC +", 170, 470, 2, dim())
    text(p, 236, 470, 2, dim())
    return 0


def calcapp():
    header("CALC")
    rbox(16, 140, W - 32, 110, 16, rgb(28, 28, 30))
    p = numtext(CV, 0)
    text(p, W - 40 - tlen(p) * 30, 168, 5, white())
    i = 0
    while i < 16:
        x = 16 + (i % 4) * 114
        y = 280 + (i // 4) * 114
        c = rgb(51, 51, 51)
        k = peek8(CALK + i)
        if k == 47 or k == 42 or k == 45 or k == 43 or k == 61:
            c = rgb(255, 149, 0)
        if k == 67:
            c = rgb(165, 165, 165)
        rbox(x + 4, y + 4, 106, 106, 53, c)
        letter(k, x + 42, y + 36, 5, white())
        i = i + 1
    return 0


def shapeapp():
    p = nth(NAMES, APP)
    header(p)
    icon(APP, W // 2 - 60, 180, 120)
    text(p, -1, 330, 3, white())
    rbox(16, 400, W - 32, 150, 16, rgb(28, 28, 30))
    text("ITS SHAPE IS HERE", -1, 430, 2, white())
    text("ITS ASMO OBJECT IS", -1, 470, 2, dim())
    text("TO BE ATTACHED NEXT", -1, 500, 2, dim())
    return 0


def control():
    glass(0, 0, W, H, 0, 0, 0, 0, 150)
    k = 0
    while k < 4:
        on = AIR
        c = rgb(255, 149, 0)
        if k == 1:
            on = WIFI
            c = rgb(10, 132, 255)
        if k == 2:
            on = BT
            c = rgb(10, 132, 255)
        if k == 3:
            on = CELL
            c = rgb(48, 209, 88)
        x = 24 + (k % 2) * 112
        y = 80 + (k // 2) * 112
        if on == 1:
            rbox(x, y, 100, 100, 26, c)
        else:
            glass(x, y, 100, 100, 26, 255, 255, 255, 40)
        letter(peek8("AWBC" + k), x + 36, y + 30, 5, white())
        k = k + 1
    glass(248, 80, 208, 212, 26, 255, 255, 255, 40)
    text("BRIGHTNESS", 266, 100, 2, white())
    rbox(266, 140, 172, 130, 20, rgb(60, 60, 64))
    rbox(266, 270 - 130 * LIGHT // 255, 172, 130 * LIGHT // 255, 20, white())
    glass(24, 316, W - 48, 100, 26, 255, 255, 255, 40)
    text("NINUXOS MOBILE", 48, 340, 2, white())
    text("M0.1.03 - THE CARRY ON XPERIA PLAY", 48, 372, 2, dim())
    text("TAP OUTSIDE TO CLOSE", -1, 760, 2, dim())
    return 0


def notes():
    glass(0, 0, W, H, 0, 0, 0, 0, 150)
    text("NOTIFICATIONS", 24, 70, 3, white())
    k = 0
    while k < 3:
        y = 130 + k * 110
        glass(16, y, W - 32, 96, 22, 255, 255, 255, 34)
        ic = 1
        if k == 1:
            ic = 7
        if k == 2:
            ic = 8
        icon(ic, 30, y + 18, 56)
        if k == 0:
            text("MESSAGES", 104, y + 18, 2, dim())
            text("THE FIRST NOTE", 104, y + 46, 2, white())
        if k == 1:
            text("SETTINGS", 104, y + 18, 2, dim())
            text("THE CARRY IS UP", 104, y + 46, 2, white())
        if k == 2:
            text("NINUXOS", 104, y + 18, 2, dim())
            text("APPS WAIT FOR OBJECTS", 104, y + 46, 2, white())
        k = k + 1
    text("TAP TO CLOSE", -1, 760, 2, dim())
    return 0


def calscreen():
    box(0, 0, W, H, rgb(10, 14, 24))
    tx = TX0
    ty = TY0
    if CAL == 1:
        tx = TX1
        ty = TY1
    box(tx - 24, ty - 4, 48, 8, rgb(240, 90, 90))
    box(tx - 4, ty - 24, 8, 48, rgb(240, 90, 90))
    if CN > 0:
        box(tx + 12, ty + 12, 12, 12, rgb(90, 220, 120))
    text("TAP THE CROSS TWICE", -1, H // 2, 3, white())
    return 0


def draw():
    global FB
    FB = M + peek(VI + 20) * LINE + peek(VI + 16) * 4
    if CAL < 2:
        calscreen()
    else:
        if SCR == 0 or SCR == 1 or SCR == 3 or SCR == 4:
            ground()
        if SCR == 0:
            lockscreen()
        if SCR == 1:
            homescreen()                                      # (the overlays lie on the wallpaper alone: no icons under the glass)
        if SCR == 3:
            control()
        if SCR == 4:
            notes()
        if SCR == 2:
            if APP == 7:
                settings()
            elif APP == 9:
                clockapp()
            elif APP == 12:
                calcapp()
            else:
                shapeapp()
        statusbar()
    sys(54, SFD, 17926, VI)
    return 0


# ---- what a touch does ----------------------------------------------------------------------------------------------

def calcpress(k):
    global CV, CACC, COP, CNEW
    if k >= 48 and k <= 57:
        if CNEW == 1:
            CV = 0
            CNEW = 0
        if CV < 10000000 and CV > -10000000:
            CV = CV * 10 + (k - 48)
        return 0
    if k == 67:
        CV = 0
        CACC = 0
        COP = 0
        CNEW = 1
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


def tapat(x, y):
    global SCR, APP, AIR, WIFI, BT, CELL, TZ
    if SCR == 3 or SCR == 4:
        if SCR == 3 and x >= 24 and x < 236 and y >= 80 and y < 292:
            k = (x - 24) // 112 + ((y - 80) // 112) * 2
            if k == 0:
                AIR = 1 - AIR
            if k == 1:
                WIFI = 1 - WIFI
            if k == 2:
                BT = 1 - BT
            if k == 3:
                CELL = 1 - CELL
            return 1
        if SCR == 3 and x >= 266 and x < 438 and y >= 140 and y < 270:
            setlight((270 - y) * 255 // 130)
            return 1
        SCR = 1
        return 1
    if y < 52:
        if SCR != 0:
            if x > W // 2:
                SCR = 3
            else:
                SCR = 4
            return 1
        return 0
    if SCR == 1:
        if y >= 124 and y < 124 + 3 * 130:
            APP = 4 + (x - 24) // 112 + ((y - 124) // 130) * 4
            if APP > 15:
                APP = 15
            SCR = 2
            return 1
        if y >= 640 and y < 760:
            APP = (x - 14) // 112
            if APP > 3:
                APP = 3
            SCR = 2
            return 1
        return 0
    if SCR == 2:
        if y < 116:
            if x < 150:
                SCR = 1
                return 1
            return 0
        if APP == 7:
            n = (y - 136) // 62
            if n == 0:
                AIR = 1 - AIR
            if n == 1:
                WIFI = 1 - WIFI
            if n == 2:
                BT = 1 - BT
            if n == 3:
                CELL = 1 - CELL
            if n == 4:
                setlight((x - 40) * 255 // (W - 80))
            if n == 8:
                recal()
            if n == 6:
                if x < W // 2:
                    TZ = TZ - 1
                else:
                    TZ = TZ + 1
                if TZ < -12:
                    TZ = -12
                if TZ > 14:
                    TZ = 14
            return 1
        if APP == 12:
            if y >= 280 and y < 280 + 4 * 114:
                k = (x - 16) // 114 + ((y - 280) // 114) * 4
                if k >= 0 and k < 16:
                    calcpress(peek8(CALK + k))
                    return 1
        return 0
    return 0


def finger():
    # the finger lifted: a swipe or a tap
    global SCR
    dy = UY - DY
    if SCR == 0:
        if dy < -120 or DY > H - 160:
            SCR = 1
            return 1
        return 0
    if DY > H - 70 and dy < -60:                              # up from the home bar: home
        SCR = 1
        return 1
    return tapat(UX, UY)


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
    # Settings - calibrate touch: the two crosses again (the old calibration is replaced when both are tapped)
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
    global SCR
    if code == 158:
        if SCR == 0:
            sys(1, 0, 0, 0)                                   # Back on the lock screen: to the constructor
        if SCR == 1:
            SCR = 0
        else:
            SCR = 1
        return 1
    if code == 102:
        SCR = 1
        return 1
    if code == 28 and SCR == 0:
        SCR = 1
        return 1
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
    global PRX, PRY, DOWN, DX, DY, UX, UY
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
                    if CAL < 2:
                        if v == 0:
                            caltap()
                            hit = 1
                    else:
                        x = (PRX - CLX) * (TX1 - TX0) // (CRX - CLX) + TX0
                        y = (PRY - CTY) * (TY1 - TY0) // (CBY - CTY) + TY0
                        if v == 1:
                            DOWN = 1
                            DX = x
                            DY = y
                        else:
                            DOWN = 0
                            UX = x
                            UY = y
                            if finger() == 1:
                                hit = 1
                else:
                    if v == 1:
                        if onkey(co) == 1:
                            hit = 1
        j = j + 1
    return hit


def main():
    global FB, LINE, ROFF, RLEN, GOFF, GLEN, BOFF, BLEN, M, W, H, SFD, WALL, LASTMIN
    fontload()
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
        RLEN = peek(VI + 36)
        GOFF = peek(VI + 44)
        GLEN = peek(VI + 48)
        BOFF = peek(VI + 56)
        BLEN = peek(VI + 60)
        LINE = peek(FI + 44)
        M = sys6(192, 0, peek(FI + 20), 3, 1, SFD, 0)
    else:
        M = sys6(192, 0, LINE * H, 3, 1, SFD, 0)              # a PC: the file is the screen
    WALL = sys6(192, 0, LINE * H, 3, 34, -1, 0)                # the wallpaper's own memory (anonymous)
    FB = M
    setlight(200)
    loadcal()
    inputs()
    wallpaper()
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
