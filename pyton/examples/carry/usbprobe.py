# sdprobe.py - does the Xperia PLAY's kernel see the microSD, and can we mount its FAT? A tiny carry program
# (T125, the loader work): it opens the screen, tries to mount /dev/block/mmcblk0p1 and mmcblk1p1 as vfat, and
# shows the results. 0 means it mounted; else the errno (2 no node, 19 no device, 22 bad file system).
#   python pyton/py2many.py pyton/examples/carry/sdprobe.py --target armlinux --out build/carry

VI = bytes(160)
FI = bytes(80)
NUM = bytes(16)
FONT = bytes(252)
BUF = bytes(512)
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

KEYS = "NIUXOSCARY0123456789BDEFGHJKLMPQTVWZ"
HEXF = "111915131111110E04040404040E1111111111110E11110A040A11110E11111111110E0F10100E01011E0E11101010110E0E11111F1111111E11111E14121111110A040404040E11131519110E040C040404040E0E11010204081F0E11010601110E02060A121F02021F101E0101110E0E10101E11110E1F0102040808080E11110E11110E0E11110F01010E1E11111E11111E1E11111111111E1F10101E10101F1F10101E1010100E11101711110E1111111F1111110702020202120C111214181412111010101010101F111B15151111111E11111E1010100E11111115120D1F04040404040411111111110A0411111115151B111F01020408101F"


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
    d = 10000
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


def wsys(path, val, n):
    # write a short string to a sysfs file; return the bytes written (>= 0) or the error (< 0)
    fd = sys(5, path, 1, 0)                          # O_WRONLY
    if fd < 0:
        return fd
    r = sys(4, fd, val, n)
    sys(6, fd, 0, 0)
    return r


def readminor():
    # the android_adb misc device's minor, from /sys/class/misc/android_adb/dev which holds "10:NN"
    fd = sys(5, "/sys/class/misc/android_adb/dev", 0, 0)
    if fd < 0:
        return 0 - 1
    n = sys(3, fd, BUF, 32)
    sys(6, fd, 0, 0)
    i = 0
    while i < n:
        if peek8(BUF + i) == 58:                     # ':'
            i = i + 1
            v = 0
            while i < n:
                c = peek8(BUF + i)
                if c < 48:
                    return v
                if c > 57:
                    return v
                v = v * 10 + c - 48
                i = i + 1
            return v
        i = i + 1
    return 0 - 2


def main():
    global FB, LINE, BYTES, ROFF, RLEN, GOFF, GLEN, BOFF, BLEN
    fontload()
    light()
    fd = opened()
    if fd < 0:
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
    m = sys6(192, 0, size, 3, 1, fd, 0)
    FB = m + peek(VI + 16) * BYTES
    box(0, 0, w, h, colour(16, 24, 40))
    # turn the adb function on (a raw pipe), the mass storage off; wait for the host to enumerate; make the
    # /dev/android_adb node, open it, ANNOUNCE to the PC (so the test can be driven from the PC), then read.
    wsys("/sys/class/usb_composite/adb/enable", "1", 1)
    wsys("/sys/class/usb_composite/usb_mass_storage/enable", "0", 1)
    poke(TS, 1)
    poke(TS + 4, 0)
    sys(162, TS, 0, 0)                                      # sleep ~1 s for the host to enumerate the new gadget
    mino = readminor()
    sys(14, "/dev/android_adb", 8576, 2560 + mino)          # mknod char 10, minor (0o020600 = 8576; dev = 10<<8 | m)
    devfd = sys(5, "/dev/android_adb", 0, 0)                # open, blocking
    if devfd >= 0:
        sys(4, devfd, "NINUXOK\n", 8)                      # hand to the PC: the pipe is up on our side
    e = w // 40
    word("USB PIPE", (w - 48 * e) // 2, h // 10, e, colour(255, 255, 255))
    word("DEV", 18, h // 4, e, colour(200, 200, 200))
    shownum(devfd, 18 + 30 * e, h // 4, e, colour(210, 230, 150))
    total = 0
    while 1:
        box(18, h // 2, w - 36, 12 * e, colour(16, 24, 40))
        word("RX", 18, h // 2, e, colour(200, 200, 200))
        shownum(total, 18 + 30 * e, h // 2, e, colour(120, 220, 120))
        sys(54, fd, 17926, VI)
        n = sys(3, devfd, BUF, 512)                          # blocks until the PC sends bytes
        if n > 0:
            total = total + n
            sys(4, devfd, "GOT\n", 4)                       # echo receipt back to the PC
    return 0
