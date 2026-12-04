# basedisk_example.py - pyton/basedisk.ptn over a disk played by a dict: tables kept, grown, moved, dropped -
# and the power cut at every single write, with a look at what is found afterwards.
# Runs the same under real Python (see pyton/test.py).
from basedisk import bd_open, bd_names, bd_load, bd_save, bd_drop, bd_used, bd_size

DISK = {}       # what stands on the disk: the sector a text begins at -> the text
LEFT = [1000000]        # how many writes the disk still takes before the power is cut
SIZE = [4096]


def d_size():
    return SIZE[0]


def d_read(at, sectors):
    if at in DISK:
        return DISK[at]
    return ""


def d_write(at, text):
    if LEFT[0] <= 0:
        return 0
    LEFT[0] = LEFT[0] - 1
    DISK[at] = text
    return (len(text) + 512) // 512


def long(n, mark):
    s = ""
    i = 0
    while i < n:
        s = s + mark + str(i) + ";"
        i = i + 1
    return s


IO = [d_size, d_read, d_write]
SIZE[0] = 10
print("a disk too small:", bd_open(IO))
SIZE[0] = 4096
d = bd_open(IO)
print("an empty region:", bd_names(d), bd_used(d), bd_size(d))
print("kept:", bd_save(d, "people", "table 1\tid\tname\n"), bd_save(d, "towns", long(300, "t")))
print("names:", sorted(bd_names(d)), " where:", d["tables"]["people"], d["tables"]["towns"])
print("read back:", bd_load(d, "people") == "table 1\tid\tname\n", bd_load(d, "towns") == long(300, "t"), bd_load(d, "nothing"))
print("a new version goes to another place:", bd_save(d, "people", long(50, "p")), d["tables"]["people"])
print("grown past its piece:", bd_save(d, "people", long(2000, "p")), d["tables"]["people"])
print("the old place is free again:", bd_save(d, "small", "x"), d["tables"]["small"])
d2 = bd_open(IO)
print("found again after a start:", sorted(bd_names(d2)), bd_load(d2, "people") == long(2000, "p"), d2["serial"] == d["serial"])
print("dropped:", bd_drop(d2, "towns"), bd_drop(d2, "towns"), sorted(bd_names(d2)))
SIZE[0] = 80
small = bd_open(IO)
print("no room:", bd_save(small, "huge", long(9000, "h")), sorted(bd_names(small)))
SIZE[0] = 4096

# the power cut after 0, 1, 2 ... writes of one save: what a new start finds must be the old text or the new, whole
old = long(400, "o")
new = long(700, "n")
found_old = 0
found_new = 0
bad = 0
cut = 0
while cut < 4:
    while len(DISK) > 0:
        for k in DISK:
            DISK.pop(k)
            break
    LEFT[0] = 1000000
    a = bd_open(IO)
    bd_save(a, "t", old)
    bd_save(a, "other", "stays")
    LEFT[0] = cut
    bd_save(a, "t", new)
    LEFT[0] = 1000000
    b = bd_open(IO)
    got = bd_load(b, "t")
    if got == old:
        found_old = found_old + 1
    elif got == new:
        found_new = found_new + 1
    else:
        bad = bad + 1
    if bd_load(b, "other") != "stays":
        bad = bad + 1
    cut = cut + 1
print("power cut after 0, 1, 2, 3 writes: the old text found", found_old, "times, the new", found_new, "- neither:", bad)

# the first copy of the list cut in the middle of being written: the second is taken
while len(DISK) > 0:
    for k in DISK:
        DISK.pop(k)
        break
a = bd_open(IO)
bd_save(a, "t", old)
DISK[0] = DISK[0][0:20]
b = bd_open(IO)
print("a torn list:", bd_load(b, "t") == old, b["serial"])

# two programs have the place open: neither writes over the other's list
from basedisk import bd_fresh
while len(DISK) > 0:
    for k in DISK:
        DISK.pop(k)
        break
one = bd_open(IO)
two = bd_open(IO)
bd_save(one, "mine", "of the first")
print("the second sees it only when it looks again:", sorted(bd_names(two)), bd_fresh(two), sorted(bd_names(two)), bd_fresh(two))
bd_save(two, "yours", "of the second")
bd_save(one, "third", "of the first again")
print("both lists whole:", sorted(bd_names(bd_open(IO))), bd_load(one, "yours"), bd_drop(two, "mine"), sorted(bd_names(bd_open(IO))))
