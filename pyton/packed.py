# packed.py - what the world's files are packed with, unpacked in PyTon (NinuxOS v3.1.48; T54, the ground under T53).
#
# Most of the formats in use are something simple squeezed by one method, "deflate": ZIP archives, PNG
# pictures, the streams inside PDF, .docx / .xlsx / .odt (which are ZIP archives of XML - and XML is read by
# pyton/formats.py), gzip. So the first thing the system needs to read them is this method. Here it is,
# and the two containers nearest to hand. Bytes are lists of numbers 0 .. 255.
#
#   inflate(data, at=0)        -> the bytes unpacked from a deflate stream that begins at data[at]
#   zlib_unpack(data)          -> the same for a stream with zlib's two bytes in front (PNG, PDF)
#   zip_names(data)            -> the names of the files in a ZIP archive
#   zip_read(data, name)       -> the bytes of one of them, or None
#   png_read(data)             -> {"w": width, "h": height, "dots": [0xAARRGGBB, ...] row after row}
#                                 (8 bits a channel: grey, grey + alpha, colour, colour + alpha, palette; not interlaced)
#   bmp_write(w, h, dots)      -> the bytes of a .bmp picture (24 bits) from dots 0xRRGGBB
#   bytes_text(data), text_bytes(text)   between bytes and a text (a byte a letter)
#
# What is wrong in the data is said: ValueError("...").
# The file is plain PyTon and plain Python: pyton/test.py runs examples/packed_example.py by both.

def _pk_len():
    return [3, 4, 5, 6, 7, 8, 9, 10, 11, 13, 15, 17, 19, 23, 27, 31, 35, 43, 51, 59, 67, 83, 99, 115, 131, 163, 195, 227, 258]


def _pk_lext():
    return [0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 2, 2, 2, 2, 3, 3, 3, 3, 4, 4, 4, 4, 5, 5, 5, 5, 0]


def _pk_dist():
    return [1, 2, 3, 4, 5, 7, 9, 13, 17, 25, 33, 49, 65, 97, 129, 193, 257, 385, 513, 769, 1025, 1537, 2049, 3073, 4097, 6145, 8193, 12289, 16385, 24577]


def _pk_dext():
    return [0, 0, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 8, 8, 9, 9, 10, 10, 11, 11, 12, 12, 13, 13]


def _pk_order():
    return [16, 17, 18, 0, 8, 7, 9, 6, 10, 5, 11, 4, 12, 3, 13, 2, 14, 1, 15]




def _pk_bits(d, st, n):
    # the next n bits, the lowest first; st[0] is the place, counted in bits
    v = 0
    i = 0
    p = st[0]
    while i < n:
        if (p >> 3) >= len(d):
            raise ValueError("the packed data ends too soon")
        v = v | (((d[p >> 3] >> (p & 7)) & 1) << i)
        p = p + 1
        i = i + 1
    st[0] = p
    return v


def _pk_table(lengths):
    # a code book from the lengths of its codes: [how many codes of each length, the signs in order]
    count = []
    i = 0
    while i < 16:
        count.append(0)
        i = i + 1
    for n in lengths:
        count[n] = count[n] + 1
    count[0] = 0
    offs = [0, 0]
    i = 1
    while i < 16:
        offs.append(offs[i] + count[i])
        i = i + 1
    signs = []
    i = 0
    while i < len(lengths):
        signs.append(0)
        i = i + 1
    i = 0
    while i < len(lengths):
        if lengths[i] != 0:
            signs[offs[lengths[i]]] = i
            offs[lengths[i]] = offs[lengths[i]] + 1
        i = i + 1
    return [count, signs]


def _pk_sign(d, st, table):
    # the next sign by that code book, a bit at a time
    count = table[0]
    code = 0
    first = 0
    index = 0
    n = 1
    while n < 16:
        code = code | _pk_bits(d, st, 1)
        c = count[n]
        if code - c < first:
            return table[1][index + code - first]
        index = index + c
        first = (first + c) << 1
        code = code << 1
        n = n + 1
    raise ValueError("a code that is in no book")


