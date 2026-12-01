# loader.py - the constructor (T136/T125, docs/VDNA.md). The one stable thing on the phone: flashed/booted once, it
# brings up a raw USB pipe (the android_usb `adb` function -> /dev/android_adb), then forever: reads a construct (a
# length then that many bytes of an armlinux ELF) over the cable, writes it to /construct, and runs it with
# fork+execve. When the construct exits (its reload key), the constructor reads the next one - no more fastboot.
#   python pyton/py2many.py pyton/examples/carry/loader.py --target armlinux --out build/carry
# The PC feeds it with tools/pipe_send.py (a 4-byte little-endian length, then the ELF).

VI = bytes(160)
FI = bytes(80)
NUM = bytes(16)
FONT = bytes(252)
LEN = bytes(4)
AV = bytes(8)
EV = bytes(4)
STATUS = bytes(8)
TS = bytes(8)
KEV = bytes(16)
KFD = bytes(40)
KPATH = bytes(24)
CBUF = bytes(524288)                                         # a construct up to 512 KB (bss: the file stays small)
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


def wsys(path, val, n):
    fd = sys(5, path, 1, 0)
    if fd < 0:
        return fd
    r = sys(4, fd, val, n)
    sys(6, fd, 0, 0)
    return r


def readminor():
    fd = sys(5, "/sys/class/misc/android_adb/dev", 0, 0)
    if fd < 0:
        return 0 - 1
    m = sys(3, fd, NUM, 16)                                     # the file holds "10:NN"
    sys(6, fd, 0, 0)
    i = 0
    while i < m:
        if peek8(NUM + i) == 58:                               # ':'
            i = i + 1
            v = 0
            while i < m:
                c = peek8(NUM + i)
                if c < 48:
                    return v
                if c > 57:
                    return v
                v = v * 10 + c - 48
                i = i + 1
            return v
        i = i + 1
    return 0 - 2


def receive(dv):
    # read one construct from the pipe: 4 bytes of length (little-endian), then that many bytes; it lands at CBUF + 4.
    # Always read whole 512-byte packets - this phone's USB (msm72k + f_adb) drains only full-packet reads (usbprobe
    # proved it), and f_adb refuses a read over 4096. Returns the construct's length, or < 0 on an error.
    got = 0
    while got < 4:
        n = sys(3, dv, CBUF + got, 512)
        if n <= 0:
            return 0 - 1
        got = got + n
    ln = peek8(CBUF) | (peek8(CBUF + 1) << 8) | (peek8(CBUF + 2) << 16) | (peek8(CBUF + 3) << 24)
    if ln <= 0:
        return 0 - 2
    if ln > 524000:
        return 0 - 3
    while got < 4 + ln:
        n = sys(3, dv, CBUF + got, 512)
        if n <= 0:
            return 0 - 1
        got = got + n
    return ln


def pipe_open():
    # bring up the adb raw pipe and open /dev/android_adb; return its fd (or < 0). This is the exact sequence that
    # worked in usbprobe (one 1 s wait, then the node and open), plus an unlink so a stale node never sticks.
    wsys("/sys/class/usb_composite/adb/enable", "1", 1)
    wsys("/sys/class/usb_composite/usb_mass_storage/enable", "0", 1)
    poke(TS, 1)
    poke(TS + 4, 0)
    sys(162, TS, 0, 0)                                          # 1 s for the host to enumerate the new gadget
    mino = readminor()
    sys(10, "/dev/android_adb", 0, 0)                          # unlink any stale node (harmless if none)
    sys(14, "/dev/android_adb", 8576, 2560 + mino)            # mknod char 10, minor
    return sys(5, "/dev/android_adb", 0, 0)


