#!/usr/bin/env python3
# build_res.py - NinuxOS Mobile's look, made from the owner's mockup itself (T125; M0.2.00).
#
# The mockup (tools/mobile/mockup.html, HTML + CSS after iOS 17, given by the owner on 1 December 2026) is opened in a
# browser at the phone's own size (480 x 854: 390 CSS pixels wide, x 1.2308), with the font Inter (an open font, close
# to Apple's) and Noto's colour emoji (open, Apache/OFL), and the names made NinuxOS's. Every screen is photographed:
# the lock screen, home, the control centre, the notifications, every app, the pages of Settings. What changes on the
# phone (the time, the date, the battery, the switches, the sliders, the calculator, the calendar) is left EMPTY in the
# photograph and written down as a SLOT - where it is, in which font, what it shows; a switch's other state is a small
# second photograph (a PATCH); everything that can be tapped is a HIT region with its action. The phone (phone.py)
# shows the photographs and draws only the slots - so it looks exactly as the mockup, and every part is a live object.
#
#   python3 tools/mobile/build_res.py [OUT]      default build/carry/mobile.res  (needs playwright + Chromium + PIL)
#
# The pack (little-endian int32 words; phone.py reads it with peek):
#   head  'NXR1', nimages, npages, nslots, nfonts, off_images, off_pages, off_slots, off_fonts, total, 0, 0   (12)
#   image w, h, off, len                                     (4 each; the data is QOI - qoiformat.org - lossless)
#   page  image, fixtop, parent, first slot, nslots, 0, 0, 0 (8 each; fixtop: rows above it do not scroll)
#   slot  kind, page, x, y, w, h, a1, a2, a3, a4, a5, a6     (12 each)
#         1 TEXT  x,y = anchor and baseline; a1 value, a2 font, a3 align (0 left 1 centre 2 right), a4 colour 0xRRGGBB,
#                 a5 alpha, a6 flags (1 capitals) | cell << 8
#         2 FILL  the rectangle; a1 value, a2 colour, a3 radius, a4 alpha, a5 mode (0 width by value, 1 today's cell),
#                 a6 cell
#         3 HIT   the rectangle; a1 action, a2 argument
#         4 PATCH the rectangle; a1 the variable (shown when it is 1), a2 image
#   font  px, first glyph offset, 0, 0; then 128 glyphs x (adv, bx, by, bw, bh, off) - alpha bytes at off (from the
#         font's own start)

import math
import os
import struct
import sys

from PIL import Image, ImageFont
from playwright.sync_api import sync_playwright

HERE = os.path.dirname(os.path.abspath(__file__))
REPO = os.path.dirname(os.path.dirname(HERE))
MOCK = os.path.join(HERE, 'mockup.html')
VERSION = 'M' + open(os.path.join(REPO, 'VERSION_MOBILE')).read().strip()
S = 480 / 390                         # CSS pixel -> the phone's pixel
W, H = 480, 854
CSSH = 694                            # 854 / S

# ---- what the slots show (the same numbers in phone.py) ----------------------------------------------------------
V_TIME, V_DATE, V_WEEKDAY, V_DAYNUM, V_BATT, V_CALC, V_MONTHYEAR, V_CELL, V_MEM, V_UPTIME, V_MONTH, V_BRIGHT = range(1, 13)
V_ONOFF, V_AUTODARK, V_KERNEL, V_ALARM, V_SW = range(13, 18)
V_DIAL, V_TRACK, V_ARTIST, V_SONGT, V_KSIDE, V_SOUND = range(18, 24)
F_SONG = 25
F_BATT, F_BRIGHT, F_VOLUME, F_MEM, F_TODAY = 20, 21, 22, 23, 24
A_GOTO, A_BACK, A_TOGGLE, A_SLIDER, A_CALC, A_LOCK, A_RECAL = range(1, 8)
A_DARK, A_VIBRATE, A_EXIT, A_SWGO, A_SWRESET, A_ALARMSET = range(8, 14)
A_DIAL, A_DIALDEL, A_CALL, A_PLAY, A_NEXT, A_PREV, A_TRACK, A_KSIDE, A_WRITE, A_EDIT, A_MSGBOX, A_ALADD, A_EVADD, A_SMSNEW = range(14, 28)
# variables (the switches): the same in the control centre and in Settings
VAR = {'airplane': 0, 'wifi': 1, 'bluetooth': 2, 'cellular': 3, 'focus': 4, 'rotation': 5, 'flashlight': 6,
       'alarm1': 7, 'alarm2': 8, 'touches': 10, 'tapvib': 11, 'playing': 12, 'tilt': 13}

APPS = ['Phone', 'Messages', 'Safari', 'Music', 'Camera', 'Photos', 'Mail', 'Settings', 'Weather', 'Clock', 'Maps',
        'Notes', 'Calculator', 'Calendar', 'Health', 'Wallet']
P_LOCK, P_HOME, P_CC, P_NOTIF = 0, 1, 2, 3
P_APP = {a: 4 + i for i, a in enumerate(APPS)}
P_WIFI, P_BT, P_AIR, P_NOTE = 20, 21, 22, 23
P_DISPLAY, P_SOUNDS, P_GENERAL, P_HOME2, P_STOPWATCH = 24, 25, 26, 27, 28
P_DIAG, P_TORCH, P_METRO, P_BENCH = 40, 41, 45, 46                 # drawn by the program itself (no picture)
P_SNAKE, P_BLOCKS, P_GALLERY, P_THEMES, P_FILES, P_XMB = 47, 48, 49, 50, 51, 52
P_TONES = 55

FONTFILE = {200: 'Inter-ExtraLight', 300: 'Inter-Light', 400: 'Inter-Regular', 500: 'Inter-Medium',
            600: 'Inter-SemiBold', 700: 'Inter-Bold'}
CHARS = {V_TIME: '0123456789:', V_DATE: 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz, 0123456789',
         V_WEEKDAY: 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz', V_DAYNUM: '0123456789',
         V_BATT: '0123456789%', V_CALC: '0123456789-.,Error', V_MONTHYEAR: 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz 0123456789',
         V_CELL: '0123456789', V_MEM: '0123456789 MB', V_UPTIME: '0123456789 hmdins', V_MONTH: 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz',
         V_BRIGHT: '0123456789%', V_ONOFF: 'OnOf', V_AUTODARK: '0123456789 smiNevr', V_KERNEL: '0123456789.-perfLinux',
         V_ALARM: '0123456789:', V_SW: '0123456789:.', V_DIAL: '0123456789*#+ ', V_SONGT: '0123456789:/ ',
         V_KSIDE: 'LeftRigh', V_SOUND: ''.join(chr(c) for c in range(32, 127)),
         V_TRACK: ''.join(chr(c) for c in range(32, 127)), V_ARTIST: ''.join(chr(c) for c in range(32, 127))}

# ---- the names made NinuxOS's (nothing of Apple's on the phone) ----------------------------------------------------
RENAME = [
    ('Apple Intelligence & Siri', 'Assistant'), ('Wallet & Apple Pay', 'Wallet'),
    ('Apple ID, iCloud, Media & Purchases', 'The key, the cabinets, the objects'), ('Apple ID', 'NinuxOS'),
    ('iOS 17.4 · Model iPhone 15 Pro', 'NinuxOS Mobile %s · Xperia PLAY R800i' % VERSION), ('Apple Card', 'Ninux Card'),
    ('Apple Pay', 'Pay'), ('Apple Park', 'Work'), ('Your receipt from the App Store is ready.', 'The constructor loaded NinuxOS Mobile.'),
    ('Safari', 'NET'), ('Cupertino', 'Sample city'), ('WWDC 2025', 'events'), ('AirPods Pro', 'Headphones'),
    ('Apple Watch', 'Watch'), ('HomePod mini', 'Speaker'), ('Midnight City', 'PyNamp'), ('M83 · Hurry Up', 'Nothing playing'),
    ('Tap around to explore this mockup', 'Its ASMO object is attached next'), ('Notification Center', 'Notifications'), ('🍎', '🔷'), ('Apple', 'NinuxOS'), ('Clipper Card', 'Transit card'), ('App concepts for 2025', 'Ideas for NinuxOS'),
]

STILL = "*{transition:none!important;animation:none!important}*::before,*::after{transition:none!important;animation:none!important}"
CSS = """
body{padding:0!important;display:block!important;font-family:'Inter',sans-serif!important;min-height:0!important}
.ios-screen{max-width:none!important;width:390px!important;height:694px!important;aspect-ratio:auto!important;
  border-radius:0!important;box-shadow:none!important}
.app-view{border-radius:0!important}
.kb-hint,.toast{display:none!important}
.lock-hint{opacity:.75!important}
.app-view-body>*{flex-shrink:0!important}
.dynamic-island{display:none!important}
.app-badge{display:none!important}
.nxmid{background:var(--nxbg)!important}.nxmid::after{transform:translateX(var(--nxk))!important}
"""