def inflate(data, at=0):
    pk_len = _pk_len()                  # the tables of the method (a library's functions are what a program gets)
    pk_lext = _pk_lext()
    pk_dist = _pk_dist()
    pk_dext = _pk_dext()
    pk_order = _pk_order()
    st = [at * 8]
    out = []
    last = 0
    while last == 0:
        last = _pk_bits(data, st, 1)
        kind = _pk_bits(data, st, 2)
        if kind == 0:                   # not packed: so many bytes as they are
            p = (st[0] + 7) >> 3
            if p + 4 > len(data):
                raise ValueError("the packed data ends too soon")
            n = data[p] | (data[p + 1] << 8)
            p = p + 4
            if p + n > len(data):
                raise ValueError("the packed data ends too soon")
            i = 0
            while i < n:
                out.append(data[p + i])
                i = i + 1
            st[0] = (p + n) * 8
            continue
        if kind == 3:
            raise ValueError("a block of no known kind")
        if kind == 1:                   # the fixed books
            lengths = []
            i = 0
            while i < 288:
                n = 8
                if i >= 144 and i < 256:
                    n = 9
                elif i >= 256 and i < 280:
                    n = 7
                lengths.append(n)
                i = i + 1
            lit = _pk_table(lengths)
            lengths = []
            i = 0
            while i < 30:
                lengths.append(5)
                i = i + 1
            dist = _pk_table(lengths)
        else:                           # books that come with the block
            nlen = _pk_bits(data, st, 5) + 257
            ndist = _pk_bits(data, st, 5) + 1
            ncode = _pk_bits(data, st, 4) + 4
            lengths = []
            i = 0
            while i < 19:
                lengths.append(0)
                i = i + 1
            i = 0
            while i < ncode:
                lengths[pk_order[i]] = _pk_bits(data, st, 3)
                i = i + 1
            book = _pk_table(lengths)
            lengths = []
            while len(lengths) < nlen + ndist:
                s = _pk_sign(data, st, book)
                if s < 16:
                    lengths.append(s)
                else:
                    prev = 0
                    if s == 16:
                        if len(lengths) == 0:
                            raise ValueError("a repeat with nothing before it")
                        prev = lengths[len(lengths) - 1]
                        n = 3 + _pk_bits(data, st, 2)
                    elif s == 17:
                        n = 3 + _pk_bits(data, st, 3)
                    else:
                        n = 11 + _pk_bits(data, st, 7)
                    i = 0
                    while i < n:
                        lengths.append(prev)
                        i = i + 1
            lit = _pk_table(lengths[0:nlen])
            dist = _pk_table(lengths[nlen:nlen + ndist])
        while True:
            s = _pk_sign(data, st, lit)
            if s < 256:
                out.append(s)
            elif s == 256:
                break
            else:
                s = s - 257
                if s >= 29:
                    raise ValueError("a length that is not one")
                n = pk_len[s] + _pk_bits(data, st, pk_lext[s])
                s = _pk_sign(data, st, dist)
                if s >= 30:
                    raise ValueError("a distance that is not one")
                back = pk_dist[s] + _pk_bits(data, st, pk_dext[s])
                if back > len(out):
                    raise ValueError("a copy from before the beginning")
                p = len(out) - back
                i = 0
                while i < n:
                    out.append(out[p + i])
                    i = i + 1
    return out


def zlib_unpack(data):
    if len(data) < 2 or (data[0] & 15) != 8 or ((data[0] << 8) | data[1]) % 31 != 0:
        raise ValueError("not a zlib stream")
    return inflate(data, 2)


def text_bytes(text):
    out = []
    for ch in text:
        out.append(ord(ch) & 255)
    return out


def bytes_text(data):
    return "".join([chr(b) for b in data])          # (v3.2.19: in linear time - s = s + chr(b) was square)


def _pk_num(d, at, n):
    v = 0
    i = n - 1
    while i >= 0:
        v = (v << 8) | d[at + i]
        i = i - 1
    return v


def _pk_zip(data):
    # the list at the end of a ZIP archive: [name, method, packed size, where its head lies] for each file
    at = len(data) - 22
    while at >= 0 and not (data[at] == 0x50 and data[at + 1] == 0x4B and data[at + 2] == 5 and data[at + 3] == 6):
        at = at - 1
    if at < 0:
        raise ValueError("not a ZIP archive")
    count = _pk_num(data, at + 10, 2)
    p = _pk_num(data, at + 16, 4)
    out = []
    i = 0
    while i < count:
        if p + 46 > len(data) or _pk_num(data, p, 4) != 0x02014B50:
            raise ValueError("the list of the archive is broken")
        nlen = _pk_num(data, p + 28, 2)
        name = bytes_text(data[p + 46:p + 46 + nlen])
        out.append([name, _pk_num(data, p + 10, 2), _pk_num(data, p + 20, 4), _pk_num(data, p + 42, 4)])
        p = p + 46 + nlen + _pk_num(data, p + 30, 2) + _pk_num(data, p + 32, 2)
        i = i + 1
    return out


def zip_names(data):
    out = []
    for e in _pk_zip(data):
        out.append(e[0])
    return out


