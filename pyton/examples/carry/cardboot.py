# cardboot.py - the constructor that looks for the system on the card (the owner, 4 Dec 2026: "as in the Matrix -
# everything is a constructor that looks for what it needs"). Built into the boot image as /construct, run by the
# loader at start: it finds the SD card (any card, read only - nothing is written to it), reads its exFAT, takes
# PHONE.ELF and MOBILE.RES from the card's top folder into RAM (/phone, /res.pack) and starts NinuxOS Mobile.
# No card with them: it looks in the phone's own memory (every mtdblock, mounted READ ONLY) for
# local/tmp/PHONE.ELF - where Android's adb puts files without a card reader (mobile2.py internal).
# Every step is written on the screen AND sent to the PC down the loader's cable pipe (fd 4, inherited; the PC
# reads it: python tools/mobile2.py listen), the kernel's log with it. The screen's update is made in a child
# process: on 4 Dec 2026 only the first picture came - if the update hangs, the work goes on and the PC is told.
# Every step is written on the screen. If it finds nothing it says why and leaves - the loader then waits on the
# cable (PIPE ... WAIT) as before.
#   python pyton/py2many.py pyton/examples/carry/cardboot.py --target armlinux --out build/cardboot
#   python tools/mobile2.py card      (the boot image: Sony's kernel + the loader + this)

VI = bytes(160)
FI = bytes(80)
NUM = bytes(16)
FONT = bytes(252)
AV = bytes(8)
EV = bytes(4)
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
W = 480
H = 854
SFD = -1
MB = 0
PIPE = -1
STUCK = 1
TB = bytes(160)
TB2 = bytes(200)
ST4 = bytes(8)
KLOG = 0
PRIMED = 0
MDPM = 0
LBUF = bytes(1700)
LN = 0
RES = bytes(16)
ROW = 0
KEYS = "NIUXOSCARY0123456789BDEFGHJKLMPQTVWZ"
HEXF = "111915131111110E04040404040E1111111111110E11110A040A11110E11111111110E0F10100E01011E0E11101010110E0E11111F1111111E11111E14121111110A040404040E11131519110E040C040404040E0E11010204081F0E11010601110E02060A121F02021F101E0101110E0E10101E11110E1F0102040808080E11110E11110E0E11110F01010E1E11111E11111E1E11111111111E1F10101E10101F1F10101E1010100E11101711110E1111111F1111110702020202120C111214181412111010101010101F111B15151111111E11111E1010100E11111115120D1F04040404040411111111110A0411111115151B111F01020408101F"
FBUF = bytes(1024)
CPATH = bytes(96)
CARDN = bytes(32)
CARDP = bytes(96)
CARDS = 0
CARDSZ = 0
CARDMAJ = 0
CARDMIN = 0
CARDFS = bytes(64)
CARDTY = bytes(16)
CARDNM = bytes(16)
CBUF2 = 0
LLRES = bytes(8)
CPST = 0
CPSZ = 0
CPTY = 0
CPN = 0
CBOOT = bytes(16)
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
FN = 0
FSCR = 0
SP = bytes(96)
MP = bytes(96)
DBUF = 0
CPB = 0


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

