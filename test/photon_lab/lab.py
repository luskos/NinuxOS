# The trials of the new ideas on the Python Photon (engine.py). Each trial returns its numbers and writes its
# pictures into out/. run.py runs them and writes RESULTS.md. Ideas: docs/ENGINE_IDEAS.md (numbers there = "idea N").
import math, random, struct, time
import engine as E
import png

W, H = E.W, E.H
OUT = 'out/'


def save(name, *imgs):
    if len(imgs) == 1:
        png.write_png(OUT + name, W, H, imgs[0])
    else:
        w, h, b = png.side_by_side(list(imgs), W, H)
        png.write_png(OUT + name, w, h, b)


def blank():
    n = W * H
    return {'r': [0.0] * n, 'g': [0.0] * n, 'b': [0.0] * n, 'z': [1e30] * n}


def sky_fill(scene, img, k, cam=None):
    y = k // W
    if cam is None:
        t = min(1.0, max(0.0, y / (H * 0.6)))
    else:
        d = E.ray(cam, k % W + 0.5, y + 0.5)
        t = E.sky_of(*d)
    st, sl = scene['sky_top'], scene['sky_low']
    img['r'][k] = st[0] + (sl[0] - st[0]) * t
    img['g'][k] = st[1] + (sl[1] - st[1]) * t
    img['b'][k] = st[2] + (sl[2] - st[2]) * t


def full(scene, cam, phase, light='world', stats=None):
    st = {} if stats is None else stats
    geo = E.geometry(scene, cam, stats=st)
    return E.shade(scene, geo, phase, light=light, stats=st)


# ====================================================================== 1. light: table / photon maps / true

def t_light(scene):
    """Idea 10. Photon's screen table is right only where it was baked; photon maps on the points and the
    floor are tied to the world, so the camera may move."""
    rows = []
    bake = E.camera(0.6, 0.35, 7.0)
    pics = []
    for dyaw in (0.0, 0.1, 0.3, 0.6):
        cam = E.camera(0.6 + dyaw, 0.35, 7.0)
        s_true, s_tab, s_world = {}, {}, {}
        ref = E.tone(full(scene, cam, 5, 'true', s_true))
        geo = E.geometry(scene, cam)
        tab = E.tone(E.shade(scene, geo, 5, light='table', bake_cam=bake, stats=s_tab))
        wor = E.tone(E.shade(scene, geo, 5, light='world', stats=s_world))
        rows.append({'yaw_off': dyaw, 'psnr_table': E.psnr(tab, ref), 'psnr_world': E.psnr(wor, ref),
                     'terms_true': s_true['emitter_terms']})
        if dyaw in (0.0, 0.3):
            pics += [ref, tab, wor]
    save('01_light_baked0.png', *pics[:3])
    save('01_light_moved.png', *pics[3:])
    mem_table = 128 * 96 * E.PHASES * 3
    mem_world = (len(scene['points']) + E.FLOOR_CELLS ** 2) * E.PHASES * 3
    return {'rows': rows, 'mem_table_values': mem_table, 'mem_world_values': mem_world}


# ====================================================================== 2. light per point, not per dot

def t_per_point(scene):
    """Idea 1/10. The light of a point is the same for every dot of its spot: reckon it once per point."""
    cam = E.camera(0.6, 0.35, 5.0)
    s_dot, s_pt = {}, {}
    geo = E.geometry(scene, cam)
    a = E.tone(E.shade(scene, geo, 7, light='true', stats=s_dot))
    b = E.tone(E.shade(scene, geo, 7, light='true', per_point=True, stats=s_pt))
    obj_dots = sum(1 for i in geo['id'] if i >= 0)
    spots = len(set(i for i in geo['id'] if i >= 0))
    return {'object_dots': obj_dots, 'points_seen': spots, 'terms_per_dot': s_dot['emitter_terms'],
            'terms_per_point': s_pt['emitter_terms'], 'psnr': E.psnr(a, b)}


# ====================================================================== 3. the T axis: tiles that did not change

def tile_signatures(geo, cam, phase):
    sig = {}
    cam_key = (round(cam['yaw'], 5), round(cam['pitch'], 5), round(cam['dist'], 5))
    tiles_x = (W + E.TILE - 1) // E.TILE
    tiles_y = (H + E.TILE - 1) // E.TILE
    for t in range(tiles_x * tiles_y):
        lst = geo['tile_spots'].get(t, [])
        sig[t] = hash((cam_key, phase, tuple((s[0], round(s[1], 2), round(s[2], 2)) for s in lst)))
    return sig


