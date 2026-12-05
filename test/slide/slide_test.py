# test/slide/slide_test.py - pyton/slide.ptn under Python (v3.4.02, T08): a click stays a click, a pull moves the
# list a row per 20 dots, a quick pull let go glides on and stops by itself, never past the ends.
import os

HERE = os.path.dirname(os.path.abspath(__file__))
T = [0]
W = [0]
g = {"ticks": lambda: T[0], "mouse_wheel": lambda: W.pop() if len(W) > 1 else 0}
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
g["slide_press"](SL, 300, 98)                                # v3.4.10 (T150): pulled 100 dots past the end
T[0] += 1
assert g["slide_drag"](SL, 160, 100) == 100
assert g["slide_spring"](SL) > 0                             # it gives: past the last row
g["slide_let"](SL)
o = g["slide_spring"](SL)
for _ in range(60):
    T[0] += 1
    n = g["slide_spring"](SL)
    assert 0 <= n <= o
    o = n
assert o == 0                                                # and comes back by itself
g["slide_press"](SL, 300, 1)
T[0] += 1
g["slide_drag"](SL, 400, 100)
assert g["slide_spring"](SL) < 0                             # before the first row: the other way
g["slide_stop"](SL)
assert g["slide_spring"](SL) == 0
g["slide_press"](SL, 300, 90)                                # a quick glide into the end bounces off it
T[0] += 1
g["slide_drag"](SL, 200, 100)
T[0] += 1
g["slide_drag"](SL, 100, 100)
g["slide_let"](SL)
top, hit = 95, 0
for _ in range(200):
    T[0] += 1
    t = g["slide_glide"](SL, top, 100)
    if t >= 0:
        top = t
    if g["slide_spring"](SL) > 0:
        hit = 1
assert top == 100 and hit == 1 and SL[9] == 0, (top, hit, SL[9])
print("slide: all right (glided from 15 to %d)" % top)
# v3.4.11: the two calls a program's list uses
SL = g["slide_new"](20)
assert g["slide_mouse"](SL, 1, 0, 300, 1, 5, 50) == -1        # pressed
T[0] += 1
assert g["slide_mouse"](SL, 0, 1, 301, 1, 5, 50) == -2        # let go where it was: a click
g["slide_mouse"](SL, 1, 0, 300, 1, 48, 50)
T[0] += 1
t = g["slide_mouse"](SL, 1, 1, 200, 1, 48, 50)                # pulled past the end
assert t == 50 and g["slide_over"](SL) > 0
assert g["slide_mouse"](SL, 0, 1, 200, 1, 50, 50) in (-1, 50)
n = 0
while g["slide_over"](SL) != 0 and n < 100:
    T[0] += 1
    g["slide_idle"](SL, 50, 50)
    n += 1
assert g["slide_over"](SL) == 0 and g["slide_idle"](SL, 50, 50) == -1
print("slide: slide_mouse and slide_idle all right")

# v3.4.20 (T08): the wheel - three rows a notch, kept inside 0 .. most
SL = g["slide_new"](20)
W[:] = [0, 2]
assert g["slide_idle"](SL, 5, 40) == 11, "two notches down: six rows"
W[:] = [0, -9]
assert g["slide_idle"](SL, 5, 40) == 0, "up past the first row: 0"
W[:] = [0, 30]
assert g["slide_idle"](SL, 5, 40) == 40, "down past the last: most"
print("wheel ok")
