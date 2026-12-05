# test/slide/slide_test.py - pyton/slide.ptn under Python (v3.4.02, T08): a click stays a click, a pull moves the
# list a row per 20 dots, a quick pull let go glides on and stops by itself, never past the ends.
import os

HERE = os.path.dirname(os.path.abspath(__file__))
T = [0]
g = {"ticks": lambda: T[0]}
exec(open(os.path.join(HERE, "..", "..", "pyton", "slide.ptn"), encoding="utf-8").read(), g)
SL = g["slide_new"](20)
g["slide_press"](SL, 300, 10)
assert g["slide_drag"](SL, 297, 100) == -1                   # 3 dots: still a click
T[0] = 1
assert g["slide_drag"](SL, 280, 100) == 11                   # 20 dots up: one row on
T[0] = 2
g["slide_drag"](SL, 240, 100)
T[0] = 3
assert g["slide_drag"](SL, 200, 100) == 15
assert g["slide_let"](SL) == 1                               # it was a slide
top = 15
for _ in range(500):
    T[0] += 1
    t = g["slide_glide"](SL, top, 100)
    if t >= 0:
        assert t > top
        top = t
assert SL[6] == 0 and 15 < top <= 100, top                   # it glided on and stopped
g["slide_press"](SL, 300, 95)
T[0] += 1
g["slide_drag"](SL, 100, 100)
assert g["slide_drag"](SL, 0, 100) == 100                    # never past the end
g["slide_press"](SL, 300, 0)
T[0] += 1
g["slide_drag"](SL, 302, 100)
assert g["slide_let"](SL) == 0                               # a click
print("slide: all right (glided from 15 to %d)" % top)
