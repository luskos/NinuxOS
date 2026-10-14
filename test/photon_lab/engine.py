# Photon, the test engine of v2.9.59, rebuilt in plain Python after docs/PHOTON.md - so that the new ideas
# (docs/ENGINE_IDEAS.md) can be tried on it and measured before anything is written in assembly.
#
# What is kept from Photon: bodies are clouds of points of light; every point is drawn as a small round spot;
# the nearest spot wins (depth); the screen is cut into tiles of 64 x 64; a dot shows its point's colour times the
# light; 32 emitters move by a phase (32 phases a turn); the floor is reckoned per dot as a plane; the sky is a
# gradient by row; the colour moves towards the new one over time (90/256 for points, 192/256 for the sky, all at
# once where the depth jumped); levels go through a tone table to 8 bits.
# What is a guess (PHOTON.md does not say): the scene's numbers, and how the 128 x 96 light table is filled -
# here every cell holds the light at the place the camera saw there when the table was baked.
#
# Work is COUNTED (projected points, disc dots tested, dots shaded, emitter terms...) because Python's seconds say
# little about assembly; the counts are what the ideas change.
import math

W, H = 320, 200
F = W * 0.9            # focal length in dots
TILE = 64
PHASES = 32
AMBIENT = 0.08


# ---------------------------------------------------------------- vectors

def sub(a, b): return (a[0] - b[0], a[1] - b[1], a[2] - b[2])
def dot(a, b): return a[0] * b[0] + a[1] * b[1] + a[2] * b[2]
def cross(a, b): return (a[1] * b[2] - a[2] * b[1], a[2] * b[0] - a[0] * b[2], a[0] * b[1] - a[1] * b[0])


def norm(a):
    l = math.sqrt(dot(a, a)) or 1.0
    return (a[0] / l, a[1] / l, a[2] / l)


# ---------------------------------------------------------------- the scene

SPHERES = [  # centre x, y, z, radius, colour
    (0.0, 1.0, 0.0, 1.0, (0.90, 0.30, 0.25)),
    (-2.2, 0.7, 0.8, 0.7, (0.25, 0.60, 0.90)),
    (2.0, 0.8, -0.6, 0.8, (0.30, 0.85, 0.35)),
    (0.6, 0.45, 2.0, 0.45, (0.95, 0.85, 0.30)),
    (-0.9, 0.5, -2.1, 0.5, (0.80, 0.40, 0.90)),
]


def hue(t):
    t = t % 1.0
    r = abs(t * 6 - 3) - 1
    g = 2 - abs(t * 6 - 2)
    b = 2 - abs(t * 6 - 4)
    return tuple(min(1.0, max(0.0, c)) for c in (r, g, b))


def make_scene(points_total=8000, spheres=SPHERES, spot_scale=0.75):
    """Points spread evenly (a Fibonacci spiral) over every sphere, as many as its share of the area."""
    areas = [4 * math.pi * s[3] ** 2 for s in spheres]
    total = sum(areas)
    pts = []          # x, y, z, nx, ny, nz, r, g, b, world spot radius
    golden = math.pi * (3 - math.sqrt(5))
    for s, a in zip(spheres, areas):
        n = max(8, round(points_total * a / total))
        size = math.sqrt(a / n) * spot_scale
        for i in range(n):
            y = 1 - 2 * (i + 0.5) / n
            r = math.sqrt(max(0.0, 1 - y * y))
            th = i * golden
            nx, ny, nz = math.cos(th) * r, y, math.sin(th) * r
            pts.append((s[0] + s[3] * nx, s[1] + s[3] * ny, s[2] + s[3] * nz, nx, ny, nz,
                        s[4][0], s[4][1], s[4][2], size))
    emit = []         # per phase: list of (x, y, z, r, g, b, strength)
    for ph in range(PHASES):
        row = []
        for k in range(32):
            sense = 1 if k % 2 == 0 else -1
            a = 2 * math.pi * k / 32 + sense * 2 * math.pi * ph / PHASES
            rad = 3.0 + 0.8 * math.sin(k * 1.7)
            hgt = 1.2 + (k % 4) * 0.45
            c = hue(k / 32)
            row.append((rad * math.cos(a), hgt, rad * math.sin(a), c[0], c[1], c[2], 0.55))
        emit.append(row)
    return {'points': pts, 'emit': emit, 'spheres': spheres,
            'sky_top': (0.20, 0.32, 0.65), 'sky_low': (0.70, 0.76, 0.88),
            'floor_a': (0.72, 0.72, 0.68), 'floor_b': (0.32, 0.33, 0.37), 'floor_far': 40.0}