JS = r"""
window.nx = {
  S: %f,
  rect(el) { const r = el.getBoundingClientRect(); return [r.left*this.S, r.top*this.S, r.width*this.S, r.height*this.S]; },
  alpha(el) { let a = 1; for (let e = el; e && e.nodeType === 1; e = e.parentElement) a *= parseFloat(getComputedStyle(e).opacity); return a; },
  colour(el) {
    const m = getComputedStyle(el).color.match(/[\d.]+/g).map(Number);
    return [(m[0]<<16)|(m[1]<<8)|m[2], Math.round(255 * (m.length > 3 ? m[3] : 1) * this.alpha(el))];
  },
  text(el, value, chars, extra) {
    // where the text is (its anchor and baseline), its font; then it is made invisible - the phone draws it
    const cs = getComputedStyle(el);
    const range = document.createRange(); range.selectNodeContents(el);
    const r = range.getBoundingClientRect();
    const mark = document.createElement('span');
    mark.style.cssText = 'display:inline-block;width:0;height:0;vertical-align:baseline';
    el.appendChild(mark);
    const base = mark.getBoundingClientRect().top;
    mark.remove();
    let align = cs.textAlign === 'center' ? 1 : (cs.textAlign === 'right' || cs.textAlign === 'end') ? 2 : 0;
    if (extra && extra.align !== undefined) align = extra.align;
    const ax = align === 1 ? (r.left + r.right) / 2 : align === 2 ? r.right : r.left;
    const [col, a] = this.colour(el);
    const out = {kind: 1, x: ax*this.S, y: base*this.S, w: r.width*this.S, h: r.height*this.S, value: value,
      px: parseFloat(cs.fontSize)*this.S, weight: parseInt(cs.fontWeight), align: align, colour: col, alpha: a,
      upper: cs.textTransform === 'uppercase' ? 1 : 0, cell: (extra && extra.cell) || 0, chars: chars};
    el.style.color = 'transparent'; el.style.textShadow = 'none';
    for (const c of el.querySelectorAll('*')) { c.style.color = 'transparent'; c.style.textShadow = 'none'; }
    return out;
  },
  fill(el, value, extra) {
    // a bar (or a dot) the phone fills: its track; the page is photographed with it empty
    const track = (extra && extra.track) || el.parentElement;
    const cs = getComputedStyle(el);
    const m = cs.backgroundColor.match(/[\d.]+/g).map(Number);
    const tc = getComputedStyle(track), tr = track.getBoundingClientRect();
    const pl = parseFloat(tc.paddingLeft)||0, pt = parseFloat(tc.paddingTop)||0, pr = parseFloat(tc.paddingRight)||0, pb = parseFloat(tc.paddingBottom)||0;
    const box = (extra && extra.track) ? this.rect(track) :
      [(tr.left+pl)*this.S, (tr.top+pt)*this.S, (tr.width-pl-pr)*this.S, (tr.height-pt-pb)*this.S];
    const out = {kind: 2, r: box, value: value, colour: (m[0]<<16)|(m[1]<<8)|m[2],
      alpha: Math.round(255 * (m.length > 3 ? m[3] : 1)), radius: parseFloat(cs.borderRadius)*this.S || 0,
      mode: (extra && extra.mode) || 0, cell: (extra && extra.cell) || 0};
    if (out.mode === 0) el.style.width = '0'; else el.style.background = 'transparent';
    return out;
  },
  hit(el, action, arg) { return {kind: 3, r: this.rect(el), action: action, arg: arg || 0}; },
  rename(map) {
    const walk = document.createTreeWalker(document.body, NodeFilter.SHOW_TEXT);
    const nodes = []; while (walk.nextNode()) nodes.push(walk.currentNode);
    for (const n of nodes) for (const [a, b] of map) if (n.nodeValue.includes(a)) n.nodeValue = n.nodeValue.split(a).join(b);
  },
  q(sel, root) { return (root || document).querySelector(sel); },
  qa(sel, root) { return Array.from((root || document).querySelectorAll(sel)); },
};
""" % S


def qoi(img):
    """QOI, lossless (qoiformat.org): RGBA pixels -> bytes"""
    px = img.convert('RGBA').tobytes()
    w, h = img.size
    out = bytearray(b'qoif' + struct.pack('>IIBB', w, h, 4, 0))
    index = [(0, 0, 0, 0)] * 64
    pr, pg, pb, pa = 0, 0, 0, 255
    run = 0
    n = w * h
    for i in range(n):
        r, g, b, a = px[4 * i], px[4 * i + 1], px[4 * i + 2], px[4 * i + 3]
        if (r, g, b, a) == (pr, pg, pb, pa):
            run += 1
            if run == 62 or i == n - 1:
                out.append(0xC0 | (run - 1))
                run = 0
            continue
        if run:
            out.append(0xC0 | (run - 1))
            run = 0
        h6 = (r * 3 + g * 5 + b * 7 + a * 11) % 64
        if index[h6] == (r, g, b, a):
            out.append(h6)
        else:
            index[h6] = (r, g, b, a)
            if a == pa:
                dr, dg, db = (r - pr + 128) % 256 - 128, (g - pg + 128) % 256 - 128, (b - pb + 128) % 256 - 128
                dr_dg, db_dg = dr - dg, db - dg
                if -2 <= dr <= 1 and -2 <= dg <= 1 and -2 <= db <= 1:
                    out.append(0x40 | (dr + 2) << 4 | (dg + 2) << 2 | (db + 2))
                elif -32 <= dg <= 31 and -8 <= dr_dg <= 7 and -8 <= db_dg <= 7:
                    out += bytes([0x80 | (dg + 32), (dr_dg + 8) << 4 | (db_dg + 8)])
                else:
                    out += bytes([0xFE, r, g, b])
            else:
                out += bytes([0xFF, r, g, b, a])
        pr, pg, pb, pa = r, g, b, a
    return bytes(out + b'\x00' * 7 + b'\x01')


