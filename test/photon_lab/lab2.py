# The owner's two answers to lab.py (14 October 2026): a meter of how far the shown frame is from a True Frame
# (with a frame equaliser), and the fish-eye buffer around the camera.
import math
import engine as E
from lab import W, H, blank, save, full, sky_fill, dot_world


# ====================================================================== 14. the meter: how far from a True Frame

def meter(scene, cam, phase, shown8, f, step=8):
    """A true picture of one dot in 64 (a different one each frame) and how far the shown frame is from it."""
    o = f % (step * step)
    ox, oy = o % step, o // step
    st = {}
    g = E.geometry(scene, cam, sub=(ox, oy, step), stats=st)
    t = E.shade(scene, g, phase, sub=(ox, oy, step), stats=st)
    t8 = E.tone(t)
    idx = [y * W + x for y in range(oy, H, step) for x in range(ox, W, step)]
    a = bytes(v for k in idx for v in t8[k * 3:k * 3 + 3])
    b = bytes(v for k in idx for v in shown8[k * 3:k * 3 + 3])
    return E.psnr(a, b), idx, t, st


def equalize(img, idx, truth):
    """The frame equaliser: in every tile the colours are scaled so that the sampled dots agree with the truth
    on average."""
    tiles_x = (W + E.TILE - 1) // E.TILE
    sums = {}
    for k in idx:
        t = ((k // W) // E.TILE) * tiles_x + (k % W) // E.TILE
        s = sums.setdefault(t, [0.0] * 6)
        for c, ch in enumerate('rgb'):
            s[c] += truth[ch][k]
            s[c + 3] += img[ch][k]
    gain = {t: [(s[c] + 1e-3) / (s[c + 3] + 1e-3) for c in range(3)] for t, s in sums.items()}
    for k in range(W * H):
        t = ((k // W) // E.TILE) * tiles_x + (k % W) // E.TILE
        if t in gain:
            g = gain[t]
            img['r'][k] *= min(2.0, max(0.5, g[0]))
            img['g'][k] *= min(2.0, max(0.5, g[1]))
            img['b'][k] *= min(2.0, max(0.5, g[2]))


def t_meter(scene, frames=32, speed=0.02, companies=4):
    """Colour on the photon in companies (lab 6c), watched by the meter: below the threshold the frame is
    replaced by a True Frame (every visible point worked out); or the equaliser corrects it from the samples."""
    pts = scene['points']
    out = {}
    for name, thr, eq in (('companies alone', None, False), ('meter 40 dB', 40, False),
                          ('equaliser', None, True), ('equaliser + meter 40', 40, True),
                          ('meter on points 40 dB', 40, 'points')):
        cache = {}
        terms = ref_terms = 0
        true_frames = 0
        acts, ests = [], []
        for f in range(frames):
            cam = E.camera(0.6 + speed * f, 0.35, 7.0)
            phase = f // 4
            geo = E.geometry(scene, cam)
            seen = set(i for i in geo['id'] if i >= 0)
            ref_terms += 32 * len(seen)

            def build():
                img = E.shade(scene, geo, phase, light='world')
                for k in range(W * H):
                    i = geo['id'][k]
                    if i >= 0:
                        p, L = pts[i], cache[i]
                        img['r'][k], img['g'][k], img['b'][k] = p[6] * L[0], p[7] * L[1], p[8] * L[2]
                return img
            for i in seen:
                if i not in cache or i % companies == f % companies:
                    cache[i] = E.baked_points(scene, phase)[i]
                    terms += 32
            img = build()
            if eq == 'points':
                # the meter on the photons themselves: one visible point in 64 worked out truly and compared
                sample = sorted(seen)[f % 64::64]
                se, cnt = 0.0, 0
                for i in sample:
                    tL, cL = E.baked_points(scene, phase)[i], cache[i]
                    p = pts[i]
                    for c in range(3):
                        a = E.TONE[min(8191, int(p[6 + c] * tL[c] * 1024))]
                        b = E.TONE[min(8191, int(p[6 + c] * cL[c] * 1024))]
                        se += (a - b) ** 2
                        cnt += 1
                    terms += 32
                est = 99.0 if se == 0 else 10 * math.log10(255 * 255 * cnt / se)
                ests.append(est)
                if est < thr:
                    for i in seen:
                        cache[i] = E.baked_points(scene, phase)[i]
                    terms += 32 * len(seen)
                    true_frames += 1
                    img = build()
            elif thr is not None or eq:
                est, idx, truth, st = meter(scene, cam, phase, E.tone(img), f)
                terms += 32 * len(idx)               # the samples, counted as truly lit dots
                if eq:
                    equalize(img, idx, truth)
                    est = meter(scene, cam, phase, E.tone(img), f + 32)[0]   # judged on other dots
                    terms += 32 * len(idx)
                ests.append(est)
                if thr is not None and est < thr:
                    for i in seen:
                        cache[i] = E.baked_points(scene, phase)[i]
                    terms += 32 * len(seen)
                    true_frames += 1
                    img = build()
            ref = E.tone(E.shade(scene, geo, phase, light='world'))
            if f >= 1:
                acts.append(E.psnr(E.tone(img), ref))
        r = {'psnr_mean': round(sum(acts) / len(acts), 1), 'psnr_min': round(min(acts), 1),
             'light_work_share': round(terms / ref_terms, 3), 'true_frames': true_frames}
        if ests:
            r['meter_said_min'] = round(min(ests), 1)
        out[name] = r
    return out


# ====================================================================== 15. the fish-eye buffer

def cam_look(eye, yaw, pitch):
    cp = math.cos(pitch)
    f = (-cp * math.sin(yaw), -math.sin(pitch), -cp * math.cos(yaw))
    r = E.norm(E.cross(f, (0.0, 1.0, 0.0)))
    u = E.cross(r, f)
    return {'eye': eye, 'f': f, 'r': r, 'u': u, 'yaw': yaw, 'pitch': pitch, 'dist': 0.0}


def build_buffer(scene, eye, yaw, pitch, phase, wings=2, spread=0.9, rows=(-0.28, 0.0, 0.28)):
    """The fish-eye buffer: whole frames from one eye, turned by 'spread' radians sideways (2*wings+1 of them)
    and by 'rows' up and down - with wings=2 some 260 degrees wide and 100 high."""
    views = []
    shaded = 0
    for dp in rows:
        for j in range(-wings, wings + 1):
            c = cam_look(eye, yaw + j * spread, pitch + dp)
            st = {}
            views.append((c, full(scene, c, phase, 'world', st)))
            shaded += st['dots_shaded']
    return views, shaded


def from_buffer(scene, cam, buffers, geo=None):
    """Every dot of the screen taken from the buffers. With geo (this frame's geometry) the dot's place in the
    world is known and the depth is checked (parallax); without it the dot is taken by its direction only - right
    when the camera only turns where it stands."""
    out = blank()
    miss = []
    e = cam['eye']
    for k in range(W * H):
        x, y = k % W + 0.5, k // W + 0.5
        d = E.ray(cam, x, y)
        dn = E.norm(d)
        wp = None
        if geo is not None:
            wp = dot_world(scene, cam, geo, k)
            if wp is None:
                sky_fill(scene, out, k, cam)
                continue
        took = False
        for views in buffers:
            if wp is None:
                order = sorted(views, key=lambda v: -E.dot(dn, v[0]['f']))
            else:
                order = sorted(views, key=lambda v: -E.dot(E.norm(E.sub(wp, v[0]['eye'])), v[0]['f']))
            for c, img in order:
                if wp is None:
                    pr = E.project(c, e[0] + d[0], e[1] + d[1], e[2] + d[2])
                else:
                    pr = E.project(c, *wp)
                if pr is None:
                    continue
                px, py = int(pr[0]), int(pr[1])
                if not (0 <= px < W and 0 <= py < H):
                    continue
                kp = py * W + px
                if wp is not None and abs(img['z'][kp] - pr[2]) > 0.04 * pr[2]:
                    continue
                out['r'][k], out['g'][k], out['b'][k] = img['r'][kp], img['g'][kp], img['b'][kp]
                took = True
                break
            if took:
                break
        if not took:
            miss.append(k)
    return out, miss


def t_fisheye(scene, frames=24):
    out = {}
    pics = []
    # A. turning where it stands
    eye = E.camera(0.6, 0.35, 7.0)['eye']
    for lights, thr in (('still', None), ('moving', 35)):
        buffers, shaded = None, 0
        acts, rebuilds = [], 0
        full_shaded = 0
        for f in range(frames):
            yaw = 0.6 + 0.03 * f
            cam = cam_look(eye, yaw, 0.30)
            phase = 0 if lights == 'still' else f // 4
            if buffers is None:
                views, s = build_buffer(scene, eye, yaw, 0.30, phase)
                buffers, shaded = [views], shaded + s
                rebuilds += 1
            img, miss = from_buffer(scene, cam, buffers)
            img8 = E.tone(img)
            if thr is not None:
                est = meter(scene, cam, phase, img8, f)[0]
                shaded += W * H // 64
                if est < thr:
                    views, s = build_buffer(scene, eye, yaw, 0.30, phase)
                    buffers, shaded = [views], shaded + s
                    rebuilds += 1
                    img, miss = from_buffer(scene, cam, buffers)
                    img8 = E.tone(img)
            sf = {}
            ref8 = E.tone(full(scene, cam, phase, 'world', sf))
            full_shaded += sf['dots_shaded']
            acts.append(E.psnr(img8, ref8))
            if f == frames - 1 and lights == 'still':
                pics += [ref8, img8]
        out['turning in place, lights ' + lights] = {
            'psnr_mean': round(sum(acts) / len(acts), 1), 'psnr_min': round(min(acts), 1),
            'buffer_builds': rebuilds, 'shaded_share': round(shaded / full_shaded, 3), 'geometry_per_frame': 0}
    # B. going round the scene (the eye moves): one eye, or a 'lens' of three eyes along the path
    for name, offsets in (('orbit, one eye', (0.0,)), ('orbit, lens of 3 eyes', (-0.12, 0.0, 0.12))):
        acts = []
        shaded = full_shaded = 0
        rebuilds = 0
        buffers = None
        for f in range(frames):
            cam = E.camera(0.6 + 0.02 * f, 0.35, 7.0)
            phase = 0
            geo = E.geometry(scene, cam)
            if buffers is None:
                buffers = []
                for off in offsets:
                    c0 = E.camera(cam['yaw'] + 0.2 + off, 0.35, 7.0)   # a little ahead on the path
                    views, s = build_buffer(scene, c0['eye'], c0['yaw'], c0['pitch'], phase, wings=1)
                    buffers.append(views)
                    shaded += s
                rebuilds += 1
            img, miss = from_buffer(scene, cam, buffers, geo)
            if miss:                                  # what no buffer saw (behind something) is coloured now
                fresh = E.shade(scene, geo, phase)
                for k in miss:
                    img['r'][k], img['g'][k], img['b'][k] = fresh['r'][k], fresh['g'][k], fresh['b'][k]
                shaded += len(miss)
            img8 = E.tone(img)
            est = meter(scene, cam, phase, img8, f)[0]
            shaded += W * H // 64
            if est < 32:
                buffers = None
            sf = {}
            ref8 = E.tone(full(scene, cam, phase, 'world', sf))
            full_shaded += sf['dots_shaded']
            acts.append(E.psnr(img8, ref8))
            if f == frames // 2:
                pics += [img8]
        out[name] = {'psnr_mean': round(sum(acts) / len(acts), 1), 'psnr_min': round(min(acts), 1),
                     'buffer_builds': rebuilds, 'shaded_share': round(shaded / full_shaded, 3),
                     'geometry_per_frame': 1}
    save('15_fisheye.png', *pics)
    return out