def t_static(scene, frames=32):
    """Idea 5. A tile whose spots, camera and light phase are those of the last frame is not drawn again."""
    out = {}
    for name, move in (('camera still', 0.0), ('camera turning', 0.015)):
        prev_sig, prev_img = None, None
        shaded = full_shaded = 0
        tested = full_tested = 0
        worst = 99.0
        for f in range(frames):
            cam = E.camera(0.6 + move * f, 0.35, 7.0)
            phase = f // 4                       # the lights step every 4th frame (125 ms at 32 a second)
            st = {}
            geo0 = E.geometry(scene, cam, stats={}, skip_tiles=set(range(100)))   # only binning
            sig = tile_signatures(geo0, cam, phase)
            skip = set(t for t in sig if prev_sig is not None and prev_sig.get(t) == sig[t])
            geo = E.geometry(scene, cam, stats=st, skip_tiles=skip)
            img = E.shade(scene, geo, phase, light='world', stats=st, skip_tiles=skip)
            if prev_img is not None:              # skipped tiles keep last frame's dots
                tiles_x = (W + E.TILE - 1) // E.TILE
                for k in range(W * H):
                    if ((k // W) // E.TILE) * tiles_x + (k % W) // E.TILE in skip:
                        for c in 'rgbz':
                            img[c][k] = prev_img[c][k]
            sf = {}
            ref = full(scene, cam, phase, 'world', sf)
            worst = min(worst, E.psnr(E.tone(img), E.tone(ref)))
            shaded += st.get('dots_shaded', 0)
            tested += st.get('disc_dots_tested', 0)
            full_shaded += sf['dots_shaded']
            full_tested += sf['disc_dots_tested']
            prev_sig, prev_img = sig, img
        out[name] = {'shaded_share': shaded / full_shaded, 'disc_share': tested / full_tested,
                     'worst_psnr_vs_full': worst}
    return out


# ====================================================================== 4. the fly-catcher: companies of photons

def splat(scene, cam, ids, zb, ib):
    pts = scene['points']
    for i in ids:
        p = pts[i]
        pr = E.project(cam, p[0], p[1], p[2])
        if pr is None:
            continue
        e = cam['eye']
        if p[3] * (p[0] - e[0]) + p[4] * (p[1] - e[1]) + p[5] * (p[2] - e[2]) > 0:
            continue
        x, y = int(pr[0]), int(pr[1])
        if 0 <= x < W and 0 <= y < H:
            k = y * W + x
            if pr[2] < zb[k]:
                zb[k] = pr[2]
                ib[k] = i


def t_flycatcher(frames=14, budget=4000):
    """Idea 2 (and the 'companies' of 14 Feb 2026). A dense cloud drawn as single dots, a fixed number of
    photons a frame: at random (as NPK2 did) or in companies - every point once before any point twice."""
    scene = E.make_scene(points_total=40000, spot_scale=0.0)
    cam = E.camera(0.6, 0.35, 7.0)
    n = len(scene['points'])
    zr, ir = [1e30] * (W * H), [-1] * (W * H)
    splat(scene, cam, range(n), zr, ir)
    ref_dots = sum(1 for i in ir if i >= 0)
    ref_img = E.tone(E.shade(scene, {'z': zr, 'id': ir, 'cam': cam}, 2))
    rnd = random.Random(7)
    order = list(range(n))
    rnd.shuffle(order)
    res = {}
    pics = []
    for name in ('random', 'companies'):
        zb, ib = [1e30] * (W * H), [-1] * (W * H)
        cov = []
        full_at = None
        for f in range(frames):
            if name == 'random':
                ids = [rnd.randrange(n) for _ in range(budget)]
            else:
                ids = [order[(f * budget + j) % n] for j in range(budget)]
            splat(scene, cam, ids, zb, ib)
            got = sum(1 for k in range(W * H) if ir[k] >= 0 and ib[k] == ir[k])
            c = got / ref_dots
            cov.append(round(c, 3))
            if full_at is None and c >= 0.99:
                full_at = f + 1
            if f == 3:
                pics.append(E.tone(E.shade(scene, {'z': zb, 'id': ib, 'cam': cam}, 2)))
        res[name] = {'coverage_by_frame': cov, 'frames_to_99': full_at}
    save('04_flycatcher_frame4.png', ref_img, *pics)
    res['points'] = n
    res['budget'] = budget
    return res


# ====================================================================== 5. the photorefractive layer: holes

def t_holes():
    """Idea 3. Too few points close up leave holes between spots; fill a dot from neighbours on both sides."""
    cam = E.camera(0.6, 0.30, 3.4)
    dense = E.make_scene(points_total=40000)
    sparse = E.make_scene(points_total=2500, spot_scale=0.55)
    gd = E.geometry(dense, cam)
    gs = E.geometry(sparse, cam)
    ref = E.tone(E.shade(dense, gd, 4))
    before = E.tone(E.shade(sparse, gs, 4))
    holes = sum(1 for k in range(W * H) if gd['id'][k] >= 0 and gs['id'][k] < 0)
    z, ids = gs['z'][:], gs['id'][:]
    filled = wrong = 0
    for k in range(W * H):
        if gs['id'][k] >= 0:
            continue
        x, y = k % W, k // W
        best = None
        for dx, dy in ((1, 0), (0, 1)):
            for reach in (1, 2):
                a = (x - dx * reach, y - dy * reach)
                b = (x + dx * reach, y + dy * reach)
                if not (0 <= a[0] < W and 0 <= b[0] < W and 0 <= a[1] < H and 0 <= b[1] < H):
                    continue
                ka, kb = a[1] * W + a[0], b[1] * W + b[0]
                ia, ib = gs['id'][ka], gs['id'][kb]
                if ia >= 0 and ib >= 0 and abs(gs['z'][ka] - gs['z'][kb]) < 0.06 * gs['z'][ka]:
                    best = ka if gs['z'][ka] <= gs['z'][kb] else kb
                    break
            if best is not None:
                break
        if best is not None:
            z[k], ids[k] = gs['z'][best], gs['id'][best]
            filled += 1
            if gd['id'][k] < 0:
                wrong += 1
    after = E.tone(E.shade(sparse, {'z': z, 'id': ids, 'cam': cam}, 4))
    left = sum(1 for k in range(W * H) if gd['id'][k] >= 0 and ids[k] < 0)
    save('05_holes.png', ref, before, after)
    return {'holes': holes, 'filled': filled, 'filled_wrongly': wrong, 'holes_left': left,
            'psnr_before': E.psnr(before, ref), 'psnr_after': E.psnr(after, ref)}


# ====================================================================== 6. half dots / our "DLSS" (SUB-GPU)

def reproject(scene, hist, cam_from, cam_to):
    """Every dot of the history moved to where it is seen from cam_to (nearest wins)."""
    out = blank()
    e = cam_from['eye']
    for k in range(W * H):
        z = hist['z'][k]
        if z >= 1e29:
            continue
        x, y = k % W, k // W
        d = E.ray(cam_from, x + 0.5, y + 0.5)
        pr = E.project(cam_to, e[0] + d[0] * z, e[1] + d[1] * z, e[2] + d[2] * z)
        if pr is None:
            continue
        nx, ny = int(pr[0]), int(pr[1])
        if 0 <= nx < W and 0 <= ny < H:
            k2 = ny * W + nx
            if pr[2] < out['z'][k2]:
                out['z'][k2] = pr[2]
                out['r'][k2], out['g'][k2], out['b'][k2] = hist['r'][k], hist['g'][k], hist['b'][k]
    return out


def is_sky(scene, cam, k):
    d = E.ray(cam, k % W + 0.5, k // W + 0.5)
    if d[1] >= -1e-6:
        return True
    return -cam['eye'][1] / d[1] >= scene['floor_far']


JITTER = ((0, 0), (1, 1), (1, 0), (0, 1))


def t_upscale(scene, frames=20, speed=0.02):
    """Idea 7. FULL: every dot. HALF: Photon's key 6 (one dot of four coloured, copied to four).
    QUARTER+HISTORY: one dot of four a frame, the four places taken in turn, the rest carried from the last
    frame by the camera (reprojection) - our own temporal upscaler, the 'SUB-GPU DLSS'."""
    hist = None
    prev_cam = None
    res = {'half': [], 'recon': []}
    work = {'full': 0, 'half': 0, 'recon': 0, 'reprojected': 0}
    pics = None
    for f in range(frames):
        cam = E.camera(0.6 + speed * f, 0.35, 7.0)
        phase = f // 4
        sf = {}
        ref = full(scene, cam, phase, 'world', sf)
        ref8 = E.tone(ref)
        work['full'] += sf['dots_shaded']
        # HALF
        sh = {}
        geo = E.geometry(scene, cam, stats=sh)
        img = E.shade(scene, geo, phase, sub=(0, 0), stats=sh)
        for y in range(0, H, 2):
            for x in range(0, W, 2):
                k = y * W + x
                for kk in (k + 1, k + W, k + W + 1):
                    if kk < W * H:
                        img['r'][kk], img['g'][kk], img['b'][kk] = img['r'][k], img['g'][k], img['b'][k]
        half8 = E.tone(img)
        work['half'] += sh['dots_shaded']
        # QUARTER + HISTORY
        jx, jy = JITTER[f % 4]
        sr = {}
        geo = E.geometry(scene, cam, sub=(jx, jy), stats=sr)
        fresh = E.shade(scene, geo, phase, sub=(jx, jy), stats=sr)
        work['recon'] += sr['dots_shaded']
        cur = reproject(scene, hist, prev_cam, cam) if hist is not None else blank()
        if hist is not None:
            work['reprojected'] += W * H
        for y in range(jy, H, 2):
            for x in range(jx, W, 2):
                k = y * W + x
                for c in 'rgbz':
                    cur[c][k] = fresh[c][k]
        for k in range(W * H):          # dots nobody gave: sky by formula, else the nearest fresh dot
            if cur['z'][k] >= 1e29 and cur['r'][k] == 0.0:
                if is_sky(scene, cam, k):
                    sky_fill(scene, cur, k, cam)
                else:
                    x, y = k % W, k // W
                    fx, fy = x - ((x - jx) % 2), y - ((y - jy) % 2)
                    fx, fy = max(0, min(W - 1, fx)), max(0, min(H - 1, fy))
                    kk = fy * W + fx
                    cur['r'][k], cur['g'][k], cur['b'][k] = fresh['r'][kk], fresh['g'][kk], fresh['b'][kk]
        rec8 = E.tone(cur)
        hist, prev_cam = cur, cam
        if f >= 4:
            res['half'].append(E.psnr(half8, ref8))
            res['recon'].append(E.psnr(rec8, ref8))
        if f == frames - 1:
            pics = (ref8, half8, rec8)
    save('06_upscale.png', *pics)
    return {'psnr_half_mean': sum(res['half']) / len(res['half']),
            'psnr_recon_mean': sum(res['recon']) / len(res['recon']),
            'psnr_recon_min': min(res['recon']),
            'shaded_full': work['full'], 'shaded_half': work['half'], 'shaded_recon': work['recon'],
            'reprojected': work['reprojected']}


def t_upscale_crisp(scene):
    """The same with the camera still and the lights still: does the history give back every detail?"""
    hist, prev_cam = None, None
    cam = E.camera(0.6, 0.35, 7.0)
    ref8 = E.tone(full(scene, cam, 0))
    vals = []
    for f in range(6):
        jx, jy = JITTER[f % 4]
        geo = E.geometry(scene, cam, sub=(jx, jy))
        fresh = E.shade(scene, geo, 0, sub=(jx, jy))
        cur = reproject(scene, hist, prev_cam, cam) if hist is not None else blank()
        for y in range(jy, H, 2):
            for x in range(jx, W, 2):
                k = y * W + x
                for c in 'rgbz':
                    cur[c][k] = fresh[c][k]
        for k in range(W * H):
            if cur['z'][k] >= 1e29 and cur['r'][k] == 0.0:
                if is_sky(scene, cam, k):
                    sky_fill(scene, cur, k, cam)
        hist, prev_cam = cur, cam
        vals.append(round(E.psnr(E.tone(cur), ref8), 1))
    return {'psnr_by_frame': vals}


# ====================================================================== 7. the 25th frame

def t_framegen(scene, step=0.04):
    """Idea 4. Frames 0 and 2 are rendered; frame 1 is made from them by moving their dots to its camera."""
    c0, c1, c2 = (E.camera(0.6 + step * i, 0.35, 7.0) for i in range(3))
    f0, f1, f2 = (full(scene, c, 1) for c in (c0, c1, c2))
    t1 = E.tone(f1)
    rep = E.tone(f0)
    a = reproject(scene, f0, c0, c1)
    extra = blank()
    for k in range(W * H):
        if a['z'][k] >= 1e29:
            if is_sky(scene, c1, k):
                sky_fill(scene, a, k, c1)
                a['z'][k] = 1e30 - 1
    extrap = E.tone(a)
    b = reproject(scene, f2, c2, c1)
    holes = 0
    for k in range(W * H):
        if a['z'][k] >= 1e29 and a['r'][k] == 0.0:
            holes += 1
            if b['z'][k] < 1e29:
                a['r'][k], a['g'][k], a['b'][k] = b['r'][k], b['g'][k], b['b'][k]
    inter = E.tone(a)
    save('07_framegen.png', t1, extrap, inter)
    return {'psnr_repeat_last': E.psnr(rep, t1), 'psnr_from_one_frame': E.psnr(extrap, t1),
            'psnr_from_two_frames': E.psnr(inter, t1), 'holes_after_first': holes}


# ====================================================================== 8. half floats

def half(v):
    return struct.unpack('e', struct.pack('e', v))[0]


def t_fp16(scene):
    """Idea 9. The colour reckoned in 16-bit floats (what the Intel chip does twice as fast)."""
    cam = E.camera(0.6, 0.35, 7.0)
    img = full(scene, cam, 9)
    a = E.tone(img)
    q = {c: [half(v) for v in img[c]] for c in 'rgb'}
    b = E.tone(q)
    q8 = {c: [round(v * 32) / 32 for v in img[c]] for c in 'rgb'}   # light with only 8 bits of a unit, for contrast
    c8 = E.tone(q8)
    save('08_fp16.png', a, b, c8)
    return {'psnr_half_float': E.psnr(b, a), 'psnr_coarse_5bit': E.psnr(c8, a)}


# ====================================================================== 9. supern3

def blur_sep(src, w, h, radius):
    sigma = radius / 3.0
    ker = [math.exp(-(i * i) / (2 * sigma * sigma)) for i in range(-radius, radius + 1)]
    s = sum(ker)
    ker = [k / s for k in ker]
    tmp = [0.0] * (w * h)
    out = [0.0] * (w * h)
    for y in range(h):
        row = y * w
        for x in range(w):
            acc = 0.0
            for j, kv in enumerate(ker):
                xx = min(w - 1, max(0, x + j - radius))
                acc += src[row + xx] * kv
            tmp[row + x] = acc
    for y in range(h):
        for x in range(w):
            acc = 0.0
            for j, kv in enumerate(ker):
                yy = min(h - 1, max(0, y + j - radius))
                acc += tmp[yy * w + x] * kv
            out[y * w + x] = acc
    return out


def blur_full2d(src, w, h, radius):
    sigma = radius / 3.0
    taps = [(dx, dy, math.exp(-(dx * dx + dy * dy) / (2 * sigma * sigma)))
            for dy in range(-radius, radius + 1) for dx in range(-radius, radius + 1)]
    s = sum(t[2] for t in taps)
    out = [0.0] * (w * h)
    for y in range(h):
        for x in range(w):
            acc = 0.0
            for dx, dy, kv in taps:
                xx = min(w - 1, max(0, x + dx))
                yy = min(h - 1, max(0, y + dy))
                acc += src[yy * w + xx] * kv
            out[y * w + x] = acc / s
    return out


def blur_small(src, w, h, radius):
    """Blur a quarter-size copy (radius / 4), then stretch it back - what a cheap bloom does."""
    sw, sh = w // 4, h // 4
    small = [sum(src[(y * 4 + j) * w + x * 4 + i] for j in range(4) for i in range(4)) / 16
             for y in range(sh) for x in range(sw)]
    b = blur_sep(small, sw, sh, max(1, radius // 4))
    out = [0.0] * (w * h)
    for y in range(h):
        fy = min(sh - 1.001, max(0.0, (y + 0.5) / 4 - 0.5))
        y0 = int(fy)
        ay = fy - y0
        for x in range(w):
            fx = min(sw - 1.001, max(0.0, (x + 0.5) / 4 - 0.5))
            x0 = int(fx)
            ax = fx - x0
            k = y0 * sw + x0
            out[y * w + x] = ((b[k] * (1 - ax) + b[k + 1] * ax) * (1 - ay) +
                              (b[k + sw] * (1 - ax) + b[k + sw + 1] * ax) * ay)
    return out


def supern3(rgb8, blur, threshold=0.55, bloom=0.20, vibrance=0.30, super_boost=0.35, shadow_boost=1.15,
            phase_strength=0.05, sharpness=20.0):
    """The order of supern3 (Feb 2026): bloom, shadows, vibrance, sharpness, phase, super boost, threshold.
    The blur is the same for bloom and sharpness, so it is made once."""
    n = W * H
    ch = [[rgb8[k * 3 + c] / 255 for k in range(n)] for c in range(3)]
    bl = [blur(ch[c], W, H, 10) for c in range(3)]
    out = bytearray(n * 3)
    for k in range(n):
        r, g, b = (min(1.0, ch[c][k] + bl[c][k] * bloom) for c in range(3))
        i = (r + g + b) / 3
        if i < 0.2:
            r, g, b = r * shadow_boost, g * shadow_boost, b * shadow_boost
        mx = max(r, g, b)
        vm = vibrance * (1 - (mx - i))
        r, g, b = r + (r - i) * vm, g + (g - i) * vm, b + (b - i) * vm
        s = sharpness / 100
        r, g, b = r + (r - bl[0][k]) * s, g + (g - bl[1][k]) * s, b + (b - bl[2][k]) * s
        tp = 2 * math.pi
        r += math.sin(r * tp) * phase_strength
        g += math.sin(g * tp) * phase_strength
        b += math.sin(b * tp) * phase_strength
        i = (r + g + b) / 3
        r, g, b = r + i * super_boost, g + i * super_boost, b + i * super_boost
        i = (r + g + b) / 3
        fac = 1 / (1 + math.exp(-4 * (i - threshold)))
        out[k * 3] = int(min(1.0, max(0.0, r * fac)) * 255 + 0.5)
        out[k * 3 + 1] = int(min(1.0, max(0.0, g * fac)) * 255 + 0.5)
        out[k * 3 + 2] = int(min(1.0, max(0.0, b * fac)) * 255 + 0.5)
    return out


def t_supern3(scene):
    """Idea 13. supern3 as the last layer of Photon - and what its blur costs three ways."""
    cam = E.camera(0.6, 0.35, 7.0)
    base = E.tone(full(scene, cam, 6))
    t0 = time.perf_counter()
    a = supern3(base, blur_full2d)
    t_full = time.perf_counter() - t0
    t0 = time.perf_counter()
    b = supern3(base, blur_sep)
    t_sep = time.perf_counter() - t0
    t0 = time.perf_counter()
    c = supern3(base, blur_small)
    t_small = time.perf_counter() - t0
    d = supern3(base, blur_small, threshold=0.42, bloom=0.12, vibrance=0.35, super_boost=0.0, shadow_boost=1.15,
                phase_strength=0.03, sharpness=25.0)
    save('09_supern3.png', base, a, d)
    return {'taps_full_2d': 21 * 21, 'taps_separable': 42, 'taps_quarter_size': round(42 / 16 + 4, 1),
            'psnr_separable_vs_2d': E.psnr(b, a), 'psnr_quarter_vs_2d': E.psnr(c, a),
            'python_seconds': {'2d': round(t_full, 1), 'separable': round(t_sep, 1), 'quarter': round(t_small, 1)}}


# ====================================================================== 10. a live RGBATW texture

TEX = 64
TEX_SPAN = 16.0
VARIANTS = [((0.72, 0.72, 0.68), (0.32, 0.33, 0.37)),     # W=0 grey stone
            ((0.80, 0.55, 0.25), (0.45, 0.25, 0.10)),     # W=1 autumn
            ((0.35, 0.65, 0.35), (0.15, 0.35, 0.15))]     # W=2 grass
MUD = (0.28, 0.20, 0.12)


def t_live_texture(scene, frames=24):
    """Idea 6. The floor is a texture with R G B A T W: W picks a variant, T is wetness that a falling ball
    sets and that dries by itself - a tiny 'shader' run on 64 x 64 texels, not on every dot of the screen."""
    T = [0] * (TEX * TEX)
    Wv = [0] * (TEX * TEX)
    for j in range(TEX):
        for i in range(TEX):
            if i > 40:
                Wv[j * TEX + i] = 1
            elif j > 44:
                Wv[j * TEX + i] = 2
    hits = {2: (1.6, 1.8), 10: (-1.5, 2.6), 16: (2.4, 1.0)}
    cam = E.camera(0.6, 0.55, 8.0)
    pics = []
    texel_work = 0
    floor_dots = 0

    def tex(wx, wz):
        i = int((wx + TEX_SPAN / 2) / TEX_SPAN * TEX)
        j = int((wz + TEX_SPAN / 2) / TEX_SPAN * TEX)
        if not (0 <= i < TEX and 0 <= j < TEX):
            return VARIANTS[0][(math.floor(wx) + math.floor(wz)) % 2]
        k = j * TEX + i
        v = VARIANTS[Wv[k]][(math.floor(wx) + math.floor(wz)) % 2]
        a = T[k] / 255
        return (v[0] * (1 - a) + MUD[0] * a, v[1] * (1 - a) + MUD[1] * a, v[2] * (1 - a) + MUD[2] * a)

    for f in range(frames):
        if f in hits:
            hx, hz = hits[f]
            ci = int((hx + TEX_SPAN / 2) / TEX_SPAN * TEX)
            cj = int((hz + TEX_SPAN / 2) / TEX_SPAN * TEX)
            for j in range(cj - 6, cj + 7):
                for i in range(ci - 6, ci + 7):
                    if 0 <= i < TEX and 0 <= j < TEX:
                        d = math.hypot(i - ci, j - cj)
                        if d <= 6:
                            T[j * TEX + i] = max(T[j * TEX + i], int(255 * (1 - d / 7)))
        for k in range(TEX * TEX):              # the live texel shader: it dries
            if T[k]:
                T[k] = max(0, T[k] - 8)
        texel_work += TEX * TEX
        if f in (3, 11, 23):
            geo = E.geometry(scene, cam)
            img = E.shade(scene, geo, 2, floor_tex=tex)
            floor_dots = sum(1 for k in range(W * H) if geo['id'][k] < 0 and img['z'][k] < 1e29)
            pics.append(E.tone(img))
    save('10_live_texture.png', *pics)
    return {'texels_updated_per_frame': TEX * TEX, 'floor_dots_on_screen': floor_dots,
            'variants_in_W': len(VARIANTS), 'extra_memory_for_variants': '2 bits a texel (an index)'}


# ====================================================================== 11. collisions in three projections

def t_collision(counts=(200, 1000), grid=64, box=10.0, seed=3):
    """Idea 8. Every ball leaves a trace in XY, XZ and YZ; two balls are candidates only if they share a cell in
    all three. Compared with testing every pair, and with a plain 3D grid."""
    rnd = random.Random(seed)
    out = {}
    for n in counts:
        balls = [(rnd.uniform(0, box), rnd.uniform(0, box), rnd.uniform(0, box), rnd.uniform(0.05, 0.18))
                 for _ in range(n)]

        def touch(a, b):
            dx, dy, dz = a[0] - b[0], a[1] - b[1], a[2] - b[2]
            return dx * dx + dy * dy + dz * dz <= (a[3] + b[3]) ** 2

        t0 = time.perf_counter()
        truth = set((i, j) for i in range(n) for j in range(i + 1, n) if touch(balls[i], balls[j]))
        t_brute = time.perf_counter() - t0
        cell = box / grid

        t0 = time.perf_counter()
        stamps = 0
        pair_sets = []
        for ax, ay in ((0, 1), (0, 2), (1, 2)):
            cells = {}
            for i, b in enumerate(balls):
                for cx in range(int((b[ax] - b[3]) / cell), int((b[ax] + b[3]) / cell) + 1):
                    for cy in range(int((b[ay] - b[3]) / cell), int((b[ay] + b[3]) / cell) + 1):
                        cells.setdefault((cx, cy), []).append(i)
                        stamps += 1
            ps = set()
            for lst in cells.values():
                for a in range(len(lst)):
                    for b in range(a + 1, len(lst)):
                        ps.add((lst[a], lst[b]) if lst[a] < lst[b] else (lst[b], lst[a]))
            pair_sets.append(ps)
        cand = pair_sets[0] & pair_sets[1] & pair_sets[2]
        found = set(p for p in cand if touch(balls[p[0]], balls[p[1]]))
        t_proj = time.perf_counter() - t0

        t0 = time.perf_counter()
        c3 = 2 * 0.18
        cells = {}
        for i, b in enumerate(balls):
            cells.setdefault((int(b[0] / c3), int(b[1] / c3), int(b[2] / c3)), []).append(i)
        cand3 = 0
        found3 = set()
        for (cx, cy, cz), lst in cells.items():
            for ox in (-1, 0, 1):
                for oy in (-1, 0, 1):
                    for oz in (-1, 0, 1):
                        for j in cells.get((cx + ox, cy + oy, cz + oz), ()):
                            for i in lst:
                                if i < j:
                                    cand3 += 1
                                    if touch(balls[i], balls[j]):
                                        found3.add((i, j))
        t_3d = time.perf_counter() - t0
        out[n] = {'touching_pairs': len(truth), 'pair_tests_brute': n * (n - 1) // 2,
                  'projection_stamps': stamps, 'projection_candidates': len(cand),
                  'projection_missed': len(truth - found), 'grid3d_candidates': cand3,
                  'grid3d_missed': len(truth - found3),
                  'python_ms': {'brute': round(t_brute * 1000), 'projections': round(t_proj * 1000),
                                'grid3d': round(t_3d * 1000)}}
    return out


# ====================================================================== 12. the cost does not follow the mesh

def torus_mesh(nu, nv, R=1.2, r=0.45):
    tris = []

    def p(i, j):
        u, v = 2 * math.pi * i / nu, 2 * math.pi * j / nv
        return ((R + r * math.cos(v)) * math.cos(u), 1.0 + r * math.sin(v), (R + r * math.cos(v)) * math.sin(u))
    for i in range(nu):
        for j in range(nv):
            a, b, c, d = p(i, j), p(i + 1, j), p(i + 1, j + 1), p(i, j + 1)
            tris.append((a, b, c))
            tris.append((a, c, d))
    return tris


def mesh_to_points(tris, n, colour=(0.85, 0.55, 0.25), seed=5):
    """The 'constructor': triangles in, a cloud of n points out, as many on a triangle as its area."""
    areas = []
    acc = 0.0
    for a, b, c in tris:
        cr = E.cross(E.sub(b, a), E.sub(c, a))
        acc += 0.5 * math.sqrt(E.dot(cr, cr))
        areas.append(acc)
    rnd = random.Random(seed)
    pts = []
    import bisect
    size = math.sqrt(acc / n) * 0.8
    for _ in range(n):
        t = bisect.bisect_left(areas, rnd.random() * acc)
        a, b, c = tris[min(t, len(tris) - 1)]
        u, v = rnd.random(), rnd.random()
        if u + v > 1:
            u, v = 1 - u, 1 - v
        q = tuple(a[i] + (b[i] - a[i]) * u + (c[i] - a[i]) * v for i in range(3))
        nrm = E.norm(E.cross(E.sub(b, a), E.sub(c, a)))
        centre = (q[0] * 1.2 / max(1e-6, math.hypot(q[0], q[2])), 1.0, q[2] * 1.2 / max(1e-6, math.hypot(q[0], q[2])))
        if E.dot(nrm, E.sub(q, centre)) < 0:
            nrm = (-nrm[0], -nrm[1], -nrm[2])
        pts.append((q[0], q[1], q[2], nrm[0], nrm[1], nrm[2], colour[0], colour[1], colour[2], size))
    return pts


def t_complexity(points=12000):
    """Idea 1. The same torus made of 2 thousand, 20 thousand and 200 thousand triangles, turned into the same
    number of points once (at the build): the frame then costs the same whatever the mesh was."""
    rows = []
    pics = []
    cam = E.camera(0.3, 0.7, 4.2, target=(0.0, 1.0, 0.0))
    for nu, nv in ((40, 25), (125, 80), (400, 250)):
        tris = torus_mesh(nu, nv)
        t0 = time.perf_counter()
        pts = mesh_to_points(tris, points)
        t_build = time.perf_counter() - t0
        sc = E.make_scene(points_total=10)
        sc['points'] = pts
        st = {}
        geo = E.geometry(sc, cam, stats=st)
        img = E.shade(sc, geo, 3, stats=st)
        pics.append(E.tone(img))
        rows.append({'triangles': len(tris), 'build_seconds': round(t_build, 2),
                     'frame_disc_tests': st['disc_dots_tested'], 'frame_dots_shaded': st['dots_shaded'],
                     'frame_points': st['points_projected']})
    save('12_complexity.png', *pics)
    return rows


# ====================================================================== 5b. soft spots (no scales up close)

def soft_render(scene, cam, phase, grow=1.6, tol=0.05, stats=None):
    """Two passes over the spots: the nearest depth first; then every spot near that depth adds its colour,
    weighted by how near the dot is to the spot's centre. Spots are drawn a little larger (grow)."""
    pts = scene['points']
    pl = E.baked_points(scene, phase)
    n = W * H
    zb = [1e30] * n
    spots = []
    e = cam['eye']
    for i, p in enumerate(pts):
        if p[3] * (p[0] - e[0]) + p[4] * (p[1] - e[1]) + p[5] * (p[2] - e[2]) > 0:
            continue
        pr = E.project(cam, p[0], p[1], p[2])
        if pr is None:
            continue
        rad = p[9] * E.F / pr[2] * grow
        spots.append((i, pr[0], pr[1], pr[2], rad))
    tested = 0
    for i, sx, sy, zc, rad in spots:
        r2 = max(rad, 0.7) ** 2
        for y in range(max(0, int(sy - rad)), min(H - 1, int(sy + rad)) + 1):
            for x in range(max(0, int(sx - rad)), min(W - 1, int(sx + rad)) + 1):
                tested += 1
                if (x + 0.5 - sx) ** 2 + (y + 0.5 - sy) ** 2 <= r2 and zc < zb[y * W + x]:
                    zb[y * W + x] = zc
    ar, ag, ab, aw = [0.0] * n, [0.0] * n, [0.0] * n, [0.0] * n
    for i, sx, sy, zc, rad in spots:
        r2 = max(rad, 0.7) ** 2
        p = pts[i]
        L = pl[i]
        cr, cg, cb = p[6] * L[0], p[7] * L[1], p[8] * L[2]
        for y in range(max(0, int(sy - rad)), min(H - 1, int(sy + rad)) + 1):
            for x in range(max(0, int(sx - rad)), min(W - 1, int(sx + rad)) + 1):
                tested += 1
                d2 = (x + 0.5 - sx) ** 2 + (y + 0.5 - sy) ** 2
                k = y * W + x
                if d2 <= r2 and zc <= zb[k] * (1 + tol):
                    w = 1.0 - d2 / r2 + 0.02
                    ar[k] += cr * w
                    ag[k] += cg * w
                    ab[k] += cb * w
                    aw[k] += w
    ids = [0 if aw[k] > 0 else -1 for k in range(n)]
    img = E.shade(scene, {'z': zb, 'id': [-1] * n, 'cam': cam}, phase)   # floor and sky
    for k in range(n):
        if aw[k] > 0:
            img['r'][k], img['g'][k], img['b'][k] = ar[k] / aw[k], ag[k] / aw[k], ab[k] / aw[k]
    if stats is not None:
        stats['disc_dots_tested'] = tested
    return img


def t_soft():
    """Up close with few points: hard spots (Photon now), hard spots with holes filled, soft spots."""
    cam = E.camera(0.6, 0.30, 3.4)
    dense = E.make_scene(points_total=40000)
    sparse = E.make_scene(points_total=2500, spot_scale=0.55)
    ref = E.tone(E.shade(dense, E.geometry(dense, cam), 4))
    s_hard, s_soft = {}, {}
    hard = E.tone(E.shade(sparse, E.geometry(sparse, cam, stats=s_hard), 4))
    soft = E.tone(soft_render(sparse, cam, 4, grow=1.2, stats=s_soft))
    gd = E.geometry(dense, cam)
    inside = [k for k in range(W * H) if gd['id'][k] >= 0]

    def ps(img):
        return E.psnr(bytes(v for k in inside for v in ref[k * 3:k * 3 + 3]),
                      bytes(v for k in inside for v in img[k * 3:k * 3 + 3]))
    save('05b_soft.png', ref, hard, soft)
    return {'psnr_hard': E.psnr(hard, ref), 'psnr_soft': E.psnr(soft, ref),
            'psnr_inside_bodies_hard': ps(hard), 'psnr_inside_bodies_soft': ps(soft),
            'disc_tests_hard': s_hard['disc_dots_tested'], 'disc_tests_soft': s_soft['disc_dots_tested']}


# ====================================================================== 6b. our upscaler done the right way

def dot_world(scene, cam, geo, k):
    """Where in the world dot k is: its spot's depth, else the floor, else None (sky)."""
    x, y = k % W + 0.5, k // W + 0.5
    if geo['id'][k] >= 0:
        return E.world_of(cam, x, y, geo['z'][k])
    d = E.ray(cam, x, y)
    if d[1] < -1e-6:
        t = -cam['eye'][1] / d[1]
        if t < scene['floor_far']:
            e = cam['eye']
            return (e[0] + d[0] * t, 0.0, e[2] + d[2] * t)
    return None


def t_upscale2(scene, frames=20, speed=0.02, clamp=True, still_light=False, tag=''):
    """QUARTER+HISTORY, backward: the geometry is drawn at every dot (as Photon's 'half' key does too); only
    a quarter of the dots is coloured a frame. Every other dot asks where it was in the last frame and takes
    the colour from there if the depth agrees (else from the nearest fresh dot). clamp: the old colour may not
    leave the range of the fresh dots around it (so moving lights do not leave trails)."""
    hist = None
    prev_cam = None
    res = []
    shaded = full_shaded = 0
    pics = None
    for f in range(frames):
        cam = E.camera(0.6 + speed * f, 0.35, 7.0)
        phase = 0 if still_light else f // 4
        sf = {}
        ref8 = E.tone(full(scene, cam, phase, 'world', sf))
        full_shaded += sf['dots_shaded']
        jx, jy = JITTER[f % 4]
        st = {}
        geo = E.geometry(scene, cam, stats=st)
        fresh = E.shade(scene, geo, phase, sub=(jx, jy), stats=st)
        shaded += st['dots_shaded']
        cur = blank()
        for k in range(W * H):
            x, y = k % W, k // W
            if x % 2 == jx and y % 2 == jy:
                for c in 'rgb':
                    cur[c][k] = fresh[c][k]
                cur['z'][k] = geo['z'][k] if geo['id'][k] >= 0 else fresh['z'][k]
                continue
            wp = dot_world(scene, cam, geo, k)
            if wp is None:
                sky_fill(scene, cur, k, cam)
                continue
            fx = min(W - 1, max(0, x - ((x - jx) % 2)))
            fy = min(H - 1, max(0, y - ((y - jy) % 2)))
            kf = fy * W + fx
            took = False
            if hist is not None:
                pr = E.project(prev_cam, *wp)
                if pr is not None:
                    px, py = int(pr[0]), int(pr[1])
                    if 0 <= px < W and 0 <= py < H:
                        kp = py * W + px
                        hz = hist['z'][kp]
                        if hz < 1e29 and abs(hz - pr[2]) < 0.04 * pr[2]:
                            r, g, b = hist['r'][kp], hist['g'][kp], hist['b'][kp]
                            if clamp:
                                nb = []
                                for ox in (-1, 1):
                                    for oy in (-1, 1):
                                        xx = fx + (0 if ox < 0 else 2)
                                        yy = fy + (0 if oy < 0 else 2)
                                        if 0 <= xx < W and 0 <= yy < H:
                                            nb.append(yy * W + xx)
                                lo = [min(fresh[c][q] for q in nb) for c in 'rgb']
                                hi = [max(fresh[c][q] for q in nb) for c in 'rgb']
                                pad = 0.04
                                r = min(hi[0] + pad, max(lo[0] - pad, r))
                                g = min(hi[1] + pad, max(lo[1] - pad, g))
                                b = min(hi[2] + pad, max(lo[2] - pad, b))
                            cur['r'][k], cur['g'][k], cur['b'][k] = r, g, b
                            took = True
            if not took:
                cur['r'][k], cur['g'][k], cur['b'][k] = fresh['r'][kf], fresh['g'][kf], fresh['b'][kf]
            cur['z'][k] = geo['z'][k] if geo['id'][k] >= 0 else E.dot(E.sub(wp, cam['eye']), cam['f'])
        hist, prev_cam = cur, cam
        rec8 = E.tone(cur)
        if f >= 4:
            res.append(E.psnr(rec8, ref8))
        if f == frames - 1:
            pics = (ref8, rec8)
    save('06b_upscale_backward%s%s.png' % ('' if clamp else '_noclamp', tag), *pics)
    return {'psnr_mean': sum(res) / len(res), 'psnr_min': min(res), 'shaded_share': shaded / full_shaded}


def t_upscale2_noclamp(scene):
    return t_upscale2(scene, clamp=False)


# ====================================================================== 7b. the 25th frame, done backward

def t_framegen2(scene, step=0.04):
    """Frame 1 between rendered frames 0 and 2. Its geometry is drawn (cheap), its colour is not: every dot
    takes the colour from frame 0 or 2, where the depth agrees; nothing is shaded."""
    c0, c1, c2 = (E.camera(0.6 + step * i, 0.35, 7.0) for i in range(3))
    f0, f1, f2 = (full(scene, c, 1) for c in (c0, c1, c2))
    t1 = E.tone(f1)
    geo = E.geometry(scene, c1)
    out = blank()
    miss = 0
    for k in range(W * H):
        wp = dot_world(scene, c1, geo, k)
        if wp is None:
            sky_fill(scene, out, k, c1)
            continue
        got = []
        for src, cs in ((f0, c0), (f2, c2)):
            pr = E.project(cs, *wp)
            if pr is None:
                continue
            px, py = int(pr[0]), int(pr[1])
            if 0 <= px < W and 0 <= py < H:
                kp = py * W + px
                if abs(src['z'][kp] - pr[2]) < 0.04 * pr[2]:
                    got.append((src['r'][kp], src['g'][kp], src['b'][kp]))
        if got:
            out['r'][k] = sum(g[0] for g in got) / len(got)
            out['g'][k] = sum(g[1] for g in got) / len(got)
            out['b'][k] = sum(g[2] for g in got) / len(got)
        else:
            miss += 1
    inter = E.tone(out)
    save('07b_framegen_backward.png', t1, inter)
    return {'psnr_from_two_frames': E.psnr(inter, t1), 'dots_without_colour': miss}


# ====================================================================== 6c. colour lives on the photon, shaded in companies

def t_point_companies(scene, frames=20, speed=0.02, companies=4):
    """The light of a point is worked out (truly, all 32 emitters) for one company of the points a frame and
    kept on the point; a point seen for the first time is worked out at once. Moving the camera moves nothing
    on the point, so nothing is resampled. The floor uses its photon map. Reference: every point every frame."""
    pts = scene['points']
    cache = {}
    terms = ref_terms = 0
    res = []
    pics = None
    for f in range(frames):
        cam = E.camera(0.6 + speed * f, 0.35, 7.0)
        phase = f // 4
        geo = E.geometry(scene, cam)
        seen = set(i for i in geo['id'] if i >= 0)
        ref_terms += 32 * len(seen)
        for i in seen:
            if i not in cache or i % companies == f % companies:
                p = pts[i]
                cache[i] = E.light_at(scene, phase, p[0], p[1], p[2], p[3], p[4], p[5])
                terms += 32
        img = E.shade(scene, geo, phase, light='world')
        ref = E.shade(scene, geo, phase, light='world')
        for k in range(W * H):
            i = geo['id'][k]
            if i >= 0:
                p = pts[i]
                L = cache[i]
                img['r'][k], img['g'][k], img['b'][k] = p[6] * L[0], p[7] * L[1], p[8] * L[2]
                L = E.baked_points(scene, phase)[i]          # the same true light, worked out every frame
                ref['r'][k], ref['g'][k], ref['b'][k] = p[6] * L[0], p[7] * L[1], p[8] * L[2]
        a, b = E.tone(img), E.tone(ref)
        if f >= 1:
            res.append(E.psnr(a, b))
        if f == frames - 1:
            pics = (b, a)
    save('06c_point_companies.png', *pics)
    return {'psnr_mean': sum(res) / len(res), 'psnr_min': min(res), 'emitter_terms_share': terms / ref_terms}