class Pack:
    def __init__(self):
        self.images = []          # (w, h, qoi bytes)
        self.pages = []           # [image, fixtop, parent, first, n]
        self.slots = []           # 12 ints
        self.fonts = {}           # (px, weight) -> index
        self.fontchars = []       # sets
        self.fontkeys = []
        every = ''.join(chr(c) for c in range(32, 127)) + '·'
        self.font(20, 500, every)          # font 0: every letter (the phone's own words, the keyboard)
        self.font(17, 600, every)          # font 1: titles (a note's, a row's)
        self.font(15, 400, every)          # font 2: small text (a row's second line)
        self.font(54, 200, '0123456789:+- hm')   # font 3: big numbers (setting an alarm)
        self.font(34, 300, '0123456789:')        # font 4: an alarm's time in the list

    def image(self, img):
        self.images.append((img.width, img.height, qoi(img)))
        return len(self.images) - 1

    def font(self, px, weight, chars):
        ks = sorted(FONTFILE)
        if weight in FONTFILE:
            w = weight
        elif weight < 400:                     # as CSS chooses: lighter first, then heavier
            w = max([k for k in ks if k <= weight] or [ks[0]])
        else:
            w = min([k for k in ks if k >= weight] or [ks[-1]])
        key = (round(px), w)
        if key not in self.fonts:
            self.fonts[key] = len(self.fontkeys)
            self.fontkeys.append(key)
            self.fontchars.append(set())
        i = self.fonts[key]
        self.fontchars[i] |= set(chars)
        return i

    def add_slots(self, page, slots, shift=0):
        for s in slots:
            k = s['kind']
            if k == 1:
                f = self.font(s['px'], s['weight'], s['chars'] + (s['chars'].upper() if s['upper'] else ''))
                self.slots.append([1, page, round(s['x']), round(s['y']) + shift, round(s['w']), round(s['h']), s['value'],
                                   f, s['align'], s['colour'], s['alpha'], s['upper'] | (s['cell'] << 8)])
            elif k == 2:                      # (outward to whole pixels: no row of the bar left empty)
                x, y, w, h = s['r']
                X, Y = math.floor(x + 0.25), math.floor(y + 0.25)
                w, h = math.ceil(x + w - 0.25) - X, math.ceil(y + h - 0.25) - Y
                x, y = X, Y
                self.slots.append([2, page, round(x), round(y) + shift, round(w), round(h), s['value'], s['colour'],
                                   round(s['radius']), s['alpha'], s['mode'], s['cell']])
            elif k == 3:
                x, y, w, h = s['r']
                self.slots.append([3, page, round(x), round(y) + shift, round(w), round(h), s['action'], s['arg'], 0, 0, 0, 0])
            elif k == 4:
                fr = s.get('frames', [])
                self.slots.append([4, page, s['x'], s['y'] + shift, s['w'], s['h'], s['var'], s['image'],
                                   fr[0] if fr else 0, len(fr), 0, 0])
            elif k == 5:                      # CAST: the island - the phone runs its ticker there
                x, y, w, h = s['r']
                self.slots.append([5, page, round(x), round(y), round(w), round(h), 0, 0, 0, 0, 0, 0])
            elif k == 7:                      # ANCHOR: where the program draws a list of its own (a1 its tag)
                x, y, w, h = s['r']
                self.slots.append([7, page, round(x), round(y), round(w), round(h), s['tag'], 0, 0, 0, 0, 0])
            elif k == 6:                      # IMAGE: a picture the program stamps where it wants (a1 the image, a2 its tag)
                self.slots.append([6, page, s['x'], s['y'], s['w'], s['h'], s['image'], s['tag'], 0, 0, 0, 0])

    def page(self, index, img, fixtop, parent, slots):
        while len(self.pages) <= index:
            self.pages.append(None)
        first = len(self.slots)
        self.add_slots(index, slots)
        self.pages[index] = [self.image(img), fixtop, parent, first, len(self.slots) - first]

    def fontdata(self):
        out = []
        for i, (px, w) in enumerate(self.fontkeys):
            f = ImageFont.truetype('/usr/share/fonts/opentype/inter/%s.otf' % FONTFILE[w], px)
            glyphs = []
            data = bytearray()
            for c in range(128):
                ch = chr(c) if c < 127 else '·'
                if ch not in self.fontchars[i] and not (c == 32):
                    glyphs.append((0, 0, 0, 0, 0, 0))
                    continue
                adv = round(f.getlength(ch))
                bb = f.getbbox(ch, anchor='ls')       # relative to the baseline at the pen
                bw, bh = max(0, bb[2] - bb[0]), max(0, bb[3] - bb[1])
                off = len(data)
                if bw and bh:
                    m = f.getmask(ch, mode='L', anchor='ls')
                    im = Image.frombytes('L', m.size, bytes(m))
                    im = im.crop((0, 0, bw, bh)) if im.size != (bw, bh) else im
                    data += im.tobytes()
                glyphs.append((adv, bb[0], bb[1], bw, bh, off))
            head = struct.pack('<4i', px, 16 + 128 * 24, 0, 0)
            table = b''.join(struct.pack('<6i', *g) for g in glyphs)
            out.append(head + table + bytes(data) + b'\0' * (-len(data) % 4))
        return out

    def write(self, path):
        fonts = self.fontdata()
        head_n = 12 * 4
        off_images = head_n
        off_pages = off_images + 16 * len(self.images)
        off_slots = off_pages + 32 * len(self.pages)
        off_fonts = off_slots + 48 * len(self.slots)
        off_ftab = off_fonts
        off_fdata = off_ftab + 4 * len(fonts)
        blob = bytearray()
        ftab = []
        at = off_fdata
        for f in fonts:
            ftab.append(at)
            blob += f
            at += len(f)
        imtab = []
        for (w, h, q) in self.images:
            imtab.append((w, h, at, len(q)))
            blob += q + b'\0' * (-len(q) % 4)
            at += len(q) + (-len(q) % 4)
        assert len(self.images) <= 512, 'the phone keeps at most 512 pictures (IMGP in phone.py)'
        out = bytearray(struct.pack('<12i', 0x3152584E, len(self.images), len(self.pages), len(self.slots), len(fonts),
                                    off_images, off_pages, off_slots, off_fonts, at, 0, 0))
        for t in imtab:
            out += struct.pack('<4i', *t)
        for p in self.pages:
            out += struct.pack('<8i', *(p + [0, 0, 0]))
        for s in self.slots:
            out += struct.pack('<12i', *s)
        for a in ftab:
            out += struct.pack('<i', a)
        out += blob
        assert len(out) == at, (len(out), at)
        open(path, 'wb').write(out)
        return len(out)


def shot(pg, height=None):
    import io
    b = pg.screenshot(clip={'x': 0, 'y': 0, 'width': 390, 'height': height or CSSH}, scale='device')
    return Image.open(io.BytesIO(b)).convert('RGB')


def patch(pg, pack, el_js, on_js, off_js, var, height=None):
    """the switch at el_js photographed ON: a small image the phone puts over the page when the variable is 1"""
    pg.evaluate(on_js)
    x, y, w, h = pg.evaluate('nx.rect(%s)' % el_js)
    x0, y0, x1, y1 = int(x) - 1, int(y) - 1, int(x + w + 2), int(y + h + 2)
    img = shot(pg, height).crop((x0, y0, x1, y1))
    pg.evaluate(off_js)
    # the switch flipping, as the mockup's own CSS moves it: its transition let run, paused at a quarter, a half and
    # three quarters, each photographed (the phone shows them in turn when the switch is flipped)
    frames = []
    if pg.evaluate("%s.classList.contains('toggle')" % el_js):
        # a switch of Settings: its knob and colour set between OFF and ON by hand, as its CSS eases them
        for e in (0.35, 0.75, 0.94):
            pg.evaluate("""([el, e]) => { el.classList.add('nxmid'); el.style.setProperty('--nxk', (20 * e) + 'px');
              el.style.setProperty('--nxbg', `color-mix(in srgb, #30d158 ${Math.round(e * 100)}%, rgba(120,120,128,.32))`); }""",
                        [pg.evaluate_handle(el_js), e])
            frames.append(pack.image(shot(pg, height).crop((x0, y0, x1, y1))))
        pg.evaluate("(el) => { el.classList.remove('nxmid'); }", pg.evaluate_handle(el_js))
        return {'kind': 4, 'x': x0, 'y': y0, 'w': x1 - x0, 'h': y1 - y0, 'var': var, 'image': pack.image(img),
                'frames': frames}
    pg.evaluate("document.getElementById('nxstill').disabled = true")
    pg.wait_for_timeout(30)
    pg.evaluate(on_js)
    n = pg.evaluate("document.getAnimations().filter(a => a instanceof CSSTransition).length")
    if n:
        for f in (0.25, 0.5, 0.75):
            pg.evaluate("""(f) => document.getAnimations().filter(a => a instanceof CSSTransition).forEach(a => { a.pause();
              const d = a.effect.getComputedTiming().duration; a.currentTime = (+d || 300) * f; })""", f)
            frames.append(pack.image(shot(pg, height).crop((x0, y0, x1, y1))))
        pg.evaluate("document.getAnimations().filter(a => a instanceof CSSTransition).forEach(a => a.finish())")
    pg.evaluate(off_js)
    pg.evaluate("document.getAnimations().filter(a => a instanceof CSSTransition).forEach(a => a.finish())")
    pg.evaluate("document.getElementById('nxstill').disabled = false")
    # the images of the frames follow one another in the pack: the first one's index and how many
    frames = frames if frames and frames == list(range(frames[0], frames[0] + len(frames))) else []
    return {'kind': 4, 'x': x0, 'y': y0, 'w': x1 - x0, 'h': y1 - y0, 'var': var, 'image': pack.image(img),
            'frames': frames}


def setup(pg):
    pg.goto('file://' + MOCK)
    pg.add_style_tag(content=CSS)
    pg.add_style_tag(content=STILL)                          # still: no transitions (but a switch's, when it is recorded)
    pg.evaluate("document.querySelectorAll('style')[document.querySelectorAll('style').length - 1].id = 'nxstill'")
    pg.evaluate(JS)
    pg.evaluate('nx.rename(%r)' % [list(x) for x in RENAME])
    pg.wait_for_timeout(200)


def castslot(pg, timesel, rightsel):
    r = pg.evaluate("""([a, b]) => { const t = nx.q(a).getBoundingClientRect(), s = nx.q(b).getBoundingClientRect();
      return [(t.right + 12) * nx.S, (t.top - 3) * nx.S, (s.left - t.right - 24) * nx.S, (t.height + 6) * nx.S]; }""",
                    [timesel, rightsel])
    return {'kind': 5, 'r': r}


