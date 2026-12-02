# look_preview.py - a picture of the new look (v3.3.00) drawn here the way the system draws it: the kernel's frame in
# its new colours, the title and the words in the faces of the object `letters`, a program's text in face 0.
#   python tools/look_preview.py [OUT.png]          (default build/work/look_v33.png)
# Not the system itself - its geometry and colours copied from kernel/Kernel.kasm (api_window) and
# pyton/ninux_system.inc (sys_window), so that the look can be judged before a stick is made.
import os
import struct
import sys

from PIL import Image, ImageDraw

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.normpath(os.path.join(HERE, '..'))
sys.path.insert(0, HERE)
import smooth_letters as sl     # noqa: E402

DATA = open(os.path.join(ROOT, 'assets', 'letters', 'letters.bin'), 'rb').read()


def rgb(c):
    return ((c >> 16) & 255, (c >> 8) & 255, c & 255)


def rr(d, x, y, w, h, c, r):
    if r:
        d.rounded_rectangle([x, y, x + w - 1, y + h - 1], r, fill=rgb(c))
    else:
        d.rectangle([x, y, x + w - 1, y + h - 1], fill=rgb(c))


def width(s, face):
    line, asc, tab = struct.unpack_from('<III', DATA, 8 + 16 * face)
    return sum(DATA[tab + ch.encode('cp1251', 'replace')[0] * 12 + 8] for ch in s)


def window(img, x, y, w, h, title, light=False):
    d = ImageDraw.Draw(img, 'RGBA')
    d.rounded_rectangle([x - 3, y + 3, x + w + 2, y + h + 10], 16, fill=(0, 0, 0, 0x22))
    d.rounded_rectangle([x - 1, y + 2, x + w, y + h + 5], 14, fill=(0, 0, 0, 0x30))
    if not light:
        rr(d, x, y, w, h, 0x3A3A3C, 12)
        rr(d, x + 1, y + 1, w - 2, h - 2, 0x1C1C1E, 11)
        rr(d, x + 1, y + 1, w - 2, 0x28, 0x2C2C2E, 11)
        rr(d, x + 1, y + 0x1d, w - 2, 12, 0x1C1C1E, 0)
        rr(d, x + 1, y + 0x1d, w - 2, 1, 0x38383A, 0)
        rr(d, x + 12, y + 9, 12, 12, 0xFFFFFF, 6)
    else:
        rr(d, x, y, w, h, 0xC7C7CC, 12)
        rr(d, x + 1, y + 1, w - 2, h - 2, 0xF2F2F7, 11)
        rr(d, x + 1, y + 1, w - 2, 0x28, 0xF7F7F9, 11)
        rr(d, x + 1, y + 0x1d, w - 2, 12, 0xF2F2F7, 0)
        rr(d, x + 1, y + 0x1d, w - 2, 1, 0xD1D1D6, 0)
        rr(d, x + 12, y + 9, 12, 12, 0xB4B4BA, 6)
        rr(d, x + 13, y + 10, 10, 10, 0xFFFFFF, 5)
    rr(d, x + 0x1e, y + 9, 12, 12, 0x00966E, 6)
    rr(d, x + 0x30, y + 9, 12, 12, 0xD62612, 6)
    tw = width(title, 2)
    tx = max(0x46, (w - tw) // 2) + x
    sl.draw_text(img, DATA, tx, y + 6, title, 0x1C1C1E if light else 0xF2F2F7, 2)


def main(out):
    W, H = 1024, 640
    img = Image.new('RGB', (W, H))
    px = img.load()
    for j in range(H):
        for i in range(W):
            t, u = i / W, j / H
            px[i, j] = (int(40 + 120 * t * (1 - u)), int(30 + 60 * u), int(90 + 120 * (1 - t) * u + 40 * t))
    d = ImageDraw.Draw(img, 'RGBA')
    names = ['Files', 'Notepad', 'Base', 'Settings', 'Socials', 'Doom', 'Interfacer', 'Projector']
    cols = [0x0A84FF, 0xFF9F0A, 0x30D158, 0x8E8E93, 0xFF375F, 0x8B0000, 0x5E5CE6, 0x64D2FF]
    for k, n in enumerate(names):
        x, y = 20 + (k % 2) * 96, 20 + (k // 2) * 92
        rr(d, x + 24, y + 4, 48, 48, 0x2C2C2E, 12)
        rr(d, x + 28, y + 8, 40, 40, cols[k], 10)
        w = width(n, 1)
        sl.draw_text(img, DATA, x + 48 - w // 2 + 1, y + 57, n, 0x000000, 1)
        sl.draw_text(img, DATA, x + 48 - w // 2, y + 56, n, 0xFFFFFF, 1)
    window(img, 230, 30, 520, 300, 'Base')
    for k, line in enumerate(['Base keeps tables in the place of the disk that is the database\'s own.',
                              'The name of a table (a new name makes a new table):', '',
                              'To try it:  1. type  people  and press Enter',
                              '            2. type  name town age  and press Enter']):
        sl.draw_text(img, DATA, 246, 76 + k * 20, line[:60], 0xF2F2F7 if k < 2 else 0x8E8E93, 0)
    sl.draw_text(img, DATA, 246, 300, 'Enter: go on   ESC closes', 0x8E8E93, 0)
    window(img, 470, 250, 520, 300, 'Notepad - iOS day', light=True)
    for k, line in enumerate(['Здравей, България!', 'The letters of NinuxOS Mobile on the desk:',
                              'Inter for the words, JetBrains Mono for text.']):
        sl.draw_text(img, DATA, 486, 296 + k * 20, line, 0x1C1C1E, 0)
    sl.draw_text(img, DATA, 486, 380, '14:52', 0x1C1C1E, 3)
    sl.draw_text(img, DATA, 486, 418, 'Сряда, 2 декември 2026', 0x6E6E73, 4)
    TB = 34
    rr(d, 0, H - TB, W, TB, 0x2C2C2E, 0)
    rr(d, 0, H - TB, W, 1, 0x38383A, 0)
    rr(d, 8, H - TB + 5, 28, 24, 0x0A84FF, 8)
    sl.draw_text(img, DATA, 18, H - TB + 9, 'N', 0xF2F2F7, 0)
    rr(d, 42, H - TB + 5, 28, 24, 0x3A3A3C, 8)
    sl.draw_text(img, DATA, 48, H - TB + 9, '>_', 0x00966E, 0)
    for k, (n, on) in enumerate([('Base', 1), ('Notepad', 0)]):
        x = 80 + k * 112
        rr(d, x, H - TB + 5, 104, 24, 0x0A84FF if on else 0x3A3A3C, 8)
        sl.draw_text(img, DATA, x + 52 - width(n, 1) // 2, H - TB + 7, n, 0xF2F2F7, 1)
    sl.draw_text(img, DATA, 312, H - TB + 7, 'Desk2: the new desktop. Right button: a menu.', 0xFF9F0A, 1)
    img.save(out)
    return out


if __name__ == '__main__':
    print(main(sys.argv[1] if len(sys.argv) > 1 else os.path.join(ROOT, 'build', 'work', 'look_v33.png')))