def choose(w, h, sfd):
    # the dual boot: if Android's own init is in the image (/init.android), give the user 3 seconds - Back starts
    # Android, anything else (or nothing) starts NinuxOS. Returns 1 for Android.
    a = sys(5, "/init.android", 0, 0)
    if a < 0:
        return 0
    sys(6, a, 0, 0)
    tmpl = "/dev/input/event0"
    nfd = 0
    n = 0
    while n < 10:
        i = 0
        while peek8(tmpl + i) != 0:
            poke8(KPATH + i, peek8(tmpl + i))
            i = i + 1
        poke8(KPATH + i, 0)
        poke8(KPATH + i - 1, 48 + n)
        fd = sys(5, KPATH, 2048, 0)
        if fd >= 0:
            poke(KFD + nfd * 4, fd)
            nfd = nfd + 1
        n = n + 1
    pick = 0
    left = 60                                                   # 60 x 50 ms = 3 s
    while left > 0:
        if left % 20 == 0:
            box(0, 0, w, h, colour(16, 24, 40))
            word("NINUXOS", (w - 42 * 6) // 2, h // 3, 6, colour(255, 255, 255))
            word("BACK FOR ANDROID", (w - 96 * 3) // 2, h // 2, 3, colour(230, 220, 120))
            letter(48 + left // 20, (w - 30) // 2, h // 2 + 60, 6, colour(120, 220, 120))
            sys(54, sfd, 17926, VI)
        j = 0
        while j < nfd:
            fd = peek(KFD + j * 4)
            while sys(3, fd, KEV, 16) == 16:
                if peek8(KEV + 8) == 1:
                    if (peek8(KEV + 10) | (peek8(KEV + 11) << 8)) == 158:
                        pick = 1
            j = j + 1
        if pick == 1:
            left = 0
        else:
            poke(TS, 0)
            poke(TS + 4, 50000000)
            sys(162, TS, 0, 0)
            left = left - 1
    j = 0
    while j < nfd:
        sys(6, peek(KFD + j * 4), 0, 0)
        j = j + 1
    return pick


def runc():
    # run /construct in a child (fork + execve) and wait until it exits
    pid = sys(2, 0, 0, 0)                                       # fork
    if pid == 0:
        p = "/construct"
        poke(AV, p)
        poke(AV + 4, 0)
        poke(EV, 0)
        sys(11, p, AV, EV)                                     # execve - replaces this child with the construct
        sys(1, 0, 0, 0)                                        # if execve failed, the child exits
    sys6(114, pid, STATUS, 0, 0, 0, 0)                         # wait4 - back here when the construct exits
    return 0


def status(w, h, dv, n, state):
    # small enough to fit the 480-wide screen: label at the left, its number right after it
    box(0, 0, w, h, colour(16, 24, 40))
    e = w // 80
    word("CONSTRUCTOR", (w - 66 * e) // 2, h // 8, e, colour(255, 255, 255))
    word("PIPE", 18, h // 3, e, colour(200, 200, 200))
    shownum(dv, 18 + 30 * e, h // 3, e, colour(210, 230, 150))
    word("LOADED", 18, h // 3 + 10 * e, e, colour(200, 200, 200))
    shownum(n, 18 + 42 * e, h // 3 + 10 * e, e, colour(120, 220, 120))
    word(state, 18, h // 3 + 20 * e, e, colour(230, 220, 120))
    return 0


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
    if choose(w, h, fd) == 1:
        sys(6, fd, 0, 0)                                       # Android: hand the whole phone over to its own init
        poke(AV, "/init")
        poke(AV + 4, 0)
        poke(EV, 0)
        sys(11, "/init.android", AV, EV)                       # execve - we stay PID 1, Android's init takes it
    dv = pipe_open()
    loaded = 0
    c0 = sys(5, "/construct", 0, 0)                            # a first program built into the image (the shell)?
    if c0 >= 0:
        sys(6, c0, 0, 0)
        runc()
    while 1:
        status(w, h, dv, loaded, "WAIT")
        sys(54, fd, 17926, VI)
        ln = receive(dv)
        if ln <= 0:
            status(w, h, dv, loaded, "ERR")                     # a broken or short construct - wait and listen again
            sys(54, fd, 17926, VI)
            poke(TS, 0)
            poke(TS + 4, 500000000)
            sys(162, TS, 0, 0)
        else:
            cf = sys(5, "/construct", 577, 493)                 # O_WRONLY|O_CREAT|O_TRUNC, mode 0755
            sys(4, cf, CBUF + 4, ln)
            sys(6, cf, 0, 0)
            loaded = loaded + 1
            status(w, h, dv, loaded, "RUN")
            sys(54, fd, 17926, VI)
            runc()
    return 0
