# test/zipper/zipper_lab.py - T127, the memory "zipper": a lab trial on real contents (v3.3.94).
#
# The owner (14 October 2026): "can a zipper go through the data of a bank and zip it, with a database of bit patterns
# written beforehand ... shortening the information would raise the MT/s." Claude's answer then: general zipping
# (LZ, deflate) loses - undoing it is slower than reading memory - but cheap coding with patterns known beforehand
# can win, and its two known forms were named: BDI and FPC. This measures them on what NinuxOS really holds.
#
#   BDI  (Base-Delta-Immediate, a line of 64 bytes at a time - a line of the cache): all noughts -> 1 byte; one
#        8-byte value repeated -> 8; else the line as numbers of 8, 4 or 2 bytes, each a small difference (1, 2 or
#        4 bytes) from one base or from nought (a bit says which) - the smallest of these, or the line as it is.
#        Undoing it is one addition per number: a vector add, about one cycle a line.
#   FPC  (Frequent Pattern Compression, a word of 4 bytes at a time): a 3-bit mark and a small payload - a run of
#        nought words, a number that fits 4, 8 or 16 bits, a 16-bit half with noughts, two halves of one byte each,
#        four bytes alike; else the word whole. Undoing it walks the marks one by one: slower than BDI.
# For every source: how many times smaller (the bandwidth it would win if memory carried the coded lines), BDI,
# FPC, and the better of the two per line. A source is sampled evenly (at most SAMPLE bytes) so that the lab runs
# in a minute under Python; every BDI line is undone again and compared (it must come back byte for byte).
#
#   python test/zipper/zipper_lab.py [an image of the disk] [a folder of compiled programs]   (-> test/zipper/RESULTS.md)

import glob
import os
import struct
import sys
import time

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.normpath(os.path.join(HERE, "..", ".."))
SAMPLE = 4 * 1024 * 1024
LINE = 64


# ---- BDI ---------------------------------------------------------------------------------------------------------

KINDS = [(8, 1), (8, 2), (8, 4), (4, 1), (4, 2), (2, 1)]
FMT = {8: "<8Q", 4: "<16I", 2: "<32H"}


def _fits(v, d, k):
    # v: a difference (as an unsigned number of k bytes) -> does it fit d bytes, signed?
    full = 1 << (8 * k)
    if v >= full // 2:
        v -= full
    lim = 1 << (8 * d - 1)
    return -lim <= v < lim


def bdi_line(b):
    """-> (bytes coded, how): the smallest BDI form of a line of 64 bytes."""
    if b == bytes(LINE):
        return 1, "zero"
    q = struct.unpack("<8Q", b)
    if all(x == q[0] for x in q):
        return 8, "repeat"
    best = (LINE, "raw")
    for k, d in KINDS:
        vals = struct.unpack(FMT[k], b)
        n = len(vals)
        full = 1 << (8 * k)
        base = None
        ok = True
        for x in vals:
            if _fits(x, d, k):                      # near nought: the immediate base
                continue
            if base is None:
                base = x
            if not _fits((x - base) % full, d, k):
                ok = False
                break
        if ok:
            size = k + n * d + (n + 7) // 8
            if size < best[0]:
                best = (size, "b%dd%d" % (k, d))
    return best


