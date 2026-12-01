#!/usr/bin/env python3
# preview.py - the pack (build_res.py) drawn on the PC as phone.py draws it: a check of the pack, page by page.
#   python3 tools/mobile/preview.py PACK OUTDIR [--hits]      one PNG per page; --hits outlines the tap regions
import io
import os
import struct
import sys

from PIL import Image, ImageDraw


def load(path):
    b = open(path, 'rb').read()
    h = struct.unpack_from('<12i', b, 0)
    nimg, npg, nsl, nf, oi, op, os_, of = h[1:9]
    images = [struct.unpack_from('<4i', b, oi + 16 * i) for i in range(nimg)]
    pages = [struct.unpack_from('<8i', b, op + 32 * i) for i in range(npg)]
    slots = [struct.unpack_from('<12i', b, os_ + 48 * i) for i in range(nsl)]
    fonts = [struct.unpack_from('<i', b, of + 4 * i)[0] for i in range(nf)]
    return b, images, pages, slots, fonts


def image(b, e):
    w, h, off, ln = e
    return Image.open(io.BytesIO(b[off:off + ln])).convert('RGB')


def text(img, b, fontoff, s, x, y, align, colour, alpha):
    px, gt = struct.unpack_from('<2i', b, fontoff)
    gl = [struct.unpack_from('<6i', b, fontoff + 16 + 24 * c) for c in range(128)]
    width = sum(gl[ord(c) if ord(c) < 128 else 127][0] for c in s)
    if align == 1:
        x -= width // 2
    elif align == 2:
        x -= width
    r, g, bl = colour >> 16, (colour >> 8) & 255, colour & 255
    pxs = img.load()
    for c in s:
        adv, bx, by, bw, bh, off = gl[ord(c) if ord(c) < 128 else 127]
        a0 = fontoff + gt + off
        for j in range(bh):
            for i in range(bw):
                a = b[a0 + j * bw + i] * alpha // 255
                if a:
                    X, Y = x + bx + i, y + by + j
                    if 0 <= X < img.width and 0 <= Y < img.height:
                        p = pxs[X, Y]
                        pxs[X, Y] = tuple((p[k] * (255 - a) + (r, g, bl)[k] * a) // 255 for k in range(3))
        x += adv


SAMPLE = {1: '7:51', 2: 'Tuesday, December 1', 3: 'Tuesday', 4: '1', 5: '64%', 6: '1234', 7: 'December 2026',
          9: '318 MB', 10: '2h 5m', 11: '', 12: 'December'}


def main():
    b, images, pages, slots, fonts = load(sys.argv[1])
    out = sys.argv[2]
    os.makedirs(out, exist_ok=True)
    hits = '--hits' in sys.argv
    for pi, pg in enumerate(pages):
        img = image(b, images[pg[0]])
        d = ImageDraw.Draw(img)
        for s in slots[pg[3]:pg[3] + pg[4]]:
            k, _, x, y, w, h = s[:6]
            if k == 4:
                img.paste(image(b, images[s[7]]), (x, y))
            elif k == 2:
                frac = {20: 64, 21: 70, 22: 50, 23: 40}.get(s[6], 0)
                if s[10] == 1:
                    if s[11] == 3:
                        d.ellipse((x, y, x + w, y + h), fill=(255, 59, 48))
                    continue
                c = s[7]
                d.rounded_rectangle((x, y, x + w * frac // 100, y + h), radius=s[8], fill=(c >> 16, (c >> 8) & 255, c & 255))
            elif k == 1:
                v = s[6]
                t = SAMPLE.get(v, '')
                if v == 8:
                    cell = s[11] >> 8
                    t = str(cell - 1) if 1 <= cell - 1 <= 31 else ''
                if s[11] & 1:
                    t = t.upper()
                text(img, b, fonts[s[7]], t, x, y, s[8], s[9], s[10])
            elif k == 3 and hits:
                d.rectangle((x, y, x + w, y + h), outline=(255, 0, 255))
        img.save(os.path.join(out, 'page%02d.png' % pi))
    print('preview: %d pages -> %s' % (len(pages), out))


if __name__ == '__main__':
    main()