def light_at(scene, phase, x, y, z, nx, ny, nz, stats=None):
    """The true light: every emitter, falling with distance, by the angle to the normal."""
    lr = lg = lb = AMBIENT
    for ex, ey, ez, cr, cg, cb, s in scene['emit'][phase % PHASES]:
        dx, dy, dz = ex - x, ey - y, ez - z
        d2 = dx * dx + dy * dy + dz * dz
        ndl = (nx * dx + ny * dy + nz * dz) / math.sqrt(d2)
        if ndl > 0:
            k = s * ndl / (0.3 + d2) * 3.2
            lr += cr * k
            lg += cg * k
            lb += cb * k
    if stats is not None:
        stats['emitter_terms'] = stats.get('emitter_terms', 0) + 32
    return lr, lg, lb


# ---------------------------------------------------------------- the camera

def camera(yaw, pitch, dist, target=(0.0, 0.8, 0.0)):
    cp = math.cos(pitch)
    eye = (target[0] + dist * cp * math.sin(yaw), target[1] + dist * math.sin(pitch),
           target[2] + dist * cp * math.cos(yaw))
    f = norm(sub(target, eye))
    r = norm(cross(f, (0.0, 1.0, 0.0)))
    u = cross(r, f)
    return {'eye': eye, 'f': f, 'r': r, 'u': u, 'yaw': yaw, 'pitch': pitch, 'dist': dist}


def project(cam, x, y, z):
    e, f, r, u = cam['eye'], cam['f'], cam['r'], cam['u']
    dx, dy, dz = x - e[0], y - e[1], z - e[2]
    zc = dx * f[0] + dy * f[1] + dz * f[2]
    if zc <= 0.05:
        return None
    xc = dx * r[0] + dy * r[1] + dz * r[2]
    yc = dx * u[0] + dy * u[1] + dz * u[2]
    return W / 2 + xc * F / zc, H / 2 - yc * F / zc, zc


def ray(cam, sx, sy):
    """Direction (not unit: its forward part is 1, so t along it is the depth) through dot sx, sy."""
    f, r, u = cam['f'], cam['r'], cam['u']
    a = (sx - W / 2) / F
    b = (sy - H / 2) / F
    return (f[0] + a * r[0] - b * u[0], f[1] + a * r[1] - b * u[1], f[2] + a * r[2] - b * u[2])


def world_of(cam, sx, sy, depth):
    d = ray(cam, sx, sy)
    e = cam['eye']
    return e[0] + d[0] * depth, e[1] + d[1] * depth, e[2] + d[2] * depth


# ---------------------------------------------------------------- step 3 + 4a: points -> tiles -> discs

