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
TB = bytes(128)
QIX = bytes(256)
IMGP = bytes(2048)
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
P_PHONE = 4
P_MSGS = 5
P_MUSIC = 7
P_MSGV = 44
BATP = bytes(96)
BATS = 0
DIRB = bytes(1024)
SLID = -1
DOWNT = 0
LPF = 0
MENU = 0
MENUN = 0
MENUT = 0
MTGT = 0
MENUL = bytes(128)
TOASTB = bytes(64)
TOASTT = 0
DIAL = bytes(32)
MSG = 0
MBOX = 1
MCUR = 0
EDP = 0
EDMAX = 1000
EDK = 1
KSIDE = 1
ALD = 0
TRK = 0
NIDX = 0
NREM = 0
PHASE = 0
PINC = 0
ENV = 0
SNDFD = -1
SNDST = 0
SNDBUF = 0
SNDT = 0
SPLAYED = 0
STOTAL = 1
TUNE = -1
PCMCFG = bytes(32)
SINE = bytes(256)
SH = 0
SNDP = 0
CHILD = 0
SEQ = 0
CSEQ = 0
RINGF = 0
ENRC = 0
ZEROS = 0
KLOG = 0
SR = 22050
SCH = 2
SNDTX = bytes(256)
SNDBUF2 = 0
P_METRO = 45
P_BENCH = 46
EDPEND = 0
EDPP = 0
EDPM = 0
EDPK = 0
CTLFD = -1
SESS = bytes(8)
NUMB = bytes(8)
DLST = bytes(8)
DEVL = 0
SNDDEV = bytes(64)
ROUTEB = bytes(16)
MBPM = 100
MON = 0
MVIB = 0
MBEAT = 0
MSHOWN = -1
MCNT = 0
CLK = 0
CPH = 0
BRES = bytes(64)
BDONE = 0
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
P_SNAKE = 47
P_BLOCKS = 48
P_GALLERY = 49
P_THEMES = 50
P_FILES = 51
THEME = 0
WALL = -1
TH = bytes(640)
PREFB = bytes(24)
RNG = 20261201
GIDX = 0
GKEY = 0
GAX = 0
GAY = 0
GDT = -1
GSW = 0
SNK = bytes(2800)
SOCC = bytes(700)
SCOLS = 0
SROWS = 0
SX0 = 20
SY0 = 148
SGL = -1
BX0 = 20
BY0 = 108
BCS = 30
P_XMB = 52
LAND = 0
XSIDE = 0
XC = 2
XIS = bytes(8)
XMBN = bytes(8)
WPH = 0
SLOPEN = 0
SW0 = 0
SWCUR = 0
SWSEEN = 0
SWLC = -1
SWLV = 0
SWB = bytes(16)
SLM = -130045                                        # the switches that can be the slide: lid 0, 1, keypad 10, past 16
QOSB = bytes(8)
QOSFD = -1
LBUF = 0
MIXP = 0
MXL = bytes(72)
MXI = bytes(272)
MXV = bytes(720)
MXIDS = 0
DROTA = 0
WPF = 0
WVEL = 6
WLAST = 0
WGAP = 150
CARDN = bytes(32)
CARDP = bytes(96)
CPATH = bytes(96)
CARDS = 0
CARDSZ = 0
CARDMAJ = 0
CARDMIN = 0
CARDFS = bytes(64)
CARDTY = bytes(16)
CARDNM = bytes(16)
CARDMB = -1
CBUF2 = 0
LLRES = bytes(8)
CPST = 0
CPSZ = 0
CPTY = 0
CPN = 0
CBOOT = bytes(16)
P_CAL = 17
P_EVSET = 53
EVD = 0
EVI = 0
EVTMP = bytes(64)
EASEB = bytes(32)
ANV = -1
P_SMSNEW = 54
P_TONES = 55
EARB = 0
EARPID = 0
EFD = -1
ESR = 16000
ECH = 1
EBS = 2048
EBUF = 0
ECNT = 0
EHN = 0
ECUR = -1
ERUN = 0
EFL = 0
ENIB = 0
EMODE = 0
EMK = -1
EMKN = 0
EGAP = 0
ELAST = -1
EPRV = 0
EQUIET = 0
EBYE = -1
EBYEN = 0
EIGN = 0
TPREV = 0
ESEQ = 0
EPEND = 0
EPTRY = 0
EPST = 0
EWAIT = 0
EWT = 0
EACKK = 0
EACKS = 0
EACKT = 0
ELSEQ = -1
EHIN = 0
ESRES = 0
ESELFT = 0
EPTXT = bytes(128)
EHN0 = 0
EHOK = 0
ESELF = 0
ERANS = 1
ECFG = bytes(32)
ESESS = bytes(8)
ESIN = bytes(1024)
EINC = bytes(80)
EPH = bytes(80)
EACI = bytes(80)
EACQ = bytes(80)
EBI = bytes(240)
EBQ = bytes(240)
EMSG = bytes(132)
EHEARD = bytes(132)
ETXT = bytes(64)
ENT = bytes(16)
HEXD = "0123456789ABCDEF"
TONTXT = bytes(128)
TONT0 = 0
TONN = 0
FBW = 0
FBSZ = 0
AFD = -1
ABASE = 0
ASIZE = 0
XBG = 0
XBGK = -1
WPB = 0
WPK = -1
TMPW = bytes(8)
CLEAN = 0
FXOK = 0
FXR = bytes(32)
FXN = 0
IMGR = 0
DCHILD = 0
TELB = 0
TCHILD = 0
MDMFD = -1
TMB = bytes(8)
TNB = bytes(8)
TUB = bytes(520)
P_CALL = 56
CALLPV = 0
CALLT5 = 0
TIOB = bytes(64)
TTS = bytes(8)
TRB = 0
TLOGN = 0
SMSTO = bytes(40)
SMSTXT = bytes(200)
SMSPICK = 0
PEOPLE = bytes(100)
SMSWAIT = 0
ANT = 0
ANDIR = 0
TOX = 0
TOY = 0
RINGK = 0
RINGE = 0
SDAYS = "Thu|Fri|Sat|Sun|Mon|Tue|Wed|"
SMONS = "Jan|Feb|Mar|Apr|May|Jun|Jul|Aug|Sep|Oct|Nov|Dec|"
EVSND = "Bells|Lullaby|Beeps|Vibration only|Silent|"
LASTP = -1
TRDIR = 0
OLDB = 0
NEWB = 0
DRAWTO = 0
TRON = 1
PRESSK = -1
RIPT = 0
RIPX = 0
RIPY = 0
PANT = -1
PANX = 0
PANY = 0
SHEAD = 0
SLEN = 0
SDIR = 1
SNDIR = 1
SFOOD = 0
SSCORE = 0
SBEST = 0
SRUN = 0
SOVER = 0
BRD = bytes(200)
PCS = bytes(112)
BPTS = bytes(20)
BKICK = bytes(20)
BP = 0
BR = 0
BX = 0
BY = 0
BNEXT = 0
BSC = 0
BLN = 0
BRUN = 0
BOVER = 0
BBEST = 0
BGT = 0
FPATH = bytes(256)
FP2 = bytes(256)
XOK = 0
XWHY = 0
XBPS = 9
XSPC = 0
XFAT = 0
XHEAP = 0
XCNT = 0
XROOT = 0
XCLB = 512
CFD = -1
FATSEC = -1
FATB = bytes(4096)
XDIR = 0
ENTS = 0
FSTK = bytes(256)
FDEP = 0
FMODE = 0
FCUR = 0
RADB = 0
RCHILD = 0
RLOGN = 0
RCHIP = 0
RSYS = 0
WSOCK = -1
BTFD = -1
HN = 0
HDONE = 0
HEVN = 99
RDIR = 0
RNAMES = bytes(3100)
RP = bytes(256)
FWN = bytes(1100)
FWP = bytes(256)
MODB = 0
FWB = 0
SCANB = 0
IFR = bytes(40)
IWR = bytes(32)
RDONE = bytes(16)
WCMD = bytes(128)
WCMD2 = bytes(32)
WCSCAN = 0
WSTART = 0
WSLOG = 0
BCMP = bytes(512)
HCDP = bytes(256)
WIF = bytes(16)
FWB2 = 0
HB = bytes(4096)
HCMD = bytes(32)
HRAW = 0
FTX = bytes(8200)
FN = 0
FSCR = 0
FVIEW = 0
FLEN = 0
FLINES = 0
FLOADED = 0
THN = "NinuxOS - the system's own|No. 247 - Apricot Yellow, Raw Sienna|No. 284 - Apricot Yellow, Sea Green|No. 298 - Lemon Yellow, Peach Red|No. 256 - Vinaceous Cinnamon, Orange|No. 265 - Apricot Yellow, Olive Yellow|No. 340 - Neutral Gray, Sea Green|No. 325 - Naples Yellow, Yellow Ocher|No. 342 - Cream Yellow, Corinthian Pink|No. 339 - Light Glaucous Blue, Ochraceous Salmon|No. 248 - Grayish Lavender - A, Eosine Pink|No. 189 - Lemon Yellow, Venice Green|"
NTH = 12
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
    if w <= 0 or h <= 0:
        return 0
    a = FB + y * LINE + x * 4
    e = a + w * 4
    while a < e:
        poke(a, c)
        a = a + 4
    a = FB + y * LINE + x * 4
    if h == 1:
        return 0
    if w * h < 2048:
        j = 1
        while j < h:
            cpw(a + j * LINE, a, w)
            j = j + 1
        return 0
    if x == 0 and w == W and LINE == W * 4:
        k = 1                                                # the rows doubled: 1, 2, 4, 8 ... (a dozen calls)
        while k < h:
            n = k
            if k + n > h:
                n = h - k
            fcopy(a + k * LINE, a, n * LINE)
            k = k + n
        return 0
    j = 1
    while j < h:
        fcopy(a + j * LINE, a, w * 4)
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
    if al >= 256:
        c = rgb(r, g, b)
        mid = 0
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
                if k == 0 and mid != 0 and x1 - x0 >= 64:
                    fcopy(a, mid, (x1 - x0) * 4)
                else:
                    e = FB + (y + j) * LINE + x1 * 4
                    while a < e:
                        poke(a, c)
                        a = a + 4
                    if k == 0 and mid == 0:
                        mid = FB + (y + j) * LINE + x0 * 4
            j = j + 1
        return 0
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
    while peek8(s + i) != 0 and peek8(s + i) != 124 and TL < 126:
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
        if gx + bw <= CL or gx >= CR:
            j = bh                                           # outside the clip: skipped whole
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
    if IMGR != 0:
        if peek8(IMGR + i) == 0:
            e = PK + OIMG + i * 16
            qoi(PK + peek(e + 8), peek(e + 12), m)
            poke8(IMGR + i, 1)
        return m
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
    j0 = srow                                                # the picture's rows that land in top .. bottom - 1
    if y < top:
        j0 = srow + top - y
    j1 = h
    if srow + bottom - y < j1:
        j1 = srow + bottom - y
    if j0 < 0:
        j0 = 0
    if j1 <= j0:
        return 0
    rows(FB + (y + j0 - srow) * LINE + x * 4, LINE, m + j0 * w * 4, w * 4, w * 4, j1 - j0)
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
    # the battery's own capacity: the first power supply of the kernel whose type is Battery (the name differs from
    # phone to phone); -1 when there is none
    global BATS
    if BATS == 0:
        BATS = 2
        fd = sys(5, "/sys/class/power_supply", 16384, 0)       # O_DIRECTORY
        if fd >= 0:
            n = sys(217, fd, DIRB, 1000)                     # getdents64
            sys(6, fd, 0, 0)
            o = 0
            while o < n and BATS == 2:
                rl = peek8(DIRB + o + 16) | (peek8(DIRB + o + 17) << 8)
                nm = DIRB + o + 19
                if peek8(nm) != 46:
                    i = 0
                    t = "/sys/class/power_supply/"
                    while peek8(t + i) != 0:
                        poke8(BATP + i, peek8(t + i))
                        i = i + 1
                    k = 0
                    while peek8(nm + k) != 0 and i < 70:
                        poke8(BATP + i, peek8(nm + k))
                        i = i + 1
                        k = k + 1
                    poke8(BATP + i, 0)
                    q = BATP + i
                    pcopy(q, "/type")
                    if readfile(BATP) > 0 and has(FBUF, "batt") == 1:
                        pcopy(q, "/capacity")
                        if readfile(BATP) > 0:
                            BATS = 1
                if rl <= 0:
                    o = n
                o = o + rl
    if BATS != 1:
        return -1
    if readfile(BATP) == 0:
        return -1
    return numat(FBUF)


def pcopy(d, src):
    i = 0
    while peek8(src + i) != 0:
        poke8(d + i, peek8(src + i))
        i = i + 1
    poke8(d + i, 0)
    return 0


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