def zip_read(data, name):
    for e in _pk_zip(data):
        if e[0] == name:
            p = e[3]
            p = p + 30 + _pk_num(data, p + 26, 2) + _pk_num(data, p + 28, 2)
            if e[1] == 0:
                return data[p:p + e[2]]
            if e[1] == 8:
                return inflate(data, p)
            raise ValueError("packed by a method not read here: " + str(e[1]))
    return None


def _pk_paeth(a, b, c):
    p = a + b - c
    pa = p - a
    if pa < 0:
        pa = -pa
    pb = p - b
    if pb < 0:
        pb = -pb
    pc = p - c
    if pc < 0:
        pc = -pc
    if pa <= pb and pa <= pc:
        return a
    if pb <= pc:
        return b
    return c


def png_read(data):
    head = [137, 80, 78, 71, 13, 10, 26, 10]
    if len(data) < 33 or data[0:8] != head:
        raise ValueError("not a PNG picture")
    w = 0
    h = 0
    kind = 0
    packed = []
    palette = []
    clear = []
    p = 8
    while p + 8 <= len(data):
        n = (data[p] << 24) | (data[p + 1] << 16) | (data[p + 2] << 8) | data[p + 3]
        name = bytes_text(data[p + 4:p + 8])
        body = p + 8
        if name == "IHDR":
            w = (data[body] << 24) | (data[body + 1] << 16) | (data[body + 2] << 8) | data[body + 3]
            h = (data[body + 4] << 24) | (data[body + 5] << 16) | (data[body + 6] << 8) | data[body + 7]
            kind = data[body + 9]
            if data[body + 8] != 8 or data[body + 12] != 0:
                raise ValueError("a PNG of a kind not read here (8 bits a channel, not interlaced, are)")
        elif name == "PLTE":
            palette = data[body:body + n]
        elif name == "tRNS":
            clear = data[body:body + n]
        elif name == "IDAT":
            i = 0
            while i < n:
                packed.append(data[body + i])
                i = i + 1
        elif name == "IEND":
            break
        p = body + n + 4
    channels = [1, 0, 3, 1, 2, 0, 4][kind]
    if channels == 0:
        raise ValueError("a PNG of a kind not read here")
    raw = zlib_unpack(packed)
    line = w * channels
    if len(raw) < (line + 1) * h:
        raise ValueError("the picture's data is too short")
    dots = []
    before = []
    i = 0
    while i < line:
        before.append(0)
        i = i + 1
    y = 0
    while y < h:
        at = y * (line + 1)
        f = raw[at]
        row = []
        x = 0
        while x < line:
            v = raw[at + 1 + x]
            a = 0
            c = 0
            if x >= channels:
                a = row[x - channels]
                c = before[x - channels]
            b = before[x]
            if f == 1:
                v = v + a
            elif f == 2:
                v = v + b
            elif f == 3:
                v = v + ((a + b) >> 1)
            elif f == 4:
                v = v + _pk_paeth(a, b, c)
            row.append(v & 255)
            x = x + 1
        x = 0
        while x < w:
            q = x * channels
            if kind == 0:
                dots.append(0xFF000000 | (row[q] << 16) | (row[q] << 8) | row[q])
            elif kind == 4:
                dots.append((row[q + 1] << 24) | (row[q] << 16) | (row[q] << 8) | row[q])
            elif kind == 2:
                dots.append(0xFF000000 | (row[q] << 16) | (row[q + 1] << 8) | row[q + 2])
            elif kind == 6:
                dots.append((row[q + 3] << 24) | (row[q] << 16) | (row[q + 1] << 8) | row[q + 2])
            else:
                n = row[q]
                a = 255
                if n < len(clear):
                    a = clear[n]
                dots.append((a << 24) | (palette[n * 3] << 16) | (palette[n * 3 + 1] << 8) | palette[n * 3 + 2])
            x = x + 1
        before = row
        y = y + 1
    return {"w": w, "h": h, "dots": dots}


def bmp_write(w, h, dots):
    pad = (4 - (w * 3) % 4) % 4
    size = 54 + (w * 3 + pad) * h
    out = [0x42, 0x4D]
    for v in [size, 0, 54, 40, w, h]:
        out.append(v & 255)
        out.append((v >> 8) & 255)
        out.append((v >> 16) & 255)
        out.append((v >> 24) & 255)
    for v in [1, 0, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]:
        out.append(v)
    y = h - 1
    while y >= 0:
        x = 0
        while x < w:
            d = dots[y * w + x]
            out.append(d & 255)
            out.append((d >> 8) & 255)
            out.append((d >> 16) & 255)
            x = x + 1
        i = 0
        while i < pad:
            out.append(0)
            i = i + 1
        y = y - 1
    return out