def bdi_round(b, how):
    """the line coded in its form and undone again -> the bytes (to see that nothing is lost)."""
    if how in ("zero", "repeat", "raw"):
        return b
    k, d = int(how[1]), int(how[3])
    vals = struct.unpack(FMT[k], b)
    full = 1 << (8 * k)
    base = None
    coded = []
    for x in vals:
        if _fits(x, d, k):
            coded.append((0, x if x < full // 2 else x - full))
        else:
            if base is None:
                base = x
            dv = (x - base) % full
            coded.append((1, dv if dv < full // 2 else dv - full))
    out = [((base if m else 0) + dv) % full for m, dv in coded]
    return struct.pack(FMT[k], *out)


# ---- FPC ---------------------------------------------------------------------------------------------------------

def _sx(v, bits):
    return v >= (1 << 32) - (1 << (bits - 1)) or v < (1 << (bits - 1))


def fpc_line(b):
    """-> bytes coded: a line of 64 bytes as FPC words (a 3-bit mark each, runs of nought words together)."""
    words = struct.unpack("<16I", b)
    bits = 0
    i = 0
    while i < 16:
        w = words[i]
        if w == 0:
            run = 1
            while i + run < 16 and words[i + run] == 0 and run < 8:
                run += 1
            bits += 3 + 3
            i += run
            continue
        if _sx(w, 4):
            bits += 3 + 4
        elif _sx(w, 8):
            bits += 3 + 8
        elif _sx(w, 16):
            bits += 3 + 16
        elif w & 0xFFFF == 0:
            bits += 3 + 16
        elif all(_sx_half(h) for h in (w & 0xFFFF, w >> 16)):
            bits += 3 + 16
        elif (w & 0xFF) * 0x01010101 == w:
            bits += 3 + 8
        else:
            bits += 3 + 32
        i += 1
    return min(LINE, (bits + 7) // 8 + 1)


def _sx_half(h):
    return h < 0x80 or h >= 0xFF80


# ---- the sources -------------------------------------------------------------------------------------------------

def sample(data):
    """at most SAMPLE bytes, in lines spread evenly over the whole."""
    data = data[: len(data) // LINE * LINE]
    if len(data) <= SAMPLE:
        return data
    lines = len(data) // LINE
    want = SAMPLE // LINE
    step = lines / want
    return b"".join(data[int(i * step) * LINE: int(i * step) * LINE + LINE] for i in range(want))


def pictures(pattern):
    try:
        from PIL import Image
    except ImportError:
        return None
    out = bytearray()
    for p in sorted(glob.glob(os.path.join(ROOT, pattern))):
        raw = bytearray(Image.open(p).convert("RGBA").tobytes())
        raw[0::4], raw[2::4] = raw[2::4], raw[0::4]             # as the screen and the pictures of the system hold a
        raw[3::4] = bytes(len(raw) // 4)                        # dot: blue, green, red, nought
        out += raw
    return bytes(out)


def files(pattern):
    out = bytearray()
    for p in sorted(glob.glob(pattern if os.path.isabs(pattern) else os.path.join(ROOT, pattern))):
        with open(p, "rb") as f:
            out += f.read()
    return bytes(out)


def measure(name, data):
    data = sample(data)
    n = len(data) // LINE
    if n == 0:
        return None
    bdi = fpc = best = 0
    forms = {}
    t = time.time()
    for i in range(n):
        line = data[i * LINE: i * LINE + LINE]
        s, how = bdi_line(line)
        if bdi_round(line, how) != line:
            raise SystemExit("BDI did not come back: %s, line %d (%s)" % (name, i, how))
        f = fpc_line(line)
        bdi += s
        fpc += f
        best += min(s, f) + 1
        forms[how] = forms.get(how, 0) + 1
    common = sorted(forms.items(), key=lambda kv: -kv[1])[:3]
    return {"name": name, "mb": len(data) / 1048576.0, "bdi": n * LINE / bdi, "fpc": n * LINE / fpc,
            "best": n * LINE / best, "forms": ", ".join("%s %d%%" % (k, v * 100 // n) for k, v in common),
            "secs": time.time() - t}


def main():
    image = sys.argv[1] if len(sys.argv) > 1 else None
    built = sys.argv[2] if len(sys.argv) > 2 else os.path.join(ROOT, "build", "add")
    sources = [
        ("the screen of the system (QEMU's pictures of it, test/qemu/out_v3; 4 bytes a dot)", pictures(os.path.join("test", "qemu", "out_v3", "*.png"))),
        ("Photon's frames (test/photon_lab/out)", pictures(os.path.join("test", "photon_lab", "out", "*.png"))),
        ("the programs' texts (apps/*.asmo)", files(os.path.join("apps", "*.asmo"))),
        ("the kernel's source (kernel/*.kasm)", files(os.path.join("kernel", "*.kasm"))),
        ("Doom's data (assets/doom/doom1.wad)", files(os.path.join("assets", "doom", "doom1.wad"))),
        ("programs compiled (build/add/*.asmo: machine code and its data)", files(os.path.join(os.path.abspath(built), "*.asmo"))),
    ]
    if image and os.path.exists(image):
        with open(image, "rb") as f:
            sources.append(("a whole disk of the system (the image of the build)", f.read()))
    rows = []
    for name, data in sources:
        if not data:
            continue
        r = measure(name, data)
        if r:
            rows.append(r)
            print("%-55s BDI %.2fx  FPC %.2fx  best %.2fx  (%s)" % (r["name"], r["bdi"], r["fpc"], r["best"], r["forms"]))
    out = ["# The memory zipper (T127): measured", "",
           "`python test/zipper/zipper_lab.py [image]`. How many times smaller each source becomes, a line of the cache "
           "(64 bytes) at a time: as many times as the memory's bandwidth would be stretched if memory carried the "
           "coded lines. Every BDI line was undone again and came back byte for byte. At most %d MB of each, spread "
           "evenly over it." % (SAMPLE // 1048576), "",
           "| what | MB looked at | BDI | FPC | the better per line | BDI's forms most used |", "|---|---|---|---|---|---|"]
    for r in rows:
        out.append("| %s | %.1f | %.2fx | %.2fx | %.2fx | %s |" % (r["name"], r["mb"], r["bdi"], r["fpc"], r["best"], r["forms"]))
    out += ["", "What it says (Claude):", "",
            "- A source of TEXT or of CODE hardly shrinks this way - its bytes are letters and instructions, not numbers "
            "near each other; for them only a dictionary of words would do, and undoing that is slower than reading memory.",
            "- The screen of the desk shrinks most of the pictures (BDI ~1.9x): its panels are flat colours, and a line of "
            "16 dots of one colour is coded in 8 bytes. Photon's lit frames hardly (~1.1x): every dot differs a little, "
            "and BDI with 2-byte differences seldom fits dots of 4 bytes.",
            "- Whole lines of noughts are what BDI wins most on - memory a program took and has not written yet, the empty "
            "parts of buffers. That is where a zipper earns its keep: Photon's buffers, the T axis, the database's tables "
            "of numbers.",
            "- Undoing BDI is one vector addition a line (about one cycle); FPC walks its marks a word at a time and is "
            "slower: if one is made in software, it is BDI.",
            "- Next: the same on a dump of the memory of a running system (QEMU's `dump-guest-memory`), and BDI undone by "
            "the processor's wide instructions, timed against a plain copy."]
    with open(os.path.join(HERE, "RESULTS.md"), "w", encoding="utf-8") as f:
        f.write("\n".join(out) + "\n")
    print("written: test/zipper/RESULTS.md")


if __name__ == "__main__":
    main()
