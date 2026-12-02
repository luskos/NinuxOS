# smooth_letters.py - the letters of the new look (v3.3.00): smooth, in the faces of the mobile version.
#
#   python tools/smooth_letters.py          writes assets/letters/letters.bin (the DATA of the object `letters`)
#                                           and build/work/letters_preview.png
#
# The owner (2 December 2026): "updating the visuals of desktop and desk2 and all the system appearance to the
# standards of the mobile version ... we can use same font and same structure". The mobile draws Inter, smooth.
# The desktop drew one face only: the kernel's letters, 8 x 16 dots, each dot on or off. This makes the object
# `letters` the system draws with instead, when it is there (pyton/ninux_system.inc, ninux_letters_*):
#
#   face 0  mono    JetBrains Mono in the kernel's own cell, 8 x 16, the same place for every letter: every
#                   program that writes text() keeps its columns and its layout - only the letters become smooth
#   face 1  ui      Inter Regular 15 px - the words of an interface (labels, menus, the taskbar)
#   face 2  title   Inter SemiBold 15 px - window titles, headings
#   face 3  big     Inter Light 28 px - large numbers and headings (the clock, a page's name)
#   face 4  small   Inter Regular 12 px - small print under a label
#
# A letter is one byte, in the order the system already uses (Windows-1251, Latin and Cyrillic, with the Spanish
# letters in the places tools/lang.py gives them). The 32 bytes under the space and those a face has no letter for
# keep the kernel's own letter (its object `font`), made smooth only at its edges.
#
# The object (DATA), little-endian:
#   'NXL1', faces (4 bytes)
#   per face, 16 bytes: line height, ascent (the baseline from the top), where its table lies, 0
#   a table per face, 256 x 12 bytes: where the letter's dots lie (4), width, height (1 each), x and y of its top
#   left from the pen (signed, 1 each), how far the pen moves (1), 3 not used
#   the dots: one byte each, 0 nothing .. 255 solid, row after row
# The system tints a letter once per colour it is asked for and keeps it (a picture: width, height, then 4 bytes a
# dot, the top byte how solid), so a letter costs one picture drawn - mixed with what is under it.
# The fonts are open (SIL Open Font License): assets/fonts/inter, assets/fonts/jetbrains, with their licences.

import os
import struct
import sys

from PIL import Image, ImageDraw, ImageFont

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.normpath(os.path.join(HERE, '..'))
sys.path.insert(0, HERE)
FONTS = os.path.join(ROOT, 'assets', 'fonts')
OUT = os.path.join(ROOT, 'assets', 'letters', 'letters.bin')

SPANISH = {0x90: 'á', 0x9A: 'é', 0x9C: 'í', 0x9D: 'ó', 0x9E: 'ú', 0x9F: 'ñ', 0x83: 'ü', 0x80: 'Á', 0x8A: 'É',
           0x8C: 'Í', 0x8D: 'Ó', 0x8E: 'Ú', 0x8F: 'Ñ', 0x81: 'Ü', 0x98: '¿', 0xAD: '¡'}     # tools/lang.py, SPANISH

FACES = [('mono', 'jetbrains/JetBrainsMono-Regular.ttf', 13.4),
         ('ui', 'inter/Inter-Regular.otf', 15),
         ('title', 'inter/Inter-SemiBold.otf', 15),
         ('big', 'inter/Inter-Light.otf', 28),
         ('small', 'inter/Inter-Regular.otf', 12)]


def letter_of(b):
    """the letter a byte is in the system, or None (drawn from the kernel's own font)"""
    if b in SPANISH:
        return SPANISH[b]
    if b < 32 or b == 127:
        return None
    try:
        c = bytes([b]).decode('cp1251')
    except UnicodeDecodeError:
        return None
    return c


def kernel_font():
    """the kernel's letters: the object `font` of the cabinet in disk.img (256 x 16 rows of 8 dots), or None"""
    path = os.path.join(ROOT, 'disk.img')
    if not os.path.exists(path):
        return None
    import build_disk
    img = bytearray(open(path, 'rb').read())
    for t in build_disk.all_tables(img):
        for e, n, lba, sectors, ident in t.entries(img):
            if n == 'font':
                at = lba * 512
                size = struct.unpack_from('<Q', img, at + 0x58)[0]
                data = struct.unpack_from('<Q', img, at + 0x10)[0]
                if size >= 4096:
                    return bytes(img[at + data:at + data + 4096])
    return None


def has_glyph(font, ch):
    try:
        return font.getmask(ch).getbbox() is not None or ch == ' '
    except Exception:
        return False