def shownum(n, x, y, s, c):
    if n < 0:
        n = 0 - n
    d = 100000
    on = 0
    while d > 0:
        k = (n // d) % 10
        if k != 0 or d == 1 or on == 1:
            letter(48 + k, x, y, s, c)
            x = x + 6 * s
            on = 1
        d = d // 10
    return 0

def opened():
    fd = sys(5, "/dev/fb0", 2, 0)
    if fd < 0:
        fd = sys(5, "/dev/graphics/fb0", 2, 0)
    return fd

def light():
    sys6(21, "sysfs", "/sys", "sysfs", 0, 0, 0)
    fd = sys(5, "/sys/class/leds/lcd-backlight/brightness", 1, 0)
    if fd >= 0:
        sys(4, fd, "255", 3)
        sys(6, fd, 0, 0)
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

def numat(p):
    v = 0
    while peek8(p) == 32:
        p = p + 1
    while peek8(p) >= 48 and peek8(p) <= 57:
        v = v * 10 + peek8(p) - 48
        p = p + 1
    return v

def pcopy(d, src):
    i = 0
    while peek8(src + i) != 0:
        poke8(d + i, peek8(src + i))
        i = i + 1
    poke8(d + i, 0)
    return 0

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

def nlen(p):
    n = 0
    while peek8(p + n) != 0:
        n = n + 1
    return n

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

def pcat(d, src):
    pcopy(d + nlen(d), src)
    return d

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
    mark(11)
    if CBUF2 == 0:
        CBUF2 = sys6(192, 0, 65536, 3, 34, -1, 0)
    mark(12)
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
    mark(13)
    cardline(CARDNM, "/device/name", 12)
    if readfile(cpath("/size")) > 0:
        CARDSZ = numat(FBUF)                                 # in sectors of 512 (a 128 GB card: 250 million)
    if readfile(cpath("/dev")) <= 0:
        return 0
    CARDMAJ = numat(FBUF)
    mark(14)
    i = 0
    while peek8(FBUF + i) != 58 and peek8(FBUF + i) != 0:
        i = i + 1
    CARDMIN = numat(FBUF + i + 1)
    sys(39, "/dev/block", 493, 0)
    pcopy(CARDP, "/dev/block/")
    pcopy(CARDP + 11, CARDN)
    sys(14, CARDP, 24960, CARDMAJ * 256 + CARDMIN)          # mknod, a block device (rw for root)
    mark(15)
    fd = sys(5, CARDP, 0, 0)                                 # O_RDONLY: nothing is ever written to the card here
    if fd < 0:
        CARDS = 3
        return 0
    mark(16)
    r = sys(3, fd, CBUF2, 4096)
    mark(17)
    if r < 512:
        CARDS = 4
        sys(6, fd, 0, 0)
        return 0
    CARDS = 5
    mark(18)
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

def tell(t):
    # a line to the PC down the pipe
    if PIPE < 0:
        return 0
    pcopy(TB2, t)
    k = nlen(TB2)
    poke8(TB2 + k, 10)
    sys(4, PIPE, TB2, k + 1)
    return 0


def tellnum(t, n):
    pcopy(TB, t)
    k = nlen(TB)
    poke8(TB + k, 32)
    k = k + 1
    if n < 0:
        poke8(TB + k, 45)
        k = k + 1
        n = 0 - n
    d = 1000000000
    on = 0
    while d > 0:
        q = (n // d) % 10
        if q != 0 or d == 1 or on == 1:
            poke8(TB + k, 48 + q)
            k = k + 1
            on = 1
        d = d // 10
    poke8(TB + k, 0)
    tell(TB)
    return 0


def klog():
    # the kernel's log (syslog READ_ALL) down the pipe
    global KLOG
    if KLOG == 0:
        KLOG = sys6(192, 0, 262144, 3, 34, -1, 0)
    n = sys(103, 3, KLOG, 262144)
    tellnum("KLOG BYTES", n)
    if n > 0:
        sys(4, PIPE, KLOG, n)
    tell("KLOG END")
    return 0


def lowc(c):
    if c >= 65 and c <= 90:
        return c + 32
    return c


def hasw(p, n, w):
    # the line at p (n long) holds the word w (small letters), any case
    i = 0
    while i < n:
        j = 0
        while peek8(w + j) != 0 and i + j < n and lowc(peek8(p + i + j)) == peek8(w + j):
            j = j + 1
        if peek8(w + j) == 0:
            return 1
        i = i + 1
    return 0


def keep(p, n):
    # a kernel line kept (the last 40), in capitals, at most 40 letters, the <6>[ 1.23] head left out
    global LN
    a = 0
    while a < n and peek8(p + a) != 93:
        a = a + 1
    if a < n:
        p = p + a + 1
        n = n - a - 1
    d = LBUF + (LN % 40) * 41
    k = 0
    while k < n and k < 40:
        c = peek8(p + k)
        if c >= 97 and c <= 122:
            c = c - 32
        poke8(d + k, c)
        k = k + 1
    poke8(d + k, 0)
    LN = LN + 1
    return 0


def bignum(n):
    # the test's number, low on the screen, on both halves of the screen's memory
    global FB
    box(0, 640, W, 120, colour(60, 20, 90))
    shownum(n, 40, 660, 12, colour(255, 255, 255))
    if peek(VI + 12) >= 2 * H and peek(FI + 20) >= 2 * H * LINE:
        FB = MB + H * LINE
        box(0, 640, W, 120, colour(60, 20, 90))
        shownum(n, 40, 660, 12, colour(255, 255, 255))
        FB = MB
    return 0


def updtest():
    # does a SECOND picture reach the panel? 100-104 by the pan, 200-204 by FORCE, 300-304 by the flipped half,
    # 400-404 the pan killed after 0.3 s, 500-504 the panel off and on;
    # the owner says the last number he sees (4 Dec 2026)
    global STUCK
    m = 0
    while m < 5:
        STUCK = 0
        i = 0
        while i < 5:
            bignum((m + 1) * 100 + i)
            if m == 2:
                if peek(VI + 20) == 0 and peek(VI + 12) >= 2 * H:
                    poke(VI + 20, H)
                else:
                    poke(VI + 20, 0)
            show(m)
            pause(1)
            i = i + 1
        m = m + 1
    poke(VI + 20, 0)
    return 0


def screenlog():
    # only the first picture after the start reaches the panel (4 Dec 2026), so everything goes into one:
    # what was found, then the kernel's lines about the screen
    global KLOG, LN
    if KLOG == 0:
        KLOG = sys6(192, 0, 262144, 3, 34, -1, 0)
    n = sys(103, 3, KLOG, 262144)
    LN = 0
    o = 0
    while o < n:
        e = o
        while e < n and peek8(KLOG + e) != 10:
            e = e + 1
        q = KLOG + o
        m = e - o
        if hasw(q, m, "mdp") == 1 or hasw(q, m, "mddi") == 1 or hasw(q, m, "fb") == 1 or hasw(q, m, "lcd") == 1 or hasw(q, m, "panel") == 1 or hasw(q, m, "timeout") == 1 or hasw(q, m, "fail") == 1 or hasw(q, m, "error") == 1 or hasw(q, m, "novatek") == 1 or hasw(q, m, "display") == 1:
            keep(q, m)
        o = e + 1
    box(0, 0, W, H, colour(8, 12, 20))
    word("NINUXOS CARD", 6, 8, 3, colour(255, 255, 255))
    word("CARD", 6, 40, 2, colour(220, 230, 240))
    shownum(CARDS, 66, 40, 2, colour(120, 220, 120))
    word("FILES", 120, 40, 2, colour(220, 230, 240))
    shownum(FN, 192, 40, 2, colour(120, 220, 120))
    word("PHONE", 260, 40, 2, colour(220, 230, 240))
    shownum(peek(RES), 332, 40, 2, colour(120, 220, 120))
    word("LOG", 6, 64, 2, colour(220, 230, 240))
    shownum(n, 54, 64, 2, colour(120, 220, 120))
    word("LINES", 160, 64, 2, colour(220, 230, 240))
    shownum(LN, 232, 64, 2, colour(120, 220, 120))
    first = 0
    if LN > 40:
        first = LN - 40
    r = 0
    while first + r < LN:
        word(LBUF + ((first + r) % 40) * 41, 6, 92 + r * 18, 2, colour(230, 220, 120))
        r = r + 1
    return 0


def show(k):
    # the screen told to show what was drawn - in a child; the parent waits at most 1.5 s for it
    # (STUCK starts at 1 for now: the phone's whole USB went away after the first update - 4 Dec 2026 - so this
    # build never asks the screen and only talks to the PC)
    global STUCK
    if STUCK == 1:
        return 0
    pid = sys(2, 0, 0, 0)
    if pid == 0:
        if k == 9:
            sys(54, SFD, 17926, VI)
            sys(1, 0, 0, 0)
        if k == 0 or k == 2 or k == 3:
            sys(54, SFD, 17926, VI)
        elif k == 4:
            sys(54, SFD, 17937, 4)                           # the panel off and on again: it sends the picture
            sys(54, SFD, 17937, 0)
        else:
            poke(VI + 84, 128)
            sys(54, SFD, 17921, VI)
            poke(VI + 84, 0)
        sys(1, 0, 0, 0)
    if k == 9:
        pause(1)                                             # left waiting: the kernel keeps the chip powered
        return 0
    w = 0
    lim = 30
    if k == 3 or k == 4:
        lim = 6
    while w < lim:
        if sys6(114, pid, ST4, 1, 0, 0, 0) == pid:
            return 0
        poke(TS, 0)
        poke(TS + 4, 50000000)
        sys(162, TS, 0, 0)
        w = w + 1
    sys(37, pid, 9, 0)                                       # the update hangs (the picture-sent signal never
    sys6(114, pid, ST4, 1, 0, 0, 0)                          # comes, 4 Dec 2026): killed, so the next one can go
    if k != 3 and k != 4:
        STUCK = 1
    tellnum("SCREEN UPDATE STUCK, KIND", k)
    return 0


def refresh():
    show(0)
    show(1)
    return 0


def colours():
    # the screen test (4 Dec 2026: only the first picture seemed to come): red by the pan, green by FORCE,
    # blue on the second half (yoffset flipped) - the owner says which colours he saw
    global FB
    pause(1)
    box(0, 0, W, H, colour(220, 0, 0))
    word("RED", 18, 300, 6, colour(255, 255, 255))
    show(0)
    pause(2)
    box(0, 0, W, H, colour(0, 200, 0))
    word("GREEN", 18, 300, 6, colour(255, 255, 255))
    show(1)
    pause(2)
    if peek(VI + 12) >= 2 * H and peek(FI + 20) >= 2 * H * LINE:
        FB = MB + H * LINE
        box(0, 0, W, H, colour(0, 0, 220))
        word("BLUE", 18, 300, 6, colour(255, 255, 255))
        poke(VI + 20, H)
        show(0)
        pause(2)
        FB = MB
        poke(VI + 20, 0)
    box(0, 0, W, H, colour(8, 12, 20))
    word("NINUXOS CARD", 18, 30, 3, colour(255, 255, 255))
    refresh()
    return 0


def mark(n):
    # where the constructor is now: a number under the title, drawn over the one before (a hang shows its place)
    tellnum("STEP", n)
    if SFD < 0:
        return 0
    box(18, 70, 200, 40, colour(8, 12, 20))
    shownum(n, 18, 70, 5, colour(255, 200, 60))
    refresh()
    return 0


def say(t, n, shown):
    # one line of what is happening, under the ones before
    global ROW
    tellnum(t, n)
    word(t, 18, 130 + ROW * 34, 3, colour(220, 230, 240))
    if shown == 1:
        shownum(n, 18 + (nlen(t) + 1) * 18, 130 + ROW * 34, 3, colour(120, 220, 120))
    ROW = ROW + 1
    refresh()
    return 0


def pause(s):
    poke(TS, s)
    poke(TS + 4, 0)
    sys(162, TS, 0, 0)
    return 0


def same(a, w):
    # the entry's name at a is the word w (w in capitals; the card's name of any case)
    i = 0
    while peek8(w + i) != 0:
        c = peek8(a + i)
        if c >= 97 and c <= 122:
            c = c - 32
        if c != peek8(w + i):
            return 0
        i = i + 1
    if peek8(a + i) != 0:
        return 0
    return 1


def take(w, path, mode):
    # the file named w in the card's top folder -> path in RAM; its length, or -1
    k = 0
    while k < FN:
        r = ENTS + k * 128
        if same(r + 20, w) == 1 and (peek(r) & 16) == 0:
            c = peek(r + 4)
            ln = peek(r + 8)
            nofat = peek(r + 16)
            buf = sys6(192, 0, ln + XCLB, 3, 34, -1, 0)
            got = 0
            while got < ln and c >= 2 and c <= XCNT + 1:
                xclus(c, buf + got, XCLB)
                got = got + XCLB
                if nofat == 1:
                    c = c + 1
                else:
                    c = xnext(c)
            if got < ln:
                return -1
            fd = sys(5, path, 577, mode)
            if fd < 0:
                return -1
            sys(4, fd, buf, ln)
            sys(6, fd, 0, 0)
            return ln
        k = k + 1
    return -1


def copyf(src, dst, mode):
    # a file of the mounted memory -> RAM; its length, or -1
    fd = sys(5, src, 0, 0)
    if fd < 0:
        return -1
    out = sys(5, dst, 577, mode)
    if out < 0:
        sys(6, fd, 0, 0)
        return -1
    tot = 0
    n = sys(3, fd, CPB, 65536)
    while n > 0:
        sys(4, out, CPB, n)
        tot = tot + n
        n = sys(3, fd, CPB, 65536)
    sys(6, fd, 0, 0)
    sys(6, out, 0, 0)
    return tot


def inner():
    # the phone's own memory: each mtdblock mounted read only (yaffs2), local/tmp/PHONE.ELF looked for
    global DBUF, CPB
    if DBUF == 0:
        DBUF = sys6(192, 0, 8192, 3, 34, -1, 0)
        CPB = sys6(192, 0, 65536, 3, 34, -1, 0)
    sys(39, "/m", 493, 0)
    sys(39, "/dev/block", 493, 0)
    fd = sys(5, "/sys/block", 16384, 0)
    if fd < 0:
        return -1
    n = sys(217, fd, DBUF, 8192)
    sys(6, fd, 0, 0)
    o = 0
    while o < n:
        rl = peek8(DBUF + o + 16) | (peek8(DBUF + o + 17) << 8)
        nm = DBUF + o + 19
        if peek8(nm) == 109 and peek8(nm + 1) == 116 and peek8(nm + 2) == 100 and peek8(nm + 3) == 98:   # mtdb...
            pcopy(SP, "/sys/block/")
            pcat(SP, nm)
            pcat(SP, "/dev")
            if readfile(SP) > 0:
                mj = numat(FBUF)
                i = 0
                while peek8(FBUF + i) != 58 and peek8(FBUF + i) != 0:
                    i = i + 1
                mn = numat(FBUF + i + 1)
                pcopy(MP, "/dev/block/")
                pcat(MP, nm)
                sys(14, MP, 24960, mj * 256 + mn)
                if sys6(21, MP, "/m", "yaffs2", 1, 0, 0) == 0:          # MS_RDONLY: nothing written
                    p = copyf("/m/local/tmp/PHONE.ELF", "/phone", 493)
                    if p > 0:
                        say("MEMORY", mn, 1)
                        say("MOBILE.RES", copyf("/m/local/tmp/MOBILE.RES", "/res.pack", 420), 1)
                        sys(52, "/m", 0, 0)
                        return p
                    sys(52, "/m", 0, 0)
        if rl <= 0:
            o = n
        o = o + rl
    return -1


def mdpopen():
    # the display chip's registers (MDP, 0xA3F00000 in the kernel's log) through /dev/mem: the kernel's update
    # hangs waiting for a "sent" signal that never comes (4 Dec 2026), so the picture is started here by hand
    global MDPM
    sys(14, "/dev/mem", 8576, 257)
    fd = sys(5, "/dev/mem", 1052674, 0)                     # O_RDWR | O_SYNC
    if fd < 0:
        MDPM = fd
        return fd
    MDPM = sys6(192, 0, 65536, 3, 1, fd, 671488)           # mmap2: page 0xA3F00
    if MDPM > -4096 and MDPM < 0:
        return MDPM
    return 1


def kick(off):
    # one picture started by hand: 4 overlay 0, 12 DMA P, 16 DMA S (the MDP4 start registers)
    if MDPM <= 0 and MDPM > -4096:
        return 0
    poke(MDPM + off, 0)
    return 1


def regs(y):
    # the chip's interrupt registers on the screen: enable (0x50), status (0x54), low and high halves
    word("EN", 18, y, 3, colour(200, 200, 200))
    shownum(peek(MDPM + 80) & 65535, 70, y, 3, colour(120, 220, 120))
    shownum((peek(MDPM + 80) >> 16) & 65535, 220, y, 3, colour(120, 220, 120))
    word("ST", 18, y + 30, 3, colour(200, 200, 200))
    shownum(peek(MDPM + 84) & 65535, 70, y + 30, 3, colour(120, 220, 120))
    shownum((peek(MDPM + 84) >> 16) & 65535, 220, y + 30, 3, colour(120, 220, 120))
    return 0


def kicktest():
    # 100-104 overlay 0 started by hand, 200-204 DMA P, 300-304 DMA S - the owner says if the number moved
    m = 0
    while m < 3:
        i = 0
        while i < 5:
            bignum((m + 1) * 100 + i)
            box(0, 460, W, 70, colour(8, 12, 20))
            regs(470)
            if m == 0:
                kick(4)
            if m == 1:
                kick(12)
            if m == 2:
                kick(16)
            pause(1)
            i = i + 1
        m = m + 1
    return 0


def prime(go):
    # the screen made ready the way it was when NinuxOS Mobile ran (4 Dec 2026, poured in from the PC): the first
    # picture of the start in a child left waiting (that update never returns - it keeps the chip powered), the
    # chip started by hand a few times; only then NinuxOS Mobile. Started without this (the image, 5 Dec) it stopped
    # at its first picture, the white line.
    global STUCK, PRIMED
    PRIMED = 1
    box(0, 0, W, H, colour(8, 12, 20))
    word("NINUXOS", 18, 200, 6, colour(255, 255, 255))
    if go == 1:
        word("STARTING", 18, 300, 3, colour(120, 220, 120))
    else:
        word("WAITING FOR THE PC", 18, 300, 3, colour(230, 220, 120))
        word("MOBILE2 STREAM", 18, 350, 3, colour(120, 220, 120))
    r = mdpopen()
    word("MEM", 18, 420, 3, colour(200, 200, 200))
    if r > 0:
        word("OK", 100, 420, 3, colour(120, 220, 120))
    else:
        shownum(r, 100, 420, 3, colour(255, 120, 120))
    bignum(1)
    if r > 0:
        regs(470)
    STUCK = 0
    show(9)
    if r > 0:
        box(0, 460, W, 70, colour(8, 12, 20))
        regs(470)
    kicktest()
    return 0


def fromp():
    # NinuxOS Mobile poured in from the PC down the loader's pipe (fd 4, inherited): python tools/mobile2.py stream.
    # One stream: [phone length][look length][PHONE.ELF][MOBILE.RES], little-endian; read in whole 512-byte packets
    # (this phone's f_adb drains only those - the loader's way). Returns PHONE.ELF's length, or -1.
    b = sys6(192, 0, 8388608, 3, 34, -1, 0)
    got = 0
    while got < 8:
        n = sys(3, 4, b + got, 512)
        if n <= 0:
            return -1
        got = got + n
    lp = peek(b)
    lr = peek(b + 4)
    if lp <= 0 or lp > 4000000 or lr < 0 or lr > 4000000:
        return -1
    while got < 8 + lp + lr:
        n = sys(3, 4, b + got, 512)
        if n <= 0:
            return -1
        got = got + n
    if lr > 0:
        fd = sys(5, "/res.pack", 577, 420)
        sys(4, fd, b + 8 + lp, lr)
        sys(6, fd, 0, 0)
    fd = sys(5, "/phone", 577, 493)
    if fd < 0:
        return -1
    sys(4, fd, b + 8, lp)
    sys(6, fd, 0, 0)
    return lp


def main():
    global FB, LINE, BYTES, ROFF, RLEN, GOFF, GLEN, BOFF, BLEN, W, H, SFD, XDIR, ENTS, MB, STUCK
    sys(39, "/sys", 493, 0)
    sys6(21, "sysfs", "/sys", "sysfs", 0, 0, 0)
    sys(39, "/dev", 493, 0)
    fontload()
    light()
    SFD = opened()
    if SFD < 0:
        return 0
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
    m = sys6(192, 0, peek(FI + 20), 3, 1, SFD, 0)
    MB = m
    poke(VI + 20, 0)
    FB = m
    box(0, 0, W, H, colour(8, 12, 20))
    word("NINUXOS CARD", 18, 30, 3, colour(255, 255, 255))
    tell("CARDBOOT START")
    tellnum("SCREEN W", W)
    tellnum("SCREEN H", H)
    tellnum("VIRTUAL H", peek(VI + 12))
    tellnum("FB BYTES", peek(FI + 20))
    show(0)
    colours()
    mark(1)
    XDIR = sys6(192, 0, 1048576 + 65536, 3, 34, -1, 0)
    ENTS = sys6(192, 0, 400 * 128, 3, 34, -1, 0)
    mark(2)
    ok = 0
    t = 0
    while t < 10 and CARDS != 6:
        cardfind()
        mark(20 + t)
        if CARDS != 6:
            pause(1)
        t = t + 1
    say("CARD", CARDS, 1)
    if CARDS == 6:
        mark(40)
        if xinit() == 1:
            say("EXFAT", 0, 0)
            xreaddir(XROOT, 0, 0)
            say("FILES", FN, 1)
            n = take("MOBILE.RES", "/res.pack", 420)
            p = take("PHONE.ELF", "/phone", 493)
            poke(RES, p)
            say("PHONE.ELF", p, 1)
            if p > 0:
                ok = 1
        else:
            say("NOT EXFAT", XWHY, 1)
    if ok == 0:
        say("PHONE MEMORY", 0, 0)
        mark(50)
        q = inner()
        poke(RES, q)
        if q > 0:
            ok = 1
    if ok == 0:
        r = sys(5, "/phone", 0, 0)                            # NinuxOS Mobile carried in the image itself
        if r >= 0:
            sys(6, r, 0, 0)
            ok = 1
            poke(RES, 2)
    if ok == 0:
        prime(0)
        q = fromp()
        poke(RES, q)
        if q > 0:
            ok = 1
    if ok == 0:
        screenlog()
        STUCK = 0
        show(0)
        pause(3600)
        return 0
    if PRIMED == 0:
        prime(1)
    sys(6, SFD, 0, 0)
    poke(AV, "/phone")
    poke(AV + 4, 0)
    poke(EV, 0)
    sys(11, "/phone", AV, EV)
    say("NO START", 0, 0)
    pause(5)
    return 0