def lock_page(pg, pack):
    # the lock screen's widgets: live ones (the system's, not the mockup's samples)
    pg.evaluate("""() => {
      const w = nx.q('.lock-widgets');
      w.innerHTML = `
      <div class="lw-col">
        <div class="lw-card">
          <div class="lw-inline"><div class="lw-icon">🔷</div>
            <div class="lw-text"><div class="lw-title">NinuxOS</div><div class="lw-big">Mobile</div></div></div>
          <div class="lw-row" style="margin-top:8px;"><span>%s</span><span>Xperia PLAY</span></div>
        </div>
        <div class="lw-card">
          <div class="lw-row"><span style="font-size:12px;font-weight:600;">Memory free</span><span id="nxMem">312 MB</span></div>
          <div class="lw-progress"><div class="lw-progress-fill" id="nxMemBar" style="width:72%%;background:#0a84ff;"></div></div>
          <div class="lw-row" style="margin-top:8px;"><span style="font-size:12px;font-weight:600;">Up</span><span id="nxUp">1h 12m</span></div>
        </div>
      </div>
      <div class="lw-col right">
        <div class="lw-card">
          <div class="lw-title" style="margin-bottom:2px;" id="nxWd">Tuesday</div>
          <div class="lw-medium" id="nxDn">28</div>
          <div class="lw-row" style="margin-top:6px;font-size:11px;" id="nxMo">December</div>
        </div>
        <div class="lw-card">
          <div class="lw-row"><span style="font-size:12px;font-weight:600;">Battery</span><span style="font-size:13px;font-weight:600;" id="nxBat">82%%</span></div>
          <div class="lw-progress"><div class="lw-progress-fill" id="nxBatBar" style="width:82%%;background:#30d158;"></div></div>
          <div style="font-size:11px;opacity:.6;margin-top:6px;">Xperia PLAY</div>
        </div>
      </div>`;
    }""" % VERSION)
    pg.evaluate("nx.q('#lockTimeStatus').textContent='12:58'; nx.q('#lockTimeBig').textContent='12:58'; "
                "nx.q('#lockDate').textContent='Wednesday, September 28'")
    slots = pg.evaluate("""() => [
      nx.text(nx.q('#lockTimeStatus'), %d, %r),
      nx.text(nx.q('#lockDate'), %d, %r),
      nx.text(nx.q('#lockTimeBig'), %d, %r),
      nx.text(nx.q('#nxMem'), %d, %r),
      nx.text(nx.q('#nxUp'), %d, %r),
      nx.text(nx.q('#nxWd'), %d, %r),
      nx.text(nx.q('#nxDn'), %d, %r),
      nx.text(nx.q('#nxMo'), %d, %r, {align: 0}),
      nx.text(nx.q('#nxBat'), %d, %r),
      nx.fill(nx.q('#batteryLevel'), %d),
      nx.fill(nx.q('#nxMemBar'), %d),
      nx.fill(nx.q('#nxBatBar'), %d),
      nx.hit(nx.qa('.lock-action')[1], %d, %d),
      nx.hit(nx.qa('.lock-action')[0], %d, %d),
    ]""" % (V_TIME, CHARS[V_TIME], V_DATE, CHARS[V_DATE], V_TIME, CHARS[V_TIME], V_MEM, CHARS[V_MEM], V_UPTIME,
            CHARS[V_UPTIME], V_WEEKDAY, CHARS[V_WEEKDAY], V_DAYNUM, CHARS[V_DAYNUM], V_MONTH, CHARS[V_MONTH], V_BATT,
            CHARS[V_BATT], F_BATT, F_MEM, F_BATT, A_GOTO, P_APP['Camera'], A_GOTO, P_TORCH))
    slots.append(castslot(pg, '#lockTimeStatus', '#lockScreen .status-right'))
    pack.page(P_LOCK, shot(pg), 0, P_LOCK, slots)


def home_page(pg, pack):
    pg.evaluate('unlockScreen()')
    pg.evaluate("nx.q('#homeTimeStatus').textContent='12:58'")
    hits = []
    for i, a in enumerate(APPS):
        hits.append("nx.hit(nx.qa('.apps-grid .app')[%d], %d, %d)" % (i, A_GOTO, P_APP[a]))
    for i, a in enumerate(APPS[:4]):
        hits.append("nx.hit(nx.qa('.dock .app-icon')[%d], %d, %d)" % (i, A_GOTO, P_APP[a]))
    slots = pg.evaluate("() => [nx.text(nx.q('#homeTimeStatus'), %d, %r), nx.fill(nx.q('#batteryLevel2'), %d), %s]"
                        % (V_TIME, CHARS[V_TIME], F_BATT, ', '.join(hits)))
    slots.append(castslot(pg, '#homeTimeStatus', '#homeScreen .status-right'))
    pack.page(P_HOME, shot(pg), 0, P_LOCK, slots)


HOME2 = [('Torch', '🔦', '#ffd60a,#ff9500'), ('Senses', '🧭', '#636366,#3a3a3c'), ('Stopwatch', '⏱️', '#ff9500,#ff6b5a'),
         ('Constructor', '🔧', '#1c1c1e,#48484a'), ('Metronome', '🥁', '#af52de,#5856d6'), ('Bench', '📊', '#30d158,#0a84ff'),
         ('Snake', '🐍', '#34c759,#1a7444'), ('Blocks', '🧱', '#ff375f,#ffdd00'), ('Gallery', '🖼️', '#00978d,#1c4286'),
         ('Themes', '🎨', '#e2625e,#ffdd00'), ('Files', '🗂️', '#0a84ff,#40456a'), ('Games', '🎮', '#5856d6,#1e0e3f'),
         ('Screacher', '📣', '#ff9f0a,#bf5af2')]


def home2_page(pg, pack):
    # the second page of home (the dots): the system's own tools
    keep = pg.evaluate("() => { const g = nx.q('.apps-grid'); const k = g.innerHTML; g.innerHTML = %r; "
                       "const d = nx.qa('.page-dots .dot'); d[0].classList.remove('active'); d[1].classList.add('active'); "
                       "return k; }" % ''.join('<div class="app"><div class="app-icon" style="background:linear-gradient(135deg,%s)">'
                                               '%s</div><span class="app-name">%s</span></div>' % (c, e, n) for n, e, c in HOME2))
    pg.evaluate("nx.q('#homeTimeStatus').style.color = ''")
    act = [(A_GOTO, P_TORCH), (A_GOTO, P_DIAG), (A_GOTO, P_STOPWATCH), (A_EXIT, 0), (A_GOTO, P_METRO), (A_GOTO, P_BENCH),
           (A_GOTO, P_SNAKE), (A_GOTO, P_BLOCKS), (A_GOTO, P_GALLERY), (A_GOTO, P_THEMES), (A_GOTO, P_FILES), (A_GOTO, P_XMB),
           (A_GOTO, P_TONES)]
    hits = ["nx.hit(nx.qa('.apps-grid .app')[%d], %d, %d)" % (i, a, g) for i, (a, g) in enumerate(act)]
    hits += ["nx.hit(nx.qa('.dock .app-icon')[%d], %d, %d)" % (i, A_GOTO, P_APP[a]) for i, a in enumerate(APPS[:4])]
    slots = pg.evaluate("() => [nx.text(nx.q('#homeTimeStatus'), %d, %r), nx.fill(nx.q('#batteryLevel2'), %d), %s]"
                        % (V_TIME, CHARS[V_TIME], F_BATT, ', '.join(hits)))
    slots.append(castslot(pg, '#homeTimeStatus', '#homeScreen .status-right'))
    pack.page(P_HOME2, shot(pg), 0, P_LOCK, slots)
    pg.evaluate("(k) => { nx.q('.apps-grid').innerHTML = k; const d = nx.qa('.page-dots .dot'); "
                "d[1].classList.remove('active'); d[0].classList.add('active'); }", keep)


