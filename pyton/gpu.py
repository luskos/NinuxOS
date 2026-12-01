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
#   v3.2.66: g3_model(S, id, corners) keeps a model on the card - sent once, then g3_show(S, id) in every scene;
#   g3_view(S, x, y, z, yaw, pitch) a free eye (a first-person camera); g3_fog(S, colour, near, far);
#   g3_start() changes when the servant starts again (its models are gone then)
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


def g3_model(S, id, C):
    # a model kept on the GPU (id 0 .. 63): C = corners, four numbers each (x, y, z, colour), three a triangle.
    # Sent once; then g3_show(S, id) draws it in every scene, as g3_turn and g3_move place it (v3.2.66)
    n = len(C) // 12
    S.append(7)
    S.append(id)
    S.append(n)
    i = 0
    while i < n * 12:
        S.append(_fx(C[i]))
        S.append(_fx(C[i + 1]))
        S.append(_fx(C[i + 2]))
        S.append(C[i + 3])
        i = i + 4


def g3_show(S, id):
    S.append(8)
    S.append(id)


def g3_free(S, id):
    S.append(9)
    S.append(id)


def g3_view(S, x, y, z, yaw, pitch):
    # the eye: where it stands and where it looks (degrees; yaw 0 looks along -z, 90 along +x; pitch up)
    S.append(10)
    S.append(_fx(x))
    S.append(_fx(y))
    S.append(_fx(z))
    S.append(_fx(yaw))
    S.append(_fx(pitch))


def g3_fog(S, colour, near, far):
    S.append(11)
    S.append(colour)
    S.append(_fx(near))
    S.append(_fx(far))


def g3_start():
    # a number the GPU's servant takes anew when it starts: if it changes, the kept models are gone - send them again
    return gpu_started()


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
