# gpu.py - the GPU for NinuxOS's programs (v3.2.65; the GPU path).
#
# The NVIDIA card is lent to the Linux guest; `guest start` puts the guest on a core of its own, and its servant
# nxgpu (tools/guest/nxgl/nxgpu.c) draws what a program asks for, on the card, and hands the picture back. The kernel
# carries both ways (+0x118, 0x21: kernel/GuestCore.kasm, gpu_service). A program builds a scene - a list of
# numbers - and draws it into a picture of its own, then shows it as any picture (picture_show).
#
#   from gpu import g3_ready, g3_name, g3_scene, g3_camera, g3_turn, g3_move, g3_cube, g3_tri, g3_draw
#   if g3_ready() == 1:
#       P = picture(320, 240)
#       S = g3_scene(0x101830)              a new scene, the ground colour
#       g3_camera(S, 60, 5)                 a view angle of 60 degrees, the eye 5 back
#       g3_turn(S, 30, 45, 0)               what follows turned about x, y, z
#       g3_cube(S, 1)                       a cube, a colour a face, half-size 1
#       g3_move(S, 0, -1.5, 0)              what follows moved
#       g3_tri(S, -3, 0, -3, 3, 0, -3, 0, 0, 3, 0x40A040)
#       n = g3_draw(S, P, 320, 240)         drawn by the GPU into P (0: it did not answer in a second)
#       picture_show(P, x, y, 1)
#
#   g3_ready()      1: the GPU is there and waits; 0: no guest on a core of its own (`guest start`), or not yet
#   g3_state()      0 no guest, 1 it starts, 2 ready, 3 drawing
#   g3_name()       what draws: the renderer Mesa names ("NV137" for the GTX 1050 Ti)
# Numbers go to the GPU as 16.16 (times 65536): a length or an angle can be a fraction.


def _fx(v):
    return int(v * 65536)


def g3_state():
    return gpu_state()


def g3_ready():
    if gpu_state() == 2:
        return 1
    return 0


def g3_name():
    return gpu_name()


def g3_scene(colour):
    return [1, colour]


def g3_camera(S, fov, dist):
    S.append(2)
    S.append(_fx(fov))
    S.append(_fx(dist))


def g3_turn(S, ax, ay, az):
    S.append(3)
    S.append(_fx(ax))
    S.append(_fx(ay))
    S.append(_fx(az))


def g3_move(S, x, y, z):
    S.append(4)
    S.append(_fx(x))
    S.append(_fx(y))
    S.append(_fx(z))


def g3_cube(S, size):
    S.append(6)
    S.append(_fx(size))


def g3_tri(S, x1, y1, z1, x2, y2, z2, x3, y3, z3, colour):
    S.append(5)
    S.append(1)
    for v in [x1, y1, z1, colour, x2, y2, z2, colour, x3, y3, z3, colour]:
        S.append(v)
    n = len(S)
    for i in [n - 12, n - 11, n - 10, n - 8, n - 7, n - 6, n - 4, n - 3, n - 2]:
        S[i] = _fx(S[i])


def g3_draw(S, P, w, h):
    # the scene drawn by the GPU into the picture P (w x h dots) -> how many pictures the GPU has made; 0: no answer
    if gpu_state() < 2:
        return 0
    S.append(0)
    t = ticks()
    while gpu_send(S, w, h) < 0:
        if gpu_state() < 2 or ticks() - t > 100:
            S.pop()
            return 0
    while 1:
        n = gpu_frame(P)
        if n > 0:
            S.pop()
            return n
        if ticks() - t > 100:
            S.pop()
            return 0
