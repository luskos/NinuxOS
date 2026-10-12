# qr_check.py - QR.asmo's reckoning under real Python (T113).
# 1. Reed-Solomon against the example printed in every description of the standard: the 16 data bytes of
#    "HELLO WORLD" at the middle level -> 196 35 39 119 235 215 231 226 93 23.
# 2. The fifteen bits of form for the middle level and pattern 0: 101010000010010.
# 3. Every square made is read back here the way a reader does it - the form bits, the pattern taken off,
#    the bytes gathered in their order, the mending bytes checked (no remainder), the text taken out.
#    This reader was written from the same understanding as the maker, so it proves that the two agree
#    and that the mending bytes are right - a phone is what proves the layout. Writes build/work/qr_check.png.
import os
import struct
import sys
import zlib

here = os.path.dirname(os.path.abspath(__file__))
src = open(os.path.join(here, '..', '..', 'apps', 'QR.asmo'), encoding='utf-8').read()
n = {}
for name in ('fill', 'fill_round', 'text', 'text_big'):
    n[name] = lambda *a: None
exec(compile(src, 'QR.asmo', 'exec'), n)
ok = True


def want(what, got, right):
    global ok
    ok = ok and got == right
    print('%-52s %s%s' % (what, 'right' if got == right else got, '' if got == right else '   WRONG, wanted ' + str(right)))


want('the mending bytes of the printed example',
     n['_mend']([32, 91, 11, 120, 209, 114, 220, 77, 67, 64, 236, 17, 236, 17, 236, 17], 10),
     [196, 35, 39, 119, 235, 215, 231, 226, 93, 23])


def read(text):
    v = n['_make'](text)
    size, M = n['size'], n['M']
    assert size == 17 + 4 * v
    bits = sum(M[i * size + 8] << i for i in range(6)) | M[7 * size + 8] << 6 | M[8 * size + 8] << 7 | M[8 * size + 7] << 8
    bits |= sum(M[8 * size + 14 - i] << i for i in range(9, 15))
    other = sum(M[8 * size + size - 1 - i] << i for i in range(8)) | sum(M[(size - 15 + i) * size + 8] << i for i in range(8, 15))
    assert bits == other, 'the two copies of the form differ'
    bits ^= 0x5412
    assert bits >> 13 == 0, 'not the middle level'
    mask = bits >> 10 & 7
    out, k = [], 0
    right = size - 1
    while right >= 1:
        if right == 6:
            right = 5
        for vert in range(size):
            for j in range(2):
                x = right - j
                y = size - 1 - vert if ((right + 1) & 2) == 0 else vert
                if n['FN'][y * size + x] == 0:
                    out.append(M[y * size + x] ^ (1 if n['_masked'](mask, x, y) else 0))
        right -= 2
    total, nb, mend = n['DATA'][v], n['BLOCKS'][v], n['MEND'][v]
    cw = [int(''.join(map(str, out[i:i + 8])), 2) for i in range(0, (total + nb * mend) * 8, 8)]
    each = total // nb
    data = []
    for b in range(nb):
        block = [cw[i * nb + b] for i in range(each)]
        ec = [cw[total + i * nb + b] for i in range(mend)]
        assert n['_mend'](block, mend) == ec, 'mending bytes wrong'
        assert n['_mend'](block + ec, mend) == [0] * mend, 'a remainder is left'
        data += block
    stream = ''.join('%08d' % int(bin(c)[2:]) for c in data)
    assert stream[:4] == '0100'
    count = int(stream[4:12], 2)
    return v, mask, bytes(int(stream[12 + 8 * i:20 + 8 * i], 2) for i in range(count)).decode('latin-1')


n['size'] = 21
n['M'][:] = [0] * 441
n['FN'][:] = [0] * 441
n['_format'](0)
want('the bits of form, middle level, pattern 0',
     ''.join(str(n['M'][8 * 21 + x]) for x in (0, 1, 2, 3, 4, 5, 7, 8)) + ''.join(str(n['M'][y * 21 + 8]) for y in (7, 5, 4, 3, 2, 1, 0)),
     '101010000010010')
for text in ('NinuxOS', 'https://github.com/luskos/NinuxOS', 'The units of the chip wrote this - 123.2 pictures a second',
             'x' * 62, 'y' * 84, 'otpauth://totp/Ninux?secret=GEZDGNBVGY3TQOJQGEZDGNBVGY3TQOJQ'):
    v, mask, back = read(text)
    want('%d letters -> size %d, pattern %d, read back' % (len(text), v, mask), back, text)
want('85 letters refused', n['_make']('z' * 85), 0)

read('https://github.com/luskos/NinuxOS')
size, M, dot = n['size'], n['M'], 8
side = (size + 8) * dot
rows = b''
for y in range(side):
    row = bytearray(b'\xff' * side)
    my = y // dot - 4
    for x in range(side):
        mx = x // dot - 4
        if 0 <= mx < size and 0 <= my < size and M[my * size + mx]:
            row[x] = 0
    rows += b'\0' + bytes(row)


def chunk(name, data):
    return struct.pack('>I', len(data)) + name + data + struct.pack('>I', zlib.crc32(name + data))


out = os.path.join(here, '..', '..', 'build', 'work', 'qr_check.png')
open(out, 'wb').write(b'\x89PNG\r\n\x1a\n' + chunk(b'IHDR', struct.pack('>IIBBBBB', side, side, 8, 0, 0, 0, 0))
                      + chunk(b'IDAT', zlib.compress(rows)) + chunk(b'IEND', b''))
print('a square of "https://github.com/luskos/NinuxOS" for a phone to try: build/work/qr_check.png')
sys.exit(0 if ok else 1)
