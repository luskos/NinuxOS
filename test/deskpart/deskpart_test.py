# test/deskpart/deskpart_test.py - pyton/deskpart.ptn under Python (v3.4.14, T114 step 1): what a part writes is drawn
# by the desk at the part's place, clipped, and a broken or hostile answer draws nothing outside it.
import os

HERE = os.path.dirname(os.path.abspath(__file__))
DONE = []
g = {"clip": lambda *a: DONE.append(("clip",) + a), "clip_off": lambda: DONE.append(("off",)),
     "fill": lambda *a: DONE.append(("fill",) + a), "fill_round": lambda *a: DONE.append(("round",) + a),
     "text": lambda *a: DONE.append(("text",) + a), "text_ui": lambda *a: DONE.append(("ui",) + a),
     "text_big": lambda *a: DONE.append(("big",) + a)}
exec(open(os.path.join(HERE, "..", "..", "pyton", "deskpart.ptn"), encoding="utf-8").read(), g)
L = g["dp_new"]()
g["dp_fill"](L, 0, 0, 132, 24, 0x202020)
g["dp_round"](L, 4, 2, 20, 20, 0xFF3B30, 4)
g["dp_text"](L, 30, 5, "on the battery 87%", 0xFFFFFF)
g["dp_ui"](L, 100, 6, "z", 0xFFFFFF, 5)
g["dp_big"](L, 2, 2, "-5", 0x00FF00, 2)
t = g["dp_out"](L)
assert g["dp_draw"](t, 1000, 700, 132, 24) == 5
assert DONE[0] == ("clip", 1000, 700, 132, 24) and DONE[-1] == ("off",)
assert ("fill", 1000, 700, 132, 24, 0x202020) in DONE
assert ("round", 1004, 702, 20, 20, 0xFF3B30, 4) in DONE
assert ("text", 1030, 705, "on the battery 87%", 0xFFFFFF) in DONE
assert ("ui", 1100, 706, "z", 0xFFFFFF, 5) in DONE
assert ("big", 1002, 702, "-5", 0x00FF00, 2) in DONE
DONE.clear()
bad = "garbage\nf 1 2\nx 1 2 3\n" + "\n".join(["f 0 0 1 1 1"] * 900)
n = g["dp_draw"](bad, 0, 0, 10, 10)
assert n == 400 and DONE[0] == ("clip", 0, 0, 10, 10) and DONE[-1] == ("off",), n     # at most 400 marks, clipped
print("deskpart: all right")
