# construct_test.py - a tiny construct for the constructor (loader.py): it fills the screen green, waits 2 seconds,
# and exits - so the constructor regains control and can load the next one over the cable. Proof of feed+run+reload.
#   python pyton/py2many.py pyton/examples/carry/construct_test.py --target armlinux --out build/carry
#   then send build/carry/armlinux/ninux_arm with tools/pipe_send.py

VI = bytes(160)
FI = bytes(80)
TS = bytes(8)


def main():
    fd = sys(5, "/dev/fb0", 2, 0)
    if fd < 0:
        fd = sys(5, "/dev/graphics/fb0", 2, 0)
    sys(54, fd, 17937, 0)
    sys(54, fd, 17920, VI)
    sys(54, fd, 17922, FI)
    h = peek(VI + 4)
    bytep = peek(VI + 24) // 8
    line = peek(FI + 44)
    size = peek(FI + 20)
    m = sys6(192, 0, size, 3, 1, fd, 0)
    a = m + peek(VI + 16) * bytep
    tot = line * h
    i = 0
    while i < tot:
        poke8(a + i, 0)
        poke8(a + i + 1, 200)
        poke8(a + i + 2, 0)
        i = i + 4
    sys(54, fd, 17926, VI)
    poke(TS, 2)
    poke(TS + 4, 0)
    sys(162, TS, 0, 0)
    return 0
