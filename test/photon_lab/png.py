# A PNG writer with nothing but the standard library (the lab has no numpy, no PIL).
import struct, zlib


def write_png(path, w, h, rgb):
    """rgb: bytes or list of w*h*3 values 0..255, rows top to bottom."""
    data = bytes(rgb)
    rows = b''.join(b'\x00' + data[y * w * 3:(y + 1) * w * 3] for y in range(h))

    def chunk(kind, body):
        c = struct.pack('>I', len(body)) + kind + body
        return c + struct.pack('>I', zlib.crc32(kind + body) & 0xffffffff)

    png = b'\x89PNG\r\n\x1a\n'
    png += chunk(b'IHDR', struct.pack('>IIBBBBB', w, h, 8, 2, 0, 0, 0))
    png += chunk(b'IDAT', zlib.compress(rows, 6))
    png += chunk(b'IEND', b'')
    with open(path, 'wb') as f:
        f.write(png)


def side_by_side(images, w, h, gap=4):
    """Several w x h rgb images next to each other, a dark gap between."""
    n = len(images)
    ow = n * w + (n - 1) * gap
    out = bytearray([20] * (ow * h * 3))
    for k, img in enumerate(images):
        x0 = k * (w + gap)
        for y in range(h):
            s = y * w * 3
            d = (y * ow + x0) * 3
            out[d:d + w * 3] = bytes(img[s:s + w * 3])
    return ow, h, out