def cc_page(pg, pack):
    pg.evaluate("nx.qa('.cc-tile').forEach(t => t.classList.remove('active','active-blue','active-green','active-orange'))")
    pg.evaluate('openControlCenter()')
    tiles = pg.evaluate("nx.qa('.cc-tile').map(t => (t.querySelector('.cc-label')||{}).textContent || '')")
    slots = pg.evaluate("() => [nx.fill(nx.qa('.cc-slider-fill')[0], %d), nx.fill(nx.qa('.cc-slider-fill')[1], %d)]"
                        % (F_BRIGHT, F_VOLUME))
    names = {'Airplane': 'airplane', 'Wi-Fi': 'wifi', 'Bluetooth': 'bluetooth', 'Cellular': 'cellular',
             'Focus · Sleep': 'focus', 'Rotation Lock': 'rotation'}
    goto = {'Calculator': P_APP['Calculator'], 'Camera': P_APP['Camera'], 'Timer': P_STOPWATCH, 'Flashlight': P_TORCH}
    hits = []
    for i, t in enumerate(tiles):
        el = "nx.qa('.cc-tile')[%d]" % i
        if t in names:
            v = VAR[names[t]]
            slots.append(patch(pg, pack, el, "%s.classList.add('active')" % el, "%s.classList.remove('active')" % el, v))
            hits.append("nx.hit(%s, %d, %d)" % (el, A_TOGGLE, v))
        elif t in goto:
            hits.append("nx.hit(%s, %d, %d)" % (el, A_GOTO, goto[t]))
        elif t == 'Close':
            hits.append("nx.hit(%s, %d, 0)" % (el, A_BACK))
    pg.evaluate("nx.qa('.cc-media-btn')[1].textContent = '▶'")
    slots.append(patch(pg, pack, "nx.qa('.cc-media-btn')[1]", "nx.qa('.cc-media-btn')[1].textContent = '⏸'",
                       "nx.qa('.cc-media-btn')[1].textContent = '▶'", VAR['playing']))
    slots += pg.evaluate("() => [nx.text(nx.q('.cc-media-title'), %d, %r), nx.text(nx.q('.cc-media-artist'), %d, %r)]"
                         % (V_TRACK, CHARS[V_TRACK], V_ARTIST, CHARS[V_ARTIST]))
    hits.append("nx.hit(nx.qa('.cc-media-btn')[0], %d, 0)" % A_PREV)
    hits.append("nx.hit(nx.qa('.cc-media-btn')[1], %d, 0)" % A_PLAY)
    hits.append("nx.hit(nx.qa('.cc-media-btn')[2], %d, 0)" % A_NEXT)
    hits.append("nx.hit(nx.q('.cc-media'), %d, %d)" % (A_GOTO, P_APP['Music']))
    hits.append("nx.hit(nx.qa('.cc-slider-bar')[0], %d, %d)" % (A_SLIDER, F_BRIGHT))
    hits.append("nx.hit(nx.qa('.cc-slider-bar')[1], %d, %d)" % (A_SLIDER, F_VOLUME))
    hits.append("nx.hit(nx.q('#screen'), %d, 0)" % A_BACK)         # anywhere else: closed
    slots += pg.evaluate('() => [%s]' % ', '.join(hits))
    pack.page(P_CC, shot(pg), 0, P_HOME, slots)
    pg.evaluate('closeControlCenter()')


def notif_page(pg, pack):
    pg.evaluate("""() => {
      const items = nx.qa('.notif-item');
      const set = (i, app, title, text, time) => { const it = items[i];
        it.querySelector('.ni-app').textContent = app; it.querySelector('.ni-title').textContent = title;
        it.querySelector('.ni-text').textContent = text; it.querySelector('.ni-time').textContent = time; };
      set(0, 'NinuxOS', 'Welcome', 'NinuxOS Mobile runs on the Xperia PLAY - no Android under it.', 'now');
      set(1, 'Constructor', 'Loaded', 'The constructor loaded NinuxOS Mobile over the cable.', 'now');
      set(2, 'Photos', 'Camera', 'The camera waits for its ASMO object.', 'later');
      set(3, 'Phone', 'Calls', 'The modem waits for its ASMO object.', 'later');
      set(4, 'Health', 'Steps', 'The accelerometer can count them - an object to come.', 'later');
    }""")
    pg.evaluate('openNotifCenter()')
    slots = pg.evaluate("() => [nx.hit(nx.q('#screen'), %d, 0)]" % A_BACK)
    pack.page(P_NOTIF, shot(pg), 0, P_HOME, slots)
    pg.evaluate('closeNotifCenter()')


def app_page(pg, pack, name, index, parent, prepare=None, live=None, body_html=None):
    """an app's view, photographed whole (it may be taller than the screen: the phone scrolls it under its header)"""
    emoji = pg.evaluate("(n) => { const a = nx.qa('.apps-grid .app').find(x => x.querySelector('.app-name').textContent"
                        " === n); return a ? a.querySelector('.app-icon').firstChild.textContent.trim() : ''; }",
                        'NET' if name == 'Safari' else name)
    desc = {'Phone': 'Calls wait for the modem object.', 'Mail': 'Mail waits for the network object.'}.get(name, '')
    pg.evaluate("([n, e, c, d]) => { isAppOpen = false; openApp(n, e, c, d); }", [name, emoji, 'app-' + name.lower(), desc])
    pg.evaluate("nx.q('.app-view-header').lastElementChild.innerHTML = ''")
    if body_html:
        pg.evaluate('(h) => { appViewBody.innerHTML = h; }', body_html)
    pg.evaluate('nx.rename(%r)' % [list(x) for x in RENAME])
    if prepare:
        pg.evaluate(prepare)
    head = pg.evaluate("nx.q('.app-view-header').getBoundingClientRect().bottom")
    full = pg.evaluate("Math.max(%d, nx.q('.app-view-header').getBoundingClientRect().bottom + appViewBody.scrollHeight)" % CSSH)
    full = int(full + 0.999)
    if full > CSSH:
        pg.set_viewport_size({'width': 390, 'height': full})
        pg.evaluate("nx.q('#screen').style.setProperty('height', '%dpx', 'important')" % full)
    slots = pg.evaluate("() => [nx.hit(nx.q('.app-view-back'), %d, 0)]" % A_BACK)
    if live:
        slots += live(pg, pack, full)
    img = shot(pg, full)
    pack.page(index, img, round(head * S), parent, slots)
    if full > CSSH:
        pg.evaluate("nx.q('#screen').style.setProperty('height', '%dpx', 'important')" % CSSH)
        pg.set_viewport_size({'width': 390, 'height': CSSH})
    pg.evaluate('closeApp()')


def toggles(pg, pack, full, pairs, row=True):
    """pairs: (css selector of the toggle, variable) - a patch for ON, and a hit (its whole row, or the switch only)"""
    out = []
    for sel, v in pairs:
        el = "nx.q(%r)" % sel
        pg.evaluate("%s.classList.remove('on')" % el)
        out.append(patch(pg, pack, el, "%s.classList.add('on')" % el, "%s.classList.remove('on')" % el, v, full))
        tgt = "(%s.closest('.set-row') || %s)" % (el, el) if row else el
        out += pg.evaluate("() => [nx.hit(%s, %d, %d)]" % (tgt, A_TOGGLE, v))
    return out


def row(icon, bg, label, right='<div class="set-arrow">›</div>', rid=''):
    return ('<div class="set-row" %s><div class="set-icon" style="background:%s;">%s</div><div class="set-label">%s</div>%s</div>'
            % ('id="%s"' % rid if rid else '', bg, icon, label, right))


def tog(tid, on=False):
    return '<div class="toggle%s" id="%s"></div>' % (' on' if on else '', tid)


def val(vid, text):
    return '<div class="set-value" id="%s">%s</div><div class="set-arrow">›</div>' % (vid, text)


def back(to='Settings'):
    return '<div class="app-view-back" style="margin-bottom:8px;display:inline-flex;">‹ %s</div>' % to


SETTINGS_HTML = (
    '<div class="set-header" id="r-about"><div class="set-header-avatar">N</div><div class="set-header-info">'
    '<div class="set-header-name">NinuxOS</div><div class="set-header-sub">Xperia PLAY · NinuxOS Mobile %s</div></div>'
    '<div class="set-arrow">›</div></div>'
    '<div class="set-group">' + row('✈️', '#ff9500', 'Airplane Mode', tog('t-air'), 'r-air')
    + row('📶', '#0a84ff', 'Wi-Fi', val('v-wifi', 'Off'), 'r-wifi')
    + row('🔵', '#0a84ff', 'Bluetooth', val('v-bt', 'Off'), 'r-bt')
    + row('📡', '#30d158', 'Cellular', tog('t-cell'), 'r-cell') + '</div>'
    '<div class="set-group">' + row('🔆', '#636366', 'Display & Brightness', rid='r-disp')
    + row('🔊', '#ff375f', 'Sounds & Haptics', rid='r-snd') + '</div>'
    '<div class="set-group">' + row('⚙️', '#8e8e93', 'General', rid='r-gen') + '</div>'
    '<div style="text-align:center;font-size:11px;color:rgba(255,255,255,.25);padding:10px;">NinuxOS Mobile %s · Xperia PLAY R800i</div>'
) % (VERSION, VERSION)