def from_kernel(kf, b):
    """a letter of the kernel's font, 8 x 16, its dots 0 or 255"""
    rows = kf[b * 16:b * 16 + 16]
    return bytes(255 if r & (0x80 >> c) else 0 for r in rows for c in range(8))


def mono_face(kf):
    font = ImageFont.truetype(os.path.join(FONTS, FACES[0][1]), FACES[0][2])
    out = []
    for b in range(256):
        ch = letter_of(b)
        if ch is not None and ch != ' ' and has_glyph(font, ch) and ch not in '\u0098':
            im = Image.new('L', (8, 16), 0)
            d = ImageDraw.Draw(im)
            w = font.getlength(ch)
            d.text((4 - w / 2, 12), ch, font=font, fill=255, anchor='ls')     # the baseline at row 12, as the kernel's
            dots = im.tobytes()
        elif kf is not None:
            dots = from_kernel(kf, b)
        else:
            dots = bytes(128)
        if not any(dots):
            out.append((0, 0, 0, 0, 8, b''))
        else:
            out.append((8, 16, 0, 0, 8, dots))
    return 16, 12, out


def ui_face(path, px, kf):
    font = ImageFont.truetype(os.path.join(FONTS, path), px)
    asc, desc = font.getmetrics()
    line = asc + desc
    out = []
    for b in range(256):
        ch = letter_of(b)
        if ch is None or not has_glyph(font, ch):
            if kf is not None and any(kf[b * 16:b * 16 + 16]):
                out.append((8, 16, 0, asc - 12, 9, from_kernel(kf, b)))
            else:
                out.append((0, 0, 0, 0, round(px * 0.28), b''))
            continue
        adv = max(1, round(font.getlength(ch)))
        if ch == ' ':
            out.append((0, 0, 0, 0, adv, b''))
            continue
        pad = 3
        W = adv + 2 * pad + px // 2
        im = Image.new('L', (W, line + 4), 0)
        ImageDraw.Draw(im).text((pad, asc + 2), ch, font=font, fill=255, anchor='ls')
        box = im.getbbox()
        if box is None:
            out.append((0, 0, 0, 0, adv, b''))
            continue
        x0, y0, x1, y1 = box
        crop = im.crop(box)
        out.append((x1 - x0, y1 - y0, x0 - pad, y0 - 2, adv, crop.tobytes()))
    return line, asc, out


def build():
    kf = kernel_font()
    faces = [mono_face(kf)] + [ui_face(p, px, kf) for _, p, px in FACES[1:]]
    head = struct.pack('<4sI', b'NXL1', len(faces))
    tables_at = len(head) + 16 * len(faces)
    dots_at = tables_at + 256 * 12 * len(faces)
    fhead = b''
    tables = b''
    dots = bytearray()
    for k, (line, asc, letters) in enumerate(faces):
        fhead += struct.pack('<IIII', line, asc, tables_at + k * 256 * 12, 0)
        for (w, h, gx, gy, adv, d) in letters:
            assert w < 256 and h < 256 and -128 <= gx < 128 and -128 <= gy < 128 and adv < 256
            tables += struct.pack('<IBBbbB3x', dots_at + len(dots) if w else 0, w, h, gx, gy, adv)
            dots += d
    data = head + fhead + tables + bytes(dots)
    os.makedirs(os.path.dirname(OUT), exist_ok=True)
    open(OUT, 'wb').write(data)
    return data, kf is not None


def draw_text(img, data, x, y, s, colour, face):
    """the same drawing the system does (ninux_letters_draw), for a preview: -> the width"""
    line, asc, tab = struct.unpack_from('<III', data, 8 + 16 * face)
    x0 = x
    for ch in s:
        b = ch.encode('cp1251', 'replace')[0]
        off, w, h, gx, gy, adv = struct.unpack_from('<IBBbbB', data, tab + b * 12)
        for j in range(h):
            for i in range(w):
                a = data[off + j * w + i]
                if a:
                    px = (x + gx + i, y + gy + j)
                    if 0 <= px[0] < img.width and 0 <= px[1] < img.height:
                        r, g, bb = img.getpixel(px)[:3]
                        cr, cg, cb = (colour >> 16) & 255, (colour >> 8) & 255, colour & 255
                        img.putpixel(px, ((cr * a + r * (255 - a)) // 255, (cg * a + g * (255 - a)) // 255,
                                          (cb * a + bb * (255 - a)) // 255))
        x += adv
    return x - x0


if __name__ == '__main__':
    data, kernel = build()
    print('letters: %d bytes, %d faces%s -> %s' % (len(data), struct.unpack_from('<I', data, 4)[0],
          '' if kernel else ' (no disk.img: the bytes under the space are left empty)', OUT))