def geometry(scene, cam, sub=None, stats=None, skip_tiles=None):
    """Depth and 'whose dot' for every dot. sub=(ox, oy[, step]): only the dots with x%step==ox and y%step==oy (step 2: a quarter).
    skip_tiles: a set of tile numbers whose discs need not be drawn (the T axis)."""
    n = W * H
    zbuf = [1e30] * n
    ibuf = [-1] * n
    pts = scene['points']
    e, f, r, u = cam['eye'], cam['f'], cam['r'], cam['u']
    ex, ey, ez = e
    fx, fy, fz = f
    rx, ry, rz = r
    ux, uy, uz = u
    tiles_x = (W + TILE - 1) // TILE
    spots = []        # id, sx, sy, z, radius
    tested = 0
    for i, p in enumerate(pts):
        dx, dy, dz = p[0] - ex, p[1] - ey, p[2] - ez
        zc = dx * fx + dy * fy + dz * fz
        if zc <= 0.05:
            continue
        # back faces: a point whose normal looks away is not drawn
        if p[3] * dx + p[4] * dy + p[5] * dz > 0:
            continue
        sx = W / 2 + (dx * rx + dy * ry + dz * rz) * F / zc
        sy = H / 2 - (dx * ux + dy * uy + dz * uz) * F / zc
        rad = p[9] * F / zc
        if sx + rad < 0 or sx - rad >= W or sy + rad < 0 or sy - rad >= H:
            continue
        spots.append((i, sx, sy, zc, rad))
    tile_spots = {}
    for s in spots:
        i, sx, sy, zc, rad = s
        x0, x1 = max(0, int(sx - rad)), min(W - 1, int(sx + rad))
        y0, y1 = max(0, int(sy - rad)), min(H - 1, int(sy + rad))
        for ty in range(y0 // TILE, y1 // TILE + 1):
            for tx in range(x0 // TILE, x1 // TILE + 1):
                tile_spots.setdefault(ty * tiles_x + tx, []).append(s)
    for t, lst in tile_spots.items():
        if skip_tiles is not None and t in skip_tiles:
            continue
        tx0 = (t % tiles_x) * TILE
        ty0 = (t // tiles_x) * TILE
        tx1 = min(W, tx0 + TILE) - 1
        ty1 = min(H, ty0 + TILE) - 1
        for i, sx, sy, zc, rad in lst:
            r2 = max(rad, 0.7) ** 2
            x0, x1 = max(tx0, int(sx - rad)), min(tx1, int(sx + rad))
            y0, y1 = max(ty0, int(sy - rad)), min(ty1, int(sy + rad))
            if sub is None:
                ys, xs, st = y0, x0, 1
            else:
                st = sub[2] if len(sub) > 2 else 2
                ys, xs = y0 + (sub[1] - y0) % st, x0 + (sub[0] - x0) % st
            for y in range(ys, y1 + 1, st):
                ddy = y + 0.5 - sy
                row = y * W
                for x in range(xs, x1 + 1, st):
                    ddx = x + 0.5 - sx
                    tested += 1
                    if ddx * ddx + ddy * ddy <= r2:
                        k = row + x
                        if zc < zbuf[k]:
                            zbuf[k] = zc
                            ibuf[k] = i
    if stats is not None:
        stats['points_projected'] = stats.get('points_projected', 0) + len(pts)
        stats['spots'] = stats.get('spots', 0) + len(spots)
        stats['disc_dots_tested'] = stats.get('disc_dots_tested', 0) + tested
    return {'z': zbuf, 'id': ibuf, 'tile_spots': tile_spots, 'cam': cam}


# ---------------------------------------------------------------- light: three ways

def baked_points(scene, phase):
    """The photon map of the points: light per point per phase, worked out once (camera-free)."""
    cache = scene.setdefault('_pt_light', {})
    ph = phase % PHASES
    if ph not in cache:
        cache[ph] = [light_at(scene, ph, p[0], p[1], p[2], p[3], p[4], p[5]) for p in scene['points']]
    return cache[ph]


FLOOR_CELLS = 96
FLOOR_SPAN = 24.0


def baked_floor(scene, phase):
    """The photon map of the floor: light on a grid of 96 x 96 cells over 24 x 24 units, per phase."""
    cache = scene.setdefault('_fl_light', {})
    ph = phase % PHASES
    if ph not in cache:
        g = []
        step = FLOOR_SPAN / (FLOOR_CELLS - 1)
        for j in range(FLOOR_CELLS):
            z = -FLOOR_SPAN / 2 + j * step
            for i in range(FLOOR_CELLS):
                x = -FLOOR_SPAN / 2 + i * step
                g.append(light_at(scene, ph, x, 0.0, z, 0.0, 1.0, 0.0))
        cache[ph] = g
    return cache[ph]


def floor_light(grid, x, z):
    step = FLOOR_SPAN / (FLOOR_CELLS - 1)
    fx = (x + FLOOR_SPAN / 2) / step
    fz = (z + FLOOR_SPAN / 2) / step
    if fx < 0 or fz < 0 or fx >= FLOOR_CELLS - 1 or fz >= FLOOR_CELLS - 1:
        return (AMBIENT, AMBIENT, AMBIENT)
    i, j = int(fx), int(fz)
    ax, az = fx - i, fz - j
    k = j * FLOOR_CELLS + i
    a, b, c, d = grid[k], grid[k + 1], grid[k + FLOOR_CELLS], grid[k + FLOOR_CELLS + 1]
    return tuple((a[n] * (1 - ax) + b[n] * ax) * (1 - az) + (c[n] * (1 - ax) + d[n] * ax) * az for n in range(3))


def bake_table(scene, bake_cam, phase):
    """Photon's own way as read here: 128 x 96 cells of the screen, the light (no normal) at what the bake
    camera saw in each cell. Right while the camera stays where it was baked."""
    key = (round(bake_cam['yaw'], 4), round(bake_cam['pitch'], 4), round(bake_cam['dist'], 4))
    cache = scene.setdefault('_table', {})
    if key not in cache:
        cache[key] = {'geo': geometry(scene, bake_cam)}
    entry = cache[key]
    ph = phase % PHASES
    if ph not in entry:
        geo = entry['geo']
        pts = scene['points']
        t = []
        for cy in range(96):
            for cx in range(128):
                sx = (cx + 0.5) * W / 128
                sy = (cy + 0.5) * H / 96
                k = int(sy) * W + int(sx)
                if geo['id'][k] >= 0:
                    p = pts[geo['id'][k]]
                    x, y, z = p[0], p[1], p[2]
                else:
                    d = ray(bake_cam, sx, sy)
                    if d[1] >= -1e-6:
                        t.append((1.0, 1.0, 1.0))
                        continue
                    tt = -bake_cam['eye'][1] / d[1]
                    x, y, z = bake_cam['eye'][0] + d[0] * tt, 0.0, bake_cam['eye'][2] + d[2] * tt
                lr = lg = lb = AMBIENT
                for ex, ey, ez, cr, cg, cb, s in scene['emit'][ph]:
                    d2 = (ex - x) ** 2 + (ey - y) ** 2 + (ez - z) ** 2
                    kk = s / (0.3 + d2) * 3.2 * 0.6       # 0.6: an average angle, the table knows no normal
                    lr += cr * kk
                    lg += cg * kk
                    lb += cb * kk
                t.append((lr, lg, lb))
        entry[ph] = t
    return entry[ph]


def sky_of(dx, dy, dz):
    """The sky by the height of the direction above the horizon (a property of the world, not of the screen
    row, so that it stays right when the camera turns; Photon has it by row)."""
    el = dy / math.sqrt(dx * dx + dy * dy + dz * dz)
    return min(1.0, max(0.0, 1.0 - el / 0.45))


# ---------------------------------------------------------------- step 4b: the colour of every dot

def shade(scene, geo, phase, light='world', sub=None, stats=None, bake_cam=None,
          per_point=False, floor_tex=None, skip_tiles=None):
    """Colour (linear, before tone) of every dot. light: 'true' | 'world' (photon maps) | 'table' (Photon).
    per_point: the light of a point is reckoned once and shared by all dots of its spot."""
    cam = geo['cam']
    zb, ib = geo['z'], geo['id']
    pts = scene['points']
    n = W * H
    out_r = [0.0] * n
    out_g = [0.0] * n
    out_b = [0.0] * n
    depth = [1e30] * n
    st, sl = scene['sky_top'], scene['sky_low']
    fa, fb = scene['floor_a'], scene['floor_b']
    e = cam['eye']
    f, r, u = cam['f'], cam['r'], cam['u']
    pl = baked_points(scene, phase) if light == 'world' else None
    fl = baked_floor(scene, phase) if light == 'world' else None
    tb = bake_table(scene, bake_cam or cam, phase) if light == 'table' else None
    point_cache = {}
    shaded = terms = 0
    tiles_x = (W + TILE - 1) // TILE
    ys, xs, step = (0, 0, 1) if sub is None else (sub[1], sub[0], sub[2] if len(sub) > 2 else 2)
    for y in range(ys, H, step):
        b = (y + 0.5 - H / 2) / F
        for x in range(xs, W, step):
            k = y * W + x
            if skip_tiles is not None and ((y // TILE) * tiles_x + x // TILE) in skip_tiles:
                continue
            shaded += 1
            i = ib[k]
            if i >= 0:
                p = pts[i]
                if light == 'world':
                    L = pl[i]
                elif light == 'table':
                    L = tb[(y * 96 // H) * 128 + x * 128 // W]
                else:
                    if per_point and i in point_cache:
                        L = point_cache[i]
                    else:
                        L = light_at(scene, phase, p[0], p[1], p[2], p[3], p[4], p[5])
                        terms += 32
                        point_cache[i] = L
                out_r[k], out_g[k], out_b[k] = p[6] * L[0], p[7] * L[1], p[8] * L[2]
                depth[k] = zb[k]
                continue
            a = (x + 0.5 - W / 2) / F
            dy = f[1] + a * r[1] - b * u[1]
            if dy < -1e-6:
                t = -e[1] / dy
                if t < scene['floor_far']:
                    wx = e[0] + (f[0] + a * r[0] - b * u[0]) * t
                    wz = e[2] + (f[2] + a * r[2] - b * u[2]) * t
                    if floor_tex is not None:
                        c = floor_tex(wx, wz)
                    else:
                        c = fa if (math.floor(wx) + math.floor(wz)) % 2 == 0 else fb
                    if light == 'world':
                        L = floor_light(fl, wx, wz)
                    elif light == 'table':
                        L = tb[(y * 96 // H) * 128 + x * 128 // W]
                    else:
                        L = light_at(scene, phase, wx, 0.0, wz, 0.0, 1.0, 0.0)
                        terms += 32
                    fade = min(1.0, t / scene['floor_far']) ** 2
                    out_r[k] = c[0] * L[0] * (1 - fade) + sl[0] * fade
                    out_g[k] = c[1] * L[1] * (1 - fade) + sl[1] * fade
                    out_b[k] = c[2] * L[2] * (1 - fade) + sl[2] * fade
                    depth[k] = t
                    continue
            sky_t = sky_of(f[0] + a * r[0] - b * u[0], dy, f[2] + a * r[2] - b * u[2])
            out_r[k] = st[0] + (sl[0] - st[0]) * sky_t
            out_g[k] = st[1] + (sl[1] - st[1]) * sky_t
            out_b[k] = st[2] + (sl[2] - st[2]) * sky_t
    if stats is not None:
        stats['dots_shaded'] = stats.get('dots_shaded', 0) + shaded
        stats['emitter_terms'] = stats.get('emitter_terms', 0) + terms
    return {'r': out_r, 'g': out_g, 'b': out_b, 'z': depth, 'id': ib, 'cam': cam}


# ---------------------------------------------------------------- over time, and the tone table

A_POINT = 90 / 256
A_SKY = 192 / 256


def temporal(hist, frame):
    """Photon's 'temporal' switch. hist is None the first time."""
    if hist is None:
        return {'r': frame['r'][:], 'g': frame['g'][:], 'b': frame['b'][:], 'z': frame['z'][:]}
    hr, hg, hb, hz = hist['r'], hist['g'], hist['b'], hist['z']
    fr, fg, fb, fz = frame['r'], frame['g'], frame['b'], frame['z']
    for k in range(W * H):
        z, pz = fz[k], hz[k]
        if z >= 1e29:
            a = A_SKY
        elif pz >= 1e29 or abs(z - pz) > 0.08 * pz:
            a = 1.0
        else:
            a = A_POINT
        hr[k] += (fr[k] - hr[k]) * a
        hg[k] += (fg[k] - hg[k]) * a
        hb[k] += (fb[k] - hb[k]) * a
        hz[k] = z
    return hist


TONE = [min(255, int(255 * ((v / 1024 * 1.25) / (1 + v / 1024 * 1.25)) ** (1 / 2.2) * 1.18 + 0.5))
        for v in range(8192)]


def tone(img):
    t = TONE
    out = bytearray(W * H * 3)
    r, g, b = img['r'], img['g'], img['b']
    for k in range(W * H):
        o = k * 3
        out[o] = t[min(8191, max(0, int(r[k] * 1024)))]
        out[o + 1] = t[min(8191, max(0, int(g[k] * 1024)))]
        out[o + 2] = t[min(8191, max(0, int(b[k] * 1024)))]
    return out


def psnr(a, b):
    """How alike two 8-bit pictures are (higher is closer; above 40 the eye sees no difference)."""
    se = 0
    for x, y in zip(a, b):
        d = x - y
        se += d * d
    if se == 0:
        return 99.0
    return 10 * math.log10(255 * 255 * len(a) / se)


def render(scene, cam, phase, light='world', **kw):
    """One whole frame the plain Photon way: geometry, colour, no history."""
    stats = {}
    geo = geometry(scene, cam, stats=stats)
    img = shade(scene, geo, phase, light=light, stats=stats, **kw)
    return img, stats