def settings_live(pg, pack, full):
    out = toggles(pg, pack, full, [('#t-air', VAR['airplane']), ('#t-cell', VAR['cellular'])])
    out += pg.evaluate("""() => [nx.text(nx.q('#v-wifi'), %d, %r, {cell: 1}), nx.text(nx.q('#v-bt'), %d, %r, {cell: 2}),
      nx.hit(nx.q('#r-wifi'), %d, %d), nx.hit(nx.q('#r-bt'), %d, %d), nx.hit(nx.q('#r-disp'), %d, %d),
      nx.hit(nx.q('#r-snd'), %d, %d), nx.hit(nx.q('#r-gen'), %d, %d), nx.hit(nx.q('#r-about'), %d, %d)]"""
                       % (V_ONOFF, CHARS[V_ONOFF], V_ONOFF, CHARS[V_ONOFF], A_GOTO, P_WIFI, A_GOTO, P_BT, A_GOTO, P_DISPLAY,
                          A_GOTO, P_SOUNDS, A_GOTO, P_GENERAL, A_GOTO, P_GENERAL))
    return out


def radio_html(icon, name, tid, what):
    return (back() + '<div class="set-group">' + row(icon, '#0a84ff', name, tog(tid)) + '</div>'
            '<div class="set-section-title">%s</div><div id="rlist" style="height:560px;"></div>'
            % ('Networks' if name == 'Wi-Fi' else 'Devices'))


def sub_live(var, tid):
    def live(pg, pack, full):
        out = toggles(pg, pack, full, [('#' + tid, var)])
        rl = pg.evaluate("nx.q('#rlist') ? nx.rect(nx.q('#rlist')) : null")
        if rl:                                               # the radio's own list: drawn by the program
            out.append({'kind': 7, 'r': rl, 'tag': 3 if var == VAR['wifi'] else 4})
        return out + pg.evaluate("() => [nx.hit(nx.qa('.app-view-back')[1], %d, %d)]" % (A_GOTO, P_APP['Settings']))
    return live


DISPLAY_HTML = (back() + '<div class="set-section-title">Brightness</div><div class="set-group">'
                '<div class="set-row"><div class="set-icon" style="background:#636366;">🔆</div>'
                '<div class="slider-track" id="sl-b"><div class="slider-fill" style="width:60%"></div></div></div></div>'
                '<div class="set-group">' + row('🌙', '#5856d6', 'Dark by itself after', val('v-dark', '90 s'), 'r-dark')
                + row('🎯', '#ff9500', 'Calibrate the touch', rid='r-cal')
                + row('👆', '#0a84ff', 'Show touches', tog('t-touch'), 'r-touch') + '</div>'
                '<div class="set-section-title">Typing</div><div class="set-group">'
                + row('🔄', '#30d158', 'Sideways keyboard by tilt', tog('t-tilt'), 'r-tilt')
                + row('⌨️', '#636366', 'Keyboard turned', val('v-side', 'Left'), 'r-side') + '</div>')


def display_live(pg, pack, full):
    out = toggles(pg, pack, full, [('#t-touch', VAR['touches']), ('#t-tilt', VAR['tilt'])])
    out += pg.evaluate("() => [nx.text(nx.q('#v-side'), %d, %r), nx.hit(nx.q('#r-side'), %d, 0)]"
                       % (V_KSIDE, CHARS[V_KSIDE], A_KSIDE))
    return out + pg.evaluate("""() => [nx.fill(nx.q('#sl-b .slider-fill'), %d), nx.hit(nx.q('#sl-b'), %d, %d),
      nx.text(nx.q('#v-dark'), %d, %r), nx.hit(nx.q('#r-dark'), %d, 0), nx.hit(nx.q('#r-cal'), %d, 0),
      nx.hit(nx.qa('.app-view-back')[1], %d, %d)]"""
                             % (F_BRIGHT, A_SLIDER, F_BRIGHT, V_AUTODARK, CHARS[V_AUTODARK], A_DARK, A_RECAL, A_GOTO,
                                P_APP['Settings']))


SOUNDS_HTML = (back() + '<div class="set-section-title">Volume</div><div class="set-group">'
               '<div class="set-row"><div class="set-icon" style="background:#ff375f;">🔊</div>'
               '<div class="slider-track" id="sl-v"><div class="slider-fill" style="width:60%"></div></div></div></div>'
               '<div class="set-group">' + row('📳', '#ff9500', 'Vibrate on tap', tog('t-vib'), 'r-vib')
               + row('🔔', '#30d158', 'Test the vibration', rid='r-test') + '</div>'
               '<div style="padding:10px 16px;font-size:13px;color:rgba(255,255,255,.5);">The sound itself comes with the'
               ' Music object (the speaker of the MSM7x30).</div>')


def sounds_live(pg, pack, full):
    out = toggles(pg, pack, full, [('#t-vib', VAR['tapvib'])])
    return out + pg.evaluate("""() => [nx.fill(nx.q('#sl-v .slider-fill'), %d), nx.hit(nx.q('#sl-v'), %d, %d),
      nx.hit(nx.q('#r-test'), %d, 0), nx.hit(nx.qa('.app-view-back')[1], %d, %d)]"""
                             % (F_VOLUME, A_SLIDER, F_VOLUME, A_VIBRATE, A_GOTO, P_APP['Settings']))


def info(icon, bg, label, vid, text):
    return row(icon, bg, label, '<div class="set-value" id="%s">%s</div>' % (vid, text))


GENERAL_HTML = (back() + '<div class="set-section-title">About</div><div class="set-group">'
                + info('📱', '#636366', 'Phone', 'v-model', 'Xperia PLAY R800i')
                + info('🔷', '#0a84ff', 'NinuxOS Mobile', 'v-ver', VERSION)
                + info('🐧', '#30d158', 'Kernel (the carry)', 'v-kern', '2.6.32.9-perf')
                + info('🧠', '#5856d6', 'Memory free', 'v-mem', '312 MB')
                + info('⏱️', '#ff9500', 'Up', 'v-up', '1h 12m')
                + info('🔋', '#30d158', 'Battery', 'v-bat', '82%') + '</div>'
                '<div class="set-section-title">Tools</div><div class="set-group">'
                + row('🧭', '#636366', "The phone's senses", rid='r-sense')
                + row('🔧', '#1c1c1e', 'Back to the constructor', rid='r-exit') + '</div>')


def general_live(pg, pack, full):
    return pg.evaluate("""() => [nx.text(nx.q('#v-kern'), %d, %r), nx.text(nx.q('#v-mem'), %d, %r),
      nx.text(nx.q('#v-up'), %d, %r), nx.text(nx.q('#v-bat'), %d, %r), nx.hit(nx.q('#r-sense'), %d, %d),
      nx.hit(nx.q('#r-exit'), %d, 0), nx.hit(nx.qa('.app-view-back')[1], %d, %d)]"""
                       % (V_KERNEL, CHARS[V_KERNEL], V_MEM, CHARS[V_MEM], V_UPTIME, CHARS[V_UPTIME], V_BATT, CHARS[V_BATT],
                          A_GOTO, P_DIAG, A_EXIT, A_GOTO, P_APP['Settings']))


STOPWATCH_HTML = ('<div style="text-align:center;padding:60px 0 30px;"><div id="sw" style="font-size:64px;font-weight:200;'
                  'letter-spacing:1px;">0:00.00</div></div><div style="display:flex;justify-content:space-around;">'
                  '<div id="sw-reset" style="width:150px;height:58px;border-radius:16px;background:#333;display:flex;'
                  'align-items:center;justify-content:center;font-size:17px;">Reset</div>'
                  '<div id="sw-go" style="width:150px;height:58px;border-radius:16px;background:#0a3d1a;color:#30d158;'
                  'display:flex;align-items:center;justify-content:center;font-size:17px;">Start / Stop</div></div>')


def stopwatch_live(pg, pack, full):
    return pg.evaluate("() => [nx.text(nx.q('#sw'), %d, %r), nx.hit(nx.q('#sw-go'), %d, 0), nx.hit(nx.q('#sw-reset'), %d, 0)]"
                       % (V_SW, CHARS[V_SW], A_SWGO, A_SWRESET))


CAMERA_HTML = ('<div class="card-row"><div class="card-row-icon" style="background:#636366;">📷</div><div class="card-row-body">'
               '<strong>The camera needs its driver object</strong><span>The MSM camera of the Xperia PLAY - on the road '
               'map (docs/MOBILE_ROADMAP.md). The torch is in the control centre.</span></div></div>')