def tsecs(t):
    tnum(t // 60, 0)
    tput(":")
    tnum(t % 60, 1)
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
        b = battery()
        if b < 0:
            tput("--")
        else:
            tnum(b, 0)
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
        m = peek(ALD + 4 + cell * 4)
        tnum(m // 60, 1)
        tput(":")
        tnum(m % 60, 1)
    elif v == 18:
        tput(DIAL)
    elif v == 19:
        if TUNE < 0 and peek8(VARS + 12) == 0 and SPLAYED == 0:
            tput("PyNamp")
        else:
            tput(nth(TNAMES, TRK))
    elif v == 20:
        if TUNE < 0 and peek8(VARS + 12) == 0 and SPLAYED == 0:
            tput("Nothing playing")
        else:
            tput(nth(TBY, TRK))
    elif v == 21:
        tsecs(SPLAYED // 22050)
        tput(" / ")
        tsecs(STOTAL // 22050)
    elif v == 22:
        if KSIDE == 1:
            tput("Left")
        else:
            tput("Right")
    elif v == 23:
        tput("The speaker: ")
        if SNDST == 0:
            tput("not tried yet (press play)")
        if SNDST == 1:
            tput("no device msm_pcm_out")
        if SNDST == 2:
            tput("its settings were refused")
        if SNDST == 3:
            tput("it would not start ")
        if SNDST == 3:
            tput("- see Settings, General, The phone's senses")
        if SNDST == 4:
            tput("to ")
            tput(SH + 64)
            tput(" at ")
            tnum(peek(SH + 44), 0)
            tput(" Hz, ")
            tnum(peek(SH + 48), 0)
            tput(" taken")
            if peek(SH + 52) != 0 and msnow() - peek(SH + 52) > 1000:
                tput(", waits ")
                tnum((msnow() - peek(SH + 52)) // 1000, 0)
                tput(" s")
        if SNDST == 8:
            tput("open, but not routed to ")
            tput(SNDDEV)
        if SNDST == 9:
            tput("open, no speaker: ")
            tput(SNDDEV)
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
        b = battery()
        if b < 0:
            return 0
        return b
    if v == 25:
        return SPLAYED * 100 // STOTAL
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

def drawpage():
    global FB, LINE, CASTSL
    real = M + peek(VI + 20) * LINE + peek(VI + 16) * 4
    if DRAWTO != 0:
        real = DRAWTO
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
    if ROT != 0:
        editor()                                             # writing: the keyboard, whatever page it was opened on
        sys(54, SFD, 17926, VI)
        return 0
    if PAGE >= 40 and landpage() == 1:
        landdraw(real)
        sys(54, SFD, 17926, VI)
        return 0
    if PAGE >= 40:
        keep = LINE
        if ZM > 256:
            FB = COMP                                        # zoomed: made here, then magnified
            LINE = W * 4
        if PAGE == P_EVSET:
            evset()
        if PAGE == P_SMSNEW:
            smsnew()
        if PAGE == P_TONES:
            tones()
        if PAGE == P_DIAG:
            diag()
        if PAGE == P_TORCH:
            torch()
        if PAGE == P_ALSET:
            alset()
        if PAGE == P_RING:
            ringpage()
        if PAGE == P_CALL:
            callpage()
        if PAGE == P_MSGV:
            msgview()
        if PAGE == P_METRO:
            metro()
        if PAGE == P_BENCH:
            bench()
        if PAGE == P_SNAKE:
            snake()
        if PAGE == P_BLOCKS:
            blocks()
        if PAGE == P_GALLERY:
            gallery()
        if PAGE == P_THEMES:
            themes()
        if PAGE == P_FILES:
            files()
        if TOASTT > 0:
            tclear()
            tput(TOASTB)
            tw = twidth(0) + 40
            glass(W // 2 - tw // 2, H - 230, tw, 50, 25, 0x2C2C2E, 245, 0)
            tdraw(0, W // 2, H - 198, 1, 0xFFFFFF, 256, 0)
        if ZM > 256:
            LINE = keep
            FB = real
            zoomblit()
        elif DRAWTO == 0:
            fxsnap()
            fxdraw(0)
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
    if PAGE == 0 and (TOX != 0 or TOY != 0):
        lockblit(pagedata(0))
    elif top > 0:
        blit(pagedata(0), 0, 0, 0, 0, top)                  # the header, fixed
        if SCROLL < 0:                                       # pulled past its top: the gap, then the page lower
            m = image(pagedata(0))
            box(0, top, W, 0 - SCROLL, peek(m + top * W * 4 + 8))
            blit(pagedata(0), 0, top - SCROLL, top, top, H)
        else:
            blit(pagedata(0), 0, top, top + SCROLL, top, H)     # the part under it, scrolled
            hm = hmaxof()
            if SCROLL > hm:                                  # past its end: the gap in its last row's colour
                m = image(pagedata(0))
                e = PK + OIMG + pagedata(0) * 16
                box(0, H - (SCROLL - hm), W, SCROLL - hm, peek(m + (peek(e + 4) - 1) * W * 4 + 8))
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
            nf = slot(i, 9)
            if ANT > 0 and slot(i, 6) == ANV and nf > 0 and 4 - ANT < nf:
                f = 4 - ANT                                  # the switch on its way (the mockup's own CSS frames)
                if ANDIR == 0:
                    f = nf - 1 - f
                blit(slot(i, 8) + f, x, y, 0, top, H)
            elif peek8(VARS + slot(i, 6)) == 1:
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
    if PAGE == P_MSGS:
        msglist(top)
    if PAGE == P_CLOCK:
        alarmlist()
    if PAGE == P_CAL:
        caldots(top)
        evlist(top)
    if PAGE == 20:
        radlist(3)
    if PAGE == 21:
        radlist(4)
    if PAGE == P_NOTES:
        noteslist(top)
    if PAGE == P_NOTE:
        noteview(top)
    if CASTSL >= 0:
        castdraw()
    if MENU == 1:
        menudraw()
    if TOASTT > 0:
        tclear()
        tput(TOASTB)
        tw = twidth(0) + 40
        glass(W // 2 - tw // 2, H - 170, tw, 50, 25, 0x2C2C2E, 245, 0)
        tdraw(0, W // 2, H - 138, 1, 0xFFFFFF, 256, 0)
    if SHOWT > 0 and peek8(VARS + 10) == 1:
        glass(TPX - 16, TPY - 16, 32, 32, 16, 0xFFFFFF, 90, 0)
        glass(TPX - 5, TPY - 5, 10, 10, 5, 0x0A84FF, 256, 0)
    if ZM > 256:
        LINE = keep
        FB = real
        zoomblit()
    elif DRAWTO == 0:
        fxsnap()
        fxdraw(top)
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
    # an alarm: its name (written sideways), its time (an hour or ten minutes either way), its tune; saved / deleted
    box(0, 0, W, H, 0)
    tclear()
    tput("< Clock")
    tdraw(0, 20, 50, 0, 0x0A84FF, 256, 0)
    glass(20, 90, 440, 64, 16, 0x1C1C1E, 256, 0)
    tclear()
    tput("Name  ")
    tdraw(2, 40, 129, 0, 0x8E8E93, 256, 0)
    tclear()
    tput(ALD + 64 + ALIDX * 32)
    tdraw(1, 110, 130, 0, 0xFFFFFF, 256, 0)
    tclear()
    tput("write >")
    tdraw(2, 440, 129, 2, 0x0A84FF, 256, 0)
    value(16, ALIDX)
    tdraw(3, W // 2, 260, 1, 0xFFFFFF, 256, 0)
    button(30, 300, 190, 60, "- 1 hour", 0x2C2C2E, 0xFFFFFF)
    button(260, 300, 190, 60, "+ 1 hour", 0x2C2C2E, 0xFFFFFF)
    button(30, 375, 190, 60, "- 10 min", 0x2C2C2E, 0xFFFFFF)
    button(260, 375, 190, 60, "+ 10 min", 0x2C2C2E, 0xFFFFFF)
    glass(20, 460, 440, 64, 16, 0x1C1C1E, 256, 0)
    tclear()
    tput("Tune  ")
    tdraw(2, 40, 499, 0, 0x8E8E93, 256, 0)
    tclear()
    tput(nth(TUNES, peek8(ALD + 44 + ALIDX)))
    tdraw(1, 110, 500, 0, 0xFFFFFF, 256, 0)
    tclear()
    tput("change >")
    tdraw(2, 440, 499, 2, 0x0A84FF, 256, 0)
    button(30, 570, 420, 62, "Save the alarm", 0x0A84FF, 0xFFFFFF)
    button(30, 650, 420, 62, "Delete the alarm", 0x3A1C1C, 0xFF453A)
    return 0


TUNES = "Bells|Lullaby|Beeps|Vibration only|"


def alarmlist():
    # the alarms under Clock's "+ Add": their time, name, a switch each
    k = anchor(1)
    if k < 0:
        return 0
    x = slot(k, 2)
    y = slot(k, 3)
    n = peek(ALD)
    if n == 0:
        tclear()
        tput("No alarms - + Add makes one")
        tdraw(2, W // 2, y + 40, 1, 0x8E8E93, 256, 0)
    i = 0
    while i < n:
        ry = y + i * 92
        on = peek8(ALD + 36 + i)
        glass(x, ry, 430, 82, 17, 0x1C1C1E, 256, 0)
        value(16, i)
        col = 0x8E8E93
        if on == 1:
            col = 0xFFFFFF
        tdraw(4, x + 20, ry + 46, 0, col, 256, 0)
        tclear()
        tput(ALD + 64 + i * 32)
        tput(" - ")
        tput(nth(TUNES, peek8(ALD + 44 + i)))
        tdraw(2, x + 20, ry + 70, 0, 0x8E8E93, 256, 0)
        c = 0x39393D
        kx = x + 340
        if on == 1:
            c = 0x30D158
            kx = x + 365
        glass(x + 338, ry + 22, 64, 38, 19, c, 256, 0)
        glass(kx, ry + 25, 32, 32, 16, 0xFFFFFF, 256, 0)
        i = i + 1
    return 0


def anchor(tag):
    first = pagedata(3)
    i = first
    while i < first + pagedata(4):
        if slot(i, 0) == 7 and slot(i, 6) == tag:
            return i
        i = i + 1
    return -1


def alsave():
    fd = sys(5, "/alarms.dat", 577, 420)
    if fd >= 0:
        sys(4, fd, ALD, 512)
        sys(6, fd, 0, 0)
    return 0


def alload():
    fd = sys(5, "/alarms.dat", 0, 0)
    if fd >= 0:
        sys(3, fd, ALD, 512)
        sys(6, fd, 0, 0)
        return 0
    poke(ALD, 2)                                             # the first time: two alarms, as the mockup had
    poke(ALD + 4, 390)
    poke(ALD + 8, 540)
    poke8(ALD + 36, 1)
    pcopy(ALD + 64, "Morning")
    pcopy(ALD + 96, "Coffee")
    return 0


def aladd():
    global ALIDX
    n = peek(ALD)
    if n >= 8:
        toast("Eight alarms are the most for now")
        return 1
    poke(ALD + 4 + n * 4, 420)
    poke8(ALD + 36 + n, 1)
    poke8(ALD + 44 + n, 0)
    pcopy(ALD + 64 + n * 32, "Alarm")
    poke(ALD, n + 1)
    ALIDX = n
    alsave()
    return goto(P_ALSET)


def aldel(i):
    n = peek(ALD)
    while i < n - 1:
        poke(ALD + 4 + i * 4, peek(ALD + 8 + i * 4))
        poke8(ALD + 36 + i, peek8(ALD + 37 + i))
        poke8(ALD + 44 + i, peek8(ALD + 45 + i))
        pcopy(ALD + 64 + i * 32, ALD + 96 + i * 32)
        i = i + 1
    poke(ALD, n - 1)
    alsave()
    cast("Alarm deleted")
    return 1


def ringpage():
    box(0, 0, W, H, rgb(255, 149, 0))
    tclear()
    if RINGK == 1:
        box(0, 0, W, H, rgb(255, 59, 48))
        tput("Event")
        tdraw(1, W // 2, 220, 1, 0xFFFFFF, 256, 0)
        tclear()
        evtime(peek(evat(RINGE) + 4))
        tdraw(3, W // 2, 360, 1, 0xFFFFFF, 256, 0)
        tclear()
        tput(evat(RINGE) + 16)
        tdraw(1, W // 2, 420, 1, 0xFFFFFF, 256, 0)
        tclear()
        tput("Tap anywhere to stop")
        tdraw(0, W // 2, 600, 1, 0xFFFFFF, 256, 0)
        return 0
    tput("Alarm")
    tdraw(1, W // 2, 220, 1, 0xFFFFFF, 256, 0)
    value(16, RINGT)
    tdraw(3, W // 2, 360, 1, 0xFFFFFF, 256, 0)
    tclear()
    tput(ALD + 64 + RINGT * 32)
    tdraw(1, W // 2, 420, 1, 0xFFFFFF, 256, 0)
    tclear()
    tput("Tap anywhere to stop")
    tdraw(0, W // 2, 600, 1, 0xFFFFFF, 256, 0)
    return 0


def ringstop():
    vibrate(0)
    stopsound()
    return goto(BACKTO)


def codetap(x, y):
    # a tap on a page the program draws itself
    global ALM
    if PAGE == P_DIAG:
        if y < 120:
            return goto(BACKTO)
        return 1
    if PAGE == P_MSGV:
        if y < 120:
            return goto(P_MSGS)
        return 0
    if PAGE == P_METRO:
        return metrotap(x, y)
    if PAGE == P_SNAKE:
        return snaketap(x, y)
    if PAGE == P_BLOCKS:
        return blockstap(x, y)
    if PAGE == P_GALLERY:
        return gallerytap(x, y)
    if PAGE == P_THEMES:
        return themetap(x, y)
    if PAGE == P_FILES:
        return filestap(x, y)
    if PAGE == P_BENCH:
        if y < 100:
            return goto(P_HOME2)
        if y >= 560 and y < 624:
            return benchrun()
        return 0
    if PAGE == P_TORCH or PAGE == P_RING:
        if PAGE == P_RING:
            return ringstop()
        return goto(BACKTO)
    if PAGE == P_EVSET:
        return evtap(x, y)
    if PAGE == P_SMSNEW:
        return smstap(x, y)
    if PAGE == P_TONES:
        return tonestap(x, y)
    if PAGE == P_CALL:
        return calltap(x, y)
    if PAGE == P_ALSET:
        m = peek(ALD + 4 + ALIDX * 4)
        if y < 80:
            alsave()
            return goto(P_CLOCK)
        if y >= 90 and y < 154:
            return startedit(ALD + 64 + ALIDX * 32, 28, 2)
        if y >= 300 and y < 360:
            if x < 240:
                m = m - 60
            else:
                m = m + 60
        if y >= 375 and y < 435:
            if x < 240:
                m = m - 10
            else:
                m = m + 10
        if y >= 460 and y < 524:
            poke8(ALD + 44 + ALIDX, (peek8(ALD + 44 + ALIDX) + 1) % 4)
            return 1
        if y >= 570 and y < 632:
            poke8(ALD + 36 + ALIDX, 1)
            alsave()
            cast("Alarm set")
            return goto(P_CLOCK)
        if y >= 650 and y < 712:
            aldel(ALIDX)
            return goto(P_CLOCK)
        m = (m + 1440) % 1440
        poke(ALD + 4 + ALIDX * 4, m)
        return 1
    return 0


def alarms():
    # at every new minute: an alarm on, its time now - it rings (the phone woken), its tune played
    global RINGT, RUNG, RINGK
    t = now()
    m = (t // 60) % 1440
    if m == RUNG:
        return 0
    if evring(m) == 1:
        return 1
    k = 0
    while k < peek(ALD):
        if peek8(ALD + 36 + k) == 1 and peek(ALD + 4 + k * 4) == m:
            RINGK = 0
            RUNG = m
            RINGT = k
            if SLEEP == 1:
                wake()
            goto(P_RING)
            tn = peek8(ALD + 44 + k)
            if tn == 0:
                tune(3)
            if tn == 1:
                tune(0)
            if tn == 2:
                tune(4)
            return 1
        k = k + 1
    RUNG = m
    return 0


def metro():
    pagebg()
    header("Metronome", "< Home")
    tclear()
    tnum(MBPM, 0)
    tdraw(3, W // 2, 210, 1, 0xFFFFFF, 256, 0)
    tclear()
    tput("beats a minute")
    tdraw(2, W // 2, 245, 1, 0x8E8E93, 256, 0)
    button(20, 280, 100, 56, "- 10", 0x2C2C2E, 0xFFFFFF)
    button(130, 280, 100, 56, "- 1", 0x2C2C2E, 0xFFFFFF)
    button(250, 280, 100, 56, "+ 1", 0x2C2C2E, 0xFFFFFF)
    button(360, 280, 100, 56, "+ 10", 0x2C2C2E, 0xFFFFFF)
    k = 0
    while k < 4:
        c = 0x2C2C2E
        if MON == 1 and k == MBEAT:
            c = 0xFF9500
            if k == 0:
                c = 0xFF375F
        glass(60 + k * 100, 380, 60, 60, 30, c, 256, 0)
        k = k + 1
    if MON == 1:
        button(30, 480, 420, 64, "Stop", 0x3A1C1C, 0xFF453A)
    else:
        button(30, 480, 420, 64, "Start", 0x0A3D1A, 0x30D158)
    if MVIB == 1:
        button(30, 560, 420, 56, "Vibrate on the beat: on", 0x2C2C2E, 0xFFFFFF)
    else:
        button(30, 560, 420, 56, "Vibrate on the beat: off", 0x2C2C2E, 0x8E8E93)
    value(23, 0)
    tdraw(2, W // 2, 660, 1, 0x8E8E93, 256, 0)
    return 0


def metrotap(x, y):
    global MBPM, MON, MVIB, MCNT, MBEAT, SNDT
    if y < 100:
        MON = 0
        return goto(P_HOME2)
    if y >= 280 and y < 336:
        if x < 120:
            MBPM = MBPM - 10
        elif x < 240:
            MBPM = MBPM - 1
        elif x < 360:
            MBPM = MBPM + 1
        else:
            MBPM = MBPM + 10
        if MBPM < 30:
            MBPM = 30
        if MBPM > 240:
            MBPM = 240
        return 1
    if y >= 480 and y < 544:
        MON = 1 - MON
        if MON == 1:
            MCNT = 0
            MBEAT = 3
            SNDT = msnow()
            soundstart()
        return 1
    if y >= 560 and y < 616:
        MVIB = 1 - MVIB
        return 1
    return 0


def bench():
    pagebg()
    header("Bench", "< Home")
    tclear()
    tput("What this phone does in a second")
    tdraw(2, W // 2, 110, 1, 0x8E8E93, 256, 0)
    y = 170
    k = 0
    while k < 4:
        glass(20, y + k * 90, 440, 76, 16, 0x1C1C1E, 256, 0)
        tclear()
        tput(nth("The processor|The memory|The screen|The card (SD)|", k))
        tdraw(1, 40, y + k * 90 + 32, 0, 0xFFFFFF, 256, 0)
        tclear()
        if BDONE == 0:
            tput("-")
        elif k == 3:
            if CARDMB < 0:
                cardtext()
            else:
                tnum(CARDMB, 0)
                tput(" MB read a second (16 MB from its start)")
        else:
            tnum(peek(BRES + k * 4), 0)
            tput(nth(" million additions| MB copied| whole screens drawn|", k))
        tdraw(2, 40, y + k * 90 + 58, 0, 0x8E8E93, 256, 0)
        k = k + 1
    button(30, 560, 420, 64, "Run the bench", 0x0A84FF, 0xFFFFFF)
    return 0


def benchrun():
    # each measure: as many rounds as fit in a quarter of a second, then made into a second
    global BDONE
    box(30, 560, 420, 64, 0)
    button(30, 560, 420, 64, "Running ...", 0x2C2C2E, 0xFFFFFF)
    sys(54, SFD, 17926, VI)
    t0 = msnow()
    n = 0
    a = 1
    while msnow() - t0 < 250:
        i = 0
        while i < 100000:
            a = a + i
            i = i + 1
        n = n + 1
    poke(BRES, n * 100000 * 4 // 1000000 + (a & 0))
    m = sys6(192, 0, 4194304, 3, 34, -1, 0)
    t0 = msnow()
    n = 0
    while msnow() - t0 < 250:
        s = m
        d = m + 2097152
        e = d
        while s < e:
            poke(d, peek(s))
            s = s + 4
            d = d + 4
        n = n + 1
    poke(BRES + 4, n * 2 * 4)
    t0 = msnow()
    n = 0
    while msnow() - t0 < 250:
        box(0, 0, W, H, rgb(n & 255, 40, 80))
        n = n + 1
    poke(BRES + 8, n * 4)
    cardspeed()
    BDONE = 1
    return 1


def klog(y):
    # the kernel's log (syslog: read all), the last lines about the sound - what the driver says when it refuses
    global KLOG, TXT
    if KLOG == 0:
        KLOG = sys6(192, 0, 131072, 3, 34, -1, 0)
    n = sys(103, 3, KLOG, 131000)
    if n <= 0:
        tclear()
        tput("The kernel's log: not readable (")
        tnum(n, 0)
        tput(")")
        tdraw(2, 20, y, 0, 0xFF9F0A, 256, 0)
        return y + 24
    poke8(KLOG + n, 0)
    found = 0
    i = n - 1
    while i > 0 and found < 5:
        if peek8(KLOG + i) == 10:
            poke8(KLOG + i, 0)
            ln = KLOG + i + 1
            if snd(ln) == 1:
                poke(KPTR + found * 4, ln)
                found = found + 1
        i = i - 1
    tclear()
    tput("The kernel's words about the sound (newest first):")
    tdraw(2, 20, y, 0, 0xFFFFFF, 256, 0)
    y = y + 24
    k = 0
    while k < found:
        ln = peek(KPTR + k * 4)
        j = 0
        while peek8(ln + j) != 0 and peek8(ln + j) != 93 and j < 24:
            j = j + 1
        if peek8(ln + j) == 93:
            ln = ln + j + 1
        TXT = ln
        tdraw(2, 20, y, 0, 0xFF9F0A, 256, 0)
        TXT = TB
        y = y + 22
        k = k + 1
    return y


KPTR = bytes(64)


def snd(p):
    if has(p, "audio") == 1 or has(p, "adsp") == 1 or has(p, "audpp") == 1 or has(p, "snddev") == 1:
        return 1
    if has(p, "pcm") == 1 or has(p, "codec") == 1 or has(p, "acdb") == 1 or has(p, "afe") == 1:
        return 1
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
    tput("The phone's senses - M0.9.55")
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
    tput("Battery: ")
    b = battery()
    if b < 0:
        tput("no battery found in /sys/class/power_supply")
    else:
        tnum(b, 0)
        tput("% from ")
        tput(BATP + 24)
    y = dline(y, 2, 0xE5E5EA)
    value(23, 0)
    y = dline(y, 2, 0xE5E5EA)
    if SNDP != 0 and peek8(SNDP) != 0:
        n = wrap(SNDP, 2, 440, 20, y, 22, 0, 7, 0xFFD60A, 0)
        if n > 7:
            n = 7
        y = y + n * 22 + 4
        if MIXP != 0 and peek8(MIXP) != 0:
            n = wrap(MIXP, 2, 440, 20, y, 22, 0, 8, 0x64D2FF, 0)
            if n > 8:
                n = 8
            y = y + n * 22 + 4
        y = klog(y + 4) + 6
    teltext(0)
    y = dline(y + 4, 2, 0xE5E5EA)
    if peek(TELB) == 2:
        teltext(1)
        y = dline(y - 4, 2, 0xE5E5EA)
    if peek8(TELB + 512) != 0:
        k = nlen(TELB + 512)
        k = k - 300
        if k < 0 or peek(TELB) == 3:
            k = 0                                            # none answered: from the start (the RPC list, each try)
        mx = 5
        if peek(TELB) == 3:
            mx = 10
        n = wrap(TELB + 512 + k, 2, 440, 20, y, 22, 0, mx, 0x64D2FF, 0)
        if n > mx:
            n = mx
        y = y + n * 22 + 2
    tclear()
    tput("Radios: ")
    if peek8(RADB + 64) != 0:
        tput(RADB + 64)
    else:
        tput("the chip not named yet (Wi-Fi on makes it show)")
    y = dline(y + 4, 2, 0xE5E5EA)
    if peek8(RADB + 1024) != 0:
        k = nlen(RADB + 1024) - 700
        if k < 0:
            k = 0
        n = wrap(RADB + 1024 + k, 2, 440, 20, y, 22, 0, 12, 0x64D2FF, 0)
        if n > 12:
            n = 12
        y = y + n * 22 + 2
    cardtext()
    y = dline(y + 4, 2, 0xE5E5EA)
    cardtext2()
    y = dline(y - 4, 2, 0xE5E5EA)
    if CARDS == 6:
        cardtext3(0)
        y = dline(y - 4, 2, 0xE5E5EA)
        cardtext3(1)
        y = dline(y - 4, 2, 0xE5E5EA)
    tclear()
    if SWSEEN == 0:
        tput("The slide: no switch yet (the D-pad opens the menu)")
    else:
        tput("The slide: switch ")
        tnum(SWLC, 0)
        tput(" = ")
        tnum(SWLV, 0)
        if SLOPEN == 1:
            tput(" - open")
        else:
            tput(" - closed")
    y = dline(y + 4, 2, 0xE5E5EA)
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
    global PAGE, SCROLL, BACKTO, EDPEND, SRUN, BRUN, FLOADED, LAND, TRDIR, ZM, ZG, PRESSK, FMODE
    EDPEND = 0
    PRESSK = -1
    if p != PAGE:
        ZM = 256
        ZG = 0
        TRDIR = 1                                            # deeper: from the right
        if p == pagedata(2) or p == BACKTO or (p == 1 and PAGE >= 4 and PAGE != P_HOME2) or (p == 1 and PAGE == P_HOME2):
            TRDIR = -1                                       # back: from the left
        if p == 2 or p == 3:
            TRDIR = 2                                        # the curtains: from above
        if (PAGE == 2 or PAGE == 3) and p < 4:
            TRDIR = 3
        if PAGE == 0 and p == 1:
            TRDIR = 3                                        # unlocked: up from below
        if p == 0:
            TRDIR = 2
    if p == P_XMB:
        LAND = 1                                             # the game menu: sideways, with what it opens
    elif p != P_SNAKE and p != P_BLOCKS and p != P_DIAG:
        LAND = 0
    if p != PAGE and SRUN == 1:
        SRUN = 2                                             # a game left is paused, not lost
    if p != PAGE and BRUN == 1:
        BRUN = 2
    if p == P_FILES and FLOADED == 0:
        FLOADED = 1
        FMODE = 0
        xinit()
    if p >= 40 and PAGE < 40:
        BACKTO = PAGE
    if p == P_TORCH:
        blight(255)
    if PAGE == P_TORCH and p != P_TORCH:
        blight(LIGHT)
    PAGE = p
    SCROLL = 0
    return 1


def slide(arg, x, sx, sw):
    global VOL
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


def findhit(x, y):
    # the hit slot under x, y of the page (scrolled as it is); -1 none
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
            ty = yy
            if top > 0 and sy < top:
                ty = y
            if x >= sx and x < sx + slot(i, 4) and ty >= sy and ty < sy + slot(i, 5):
                return i
        i = i + 1
    return -1


def toast(msg):
    global TOASTT
    pcopy(TOASTB, msg)
    TOASTT = 70
    return 1


def vibrate(ms):
    fd = sys(5, "/sys/class/timed_output/vibrator/enable", 1, 0)
    if fd >= 0:
        p = numtext(ms, 0)
        sys(4, fd, p, nlen(p))
        sys(6, fd, 0, 0)
    return 0


def act(a, arg, x, sx, sw):
    global ANV, ANT, ANDIR, VOL, AUTOD, SWRUN, SWACC, SWST, ALIDX, KSIDE, NCUR, PAGE, MBOX
    if a == 1:
        return goto(arg)
    if a == 2:
        return goto(pagedata(2))
    if a == 3:
        poke8(VARS + arg, 1 - peek8(VARS + arg))
        ANV = arg                                            # the switch flips: its frames shown in turn
        ANT = 4
        ANDIR = peek8(VARS + arg)
        if arg == 0 and peek8(VARS) == 1:                    # airplane: the radios off
            poke8(VARS + 1, 0)
            poke8(VARS + 2, 0)
            poke8(VARS + 3, 0)
        if arg >= 1 and arg <= 3 and peek8(VARS + arg) == 1:
            poke8(VARS, 0)                                   # a radio on: airplane mode off
        return 1
    if a == 4:
        return slide(arg, x, sx, sw)
    if a == 9999:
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
        leave()                                              # to the constructor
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
    if a == 14:
        n = nlen(DIAL)
        if n < 20:
            poke8(DIAL + n, arg)
            poke8(DIAL + n + 1, 0)
        return 1
    if a == 15:
        n = nlen(DIAL)
        if n > 0:
            poke8(DIAL + n - 1, 0)
        return 1
    if a == 16:
        if nlen(DIAL) > 0:
            return calldial(DIAL)
        return 1
    if a == 17:
        return playpause()
    if a == 18:
        return track(TRK + 1)
    if a == 19:
        return track(TRK - 1)
    if a == 20:
        track(arg)
        if peek8(VARS + 12) == 0:
            playpause()
        return 1
    if a == 21:
        KSIDE = 3 - KSIDE
        return 1
    if a == 22:
        n = newnote()
        if n < 0:
            return 1
        NCUR = n
        PAGE = P_NOTE
        return startedit(NOTES + n * 1024, 1000, 1)
    if a == 23:
        return startedit(NOTES + NCUR * 1024, 1000, 1)
    if a == 24:
        MBOX = 3 - MBOX
        return 1
    if a == 25:
        return aladd()
    if a == 26:
        return evadd(-1)
    if a == 27:
        return goto(P_SMSNEW)
    return 0


def tapat(x, y):
    global NCUR, MCUR, ALIDX, EVI
    if ZM > 256:
        x = pgx(x)
        y = pgy(y)
    top = pagedata(1)
    if PAGE == P_MSGS and y >= top:
        r = (y - top - 20) // 99
        m = msgat(r)
        if m >= 0:
            MCUR = m
            return goto(P_MSGV)
        return 0
    if PAGE == P_CAL:
        k = anchor(2)
        if k >= 0:
            ky = slot(k, 3)
            if top > 0 and ky >= top:
                ky = ky - SCROLL
            if y >= ky and y < ky + 5 * 84:
                r = (y - ky) // 84
                if r < peek(EVD):
                    EVI = r
                    return goto(P_EVSET)
        if caltapday(x, y, top) == 1:
            return 1
    if PAGE == P_CLOCK:
        k = anchor(1)
        if k >= 0 and y >= slot(k, 3) and y < slot(k, 3) + slot(k, 5):
            r = (y - slot(k, 3)) // 92
            if r < peek(ALD):
                if x > 360:
                    poke8(ALD + 36 + r, 1 - peek8(ALD + 36 + r))
                    alsave()
                    return 1
                ALIDX = r
                return goto(P_ALSET)
            return 0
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
    global CX, CY
    dy = UY - DY
    dx = UX - DX
    if ROT != 0:
        return edtap(UX, UY)
    if ZM > 256 and (iabs(dx) > 36 or iabs(dy) > 36):
        return 0
    if ZM > 256 and PAGE >= 40:
        return codetap(pgx(UX), pgy(UY))
    if landpage() == 1:
        if PAGE == P_XMB:
            return xmbfinger(dx, dy)
        if GSW == 1 and GDT == DOWNT:
            return 1
        if iabs(dx) > 40 or iabs(dy) > 40:
            CX = UX
            CY = UY
            return gamemove()
        return codetap(UX, UY)
    if PAGE >= 40:
        if DY > H - 60 and dy < -60:                          # up from the bottom: home, from any page
            stopsound()
            vibrate(0)
            return goto(1)
        if PAGE == P_SNAKE or PAGE == P_BLOCKS:
            if GSW == 1 and GDT == DOWNT:
                return 1                                     # the finger steered as it moved: no tap
            if iabs(dx) > 40 or iabs(dy) > 40:
                CX = UX
                CY = UY
                return gamemove()
        if PAGE == P_GALLERY and iabs(dx) > 80 and iabs(dy) < 80:
            if dx < 0:
                return gallerytap(W - 10, H - 130)
            return gallerytap(10, H - 130)
        if PAGE == P_FILES and iabs(dy) > 60 and iabs(dx) < 80:
            if dy < 0:
                return filescroll(1)
            return filescroll(-1)
        return codetap(UX, UY)
    if DY > H - 60 and dy < -60 and PAGE != 0:              # up from the home bar - before any scroll
        if PAGE == 1 or PAGE == P_HOME2:
            return goto(0)
        return goto(1)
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
    if PAGE == P_MSGS and dx < -80 and iabs(dy) < 60 and DY >= pagedata(1):
        m = msgat((DY - pagedata(1) - 20) // 99)             # a message swiped away: to the archive (and back)
        if m >= 0:
            if peek8(MSG + m * 256) == 1:
                poke8(MSG + m * 256, 2)
                cast("Message archived")
            else:
                poke8(MSG + m * 256, 1)
                cast("Message back in the inbox")
            msgsave()
        return 1
    if iabs(dx) > 36 or iabs(dy) > 36:
        return 0                                             # a slide that is no gesture is not a tap
    return tapat(UX, UY)


def moved():
    # the finger moves while down: a page taller than the screen scrolls under its header
    global DRAG, SCROLL
    if PAGE == P_SNAKE or PAGE == P_BLOCKS:
        return gamemove()
    if ZM > 256 and ZG == 0:
        return zpan()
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
    if DY > H - 60:
        return 0                                             # from the home bar: a gesture, not a scroll
    if DRAG == 0 and (d > 14 or d < -14):
        DRAG = 1
    if DRAG == 0:
        return 0
    s = S0 - d
    if s < 0:
        s = s // 2                                           # past the top: it follows half as far
        if s < -110:
            s = -110
    if s > hmax:
        s = hmax + (s - hmax) // 2
        if s > hmax + 110:
            s = hmax + 110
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


def slidesw(co):
    # M0.9.55: 1 if the switch co can be the slide (SW_LID 0, 1, SW_KEYPAD_SLIDE 10, an unknown past 16); the
    # headphones (2, 4, 6, 7), the dock and the cable (5), video out (8) and the others are not
    if co == 0 or co == 1 or co == 10 or co > 16:
        return 1
    return 0


def awake():
    # M0.9.55: off the cable the PLAY froze in play mode, on the cable it ran - USB keeps the processor out of its deep
    # idle sleep (power collapse), and in that sleep the screen's update can stick. NinuxOS Mobile keeps it awake now:
    # a wake lock, the power collapse modes off, and the latency asked for kept at 0 while the program runs
    global QOSFD
    wfile("/sys/power/wake_lock", "ninux", 5)
    wfile("/sys/module/pm2/modes/cpu0/power_collapse/idle_enabled", "0", 1)
    wfile("/sys/module/pm2/modes/cpu0/standalone_power_collapse/idle_enabled", "0", 1)
    wfile("/sys/module/pm2/modes/cpu0/power_collapse/suspend_enabled", "0", 1)
    fd = sys(5, "/dev/cpu_dma_latency", 1, 0)
    if fd < 0:
        if readfile("/sys/class/misc/cpu_dma_latency/dev") > 0:
            maj = numat(FBUF)
            i = 0
            while peek8(FBUF + i) != 58 and peek8(FBUF + i) != 0:
                i = i + 1
            mino = numat(FBUF + i + 1)
            sys(14, "/dev/cpu_dma_latency", 8576, maj * 256 + mino)     # mknod, a character device
            fd = sys(5, "/dev/cpu_dma_latency", 1, 0)
    if fd >= 0:
        poke(QOSB, 0)
        sys(4, fd, QOSB, 4)
        QOSFD = fd                                           # kept open: closed, the request ends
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


def dmap(code):
    # sideways, the PLAY's keypad still names the D-pad's keys as the phone stands upright: turned back here
    # (a quarter turn by the side the picture is turned to; Settings in the game menu turns it more if it is wrong)
    d = -1
    if code == 103:
        d = 0
    if code == 106:
        d = 1
    if code == 108:
        d = 2
    if code == 105:
        d = 3
    if d < 0:
        return code
    k = 3
    if XSIDE == 1:
        k = 1
    d = (d + k + DROTA) % 4
    if d == 0:
        return 103
    if d == 1:
        return 106
    if d == 2:
        return 108
    return 105


def onkey(code):
    global ROT, NOEDIT, PAGE, MENU, SRUN, BRUN, SW0
    if LAND == 1:
        code = dmap(code)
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
    if ROT != 0 and (code == 158 or code == 102):            # Back / Home while writing: kept, the keyboard closed
        return edclose()
    if code == 217 or code == 139 or code == 229:            # Search / Menu: send, on a message being written
        if ROT != 0 and EDK == 4:
            edclose()
            return smssend()
        if PAGE == P_SMSNEW:
            return smssend()
    if PAGE == P_XMB:
        if code == 158 or code == 102:
            return goto(1)
        return xmbkey(code)
    if LAND == 1 and (PAGE == P_SNAKE or PAGE == P_BLOCKS) and code == 158:
        if SRUN == 1:
            SRUN = 2
        if BRUN == 1:
            BRUN = 2
        return goto(P_XMB)
    if SWSEEN == 0 and PAGE < 40 and ROT == 0 and MENU == 0:
        if code == 103 or code == 108 or code == 105 or code == 106 or code == 304 or code == 307 or code == 308:
            return slideset(1)                               # the D-pad is under the slide: it is open
    if SWSEEN == 1 and SLOPEN == 0 and SWLC >= 0 and PAGE < 40 and ROT == 0 and MENU == 0:
        if code == 103 or code == 108 or code == 105 or code == 106 or code == 304 or code == 307 or code == 308:
            SW0 = SWCUR ^ (1 << SWLC)                        # M0.9.55: the D-pad pressed with the slide "closed":
            return slideset(1)                               # the start's state was read the other way round
    if (PAGE == P_SNAKE or PAGE == P_BLOCKS) and code != 158 and code != 102:
        return gamekey(code)
    if (PAGE == P_SNAKE or PAGE == P_BLOCKS) and code == 158:
        gamekey(0)
        if SRUN == 1:
            SRUN = 2
        if BRUN == 1:
            BRUN = 2
    if PAGE >= 40 and code == 158:
        if PAGE == P_ALSET:
            return goto(P_CLOCK)
        if PAGE == P_EVSET:
            evsort()
            evsave()
            return goto(P_CAL)
        if PAGE == P_SMSNEW:
            return goto(P_MSGS)
        return goto(BACKTO)
    if code == 102 and PAGE == P_TORCH:
        blight(LIGHT)
    if ROT != 0 and (code == 158 or code == 102):            # Back / Home while writing: kept, the keyboard closed
        return edclose()
    if MENU == 1 and code == 158:
        MENU = 0
        return 1
    if code == 158:                                          # Back
        if PAGE == 0:
            leave()                                          # on the lock screen: to the constructor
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
    global NFD, TOUCHDEV, ACCDEV, SW0, SWCUR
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
            poke(SWB, 0)
            if sys(54, fd, -2146941669, SWB) > 0:            # EVIOCGSW: the switches as they are at the start
                SW0 = SW0 | peek(SWB)
                SWCUR = SW0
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
    global BTN, PEND, POSF, FPOS, FUP, LPX, LPY, TPX, TPY, SHOWT, IDLE, TOUCHDEV, ACCDEV, NFL, SWCUR, SWSEEN, SWLC, SWLV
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
            if t == 5 and co < 32:                           # a switch (EV_SW): the slide
                if v != 0:
                    SWCUR = SWCUR | (1 << co)
                else:
                    SWCUR = SWCUR & (-1 - (1 << co))
            if t == 5 and co < 32 and slidesw(co) == 1:      # M0.9.55: only a switch that can be the slide - the
                SWSEEN = 1                                   # headphones' or the cable's turned play mode over
                SWLC = co
                SWLV = v
                if (SWCUR & SLM) != (SW0 & SLM):
                    slideset(1)
                else:
                    slideset(0)
                hit = 1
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
    global DOWN, DX, DY, UX, UY, CX, CY, DRAG, S0, PEND, ZUSED, KDOWN, TPX, TPY, SHOWT, LASTUP, LUX, LUY, DOWNT, LPF, SLID, PRESSK, RIPT, RIPX, RIPY
    hit = 0
    if CAL < 2:
        if PEND >= 2:
            caltap()
            hit = 1
        PEND = 0
        return hit
    x = scx(LPX)
    y = scy(LPY)
    if landpage() == 1:
        t = x
        if XSIDE == 0:
            x = y
            y = W - 1 - t
        else:
            x = H - 1 - y
            y = t
    if PEND == 1 or PEND == 3:
        DOWN = 1
        DRAG = 0
        S0 = SCROLL
        DX = x
        DY = y
        CX = x
        CY = y
        DOWNT = TICK
        LPF = 0
        SLID = -1
        if ROT != 0:
            KDOWN = keyat(lxof(x, y), lyof(x, y))
            hit = 1
        elif PAGE < 40 and MENU == 0 and ZM == 256:
            k = findhit(x, y)
            if k >= 0 and slot(k, 6) == 4:                    # a slider: it follows the finger from here
                SLID = k
                slide(slot(k, 7), x, slot(k, 2), slot(k, 4))
                hit = 1
            elif k >= 0 and PAGE != 0:
                PRESSK = k                                   # pressed: shown darker until the finger lifts
                if fxframe() == 0:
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
        elif SLID >= 0:
            SLID = -1                                        # the slider let go
            hit = 1
        elif LPF == 1:
            LPF = 0                                          # a long press was its own act
            hit = 1
        elif MENU == 1:
            hit = menutap(x, y)
        else:
            was = PAGE
            pk = PRESSK
            PRESSK = -1
            if finger() == 1:
                hit = 1
                if peek8(VARS + 11) == 1:
                    vibrate(35)
                if PAGE == was and SLEEP == 0 and ROT == 0 and LAND == 0:
                    RIPT = 9                                 # a ripple from the tap
                    RIPX = x
                    RIPY = y
                    if hit == 1 and FXOK == PAGE + 1:
                        hit = 1
            elif pk >= 0:
                if fxframe() == 0:
                    hit = 1
            else:
                hit = 1                                      # (the dot is drawn anyway)
        DRAG = 0
        return hit
    if DOWN == 1:
        if CX != x or CY != y:
            CX = x
            CY = y
            if SLID >= 0:
                slide(slot(SLID, 7), x, slot(SLID, 2), slot(SLID, 4))
                hit = 1
            elif moved() == 1:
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
    if CAL < 2 or ROT != 0 or landpage() == 1 or PAGE == P_SNAKE or PAGE == P_BLOCKS or PAGE == P_XMB:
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
        if ZM < 288 and Z0 >= 296:
            ZT = 0
    ZT = 55                                                  # 55 x 30 ms: held 1.6 s after the fingers go
    ZUSED = 1
    return 1


def zpan():
    # one finger on a zoomed page: the page under it moves with it (kept inside the screen)
    global PANT, PANX, PANY, ZSX, ZSY
    if PANT != DOWNT:
        PANT = DOWNT
        PANX = DX
        PANY = DY
    ZSX = ZSX + CX - PANX
    ZSY = ZSY + CY - PANY
    PANX = CX
    PANY = CY
    zclamp()
    return 1


def zclamp():
    global ZSX, ZSY
    a = ZCX * ZM // 256
    if ZSX > a:
        ZSX = a
    b = W - (W - ZCX) * ZM // 256
    if ZSX < b:
        ZSX = b
    a = ZCY * ZM // 256
    if ZSY > a:
        ZSY = a
    b = H - (H - ZCY) * ZM // 256
    if ZSY < b:
        ZSY = b
    return 0


def elastic():
    # after the fingers go: held a moment, then back to the whole page, easing
    global ZM, ZSX, ZSY, ZT
    if ZG == 1 or ZM <= 256:
        return 0
    if ZM >= 296:
        return 0                                             # zoomed for reading: it stays (pinch back to leave)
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
    last = -1
    while sy < H:
        py = pgy(sy)
        if py < 0:
            py = 0
        if py >= H:
            py = H - 1
        d = FB + sy * LINE
        if py == last:
            fcopy(d, d - LINE, W * 4)
        else:
            s = COMP + py * W * 4
            e = d + W * 4
            t = XT
            while d < e:
                poke(d, peek(s + peek(t)))
                d = d + 4
                t = t + 4
        last = py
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
    rows(FB + y * LINE + x * 4, LINE, m + (y * iw + x) * 4, iw * 4, w * 4, h)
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
        KW = 400
    elif id == 31:
        KX = 542                                             # a second delete, inside the screen's edge
        KY = 402
        KW = 134
    else:
        KX = 682
        KY = 402
        KW = 160
    return 0


def keyat(lx, ly):
    id = 0
    while id < 32:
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
    elif id == 27 or id == 31:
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
    if EDK == 1:
        tput("Delete")
    else:
        tput("Clear")
    ltdraw(0, 18, 34, 0, 0xFF453A)
    tclear()
    if EDK == 1:
        tput("Note")
    elif EDK == 3:
        tput("The event's name")
    elif EDK == 4:
        tput("The message")
    elif EDK == 5:
        tput("What Screacher sings")
    else:
        tput("The alarm's name")
    ltdraw(1, H // 2, 34, 1, 0xFFFFFF)
    tclear()
    if EDK == 4:
        tput("Send")                                         # a message: sent from the keyboard itself
        ltdraw(0, H - 18, 34, 2, 0x30D158)
        tclear()
        tput("Search key: send   Back: keep")
        ltdraw(2, H // 2, W - 8, 1, 0x8E8E93)
    else:
        tput("Done")
        ltdraw(0, H - 18, 34, 2, 0x0A84FF)
    p = EDP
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
    while id < 32:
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


def startedit(p, most, kind):
    # the tilt known and in use: wait for the phone to be turned sideways (the keyboard then comes level that way);
    # without it: at once, turned as Settings says
    global EDPEND, EDPP, EDPM, EDPK
    if ACC == 1 and peek8(VARS + 13) == 1 and ORI == 0:
        EDPEND = 1
        EDPP = p
        EDPM = most
        EDPK = kind
        toast("Turn the phone sideways to type")
        return 1
    return openedit(p, most, kind)


def openedit(p, most, kind):
    # the sideways keyboard on the text at p (kind 1 a note, 2 an alarm's name), turned as Settings says
    global EDP, EDMAX, EDK, ROT, KSH, KNUM
    EDP = p
    EDMAX = most
    EDK = kind
    ROT = KSIDE
    KNUM = 0
    KSH = 0
    if peek8(p) == 0:
        KSH = 1
    return 1


def edclose():
    # Done (or upright again, or Back): kept, the keyboard closed
    global ROT, NOEDIT, PAGE
    ROT = 0
    NOEDIT = 1
    if EDK == 1:
        notessave()
        cast("Note saved")
        PAGE = P_NOTE
    elif EDK == 3:
        evsave()
        PAGE = P_EVSET
    elif EDK == 4:
        PAGE = P_SMSNEW
    elif EDK == 5:
        PAGE = P_TONES
    else:
        alsave()
        PAGE = P_ALSET
    return 1


def edtap(x, y):
    # a tap on the sideways screen
    global KSH, KNUM, ROT, NOEDIT, PAGE
    lx = lxof(x, y)
    ly = lyof(x, y)
    p = EDP
    n = nlen(p)
    if ly < 56:
        if lx < 140:
            poke8(p, 0)                                      # Delete: the note emptied, then taken out
            if EDK >= 2:
                return 1
            notessave()
            cast("Note deleted")
            ROT = 0
            NOEDIT = 1
            PAGE = P_NOTES
            return 1
        if lx > H - 140:
            if EDK == 4:
                edclose()
                return smssend()
            return edclose()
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
    if id == 27 or id == 31:
        if n > 0:
            poke8(p + n - 1, 0)
        return 1
    if id == 29:
        c = 32
    if id == 30:
        c = 10
    if c != 0 and n < EDMAX:
        poke8(p + n, c)
        poke8(p + n + 1, 0)
        KSH = 0
        if c == 10 or (c == 32 and n > 0 and peek8(p + n - 1) == 46):
            KSH = 1                                          # a capital after a full stop or a new line
    return 1


def orient():
    # the tilt, every frame: sideways (1 or 2) or upright (0), held a quarter of a second before it counts
    global RWANT, RCNT, ORI, ROT, NOEDIT, NCUR, KSH, KNUM, PAGE, EDPEND
    if ACC == 0:
        return 0
    want = ORI
    ax = iabs(AY)                                            # (the Xperia PLAY: X along the long side, Y across)
    ay = iabs(AX)
    if peek8(VARS + 5) == 1 or peek8(VARS + 13) == 0:
        want = 0
    elif ax > ay * 2 and ax * 3 > iabs(AZ) * 2:
        want = 1
        if AY < 0:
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
            edclose()
            NOEDIT = 0
        return 1
    if EDPEND == 1:
        EDPEND = 0                                           # Edit / Write waited for the phone to be turned
        openedit(EDPP, EDPM, EDPK)
        if KSIDE == 1:
            ROT = ORI
        else:
            ROT = 3 - ORI
        return 1
    if NOEDIT == 0 and (PAGE == P_NOTES or PAGE == P_NOTE):
        if PAGE == P_NOTES:
            n = newnote()
            if n < 0:
                return 1
            NCUR = n
        PAGE = P_NOTE
        openedit(NOTES + NCUR * 1024, 1000, 1)
        if KSIDE == 1:
            ROT = ORI
        else:
            ROT = 3 - ORI
        return 1
    return 0


# ---- Messages: kept on the phone, archived by a swipe -----------------------------------------------------------------

def msgload():
    fd = sys(5, "/msgs.dat", 0, 0)
    if fd >= 0:
        sys(3, fd, MSG, 12 * 256)
        sys(6, fd, 0, 0)
        return 0
    poke8(MSG, 1)                                            # the first time: what the system itself has to say
    pcopy(MSG + 1, "NinuxOS")
    pcopy(MSG + 24, "Welcome to NinuxOS Mobile. Messages from people arrive here once the modem object is in. Swipe a message left to archive it; hold it for more.")
    poke8(MSG + 256, 1)
    pcopy(MSG + 257, "Constructor")
    pcopy(MSG + 280, "NinuxOS Mobile was loaded over the cable. Back on the lock screen returns to the constructor.")
    return 0


def msgsave():
    fd = sys(5, "/msgs.dat", 577, 420)
    if fd >= 0:
        sys(4, fd, MSG, 12 * 256)
        sys(6, fd, 0, 0)
    return 0


def msgat(r):
    # the r-th message of the box being shown (newest first); -1 none
    if r < 0:
        return -1
    i = 11
    while i >= 0:
        if peek8(MSG + i * 256) == MBOX:
            if r == 0:
                return i
            r = r - 1
        i = i - 1
    return -1


def msglist(top):
    # the header says which box; the rows: who, the first words
    if MBOX == 2:
        e = PK + OIMG + pagedata(0) * 16
        hc = peek(image(pagedata(0)) + (20 * peek(e) + 240) * 4)
        box(150, 15, 180, 50, hc)
        tclear()
        tput("Archive")
        tdraw(1, W // 2, 48, 1, 0xFFFFFF, 256, 0)
    r = 0
    m = msgat(0)
    if m < 0:
        tclear()
        if MBOX == 1:
            tput("No messages")
        else:
            tput("The archive is empty")
        tdraw(0, W // 2, top + 80, 1, 0x8E8E93, 256, 0)
    while m >= 0 and r < 7:
        y = top + 20 + r * 99
        p = MSG + m * 256
        glass(25, y, 430, 84, 17, 0x1C1C1E, 256, top)
        glass(44, y + 17, 50, 50, 25, peek(AVC + (m % 4) * 4), 256, top)
        tclear()
        poke8(TB, peek8(p + 1))
        poke8(TB + 1, 0)
        tdraw(1, 69, y + 49, 1, 0xFFFFFF, 256, top)
        tclear()
        tput(p + 1)
        tdraw(1, 109, y + 38, 0, 0xFFFFFF, 256, top)
        firstline(p + 24, 34)
        tdraw(2, 109, y + 63, 0, 0x8E8E93, 256, top)
        r = r + 1
        m = msgat(r)
    return 0


def msgview():
    box(0, 0, W, H, 0)
    tclear()
    tput("< Messages")
    tdraw(0, 20, 50, 0, 0x0A84FF, 256, 0)
    p = MSG + MCUR * 256
    tclear()
    tput(p + 1)
    tdraw(1, 25, 120, 0, 0xFFFFFF, 256, 0)
    wrap(p + 24, 0, 430, 25, 170, 30, 0, 18, 0xE5E5EA, 0)
    return 0


AVC = bytes(16)


# ---- holding a finger: a menu ------------------------------------------------------------------------------------------

def longpress(x, y):
    # what is under the held finger gets a menu (a note, a message, an alarm)
    global MENU, MENUN, MENUT, MTGT
    top = pagedata(1)
    MENUN = 0
    if PAGE == P_NOTES and y >= top:
        r = (y - top - 20) // 99
        if r >= 1 and r <= NCOUNT:
            MTGT = NCOUNT - r
            MENUT = 1
            menuitems("Delete the note|Cancel|")
    if PAGE == P_MSGS and y >= top:
        m = msgat((y - top - 20) // 99)
        if m >= 0:
            MTGT = m
            MENUT = 2
            if MBOX == 1:
                menuitems("Archive|Delete the message|Cancel|")
            else:
                menuitems("Back to the inbox|Delete the message|Cancel|")
    if PAGE == P_CLOCK:
        k = anchor(1)
        if k >= 0 and y >= slot(k, 3):
            r = (y - slot(k, 3)) // 92
            if r < peek(ALD):
                MTGT = r
                MENUT = 3
                menuitems("Delete the alarm|Cancel|")
    if MENUN > 0:
        MENU = 1
        vibrate(30)
        return 1
    return 0


def menuitems(t):
    global MENUN
    MENUN = 0
    i = 0
    while peek8(t + i) != 0:
        k = 0
        while peek8(t + i) != 124 and peek8(t + i) != 0:
            if k < 30:
                poke8(MENUL + MENUN * 32 + k, peek8(t + i))
            k = k + 1
            i = i + 1
        poke8(MENUL + MENUN * 32 + k, 0)
        MENUN = MENUN + 1
        if peek8(t + i) == 124:
            i = i + 1
    return 0


def menudraw():
    glass(0, 0, W, H, 0, 0x000000, 140, 0)
    y0 = H - 30 - MENUN * 70
    i = 0
    while i < MENUN:
        y = y0 + i * 70
        glass(20, y, 440, 62, 16, 0x2C2C2E, 256, 0)
        tclear()
        tput(MENUL + i * 32)
        col = 0x0A84FF
        if has(TB, "delete") == 1:
            col = 0xFF453A
        tdraw(0, W // 2, y + 39, 1, col, 256, 0)
        i = i + 1
    return 0


def menutap(x, y):
    global MENU, NCUR
    MENU = 0
    y0 = H - 30 - MENUN * 70
    i = (y - y0) // 70
    if y < y0 or i >= MENUN:
        return 1
    if i == MENUN - 1:
        return 1                                             # Cancel
    if MENUT == 1:
        poke8(NOTES + MTGT * 1024, 0)
        notessave()
        cast("Note deleted")
    if MENUT == 2:
        p = MSG + MTGT * 256
        if i == 0:
            poke8(p, 3 - peek8(p))
            cast("Moved")
        else:
            poke8(p, 0)
            cast("Message deleted")
        msgsave()
    if MENUT == 3:
        aldel(MTGT)
    return 1


# ---- PyNamp: music the phone plays itself -------------------------------------------------------------------------------
# A melody: pairs of letters - the note (MIDI number as a letter: chr(n)) and its length in eighths ('1' ..). Brahms 1868,
# Beethoven 1824, Mozart 1781 - all long free.

TNAMES = "Lullaby (Wiegenlied), Op. 49 No. 4|Ode to Joy|Twelve Variations, K. 265|"
TBY = "Johannes Brahms|Ludwig van Beethoven|Wolfgang Amadeus Mozart|"
MEL0 = "@1@1C4@1@1C4@1C1H2G3E1E2C2>1@1A2>2>1@1A4>1A1G1E1C2G2H6<1<1H4E1A1C4@1<1A2C2E2C4<1<1H4E1A1C4@1<1A2@1>1<6"
MEL1 = "@2@2A2C2C2A2@2>2<2<2>2@2@3>1>4@2@2A2C2C2A2@2>2<2<2>2@2>3<1<4"
MEL2 = "<2<2C2C2E2E2C4A2A2@2@2>2>2<4C2C2A2A2@2@2>4C2C2A2A2@2@2>4<2<2C2C2E2E2C4A2A2@2@2>2>2<4"
MEL3 = "H1L1O1T2 2H1L1O1T2 2H1L1O1T2 2"
MEL4 = "Q1 1Q1 1Q1 4"


def melody(t):
    if t == 0:
        return MEL0
    if t == 1:
        return MEL1
    if t == 2:
        return MEL2
    if t == 3:
        return MEL3
    return MEL4


def mellen(t):
    # a melody's length in samples (22050 a second; an eighth 0.3 s for the lullaby, 0.25 s else)
    m = melody(t)
    n = 0
    i = 0
    while peek8(m + i) != 0:
        n = n + peek8(m + i + 1) - 48
        i = i + 2
    return n * eighth(t)


def eighth(t):
    if t == 0:
        return 6615
    if t >= 3:
        return 3300
    return 5512


def track(t):
    global TRK, SPLAYED, STOTAL, NIDX, NREM, SEQ
    SEQ = SEQ + 1
    if t < 0:
        t = 2
    if t > 2:
        t = 0
    TRK = t
    SPLAYED = 0
    NIDX = 0
    NREM = 0
    STOTAL = mellen(t)
    if peek8(VARS + 12) == 1:
        tune(t)
    return 1


def playpause():
    if peek8(VARS + 12) == 1:
        poke8(VARS + 12, 0)
        stopsound()
        return 1
    if STOTAL <= 1:
        track(TRK)
    poke8(VARS + 12, 1)
    tune(TRK)
    return 1


def tune(t):
    # start playing melody t from where it is (a song) or from its start (an alarm's tune: 3 bells, 4 beeps, 0 lullaby)
    global TUNE, SNDT, NIDX, NREM, SPLAYED, STOTAL, SEQ
    if t >= 3 or PAGE == P_RING:
        NIDX = 0
        NREM = 0
        SPLAYED = 0
        STOTAL = mellen(t)
        SEQ = SEQ + 1
    TUNE = t
    SNDT = msnow()
    soundstart()
    return 1


def leave():
    # to the constructor: the sound process is ended first (it holds the speaker)
    if CHILD > 0:
        sys(37, CHILD, 9, 0)                                 # kill
        sys6(114, CHILD, 0, 0, 0, 0, 0)
    if TCHILD > 0:
        sys(37, TCHILD, 9, 0)                                # the telephony process too (it holds the modem)
        sys6(114, TCHILD, 0, 0, 0, 0, 0)
    if RCHILD > 0:
        sys(37, RCHILD, 9, 0)                                # the radios' process (it holds the UART)
        sys6(114, RCHILD, 0, 0, 0, 0, 0)
    if DCHILD > 0:
        sys(37, DCHILD, 9, 0)
        sys6(114, DCHILD, 0, 0, 0, 0, 0)
    notessave()
    sys(1, 0, 0, 0)
    return 0


def stopsound():
    global TUNE
    TUNE = -1
    return 0


def mkmisc(dev, sysdev):
    # a misc device's node made from its number in sysfs (if the image has none), opened for writing
    fd = sys(5, dev, 2, 0)
    if fd < 0 and readfile(sysdev) > 0:
        maj = numat(FBUF)
        i = 0
        while peek8(FBUF + i) != 58 and peek8(FBUF + i) != 0:
            i = i + 1
        sys(14, dev, 8576, maj * 256 + numat(FBUF + i + 1))
        fd = sys(5, dev, 2, 0)
    return fd


def speaker():
    # /dev/msm_audio_dev_ctrl: the sound devices listed, the speaker (a "speaker ... rx") found and switched on;
    # its id, or -1
    global CTLFD, DEVL
    if CTLFD < 0:
        CTLFD = mkmisc("/dev/msm_audio_dev_ctrl", "/sys/class/misc/msm_audio_dev_ctrl/dev")
    if CTLFD < 0:
        pcopy(SNDDEV, "no msm_audio_dev_ctrl")
        return -1
    if sys(54, CTLFD, -2147196652, NUMB) < 0:                 # AUDIO_GET_NUM_SND_DEVICE
        pcopy(SNDDEV, "the devices could not be counted")
        return -1
    n = peek(NUMB)
    if n > 60:
        n = 60
    if DEVL == 0:
        DEVL = sys6(192, 0, 8192, 3, 34, -1, 0)
    poke(DLST, n)
    poke(DLST + 4, DEVL)
    if sys(54, CTLFD, -1073192683, DLST) < 0:                 # AUDIO_GET_SND_DEVICES
        pcopy(SNDDEV, "the devices could not be listed")
        return -1
    st = 72                                                  # dev_name[64]; older kernels: dev_name[44] (52)
    c = peek8(DEVL + 72 + 8)
    if n > 1 and (c < 97 or c > 122):
        st = 52
    pick = -1
    i = 0
    while i < n:
        nm = DEVL + i * st + 8
        if pick < 0 and has(nm, "speaker") == 1 and has(nm, "rx") == 1:
            pick = i
        i = i + 1
    i = 0
    while i < n and pick < 0:
        if has(DEVL + i * st + 8, "handset_rx") == 1:
            pick = i
        i = i + 1
    if pick < 0:
        pcopy(SNDDEV, "no speaker among the devices")
        return -1
    pcopy(SNDDEV, DEVL + pick * st + 8)
    poke(NUMB, peek(DEVL + pick * st))
    global ENRC
    ENRC = sys(54, CTLFD, 1074028822, NUMB)                  # AUDIO_ENABLE_SND_DEVICE
    return peek(DEVL + pick * st)


def sput(t):
    k = nlen(SNDP)
    i = 0
    while peek8(t + i) != 0 and k < 250:
        poke8(SNDP + k, peek8(t + i))
        k = k + 1
        i = i + 1
    poke8(SNDP + k, 0)
    return 0


def snum(n):
    sput(numtext(n, 0))
    return 0


def soundopen():
    # the MSM7x30's PCM out: the speaker switched on (speaker()), then a ladder of settings - the device's own, 44100,
    # 22050, 48000, 8000 Hz - each opened, set, its session routed to the speaker and started; the first that starts
    # plays (the program makes 22050 and fits it to the rate). Every step's answer is written into SNDTX (the senses).
    global SNDFD, SNDST, SNDBUF, SNDBUF2, SR, SCH, ZEROS
    if SNDFD >= 0:
        return 1
    poke8(SNDP, 0)
    dev = speaker()
    sput("speaker: ")
    sput(SNDDEV)
    if dev >= 0:
        sput(" (id ")
        snum(dev)
        sput(") on ")
        snum(ENRC)
    k = 0
    while k < 5:
        rate = peek(RATES + k * 4)
        fd = mkmisc("/dev/msm_pcm_out", "/sys/class/misc/msm_pcm_out/dev")
        if fd >= 0:
            sys(6, fd, 0, 0)                                 # Android opens it write only: read + write is
            fd = sys(5, "/dev/msm_pcm_out", 1, 0)            # Qualcomm's "non-tunnel" mode (the sound comes back)
        if fd < 0:
            sput(" | no msm_pcm_out (")
            snum(fd)
            sput(")")
            SNDST = 1
            poke(SH + 36, 1)
            return 0
        r = sys(54, fd, -2147196669, PCMCFG)                  # AUDIO_GET_CONFIG
        if k == 0:
            sput(" | its own: ")
            snum(peek(PCMCFG))
            sput(" x ")
            snum(peek(PCMCFG + 4))
            sput(", ")
            snum(peek(PCMCFG + 8))
            sput(" ch, ")
            snum(peek(PCMCFG + 12))
            sput(" Hz (")
            snum(r)
            sput(")")
        ch = peek(PCMCFG + 8)
        hz = peek(PCMCFG + 12)
        sput(" | ")
        if rate == 0:
            sput("own")
        else:
            snum(rate)
            poke(PCMCFG + 8, 2)
            poke(PCMCFG + 12, rate)
            ch = 2
            hz = rate
            sput(" set ")
            snum(sys(54, fd, 1074028804, PCMCFG))             # AUDIO_SET_CONFIG
        if ZEROS == 0:
            ZEROS = sys6(192, 0, 65536, 3, 34, -1, 0)        # (anonymous memory: all zero - silence)
        bs = peek(PCMCFG)                                    # the driver starts only with both its buffers full
        bc = peek(PCMCFG + 4)                                # (Qualcomm's audio_out: "refuse to start if we're
        if bs <= 0 or bs > 32768:                            # not ready") - so they are filled with silence first
            bs = 4800
        if bc <= 0 or bc > 8:
            bc = 2
        sput(" fill")
        j = 0
        while j < bc:
            sput(" ")
            snum(sys(4, fd, ZEROS, bs))
            j = j + 1
        poke(SESS, 0)
        sys(54, fd, -2147327662, SESS)                        # AUDIO_GET_SESSION_ID
        sput(" session ")
        snum(peek(SESS) & 65535)
        if dev >= 0:
            poke(NUMB, dev)
            sys(54, CTLFD, 1074028822, NUMB)                  # AUDIO_ENABLE_SND_DEVICE (again, as Android does)
            poke(ROUTEB, 2)                                  # AUDIO_ROUTE_STREAM_PLAYBACK
            poke(ROUTEB + 4, peek(SESS) & 65535)
            poke(ROUTEB + 8, dev)
            sput(" route ")
            snum(sys(54, CTLFD, 1074553112, ROUTEB))         # AUDIO_ROUTE_STREAM
        r = sys(54, fd, 1074028800, 0)                       # AUDIO_START
        sput(" start ")
        snum(r)
        if r >= 0:
            mixer(peek(SESS) & 65535, dev)
            SNDFD = fd
            SNDST = 4
            poke(SH + 36, 4)
            SR = hz
            SCH = ch
            if SR < 8000 or SR > 48000:
                SR = 44100
            if SNDBUF == 0:
                SNDBUF = sys6(192, 0, 65536, 3, 34, -1, 0)
                SNDBUF2 = sys6(192, 0, 65536, 3, 34, -1, 0)
            return 1
        sys(6, fd, 0, 0)
        k = k + 1
    SNDST = 3
    poke(SH + 36, 3)
    return 0


RATES = bytes(20)


SINEHEX = "00000311062209320C410F4D1257155F18631B631E5F2157244927362A1C2CFD2FD632A8357238343AED3D9D404342E0457247FA4A764CE74F4D51A653F2563158635A885C9E5EA760A0628B6467663367EF699B6B376CC36E3D6FA771007247737C74A075B176B1779E7879794179F67A997B297BA67C0F7C667CA97CD97CF6"


def sinemake():
    # a quarter of a sine (64 steps, 0 .. 32000) from its table; the rest by symmetry
    i = 0
    while i < 64:
        v = 0
        k = 0
        while k < 4:
            c = peek8(SINEHEX + i * 4 + k)
            d = c - 48
            if c >= 65:
                d = c - 55
            v = v * 16 + d
            k = k + 1
        poke(SINE + i * 4, v)
        i = i + 1
    return 0


def sine(ph):
    # ph 0 .. 255 -> -32000 .. 32000
    q = ph // 64
    k = ph % 64
    if q == 0:
        return peek(SINE + k * 4)
    if q == 1:
        return peek(SINE + (63 - k) * 4)
    if q == 2:
        return 0 - peek(SINE + k * 4)
    return 0 - peek(SINE + (63 - k) * 4)


def nstep(n):
    # the phase step (of 256 per wave, in 1/65536) of MIDI note n at 22050 Hz: 440 Hz is n 69
    f = 440 * 1024
    while n > 69:
        f = f * 1059 // 1000
        n = n - 1
    while n < 69:
        f = f * 1000 // 1059
        n = n + 1
    return f * 761 // 1024                                   # (256 * 65536 / 22050 = 760.9 per hertz)


def tonegen(want):
    # Screacher v1 (tools/mobile/screacher.html is its other end): the tones written by tonesend in the shared page
    # (SH + 2048: how many, then each tone's Hz, 0 a silence), 80 ms each (1764 samples at 22050) with 5 ms ramps
    global NIDX, NREM, PHASE, PINC, SPLAYED, TUNE
    n = peek(SH + 2048)
    i = 0
    while i < want:
        if NREM <= 0:
            if NIDX >= n:
                TUNE = -1                                    # all sung: the rest silence
                while i < want:
                    if SNDBUF != 0:
                        poke(SNDBUF + i * 4, 0)
                    i = i + 1
                return 1
            f = peek8(SH + 2052 + NIDX * 2) | (peek8(SH + 2053 + NIDX * 2) << 8)
            PINC = f * 761                                   # Hz to the phase step (256 x 65536 a wave, 22050 Hz)
            NREM = 1764
            NIDX = NIDX + 1
        pos = 1764 - NREM
        env = 256
        if pos < 110:
            env = pos * 256 // 110
        if NREM < 110:
            env = NREM * 256 // 110
        v = 0
        if PINC > 0:
            PHASE = PHASE + PINC
            v = sine((PHASE >> 16) & 255) * env // 256
        if SNDBUF != 0:
            poke(SNDBUF + i * 4, (v & 65535) | ((v & 65535) << 16))
        NREM = NREM - 1
        SPLAYED = SPLAYED + 1
        i = i + 1
    return 1


def gen(want):
    # want samples at 22050 Hz of what plays (the melody, the metronome's clicks) into SNDBUF (if there is one);
    # the melody's place moves on (TUNE -1 at a song's end)
    global NIDX, NREM, PHASE, PINC, ENV, SPLAYED, TUNE, MCNT, MBEAT, CLK, CPH
    if TUNE == 50:
        return tonegen(want)
    m = melody(0)
    if TUNE >= 0:
        m = melody(TUNE)
    vol = VOL
    if RINGF == 1:
        vol = 100
    per = 22050 * 60 // MBPM
    i = 0
    while i < want:
        s = 0
        if MON == 1:                                         # the metronome: a click at every beat, the first higher
            if MCNT <= 0:
                MCNT = per
                MBEAT = (MBEAT + 1) % 4
                CLK = 700
                if MVIB == 1:
                    vibrate(40)
            MCNT = MCNT - 1
            if CLK > 0:
                if MBEAT == 0:
                    CPH = CPH + nstep(96)
                else:
                    CPH = CPH + nstep(88)
                s = sine((CPH >> 16) & 255) * CLK // 700 * vol // 100
                CLK = CLK - 1
        if TUNE < 0:
            if SNDBUF != 0:
                poke(SNDBUF + i * 4, (s & 65535) | ((s & 65535) << 16))
            i = i + 1
            continue
        if NREM <= 0:
            if peek8(m + NIDX * 2) == 0:
                if TUNE >= 3 or RINGF == 1:
                    NIDX = 0                                 # an alarm: again and again
                    SPLAYED = 0
                else:
                    poke8(VARS + 12, 0)                      # a song: at its end it stops
                    TUNE = -1
                    if MON == 0:
                        return 1
                    continue
            c = peek8(m + NIDX * 2)
            NREM = (peek8(m + NIDX * 2 + 1) - 48) * eighth(TUNE)
            PINC = 0
            if c != 32:
                PINC = nstep(c)
            ENV = 30000
            NIDX = NIDX + 1
        if PINC > 0:
            PHASE = PHASE + PINC
            s = s + sine((PHASE >> 16) & 255) * (ENV >> 7) // 256 * vol // 100
            ENV = ENV - ENV // 6000 - 1
            if ENV < 0:
                ENV = 0
        if SNDBUF != 0:
            poke(SNDBUF + i * 4, (s & 65535) | ((s & 65535) << 16))
        NREM = NREM - 1
        SPLAYED = SPLAYED + 1
        i = i + 1
    return 1


def soundtick():
    # the screen's side. With the sound process playing: its place and its beat, read from the shared page. Without
    # it (no speaker): the melody's place moved on by the clock, silently - so the player and the metronome still go.
    global SNDT, SPLAYED, MBEAT, TUNE, SNDST
    if CHILD > 0:
        SNDST = peek(SH + 36)
    if CHILD > 0 and SNDST == 4:
        if TUNE >= 0:
            SPLAYED = peek(SH + 16)
            if peek(SH + 40) == 1:
                poke(SH + 40, 0)
                poke8(VARS + 12, 0)
                TUNE = -1
        MBEAT = peek(SH + 24)
        if TUNE >= 0 or MON == 1:
            return 1
        return 0
    if TUNE < 0 and MON == 0:
        return 0
    t = msnow()
    want = (t - SNDT) * 22050 // 1000
    if want <= 0:
        return 0
    if want > 4000:
        want = 4000
    SNDT = SNDT + want * 1000 // 22050
    gen(want)
    return 1


def shsync():
    # what the screen's side wants, written for the sound process to read
    if SH == 0:
        return 0
    poke(SH, TUNE)
    poke(SH + 4, MON)
    poke(SH + 8, MBPM)
    poke(SH + 12, VOL)
    poke(SH + 20, MVIB)
    r = 0
    if PAGE == P_RING or (PAGE == P_CALL and TELB != 0 and peek(TELB + 200) == 4):
        r = 1
    poke(SH + 28, r)
    poke(SH + 32, SEQ)
    return 0


def soundstart():
    # the sound process, started once (fork): it opens the speaker and plays; a write that waits for the speaker
    # waits there, never in the screen's side - the phone does not hang on the sound
    global CHILD
    shsync()
    if CHILD != 0:
        return 0
    pid = sys(2, 0, 0, 0)                                    # fork
    if pid == 0:
        soundchild()
        sys(1, 0, 0, 0)
    CHILD = pid
    return 1


def soundchild():
    global TUNE, MON, MBPM, VOL, MVIB, RINGF, CSEQ, NIDX, NREM, SPLAYED, STOTAL
    if soundopen() == 0:
        return 0
    bs = peek(PCMCFG)
    if bs <= 0 or bs > 16000:
        bs = 4800
    fo = bs // (2 * SCH)                                     # frames per write at the device's rate
    fi = fo * 22050 // SR                                    # the same time at 22050
    pcopy(SH + 64, SNDDEV)                                   # what the screen's side shows
    poke(SH + 44, SR)
    while 1:
        if peek(SH + 32) != CSEQ:
            CSEQ = peek(SH + 32)
            NIDX = 0
            NREM = 0
            SPLAYED = 0
        t = peek(SH)
        if t != TUNE and t >= 0 and TUNE < 0 and t != 50:
            STOTAL = mellen(t)
        TUNE = t
        MON = peek(SH + 4)
        MBPM = peek(SH + 8)
        VOL = peek(SH + 12)
        MVIB = peek(SH + 20)
        RINGF = peek(SH + 28)
        if TUNE < 0 and MON == 0:
            j = 0
            while j < fi:
                poke(SNDBUF + j * 4, 0)
                j = j + 1
        else:
            was = TUNE
            gen(fi)
            if was >= 0 and TUNE < 0:
                poke(SH, -1)
                poke(SH + 40, 1)                             # the song ended
        poke(SH + 16, SPLAYED)
        poke(SH + 24, MBEAT)
        j = 0
        while j < fo:
            v = peek(SNDBUF + (j * fi // fo) * 4)
            if SCH == 1:
                poke8(SNDBUF2 + j * 2, v & 255)
                poke8(SNDBUF2 + j * 2 + 1, (v >> 8) & 255)
            else:
                poke(SNDBUF2 + j * 4, v)
            j = j + 1
        poke(SH + 52, msnow())
        if sys(4, SNDFD, SNDBUF2, fo * SCH * 2) > 0:         # waits for the speaker - here only
            poke(SH + 48, peek(SH + 48) + 1)
        poke(SH + 52, 0)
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


# ---- M0.9.54: themes, the gallery, files, Snake, Blocks ----------------------------------------------------------------

def th(k):
    # the chosen theme's colour k (0 background, 1 card, 2..5 accents, 6 text, 7 dim, 8..11 the combination)
    return peek(TH + THEME * 48 + k * 4)


def thc(t, k):
    return peek(TH + t * 48 + k * 4)


def scr(c):
    return rgb((c >> 16) & 255, (c >> 8) & 255, c & 255)


def lerpc(a, b, t, n):
    # a colour t / n of the way from a to b (both 0xRRGGBB)
    ar = (a >> 16) & 255
    ag = (a >> 8) & 255
    ab = a & 255
    r = ar + ((((b >> 16) & 255) - ar) * t) // n
    g = ag + ((((b >> 8) & 255) - ag) * t) // n
    bl = ab + (((b & 255) - ab) * t) // n
    return (r << 16) | (g << 8) | bl


def rnd(n):
    global RNG
    RNG = RNG * 1103515245 + 12345
    return ((RNG >> 16) & 32767) % n


def prefsave():
    poke(PREFB, THEME)
    poke(PREFB + 4, WALL)
    poke(PREFB + 8, XSIDE)
    poke(PREFB + 12, DROTA)
    poke(PREFB + 16, 1 - TRON)
    fd = sys(5, "/prefs.dat", 577, 420)
    if fd >= 0:
        sys(4, fd, PREFB, 20)
        sys(6, fd, 0, 0)
    return 0


def prefload():
    global THEME, WALL, XSIDE, DROTA, TRON
    fd = sys(5, "/prefs.dat", 0, 0)
    if fd < 0:
        return 0
    n = sys(3, fd, PREFB, 20)
    if n == 20:
        TRON = 1 - (peek(PREFB + 16) & 1)
    sys(6, fd, 0, 0)
    if n >= 12:
        XSIDE = peek(PREFB + 8) & 1
    if n >= 16:
        DROTA = peek(PREFB + 12) & 3
    if n >= 8:
        THEME = peek(PREFB)
        WALL = peek(PREFB + 4)
        if THEME < 0 or THEME >= NTH:
            THEME = 0
        if WALL < -1 or WALL >= NTH * 2:
            WALL = -1
    return 0


def pagebg():
    # the background of the system's own pages: the theme's, or the chosen wallpaper, dimmed (made once, then copied)
    global WPK, FB, LINE
    if WALL >= 0:
        if WPK != WALL:
            keep = FB
            kl = LINE
            FB = WPB
            LINE = W * 4
            wallpaper(WALL, 80)
            FB = keep
            LINE = kl
            WPK = WALL
        rows(FB, LINE, WPB, W * 4, W * 4, H)
        return 0
    box(0, 0, W, H, scr(th(0)))
    return 0


def header(title, back):
    tclear()
    tput(back)
    tdraw(0, 20, 50, 0, th(2), 256, 0)
    tclear()
    tput(title)
    tdraw(1, W // 2, 50, 1, th(6), 256, 0)
    return 0


def dimc(c, d):
    return lerpc(0, c, d, 256)


def wallpaper(i, d):
    # wallpaper i, made here (nothing stored): the colours of combination i % NTH, the way i // NTH - d / 256 bright
    t = i % NTH
    s0 = dimc(thc(t, 8), d)
    s1 = dimc(thc(t, 9), d)
    s2 = dimc(thc(t, 10), d)
    s3 = dimc(thc(t, 11), d)
    if i // NTH == 0:
        # a gradient through the colours, three soft moons over it
        y = 0
        while y < H:
            if y < H // 2:
                c = lerpc(s0, s1, y, H // 2)
            else:
                c = lerpc(s1, s2, y - H // 2, H - H // 2)
            box(0, y, W, 1, scr(c))
            y = y + 1
        glass(250, 120, 300, 300, 150, s3, 120, 0)
        glass(-90, 430, 260, 260, 130, s2, 90, 0)
        glass(300, 620, 160, 160, 80, s3, 150, 0)
        return 0
    # Wada's own plates: the colours side by side as blocks
    a = 300 + (t * 37) % 140
    b = a + 120 + (t * 53) % 90
    box(0, 0, W, a, scr(s3))
    box(0, a, W, b - a, scr(s1))
    box(0, b, W, H - b, scr(s0))
    box(300 - (t * 29) % 160, a - 130, 180, 260, scr(s2))
    glass(40, b + 60, 150, 150, 75, s2, 256, 0)
    return 0


# ---- the gallery: wallpapers to browse ---------------------------------------------------------------------------

def gallery():
    wallpaper(GIDX, 256)
    glass(0, 0, W, 100, 0, 0x000000, 120, 0)
    tclear()
    tput("< Home")
    tdraw(0, 20, 50, 0, 0xFFFFFF, 256, 0)
    tclear()
    tnum(GIDX + 1, 0)
    tput(" of ")
    tnum(NTH * 2, 0)
    tdraw(1, W // 2, 50, 1, 0xFFFFFF, 256, 0)
    tclear()
    if GIDX % NTH == 0:
        tput("The NinuxOS colours")
    else:
        tput("Sanzo Wada's combination ")
        tput(nth(THN, GIDX % NTH))
    tdraw(2, W // 2, 82, 1, 0xE5E5EA, 256, 0)
    glass(0, H - 170, W, 170, 0, 0x000000, 120, 0)
    button(20, H - 160, 90, 56, "<", 0x2C2C2E, 0xFFFFFF)
    button(370, H - 160, 90, 56, ">", 0x2C2C2E, 0xFFFFFF)
    if WALL == GIDX:
        button(120, H - 160, 240, 56, "The background now", 0x30D158, 0x000000)
    else:
        button(120, H - 160, 240, 56, "Set as background", 0xFFFFFF, 0x000000)
    tclear()
    tput("Swipe for the next - the system's own pages use it")
    tdraw(2, W // 2, H - 76, 1, 0xC7C7CC, 256, 0)
    return 0


def gallerytap(x, y):
    global GIDX, WALL
    if y < 100:
        return goto(P_HOME2)
    if y >= H - 160 and y < H - 104:
        if x < 115:
            GIDX = (GIDX + NTH * 2 - 1) % (NTH * 2)
        elif x > 365:
            GIDX = (GIDX + 1) % (NTH * 2)
        elif WALL == GIDX:
            WALL = -1
            prefsave()
            toast("The theme's own background")
        else:
            WALL = GIDX
            prefsave()
            toast("Wallpaper set")
        return 1
    return 0


# ---- themes --------------------------------------------------------------------------------------------------------

def themes():
    pagebg()
    header("Themes", "< Home")
    tclear()
    tput("Colour combinations by Sanzo Wada, 1933")
    tdraw(2, W // 2, 90, 1, th(7), 256, 0)
    k = 0
    while k < NTH:
        x = 16 + (k % 2) * 228
        y = 110 + (k // 2) * 106
        if k == THEME:
            glass(x - 4, y - 4, 228, 104, 20, th(2), 256, 0)
        glass(x, y, 220, 96, 16, thc(k, 0), 256, 0)
        j = 0
        while j < 4:
            glass(x + 16 + j * 48, y + 14, 40, 40, 12, thc(k, 8 + j), 256, 0)
            j = j + 1
        tclear()
        p = nth(THN, k)
        n = 0
        while peek8(p + n) != 0 and peek8(p + n) != 124 and peek8(p + n) != 32:
            n = n + 1
        if k == 0:
            tput("NinuxOS")
        else:
            tput("No.")
            tput(p + n)
        q = 0
        while peek8(TB + q) != 0:
            if peek8(TB + q) == 32 and peek8(TB + q + 1) == 45:
                poke8(TB + q, 0)                             # "No. 247" only: the names are written below
            q = q + 1
        tdraw(2, x + 16, y + 80, 0, thc(k, 6), 256, 0)
        k = k + 1
    tclear()
    tput(nth(THN, THEME))
    tdraw(2, W // 2, 760, 1, th(6), 256, 0)
    return 0


def themetap(x, y):
    global THEME
    if y < 100:
        return goto(P_HOME2)
    if y < 110 or y >= 110 + 6 * 106:
        return 0
    k = ((y - 110) // 106) * 2 + (x - 12) // 228
    if k >= 0 and k < NTH:
        THEME = k
        prefsave()
        return 1
    return 0


# ---- Files: the owner's things only - his notes, messages, events, alarms, and the card (M0.9.54) --------------------
# The system's own files are not shown. The card is read as it is: exFAT, read only (TODO T145, the first part) -
# its boot sector, its FAT, its directories (file entries, stream entries, names in UTF-16), a file's first bytes.

def xsec(sec, n, buf):
    # n sectors of the partition from sec (the volume's own sector size) into buf
    k = 1 << (XBPS - 9)
    if cardseek(CFD, CPST + sec * k) < 0:
        return -1
    return sys(3, CFD, buf, n << XBPS)


def xinit():
    # the card opened (read only), its exFAT boot sector read and checked
    global CFD, XOK, XBPS, XSPC, XFAT, XHEAP, XCNT, XROOT, XCLB, XWHY
    XOK = 0
    if CARDS != 6:
        XWHY = 1                                             # no card, or no partition found on it
        return 0
    if CFD < 0:
        CFD = sys(5, CARDP, 0, 0)                            # O_RDONLY: nothing is written to the card
    if CFD < 0:
        XWHY = 2
        return 0
    if cardseek(CFD, CPST) < 0 or sys(3, CFD, XDIR, 512) < 512:
        XWHY = 2
        return 0
    if peek8(XDIR + 4) != 88 or peek8(XDIR + 5) != 70 or peek8(XDIR + 6) != 65 or peek8(XDIR + 7) != 84:
        XWHY = 3                                             # not exFAT (FAT32 and NTFS: T145's next parts)
        return 0
    XFAT = peek(XDIR + 80)
    XHEAP = peek(XDIR + 88)
    XCNT = peek(XDIR + 92)
    XROOT = peek(XDIR + 96)
    XBPS = peek8(XDIR + 108)
    XSPC = peek8(XDIR + 109)
    if XBPS < 9 or XBPS > 12 or XSPC > 25 - XBPS or XROOT < 2:
        XWHY = 4
        return 0
    XCLB = 1 << (XBPS + XSPC)
    XOK = 1
    return 1


def xnext(c):
    # the next cluster of a chain (the FAT, one sector of it kept)
    global FATSEC
    s = XFAT + ((c * 4) >> XBPS)
    if s != FATSEC:
        xsec(s, 1, FATB)
        FATSEC = s
    return peek(FATB + ((c * 4) & ((1 << XBPS) - 1)))


def xclus(c, buf, most):
    # cluster c (or its first most bytes, in whole sectors) into buf
    n = XCLB
    if most < n:
        n = most
    ns = (n + (1 << XBPS) - 1) >> XBPS
    return xsec(XHEAP + ((c - 2) << XSPC), ns, buf)


def xreaddir(c, nofat, ln):
    # a directory's entries: the clusters read (by its chain, or one run), then its file entry sets taken apart
    global FN, FSCR
    FN = 0
    FSCR = 0
    tot = 0
    if nofat == 1:
        n = (ln + XCLB - 1) // XCLB
        while n > 0 and tot + XCLB <= 1048576:
            xclus(c, XDIR + tot, XCLB)
            tot = tot + XCLB
            c = c + 1
            n = n - 1
    else:
        while c >= 2 and c <= XCNT + 1 and tot + XCLB <= 1048576:
            xclus(c, XDIR + tot, XCLB)
            tot = tot + XCLB
            c = xnext(c)
    p = XDIR
    e = XDIR + tot
    while p < e and FN < 400:
        t = peek8(p)
        if t == 0:
            p = e                                            # the end of the directory
        elif t == 133 and peek8(p + 32) == 192:               # a file entry, its stream entry, its names
            sc = peek8(p + 1)
            at = peek8(p + 4) | (peek8(p + 5) << 8)
            if (at & 6) == 0:                                 # hidden and system ones are not the owner's
                r = ENTS + FN * 128
                poke(r, at)
                poke(r + 4, peek(p + 52))
                poke(r + 8, peek(p + 56))
                poke(r + 12, peek(p + 60))
                poke(r + 16, (peek8(p + 33) >> 1) & 1)
                nl = peek8(p + 35)
                if nl > 100:
                    nl = 100
                k = 0
                while k < nl:
                    q = p + 64 + (k // 15) * 32 + 2 + (k % 15) * 2
                    ch = peek8(q) | (peek8(q + 1) << 8)
                    if ch == 0 or ch > 126:
                        ch = 127
                    poke8(r + 20 + k, ch)
                    k = k + 1
                poke8(r + 20 + nl, 0)
                FN = FN + 1
            p = p + (sc + 1) * 32
        else:
            p = p + 32
    i = 1
    while i < FN:                                            # folders first, then by name
        j = i
        while j > 0 and xless(ENTS + j * 128, ENTS + (j - 1) * 128) == 1:
            xswap(j, j - 1)
            j = j - 1
        i = i + 1
    return FN


def xless(a, b):
    da = peek(a) & 16
    db = peek(b) & 16
    if da != db:
        if da != 0:
            return 1
        return 0
    i = 0
    while 1:
        ca = peek8(a + 20 + i)
        cb = peek8(b + 20 + i)
        if ca >= 65 and ca <= 90:
            ca = ca + 32
        if cb >= 65 and cb <= 90:
            cb = cb + 32
        if ca != cb:
            if ca < cb:
                return 1
            return 0
        if ca == 0:
            return 0
        i = i + 1
    return 0


def xswap(a, b):
    k = 0
    while k < 128:
        t = peek8(ENTS + a * 128 + k)
        poke8(ENTS + a * 128 + k, peek8(ENTS + b * 128 + k))
        poke8(ENTS + b * 128 + k, t)
        k = k + 1
    return 0


def xopen(i):
    # a folder: in; a file: its first bytes read for a look
    global FDEP, FMODE, FCUR, FLEN, FSCR
    r = ENTS + i * 128
    if (peek(r) & 16) != 0:
        if FDEP >= 15:
            return toast("Folders deeper than 15 are not followed")
        FDEP = FDEP + 1
        poke(FSTK + FDEP * 16, peek(r + 4))
        poke(FSTK + FDEP * 16 + 4, peek(r + 16))
        poke(FSTK + FDEP * 16 + 8, peek(r + 8))
        pathadd(r + 20)
        xreaddir(peek(r + 4), peek(r + 16), peek(r + 8))
        return 1
    FCUR = i
    FMODE = 2
    FSCR = 0
    pcopy(FP2, r + 20)
    FLEN = 0
    if ftype(r + 20) == 1 or ftype(r + 20) == 0:
        n = peek(r + 8)
        if peek(r + 12) != 0 or n > 8000:
            n = 8000
        if n > 0 and peek(r + 4) >= 2:
            xclus(peek(r + 4), FTX, n)
            k = 0
            while k < n:
                c = peek8(FTX + k)
                if c == 9 or c == 13:
                    poke8(FTX + k, 32)
                elif (c < 32 and c != 10) or c > 126:
                    poke8(FTX + k, 127)
                k = k + 1
            poke8(FTX + n, 0)
            FLEN = n
    return 1


def pathadd(nm):
    i = nlen(FPATH)
    if i < 200:
        poke8(FPATH + i, 47)
        pcopy(FPATH + i + 1, nm)
    return 0


def xup():
    global FDEP, FMODE
    if FDEP == 0:
        FMODE = 0
        return 1
    FDEP = FDEP - 1
    i = nlen(FPATH)
    while i > 0 and peek8(FPATH + i) != 47:
        i = i - 1
    poke8(FPATH + i, 0)
    xreaddir(peek(FSTK + FDEP * 16), peek(FSTK + FDEP * 16 + 4), peek(FSTK + FDEP * 16 + 8))
    return 1


def ext(nm, e):
    # does the name end in .e (e in small letters)
    n = nlen(nm)
    k = nlen(e)
    if n <= k + 1 or peek8(nm + n - k - 1) != 46:
        return 0
    i = 0
    while i < k:
        c = peek8(nm + n - k + i)
        if c >= 65 and c <= 90:
            c = c + 32
        if c != peek8(e + i):
            return 0
        i = i + 1
    return 1


def ftype(nm):
    # 1 text, 2 a picture, 3 music, 4 a PlayStation disc, 5 a video, 6 an archive, 0 other
    if ext(nm, "txt") or ext(nm, "md") or ext(nm, "csv") or ext(nm, "log") or ext(nm, "json") or ext(nm, "xml") or ext(nm, "html") or ext(nm, "ini") or ext(nm, "py"):
        return 1
    if ext(nm, "jpg") or ext(nm, "jpeg") or ext(nm, "png") or ext(nm, "gif") or ext(nm, "bmp") or ext(nm, "webp"):
        return 2
    if ext(nm, "mp3") or ext(nm, "ogg") or ext(nm, "wav") or ext(nm, "flac") or ext(nm, "m4a") or ext(nm, "aac"):
        return 3
    if ext(nm, "bin") or ext(nm, "cue") or ext(nm, "iso") or ext(nm, "pbp") or ext(nm, "img") or ext(nm, "chd"):
        return 4
    if ext(nm, "mp4") or ext(nm, "3gp") or ext(nm, "avi") or ext(nm, "mkv"):
        return 5
    if ext(nm, "zip") or ext(nm, "7z") or ext(nm, "rar"):
        return 6
    return 0


def fsize(lo, hi):
    # a size as people say it, added to TB
    if hi != 0 or lo < 0:
        tnum(hi * 4 + ((lo >> 30) & 3), 0)
        tput(" GB")
        return 0
    if lo < 1024:
        tnum(lo, 0)
        tput(" bytes")
    elif lo < 1048576:
        tnum(lo // 1024, 0)
        tput(" KB")
    else:
        tnum(lo // 1048576, 0)
        tput(".")
        tnum((lo % 1048576) * 10 // 1048576, 0)
        tput(" MB")
    return 0


def frow(y, col, title, sub):
    glass(12, y, 456, 58, 14, th(1), 256, 0)
    glass(24, y + 13, 32, 32, 10, col, 256, 0)
    tclear()
    tput(title)
    tdraw(0, 70, y + 26, 0, th(6), 256, 0)
    if sub != 0:
        tclear()
        tput(sub)
        tdraw(2, 70, y + 47, 0, th(7), 256, 0)
    return 0


def files():
    global CR
    pagebg()
    if FMODE == 0:
        header("Files", "< Home")
        tclear()
        tput("Your things - the system's own files are not shown")
        tdraw(2, W // 2, 88, 1, th(7), 256, 0)
        glass(12, 106, 456, 64, 14, th(1), 256, 0)
        glass(24, 122, 32, 32, 10, th(2), 256, 0)
        tclear()
        tput("The card")
        tdraw(0, 70, 134, 0, th(6), 256, 0)
        tclear()
        if XOK == 1:
            tnum(CARDSZ // 2097152, 0)
            tput(" GB - exFAT, read only for now")
        elif XWHY == 1:
            tput("no card found")
        elif XWHY == 3:
            tput("not exFAT - FAT32 and NTFS come next (T145)")
        else:
            tput("could not be read")
        tdraw(2, 70, 157, 0, th(7), 256, 0)
        k = 0
        while k < 4:
            y = 180 + k * 68
            glass(12, y, 456, 60, 14, th(1), 256, 0)
            glass(24, y + 14, 32, 32, 10, th(3 + k % 3), 256, 0)
            tclear()
            tput(nth("Notes|Messages|Calendar events|Alarms|", k))
            tdraw(0, 70, y + 27, 0, th(6), 256, 0)
            tclear()
            if k == 0:
                tnum(NCOUNT, 0)
                tput(" notes")
            if k == 1:
                n = 0
                i = 0
                while i < 12:
                    if peek8(MSG + i * 256) != 0:
                        n = n + 1
                    i = i + 1
                tnum(n, 0)
                tput(" messages")
            if k == 2:
                tnum(peek(EVD), 0)
                tput(" events")
            if k == 3:
                tnum(peek(ALD), 0)
                tput(" alarms")
            tdraw(2, 70, y + 49, 0, th(7), 256, 0)
            k = k + 1
        return 0
    if FMODE == 2:
        header("", "< Folder")
        tclear()
        tput(FP2)
        tdraw(1, W // 2, 50, 1, th(6), 256, 0)
        r = ENTS + FCUR * 128
        tclear()
        fsize(peek(r + 8), peek(r + 12))
        t = ftype(FP2)
        if t > 0:
            tput(nth(" - text| - a picture| - music| - a PlayStation disc| - a video| - an archive|", t - 1))
        tdraw(2, W // 2, 88, 1, th(7), 256, 0)
        if FLEN > 0:
            wrap(FTX, 2, 440, 20, 130, 22, FSCR, 29, th(6), 0)
            return 0
        tclear()
        tput(nth("||Photos shows it once it can decode JPEG / PNG|PyNamp plays it once it can decode MP3 / OGG|for the PlayStation emulator to come|a video player is for later|opened once the archive object comes|", t))
        tdraw(2, W // 2, 200, 1, th(7), 256, 0)
        return 0
    header("Card", "< Back")
    tclear()
    if FDEP == 0:
        tput("/")
    else:
        tput(FPATH + 1)
    tdraw(2, W // 2, 88, 1, th(7), 256, 0)
    if FN == 0:
        tclear()
        tput("This folder is empty")
        tdraw(0, W // 2, 200, 1, th(7), 256, 0)
        return 0
    CR = 455
    rr = 0
    while rr < 11 and FSCR + rr < FN:
        r = ENTS + (FSCR + rr) * 128
        y = 106 + rr * 62
        tclear()
        if (peek(r) & 16) != 0:
            frow(y, th(2), r + 20, "folder")
        else:
            fsize(peek(r + 8), peek(r + 12))
            pcopy(FP2, TB)
            t = ftype(r + 20)
            col = th(7)
            if t == 1:
                col = th(3)
            if t == 2:
                col = th(4)
            if t == 3:
                col = th(5)
            if t == 4:
                col = 0x0A84FF
            frow(y, col, r + 20, FP2)
        rr = rr + 1
    CR = W
    tclear()
    tnum(FN, 0)
    tput(" here - swipe up / down")
    tdraw(2, W // 2, H - 76, 1, th(7), 256, 0)
    return 0


def filestap(x, y):
    global FMODE, FDEP
    if y < 100:
        if FMODE == 2:
            FMODE = 1
            return 1
        if FMODE == 1:
            return xup()
        return goto(P_HOME2)
    if FMODE == 0:
        if y >= 106 and y < 170:
            if XOK == 0:
                xinit()
            if XOK == 0:
                return toast("The card cannot be read yet")
            FMODE = 1
            FDEP = 0
            poke8(FPATH, 0)
            poke(FSTK, XROOT)
            poke(FSTK + 4, 0)
            poke(FSTK + 8, 0)
            xreaddir(XROOT, 0, 0)
            return 1
        k = (y - 180) // 68
        if y >= 180 and k >= 0 and k < 4:
            if k == 0:
                return goto(P_NOTES)
            if k == 1:
                return goto(P_MSGS)
            if k == 2:
                return goto(P_CAL)
            return goto(P_CLOCK)
        return 0
    if FMODE == 2:
        return 0
    if y < 106:
        return 0
    v = FSCR + (y - 106) // 62
    if v < FN:
        return xopen(v)
    return 0


def filescroll(d):
    global FSCR
    if FMODE == 2:
        FSCR = FSCR + d * 10
    else:
        FSCR = FSCR + d * 8
        if FSCR > FN - 6:
            FSCR = FN - 6
    if FSCR < 0:
        FSCR = 0
    return 1


# ---- Snake ---------------------------------------------------------------------------------------------------------

def snakegeo():
    # the board: upright 20 x 26, with the slide open (sideways) 36 x 18 - cells of 22
    global SCOLS, SROWS, SX0, SY0, SGL
    SGL = LAND
    if LAND == 1:
        SCOLS = 36
        SROWS = 18
        SX0 = 31
        SY0 = 74
    else:
        SCOLS = 20
        SROWS = 26
        SX0 = 20
        SY0 = 148
    return 0


def snakenew():
    global SHEAD, SLEN, SDIR, SNDIR, SSCORE, SRUN, SOVER
    snakegeo()
    i = 0
    while i < 700:
        poke8(SOCC + i, 0)
        i = i + 1
    k = 0
    while k < 4:
        c = (SROWS // 2) * SCOLS + 6 + k
        poke(SNK + k * 4, c)
        poke8(SOCC + c, 1)
        k = k + 1
    SHEAD = 3
    SLEN = 4
    SDIR = 1
    SNDIR = 1
    SSCORE = 0
    SOVER = 0
    SRUN = 1
    snakefood()
    return 1


def snakefood():
    global SFOOD
    n = SCOLS * SROWS
    c = rnd(n)
    while peek8(SOCC + c) == 1:
        c = (c + 1) % n
    SFOOD = c
    return 0


def snakeover():
    global SRUN, SOVER, SBEST
    SRUN = 0
    SOVER = 1
    if SSCORE > SBEST:
        SBEST = SSCORE
    vibrate(250)
    return 1


def snakestep():
    global SHEAD, SLEN, SDIR, SSCORE
    SDIR = SNDIR
    h = peek(SNK + SHEAD * 4)
    r = h // SCOLS
    c = h % SCOLS
    if SDIR == 0:
        r = r - 1
    if SDIR == 1:
        c = c + 1
    if SDIR == 2:
        r = r + 1
    if SDIR == 3:
        c = c - 1
    if r < 0 or r >= SROWS or c < 0 or c >= SCOLS:
        return snakeover()
    n = r * SCOLS + c
    grow = 0
    if n == SFOOD:
        grow = 1
    if grow == 0:
        ti = (SHEAD - SLEN + 1 + 700) % 700
        poke8(SOCC + peek(SNK + ti * 4), 0)                  # the tail moves on first: the head may take its place
    if peek8(SOCC + n) == 1:
        return snakeover()
    SHEAD = (SHEAD + 1) % 700
    poke(SNK + SHEAD * 4, n)
    poke8(SOCC + n, 1)
    if grow == 1:
        SLEN = SLEN + 1
        SSCORE = SSCORE + 1
        vibrate(25)
        if SLEN >= SCOLS * SROWS - 2:
            return snakeover()
        snakefood()
    return 1


def snakespeed():
    s = 7 - SSCORE // 5
    if s < 3:
        s = 3
    return s


def snakedir(d):
    global SNDIR
    if (d + 2) % 4 != SDIR:
        SNDIR = d
    return 1


def lastkey(x, y):
    if GKEY > 0:
        tclear()
        tput("the last key: ")
        tnum(GKEY, 0)
        tdraw(2, x, y, 1, th(7), 256, 0)
    return 0


def gameback():
    # where "< ..." at the top of a game leads: the game menu with the slide open, the second home page else
    if LAND == 1:
        return goto(P_XMB)
    return goto(P_HOME2)


def snake():
    global SRUN, SOVER, SLEN
    if SGL != LAND or SCOLS == 0:
        snakegeo()                                           # turned with a game on: a new board for the new shape
        SRUN = 0
        SOVER = 0
        SLEN = 0
    box(0, 0, W, H, scr(th(0)))
    tclear()
    tput("Score ")
    tnum(SSCORE, 0)
    tput("      Best ")
    tnum(SBEST, 0)
    if LAND == 1:
        tdraw(0, W - 24, 40, 2, th(6), 256, 0)
        header("Snake", "< Games")
        lastkey(W - 110, 62)
    else:
        tdraw(0, W // 2, 118, 1, th(6), 256, 0)
        header("Snake", "< Home")
        lastkey(W // 2, 760)
    glass(SX0 - 4, SY0 - 4, SCOLS * 22 + 8, SROWS * 22 + 8, 14, th(1), 256, 0)
    k = 0
    while k < SLEN:
        c = peek(SNK + ((SHEAD - k + 700) % 700) * 4)
        col = th(3)
        if k == 0:
            col = th(2)
        glass(SX0 + (c % SCOLS) * 22 + 1, SY0 + (c // SCOLS) * 22 + 1, 20, 20, 6, col, 256, 0)
        k = k + 1
    if SRUN != 0 or SOVER == 1:
        glass(SX0 + (SFOOD % SCOLS) * 22 + 2, SY0 + (SFOOD // SCOLS) * 22 + 2, 18, 18, 9, th(5), 256, 0)
    if SRUN != 1:
        cy = SY0 + SROWS * 11
        glass(W // 2 - 190, cy - 65, 380, 130, 24, 0x000000, 170, 0)
        tclear()
        if SOVER == 1:
            tput("Game over - tap to play again")
        elif SRUN == 2:
            tput("Paused - tap to go on")
        else:
            tput("Tap to play")
        tdraw(0, W // 2, cy - 5, 1, 0xFFFFFF, 256, 0)
        tclear()
        if LAND == 1:
            tput("the D-pad steers - cross starts")
        else:
            tput("swipe, tap where to go, or the D-pad")
        tdraw(2, W // 2, cy + 31, 1, 0xC7C7CC, 256, 0)
    return 0


def snaketap(x, y):
    global SRUN
    if (LAND == 0 and y < 100) or (LAND == 1 and y < 64 and x < 200):
        if SRUN == 1:
            SRUN = 2
        return gameback()
    if SRUN == 0:
        return snakenew()
    if SRUN == 2:
        SRUN = 1
        return 1
    h = peek(SNK + SHEAD * 4)
    hx = SX0 + (h % SCOLS) * 22 + 11
    hy = SY0 + (h // SCOLS) * 22 + 11
    if SDIR == 0 or SDIR == 2:                               # going up or down: a tap turns it left or right
        if x < hx:
            return snakedir(3)
        return snakedir(1)
    if y < hy:
        return snakedir(0)
    return snakedir(2)


# ---- Blocks (falling blocks) ---------------------------------------------------------------------------------------

def blocksinit():
    # the seven pieces in their four turns, each a 4 x 4 mask (the top left is the highest bit)
    poke(PCS + 0, 0x0F00)
    poke(PCS + 4, 0x2222)
    poke(PCS + 8, 0x00F0)
    poke(PCS + 12, 0x4444)
    poke(PCS + 16, 0x8E00)
    poke(PCS + 20, 0x6440)
    poke(PCS + 24, 0x0E20)
    poke(PCS + 28, 0x44C0)
    poke(PCS + 32, 0x2E00)
    poke(PCS + 36, 0x4460)
    poke(PCS + 40, 0x0E80)
    poke(PCS + 44, 0xC440)
    poke(PCS + 48, 0x6600)
    poke(PCS + 52, 0x6600)
    poke(PCS + 56, 0x6600)
    poke(PCS + 60, 0x6600)
    poke(PCS + 64, 0x6C00)
    poke(PCS + 68, 0x4620)
    poke(PCS + 72, 0x06C0)
    poke(PCS + 76, 0x8C40)
    poke(PCS + 80, 0x4E00)
    poke(PCS + 84, 0x4640)
    poke(PCS + 88, 0x0E40)
    poke(PCS + 92, 0x4C40)
    poke(PCS + 96, 0xC600)
    poke(PCS + 100, 0x2640)
    poke(PCS + 104, 0x0C60)
    poke(PCS + 108, 0x4C80)
    poke(BPTS + 4, 100)                                      # a row, two, three, four at once
    poke(BPTS + 8, 300)
    poke(BPTS + 12, 500)
    poke(BPTS + 16, 800)
    poke(BKICK + 4, -1)                                      # a turn against a wall: tried a step aside
    poke(BKICK + 8, 1)
    poke(BKICK + 12, -2)
    poke(BKICK + 16, 2)
    return 0


def bmask(p, r):
    return peek(PCS + (p * 4 + r) * 4)


def bfits(p, r, x, y):
    m = bmask(p, r)
    i = 0
    while i < 16:
        if (m >> (15 - i)) & 1:
            cx = x + i % 4
            cy = y + i // 4
            if cx < 0 or cx >= 10 or cy >= 20:
                return 0
            if cy >= 0 and peek8(BRD + cy * 10 + cx) != 0:
                return 0
        i = i + 1
    return 1


def bnew():
    global BSC, BLN, BRUN, BOVER, BNEXT, BGT
    i = 0
    while i < 200:
        poke8(BRD + i, 0)
        i = i + 1
    BSC = 0
    BLN = 0
    BOVER = 0
    BGT = 0
    BNEXT = rnd(7)
    BRUN = 1
    bspawn()
    return 1


def bspawn():
    global BP, BR, BX, BY, BNEXT, BRUN, BOVER, BBEST
    BP = BNEXT
    BNEXT = rnd(7)
    BR = 0
    BX = 3
    BY = 0
    if bfits(BP, BR, BX, BY) == 0:
        BRUN = 0
        BOVER = 1
        if BSC > BBEST:
            BBEST = BSC
        vibrate(300)
    return 0


def blevel():
    return 1 + BLN // 10


def block():
    # the piece set down; full rows taken away; the next piece
    global BSC, BLN
    m = bmask(BP, BR)
    i = 0
    while i < 16:
        if (m >> (15 - i)) & 1:
            cy = BY + i // 4
            if cy >= 0:
                poke8(BRD + cy * 10 + BX + i % 4, BP + 1)
        i = i + 1
    n = 0
    r = 19
    while r >= 0:
        full = 1
        c = 0
        while c < 10:
            if peek8(BRD + r * 10 + c) == 0:
                full = 0
            c = c + 1
        if full == 1:
            n = n + 1
            q = r
            while q > 0:
                c = 0
                while c < 10:
                    poke8(BRD + q * 10 + c, peek8(BRD + (q - 1) * 10 + c))
                    c = c + 1
                q = q - 1
            c = 0
            while c < 10:
                poke8(BRD + c, 0)
                c = c + 1
        else:
            r = r - 1
    if n > 0:
        BSC = BSC + peek(BPTS + n * 4) * blevel()
        BLN = BLN + n
        vibrate(40 * n)
    bspawn()
    return 1


def bmove(d):
    global BX
    if BRUN == 1 and bfits(BP, BR, BX + d, BY) == 1:
        BX = BX + d
    return 1


def brot():
    global BR, BX
    if BRUN != 1:
        return 0
    nr = (BR + 1) % 4
    k = 0
    while k < 5:
        d = peek(BKICK + k * 4)
        if bfits(BP, nr, BX + d, BY) == 1:
            BR = nr
            BX = BX + d
            return 1
        k = k + 1
    return 1


def bdown():
    global BY
    if BRUN != 1:
        return 0
    if bfits(BP, BR, BX, BY + 1) == 1:
        BY = BY + 1
        return 1
    block()
    return 0


def bdrop():
    global BSC
    while BRUN == 1 and bdown() == 1:
        BSC = BSC + 2
    return 1


def bspeed():
    s = 22 - blevel() * 2
    if s < 3:
        s = 3
    return s


def pcol(k):
    c = th(2 + k % 4)
    if k >= 4:
        c = lerpc(c, 0xFFFFFF, 2, 5)
    return c


def bpiece(p, r, x0, y0, cs, al):
    m = bmask(p, r)
    i = 0
    while i < 16:
        if (m >> (15 - i)) & 1:
            glass(x0 + (i % 4) * cs + 1, y0 + (i // 4) * cs + 1, cs - 2, cs - 2, cs // 5, pcol(p), al, 0)
        i = i + 1
    return 0


def bgeo():
    # the well: upright cells of 30 at the left, sideways cells of 22 in the middle
    global BX0, BY0, BCS
    if LAND == 1:
        BCS = 22
        BX0 = 317
        BY0 = 26
    else:
        BCS = 30
        BX0 = 20
        BY0 = 108
    return 0


def blocks():
    bgeo()
    box(0, 0, W, H, scr(th(0)))
    sx = 340
    sy = 270
    nx = 340
    ny = 130
    if LAND == 1:
        sx = 40
        sy = 130
        nx = 600
        ny = 60
        tclear()
        tput("< Games")
        tdraw(0, 20, 40, 0, th(2), 256, 0)
        tclear()
        tput("Blocks")
        tdraw(1, 40, 90, 0, th(6), 256, 0)
    else:
        header("Blocks", "< Home")
    glass(BX0 - 4, BY0 - 4, 10 * BCS + 8, 20 * BCS + 8, 10, th(1), 256, 0)
    i = 0
    while i < 200:
        v = peek8(BRD + i)
        if v != 0:
            glass(BX0 + (i % 10) * BCS + 1, BY0 + (i // 10) * BCS + 1, BCS - 2, BCS - 2, BCS // 5, pcol(v - 1), 256, 0)
        i = i + 1
    if BRUN != 0:
        gy = BY
        while bfits(BP, BR, BX, gy + 1) == 1:
            gy = gy + 1
        if gy > BY:
            bpiece(BP, BR, BX0 + BX * BCS, BY0 + gy * BCS, BCS, 60)   # where it will land
        bpiece(BP, BR, BX0 + BX * BCS, BY0 + BY * BCS, BCS, 256)
    tclear()
    tput("Next")
    tdraw(2, nx, ny, 0, th(7), 256, 0)
    bpiece(BNEXT, 0, nx, ny + 12, 22, 256)
    k = 0
    while k < 4:
        tclear()
        tput(nth("Score|Lines|Level|Best|", k))
        tdraw(2, sx, sy + k * 80, 0, th(7), 256, 0)
        tclear()
        if k == 0:
            tnum(BSC, 0)
        if k == 1:
            tnum(BLN, 0)
        if k == 2:
            tnum(blevel(), 0)
        if k == 3:
            tnum(BBEST, 0)
        tdraw(0, sx, sy + 30 + k * 80, 0, th(6), 256, 0)
        k = k + 1
    if LAND == 1:
        k = 0
        while k < 4:
            tclear()
            tput(nth("D-pad: move, down: fall|cross, triangle: turn|square: drop|Back: the game menu|", k))
            tdraw(2, nx, 200 + k * 28, 0, th(7), 256, 0)
            k = k + 1
        lastkey(700, 400)
    else:
        button(16, 724, 104, 58, "<", th(1), th(6))
        button(128, 724, 104, 58, "Turn", th(1), th(6))
        button(240, 724, 104, 58, ">", th(1), th(6))
        button(352, 724, 112, 58, "Drop", th(1), th(6))
        lastkey(W // 2, 812)
    if BRUN != 1:
        cx = BX0 + 5 * BCS
        cy = BY0 + 10 * BCS
        glass(cx - 130, cy - 60, 260, 120, 24, 0x000000, 180, 0)
        tclear()
        if BOVER == 1:
            tput("Game over")
        elif BRUN == 2:
            tput("Paused")
        else:
            tput("Blocks")
        tdraw(1, cx, cy - 10, 1, 0xFFFFFF, 256, 0)
        tclear()
        if LAND == 1:
            tput("tap, or cross, to play")
        else:
            tput("tap to play")
        tdraw(2, cx, cy + 24, 1, 0xC7C7CC, 256, 0)
    return 0


def blockstap(x, y):
    global BRUN
    bgeo()
    if (LAND == 0 and y < 100) or (LAND == 1 and y < 64 and x < 200):
        if BRUN == 1:
            BRUN = 2
        return gameback()
    if BRUN == 0:
        return bnew()
    if BRUN == 2:
        BRUN = 1
        return 1
    if LAND == 0 and y >= 724 and y < 782:
        if x < 124:
            return bmove(-1)
        if x < 236:
            return brot()
        if x < 348:
            return bmove(1)
        return bdrop()
    if x >= BX0 and x < BX0 + 10 * BCS and y >= BY0 and y < BY0 + 20 * BCS:
        return brot()                                        # a tap on the well turns the piece
    return 0


# ---- the games' fingers and keys -----------------------------------------------------------------------------------

def gamemove():
    # the finger moving on a game: every 40 points of it is one step (Snake turns, Blocks moves / falls)
    global GAX, GAY, GDT, GSW
    if GDT != DOWNT:
        GDT = DOWNT
        GAX = DX
        GAY = DY
        GSW = 0
    if LAND == 0 and DY > H - 60:
        return 0
    ddx = CX - GAX
    ddy = CY - GAY
    if iabs(ddx) < 40 and iabs(ddy) < 40:
        return 0
    GSW = 1
    GAX = CX
    GAY = CY
    if PAGE == P_SNAKE:
        if SRUN != 1:
            return 0
        if iabs(ddx) > iabs(ddy):
            if ddx > 0:
                return snakedir(1)
            return snakedir(3)
        if ddy > 0:
            return snakedir(2)
        return snakedir(0)
    if PAGE == P_BLOCKS and BRUN == 1:
        if iabs(ddx) > iabs(ddy):
            if ddx > 0:
                return bmove(1)
            return bmove(-1)
        if ddy > 0:
            return bdown()
        return brot()
    return 0


def gamekey(code):
    # the PLAY's own game keys: the D-pad 103 up, 108 down, 105 left, 106 right, cross 304, square 307, triangle 308
    global GKEY, SRUN, BRUN
    GKEY = code
    if PAGE == P_SNAKE:
        if SRUN != 1:
            if code != 103 and code != 108 and code != 105 and code != 106:
                if SRUN == 0:
                    return snakenew()
                SRUN = 1
            return 1
        if code == 103:
            return snakedir(0)
        if code == 106:
            return snakedir(1)
        if code == 108:
            return snakedir(2)
        if code == 105:
            return snakedir(3)
        return 1
    if BRUN != 1:
        if code != 103 and code != 108 and code != 105 and code != 106:
            if BRUN == 0:
                return bnew()
            BRUN = 1
        return 1
    if code == 105:
        return bmove(-1)
    if code == 106:
        return bmove(1)
    if code == 108:
        return bdown()
    if code == 103 or code == 304 or code == 308:            # up, cross, triangle: turn; square and the rest: drop
        return brot()
    return bdrop()


# ---- the slide: the game menu (M0.9.54) ----------------------------------------------------------------------------
# The PLAY's gamepad slides out: the phone is held sideways, and NinuxOS turns into a menu of its own for the D-pad -
# categories across, their items down (as the PSP's), in the theme's colours. The slide closed: back to the phone.

def landpage():
    if LAND == 1 and (PAGE == P_XMB or PAGE == P_SNAKE or PAGE == P_BLOCKS):
        return 1
    return 0


def landdraw(real):
    # the page made sideways (854 x 480) in LBUF with the same drawing as everywhere, then turned onto the screen
    global W, H, FB, LINE, CR, WLAST, WGAP
    t0 = msnow()
    pw = W
    ph = H
    pl = LINE
    W = ph
    H = pw
    FB = LBUF
    LINE = ph * 4
    CR = ph
    if PAGE == P_XMB:
        xmb()
    if PAGE == P_SNAKE:
        snake()
    if PAGE == P_BLOCKS:
        blocks()
    if TOASTT > 0:
        tclear()
        tput(TOASTB)
        tw = twidth(0) + 40
        glass(W // 2 - tw // 2, H - 110, tw, 50, 25, 0x2C2C2E, 245, 0)
        tdraw(0, W // 2, H - 78, 1, 0xFFFFFF, 256, 0)
    W = pw
    H = ph
    LINE = pl
    FB = real
    CR = pw
    ly = 0
    while ly < pw:
        src = LBUF + ly * ph * 4
        e = src + ph * 4
        if XSIDE == 0:
            dst = FB + (pw - 1 - ly) * 4                     # the phone's top to the left
            st = LINE
        else:
            dst = FB + (ph - 1) * LINE + ly * 4              # the phone's top to the right
            st = 0 - LINE
        while src < e:
            poke(dst, peek(src))
            src = src + 4
            dst = dst + st
        ly = ly + 1
    WLAST = msnow()
    WGAP = (WLAST - t0) * 2                                  # the waves never take more than a third of the time
    if WGAP < 100:
        WGAP = 100
    return 0


def slideset(o):
    # the slide (the gamepad) out: the game menu; in: the phone
    global LAND, SLOPEN
    SLOPEN = o
    if CAL < 2:
        return 0
    if o == 1 and PAGE != P_XMB and landpage() == 0:
        if SLEEP == 1:
            wake()
        if ROT != 0:
            edclose()
        return goto(P_XMB)
    if o == 0 and LAND == 1:
        return goto(1)
    return 0


def xmbn(c):
    return peek8(XMBN + c)


def xmbtext(c, i, sub):
    # the title (sub 0) or the line under it (sub 1) of item i of category c, into TB
    tclear()
    if c == 0:
        if sub == 0:
            tput(nth("Theme|Wallpaper|Turn the picture over|Turn the D-pad|Page slides|The phone's senses|", i))
        elif i == 0:
            tput(nth(THN, THEME))
        elif i == 1:
            if WALL < 0:
                tput("none - the theme's own colour")
            else:
                tput("wallpaper ")
                tnum(WALL + 1, 0)
                tput(" of ")
                tnum(NTH * 2, 0)
        elif i == 2:
            tput("if this menu stands on its head")
        elif i == 3:
            tput("if up does not go up: a quarter turn each time (")
            tnum(DROTA, 0)
            tput(")")
        elif i == 4:
            if TRON == 1:
                tput("on - pages slide in and settle")
            else:
                tput("off - pages change at once")
        else:
            tput("the sound, the keys, the slide (turn the phone upright)")
    if c == 1:
        if i < 3:
            if sub == 0:
                tput(nth(TNAMES, i))
            else:
                tput(nth(TBY, i))
                if TRK == i and peek8(VARS + 12) == 1:
                    tput(" - playing")
        elif sub == 0:
            tput("Stop")
        else:
            tput("PyNamp")
    if c == 2:
        if sub == 0:
            tput(nth("Snake|Blocks|PlayStation games|A jumping game|", i))
        elif i == 0:
            tput("best ")
            tnum(SBEST, 0)
        elif i == 1:
            tput("best ")
            tnum(BBEST, 0)
        elif i == 2:
            tput("coming: the SD card first, then the emulator")
        else:
            tput("coming")
    if c == 3:
        if sub == 0:
            tput("The phone's home screen")
        else:
            tput("closing the slide does the same")
    return 0


def xicon(c, x, y, s, col):
    # a category's tile with a plain sign on it
    glass(x - s // 2, y - s // 2, s, s, s // 4, col, 256, 0)
    d = th(0)
    if c == 0:
        glass(x - s // 4, y - s // 4, s // 2, s // 2, s // 4, d, 256, 0)          # a ring: the settings
        glass(x - s // 10, y - s // 10, s // 5, s // 5, s // 10, col, 256, 0)
    if c == 1:
        glass(x - s // 4, y + s // 12, s // 4, s // 4, s // 8, d, 256, 0)          # a note: the music
        glass(x - s // 30, y - s // 4, s // 14 + 1, s // 3 + s // 10, 0, d, 256, 0)
    if c == 2:
        glass(x - s // 3, y - s // 7, s * 2 // 3, s * 2 // 7, s // 7, d, 256, 0)  # a pad: the games
        glass(x - s // 5, y - s // 20, s // 10, s // 10, s // 20, col, 256, 0)
        glass(x + s // 10, y - s // 20, s // 10, s // 10, s // 20, col, 256, 0)
    if c == 3:
        glass(x - s // 7, y - s // 4, s * 2 // 7, s // 2, s // 14, d, 256, 0)     # a phone: the phone
        glass(x - s // 10, y - s // 5, s // 5, s // 3, s // 20, col, 256, 0)
    return 0


def xmb():
    global XBGK, FB
    if XBGK != THEME:                                        # the gradient made once for the theme, kept
        keep = FB
        FB = XBG
        c0 = th(0)
        c1 = lerpc(th(0), th(2), 1, 4)
        y = 0
        while y < H:
            box(0, y, W, 1, scr(lerpc(c0, c1, y, H)))
            y = y + 1
        FB = keep
        XBGK = THEME
    rows(FB, LINE, XBG, W * 4, W * 4, H)
    x = 0
    while x < W:                                              # the wave
        s = sine((x // 3 + WPH) & 255)
        glass(x, 330 + s * 34 // 32000, 4, 22, 0, th(3), 34, 0)
        glass(x, 338 + sine((x // 2 + WPH * 2 + 60) & 255) * 22 // 32000, 4, 10, 0, th(6), 22, 0)
        x = x + 4
    tclear()
    tput("NinuxOS")
    tdraw(1, 24, 38, 0, th(6), 256, 0)
    value(1, 0)
    tput("    ")
    b = battery()
    if b >= 0:
        tnum(b, 0)
        tput("%")
    tdraw(0, W - 24, 38, 2, th(6), 256, 0)
    k = 0
    while k < 4:
        cx = 150 + (k - XC) * 150
        if k == XC:
            xicon(k, cx, 120, 80, th(2 + k % 4))
        else:
            xicon(k, cx, 120, 56, lerpc(th(2 + k % 4), th(0), 2, 5))
        k = k + 1
    tclear()
    tput(nth("Settings|Music|Games|Phone|", XC))
    tdraw(1, 150, 186, 1, th(6), 256, 0)
    n = xmbn(XC)
    sel = peek8(XIS + XC)
    i = sel
    while i < n and i < sel + 4:
        yy = 214 + (i - sel) * 62
        if i == sel:
            glass(96, yy - 6, 620, 60, 16, th(1), 170, 0)
            glass(116, yy + 6, 36, 36, 10, th(2 + XC % 4), 256, 0)
        else:
            glass(122, yy + 12, 24, 24, 8, lerpc(th(2 + XC % 4), th(0), 1, 2), 256, 0)
        xmbtext(XC, i, 0)
        col = th(7)
        if i == sel:
            col = th(6)
        tdraw(0, 170, yy + 20, 0, col, 256, 0)
        if i == sel:
            xmbtext(XC, i, 1)
            tdraw(2, 170, yy + 42, 0, th(7), 256, 0)
        i = i + 1
    tclear()
    tput("D-pad: move    cross: open    Back: the phone")
    tdraw(2, W // 2, H - 12, 1, th(7), 256, 0)
    return 0


def xmbgo():
    # the chosen item done
    global THEME, WALL, XSIDE, BACKTO, DROTA, TRON
    i = peek8(XIS + XC)
    if XC == 0:
        if i == 0:
            THEME = (THEME + 1) % NTH
            prefsave()
        if i == 1:
            WALL = WALL + 1
            if WALL >= NTH * 2:
                WALL = -1
            prefsave()
        if i == 2:
            XSIDE = 1 - XSIDE
            prefsave()
        if i == 3:
            DROTA = (DROTA + 1) % 4
            prefsave()
        if i == 4:
            TRON = 1 - TRON
            prefsave()
        if i == 5:
            goto(P_DIAG)
            BACKTO = P_XMB
        return 1
    if XC == 1:
        if i < 3:
            track(i)
            poke8(VARS + 12, 1)
            tune(i)
        else:
            poke8(VARS + 12, 0)
            stopsound()
        return 1
    if XC == 2:
        if i == 0:
            return goto(P_SNAKE)
        if i == 1:
            return goto(P_BLOCKS)
        return toast("Not yet - it comes after the SD card")
    return goto(1)


def xmbkey(code):
    global XC, WVEL
    WVEL = WVEL + 40
    if WVEL > 200:
        WVEL = 200
    i = peek8(XIS + XC)
    if code == 105 and XC > 0:
        XC = XC - 1
    elif code == 106 and XC < 3:
        XC = XC + 1
    elif code == 103 and i > 0:
        poke8(XIS + XC, i - 1)
    elif code == 108 and i < xmbn(XC) - 1:
        poke8(XIS + XC, i + 1)
    elif code == 304 or code == 28 or code == 232 or code == 353:
        return xmbgo()
    return 1


def xmbfinger(dx, dy):
    global XC
    if iabs(dx) > 60 and iabs(dx) > iabs(dy):
        if dx < 0:
            return xmbkey(106)
        return xmbkey(105)
    if iabs(dy) > 40:
        if dy < 0:
            return xmbkey(108)
        return xmbkey(103)
    if UY < 196:
        k = XC + (UX - 75) // 150 - 0
        if UX < 75:
            k = XC - 1 - (75 - UX) // 150
        if k >= 0 and k < 4:
            XC = k
        return 1
    if UY >= 208:
        sel = peek8(XIS + XC)
        i = sel + (UY - 208) // 62
        if i == sel:
            return xmbgo()
        if i < xmbn(XC):
            poke8(XIS + XC, i)
        return 1
    return 0


# ---- the sound's volume through ALSA's controls (M0.9.54) ----------------------------------------------------------

def mput(t):
    k = nlen(MIXP)
    i = 0
    while peek8(t + i) != 0 and k < 990:
        poke8(MIXP + k, peek8(t + i))
        k = k + 1
        i = i + 1
    poke8(MIXP + k, 0)
    return 0


def mnum(n):
    mput(numtext(n, 0))
    return 0


def mixset(fd, id, sess, dev):
    # one control: what it is (its count of values, its least and most), then set to its most - a stream's or a
    # device's volume (two values: whose, how loud) gets the session or the device first
    i = 0
    while i < 272:
        poke8(MXI + i, 0)
        i = i + 1
    i = 0
    while i < 64:
        poke8(MXI + i, peek8(id + i))
        i = i + 1
    ri = sys(54, fd, -1055894255, MXI)                       # SNDRV_CTL_IOCTL_ELEM_INFO
    cnt = peek(MXI + 72)
    lo = peek(MXI + 80)
    mx = peek(MXI + 84)
    if ri < 0 or mx <= 0 or mx > 100000:
        mx = 100
    nm = id + 16
    mput(" | ")
    mput(nm)
    mput(" (")
    mnum(cnt)
    mput(": ")
    mnum(lo)
    mput("..")
    mnum(mx)
    mput(")")
    pair = 0
    if has(nm, "stream") == 1 or has(nm, "device") == 1 or nlen(nm) == 6:
        pair = 1                                             # "Volume", "Stream Volume", "Device_Volume"
    off = 72
    tries = 0
    r = -25
    while tries < 2 and r == -25:
        i = 0
        while i < 720:
            poke8(MXV + i, 0)
            i = i + 1
        i = 0
        while i < 64:
            poke8(MXV + i, peek8(id + i))
            i = i + 1
        if pair == 1 and cnt >= 2:
            first = sess
            if has(nm, "device") == 1:
                first = dev
            poke(MXV + off, first)
            poke(MXV + off + 4, mx)
            if cnt == 3:
                poke(MXV + off + 8, 1)                       # msm7kv2's "Volume": session, volume, factor
        else:
            k = 0
            while k < cnt and k < 8:
                poke(MXV + off + k * 4, mx)
                k = k + 1
        if tries == 0:
            r = sys(54, fd, -1027058413, MXV)                # SNDRV_CTL_IOCTL_ELEM_WRITE (a value of 712 bytes)
        else:
            r = sys(54, fd, -1027320557, MXV)                # (708: a kernel that packs the union by 4)
        off = 68
        tries = tries + 1
    mput(" set ")
    mnum(r)
    return r


def mroute(fd, id, sess, dev):
    r = -25
    tries = 0
    off = 72
    while tries < 2 and r == -25:
        i = 0
        while i < 720:
            poke8(MXV + i, 0)
            i = i + 1
        i = 0
        while i < 64:
            poke8(MXV + i, peek8(id + i))
            i = i + 1
        poke(MXV + off, sess)
        poke(MXV + off + 4, dev)
        poke(MXV + off + 8, 1)
        if tries == 0:
            r = sys(54, fd, -1027058413, MXV)
        else:
            r = sys(54, fd, -1027320557, MXV)
        off = 68
        tries = tries + 1
    mput(" | Stream (")
    mnum(sess)
    mput(", ")
    mnum(dev)
    mput(", 1) ")
    mnum(r)
    return r


def mixer(sess, dev):
    # Android's audio layer for the 7x30 sets each stream's volume and the device's through ALSA's controls
    # (/dev/snd/controlC0) - never set, a stream may play at volume 0: the owner hears nothing though all starts.
    # Every control with "volume" in its name (not the voice's, the microphone's or the recording's) is set to its
    # most, and all the controls' names are written (the senses page shows them)
    global MXIDS
    poke8(MIXP, 0)
    mput("mixer: ")
    fd = sys(5, "/dev/snd/controlC0", 2, 0)
    if fd < 0:
        sys(39, "/dev/snd", 493, 0)
        fd = mkmisc("/dev/snd/controlC0", "/sys/class/sound/controlC0/dev")
    if fd < 0:
        mput("no /dev/snd/controlC0 (")
        mnum(fd)
        mput(")")
        return 0
    i = 0
    while i < 72:
        poke8(MXL + i, 0)
        i = i + 1
    r = sys(54, fd, -1069001456, MXL)                        # SNDRV_CTL_IOCTL_ELEM_LIST: first the count
    if r < 0:
        mput("the controls could not be counted (")
        mnum(r)
        mput(")")
        sys(6, fd, 0, 0)
        return 0
    n = peek(MXL + 12)
    if n > 200:
        n = 200
    if MXIDS == 0:
        MXIDS = sys6(192, 0, 12800, 3, 34, -1, 0)
    poke(MXL, 0)
    poke(MXL + 4, n)
    poke(MXL + 16, MXIDS)
    sys(54, fd, -1069001456, MXL)
    used = peek(MXL + 8)
    if used > n:
        used = n
    mnum(used)
    mput(" controls")
    k = 0
    while k < used:
        nm = MXIDS + k * 64 + 16
        if has(nm, "volume") == 1 and has(nm, "voice") == 0 and has(nm, "mic") == 0 and has(nm, "tx") == 0 and has(nm, "rec") == 0:
            mixset(fd, MXIDS + k * 64, sess, dev)
        k = k + 1
    k = 0
    while k < used:                                          # the stream routed again, now that it runs: ALSA's
        nm = MXIDS + k * 64 + 16                             # "Stream" (session, device, 1) tells the stream its
        if nlen(nm) == 6 and has(nm, "stream") == 1:         # device is ready (DEV_RDY) - the driver joins a
            mroute(fd, MXIDS + k * 64, sess, dev)            # stream to the speaker only when it is running
        k = k + 1
    poke(ROUTEB, 2)
    poke(ROUTEB + 4, sess)
    poke(ROUTEB + 8, dev)
    mput(" | route again ")
    mnum(sys(54, CTLFD, 1074553112, ROUTEB))                 # and the ioctl's way too
    mput(" | all:")
    k = 0
    while k < used:
        mput(" ")
        mput(MXIDS + k * 64 + 16)
        k = k + 1
    sys(6, fd, 0, 0)
    return 1

# ---- the SD card: found, named, read - nothing written (M0.9.54) ----------------------------------------------------

def cpath(suffix):
    # CPATH: /sys/block/<the card> + suffix
    pcopy(CPATH, "/sys/block/")
    i = nlen(CPATH)
    k = 0
    while peek8(CARDN + k) != 0:
        poke8(CPATH + i, peek8(CARDN + k))
        i = i + 1
        k = k + 1
    poke8(CPATH + i, 0)
    pcopy(CPATH + i, suffix)
    return CPATH


def cardline(dst, suffix, most):
    # the first line of a sysfs file of the card into dst
    poke8(dst, 0)
    if readfile(cpath(suffix)) <= 0:
        return 0
    i = 0
    while i < most and peek8(FBUF + i) != 10 and peek8(FBUF + i) != 0:
        poke8(dst + i, peek8(FBUF + i))
        i = i + 1
    poke8(dst + i, 0)
    return i


def cardseek(fd, sector):
    # to a sector of the card (a 128 GB card is past what a 32-bit offset reaches: _llseek)
    return sys6(140, fd, sector >> 23, sector << 9, LLRES, 0, 0)


def fsname(p):
    # what file system a boot sector at p is
    if peek8(p + 4) == 88 and peek8(p + 5) == 70 and peek8(p + 6) == 65 and peek8(p + 7) == 84 and peek8(p + 8) == 32:
        return pcopy(CARDFS, "exFAT")
    if peek8(p + 3) == 78 and peek8(p + 4) == 84 and peek8(p + 5) == 70 and peek8(p + 6) == 83:
        return pcopy(CARDFS, "NTFS")
    if peek8(p + 82) == 70 and peek8(p + 83) == 65 and peek8(p + 84) == 84 and peek8(p + 85) == 51:
        return pcopy(CARDFS, "FAT32")
    if peek8(p + 54) == 70 and peek8(p + 55) == 65 and peek8(p + 56) == 84:
        return pcopy(CARDFS, "FAT (12/16)")
    if peek8(p + 1080) == 83 and peek8(p + 1081) == 239:
        return pcopy(CARDFS, "ext2/3/4 (Linux)")
    return pcopy(CARDFS, "no file system known")


def cardfind():
    # /sys/block: the first mmcblk whose device is an SD card; its node made (as the kernel numbers it - the old
    # probe guessed the number and got ENXIO), opened READ ONLY; its partition table and file system read
    global CARDS, CARDSZ, CARDMAJ, CARDMIN, CBUF2, CPST, CPSZ, CPTY, CPN
    CARDS = 1
    if CBUF2 == 0:
        CBUF2 = sys6(192, 0, 65536, 3, 34, -1, 0)
    fd = sys(5, "/sys/block", 16384, 0)
    if fd < 0:
        return 0
    n = sys(217, fd, CBUF2, 8192)
    sys(6, fd, 0, 0)
    o = 0
    got = 0
    while o < n and got < 2:
        rl = peek8(CBUF2 + o + 16) | (peek8(CBUF2 + o + 17) << 8)
        nm = CBUF2 + o + 19
        if peek8(nm) == 109 and peek8(nm + 1) == 109 and peek8(nm + 2) == 99:      # mmc...
            pcopy(CARDN, nm)
            cardline(CARDTY, "/device/type", 8)
            got = 1
            if has(CARDTY, "sd") == 1 and nlen(CARDTY) == 2:
                got = 2
        if rl <= 0:
            o = n
        o = o + rl
    if got == 0:
        return 0
    CARDS = 2
    cardline(CARDNM, "/device/name", 12)
    if readfile(cpath("/size")) > 0:
        CARDSZ = numat(FBUF)                                 # in sectors of 512 (a 128 GB card: 250 million)
    if readfile(cpath("/dev")) <= 0:
        return 0
    CARDMAJ = numat(FBUF)
    i = 0
    while peek8(FBUF + i) != 58 and peek8(FBUF + i) != 0:
        i = i + 1
    CARDMIN = numat(FBUF + i + 1)
    sys(39, "/dev/block", 493, 0)
    pcopy(CARDP, "/dev/block/")
    pcopy(CARDP + 11, CARDN)
    sys(14, CARDP, 24960, CARDMAJ * 256 + CARDMIN)          # mknod, a block device (rw for root)
    fd = sys(5, CARDP, 0, 0)                                 # O_RDONLY: nothing is ever written to the card here
    if fd < 0:
        CARDS = 3
        return 0
    r = sys(3, fd, CBUF2, 4096)
    if r < 512:
        CARDS = 4
        sys(6, fd, 0, 0)
        return 0
    CARDS = 5
    st = 0
    if peek8(CBUF2 + 510) == 85 and peek8(CBUF2 + 511) == 170 and peek8(CBUF2 + 450) != 0:
        st = peek8(CBUF2 + 454) | (peek8(CBUF2 + 455) << 8) | (peek8(CBUF2 + 456) << 16) | (peek8(CBUF2 + 457) << 24)
        CPSZ = peek8(CBUF2 + 458) | (peek8(CBUF2 + 459) << 8) | (peek8(CBUF2 + 460) << 16) | (peek8(CBUF2 + 461) << 24)
        CPTY = peek8(CBUF2 + 450)
        CPN = 0
        k = 0
        while k < 4:
            if peek8(CBUF2 + 450 + k * 16) != 0:
                CPN = CPN + 1
            k = k + 1
    if st > 0 and cardseek(fd, st) >= 0 and sys(3, fd, CBUF2, 4096) >= 512:
        fsname(CBUF2)
        k = 0
        while k < 16:
            poke8(CBOOT + k, peek8(CBUF2 + k))
            k = k + 1
        CARDS = 6
        CPST = st
    else:
        cardseek(fd, 0)
        sys(3, fd, CBUF2, 4096)
        fsname(CBUF2)
    sys(6, fd, 0, 0)
    return 1


def cardspeed():
    # 16 MB read from the card's start, timed (the Bench's fourth line)
    global CARDMB
    if CARDS < 5:
        return 0
    fd = sys(5, CARDP, 0, 0)
    if fd < 0:
        return 0
    t0 = msnow()
    k = 0
    while k < 256:
        if sys(3, fd, CBUF2, 65536) <= 0:
            k = 256
        k = k + 1
    t = msnow() - t0
    sys(6, fd, 0, 0)
    if t < 1:
        t = 1
    CARDMB = 16 * 1000 // t
    return 1


def cardtext():
    # one line about the card into TB
    tclear()
    tput("The card: ")
    if CARDS <= 1:
        tput("none seen in /sys/block (no mmcblk)")
        return 0
    tput(CARDN)
    tput(" ")
    tput(CARDTY)
    tput(" ")
    tput(CARDNM)
    if CARDSZ != 0:
        tput(", ")
        tnum(CARDSZ // 2097152, 0)
        tput(" GB")
    if CARDS == 3:
        tput(" - would not open")
    if CARDS == 4:
        tput(" - would not read")
    return 0


def cardtext2():
    tclear()
    if CARDS < 5:
        tput("    (the node ")
        tnum(CARDMAJ, 0)
        tput(":")
        tnum(CARDMIN, 0)
        tput(")")
        return 0
    tput("    holds: ")
    tput(CARDFS)
    if CARDS == 6:
        tput(", partition 1 from sector ")
        tnum(CPST, 0)
    return 0


def hex2(v):
    tput(nth("0|1|2|3|4|5|6|7|8|9|a|b|c|d|e|f|", (v >> 4) & 15))
    tput(nth("0|1|2|3|4|5|6|7|8|9|a|b|c|d|e|f|", v & 15))
    return 0


def cardtext3(k):
    # the card's partitions (k 0) and its first partition's first bytes (k 1)
    tclear()
    if CARDS != 6:
        return 0
    tput("    ")
    if k == 0:
        tnum(CPN, 0)
        tput(" partition(s); 1: type ")
        hex2(CPTY)
        tput(", ")
        tnum(CPSZ // 2097152, 0)
        tput(" GB; free after it: ")
        f = CARDSZ - CPST - CPSZ
        if f < 0:
            f = 0
        tnum(f // 2048, 0)
        tput(" MB")
        return 0
    tput("its start: ")
    i = 0
    while i < 16:
        hex2(peek8(CBOOT + i))
        tput(" ")
        i = i + 1
    return 0



# ---- the calendar's events (M0.9.54) ---------------------------------------------------------------------------------
# up to 16: each 64 bytes - its day (days since 1 January 1970), its minute of the day, its sound, rung, its name

def evat(i):
    return EVD + 64 + i * 64


def evsave():
    fd = sys(5, "/events.dat", 577, 420)
    if fd >= 0:
        sys(4, fd, EVD, 64 + 16 * 64)
        sys(6, fd, 0, 0)
    return 0


def evload():
    fd = sys(5, "/events.dat", 0, 0)
    if fd >= 0:
        sys(3, fd, EVD, 64 + 16 * 64)
        sys(6, fd, 0, 0)
    return 0


def evkey(i):
    return peek(evat(i)) * 1440 + peek(evat(i) + 4)


def evswap(a, b):
    k = 0
    while k < 64:
        poke8(EVTMP + k, peek8(evat(a) + k))
        poke8(evat(a) + k, peek8(evat(b) + k))
        poke8(evat(b) + k, peek8(EVTMP + k))
        k = k + 1
    return 0


def evsort():
    # in time order; EVI follows its event
    global EVI
    n = peek(EVD)
    i = 1
    while i < n:
        j = i
        while j > 0 and evkey(j) < evkey(j - 1):
            evswap(j, j - 1)
            if EVI == j:
                EVI = j - 1
            elif EVI == j - 1:
                EVI = j
            j = j - 1
        i = i + 1
    return 0


def evadd(day):
    global EVI
    n = peek(EVD)
    if n >= 16:
        toast("Sixteen events are the most for now")
        return 1
    t = now()
    if day < 0:
        day = t // 86400
    e = evat(n)
    i = 0
    while i < 64:
        poke8(e + i, 0)
        i = i + 1
    poke(e, day)
    m = ((t // 60) % 1440) // 60 * 60 + 60                   # the next whole hour
    if m >= 1440:
        m = 1380
    poke(e + 4, m)
    pcopy(e + 16, "Event")
    poke(EVD, n + 1)
    EVI = n
    evsave()
    return goto(P_EVSET)


def evdel(i):
    n = peek(EVD)
    while i < n - 1:
        evswap(i, i + 1)
        i = i + 1
    poke(EVD, n - 1)
    evsave()
    cast("Event deleted")
    return 1


def evdate(day):
    # "Wed 2 Dec" into TB (added)
    c = civil(day)
    tput(nth(SDAYS, day % 7))
    tput(" ")
    tnum(c % 100, 0)
    tput(" ")
    tput(nth(SMONS, (c // 100) % 100 - 1))
    return 0


def evtime(m):
    tnum(m // 60, 0)
    tput(":")
    tnum(m % 60, 1)
    return 0


def evlist(top):
    # the events under the month: when, what, its sound - the past ones dimmed
    k = anchor(2)
    if k < 0:
        return 0
    x = slot(k, 2)
    y = slot(k, 3)
    if top > 0 and y >= top:
        y = y - SCROLL
    n = peek(EVD)
    if n == 0:
        tclear()
        tput("No events - + New Event, or tap a day")
        tdraw(2, W // 2, y + 40, 1, 0x8E8E93, 256, top)
        return 0
    nowk = (now() // 60)
    i = 0
    while i < n and i < 5:
        ry = y + i * 84
        e = evat(i)
        past = 0
        if peek(e) * 1440 + peek(e + 4) < nowk:
            past = 1
        glass(x, ry, 430, 76, 16, 0x1C1C1E, 256, top)
        glass(x + 14, ry + 14, 6, 48, 3, 0xFF3B30 - past * 0x700000, 256, top)
        tclear()
        evdate(peek(e))
        tput("   ")
        evtime(peek(e + 4))
        col = 0xFFFFFF
        if past == 1:
            col = 0x8E8E93
        tdraw(0, x + 32, ry + 32, 0, col, 256, top)
        tclear()
        tput(e + 16)
        tput(" - ")
        tput(nth(EVSND, peek8(e + 8)))
        if past == 1:
            tput(" (past)")
        tdraw(2, x + 32, ry + 58, 0, 0x8E8E93, 256, top)
        i = i + 1
    return 0


def caldots(top):
    # a dot under every day of this month that has an event
    c = civil(now() // 86400)
    d1 = daysof(c // 10000, (c // 100) % 100, 1)
    n = peek(EVD)
    first = pagedata(3)
    i = first
    while i < first + pagedata(4):
        if slot(i, 0) == 2 and slot(i, 10) == 1:
            day = d1 + slot(i, 11) - CFIRST
            if slot(i, 11) >= CFIRST and slot(i, 11) < CFIRST + CLEN:
                k = 0
                while k < n:
                    if peek(evat(k)) == day:
                        y = slot(i, 3)
                        if top > 0 and y >= top:
                            y = y - SCROLL
                        glass(slot(i, 2) + slot(i, 4) // 2 - 3, y + slot(i, 5) - 2, 7, 7, 3, 0xFF453A, 256, top)
                        k = n
                    k = k + 1
        i = i + 1
    return 0


def caltapday(x, y, top):
    # a tap on a day of the month: a new event that day
    c = civil(now() // 86400)
    d1 = daysof(c // 10000, (c // 100) % 100, 1)
    first = pagedata(3)
    i = first
    while i < first + pagedata(4):
        if slot(i, 0) == 2 and slot(i, 10) == 1:
            sy = slot(i, 3)
            if top > 0 and sy >= top:
                sy = sy - SCROLL
            if x >= slot(i, 2) and x < slot(i, 2) + slot(i, 4) and y >= sy and y < sy + slot(i, 5):
                cell = slot(i, 11)
                if cell >= CFIRST and cell < CFIRST + CLEN:
                    return evadd(d1 + cell - CFIRST)
                return 0
        i = i + 1
    return 0


def evset():
    # an event: its name (written sideways), its day, its time, its sound; saved / deleted
    e = evat(EVI)
    pagebg()
    tclear()
    tput("< Calendar")
    tdraw(0, 20, 50, 0, th(2), 256, 0)
    tclear()
    tput("Event")
    tdraw(1, W // 2, 50, 1, th(6), 256, 0)
    glass(20, 86, 440, 64, 16, th(1), 256, 0)
    tclear()
    tput("Name  ")
    tdraw(2, 40, 125, 0, th(7), 256, 0)
    tclear()
    tput(e + 16)
    tdraw(1, 110, 126, 0, th(6), 256, 0)
    tclear()
    tput("write >")
    tdraw(2, 440, 125, 2, th(2), 256, 0)
    tclear()
    evdate(peek(e))
    c = civil(peek(e))
    tput(" ")
    tnum(c // 10000, 0)
    tdraw(1, W // 2, 190, 1, th(6), 256, 0)
    button(30, 208, 190, 52, "- 1 day", th(1), th(6))
    button(260, 208, 190, 52, "+ 1 day", th(1), th(6))
    button(30, 268, 190, 52, "- 1 week", th(1), th(6))
    button(260, 268, 190, 52, "+ 1 week", th(1), th(6))
    tclear()
    evtime(peek(e + 4))
    tdraw(3, W // 2, 392, 1, th(6), 256, 0)
    button(30, 410, 190, 52, "- 1 hour", th(1), th(6))
    button(260, 410, 190, 52, "+ 1 hour", th(1), th(6))
    button(30, 470, 190, 52, "- 10 min", th(1), th(6))
    button(260, 470, 190, 52, "+ 10 min", th(1), th(6))
    glass(20, 538, 440, 58, 16, th(1), 256, 0)
    tclear()
    tput("Sound  ")
    tdraw(2, 40, 574, 0, th(7), 256, 0)
    tclear()
    tput(nth(EVSND, peek8(e + 8)))
    tdraw(1, 110, 575, 0, th(6), 256, 0)
    tclear()
    tput("change >")
    tdraw(2, 440, 574, 2, th(2), 256, 0)
    button(30, 616, 420, 56, "Save the event", th(2), th(0))
    button(30, 686, 420, 56, "Delete the event", 0x3A1C1C, 0xFF453A)
    return 0


def evtap(x, y):
    e = evat(EVI)
    if y < 80:
        evsort()
        evsave()
        return goto(P_CAL)
    if y >= 86 and y < 150:
        return startedit(e + 16, 38, 3)
    d = peek(e)
    m = peek(e + 4)
    if y >= 208 and y < 260:
        if x < 240:
            d = d - 1
        else:
            d = d + 1
    if y >= 268 and y < 320:
        if x < 240:
            d = d - 7
        else:
            d = d + 7
    if y >= 410 and y < 462:
        if x < 240:
            m = m - 60
        else:
            m = m + 60
    if y >= 470 and y < 522:
        if x < 240:
            m = m - 10
        else:
            m = m + 10
    if y >= 538 and y < 596:
        poke8(e + 8, (peek8(e + 8) + 1) % 5)
        return 1
    if y >= 616 and y < 672:
        poke8(e + 9, 0)
        evsort()
        evsave()
        cast("Event saved")
        return goto(P_CAL)
    if y >= 686 and y < 742:
        evdel(EVI)
        return goto(P_CAL)
    m = (m + 1440) % 1440
    poke(e, d)
    poke(e + 4, m)
    poke8(e + 9, 0)
    return 1


def evring(m):
    # at a new minute: an event of today at this minute, not rung yet - it rings as an alarm does
    global RINGK, RINGE, RUNG
    today = now() // 86400
    k = 0
    while k < peek(EVD):
        e = evat(k)
        if peek(e) == today and peek(e + 4) == m and peek8(e + 9) == 0:
            poke8(e + 9, 1)
            evsave()
            RINGK = 1
            RINGE = k
            RUNG = m
            if SLEEP == 1:
                wake()
            goto(P_RING)
            sn = peek8(e + 8)
            if sn == 0:
                tune(3)
            if sn == 1:
                tune(0)
            if sn == 2:
                tune(4)
            return 1
        k = k + 1
    return 0


# ---- the life of the interface (M0.9.54): pages that slide in and settle, the press, the ripple ---------------------

def cpw(d, src, n):
    e = d + n * 4
    while d < e:
        poke(d, peek(src))
        d = d + 4
        src = src + 4
    return 0


def fillw(d, v, n):
    e = d + n * 4
    while d < e:
        poke(d, v)
        d = d + 4
    return 0


def transok():
    if TRON == 0 or LASTP < 0 or TRDIR == 0 or SLEEP == 1 or CAL < 2 or ROT != 0 or ZM != 256 or LAND == 1:
        return 0
    if landpage() == 1 or PAGE == P_RING or PAGE == P_TORCH or LASTP == P_TORCH or LASTP == P_XMB:
        return 0
    return 1


def ease(f):
    # a slide's place at frame f of 6, in 1/256: quick, a little past the end, then settled
    return peek(EASEB + f * 4)


def transit(real):
    # the old page (still on the screen) and the new one (made in NEWB) - the new slides over, the old drifts a third
    global FB
    ww = W
    f = 0
    while f < 6:
        e = ease(f)
        y = 0
        if TRDIR == 2 or TRDIR == 3:
            y = H
        while y < H:
            d = real + y * LINE
            nr = NEWB + y * ww * 4
            orw = OLDB + y * ww * 4
            if TRDIR == 1 or TRDIR == -1:
                if TRDIR == 1:
                    o = ww - ww * e // 256                   # the new page's left edge
                    if o > 0:
                        sh = (ww - o) // 3
                        fcopy(d, orw + sh * 4, o * 4)
                        fcopy(d + o * 4, nr, (ww - o) * 4)
                    else:
                        fcopy(d, nr - o * 4, (ww + o) * 4)
                        fillw(d + (ww + o) * 4, peek(nr + (ww - 1) * 4), 0 - o)
                else:
                    o = ww * e // 256 - ww                   # the new page's left edge (from the left)
                    if o < 0:
                        sh = (ww + o) // 3
                        fcopy(d, nr - o * 4, (ww + o) * 4)
                        fcopy(d + (ww + o) * 4, orw + (ww + o - sh) * 4, (0 - o) * 4)
                    else:
                        fillw(d, peek(nr), o)
                        fcopy(d + o * 4, nr, (ww - o) * 4)
            y = y + 1
        if TRDIR == 2 or TRDIR == 3:
            if TRDIR == 2:
                o = H * e // 256 - H                         # the new page's top (from above)
            else:
                o = H - H * e // 256                         # (from below)
            y0 = o
            if y0 < 0:
                y0 = 0
            y1 = o + H
            if y1 > H:
                y1 = H
            rows(real + y0 * LINE, LINE, NEWB + (y0 - o) * ww * 4, ww * 4, ww * 4, y1 - y0)
            if TRDIR == 3 and y0 > 0:
                rows(real, LINE, OLDB, ww * 4, ww * 4, y0)   # the old page, still above the new one
            if TRDIR == 2 and y1 < H:
                rows(real + y1 * LINE, LINE, OLDB + y1 * ww * 4, ww * 4, ww * 4, H - y1)
            if TRDIR == 2 and y0 > 0:
                k = 0
                while k < y0:
                    fcopy(real + k * LINE, NEWB, ww * 4)
                    k = k + 1
            if TRDIR == 3 and y1 < H:
                k = y1
                while k < H:
                    fcopy(real + k * LINE, NEWB + (H - 1) * ww * 4, ww * 4)
                    k = k + 1
        sys(54, SFD, 17926, VI)
        f = f + 1
    rows(real, LINE, NEWB, ww * 4, ww * 4, H)
    return 0


def draw():
    # every page drawn: when the page changed, the new one is made aside and slides in
    global LASTP, DRAWTO, LINE, TRDIR, FB
    real = M + peek(VI + 20) * LINE + peek(VI + 16) * 4
    if PAGE != LASTP and transok() == 1 and NEWB != 0:
        rows(OLDB, W * 4, real, LINE, W * 4, H)              # the old page as it is on the screen
        keep = LINE
        DRAWTO = NEWB
        LINE = W * 4
        drawpage()
        LINE = keep
        DRAWTO = 0
        LASTP = PAGE
        transit(real)
        TRDIR = 0
        FB = real
        fxsnap()                                             # the page as it settled: the effects draw over it
        return 0
    LASTP = PAGE
    TRDIR = 0
    return drawpage()


def pressfx(top):
    # the place pressed, darkened while the finger is on it; the ripple where a tap was
    if PRESSK >= 0 and DOWN == 1 and ZM == 256:
        x = slot(PRESSK, 2)
        y = slot(PRESSK, 3)
        if top > 0 and y >= top:
            y = y - SCROLL
        w = slot(PRESSK, 4)
        h = slot(PRESSK, 5)
        r = w
        if h < r:
            r = h
        glass(x, y, w, h, r // 4, 0x000000, 80, top)
    if RIPT > 0:
        r = 18 + (9 - RIPT) * 12
        glass(RIPX - r, RIPY - r, r * 2, r * 2, r, 0xFFFFFF, RIPT * 9, 0)
    return 0


def lockblit(i):
    # the lock screen's picture moved TOX, TOY points (its edges repeated into the gap)
    e = PK + OIMG + i * 16
    w = peek(e)
    h = peek(e + 4)
    m = image(i)
    y = 0
    while y < H:
        sy = y - TOY
        if sy < 0:
            sy = 0
        if sy >= h:
            sy = h - 1
        src = m + sy * w * 4
        d = FB + y * LINE
        if TOX >= 0:
            fillw(d, peek(src), TOX)
            fcopy(d + TOX * 4, src, (W - TOX) * 4)
        else:
            fcopy(d, src - TOX * 4, (W + TOX) * 4)
            fillw(d + (W + TOX) * 4, peek(src + (W - 1) * 4), 0 - TOX)
        y = y + 1
    return 0


def tilttick():
    # the tilt, smoothed, as the lock screen's shift: up to 14 points sideways, 10 up and down
    global TOX, TOY
    if ACC == 0:
        return 0
    tx = 0 - AY * 14 // 117
    ty = (AX - 60) * 10 // 117
    if tx > 14:
        tx = 14
    if tx < -14:
        tx = -14
    if ty > 10:
        ty = 10
    if ty < -10:
        ty = -10
    ox = TOX
    oy = TOY
    TOX = TOX + (tx - TOX) // 3
    TOY = TOY + (ty - TOY) // 3
    if TOX != ox or TOY != oy:
        return 1
    return 0


def hmaxof():
    # how far the page scrolls (0: it does not)
    if PAGE >= 40 or pagedata(1) == 0:
        return 0
    e = PK + OIMG + pagedata(0) * 16
    m = peek(e + 4) - H
    if m < 0:
        m = 0
    return m



# ---- telephony (M0.9.54): the modem reached through its AT channel, in a process of its own ------------------------
# The MSM7x30's modem (Qualcomm's AMSS on its own processor) talks over shared-memory channels; Sony's Android speaks
# Qualcomm's RPC to it, but many of these modems also answer the old AT commands on one of the smd channels. A process
# of its own (an open of a channel can wait seconds) finds the one that answers "AT" with OK, asks the SIM, the
# operator, the signal, takes messages that came, sends what Messages gives it. TELB, a shared page:
#   0 state (1 looking, 2 found, 3 none found), 4 a request (1: send), 8 its result (1 sent, -1 refused), 12 channels
#   tried, 16 the channel's name, 48 the SIM, 112 the operator, 176 the signal (0..31, 99 none), 180 registered (0..5),
#   256 the number to send to, 288 the text, 512 the conversation (what was asked, what came back), 2048 messages
#   that came: their count, then 256 each (from at +1, the text at +24, as Messages keeps them)

def tsleep(ms):
    poke(TTS, 0)
    poke(TTS + 4, ms * 1000000)
    sys(162, TTS, 0, 0)
    return 0


def tlog(t):
    global TLOGN
    i = 0
    while peek8(t + i) != 0 and TLOGN < 1480:
        c = peek8(t + i)
        if c == 13 or c == 10:
            c = 32
        poke8(TELB + 512 + TLOGN, c)
        TLOGN = TLOGN + 1
        i = i + 1
    poke8(TELB + 512 + TLOGN, 0)
    return 0


def tread(ms, want):
    # what the modem says, into TRB, until a line ends in OK / ERROR (or want, a single letter such as >), or ms pass
    n = 0
    t0 = msnow()
    while msnow() - t0 < ms and n < 3900:
        r = sys(3, MDMFD, TRB + n, 3900 - n)
        if r > 0:
            n = n + r
            poke8(TRB + n, 0)
            if has(TRB, "ok") == 1 and n >= 4:
                return 1
            if has(TRB, "error") == 1:
                return 0
            if want != 0 and peek8(TRB + n - 1) == want:
                return 1
            if want != 0 and n >= 2 and peek8(TRB + n - 2) == want:
                return 1
        else:
            tsleep(20)
    poke8(TRB + n, 0)
    return -1


def tsay(cmd, ms):
    # one AT command: written, its answer read and kept in the conversation
    sys(4, MDMFD, cmd, nlen(cmd))
    sys(4, MDMFD, "\r", 1)
    r = tread(ms, 0)
    tlog(" > ")
    tlog(cmd)
    tlog(": ")
    if r < 0:
        tlog("(no answer)")
    else:
        tlog(TRB)
    return r


def tline(dst, key, most):
    # the text after key ("+CSQ:" ...) in TRB, to the line's end, into dst
    poke8(dst, 0)
    i = 0
    while peek8(TRB + i) != 0:
        k = 0
        while peek8(key + k) != 0 and peek8(TRB + i + k) == peek8(key + k):
            k = k + 1
        if peek8(key + k) == 0:
            j = 0
            p = TRB + i + k
            while peek8(p) == 32:
                p = p + 1
            while peek8(p + j) != 0 and peek8(p + j) != 13 and peek8(p + j) != 10 and j < most:
                poke8(dst + j, peek8(p + j))
                j = j + 1
            poke8(dst + j, 0)
            return 1
        i = i + 1
    return 0


def topen(nm):
    # /dev/<nm> made from /sys/class/tty/<nm>/dev, opened (no controlling tty, not waiting), made raw
    pcopy(CPATH, "/sys/class/tty/")
    pcopy(CPATH + 15, nm)
    i = nlen(CPATH)
    pcopy(CPATH + i, "/dev")
    if readfile(CPATH) <= 0:
        return -1
    maj = numat(FBUF)
    i = 0
    while peek8(FBUF + i) != 58 and peek8(FBUF + i) != 0:
        i = i + 1
    mn = numat(FBUF + i + 1)
    pcopy(CPATH, "/dev/")
    pcopy(CPATH + 5, nm)
    sys(14, CPATH, 8576, maj * 256 + mn)
    fd = sys(5, CPATH, 2 | 256 | 2048, 0)
    if fd < 0:
        return fd
    if sys(54, fd, 21505, TIOB) >= 0:                        # TCGETS
        poke(TIOB, 0)                                        # c_iflag: nothing changed on the way in
        poke(TIOB + 4, 0)                                    # c_oflag
        poke(TIOB + 12, 0)                                   # c_lflag: no echo, no lines
        poke8(TIOB + 17 + 6, 0)                              # VMIN
        poke8(TIOB + 17 + 5, 0)                              # VTIME
        sys(54, fd, 21506, TIOB)                             # TCSETS
    return fd


def ttry(nm):
    global MDMFD
    tlog(" | ")
    tlog(nm)
    fd = topen(nm)
    poke(TELB + 12, peek(TELB + 12) + 1)
    if fd < 0:
        tlog(" (")
        tlog(numtext(fd, 0))
        tlog(")")
        return 0
    MDMFD = fd
    poke(TMB, 6)
    tlog(" dtr ")
    tlog(numtext(sys(54, fd, 21526, TMB), 0))             # TIOCMBIS DTR | RTS: a modem's AT port is deaf without DTR
    tsleep(300)
    k = 0
    while k < 3:
        sys(4, fd, "\rAT\r", 4)
        if tread(1200, 0) == 1:
            pcopy(TELB + 16, nm)
            tlog(" answers")
            return 1
        k = k + 1
    if peek8(TRB) != 0:
        tlog(" said: ")
        tlog(TRB)
    tlog(" silent")
    sys(6, fd, 0, 0)
    MDMFD = -1
    return 0


def tstatus():
    if tsay("AT+CPIN?", 3000) >= 0:
        if tline(TELB + 48, "+CPIN:", 40) == 0:
            if has(TRB, "error") == 1:
                pcopy(TELB + 48, "no SIM (or not seated)")
    if tsay("AT+CSQ", 2000) == 1:
        tline(TELB + 300, "+CSQ:", 10)
        poke(TELB + 176, numat(TELB + 300))
    if tsay("AT+CREG?", 2000) == 1:
        tline(TELB + 300, "+CREG:", 10)
        k = 0
        while peek8(TELB + 300 + k) != 44 and peek8(TELB + 300 + k) != 0:
            k = k + 1
        if peek8(TELB + 300 + k) == 44:
            poke(TELB + 180, numat(TELB + 301 + k))
    if tsay("AT+COPS?", 5000) == 1:
        if tline(TELB + 300, "+COPS:", 60) == 1:
            k = 0
            while peek8(TELB + 300 + k) != 34 and peek8(TELB + 300 + k) != 0:
                k = k + 1
            j = 0
            if peek8(TELB + 300 + k) == 34:
                k = k + 1
                while peek8(TELB + 300 + k) != 34 and peek8(TELB + 300 + k) != 0 and j < 40:
                    poke8(TELB + 112 + j, peek8(TELB + 300 + k))
                    j = j + 1
                    k = k + 1
            poke8(TELB + 112 + j, 0)
    poke8(TELB + 300, 0)
    return 0


def tinbox():
    # messages that came (unread, on the SIM): handed to Messages, then deleted from the SIM
    if peek(TELB + 2048) != 0:
        return 0
    if tsay("AT+CMGL=\"REC UNREAD\"", 8000) != 1:
        return 0
    n = 0
    i = 0
    while peek8(TRB + i) != 0 and n < 4:
        if peek8(TRB + i) == 43 and peek8(TRB + i + 1) == 67 and peek8(TRB + i + 2) == 77 and peek8(TRB + i + 3) == 71 and peek8(TRB + i + 4) == 76:
            idx = numat(TRB + i + 6)
            e = TELB + 2052 + n * 256
            k = 0
            while k < 256:
                poke8(e + k, 0)
                k = k + 1
            q = 0                                            # the sender: the third quoted field
            j = i
            while peek8(TRB + j) != 0 and peek8(TRB + j) != 10 and q < 3:
                if peek8(TRB + j) == 34:
                    q = q + 1
                j = j + 1
            k = 0
            while peek8(TRB + j) != 34 and peek8(TRB + j) != 0 and k < 22:
                poke8(e + 1 + k, peek8(TRB + j))
                k = k + 1
                j = j + 1
            while peek8(TRB + j) != 10 and peek8(TRB + j) != 0:
                j = j + 1
            if peek8(TRB + j) == 10:
                j = j + 1
            k = 0
            while peek8(TRB + j) != 13 and peek8(TRB + j) != 10 and peek8(TRB + j) != 0 and k < 230:
                poke8(e + 24 + k, peek8(TRB + j))
                k = k + 1
                j = j + 1
            poke8(e, 1)
            poke(TELB + 4000 + n * 4, idx)
            n = n + 1
            i = j
        else:
            i = i + 1
    k = 0
    while k < n:
        pcopy(TELB + 300, "AT+CMGD=")
        pcopy(TELB + 308, numtext(peek(TELB + 4000 + k * 4), 0))
        tsay(TELB + 300, 3000)
        k = k + 1
    poke(TELB + 2048, n)
    return 0


def tsend():
    # Messages asked: the text to the number - AT+CMGS, the prompt ">", the text, Ctrl-Z, the modem's answer
    tsay("AT+CMGF=1", 2000)
    pcopy(TELB + 300, "AT+CMGS=\"")
    pcopy(TELB + 309, TELB + 256)
    k = nlen(TELB + 300)
    pcopy(TELB + 300 + k, "\"\r")
    sys(4, MDMFD, TELB + 300, nlen(TELB + 300))
    r = tread(6000, 62)
    tlog(" > send to ")
    tlog(TELB + 256)
    if r < 0:
        tlog(": no prompt")
        sys(4, MDMFD, "\x1b", 1)
        poke(TELB + 8, -1)
        return 0
    sys(4, MDMFD, TELB + 288, nlen(TELB + 288))
    sys(4, MDMFD, "\x1a", 1)
    r = tread(60000, 0)
    tlog(": ")
    tlog(TRB)
    if r == 1:
        poke(TELB + 8, 1)
    else:
        poke(TELB + 8, -1)
    return 1


def telchild():
    global TRB
    TRB = sys6(192, 0, 4096, 3, 34, -1, 0)
    poke(TELB, 1)
    trpcinv()
    tlog(" | looking:")
    found = ttry("smd0")
    if found == 0:
        fd = sys(5, "/sys/class/tty", 16384, 0)
        n = 0
        if fd >= 0:
            n = sys(217, fd, TRB, 4000)
            sys(6, fd, 0, 0)
        o = 0
        while o < n and found == 0:
            rl = peek8(TRB + o + 16) | (peek8(TRB + o + 17) << 8)
            nm = TRB + o + 19
            if peek8(nm) == 115 and peek8(nm + 1) == 109 and peek8(nm + 2) == 100 and peek8(nm + 3) != 99:
                if peek8(nm + 3) != 48 or peek8(nm + 4) != 0:
                    pcopy(TELB + 300, nm)
                    found = ttry(TELB + 300)
                    n = sys(5, "/sys/class/tty", 16384, 0)    # (TRB was used by the answer: read the list again)
                    if n >= 0:
                        k = sys(217, n, TRB, 4000)
                        sys(6, n, 0, 0)
                        n = k
            if rl <= 0:
                o = n
            o = o + rl
    if found == 0:
        poke(TELB, 3)
        return 0
    poke(TELB, 2)
    tsay("ATE0", 2000)
    tsay("AT+CMEE=1", 2000)
    if tsay("AT+CFUN?", 3000) == 1 and has(TRB, "cfun: 0") == 1:
        tsay("AT+CFUN=1", 15000)                             # the radio was off: on
    tsay("AT+CMGF=1", 2000)
    tsay("AT+CLIP=1", 2000)                                  # an incoming call's number with its RING
    tsay("AT+CRC=1", 2000)
    t = 0
    while 1:
        rq = peek(TELB + 4)
        if rq != 0:
            poke(TELB + 4, 0)
            if rq == 1:
                tsend()
            if rq == 2:
                tdial()
            if rq == 3:
                tanswer()
            if rq == 4:
                thang()
        turc()
        cs = peek(TELB + 200)
        if cs >= 1 and cs <= 4:
            if t % 50 == 0:
                tclcc()                                      # in a call: its state every second
        elif t % 750 == 0:                                   # every 15 s: the SIM, the signal, the operator, the inbox
            tstatus()
            tinbox()
        tsleep(20)
        t = t + 1
    return 0


# ---- calls (M0.9.54): dial, answer, hang up; the call's state from the modem (+CLCC, RING, NO CARRIER) --------------
# TELB: 200 the call (0 none, 1 dialing, 2 ringing there, 3 talking, 4 ringing here, 5 ended), 204 when it rang,
# 208 the number (dialed, or the caller's), 236 when talking began, 240 why it ended, 4500 the voice's route (text)

def tq(cmd, ms):
    # an AT command not written into the conversation (the call's state, every second)
    sys(4, MDMFD, cmd, nlen(cmd))
    sys(4, MDMFD, "\r", 1)
    r = tread(ms, 0)
    tscan(TRB)
    return r


def tend(why):
    poke(TELB + 200, 5)
    pcopy(TELB + 240, why)
    tlog(" | call ")
    tlog(why)
    return 0


def tdial():
    if peek8(TELB + 208) == 0:
        return 0
    poke(TELB + 200, 1)
    poke(TELB + 236, 0)
    poke(TELB + 204, msnow())
    poke8(TELB + 240, 0)
    pcopy(TELB + 300, "ATD")
    pcat(TELB + 300, TELB + 208)
    pcat(TELB + 300, ";")
    pcopy(TELB + 6000, TELB + 300)
    r = tsay(TELB + 6000, 4000)
    tscan(TRB)
    if r == 0 and peek(TELB + 200) == 1:
        tend("refused by the network")
    return r


def tanswer():
    r = tsay("ATA", 6000)
    if r == 1 or peek(TELB + 200) == 4:
        tlive()
    return r


def thang():
    if tsay("ATH", 3000) != 1:
        tsay("AT+CHUP", 3000)
    if peek(TELB + 200) != 5:
        tend("ended")
    return 1


def tlive():
    # the call talks: the time from now, the voice joined to the earpiece and the microphone
    if peek(TELB + 200) != 3:
        poke(TELB + 200, 3)
        poke(TELB + 236, msnow())
        tvoice()
    return 0


def tscan(b):
    # unsolicited lines among what the modem said: RING, +CRING, +CLIP, NO CARRIER, BUSY, NO ANSWER
    cs = peek(TELB + 200)
    if has(b, "ring") == 1 and (cs == 0 or cs == 5):
        poke(TELB + 200, 4)
        poke8(TELB + 208, 0)
        poke8(TELB + 240, 0)
        poke(TELB + 236, 0)
        tlog(" | RING")
        cs = 4
    if cs == 4:
        if has(b, "ring") == 1:
            poke(TELB + 204, msnow())
        k = findw(b, "+clip:")
        if k >= 0:
            tquoted(b + k, TELB + 208)
    if cs >= 1 and cs <= 4:
        if has(b, "no carrier") == 1:
            tend("ended")
        elif has(b, "busy") == 1:
            tend("busy")
        elif has(b, "no answer") == 1:
            tend("no answer")
    return 0


def tquoted(p, d):
    # the first "..." after p into d
    i = 0
    while peek8(p + i) != 34 and peek8(p + i) != 0 and peek8(p + i) != 10:
        i = i + 1
    poke8(d, 0)
    if peek8(p + i) != 34:
        return 0
    i = i + 1
    j = 0
    while peek8(p + i + j) != 34 and peek8(p + i + j) != 0 and j < 24:
        poke8(d + j, peek8(p + i + j))
        j = j + 1
    poke8(d + j, 0)
    return 1


def turc():
    # what the modem says by itself between commands
    r = sys(3, MDMFD, TUB, 500)
    if r > 0:
        poke8(TUB + r, 0)
        tscan(TUB)
    return r


def tclcc():
    cs = peek(TELB + 200)
    r = tq("AT+CLCC", 2000)
    if r != 1:
        if cs == 4 and msnow() - peek(TELB + 204) > 9000:
            tend("missed")                                   # no RING for 9 s: the caller gave up
        return 0
    k = findw(TRB, "+clcc:")
    if k < 0:
        if cs == 4 and msnow() - peek(TELB + 204) > 9000:
            tend("missed")
        if (cs == 1 or cs == 2) and msnow() - peek(TELB + 204) > 3000:
            tend("ended")                                    # no call any more
        if cs == 3:
            tend("ended")
        return 0
    p = TRB + k + 6                                          # +CLCC: id,dir,stat,mode,mpty[,"number",type]
    f = 0
    st = -1
    while peek8(p) != 0 and peek8(p) != 13 and f < 3:
        if peek8(p) == 44:
            f = f + 1
            if f == 2:
                st = numat(p + 1)
        p = p + 1
    if st == 0 or st == 1:
        tlive()
    elif st == 2:
        poke(TELB + 200, 1)
    elif st == 3:
        poke(TELB + 200, 2)
    elif st == 4 or st == 5:
        if cs != 4:
            poke(TELB + 200, 4)
            poke(TELB + 204, msnow())
        if peek8(TELB + 208) == 0:
            tquoted(TRB + k, TELB + 208)
    return 1


def tdevid(a, b):
    # the sound device whose name holds a and b: its id (its name into TELB + 4400), or -1
    st = 72
    c = peek8(DEVL + 72 + 8)
    if peek(NUMB + 4) > 1 and (c < 97 or c > 122):
        st = 52
    i = 0
    while i < peek(NUMB + 4):
        nm = DEVL + i * st + 8
        if has(nm, a) == 1 and has(nm, b) == 1 and has(nm, "fm") == 0:
            pcopy(TELB + 4400, nm)
            return peek(DEVL + i * st)
        i = i + 1
    return -1


def vput(t):
    k = nlen(TELB + 4500)
    i = 0
    while peek8(t + i) != 0 and k < 1400:
        poke8(TELB + 4500 + k, peek8(t + i))
        k = k + 1
        i = i + 1
    poke8(TELB + 4500 + k, 0)
    return 0


def tvoice():
    # the 7x30's voice path, as Android's audio does it: the earpiece (handset_rx) and the microphone (handset_tx)
    # switched on, then ALSA's "Voice" (rx, tx, 1) joins them to the call; every control with "voice" in its name
    # is written down (the senses page shows them)
    global CTLFD, DEVL, MXIDS
    poke8(TELB + 4500, 0)
    if CTLFD < 0:
        CTLFD = mkmisc("/dev/msm_audio_dev_ctrl", "/sys/class/misc/msm_audio_dev_ctrl/dev")
    if CTLFD < 0:
        vput("voice: no msm_audio_dev_ctrl")
        return 0
    sys(54, CTLFD, -2147196652, NUMB)
    n = peek(NUMB)
    if n > 60:
        n = 60
    poke(NUMB + 4, n)
    if DEVL == 0:
        DEVL = sys6(192, 0, 8192, 3, 34, -1, 0)
    poke(DLST, n)
    poke(DLST + 4, DEVL)
    sys(54, CTLFD, -1073192683, DLST)
    rx = tdevid("handset", "rx")
    vput("voice: ")
    vput(TELB + 4400)
    tx = tdevid("handset", "tx")
    vput(" + ")
    vput(TELB + 4400)
    if rx < 0 or tx < 0:
        vput(" - not found")
        return 0
    poke(TNB, rx)
    vput(" on ")
    vput(numtext(sys(54, CTLFD, 1074028822, TNB), 0))
    poke(TNB, tx)
    vput(", ")
    vput(numtext(sys(54, CTLFD, 1074028822, TNB), 0))
    fd = sys(5, "/dev/snd/controlC0", 2, 0)
    if fd < 0:
        vput(" | no controlC0")
        return 0
    k = 0
    while k < 72:
        poke8(MXL + k, 0)
        k = k + 1
    sys(54, fd, -1069001456, MXL)
    m = peek(MXL + 12)
    if m > 200:
        m = 200
    if MXIDS == 0:
        MXIDS = sys6(192, 0, 12800, 3, 34, -1, 0)
    poke(MXL, 0)
    poke(MXL + 4, m)
    poke(MXL + 16, MXIDS)
    sys(54, fd, -1069001456, MXL)
    used = peek(MXL + 8)
    if used > m:
        used = m
    vput(" | controls:")
    k = 0
    while k < used:
        nm = MXIDS + k * 64 + 16
        if has(nm, "voice") == 1:
            vput(" ")
            vput(nm)
            if nlen(nm) == 5:
                vput("=")
                vput(numtext(mroute(fd, MXIDS + k * 64, rx, tx), 0))
        k = k + 1
    sys(6, fd, 0, 0)
    tlog(" | ")
    tlog(TELB + 4500)
    return 1


def trpcinv():
    # Qualcomm's RPC programs the modem offers (/sys/class/oncrpc: program:version) - the other way to the modem
    lst = sys6(192, 0, 8192, 3, 34, -1, 0)
    n = dirnames("/sys/class/oncrpc", lst, 200)
    tlog("rpc: ")
    tlog(numtext(n, 0))
    tlog(" programs")
    k = 0
    c = 0
    while k < n:
        nthcopy(TELB + 300, lst, k)
        if peek8(TELB + 300) == 51 and peek8(TELB + 301) == 48 and peek8(TELB + 302) == 48 and peek8(TELB + 303) == 48 and peek8(TELB + 304) == 48:
            if c < 24:                                       # 3000xxxx: the modem's own services (cm, wms, pbm ...)
                tlog(" ")
                tlog(TELB + 302)
            c = c + 1
        k = k + 1
    if n > 0:
        poke(TELB + 196, n)
    return n


def telstart():
    global TCHILD
    pid = sys(2, 0, 0, 0)
    if pid == 0:
        telchild()
        sys(1, 0, 0, 0)
    TCHILD = pid
    return 0


def teltext(k):
    # the senses page's lines about telephony (k 0: the state, 1: the SIM and the network)
    tclear()
    st = peek(TELB)
    if k == 0:
        tput("Telephony: ")
        if st == 0 or st == 1:
            tput("looking for the modem's AT channel ...")
        if st == 3:
            tput("no smd channel answers AT (")
            tnum(peek(TELB + 12), 0)
            tput(" tried) - the RPC way is next")
        if st == 2:
            tput("the modem answers on ")
            tput(TELB + 16)
        return 0
    if st != 2:
        return 0
    tput("    SIM: ")
    tput(TELB + 48)
    tput(" | ")
    if peek8(TELB + 112) != 0:
        tput(TELB + 112)
    else:
        tput("no operator")
    tput(" | signal ")
    tnum(peek(TELB + 176), 0)
    tput("/31 | ")
    tput(nth("not registered|home|looking|refused|unknown|roaming|", peek(TELB + 180) % 6))
    return 0


# ---- the call's screen (M0.9.54) ---------------------------------------------------------------------------------

def calldial(num):
    st = peek(TELB)
    if st == 0 or st == 1:
        return toast("Still looking for the modem - a moment")
    if st != 2:
        return toast("No modem channel answers - see Settings, the phone's senses")
    if peek(TELB + 200) >= 1 and peek(TELB + 200) <= 4:
        return goto(P_CALL)
    pcopy(TELB + 208, num)
    poke8(TELB + 240, 0)
    poke(TELB + 236, 0)
    poke(TELB + 204, msnow())
    poke(TELB + 200, 1)
    poke(TELB + 4, 2)
    return goto(P_CALL)


def callpage():
    cs = peek(TELB + 200)
    box(0, 0, W, H, rgb(18, 20, 28))
    tclear()
    if peek8(TELB + 208) != 0:
        tput(TELB + 208)
    else:
        tput("Unknown number")
    tdraw(1, W // 2, 200, 1, 0xFFFFFF, 256, 0)
    tclear()
    if cs == 1:
        tput("Calling ...")
    elif cs == 2:
        tput("Ringing ...")
    elif cs == 3:
        sec = (msnow() - peek(TELB + 236)) // 1000
        tnum(sec // 60, 1)
        tput(":")
        tnum(sec % 60, 1)
    elif cs == 4:
        tput("Incoming call")
    elif cs == 5:
        tput("Call ended")
        if peek8(TELB + 240) != 0 and has(TELB + 240, "ended") == 0:
            tput(": ")
            tput(TELB + 240)
    else:
        tput("No call")
    tdraw(0, W // 2, 270, 1, 0xAEAEB2, 256, 0)
    if cs == 4:
        button(40, 640, 180, 80, "Decline", rgb(255, 59, 48), 0xFFFFFF)
        button(260, 640, 180, 80, "Answer", rgb(48, 209, 88), 0xFFFFFF)
    elif cs >= 1 and cs <= 3:
        button(140, 640, 200, 80, "End", rgb(255, 59, 48), 0xFFFFFF)
    tclear()
    if cs == 3 and peek8(TELB + 4500) != 0:
        tput("Back keeps the call - Phone brings it here again")
    tdraw(2, W // 2, 760, 1, 0x8E8E93, 256, 0)
    return 0


def calltap(x, y):
    cs = peek(TELB + 200)
    if cs == 4 and y >= 640 and y < 720:
        stopsound()
        vibrate(0)
        if x < 240:
            poke(TELB + 4, 4)
        else:
            poke(TELB + 4, 3)
        return 1
    if cs >= 1 and cs <= 3 and y >= 640 and y < 720 and x >= 140 and x < 340:
        poke(TELB + 4, 4)
        return 1
    if cs == 0 or cs == 5:
        return goto(BACKTO)
    return 0


def teltick():
    # every frame: a call ringing here brings its screen (and the ring); one ended leaves it after 3 s
    global CALLPV, CALLT5
    if TELB == 0:
        return 0
    cs = peek(TELB + 200)
    hit = 0
    if cs != CALLPV:
        if cs == 4:
            if SLEEP == 1:
                wake()
            goto(P_CALL)
            tune(3)
        if CALLPV == 4:
            stopsound()
            vibrate(0)
        if cs == 5:
            CALLT5 = msnow()
        CALLPV = cs
        hit = 1
    if cs == 4:
        if TUNE < 0:
            tune(3)                                          # the ring again and again
        if TICK % 40 == 0:
            vibrate(600)
    if cs == 5 and msnow() - CALLT5 > 3000:
        poke(TELB + 200, 0)
        CALLPV = 0
        if PAGE == P_CALL:
            goto(BACKTO)
        hit = 1
    if PAGE == P_CALL and TICK % 15 == 0:
        hit = 1
    return hit


def telready():
    if peek(TELB) == 2 and has(TELB + 48, "ready") == 1:
        return 1
    return 0


def msgadd(name, text):
    # a message added as the newest of the inbox (the oldest goes when all twelve are taken)
    e = 0
    while e < 12 and peek8(MSG + e * 256) != 0:
        e = e + 1
    if e == 12:
        e = 0
    i = e
    while i < 11:
        k = 0
        while k < 256:
            poke8(MSG + i * 256 + k, peek8(MSG + (i + 1) * 256 + k))
            k = k + 1
        i = i + 1
    p = MSG + 11 * 256
    k = 0
    while k < 256:
        poke8(p + k, 0)
        k = k + 1
    poke8(p, 1)
    i = 0
    while peek8(name + i) != 0 and i < 22:
        poke8(p + 1 + i, peek8(name + i))
        i = i + 1
    i = 0
    while peek8(text + i) != 0 and i < 230:
        poke8(p + 24 + i, peek8(text + i))
        i = i + 1
    msgsave()
    return 1


def telpoll():
    # messages the modem took: into Messages; a message being sent: its answer
    global SMSWAIT
    hit = 0
    n = peek(TELB + 2048)
    if n > 0:
        k = 0
        while k < n:
            e = TELB + 2052 + k * 256
            msgadd(e + 1, e + 24)
            k = k + 1
        poke(TELB + 2048, 0)
        cast("A new message")
        vibrate(300)
        hit = 1
    if SMSWAIT == 1 and peek(TELB + 8) != 0:
        SMSWAIT = 0
        if peek(TELB + 8) == 1:
            pcopy(TELB + 300, "To ")
            pcopy(TELB + 303, SMSTO)
            msgadd(TELB + 300, SMSTXT)
            poke8(SMSTXT, 0)
            poke8(SMSTO, 0)
            toast("Sent")
            goto(P_MSGS)
        else:
            toast("The modem refused it - see the senses page")
        hit = 1
    return hit


# ---- writing a message --------------------------------------------------------------------------------------------

def smsnew():
    pagebg()
    tclear()
    tput("< Messages")
    tdraw(0, 20, 50, 0, th(2), 256, 0)
    tclear()
    tput("New message")
    tdraw(1, W // 2, 50, 1, th(6), 256, 0)
    glass(20, 82, 440, 60, 16, th(1), 256, 0)
    tclear()
    tput("To  ")
    tdraw(2, 40, 119, 0, th(7), 256, 0)
    tclear()
    if peek8(SMSTO) == 0:
        tput("a number, or People")
        tdraw(2, 90, 119, 0, th(7), 256, 0)
    else:
        tput(SMSTO)
        tdraw(0, 90, 120, 0, th(6), 256, 0)
    tclear()
    if SMSPICK == 0:
        tput("People >")
    else:
        tput("Keys >")
    tdraw(2, 440, 119, 2, th(2), 256, 0)
    if SMSPICK == 1:
        n = people()
        if n == 0:
            tclear()
            tput("Nobody yet - people come from your messages")
            tdraw(2, W // 2, 250, 1, th(7), 256, 0)
        k = 0
        while k < n:
            y = 154 + k * 60
            glass(30, y, 420, 52, 14, th(1), 256, 0)
            glass(44, y + 10, 32, 32, 16, peek(AVC + (k % 4) * 4), 256, 0)
            tclear()
            tput(PEOPLE + k * 24)
            tdraw(0, 92, y + 33, 0, th(6), 256, 0)
            k = k + 1
    else:
        k = 0
        while k < 12:
            x = 30 + (k % 3) * 144
            y = 154 + (k // 3) * 60
            button(x, y, 132, 52, nth("1|2|3|4|5|6|7|8|9|+|0|<|", k), th(1), th(6))
            k = k + 1
    glass(20, 400, 440, 150, 16, th(1), 256, 0)
    if peek8(SMSTXT) == 0:
        tclear()
        tput("Tap to write the message (the keyboard sideways)")
        tdraw(2, W // 2, 480, 1, th(7), 256, 0)
    else:
        wrap(SMSTXT, 2, 400, 40, 430, 22, 0, 5, th(6), 0)
    tclear()
    tnum(nlen(SMSTXT), 0)
    tput(" / 160")
    tdraw(2, 440, 572, 2, th(7), 256, 0)
    tclear()
    if telready() == 1:
        tput("The modem is ready: ")
        tput(TELB + 112)
    elif peek(TELB) == 2:
        tput("The SIM: ")
        tput(TELB + 48)
    elif peek(TELB) == 3:
        tput("No modem reached yet: Send keeps it in Messages")
    else:
        tput("Looking for the modem ...")
    tdraw(2, 40, 572, 0, th(7), 256, 0)
    tclear()
    tput("the Search key sends too")
    tdraw(2, W // 2, 690, 1, th(7), 256, 0)
    if SMSWAIT == 1:
        button(30, 600, 420, 60, "Sending ...", th(1), th(6))
    else:
        button(30, 600, 420, 60, "Send", th(2), th(0))
    return 0


def people():
    # the people already in Messages (who wrote, to whom was written), each once: up to four, newest first
    n = 0
    i = 11
    while i >= 0 and n < 4:
        p = MSG + i * 256
        if peek8(p) != 0:
            nm = p + 1
            if peek8(nm) == 84 and peek8(nm + 1) == 111 and peek8(nm + 2) == 32:
                nm = nm + 3                                  # "To ..."
            if peek8(nm) == 78 and peek8(nm + 1) == 111 and peek8(nm + 2) == 116:
                nm = nm + 14                                 # "Not sent - to ..."
            if (peek8(nm) >= 48 and peek8(nm) <= 57) or peek8(nm) == 43:
                k = 0
                dup = 0
                while k < n:
                    if same(PEOPLE + k * 24, nm) == 1:
                        dup = 1
                    k = k + 1
                if dup == 0:
                    k = 0
                    while peek8(nm + k) != 0 and k < 22:
                        poke8(PEOPLE + n * 24 + k, peek8(nm + k))
                        k = k + 1
                    poke8(PEOPLE + n * 24 + k, 0)
                    n = n + 1
        i = i - 1
    return n


def same(a, b):
    i = 0
    while peek8(a + i) == peek8(b + i):
        if peek8(a + i) == 0:
            return 1
        i = i + 1
    return 0


def smstap(x, y):
    global SMSWAIT, SMSPICK
    if y < 76:
        return goto(P_MSGS)
    if SMSWAIT == 1:
        return 0
    if y >= 82 and y < 142 and x > 330:
        SMSPICK = 1 - SMSPICK
        return 1
    if SMSPICK == 1 and y >= 154 and y < 154 + 4 * 60:
        k = (y - 154) // 60
        if k < people():
            pcopy(SMSTO, PEOPLE + k * 24)
            SMSPICK = 0
        return 1
    if y >= 154 and y < 154 + 4 * 60:
        k = ((y - 154) // 60) * 3 + (x - 24) // 144
        if k < 0 or k > 11:
            return 0
        n = nlen(SMSTO)
        if k == 11:
            if n > 0:
                poke8(SMSTO + n - 1, 0)
            return 1
        if n < 20:
            poke8(SMSTO + n, peek8(nth("1|2|3|4|5|6|7|8|9|+|0|<|", k)))
            poke8(SMSTO + n + 1, 0)
        return 1
    if y >= 400 and y < 550:
        return startedit(SMSTXT, 160, 4)
    if y >= 600 and y < 660:
        return smssend()
    return 0


def smssend():
    # the message sent (from the page's Send, the keyboard's Send, or the Search key)
    global SMSWAIT
    if SMSWAIT == 1:
        return 1
    if 1 == 1:
        if nlen(SMSTO) < 3:
            return toast("The number first")
        if peek8(SMSTXT) == 0:
            return toast("The message is empty")
        if telready() == 1:
            pcopy(TELB + 256, SMSTO)
            pcopy(TELB + 288, SMSTXT)
            poke(TELB + 8, 0)
            poke(TELB + 4, 1)
            SMSWAIT = 1
            return 1
        pcopy(TELB + 300, "Not sent - to ")                  # no modem yet: kept, so nothing written is lost
        pcopy(TELB + 314, SMSTO)
        msgadd(TELB + 300, SMSTXT)
        poke8(SMSTXT, 0)
        toast("Kept in Messages - not sent: no modem yet")
        return goto(P_MSGS)
    return 0


# ---- fast copies (M0.9.54): the kernel's own memcpy instead of a word at a time --------------------------------------
# A block written to the screen's device (pwrite on /dev/fb0) or to the memory file the page buffers live in (one
# file in the RAM disk, mapped shared - the "arena") is copied by the kernel, many words a cycle. The PC system's
# way (its blits are done by the hardware's own copy); here it makes a page's picture one call instead of 410 000
# stores.

def fcopy(d, src, n):
    # n bytes from src to d
    if n <= 0:
        return 0
    if n >= 256:
        o = d - M
        if FBW == 1 and o >= 0 and o + n <= FBSZ:
            if sys6(181, SFD, src, n, 0, o, 0) == n:
                return 1
        o = d - ABASE
        if AFD >= 0 and o >= 0 and o + n <= ASIZE:
            if sys6(181, AFD, src, n, 0, o, 0) == n:
                return 1
    cpw(d, src, n // 4)
    return 0


def rows(d, dl, src, sl, nb, n):
    # n rows of nb bytes: d (rows dl bytes apart) from src (rows sl apart) - one call when both are contiguous
    if n <= 0:
        return 0
    if dl == nb and sl == nb:
        return fcopy(d, src, nb * n)
    j = 0
    while j < n:
        fcopy(d + j * dl, src + j * sl, nb)
        j = j + 1
    return 0


def fastinit():
    # does the screen take a pwrite? (written, read back); the arena: one file, mapped shared, for the page buffers
    global FBW, FBSZ, AFD, ABASE, ASIZE
    FBSZ = peek(FI + 20)
    if FBSZ <= 0:
        FBSZ = LINE * H
    keep = peek(M)
    poke(TMPW, 0x00123456)
    if sys6(181, SFD, TMPW, 4, 0, 0, 0) == 4 and peek(M) == 0x00123456:
        FBW = 1
    poke(M, keep)
    ASIZE = W * H * 4 * 7
    fd = sys(5, "/nx.arena", 578, 384)
    if fd < 0:
        return 0
    sys(10, "/nx.arena", 0, 0)                               # unlinked: it lives while the program does
    if sys(93, fd, ASIZE, 0) < 0:                            # ftruncate
        sys(6, fd, 0, 0)
        return 0
    a = sys6(192, 0, ASIZE, 3, 1, fd, 0)                     # MAP_SHARED
    if a < 0 and a > -4096:
        sys(6, fd, 0, 0)
        return 0
    AFD = fd
    ABASE = a
    return 1


def abuf(k):
    # page buffer k (0 the zoom's, 1 the old page, 2 the new page, 3 the sideways page, 4 the menu's background, 5 the
    # wallpaper): in the arena, or memory of its own when there is no arena
    if AFD >= 0:
        return ABASE + k * W * H * 4
    return sys6(192, 0, W * H * 4, 3, 34, -1, 0)


# ---- the effects over a saved page (M0.9.54): a ripple or a press is not a whole page drawn again ------------------
# After a page is drawn its picture is kept (CLEAN, in the arena - one kernel copy); a ripple's frame or a press puts
# back only the rectangles the last effect covered, from CLEAN, and draws the new one over.

def fxsnap():
    global FXOK, FXN
    if CLEAN == 0 or LAND == 1 or ZM != 256:
        FXOK = 0
        return 0
    rows(CLEAN, W * 4, FB, LINE, W * 4, H)
    FXOK = PAGE + 1
    FXN = 0
    return 0


def fxrect(x, y, w, h):
    # a rectangle (clipped to the screen) the effect covers: kept, to be put back next frame
    global FXN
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
    if w <= 0 or h <= 0 or FXN >= 2:
        return 0
    poke(FXR + FXN * 16, x)
    poke(FXR + FXN * 16 + 4, y)
    poke(FXR + FXN * 16 + 8, w)
    poke(FXR + FXN * 16 + 12, h)
    FXN = FXN + 1
    return 0


def fxdraw(top):
    # the press (darkened) and the ripple, drawn now (their rectangles kept)
    if PRESSK >= 0 and DOWN == 1 and ZM == 256 and PAGE < 40:
        x = slot(PRESSK, 2)
        y = slot(PRESSK, 3)
        if top > 0 and y >= top:
            y = y - SCROLL
        w = slot(PRESSK, 4)
        h = slot(PRESSK, 5)
        r = w
        if h < r:
            r = h
        glass(x, y, w, h, r // 4, 0x000000, 80, top)
        fxrect(x, y, w, h)
    if RIPT > 0:
        r = 18 + (9 - RIPT) * 12
        glass(RIPX - r, RIPY - r, r * 2, r * 2, r, 0xFFFFFF, RIPT * 9, 0)
        fxrect(RIPX - r, RIPY - r, r * 2, r * 2)
    return 0


def fxframe():
    # one frame of the effects alone: what they covered put back, then drawn anew; 0 when a whole draw is needed
    global FB, FXN
    if FXOK != PAGE + 1 or SLEEP == 1 or ROT != 0 or LAND == 1 or ZM != 256 or MENU == 1:
        return 0
    real = M + peek(VI + 20) * LINE + peek(VI + 16) * 4
    FB = real
    k = 0
    while k < FXN:
        x = peek(FXR + k * 16)
        y = peek(FXR + k * 16 + 4)
        rows(FB + y * LINE + x * 4, LINE, CLEAN + (y * W + x) * 4, W * 4, peek(FXR + k * 16 + 8) * 4, peek(FXR + k * 16 + 12))
        k = k + 1
    FXN = 0
    fxdraw(pagedata(1))
    sys(54, SFD, 17926, VI)
    return 1


# ---- the pictures decoded at the start by a process of their own (M0.9.54) ---------------------------------------
# All of them (about 50 MB) in one shared memory: the program never stops to decode a page the first time it is
# shown; a picture not yet ready is decoded where it is needed (the same bytes - the two cannot disagree).

def imgprep():
    global IMGR, DCHILD
    n = NIMG
    if n > 512:
        n = 512                                              # (IMGP holds 512)
    tot = 0
    i = 0
    while i < n:
        e = PK + OIMG + i * 16
        tot = tot + peek(e) * peek(e + 4) * 4
        i = i + 1
    a = sys6(192, 0, tot + 4096, 3, 33, -1, 0)              # MAP_SHARED | MAP_ANONYMOUS
    if a < 0 and a > -4096:
        return 0
    IMGR = a
    p = a + 4096
    i = 0
    while i < n:
        e = PK + OIMG + i * 16
        poke(IMGP + i * 4, p)
        p = p + peek(e) * peek(e + 4) * 4
        i = i + 1
    pid = sys(2, 0, 0, 0)
    if pid == 0:
        i = 0
        while i < n:
            if peek8(IMGR + i) == 0:
                e = PK + OIMG + i * 16
                qoi(PK + peek(e + 8), peek(e + 12), peek(IMGP + i * 4))
                poke8(IMGR + i, 1)
            i = i + 1
        sys(1, 0, 0, 0)
    DCHILD = pid
    return 1


# ---- the radios: Wi-Fi and Bluetooth (M0.9.54), a process of their own --------------------------------------------
# The PLAY's Wi-Fi + Bluetooth chip sits on its SDIO bus (Wi-Fi) and a high-speed UART (Bluetooth). Its drivers and
# firmware are Android's, on the /system partition (NAND, yaffs2): mounted read only. Wi-Fi switched on in Settings:
# the Wi-Fi modules loaded (only those - by their names), the firmware the driver asks for given (the kernel asks
# through /sys/class/firmware; a helper answers), wlan0 brought up, a scan (the kernel's wireless calls), the networks
# listed. Bluetooth switched on: its power (rfkill), the UART at 115200, HCI spoken straight: reset, the chip's version
# and address, an inquiry (the devices around, with their names when they send them). Nothing is ever sent but a
# scan and an inquiry - no joining, no pairing yet.
# RADB (shared): 0 Wi-Fi wanted, 4 Bluetooth wanted, 8 Wi-Fi's state, 12 Bluetooth's state, 16 networks found,
#   20 devices found, 64 the chip (text), 128 the networks (16 x 48: name 33, level at 36, channel 40, locked 44),
#   1024 the log, 3072 Bluetooth's facts (text), 3200 the devices (16 x 48: address 6, rssi at 8, name at 16)

def rlog(t):
    global RLOGN
    i = 0
    while peek8(t + i) != 0 and RLOGN < 1990:
        c = peek8(t + i)
        if c == 10 or c == 13:
            c = 32
        poke8(RADB + 1024 + RLOGN, c)
        RLOGN = RLOGN + 1
        i = i + 1
    poke8(RADB + 1024 + RLOGN, 0)
    return 0


def rnum(n):
    rlog(numtext(n, 0))
    return 0


def pcat(d, src):
    pcopy(d + nlen(d), src)
    return d


def dirnames(path, out, most):
    # the names in a directory (not . and ..) as "a|b|c|" in out; how many
    fd = sys(5, path, 16384, 0)
    poke8(out, 0)
    if fd < 0:
        return 0
    n = sys(217, fd, RDIR, 8000)
    sys(6, fd, 0, 0)
    o = 0
    k = 0
    j = 0
    while o < n and k < most:
        rl = peek8(RDIR + o + 16) | (peek8(RDIR + o + 17) << 8)
        nm = RDIR + o + 19
        if peek8(nm) != 46:
            i = 0
            while peek8(nm + i) != 0 and j < 3000:
                poke8(out + j, peek8(nm + i))
                i = i + 1
                j = j + 1
            poke8(out + j, 124)
            j = j + 1
            k = k + 1
        if rl <= 0:
            o = n
        o = o + rl
    poke8(out + j, 0)
    return k


def nthcopy(d, lst, k):
    # the k-th name of a "a|b|" list into d
    p = nth(lst, k)
    i = 0
    while peek8(p + i) != 124 and peek8(p + i) != 0:
        poke8(d + i, peek8(p + i))
        i = i + 1
    poke8(d + i, 0)
    return d


def readbig(path, buf, most):
    fd = sys(5, path, 0, 0)
    if fd < 0:
        return fd
    n = 0
    r = 1
    while r > 0 and n < most:
        r = sys(3, fd, buf + n, most - n)
        if r > 0:
            n = n + r
    sys(6, fd, 0, 0)
    return n


def wfile(path, t, n):
    fd = sys(5, path, 1, 0)
    if fd < 0:
        return fd
    r = sys(4, fd, t, n)
    sys(6, fd, 0, 0)
    return r


def rinv():
    # what the kernel has: the SDIO cards (the chip's maker), the radio switches, the network interfaces
    global RCHIP
    rlog("sdio:")
    k = dirnames("/sys/bus/sdio/devices", RNAMES, 8)
    i = 0
    while i < k:
        pcopy(RP, "/sys/bus/sdio/devices/")
        nthcopy(RP + nlen(RP), RNAMES, i)
        rlog(" ")
        rlog(RP + 22)
        pcat(RP, "/vendor")
        if readfile(RP) > 0:
            rlog(" vendor ")
            poke8(FBUF + 6, 0)
            rlog(FBUF)
            if has(FBUF, "0x0097") == 1:
                pcopy(RADB + 64, "Texas Instruments WL1271 (Wi-Fi, Bluetooth, FM)")
                RCHIP = 1
            if has(FBUF, "0x02d0") == 1:
                pcopy(RADB + 64, "Broadcom (Wi-Fi, Bluetooth)")
                RCHIP = 2
        i = i + 1
    if k == 0:
        rlog(" none yet")
    rlog(" | rfkill:")
    k = dirnames("/sys/class/rfkill", RNAMES, 8)
    i = 0
    while i < k:
        pcopy(RP, "/sys/class/rfkill/")
        nthcopy(RP + 18, RNAMES, i)
        pcat(RP, "/type")
        if readfile(RP) > 0:
            rlog(" ")
            poke8(FBUF + nlen(FBUF) - 1, 0)
            rlog(FBUF)
        i = i + 1
    rlog(" | net:")
    k = dirnames("/sys/class/net", RNAMES, 8)
    i = 0
    while i < k:
        rlog(" ")
        rlog(nthcopy(RP, RNAMES, i))
        i = i + 1
    return 0


def rsystem():
    # Android's /system (its drivers, its firmware) mounted read only: the NAND partition named "system" in /proc/mtd
    global RSYS
    if RSYS != 0:
        return RSYS
    RSYS = -1
    n = readfile("/proc/mtd")
    if n <= 0:
        rlog(" | no /proc/mtd")
        return RSYS
    i = 0
    num = -1
    while i < n and num < 0:
        if peek8(FBUF + i) == 34 and peek8(FBUF + i + 1) == 115 and peek8(FBUF + i + 2) == 121 and peek8(FBUF + i + 7) == 34:
            j = i
            while j > 0 and peek8(FBUF + j) != 10:
                j = j - 1
            if peek8(FBUF + j) == 10:
                j = j + 1
            num = numat(FBUF + j + 3)                        # "mtdN: ..."
        i = i + 1
    if num < 0:
        rlog(" | no system partition in /proc/mtd")
        return RSYS
    sys(39, "/dev/block", 493, 0)
    pcopy(RP, "/dev/block/mtdblock")
    pcat(RP, numtext(num, 0))
    sys(14, RP, 24960, 31 * 256 + num)
    sys(39, "/system", 493, 0)
    r = sys6(21, RP, "/system", "yaffs2", 1, 0, 0)            # MS_RDONLY
    rlog(" | /system (mtd")
    rnum(num)
    rlog(") mounted: ")
    rnum(r)
    if r == 0 or r == -16:
        RSYS = 1
    return RSYS


def bcmfiles():
    # the BCM4329's firmware (fw_bcm4329.bin, not the access-point one) and its calibration (nvram / .cal / .txt)
    # in /system's firmware folders: "firmware_path=... nvram_path=..." into BCMP
    poke8(BCMP, 0)
    f = 0
    while f < 4:
        pcopy(RP + 128, nth("/system/vendor/firmware|/system/etc/firmware|/system/etc/wifi|/system/etc|", f))
        k2 = 0
        while peek8(RP + 128 + k2) != 124:
            k2 = k2 + 1
        poke8(RP + 128 + k2, 0)
        k = dirnames(RP + 128, RNAMES, 60)
        rlog(" | ")
        rlog(RP + 128)
        rlog(": ")
        rnum(k)
        i = 0
        while i < k:
            nthcopy(RP, RNAMES, i)
            if has(RP, "4329") == 1 or has(RP, "nvram") == 1 or has(RP, "bcm") == 1 or has(RP, ".hcd") == 1 or f == 2:
                rlog(" ")
                rlog(RP)
            if has(RP, "4329") == 1 and ext(RP, "bin") == 1 and has(RP, "apsta") == 0 and has(RP, "_p2p") == 0 and findw(BCMP, "firmware_path") < 0:
                pcat(BCMP, "firmware_path=")
                pcat(BCMP, RP + 128)
                pcat(BCMP, "/")
                pcat(BCMP, RP)
                pcat(BCMP, " ")
            if (has(RP, "nvram") == 1 or ext(RP, "cal") == 1 or (has(RP, "4329") == 1 and ext(RP, "txt") == 1) or (f == 2 and has(RP, "supplicant") == 0 and has(RP, "calib") == 1) or (f == 2 and ext(RP, "txt") == 1 and has(RP, "supplicant") == 0)) and findw(BCMP, "nvram_path") < 0:
                pcat(BCMP, "nvram_path=")
                pcat(BCMP, RP + 128)
                pcat(BCMP, "/")
                pcat(BCMP, RP)
                pcat(BCMP, " ")
            if ext(RP, "hcd") == 1 and peek8(HCDP) == 0:
                pcopy(HCDP, RP + 128)
                pcat(HCDP, "/")
                pcat(HCDP, RP)
            i = i + 1
        f = f + 1
    rlog(" | given: ")
    rlog(BCMP)
    return 0


def wanted(nm):
    # a module of Wi-Fi (by its name): the 802.11 stack, the chip's driver
    if has(nm, "cfg80211") == 1 or has(nm, "mac80211") == 1 or has(nm, "compat") == 1 or has(nm, "wl12") == 1:
        return 1
    if has(nm, "wl1271") == 1 or has(nm, "dhd") == 1 or has(nm, "bcm4329") == 1 or has(nm, "tiwlan") == 1:
        return 1
    return 0


def rmods():
    # the Wi-Fi modules loaded - over a few rounds, as one needs the other's symbols (17: already in)
    bcmfiles()                                               # first: it lists folders into the same RNAMES
    k = dirnames("/system/lib/modules", RNAMES, 40)
    rlog(" | modules: ")
    rnum(k)
    if k == 0:
        return 0
    global MODB
    if MODB == 0:
        MODB = sys6(192, 0, 4194304, 3, 34, -1, 0)
    poke(RDONE, 0)
    poke(RDONE + 4, 0)
    rd = 0
    while rd < 4:
        i = 0
        while i < k:
            nthcopy(RP + 128, RNAMES, i)
            if wanted(RP + 128) == 1 and (peek(RDONE + (i // 32) * 4) & (1 << (i % 32))) == 0:
                pcopy(RP, "/system/lib/modules/")
                pcat(RP, RP + 128)
                n = readbig(RP, MODB, 4194304)
                r = -2
                if n > 0:
                    if has(RP + 128, "bcm") == 1 or has(RP + 128, "dhd") == 1:
                        r = sys(128, MODB, n, BCMP)          # init_module, with the firmware and calibration
                        if r == -17:
                            pcopy(RP + 200, RP + 128)        # in already (without them): out, then in again
                            k3 = 0
                            while peek8(RP + 200 + k3) != 46 and peek8(RP + 200 + k3) != 0:
                                k3 = k3 + 1
                            poke8(RP + 200 + k3, 0)
                            rlog(" | out ")
                            rlog(RP + 200)
                            rlog(": ")
                            rnum(sys(129, RP + 200, 2048, 0))    # delete_module, O_NONBLOCK
                            tsleep(500)
                            r = sys(128, MODB, n, BCMP)
                        rlog(" | ")
                        rlog(RP + 128)
                        rlog(" with paths: ")
                        rnum(r)
                    else:
                        r = sys(128, MODB, n, "")            # init_module
                if r == 0 or r == -17:
                    poke(RDONE + (i // 32) * 4, peek(RDONE + (i // 32) * 4) | (1 << (i % 32)))
                if rd == 3 or r == 0:
                    rlog(" ")
                    rlog(RP + 128)
                    rlog("=")
                    rnum(r)
            i = i + 1
        rd = rd + 1
    return 1


def findw(p, w):
    # where the word w (small letters) is in the text at p, or -1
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
            k = k + 1
        if ok == 1:
            return i
        i = i + 1
    return -1


def fwhelper():
    # a process of its own for two minutes: the kernel's firmware requests answered from /system's firmware folders
    global FWB
    if FWB == 0:
        FWB = sys6(192, 0, 2097152, 3, 34, -1, 0)
    t = 0
    while t < 600:
        k = dirnames("/sys/class/firmware", FWN, 8)
        i = 0
        while i < k:
            nthcopy(FWP, FWN, i)
            if has(FWP, "timeout") == 0:
                pcopy(RP, "/sys/class/firmware/")
                pcat(RP, FWP)
                pcopy(RP + 128, RP)
                pcat(RP, "/uevent")
                n = readfile(RP)
                q = findw(FBUF, "firmware=")
                j = 0
                if q < 0:
                    q = n
                else:
                    q = q + 9
                while q < n and peek8(FBUF + q) != 10 and j < 90:
                    poke8(FWP + 100 + j, peek8(FBUF + q))
                    j = j + 1
                    q = q + 1
                poke8(FWP + 100 + j, 0)
                sz = -1
                d = 0
                while d < 4 and sz < 0:
                    pcopy(RP, nth("/system/etc/firmware/|/system/etc/firmware/ti-connectivity/|/system/vendor/firmware/|/system/etc/|", d))
                    k2 = 0
                    while peek8(RP + k2) != 124:
                        k2 = k2 + 1
                    poke8(RP + k2, 0)
                    pcat(RP, FWP + 100)
                    sz = readbig(RP, FWB, 2097152)
                    d = d + 1
                pcopy(RP, RP + 128)
                pcat(RP, "/loading")
                if sz > 0:
                    wfile(RP, "1", 1)
                    pcopy(RP, RP + 128)
                    pcat(RP, "/data")
                    wfile(RP, FWB, sz)
                    pcopy(RP, RP + 128)
                    pcat(RP, "/loading")
                    wfile(RP, "0", 1)
                    rlog(" | firmware ")
                    rlog(FWP + 100)
                    rlog(" given (")
                    rnum(sz)
                    rlog(" bytes)")
                else:
                    wfile(RP, "-1", 2)
                    rlog(" | firmware ")
                    rlog(FWP + 100)
                    rlog(" not found")
            i = i + 1
        tsleep(200)
        t = t + 1
    return 0


def wlanup():
    # wlan0 up (its firmware is given meanwhile by the helper)
    global WSOCK
    t = 0
    while t < 75 and readfile("/sys/class/net/wlan0/address") <= 0 and readfile("/sys/class/net/eth0/address") <= 0:
        tsleep(200)
        t = t + 1
    pcopy(WIF, "wlan0")
    if readfile("/sys/class/net/wlan0/address") <= 0:
        pcopy(WIF, "eth0")
        if readfile("/sys/class/net/eth0/address") <= 0:
            rlog(" | no wlan0 (or eth0) appeared")
            return 0
    poke8(FBUF + 17, 0)
    rlog(" | ")
    rlog(WIF)
    rlog(" ")
    rlog(FBUF)
    if WSOCK < 0:
        WSOCK = sys(281, 2, 2, 0)                             # socket(AF_INET, SOCK_DGRAM)
    k = 0
    while k < 40:
        poke8(IFR + k, 0)
        k = k + 1
    pcopy(IFR, WIF)
    sys(54, WSOCK, 35091, IFR)                               # SIOCGIFFLAGS
    poke(IFR + 16, peek(IFR + 16) | 1)                       # IFF_UP
    r = sys(54, WSOCK, 35092, IFR)                           # SIOCSIFFLAGS
    rlog(" up: ")
    rnum(r)
    if r < 0:
        return 0
    return 1


def wpriv(cmd, n):
    # a private command of Broadcom's Android driver (as Android's wpa_supplicant sends them): SIOCSIWPRIV, the
    # command's bytes in an iw_point
    k = 0
    while k < n:
        poke8(WCMD + k, peek8(cmd + k))
        k = k + 1
    poke8(WCMD + n, 0)
    k = 0
    while k < 32:
        poke8(IWR + k, 0)
        k = k + 1
    pcopy(IWR, WIF)
    poke(IWR + 16, WCMD)
    poke(IWR + 20, n)                                        # length (flags 0)
    return sys(54, WSOCK, 35596, IWR)                        # SIOCSIWPRIV


def cscan():
    # "START" (the chip woken, once), then "CSCAN " + the TLV head ('S', version 1, 0, 0) + the broadcast SSID ('S', 0)
    global WCSCAN, WSTART
    if WSTART == 0:
        WSTART = 1
        rlog(" | START: ")
        rnum(wpriv("START", 5))
        tsleep(1500)
    pcopy(WCMD2, "CSCAN ")
    poke8(WCMD2 + 6, 83)                                     # 'S'
    poke8(WCMD2 + 7, 1)
    poke8(WCMD2 + 8, 0)
    poke8(WCMD2 + 9, 0)
    poke8(WCMD2 + 10, 83)                                    # 'S' and length 0: any network
    poke8(WCMD2 + 11, 0)
    r = wpriv(WCMD2, 12)
    if WCSCAN == 0:
        rlog(" | CSCAN: ")
        rnum(r)
    if r >= 0:
        WCSCAN = 1
    k = 0
    while k < 32:
        poke8(IWR + k, 0)
        k = k + 1
    pcopy(IWR, WIF)
    return r


def wscan():
    # a scan (SIOCSIWSCAN), its results read when ready (SIOCGIWSCAN) and taken apart: the access point, its name,
    # its signal, its channel, whether it is locked
    global SCANB, WSLOG
    if SCANB == 0:
        SCANB = sys6(192, 0, 65536, 3, 34, -1, 0)
    k = 0
    while k < 32:
        poke8(IWR + k, 0)
        k = k + 1
    pcopy(IWR, WIF)
    r = -22
    if WCSCAN == 0:
        r = sys(54, WSOCK, 35608, IWR)                       # SIOCSIWSCAN (the standard one)
    if r == -22:
        r = cscan()                                          # Broadcom's Android driver: only its own command
    if r < 0:
        if WSLOG < 3:
            rlog(" | scan: ")
            rnum(r)
        WSLOG = WSLOG + 1
        return 0
    t = 0
    n = -11
    ln = 0
    while t < 48 and (n == -11 or (n >= 0 and ln < 24)):
        tsleep(250)                                          # Broadcom's CSCAN answers 0 at once and scans for
        poke(IWR + 16, SCANB)                                # 2 - 4 s: an empty answer before that is not the end
        poke(IWR + 20, 32767)                                # length (and flags 0)
        n = sys(54, WSOCK, 35609, IWR)                       # SIOCGIWSCAN
        ln = 0
        if n >= 0:
            ln = peek(IWR + 20) & 65535
        t = t + 1
    if WSLOG < 6:
        rlog(" | results ")
        rnum(n)
        rlog(": ")
        rnum(ln)
        rlog(" bytes after ")
        rnum(t * 250)
        rlog(" ms")
    if n < 0:
        return 0
    nn = -1
    p = 0
    while p + 4 <= ln:
        el = peek8(SCANB + p) | (peek8(SCANB + p + 1) << 8)
        cmd = peek8(SCANB + p + 2) | (peek8(SCANB + p + 3) << 8)
        if el < 4:
            p = ln
        else:
            if cmd == 35605 and nn < 15:                     # SIOCGIWAP: a new network
                nn = nn + 1
                e = RADB + 128 + nn * 48
                k = 0
                while k < 48:
                    poke8(e + k, 0)
                    k = k + 1
            if nn >= 0:
                e = RADB + 128 + nn * 48
                if cmd == 35611:                             # SIOCGIWESSID: length, flags, the name
                    sl = peek8(SCANB + p + 4) | (peek8(SCANB + p + 5) << 8)
                    if sl > 32:
                        sl = 32
                    k = 0
                    while k < sl:
                        c = peek8(SCANB + p + 8 + k)
                        if c < 32 or c > 126:
                            c = 127
                        poke8(e + k, c)
                        k = k + 1
                    poke8(e + sl, 0)
                if cmd == 35841:                             # IWEVQUAL: quality, level (dBm), noise
                    lv = peek8(SCANB + p + 5)
                    if lv > 127:
                        lv = lv - 256
                    poke(e + 36, lv)
                if cmd == 35589:                             # SIOCGIWFREQ: a channel, or a frequency
                    m = peek(SCANB + p + 4)
                    ex = peek8(SCANB + p + 8)
                    mhz = 0
                    if ex == 0 and m < 200:
                        poke(e + 40, m)
                    if ex == 6:
                        mhz = m
                    if ex == 1:
                        mhz = m // 100000
                    if mhz >= 2412 and mhz <= 2472:
                        poke(e + 40, (mhz - 2407) // 5)
                    if mhz == 2484:
                        poke(e + 40, 14)
                if cmd == 35627:                             # SIOCGIWENCODE: locked or open
                    fl = peek8(SCANB + p + 6) | (peek8(SCANB + p + 7) << 8)
                    if (fl & 32768) == 0:
                        poke(e + 44, 1)
            p = p + el
    poke(RADB + 16, nn + 1)
    if WSLOG < 6 or nn >= 0:
        rlog(" | scan: ")
        rnum(nn + 1)
        rlog(" networks")
    WSLOG = WSLOG + 1
    return 1


def hsend(b, n):
    return sys(4, BTFD, b, n)


def hpump(ms, waitop):
    # Bluetooth's answers read and taken apart, for ms (or until the command waitop completes)
    global HN, HDONE, HRAW
    t0 = msnow()
    HDONE = 0
    while msnow() - t0 < ms and HDONE == 0:
        r = sys(3, BTFD, HB + HN, 4000 - HN)
        if r > 0:
            HN = HN + r
            HRAW = HRAW + r
        else:
            tsleep(20)
        go = 1
        while go == 1:
            go = 0
            if HN > 0 and peek8(HB) != 4:
                hshift(1)
                go = 1
            elif HN >= 3 and HN >= 3 + peek8(HB + 2):
                hevent(peek8(HB + 1), HB + 3, peek8(HB + 2), waitop)
                hshift(3 + peek8(HB + 2))
                go = 1
    return HDONE


def hshift(n):
    global HN
    i = 0
    while i + n < HN:
        poke8(HB + i, peek8(HB + i + n))
        i = i + 1
    HN = HN - n
    return 0


def hdev(a, rssi, name, nl):
    # a device heard: kept (once), its signal, its name when it sent one
    n = peek(RADB + 20)
    i = 0
    while i < n:
        e = RADB + 3200 + i * 48
        if peek8(e) == peek8(a) and peek8(e + 1) == peek8(a + 1) and peek8(e + 5) == peek8(a + 5) and peek8(e + 2) == peek8(a + 2):
            if nl > 0:
                hname(e, name, nl)
            if rssi != 0:
                poke(e + 8, rssi)
            return i
        i = i + 1
    if n >= 16:
        return -1
    e = RADB + 3200 + n * 48
    k = 0
    while k < 48:
        poke8(e + k, 0)
        k = k + 1
    k = 0
    while k < 6:
        poke8(e + k, peek8(a + k))
        k = k + 1
    poke(e + 8, rssi)
    if nl > 0:
        hname(e, name, nl)
    poke(RADB + 20, n + 1)
    return n


def hname(e, name, nl):
    if nl > 30:
        nl = 30
    k = 0
    while k < nl and peek8(name + k) != 0:
        c = peek8(name + k)
        if c < 32 or c > 126:
            c = 127
        poke8(e + 16 + k, c)
        k = k + 1
    poke8(e + 16 + k, 0)
    return 0


def hevent(code, p, n, waitop):
    global HDONE, HEVN
    if HEVN < 12:
        rlog(" e")
        rnum(code)
        if code == 14 or code == 15:
            rlog("/")
            if code == 14:
                rnum(peek8(p + 3))
            else:
                rnum(peek8(p))
    HEVN = HEVN + 1
    if code == 14:                                           # Command Complete
        op = peek8(p + 1) | (peek8(p + 2) << 8)
        if op == 4097 and peek8(p + 3) == 0:                 # Read Local Version
            pcopy(RADB + 3072, "HCI ")
            pcat(RADB + 3072, numtext(peek8(p + 4), 0))
            pcat(RADB + 3072, ", maker ")
            mk = peek8(p + 8) | (peek8(p + 9) << 8)
            if mk == 13:
                pcat(RADB + 3072, "Texas Instruments")
            elif mk == 15:
                pcat(RADB + 3072, "Broadcom")
            else:
                pcat(RADB + 3072, numtext(mk, 0))
        if op == 4105 and peek8(p + 3) == 0:                 # Read BD_ADDR: the chip's own address
            pcat(RADB + 3072, ", address ")
            k = 5
            while k >= 0:
                tclear()
                hex2(peek8(p + 4 + k))
                pcat(RADB + 3072, TB)
                if k > 0:
                    pcat(RADB + 3072, ":")
                k = k - 1
        if op == waitop:
            HDONE = 1
    if code == 15:                                           # Command Status
        if (peek8(p + 2) | (peek8(p + 3) << 8)) == waitop:
            if waitop != 1025 and waitop != 1049:
                HDONE = 1                                    # (an inquiry, a name: their answer comes later)
            if peek8(p) != 0:
                HDONE = 3
                rlog(" | refused ")
                rnum(peek8(p))
    if code == 1:                                            # Inquiry Complete
        if waitop == 1025:
            HDONE = 2
    if code == 2 or code == 34:                              # Inquiry Result (with RSSI)
        m = peek8(p)
        i = 0
        while i < m:
            rs = 0
            if code == 34:
                rs = peek8(p + 1 + m * 13 + i)
                if rs > 127:
                    rs = rs - 256
            hdev(p + 1 + i * 6, rs, 0, 0)
            i = i + 1
    if code == 47:                                           # Extended Inquiry Result: the name may be in it
        rs = peek8(p + 14)
        if rs > 127:
            rs = rs - 256
        q = p + 15
        e = p + 15 + 240
        nm = 0
        nl = 0
        while q < e and peek8(q) != 0:
            if peek8(q + 1) == 9 or peek8(q + 1) == 8:
                nm = q + 2
                nl = peek8(q) - 1
            q = q + peek8(q) + 1
        hdev(p + 1, rs, nm, nl)
    if code == 7 and peek8(p) == 0:                          # Remote Name Request Complete
        hdev(p + 1, 0, p + 7, 248)
        if waitop == 1049:
            HDONE = 1
    return 0


def bton():
    # Bluetooth's power (its rfkill), the UART raw at 115200 with flow control, then HCI: reset, version, address,
    # the inquiry mode with names, an inquiry of 10 s, the names of those that sent none
    global BTFD, HN
    k = dirnames("/sys/class/rfkill", RNAMES, 8)
    i = 0
    while i < k:
        pcopy(RP, "/sys/class/rfkill/")
        nthcopy(RP + 18, RNAMES, i)
        pcopy(RP + 128, RP)
        pcat(RP, "/type")
        if readfile(RP) > 0 and has(FBUF, "bluetooth") == 1:
            pcopy(RP, RP + 128)
            pcat(RP, "/state")
            rlog(" | bt power: ")
            rnum(wfile(RP, "1", 1))
        i = i + 1
    tsleep(300)
    if BTFD < 0:
        BTFD = topen("ttyHS0")
    if BTFD < 0:
        rlog(" | no ttyHS0 (")
        rnum(BTFD)
        rlog(")")
        poke(RADB + 12, 9)
        return 0
    if sys(54, BTFD, 21505, TIOB) >= 0:                      # TCGETS: 115200, 8 bits, read on, no modem lines,
        poke(TIOB + 8, 4098 | 48 | 128 | 2048 | (1 << 31))   # RTS/CTS flow (B115200 CS8 CREAD CLOCAL CRTSCTS)
        sys(54, BTFD, 21506, TIOB)
    HN = 0
    pcopy(HCMD, "\x01\x03\x0c\x00")                          # HCI_Reset
    hsend(HCMD, 4)
    if hpump(2000, 3075) == 0:
        rlog(" | bt: no answer to reset")
        poke(RADB + 12, 9)
        return 0
    if peek8(HCDP) == 0:
        rsystem()
        bcmfiles()
    if peek8(HCDP) != 0:
        bcmpatch()
    pcopy(HCMD, "\x01\x01\x10\x00")                          # Read Local Version Information
    hsend(HCMD, 4)
    hpump(1000, 4097)
    pcopy(HCMD, "\x01\x09\x10\x00")                          # Read BD_ADDR
    hsend(HCMD, 4)
    hpump(1000, 4105)
    rlog(" | bt: ")
    rlog(RADB + 3072)
    poke(RADB + 12, 2)
    return 1


def bcmpatch():
    # Broadcom's patch RAM: "download minidriver" (0xFC2E), then the .hcd file - itself a row of HCI commands
    # (opcode, length, what follows) - each sent and waited for, then the chip restarts into it and is reset
    global HN, HEVN
    n = readbig(HCDP, FWB2, 65536)
    rlog(" | bt patch ")
    rlog(HCDP)
    rlog(": ")
    rnum(n)
    if n <= 0:
        return 0
    pcopy(HCMD, "\x01\x2e\xfc\x00")
    hsend(HCMD, 4)
    hpump(2000, 64558)
    tsleep(50)
    p = 0
    c = 0
    while p + 3 <= n:
        op = peek8(FWB2 + p) | (peek8(FWB2 + p + 1) << 8)
        ln = peek8(FWB2 + p + 2)
        poke8(HCMD, 1)
        hsend(HCMD, 1)
        hsend(FWB2 + p, 3 + ln)
        hpump(2000, op)
        p = p + 3 + ln
        c = c + 1
    rlog(" (")
    rnum(c)
    rlog(" records)")
    tsleep(250)
    HN = 0
    pcopy(HCMD, "\x01\x03\x0c\x00")
    hsend(HCMD, 4)
    hpump(2000, 3075)
    k = 0
    while k < 16:
        poke8(HCMD + k, 0)
        k = k + 1
    poke8(HCMD, 1)
    poke8(HCMD + 1, 39)
    poke8(HCMD + 2, 252)
    poke8(HCMD + 3, 12)                                      # Broadcom's sleep mode 0x0027: mode 0 (never asleep) -
    hsend(HCMD, 16)                                          # asleep, it waits for a wake line nothing here drives
    rlog(" | sleep off:")
    HEVN = 0
    hpump(1000, 64551)
    return 1


def btscan():
    # an inquiry (10 s, all devices that let themselves be found), then the names not heard in it
    global HEVN, HRAW
    poke8(HCMD, 1)
    poke8(HCMD + 1, 69)
    poke8(HCMD + 2, 12)
    poke8(HCMD + 3, 1)
    poke8(HCMD + 4, 2)                                       # Write Inquiry Mode: extended (names in the answer)
    HEVN = 0
    rlog(" | mode:")
    hsend(HCMD, 5)
    hpump(1000, 3141)
    poke8(HCMD, 1)
    poke8(HCMD + 1, 1)
    poke8(HCMD + 2, 4)
    poke8(HCMD + 3, 5)
    poke8(HCMD + 4, 51)                                      # the general inquiry code 0x9E8B33
    poke8(HCMD + 5, 139)
    poke8(HCMD + 6, 158)
    poke8(HCMD + 7, 8)
    poke8(HCMD + 8, 0)
    HEVN = 0
    rlog(" | inquiry:")
    HRAW = 0
    hsend(HCMD, 9)                                           # Inquiry: the general code, 8 x 1.28 s
    r = hpump(15000, 1025)
    rlog(" | bytes heard ")
    rnum(HRAW)
    rlog(" | ")
    if r == 2:
        rlog("done")
    elif r == 3:
        rlog("refused")
    else:
        rlog("no end heard (")
        rnum(HEVN)
        rlog(" replies) - still there? ")
        HEVN = 99
        pcopy(HCMD, "\x01\x09\x10\x00")
        hsend(HCMD, 4)
        rnum(hpump(1500, 4105))
    i = 0
    while i < peek(RADB + 20) and i < 6:
        e = RADB + 3200 + i * 48
        if peek8(e + 16) == 0:
            poke8(HCMD, 1)
            poke8(HCMD + 1, 25)
            poke8(HCMD + 2, 4)
            poke8(HCMD + 3, 10)
            k = 0
            while k < 6:
                poke8(HCMD + 4 + k, peek8(e + k))
                k = k + 1
            poke8(HCMD + 10, 1)
            poke8(HCMD + 11, 0)
            poke8(HCMD + 12, 0)
            poke8(HCMD + 13, 0)
            hsend(HCMD, 14)                                  # Remote Name Request
            hpump(6000, 1049)
        i = i + 1
    rlog(" | bt devices: ")
    rnum(peek(RADB + 20))
    poke(RADB + 12, 3)
    return 1


def radchild():
    # the radios' process: the inventory now; each radio when it is switched on
    global RLOGN, FWB2
    FWB2 = sys6(192, 0, 65536, 3, 34, -1, 0)
    rinv()
    wup = 0
    bup = 0
    t = 0
    while 1:
        if peek(RADB) == 1 and wup == 0:
            wup = 1
            poke(RADB + 8, 1)
            rsystem()
            pid = sys(2, 0, 0, 0)
            if pid == 0:
                fwhelper()
                sys(1, 0, 0, 0)
            rmods()
            if wlanup() == 1:
                poke(RADB + 8, 2)
                wscan()
                poke(RADB + 8, 3)
            else:
                poke(RADB + 8, 9)
        if peek(RADB) == 1 and wup == 1 and peek(RADB + 8) == 3 and t % 100 == 0:
            wscan()                                          # every 20 s, while Wi-Fi is on
        if peek(RADB + 4) == 1 and bup == 0:
            bup = 1
            poke(RADB + 12, 1)
            rsystem()
            if bton() == 1:
                btscan()
        if peek(RADB + 4) == 1 and bup == 1 and peek(RADB + 12) == 3 and t % 300 == 0 and t > 0:
            btscan()                                         # every minute, while Bluetooth is on
        if peek(RADB) == 0 and wup == 1:
            wup = 0
            if WSOCK >= 0:
                pcopy(IFR, WIF)
                sys(54, WSOCK, 35091, IFR)
                poke(IFR + 16, peek(IFR + 16) & (-2))
                sys(54, WSOCK, 35092, IFR)                   # wlan0 down
            poke(RADB + 8, 0)
        if peek(RADB + 4) == 0 and bup == 1:
            bup = 0
            poke(RADB + 12, 0)
        if RLOGN > 1900:
            RLOGN = 0
        tsleep(200)
        t = t + 1
    return 0


def radstart():
    global RCHILD
    pid = sys(2, 0, 0, 0)
    if pid == 0:
        radchild()
        sys(1, 0, 0, 0)
    RCHILD = pid
    return 0


def radlist(tag):
    # Settings - Wi-Fi / Bluetooth: the radio's state, what it found
    k = anchor(tag)
    if k < 0:
        return 0
    x = slot(k, 2)
    y = slot(k, 3)
    if pagedata(1) > 0 and y >= pagedata(1):
        y = y - SCROLL
    tclear()
    if tag == 3:
        st = peek(RADB + 8)
        n = peek(RADB + 16)
    else:
        st = peek(RADB + 12)
        n = peek(RADB + 20)
    if st == 0:
        tput("Off - switch it on to search")
    if st == 1:
        tput("Starting the chip ...")
    if st == 2:
        tput("Searching ...")
    if st == 3:
        tnum(n, 0)
        if tag == 3:
            tput(" networks found (it searches again every 20 s)")
        else:
            tput(" devices found (again every minute)")
    if st == 9:
        tput("It did not start - the senses page tells why")
    tdraw(2, x + 8, y + 22, 0, 0x8E8E93, 256, 0)
    i = 0
    while i < n and i < 7:
        ry = y + 40 + i * 70
        glass(x, ry, 430, 62, 14, 0x1C1C1E, 256, 0)
        tclear()
        if tag == 3:
            e = RADB + 128 + i * 48
            if peek8(e) == 0:
                tput("(a hidden network)")
            else:
                tput(e)
            tdraw(0, x + 20, ry + 28, 0, 0xFFFFFF, 256, 0)
            tclear()
            tput("signal ")
            tnum(peek(e + 36), 0)
            tput(" dBm - channel ")
            tnum(peek(e + 40), 0)
            if peek(e + 44) == 1:
                tput(" - locked")
            else:
                tput(" - open")
        else:
            e = RADB + 3200 + i * 48
            if peek8(e + 16) == 0:
                tput("(no name)")
            else:
                tput(e + 16)
            tdraw(0, x + 20, ry + 28, 0, 0xFFFFFF, 256, 0)
            tclear()
            k = 5
            while k >= 0:
                hex2(peek8(e + k))
                if k > 0:
                    tput(":")
                k = k - 1
            if peek(e + 8) != 0:
                tput("  ")
                tnum(peek(e + 8), 0)
                tput(" dBm")
        tdraw(2, x + 20, ry + 50, 0, 0x8E8E93, 256, 0)
        i = i + 1
    return 0



# ---- Screacher: devices talking by sound, speaker to microphone (M0.9.50; v2 M0.9.54) -------------------------------
# Screacher v2, the same as tools/mobile/screacher.html. 17 data tones 1000 + 125 k Hz (k 0..16), the markers L 700 and
# H 3300 Hz - all under 3400 Hz, what a phone's microphone passes, and under half of 8000 Hz, the recorder's own rate.
# 80 ms a tone. A frame: HELLO (L H L H L), the data, BYE (H L H L H). The data: bytes [kind << 4 | seq, length,
# text..., CRC-16 high, low], each byte two 4-bit values (high first); a value v is sung as tone t = (previous + 1 + v)
# mod 17, the previous starting at 0 - no tone ever follows itself, so each change of tone is one symbol, no clock.
# Kinds: 0 a message, 1 OK (heard whole), 2 again (heard broken). A message not confirmed in 4 s is sung again (3 tries).

def tset(k, f):
    poke8(SH + 2052 + k * 2, f & 255)
    poke8(SH + 2053 + k * 2, (f >> 8) & 255)
    return k + 1


def tnib(k, v):
    global TPREV
    TPREV = (TPREV + 1 + v) % 17
    return tset(k, 1000 + 125 * TPREV)


def tbyte(k, b):
    k = tnib(k, (b >> 4) & 15)
    return tnib(k, b & 15)


def tcrc(c, b):
    # CRC-16/CCITT, one byte more
    c = c ^ (b << 8)
    j = 0
    while j < 8:
        if (c & 32768) != 0:
            c = ((c << 1) ^ 4129) & 65535
        else:
            c = (c << 1) & 65535
        j = j + 1
    return c


def ttrill(k, a, b):
    k = tset(k, a)
    k = tset(k, b)
    k = tset(k, a)
    k = tset(k, b)
    return tset(k, a)


def tonesend(kind, sq, t):
    # a frame into the shared page, the sound process told to sing it
    global TUNE, SEQ, SNDT, NIDX, NREM, SPLAYED, STOTAL, TONT0, TONN, TPREV
    if SH == 0:
        return 0
    n = nlen(t)
    if n > 100:
        n = 100
    TPREV = 0
    k = 0
    k = tset(k, 0)
    k = tset(k, 0)                                           # two silences: the speaker and the listener settle
    k = ttrill(k, 700, 3300)                                 # HELLO
    hd = ((kind & 15) << 4) | (sq & 15)
    c = tcrc(65535, hd)
    k = tbyte(k, hd)
    c = tcrc(c, n)
    k = tbyte(k, n)
    i = 0
    while i < n:
        b = peek8(t + i)
        if b < 32 or b > 126:
            b = 63
        c = tcrc(c, b)
        k = tbyte(k, b)
        i = i + 1
    k = tbyte(k, (c >> 8) & 255)
    k = tbyte(k, c & 255)
    k = ttrill(k, 3300, 700)                                 # BYE
    k = tset(k, 0)
    poke(SH + 2048, k)
    NIDX = 0
    NREM = 0
    SPLAYED = 0
    STOTAL = k * 1764
    SEQ = SEQ + 1
    TUNE = 50
    SNDT = msnow()
    TONT0 = msnow()
    TONN = n
    poke8(VARS + 12, 1)
    if EARB != 0 and ESELF == 0:
        poke(EARB + 48, 1)                                   # the ear deaf to its own song
    soundstart()
    return 1


def ssend(t):
    # a message: sung, then the OK waited for
    global ESEQ, EPEND, EPTRY, EPST
    ESEQ = (ESEQ + 1) % 16
    pcopy(EPTXT, t)
    EPEND = 1
    EPTRY = 0
    EPST = 1
    return sattempt()


def sattempt():
    global EPTRY, EWAIT
    EPTRY = EPTRY + 1
    EWAIT = 0
    return tonesend(0, ESEQ, EPTXT)


def tones():
    # Screacher: what it does now (the mode), the tones, what to sing, what was heard and sung
    pagebg()
    header("Screacher", "< Home")
    tclear()
    tput("Ninux devices talking by sound")
    tdraw(2, W // 2, 88, 1, th(7), 256, 0)
    sf = -1
    if TUNE == 50 and CHILD > 0:
        sy = peek(SH + 16) // 1764
        if sy < peek(SH + 2048):
            sf = peek8(SH + 2052 + sy * 2) | (peek8(SH + 2053 + sy * 2) << 8)
    lab = -1
    fl = 1
    if EARPID > 0:
        lab = peek(EARB + 12)
        fl = peek(EARB + 40)
        if fl < 1:
            fl = 1
    k = 0
    while k < 19:                                            # the 19 tones: dim, the one sounding or heard lit
        x = 13 + k * 24
        f = 700
        if k < 17:
            f = 1000 + 125 * k
        if k == 18:
            f = 3300
        h = 6
        if EARPID > 0:
            h = peek(EARB + 1300 + k * 4) // fl * 2
            if h > 56:
                h = 56
            if h < 4:
                h = 4
        c = lerpc(th(2), th(0), 1, 3)
        if k >= 17:
            c = lerpc(th(4), th(0), 1, 3)
        if sf == f or k == lab:
            h = 66
            c = th(2)
            if k >= 17:
                c = th(4)
        glass(x, 180 - h, 18, h, 4, c, 256, 0)
        k = k + 1
    m = 0                                                    # the mode: off, waiting for hello, taking notes,
    if EARPID > 0:                                           # singing, waiting for OK
        m = 1
        if peek(EARB + 20) == 1:
            m = 2
    if TUNE == 50:
        m = 3
    elif EPEND == 1 and EWAIT == 1:
        m = 4
    k = 0
    while k < 5:
        x = 14 + k * 92
        c = th(1)
        tc = th(7)
        if k == m:
            c = th(2)
            tc = th(0)
        glass(x, 190, 88, 30, 15, c, 256, 0)
        tclear()
        tput(nth("off|hello?|notes|singing|OK?|", k))
        tdraw(2, x + 44, 210, 1, tc, 256, 0)
        k = k + 1
    tclear()
    if EARPID == 0:
        tput("not listening - Listen opens the microphone")
    elif peek(EARB) < 0:
        tput("the microphone did not open - its steps below")
    elif m == 2:
        tput("a hello heard - taking notes ...")
    elif peek(EARB) == 2 or peek(EARB) == 3:
        tput("listening ")
        tnum(peek(EARB + 28), 0)
        tput(" Hz - waiting for a hello")
    else:
        tput("opening the microphone ...")
    tdraw(2, W // 2, 240, 1, th(6), 256, 0)
    glass(20, 254, 440, 64, 14, th(1), 256, 0)
    if peek8(TONTXT) == 0:
        tclear()
        tput("Tap to write what to sing")
        tdraw(2, W // 2, 292, 1, th(7), 256, 0)
    else:
        wrap(TONTXT, 2, 400, 40, 270, 22, 0, 2, th(6), 0)
    if TUNE == 50:
        button(30, 328, 420, 52, "Singing ...", th(1), th(6))
    else:
        button(30, 328, 420, 52, "Sing it", th(2), th(0))
    if EARPID > 0:
        button(30, 388, 205, 48, "Stop listening", th(4), th(0))
    else:
        button(30, 388, 205, 48, "Listen", th(1), th(6))
    button(245, 388, 205, 48, "Self test", th(1), th(6))
    button(30, 444, 205, 48, "Sing hello", th(1), th(6))
    if ERANS == 1:
        button(245, 444, 205, 48, "Confirm: on", th(1), th(6))
    else:
        button(245, 444, 205, 48, "Confirm: off", th(1), th(6))
    tclear()                                                 # the last sung: its fate
    if EPST > 0:
        if EPST == 1 and EWAIT == 0:
            tput("singing ")
            tnum(EPTRY, 0)
            tput("/3")
        elif EPST == 1:
            tput("OK? ")
            tnum(EPTRY, 0)
            tput("/3")
        elif EPST == 2:
            tput("confirmed")
        elif EPST == 3:
            tput("never confirmed")
        elif EPST == 4:
            tput("sung, unconfirmed")
        tput(": ")
        tput(EPTXT)
    tdraw(2, W // 2, 514, 1, th(6), 256, 0)
    tclear()
    if peek8(EHEARD) != 0 or EHN0 > 0:
        tput("heard ")
        tnum(EHIN, 0)
        if EHOK == 1:
            tput(": ")
        else:
            tput(", broken: ")
        tput(EHEARD)
    else:
        tput("heard: nothing yet")
    tdraw(2, W // 2, 540, 1, th(6), 256, 0)
    tclear()
    if ESRES == 1:
        tput("self test passed - the PLAY heard itself")
    elif ESRES == 2:
        tput("self test: heard broken - closer, louder, quieter room")
    elif ESRES == 3:
        tput("self test: heard nothing of itself")
    if CHILD > 0 and peek(SH + 44) > 0 and peek(SH + 44) < 8000:
        tclear()
        tput("the speaker opened below 8000 Hz")
    tdraw(2, W // 2, 566, 1, th(7), 256, 0)
    if EARPID > 0:
        tclear()
        tput("notes: ")
        tput(EARB + 1200)
        tdraw(2, W // 2, 592, 1, th(7), 256, 0)
    k = 0
    while k < 2:
        tclear()
        tput(nth("The other end: tools/mobile/screacher.html in Chrome. Self test|first on both; 10 to 30 cm, speaker to microphone.|", k))
        tdraw(2, W // 2, 622 + k * 22, 1, th(7), 256, 0)
        k = k + 1
    if EARPID > 0:
        wrap(EARB + 256, 2, 440, 20, 680, 20, 0, 8, th(7), 0)
    return 0


def tonestap(x, y):
    global ERANS, ESELF, ESRES
    if y < 76:
        return goto(P_HOME2)
    if y >= 388 and y < 436:
        if x < 240:
            if EARPID > 0:
                return earstop()
            return earstart()
        if TUNE == 50:
            return 0
        earstart()
        ESELF = 1
        ESRES = 0
        poke(EARB + 48, 0)
        return tonesend(0, 0, "Screacher self test")
    if y >= 444 and y < 492 and x >= 240:
        ERANS = 1 - ERANS
        return 1
    if TUNE == 50:
        return 0
    if y >= 254 and y < 318:
        return startedit(TONTXT, 100, 5)
    if y >= 328 and y < 380:
        if peek8(TONTXT) == 0:
            return toast("Write something to sing first")
        return ssend(TONTXT)
    if y >= 444 and y < 492:
        return ssend("Hello from NinuxOS on the Xperia PLAY")
    return 0


# ---- Screacher's ear (M0.9.51): the microphone (msm_pcm_in) heard in its own process ---------------------------------
# Every 10 ms the 19 tones' strength over the last 30 ms (a sine and a cosine summed against each, in integers); the
# strongest is "heard" only when it stands well over the rest and over the room's noise. Two modes, as the page's:
# waiting for a hello (strict: only the hello trill, 4 alternations of L and H, opens a message) and taking notes
# (looser: each new data tone held 30 ms is one symbol, until the frame's length is read, the bye comes, or 1.2 s of
# nothing). Shared page EARB: 0 state (1 opening, 2 the microphone, 3 a test file, -1 failed), 4 run (1) / stop (0),
# 12 the tone heard (-1), 16 frames heard, 20 taking notes, 24 hops, 28 the rate, 32 the last one whole, 40 the noise,
# 44 the test file ended, 48 deaf (its own song), 52 its kind, 56 its seq, 60 why it ended, 256 the steps (text),
# 1024 the last frame's text, 1200 the notes (text), 1300 the 19 strengths

def eput(t):
    k = nlen(EARB + 256)
    i = 0
    while peek8(t + i) != 0 and k < 700:
        poke8(EARB + 256 + k, peek8(t + i))
        k = k + 1
        i = i + 1
    poke8(EARB + 256 + k, 0)
    return 0


def enum(n):
    eput(numtext(n, 0))
    return 0


def earstart():
    global EARPID, EHN0
    if EARPID > 0 or EARB == 0:
        return 0
    k = 0
    while k < 2048:
        poke(EARB + k * 4, 0)
        k = k + 1
    poke(EARB + 12, -1)
    poke(EARB + 4, 1)
    poke(EARB, 1)
    EHN0 = 0
    pid = sys(2, 0, 0, 0)
    if pid == 0:
        earchild()
        sys(1, 0, 0, 0)
    EARPID = pid
    return 1


def earstop():
    global EARPID
    if EARPID > 0:
        poke(EARB + 4, 0)                                    # the ear closes the microphone and ends
        sys(114, EARPID, 0, 1)                               # (wait4, not waiting: no zombie left when it has)
    EARPID = 0
    return 1


def earmic():
    # the microphone among the sound devices: a handset's "tx" first, then the speakerphone's, then any "tx"
    global CTLFD, DEVL
    if CTLFD < 0:
        CTLFD = mkmisc("/dev/msm_audio_dev_ctrl", "/sys/class/misc/msm_audio_dev_ctrl/dev")
    if CTLFD < 0:
        eput("no msm_audio_dev_ctrl")
        return -1
    if sys(54, CTLFD, -2147196652, NUMB) < 0:
        eput("the devices could not be counted")
        return -1
    n = peek(NUMB)
    if n > 60:
        n = 60
    if DEVL == 0:
        DEVL = sys6(192, 0, 8192, 3, 34, -1, 0)
    poke(DLST, n)
    poke(DLST + 4, DEVL)
    if sys(54, CTLFD, -1073192683, DLST) < 0:
        eput("the devices could not be listed")
        return -1
    st = 72
    c = peek8(DEVL + 72 + 8)
    if n > 1 and (c < 97 or c > 122):
        st = 52
    pick = -1
    w = 0
    while w < 3:
        i = 0
        while i < n and pick < 0:
            nm = DEVL + i * st + 8
            if has(nm, "tx") == 1 and has(nm, "voice") == 0 and has(nm, "bt") == 0 and has(nm, "fm") == 0:
                if (w == 0 and has(nm, "handset") == 1) or (w == 1 and has(nm, "speaker") == 1) or w == 2:
                    pick = i
            i = i + 1
        w = w + 1
    if pick < 0:
        eput("no microphone among the devices")
        return -1
    eput("mic: ")
    eput(DEVL + pick * st + 8)
    poke(NUMB, peek(DEVL + pick * st))
    eput(" on ")
    r = sys(54, CTLFD, 1074028822, NUMB)                     # AUDIO_ENABLE_SND_DEVICE
    enum(r)
    if r == -16:
        eput(" (already on)")
    return peek(DEVL + pick * st)


def earroute(sess, dev):
    # ALSA's "Record" (session, device, 1): the recording joined to the microphone, as Android's audio does
    global MXIDS
    fd = sys(5, "/dev/snd/controlC0", 2, 0)
    if fd < 0:
        eput(" | no controlC0")
        return 0
    k = 0
    while k < 72:
        poke8(MXL + k, 0)
        k = k + 1
    if sys(54, fd, -1069001456, MXL) < 0:
        sys(6, fd, 0, 0)
        return 0
    n = peek(MXL + 12)
    if n > 200:
        n = 200
    if MXIDS == 0:
        MXIDS = sys6(192, 0, 12800, 3, 34, -1, 0)
    poke(MXL, 0)
    poke(MXL + 4, n)
    poke(MXL + 16, MXIDS)
    sys(54, fd, -1069001456, MXL)
    used = peek(MXL + 8)
    if used > n:
        used = n
    done = 0
    k = 0
    while k < used:
        nm = MXIDS + k * 64 + 16
        if done == 0 and nlen(nm) == 6 and has(nm, "record") == 1:
            eput(" | Record ")
            enum(mroute(fd, MXIDS + k * 64, sess, dev))
            done = 1
        k = k + 1
    if done == 0:
        eput(" | no Record control")
    sys(6, fd, 0, 0)
    return done


def earopen():
    # 1 with the microphone open and started (EFD, ESR, ECH, EBS), or 0
    global EFD, ESR, ECH, EBS
    fd = sys(5, "/ear.test.pcm", 0, 0)                       # the emulator's test: a recording (8000 Hz, mono)
    if fd >= 0:
        EFD = fd
        ESR = 8000
        ECH = 1
        EBS = 320
        eput("a test recording")
        poke(EARB, 3)
        return 1
    dev = earmic()
    fd = mkmisc("/dev/msm_pcm_in", "/sys/class/misc/msm_pcm_in/dev")
    if fd >= 0 or fd == -13:                                 # the node is there: opened again for reading only -
        if fd >= 0:                                          # the 7x30's recorder refuses read + write (-13,
            sys(6, fd, 0, 0)                                 # "non tunnel encoding is not supported")
        fd = sys(5, "/dev/msm_pcm_in", 0, 0)
    if fd < 0:
        eput(" | no msm_pcm_in (")
        enum(fd)
        eput(")")
        return 0
    sys(54, fd, -2147196669, ECFG)                           # AUDIO_GET_CONFIG
    eput(" | its own: ")
    enum(peek(ECFG))
    eput(" x ")
    enum(peek(ECFG + 4))
    eput(", ")
    enum(peek(ECFG + 12))
    eput(" Hz")
    k = 0
    r = -1
    while k < 4 and r < 0:
        rate = nthnum("8000|16000|11025|22050|", k)          # 8000 first: its own, and all the tones under 4000
        poke(ECFG + 8, 1)
        poke(ECFG + 12, rate)
        r = sys(54, fd, 1074028804, ECFG)                    # AUDIO_SET_CONFIG: mono, the rate
        eput(" | ")
        enum(rate)
        eput(" set ")
        enum(r)
        k = k + 1
    sys(54, fd, -2147196669, ECFG)
    ESR = peek(ECFG + 12)
    ECH = peek(ECFG + 8)
    EBS = peek(ECFG)
    if ESR < 8000 or ESR > 48000:
        ESR = 8000
    if ECH < 1 or ECH > 2:
        ECH = 1
    if EBS <= 0 or EBS > 16384:
        EBS = 2048
    eput(" -> ")
    enum(EBS)
    eput(" bytes, ")
    enum(ECH)
    eput(" ch, ")
    enum(ESR)
    eput(" Hz")
    poke(ESESS, 0)
    sys(54, fd, -2147327662, ESESS)                          # AUDIO_GET_SESSION_ID
    ss = peek(ESESS) & 65535
    eput(" | session ")
    enum(ss)
    if dev >= 0:
        poke(ROUTEB, 3)                                      # AUDIO_ROUTE_STREAM_REC
        poke(ROUTEB + 4, ss)
        poke(ROUTEB + 8, dev)
        eput(" route ")
        enum(sys(54, CTLFD, 1074553112, ROUTEB))
        earroute(ss, dev)
    r = sys(54, fd, 1074028800, 0)                           # AUDIO_START
    eput(" | start ")
    enum(r)
    if r < 0:
        sys(6, fd, 0, 0)
        return 0
    EFD = fd
    poke(EARB, 2)
    return 1


def nthnum(lst, k):
    nthcopy(ENT, lst, k)
    return numat(ENT)


def earreset():
    global EMODE, EMK, EMKN, EGAP, ELAST, EPRV, EQUIET, ENIB, EBYE, EBYEN, EIGN
    EMODE = 0
    EMK = -1
    EMKN = 0
    EGAP = 0
    ELAST = -1
    EPRV = 0
    EQUIET = 0
    ENIB = 0
    EBYE = -1
    EBYEN = 0
    EIGN = 0
    poke(EARB + 20, 0)
    return 0


def earchild():
    global EBUF, ECNT, EHN, ECUR, ERUN, EFL
    if earopen() == 0:
        poke(EARB, -1)
        while peek(EARB + 4) == 1:
            tsleep(200)
        return 0
    poke(EARB + 28, ESR)
    EBUF = sys6(192, 0, 65536, 3, 34, -1, 0)
    k = 0
    while k < 256:
        poke(ESIN + k * 4, sine(k) // 256)                   # -125 .. 125
        k = k + 1
    k = 0
    while k < 19:
        f = 700
        if k < 17:
            f = 1000 + 125 * k
        if k == 18:
            f = 3300
        poke(EINC + k * 4, f * 65536 // ESR * 256)
        poke(EPH + k * 4, 0)
        poke(EACI + k * 4, 0)
        poke(EACQ + k * 4, 0)
        k = k + 1
    hop = ESR // 100
    ECNT = 0
    EHN = 0
    ECUR = -1
    ERUN = 0
    EFL = 0
    earreset()
    poke8(EARB + 1200, 0)
    step = 2 * ECH
    deaf = 0
    while peek(EARB + 4) == 1:
        n = sys(3, EFD, EBUF, EBS)
        if peek(EARB + 48) == 1:
            deaf = 30                                        # its own song: nothing heard, and 300 ms after it
        if n <= 0:
            if peek(EARB) == 3:
                earrun(ECUR, ERUN)                           # the test recording's end
                if EMODE == 1:
                    earfinish(4)
                ECUR = -1
                ERUN = 0
                poke(EARB + 44, 1)
            else:
                eput(" | read ")
                enum(n)
            tsleep(100)
        else:
            i = 0
            while i + 1 < n:
                v = peek8(EBUF + i) | (peek8(EBUF + i + 1) << 8)
                if v >= 32768:
                    v = v - 65536
                x = v >> 4
                b = 0
                while b < 19:
                    ph = peek(EPH + b * 4) + peek(EINC + b * 4)
                    poke(EPH + b * 4, ph)
                    ix = (ph >> 16) & 255
                    poke(EACI + b * 4, peek(EACI + b * 4) + x * peek(ESIN + ((ix + 64) & 255) * 4))
                    poke(EACQ + b * 4, peek(EACQ + b * 4) + x * peek(ESIN + ix * 4))
                    b = b + 1
                ECNT = ECNT + 1
                if ECNT >= hop:
                    ECNT = 0
                    earhop(deaf)
                    if deaf > 0 and peek(EARB + 48) == 0:
                        deaf = deaf - 1
                i = i + step
    if peek(EARB) != 3:
        sys(54, EFD, 1074028801, 0)                          # AUDIO_STOP
    sys(6, EFD, 0, 0)
    return 0


def earhop(deaf):
    # 10 ms more: the 19 strengths over the last 30 ms, the tone heard (or none), runs into symbols
    global EHN, ECUR, ERUN, EFL, EQUIET, EGAP, EMKN, EIGN
    sl = EHN % 3
    best = -1
    bv = 0
    sm = 0
    b = 0
    while b < 19:
        poke(EBI + (b * 3 + sl) * 4, peek(EACI + b * 4))
        poke(EBQ + (b * 3 + sl) * 4, peek(EACQ + b * 4))
        poke(EACI + b * 4, 0)
        poke(EACQ + b * 4, 0)
        si = peek(EBI + b * 12) + peek(EBI + b * 12 + 4) + peek(EBI + b * 12 + 8)
        sq = peek(EBQ + b * 12) + peek(EBQ + b * 12 + 4) + peek(EBQ + b * 12 + 8)
        if si < 0:
            si = 0 - si
        if sq < 0:
            sq = 0 - sq
        m = si + sq // 2                                     # the strength: the larger and half the smaller
        if sq > si:
            m = sq + si // 2
        m = m >> 4
        poke(EARB + 1300 + b * 4, m)
        sm = sm + m
        if m > bv:
            bv = m
            best = b
        b = b + 1
    EHN = EHN + 1
    poke(EARB + 24, EHN)
    if EHN < 3:
        return 0
    rest = (sm - bv) // 18
    lo = rest
    if bv < lo:
        lo = bv
    if EFL == 0:
        EFL = lo + 1
    EFL = EFL + (lo - EFL) // 64
    if EFL < 1:
        EFL = 1
    poke(EARB + 40, EFL)
    lab = -1
    if EMODE == 0:                                           # waiting for a hello: strict
        if bv > 600 and bv > 3 * rest and bv > 5 * EFL:
            lab = best
    elif bv > 400 and bv * 10 > 22 * rest and bv * 10 > 28 * EFL:
        lab = best                                           # taking notes: looser
    if deaf > 0:
        lab = -1
        if EMODE == 1 or EMKN > 0:
            earreset()
    poke(EARB + 12, lab)
    if lab == ECUR:
        ERUN = ERUN + 1
    else:
        earrun(ECUR, ERUN)
        ECUR = lab
        ERUN = 1
    if EIGN > 0:
        EIGN = EIGN - 1
    if EMODE == 1:
        EQUIET = EQUIET + 1
        if EQUIET > 120:
            earfinish(3)                                     # 1.2 s of nothing new
    elif EMKN > 0:
        EGAP = EGAP + 1
        if EGAP > 40:
            EMKN = 0
    return 1


def earrun(lab, hops):
    # a run of one tone ended (-1: silence or noise)
    global EMODE, EMK, EMKN, EGAP, ELAST, EPRV, EQUIET, ENIB, EBYE, EBYEN
    if EMODE == 0:
        if EIGN > 0:
            return 0
        if lab >= 17:
            if hops >= 3 and hops <= 20:
                if EMKN > 0 and EMK == lab:
                    EMKN = 0
                EMK = lab
                EMKN = EMKN + 1
                EGAP = 0
                if EMKN >= 4:
                    earreset()
                    EMODE = 1                                # the hello: taking notes
                    poke(EARB + 20, 1)
                    poke8(EARB + 1200, 0)
        elif lab >= 0 and hops >= 3:
            EMKN = 0
        return 0
    if lab < 0 or hops < 3:
        return 0
    if lab >= 17:
        if ENIB == 0:
            return 0                                         # the hello's last tones
        if EBYEN == 0 or EBYE != lab:
            EBYE = lab
            EBYEN = EBYEN + 1
        if EBYEN >= 2:
            earfinish(1)                                     # the bye
        return 0
    EBYEN = 0
    if lab == ELAST:
        return 0                                             # the same tone, broken by a dip: one symbol
    ELAST = lab
    EQUIET = 0
    v = (lab - EPRV - 1 + 34) % 17
    EPRV = lab
    if v > 15:
        v = 15
    if ENIB < 240:
        if (ENIB & 1) == 0:
            poke8(EMSG + ENIB // 2, v << 4)
        else:
            poke8(EMSG + ENIB // 2, peek8(EMSG + ENIB // 2) | v)
    k = nlen(EARB + 1200)
    if k >= 44:
        i = 0
        while i < 43:
            poke8(EARB + 1200 + i, peek8(EARB + 1201 + i))
            i = i + 1
        k = 43
    poke8(EARB + 1200 + k, peek8(HEXD + v))
    poke8(EARB + 1201 + k, 0)
    ENIB = ENIB + 1
    if ENIB >= 4 and ENIB >= 2 * (peek8(EMSG + 1) + 4):
        earfinish(2)                                         # its whole length
    return 1


def earfinish(why):
    # the frame's end: taken apart, checked, told to the screen's side
    global EIGN
    nb = ENIB // 2
    if nb >= 2:
        ln = peek8(EMSG + 1)
        ok = 0
        if nb == ln + 4:
            c = 65535
            i = 0
            while i < ln + 2:
                c = tcrc(c, peek8(EMSG + i))
                i = i + 1
            if c == peek8(EMSG + ln + 2) * 256 + peek8(EMSG + ln + 3):
                ok = 1
        tl = ln
        if tl > nb - 2:
            tl = nb - 2
        if tl > 100:
            tl = 100
        i = 0
        while i < tl:
            c = peek8(EMSG + 2 + i)
            if c < 32 or c > 126:
                c = 63
            poke8(EARB + 1024 + i, c)
            i = i + 1
        poke8(EARB + 1024 + i, 0)
        poke(EARB + 52, peek8(EMSG) >> 4)
        poke(EARB + 56, peek8(EMSG) & 15)
        poke(EARB + 60, why)
        poke(EARB + 32, ok)
        poke(EARB + 16, peek(EARB + 16) + 1)
    earreset()
    EIGN = 60                                                # its bye still sounding: not a new hello
    return 1


def eartick():
    # the screen's side, every frame: the ear deaf while it sings; a frame heard - an OK for what it sang, or a
    # message (kept, told, confirmed); its own message sung again when no OK came
    global EHN0, EHOK, ESELF, ESRES, EWAIT, EWT, EPEND, EPST, EACKK, EACKS, EACKT, ELSEQ, EHIN, ESELFT
    if EARB == 0:
        return 0
    hit = 0
    if TUNE != 50 and peek(EARB + 48) == 1:
        poke(EARB + 48, 0)
    if EPEND == 1 and EWAIT == 0 and TUNE != 50:
        if EARPID > 0:
            EWAIT = 1                                        # sung: now its OK is waited for
            EWT = msnow()
        else:
            EPEND = 0
            EPST = 4
        hit = 1
    if EPEND == 1 and EWAIT == 1 and msnow() - EWT > 4000:
        if EPTRY < 3:
            sattempt()
        else:
            EPEND = 0
            EPST = 3
        hit = 1
    if ESELF == 1 and TUNE != 50:
        if ESELFT == 0:
            ESELFT = msnow()
        if msnow() - ESELFT > 1500:
            ESELF = 0
            ESELFT = 0
            if ESRES == 0:
                ESRES = 3
            hit = 1
    if EACKK > 0 and TUNE != 50 and msnow() >= EACKT:
        tonesend(EACKK - 1, EACKS, "")                       # the OK (kind 1) or "again" (2)
        EACKK = 0
    if EARPID <= 0:
        return hit
    n = peek(EARB + 16)
    if n == EHN0:
        return hit
    EHN0 = n
    kd = peek(EARB + 52)
    sq = peek(EARB + 56)
    ok = peek(EARB + 32)
    if ESELF == 1:
        if ok == 1 and findw(EARB + 1024, "self test") >= 0:
            ESRES = 1
            toast("Self test passed: the PLAY heard itself")
        else:
            ESRES = 2
        return 1
    if kd == 1 or kd == 2:
        if EPEND == 1 and EWAIT == 1 and sq == ESEQ:
            if kd == 1 and ok == 1:
                EPEND = 0
                EPST = 2
                toast("Screacher: confirmed")
            elif EPTRY < 3:
                sattempt()
        return 1
    if kd != 0:
        return 1
    again = 0
    if ok == 1 and sq == ELSEQ and eqs(EHEARD, EARB + 1024) == 1:
        again = 1                                            # its OK was lost: sung again - not shown twice
    if ok == 1:
        ELSEQ = sq
    if again == 0:
        pcopy(EHEARD, EARB + 1024)
        EHOK = ok
        EHIN = EHIN + 1
        if PAGE != P_TONES:
            toast("Screacher heard a message")
    if ERANS == 1:
        EACKS = sq
        EACKT = msnow() + 400
        if ok == 1:
            EACKK = 2
        else:
            EACKK = 3
    return 1


def eqs(a, b):
    i = 0
    while peek8(a + i) == peek8(b + i) and peek8(a + i) != 0:
        i = i + 1
    if peek8(a + i) == peek8(b + i):
        return 1
    return 0


def themeinit():
    # each theme: background, card, four accents, text, dim, then the combination's own four colours - the
    # combinations are Sanzo Wada's (Haishoku Soukan, 1933-34: A Dictionary of Color Combinations), the colours as
    # the open data set github.com/mattdesl/dictionary-of-colour-combinations gives them
    poke(TH + 0, 0x000000)
    poke(TH + 4, 0x1C1C1E)
    poke(TH + 8, 0x0A84FF)
    poke(TH + 12, 0x30D158)
    poke(TH + 16, 0xFF9500)
    poke(TH + 20, 0xFF375F)
    poke(TH + 24, 0xFFFFFF)
    poke(TH + 28, 0x8E8E93)
    poke(TH + 32, 0x0A84FF)
    poke(TH + 36, 0x30D158)
    poke(TH + 40, 0xFF9500)
    poke(TH + 44, 0xFF375F)
    poke(TH + 48, 0x050C1A)
    poke(TH + 52, 0x0C1E3E)
    poke(TH + 56, 0xFFDD00)
    poke(TH + 60, 0xBB7125)
    poke(TH + 64, 0x00978D)
    poke(TH + 68, 0xFFEC72)
    poke(TH + 72, 0xFFDD00)
    poke(TH + 76, 0x8E7E0B)
    poke(TH + 80, 0x1C4286)
    poke(TH + 84, 0x00978D)
    poke(TH + 88, 0xBB7125)
    poke(TH + 92, 0xFFDD00)
    poke(TH + 96, 0x001A17)
    poke(TH + 100, 0x003E36)
    poke(TH + 104, 0xFFDD00)
    poke(TH + 108, 0x00B49B)
    poke(TH + 112, 0xE2625E)
    poke(TH + 116, 0xFFEC72)
    poke(TH + 120, 0xFFDD00)
    poke(TH + 124, 0x8C850A)
    poke(TH + 128, 0x004F46)
    poke(TH + 132, 0xE2625E)
    poke(TH + 136, 0x00B49B)
    poke(TH + 140, 0xFFDD00)
    poke(TH + 144, 0x16181A)
    poke(TH + 148, 0x343A3E)
    poke(TH + 152, 0xF8ED43)
    poke(TH + 156, 0xF15A30)
    poke(TH + 160, 0xBB7125)
    poke(TH + 164, 0xFBF597)
    poke(TH + 168, 0xF8ED43)
    poke(TH + 172, 0x928D30)
    poke(TH + 176, 0x111314)
    poke(TH + 180, 0xBB7125)
    poke(TH + 184, 0xF15A30)
    poke(TH + 188, 0xF8ED43)
    poke(TH + 192, 0x16181A)
    poke(TH + 196, 0x343A3E)
    poke(TH + 200, 0xEEA78C)
    poke(TH + 204, 0xF37420)
    poke(TH + 208, 0x009465)
    poke(TH + 212, 0xF5CEBF)
    poke(TH + 216, 0xF2F2F2)
    poke(TH + 220, 0x8F8F90)
    poke(TH + 224, 0x111314)
    poke(TH + 228, 0x009465)
    poke(TH + 232, 0xF37420)
    poke(TH + 236, 0xEEA78C)
    poke(TH + 240, 0x0C051A)
    poke(TH + 244, 0x1D0D3E)
    poke(TH + 248, 0xFFDD00)
    poke(TH + 252, 0xA6A159)
    poke(TH + 256, 0xD46D7A)
    poke(TH + 260, 0xFFEC72)
    poke(TH + 264, 0xFFDD00)
    poke(TH + 268, 0x917B0B)
    poke(TH + 272, 0x1E0E3F)
    poke(TH + 276, 0xD46D7A)
    poke(TH + 280, 0xA6A159)
    poke(TH + 284, 0xFFDD00)
    poke(TH + 288, 0x16181A)
    poke(TH + 292, 0x343A3E)
    poke(TH + 296, 0xB6BFC1)
    poke(TH + 300, 0x00B49B)
    poke(TH + 304, 0xF15A30)
    poke(TH + 308, 0xD6DBDC)
    poke(TH + 312, 0xF2F2F2)
    poke(TH + 316, 0x8F8F90)
    poke(TH + 320, 0x111314)
    poke(TH + 324, 0xF15A30)
    poke(TH + 328, 0x00B49B)
    poke(TH + 332, 0xB6BFC1)
    poke(TH + 336, 0x091A18)
    poke(TH + 340, 0x163E3A)
    poke(TH + 344, 0xFBE6A0)
    poke(TH + 348, 0xE2B540)
    poke(TH + 352, 0xDA525D)
    poke(TH + 356, 0xFCF1CA)
    poke(TH + 360, 0xFBE6A0)
    poke(TH + 364, 0x8E8A62)
    poke(TH + 368, 0x112F2C)
    poke(TH + 372, 0xDA525D)
    poke(TH + 376, 0xE2B540)
    poke(TH + 380, 0xFBE6A0)
    poke(TH + 384, 0x131A12)
    poke(TH + 388, 0x2E3E2B)
    poke(TH + 392, 0xFDBF68)
    poke(TH + 396, 0xF8B6BA)
    poke(TH + 400, 0x986F2D)
    poke(TH + 404, 0xFDDBAB)
    poke(TH + 408, 0xF2F2F2)
    poke(TH + 412, 0x8D908D)
    poke(TH + 416, 0x253122)
    poke(TH + 420, 0x986F2D)
    poke(TH + 424, 0xF8B6BA)
    poke(TH + 428, 0xFDBF68)
    poke(TH + 432, 0x0F101A)
    poke(TH + 436, 0x25283E)
    poke(TH + 440, 0xA5C8D1)
    poke(TH + 444, 0xD8A37B)
    poke(TH + 448, 0xD96629)
    poke(TH + 452, 0xCDE0E5)
    poke(TH + 456, 0xF2F2F2)
    poke(TH + 460, 0x8B8C90)
    poke(TH + 464, 0x40456A)
    poke(TH + 468, 0xD96629)
    poke(TH + 472, 0xD8A37B)
    poke(TH + 476, 0xA5C8D1)
    poke(TH + 480, 0x1A0F14)
    poke(TH + 484, 0x3E2530)
    poke(TH + 488, 0xB5B1D8)
    poke(TH + 492, 0xF37F94)
    poke(TH + 496, 0xBC892B)
    poke(TH + 500, 0xD6D4E9)
    poke(TH + 504, 0xF2F2F2)
    poke(TH + 508, 0x908B8E)
    poke(TH + 512, 0x704357)
    poke(TH + 516, 0xBC892B)
    poke(TH + 520, 0xF37F94)
    poke(TH + 524, 0xB5B1D8)
    poke(TH + 528, 0x131A12)
    poke(TH + 532, 0x2E3E2B)
    poke(TH + 536, 0xF8ED43)
    poke(TH + 540, 0x62C6BF)
    poke(TH + 544, 0xFBF597)
    poke(TH + 548, 0xFBF597)
    poke(TH + 552, 0xF8ED43)
    poke(TH + 556, 0x908E2C)
    poke(TH + 560, 0x253122)
    poke(TH + 564, 0x62C6BF)
    poke(TH + 568, 0xF8ED43)
    poke(TH + 572, 0xFBF597)
    return 0


def main():
    global RADB, EARB, RDIR, XDIR, ENTS, CLEAN, XBG, WPB, TELB, ANT, OLDB, NEWB, EVD, RIPT, SCROLL, WPF, WVEL, WPH, LBUF, MIXP, BGT, SH, SNDP, MSHOWN, TOASTT, LPF, ALD, MSG, TICK, IDLE, SHOWT, FB, LINE, ROFF, GOFF, BOFF, M, W, H, SFD, LASTMIN, NIMG, OIMG, OPG, OSL, OFN, TXT, CR, COMP, NOTES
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
    fastinit()
    awake()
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
    imgprep()
    poke8(VARS + 3, 1)                                       # cellular on, the alarm of the morning on
    poke8(VARS + 7, 1)
    poke8(VARS + 10, 0)                                      # show touches: off (Settings - Display turns it on)
    poke8(VARS + 13, 1)                                      # the sideways keyboard by tilt: on
    ALD = sys6(192, 0, 1024, 3, 34, -1, 0)
    alload()
    MSG = sys6(192, 0, 12 * 256 + 64, 3, 34, -1, 0)
    msgload()
    poke(AVC, 0x30B04C)
    poke(AVC + 4, 0x0A84FF)
    poke(AVC + 8, 0xFF9500)
    poke(AVC + 12, 0x8E8E93)
    SH = sys6(192, 0, 4096, 3, 33, -1, 0)                   # MAP_SHARED | MAP_ANONYMOUS: seen by the sound process too
    SNDP = SH + 256
    MIXP = SH + 1024
    poke(SH, -1)
    LBUF = abuf(3)                                           # where a sideways page is made
    OLDB = abuf(1)                                           # the page sliding out, and the one sliding in
    NEWB = abuf(2)
    XBG = abuf(4)                                            # the game menu's background, made once
    WPB = abuf(5)                                            # the wallpaper, made once
    CLEAN = abuf(6)                                          # the page as drawn, for the effects
    EVD = sys6(192, 0, 64 + 16 * 64, 3, 34, -1, 0)
    XDIR = sys6(192, 0, 1048576 + 4096, 3, 34, -1, 0)       # a card directory's clusters
    ENTS = sys6(192, 0, 400 * 128, 3, 34, -1, 0)            # its entries
    TELB = sys6(192, 0, 8192, 3, 33, -1, 0)                  # shared with the telephony process
    RADB = sys6(192, 0, 8192, 3, 33, -1, 0)                  # shared with the radios' process
    EARB = sys6(192, 0, 8192, 3, 33, -1, 0)                  # shared with Screacher's ear
    RDIR = sys6(192, 0, 8192, 3, 34, -1, 0)
    evload()
    poke(EASEB, 120)                                         # a slide's six frames: quick, past the end, settled
    poke(EASEB + 4, 196)
    poke(EASEB + 8, 240)
    poke(EASEB + 12, 266)
    poke(EASEB + 16, 261)
    poke(EASEB + 20, 256)
    poke8(XMBN, 6)
    poke8(XMBN + 1, 4)
    poke8(XMBN + 2, 4)
    poke8(XMBN + 3, 1)
    sinemake()
    themeinit()
    blocksinit()
    prefload()
    poke(RATES, 0)                                           # the sound's ladder: its own, then these
    poke(RATES + 4, 44100)
    poke(RATES + 8, 22050)
    poke(RATES + 12, 48000)
    poke(RATES + 16, 8000)
    poke(DARKT, 1000)                                        # dark after 30 s, 90 s, 5 min, never
    poke(DARKT + 4, 3000)
    poke(DARKT + 8, 10000)
    poke(DARKT + 12, 0)
    COMP = abuf(0)                                           # where a zoomed page is made
    NOTES = sys6(192, 0, NMAX * 1024 + 1024, 3, 34, -1, 0)
    notesload()
    loadcal()
    inputs()
    cardfind()
    telstart()
    radstart()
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
        if PAGE == P_DIAG and TICK % 20 == 0:
            hit = 1
        if PAGE == P_STOPW and SWRUN == 1 and TICK % 3 == 0:
            hit = 1
        if PAGE == P_XMB and IDLE < 3000:
            WPF = WPF + WVEL                                 # the waves: their own slow drift, and inertia
            WVEL = 6 + (WVEL - 6) * 15 // 16
            if (WPF >> 4) != WPH and msnow() - WLAST >= WGAP:
                WPH = WPF >> 4
                hit = 1
        if PAGE == P_SNAKE and SRUN == 1:
            IDLE = 0
            if TICK % snakespeed() == 0:
                snakestep()
                hit = 1
        if PAGE == P_BLOCKS and BRUN == 1:
            IDLE = 0
            BGT = BGT + 1
            if BGT >= bspeed():
                BGT = 0
                bdown()
                hit = 1
        if MON == 1:
            IDLE = 0
            if PAGE == P_METRO and MBEAT != MSHOWN:
                MSHOWN = MBEAT
                hit = 1
        if PAGE == P_RING and TICK % 40 == 0:
            vibrate(700)
        if alarms() == 1:
            hit = 1
        if orient() == 1:
            hit = 1
        if elastic() == 1:
            hit = 1
        if DOWN == 1 and LPF == 0 and SLID < 0 and DRAG == 0 and ROT == 0 and ZG == 0 and PAGE < 40 and MENU == 0 and TICK - DOWNT >= 20:
            if iabs(CX - DX) < 24 and iabs(CY - DY) < 24:
                LPF = 1
                if longpress(DX, DY) == 1:
                    hit = 1
        if TOASTT > 0:
            TOASTT = TOASTT - 1
            if TOASTT == 0:
                hit = 1
        if RIPT > 0:
            RIPT = RIPT - 1
            if hit == 0 and fxframe() == 0:
                hit = 1
        if ANT > 0:
            ANT = ANT - 1
            hit = 1
        if TICK % 30 == 0 and telpoll() == 1:
            hit = 1
        if TICK % 10 == 0:
            poke(RADB, peek8(VARS + 1))                      # Wi-Fi and Bluetooth as Settings has them
            poke(RADB + 4, peek8(VARS + 2))
            if (PAGE == 20 or PAGE == 21) and TICK % 30 == 0:
                hit = 1
        if (PAGE == P_SMSNEW or PAGE == P_DIAG) and TICK % 30 == 0:
            hit = 1
        if PAGE == P_TONES and (TUNE == 50 or EARPID > 0) and TICK % 3 == 0:
            hit = 1                                          # the lit tone follows the song, and the ear
        if eartick() == 1:
            hit = 1
        if teltick() == 1:
            hit = 1
        if PAGE == 0 and TICK % 3 == 0 and tilttick() == 1:
            hit = 1
        if DOWN == 0 and PAGE < 40 and (SCROLL < 0 or SCROLL > hmaxof()):
            hm = hmaxof()                                    # let go past an end: it springs back
            if SCROLL < 0:
                SCROLL = SCROLL * 2 // 3
            else:
                SCROLL = hm + (SCROLL - hm) * 2 // 3
            if SCROLL > -3 and SCROLL < 0:
                SCROLL = 0
            if SCROLL > hm and SCROLL < hm + 3:
                SCROLL = hm
            hit = 1
        shsync()
        if soundtick() == 1 and (PAGE == P_MUSIC or PAGE == 2) and TICK % 15 == 0:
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
