# storedisk_example.py - pyton/storedisk.ptn (T154: the store) over a disk played by a dict: things kept in drawers as
# deep as one likes, read back, dropped and wiped, one step back; a piece changed behind the system's back and a root
# made by someone without the key - found; and the power cut at every single write of a save.
# Runs the same under real Python (see pyton/test.py).
from storedisk import st_open, st_save, st_load, st_list, st_drop, st_undo, st_drawer, st_bad, st_used, st_size, st_kind, st_length

DISK = {}               # the sector a write began at -> the text written there
LEFT = [1000000]        # how many writes the disk still takes before the power is cut
SIZE = [20000]
KEY = [987654321]       # the system's key (the kernel's own: never handed to a program)


def d_size():
    return SIZE[0]


def d_read(at, sectors):
    # what lies from sector at on: the text written there (the disk keeps what a write put, as one piece)
    if at in DISK:
        return DISK[at]
    return ""


def d_write(at, text):
    if LEFT[0] <= 0:
        return 0
    LEFT[0] = LEFT[0] - 1
    DISK[at] = text
    return (len(text) + 512) // 512     # (the system writes a zero after the text: one sector more when it fills them)


def d_seal(text):
    # a keyed check, as the kernel's HMAC is: without KEY the same number cannot be reckoned
    h = KEY[0]
    for ch in text:
        h = ((h * 1099511) ^ ord(ch)) & 0xFFFFFFFFFFFF
    return str(h)


def long(n, mark):
    s = ""
    i = 0
    while i < n:
        s = s + mark + str(i) + ";"
        i = i + 1
    return s


def clear():
    while len(DISK) > 0:
        for k in DISK:
            DISK.pop(k)
            break


IO = [d_size, d_read, d_write, d_seal]
SIZE[0] = 10
print("a disk too small:", st_open(IO))
SIZE[0] = 20000
d = st_open(IO)
print("an empty store:", st_list(d, ""), st_used(d), st_size(d))
print("kept:", st_save(d, "music/2026/song", "la la la", "sound"), st_save(d, "texts/letter", "Dear ...", "text"),
      st_save(d, "film", long(30000, "f"), "video"))
print("the top:", sorted(st_list(d, "")), " music:", st_list(d, "music"), " music/2026:", st_list(d, "music/2026"))
print("read back:", st_load(d, "music/2026/song"), st_load(d, "texts/letter"), st_load(d, "film") == long(30000, "f"),
      st_load(d, "nothing"))
print("a large one in pieces:", len(d["things"]["film"][2]), "pieces;", st_kind(d, "film"), st_length(d, "film"))
print("an empty drawer:", st_drawer(d, "photos"), sorted(st_list(d, "")))
print("bad names refused:", st_save(d, "/x", "a", "text"), st_save(d, "a\tb", "a", "text"), st_save(d, "x/", "a", "text"))
d2 = st_open(IO)
print("found again after a start:", sorted(st_list(d2, "")), st_load(d2, "film") == long(30000, "f"), d2["gen"] == d["gen"])

# dropped, and one step back
print("dropped:", st_drop(d2, "texts/letter"), st_load(d2, "texts/letter"), sorted(st_list(d2, "")))
print("one step back:", st_undo(d2), st_load(d2, "texts/letter"), sorted(st_list(d2, "")))

# nothing left behind: a new version of a thing, then another change - the first version's sectors are wiped
clear()
a = st_open(IO)
st_save(a, "secret", "the first words", "text")
first_at = a["things"]["secret"][2][0][0]
st_save(a, "secret", "the second words", "text")
st_save(a, "other", "x", "text")
print("the old version wiped:", DISK[first_at][0:5] == "     ", len(DISK[first_at]), st_load(a, "secret"))

# changed behind the system's back: a piece edited on the disk, and a root made without the key
clear()
a = st_open(IO)
st_save(a, "diary", "today I ...", "text")
at = a["things"]["diary"][2][0][0]
DISK[at] = "today YOU ..."
b = st_open(IO)
print("a changed piece:", st_load(b, "diary"), st_bad(b))
KEY[0] = 123                # someone else's key: their root is not taken
clear()
c = st_open(IO)
st_save(c, "theirs", "planted", "text")
KEY[0] = 987654321
e = st_open(IO)
print("a store made with another key:", st_list(e, ""), st_load(e, "theirs"))

# the power cut after 0, 1, 2 ... writes of one save: a new start finds the old text or the new, whole - never neither
old = long(400, "o")
new = long(20000, "n")
found_old = 0
found_new = 0
bad = 0
cut = 0
while cut < 8:
    clear()
    LEFT[0] = 1000000
    a = st_open(IO)
    st_save(a, "t", old, "text")
    st_save(a, "keep", "stays", "text")
    LEFT[0] = cut
    st_save(a, "t", new, "text")
    LEFT[0] = 1000000
    b = st_open(IO)
    got = st_load(b, "t")
    if got == old:
        found_old = found_old + 1
    elif got == new:
        found_new = found_new + 1
    else:
        bad = bad + 1
    if st_load(b, "keep") != "stays":
        bad = bad + 1
    cut = cut + 1
print("power cut after 0 .. 7 writes: the old found", found_old, "times, the new", found_new, "- neither:", bad)

# a torn root (cut in the middle of being written): the other is taken
clear()
a = st_open(IO)
st_save(a, "t", old, "text")
st_save(a, "t", new, "text")
DISK[a["slot"]] = DISK[a["slot"]][0:20]
b = st_open(IO)
print("a torn root:", st_load(b, "t") == old, b["gen"])