def calc_live(pg, pack, full):
    keys = pg.evaluate("nx.qa('.app-view-body > div:nth-child(2) > div').map(d => d.textContent)")
    code = {'AC': 'C', '±': 'n', '%': '%', '÷': '/', '×': '*', '−': '-', '+': '+', '=': '=', '.': '.'}
    out = pg.evaluate("() => [nx.text(nx.q('.app-view-body > div:nth-child(1)'), %d, %r)]" % (V_CALC, CHARS[V_CALC]))
    for i, k in enumerate(keys):
        c = code.get(k, k)
        out += pg.evaluate("() => [nx.hit(nx.qa('.app-view-body > div:nth-child(2) > div')[%d], %d, %d)]" % (i, A_CALC, ord(c)))
    return out


def clock_live(pg, pack, full):
    out = pg.evaluate("""() => { const b = appViewBody.firstElementChild;
      b.children[0].textContent = '12:58'; b.children[1].textContent = 'Wednesday, September 28';
      return [nx.text(b.children[0], %d, %r), nx.text(b.children[1], %d, %r)]; }"""
                      % (V_TIME, CHARS[V_TIME], V_DATE, CHARS[V_DATE]))
    pg.evaluate("""() => { nx.qa('.app-view-body .toggle').forEach((t, i) => t.setAttribute('data-nx', i));
      const v = nx.qa('.app-view-body .set-value'); v[0].textContent = '06:30'; v[1].textContent = '09:00';
      v[2].parentElement.querySelector('.set-label').textContent = 'Stopwatch'; v[2].textContent = '';
      nx.qa('.app-view-body .set-section-title')[1].textContent = 'Tools'; }""")
    out += toggles(pg, pack, full, [('.app-view-body .toggle[data-nx="0"]', VAR['alarm1']),
                                    ('.app-view-body .toggle[data-nx="1"]', VAR['alarm2'])], row=False)
    out += pg.evaluate("""() => { const v = nx.qa('.app-view-body .set-value'); const r = nx.qa('.app-view-body .set-row');
      return [nx.text(v[0], %d, %r, {cell: 0}), nx.text(v[1], %d, %r, {cell: 1}),
              nx.hit(r[0], %d, 0), nx.hit(r[1], %d, 1), nx.hit(r[2], %d, %d)]; }"""
                       % (V_ALARM, CHARS[V_ALARM], V_ALARM, CHARS[V_ALARM], A_ALARMSET, A_ALARMSET, A_GOTO, P_STOPWATCH))
    return out


def grab(pg, pack, el_js, tag):
    """a part of the page as a picture of its own, for the program to stamp (an IMAGE slot)"""
    x, y, w, h = pg.evaluate('nx.rect(%s)' % el_js)
    x0, y0, x1, y1 = int(x) - 1, int(y) - 1, int(x + w + 2), int(y + h + 2)
    img = shot(pg).crop((x0, y0, x1, y1))
    return {'kind': 6, 'x': x0, 'y': y0, 'w': x1 - x0, 'h': y1 - y0, 'image': pack.image(img), 'tag': tag}


def corner(pg, text):
    # the header's right corner: a word the page's own action answers to
    pg.evaluate("(t) => { const c = nx.q('.app-view-header').lastElementChild; c.innerHTML = t; "
                "c.style.cssText = 'width:60px;color:#0a84ff;font-size:17px;text-align:right;'; }", text)
    return pg.evaluate("nx.rect(nx.q('.app-view-header').lastElementChild)")


def corner_hit(pg, text, action):
    x, y, w, h = corner(pg, text)
    return {'kind': 3, 'r': [x - 20, y - 12, w + 26, h + 24], 'action': action, 'arg': 0}


def notes_live(pg, pack, full):
    # Notes is real: the list is the program's (the notes you write); from the mockup only its look - the row's icon
    icon = grab(pg, pack, "nx.q('.card-row-icon')", 1)
    pg.evaluate("appViewBody.innerHTML = ''")
    return [icon, corner_hit(pg, 'Write', A_WRITE)]


def note_live(pg, pack, full):
    return [corner_hit(pg, 'Edit', A_EDIT)]


def messages_live(pg, pack, full):
    # Messages: the program's own list (what came, kept; swiped left: the archive); the corner: the archive
    pg.evaluate("appViewBody.innerHTML = ''")
    # the corner: a new message (writing an SMS) and the archive
    pg.evaluate("() => { const c = nx.q('.app-view-header').lastElementChild; "
                "c.innerHTML = '<span id=\"mnew\">✏️</span><span id=\"mbox\" style=\"margin-left:18px\">🗂</span>'; "
                "c.style.cssText = 'width:80px;color:#0a84ff;font-size:17px;text-align:right;white-space:nowrap;'; }")
    out = []
    for sel, act in (('#mnew', A_SMSNEW), ('#mbox', A_MSGBOX)):
        x, y, w, h = pg.evaluate("nx.rect(nx.q(%r))" % sel)
        out.append({'kind': 3, 'r': [x - 12, y - 12, w + 24, h + 24], 'action': act, 'arg': 0})
    return out


KEYS = [('1', ''), ('2', 'ABC'), ('3', 'DEF'), ('4', 'GHI'), ('5', 'JKL'), ('6', 'MNO'), ('7', 'PQRS'), ('8', 'TUV'),
        ('9', 'WXYZ'), ('*', ''), ('0', '+'), ('#', '')]
PHONE_HTML = ('<div id="dial" style="text-align:center;font-size:34px;font-weight:300;height:46px;margin:6px 0 10px;">'
              '0123456789</div><div style="display:grid;grid-template-columns:repeat(3,76px);gap:14px 26px;'
              'justify-content:center;">' + ''.join(
                  '<div class="dk" style="width:76px;height:76px;border-radius:50%%;background:#333;display:flex;'
                  'flex-direction:column;align-items:center;justify-content:center;"><div style="font-size:32px;'
                  'font-weight:400;line-height:1;">%s</div><div style="font-size:10px;letter-spacing:2px;opacity:.8;'
                  'height:12px;">%s</div></div>' % k for k in KEYS) +
              '<div></div><div id="call" style="width:76px;height:76px;border-radius:50%;background:#30d158;display:flex;'
              'align-items:center;justify-content:center;font-size:30px;">📞</div><div id="del" style="width:76px;'
              'height:76px;display:flex;align-items:center;justify-content:center;font-size:17px;color:#8e8e93;">'
              'delete</div></div><div style="text-align:center;font-size:12px;color:rgba(255,255,255,.4);'
              'margin-top:14px;">Calls, recents and contacts come with the modem object.</div>')


def phone_live(pg, pack, full):
    out = pg.evaluate("() => [nx.text(nx.q('#dial'), %d, %r)]" % (V_DIAL, CHARS[V_DIAL]))
    for i, (k, _) in enumerate(KEYS):
        out += pg.evaluate("() => [nx.hit(nx.qa('.dk')[%d], %d, %d)]" % (i, A_DIAL, ord(k)))
    return out + pg.evaluate("() => [nx.hit(nx.q('#call'), %d, 0), nx.hit(nx.q('#del'), %d, 0)]" % (A_CALL, A_DIALDEL))


TRACKS = [('Lullaby (Wiegenlied), Op. 49 No. 4', 'Johannes Brahms, 1868'),
          ('Ode to Joy (Symphony No. 9)', 'Ludwig van Beethoven, 1824'),
          ('Twelve Variations, K. 265', 'Wolfgang Amadeus Mozart, 1781')]
MUSIC_HTML = ('<div style="background:#1c1c1e;border-radius:18px;padding:18px;display:flex;flex-direction:column;'
              'align-items:center;gap:8px;"><div style="width:150px;height:150px;border-radius:20px;background:'
              'linear-gradient(135deg,#ff375f,#e0304f);display:flex;align-items:center;justify-content:center;'
              'font-size:64px;">🎵</div><div id="mt" style="font-size:17px;font-weight:600;text-align:center;width:100%;">'
              'Lullaby</div><div id="ma" style="font-size:13px;color:rgba(255,255,255,.55);text-align:center;width:100%;">'
              'Brahms</div><div style="width:100%;height:4px;border-radius:2px;background:rgba(255,255,255,.15);'
              'margin-top:6px;" id="mbar"><div id="mfill" style="height:100%;width:40%;background:#fff;'
              'border-radius:2px;"></div></div><div id="mtime" style="font-size:12px;color:rgba(255,255,255,.5);'
              'width:100%;text-align:center;">0:12 / 0:45</div><div style="display:flex;gap:34px;align-items:center;'
              'margin-top:4px;"><div id="mprev" style="font-size:26px;">⏮</div><div id="mplay" style="width:58px;'
              'height:58px;border-radius:50%;background:#fff;color:#000;display:flex;align-items:center;'
              'justify-content:center;font-size:24px;">▶</div><div id="mnext" style="font-size:26px;">⏭</div></div>'
              '</div><div class="set-section-title">Classics - played by the phone itself</div><div class="set-group">'
              + ''.join('<div class="set-row mtr"><div class="set-icon" style="background:#ff375f;">🎼</div>'
                        '<div class="set-label" style="font-size:14px;">%s<div style="font-size:12px;'
                        'color:rgba(255,255,255,.45);">%s</div></div></div>' % t for t in TRACKS) +
              '</div><div id="msound" style="padding:10px 4px;font-size:12px;color:rgba(255,255,255,.45);">'
              'The speaker: not opened yet</div>')


def music_live(pg, pack, full):
    pl = "nx.q('#mplay')"
    out = [patch(pg, pack, pl, "%s.textContent = '⏸'" % pl, "%s.textContent = '▶'" % pl, VAR['playing'], full)]
    out += pg.evaluate("""() => [nx.text(nx.q('#mt'), %d, %r), nx.text(nx.q('#ma'), %d, %r), nx.fill(nx.q('#mfill'), %d),
      nx.text(nx.q('#mtime'), %d, %r), nx.text(nx.q('#msound'), %d, %r), nx.hit(nx.q('#mprev'), %d, 0),
      nx.hit(nx.q('#mplay'), %d, 0), nx.hit(nx.q('#mnext'), %d, 0),
      nx.hit(nx.qa('.mtr')[0], %d, 0), nx.hit(nx.qa('.mtr')[1], %d, 1), nx.hit(nx.qa('.mtr')[2], %d, 2)]"""
                       % (V_TRACK, CHARS[V_TRACK], V_ARTIST, CHARS[V_ARTIST], F_SONG, V_SONGT, CHARS[V_SONGT], V_SOUND,
                          CHARS[V_SOUND], A_PREV, A_PLAY, A_NEXT, A_TRACK, A_TRACK, A_TRACK))
    return out


CLOCK_HTML = ('<div style="text-align:center;padding:14px 0 8px;"><div id="ct" style="font-size:44px;font-weight:200;">'
              '12:58</div><div id="cd" class="app-sub" style="margin-top:4px;">Wednesday, September 28</div></div>'
              '<div class="set-group">' '<div class="set-row" id="r-sw"><div class="set-icon" style="background:#ff9500;">'
              '⏱️</div><div class="set-label">Stopwatch</div><div class="set-arrow">›</div></div></div>'
              '<div style="display:flex;justify-content:space-between;align-items:center;">'
              '<div class="set-section-title">Alarms</div><div id="aladd" style="color:#0a84ff;font-size:17px;'
              'padding:16px 4px 6px;">+ Add</div></div><div id="alist" style="height:420px;"></div>')


def clock_live(pg, pack, full):
    return pg.evaluate("""() => [nx.text(nx.q('#ct'), %d, %r), nx.text(nx.q('#cd'), %d, %r), nx.hit(nx.q('#r-sw'), %d, %d),
      nx.hit(nx.q('#aladd'), %d, 0)]""" % (V_TIME, CHARS[V_TIME], V_DATE, CHARS[V_DATE], A_GOTO, P_STOPWATCH, A_ALADD)) + \
        [{'kind': 7, 'r': pg.evaluate("nx.rect(nx.q('#alist'))"), 'tag': 1}]


CAL_PREP = """() => {
  const b = appViewBody;
  b.children[0].textContent = 'September 2026';
  const grid = b.children[2];
  grid.innerHTML = Array.from({length: 42}, (_, i) =>
    `<div style="padding:8px 0;border-radius:50%;" data-cell="${i}">28</div>`).join('');
  nx.qa('.set-group', b).forEach(g => g.remove());
  Array.from(b.querySelectorAll('*')).filter(e => e.children.length === 0 && e.textContent.trim().toUpperCase() === 'TODAY').forEach(e => e.remove());
  const h = document.createElement('div');
  h.innerHTML = '<div style="display:flex;justify-content:space-between;align-items:center;padding:18px 4px 8px;">' +
    '<span style="font-size:13px;letter-spacing:.04em;color:rgba(255,255,255,.5);">EVENTS</span>' +
    '<span id="evadd" style="color:#0a84ff;font-size:17px;font-weight:500;">+ New Event</span></div>' +
    '<div id="elist" style="height:430px;"></div>';
  b.appendChild(h);
}"""


def cal_live(pg, pack, full):
    out = pg.evaluate("() => [nx.text(appViewBody.children[0], %d, %r), nx.hit(nx.q('#evadd'), %d, 0)]"
                      % (V_MONTHYEAR, CHARS[V_MONTHYEAR], A_EVADD))
    out.append({'kind': 7, 'r': pg.evaluate("nx.rect(nx.q('#elist'))"), 'tag': 2})
    for i in range(42):
        el = "nx.q('[data-cell=\"%d\"]')" % i
        r = pg.evaluate("nx.rect(%s)" % el)
        # today: a red disc as tall as the cell, centred (the slot draws it), then the number over it
        d = round(r[3])
        out.append({'kind': 2, 'r': [r[0] + (r[2] - d) / 2, r[1], d, d], 'value': F_TODAY, 'colour': 0xFF3B30,
                    'alpha': 255, 'radius': d / 2, 'mode': 1, 'cell': i})
        out += pg.evaluate("() => [nx.text(%s, %d, %r, {cell: %d})]" % (el, V_CELL, CHARS[V_CELL], i))
    return out


def main():
    out = sys.argv[1] if len(sys.argv) > 1 else os.path.join(REPO, 'build', 'carry', 'mobile.res')
    pack = Pack()
    with sync_playwright() as p:
        b = p.chromium.launch()
        pg = b.new_page(viewport={'width': 390, 'height': CSSH}, device_scale_factor=S)
        setup(pg)
        lock_page(pg, pack)
        home_page(pg, pack)
        home2_page(pg, pack)
        cc_page(pg, pack)
        notif_page(pg, pack)
        for a in APPS:
            live, prep = None, None
            if a == 'Settings':
                live = settings_live
            elif a == 'Calculator':
                live = calc_live
            elif a == 'Clock':
                live = clock_live
            elif a == 'Calendar':
                live, prep = cal_live, CAL_PREP
            elif a == 'Notes':
                live = notes_live
            elif a == 'Messages':
                live = messages_live
            elif a == 'Phone':
                live = phone_live
            elif a == 'Music':
                live = music_live
            body = {'Settings': SETTINGS_HTML, 'Camera': CAMERA_HTML, 'Phone': PHONE_HTML, 'Music': MUSIC_HTML,
                    'Clock': CLOCK_HTML}.get(a)
            app_page(pg, pack, a, P_APP[a], P_HOME, prep, live, body)
        # the pages of Settings (each with "< Settings" back to Settings)
        sub = [(P_WIFI, 'Wi-Fi', radio_html('📶', 'Wi-Fi', 't-wifi', 'Finding networks needs the Wi-Fi object (the chip and'
                                             ' its driver) - it comes with the network.'), sub_live(VAR['wifi'], 't-wifi')),
               (P_BT, 'Bluetooth', radio_html('🔵', 'Bluetooth', 't-bt', 'Finding devices needs the Bluetooth object - it'
                                              ' comes after Wi-Fi.'), sub_live(VAR['bluetooth'], 't-bt')),
               (P_AIR, 'Airplane Mode', back() + '<div class="set-group">' + row('✈️', '#ff9500', 'Airplane Mode', tog('t-air2'))
                + '</div>', sub_live(VAR['airplane'], 't-air2')),
               (P_DISPLAY, 'Display & Brightness', DISPLAY_HTML, display_live),
               (P_SOUNDS, 'Sounds & Haptics', SOUNDS_HTML, sounds_live),
               (P_GENERAL, 'General', GENERAL_HTML, general_live)]
        for idx, title, html, live in sub:
            app_page(pg, pack, 'Settings', idx, P_APP['Settings'], "appViewTitle.textContent = %r" % title, live, html)
        # a note, read upright (written sideways: the program's own keyboard)
        app_page(pg, pack, 'Notes', P_NOTE, P_APP['Notes'], "appViewTitle.textContent = 'Note'", note_live, '<div></div>')
        app_page(pg, pack, 'Clock', P_STOPWATCH, P_APP['Clock'], "appViewTitle.textContent = 'Stopwatch'", stopwatch_live,
                 STOPWATCH_HTML)
        b.close()
    n = pack.write(out)
    print('build_res: %s - %d bytes: %d images, %d pages, %d slots, %d fonts %s'
          % (out, n, len(pack.images), len(pack.pages), len(pack.slots), len(pack.fontkeys), pack.fontkeys))


if __name__ == '__main__':
    main()
