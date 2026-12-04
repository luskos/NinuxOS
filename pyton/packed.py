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
#   crc32(data)                -> the CRC-32 of the bytes (ZIP's, PNG's)                     (v3.2.45, T46)
#   zip_write(entries)         -> the bytes of a ZIP archive of [[name, bytes], ...], stored as they are (v3.2.45, T46)
#   pdf_text(data)             -> the text of a PDF, page after page: its streams unpacked, the text operators read
#                                 (Tj, TJ, ', "; a new line on Td/TD/T*/ET) - for PDFs whose fonts keep letters as letters
#   office_text(data)          -> the text of a .docx (word/document.xml) or an .odt (content.xml)     (v3.2.45, T53/T54)
#   gzip_unpack, html_text, rtf_text, xlsx_text, pptx_text, epub_text: v3.3.28 (T54), written at their place below
#   cp_letter, utf8_text: v3.3.29 - the letters of UTF-8 in the system's own (Windows-1251), at the end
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


# ---- v3.2.45 (T46, T53, T54): writing a ZIP; the text of a PDF, of a .docx and an .odt ------------------------------
def crc32(data):
    # (its table made each time: a library brings only its functions into a program, no values)
    table = []
    n = 0
    while n < 256:
        c = n
        k = 0
        while k < 8:
            if c & 1:
                c = 0xEDB88320 ^ (c >> 1)
            else:
                c = c >> 1
            k = k + 1
        table.append(c)
        n = n + 1
    c = 0xFFFFFFFF
    for b in data:
        c = table[(c ^ b) & 255] ^ (c >> 8)
    return c ^ 0xFFFFFFFF


def _pk_put(out, v, n):
    i = 0
    while i < n:
        out.append(v & 255)
        v = v >> 8
        i = i + 1


def zip_write(entries):
    out = []
    central = []
    for e in entries:
        name = text_bytes(e[0])
        data = e[1]
        crc = crc32(data)
        at = len(out)
        _pk_put(out, 0x04034B50, 4)
        _pk_put(out, 20, 2)
        _pk_put(out, 0, 2)                  # flags
        _pk_put(out, 0, 2)                  # method 0: stored
        _pk_put(out, 0, 4)                  # time, date
        _pk_put(out, crc, 4)
        _pk_put(out, len(data), 4)
        _pk_put(out, len(data), 4)
        _pk_put(out, len(name), 2)
        _pk_put(out, 0, 2)
        out.extend(name)
        out.extend(data)
        c = []
        _pk_put(c, 0x02014B50, 4)
        _pk_put(c, 20, 2)
        _pk_put(c, 20, 2)
        _pk_put(c, 0, 2)
        _pk_put(c, 0, 2)
        _pk_put(c, 0, 4)
        _pk_put(c, crc, 4)
        _pk_put(c, len(data), 4)
        _pk_put(c, len(data), 4)
        _pk_put(c, len(name), 2)
        _pk_put(c, 0, 2)
        _pk_put(c, 0, 2)
        _pk_put(c, 0, 2)
        _pk_put(c, 0, 2)
        _pk_put(c, 0, 4)
        _pk_put(c, at, 4)
        c.extend(name)
        central.append(c)
    start = len(out)
    for c in central:
        out.extend(c)
    size = len(out) - start
    _pk_put(out, 0x06054B50, 4)
    _pk_put(out, 0, 2)
    _pk_put(out, 0, 2)
    _pk_put(out, len(entries), 2)
    _pk_put(out, len(entries), 2)
    _pk_put(out, size, 4)
    _pk_put(out, start, 4)
    _pk_put(out, 0, 2)
    return out


def _pk_find(d, word, at):
    w = text_bytes(word)
    n = len(w)
    last = len(d) - n
    while at <= last:
        if d[at] == w[0]:
            k = 1
            while k < n and d[at + k] == w[k]:
                k = k + 1
            if k == n:
                return at
        at = at + 1
    return -1


def _pdf_string(d, i, out):
    # a (literal) string from d[i] == '(' on: its letters into out; -> where it ends
    depth = 1
    i = i + 1
    while i < len(d) and depth > 0:
        c = d[i]
        if c == 92 and i + 1 < len(d):              # \
            n = d[i + 1]
            if n == 110:
                out.append(10)
            elif n == 116:
                out.append(9)
            elif n >= 48 and n <= 55:
                v = 0
                k = 0
                while k < 3 and i + 1 < len(d) and d[i + 1] >= 48 and d[i + 1] <= 55:
                    v = v * 8 + d[i + 1] - 48
                    i = i + 1
                    k = k + 1
                out.append(v & 255)
                i = i + 1
                continue
            elif n != 13 and n != 10:
                out.append(n)
            i = i + 2
            continue
        if c == 40:
            depth = depth + 1
        elif c == 41:
            depth = depth - 1
            if depth == 0:
                return i + 1
        out.append(c)
        i = i + 1
    return i


def _pdf_ops(d, out):
    # the text operators of one content stream: the letters of its strings, a new line where a line begins
    i = 0
    n = len(d)
    word = []
    had = 0
    inarr = 0
    while i < n:
        c = d[i]
        if c == 40:
            i = _pdf_string(d, i, out)
            had = 1
            continue
        if c == 60 and i + 1 < n and d[i + 1] != 60:   # <hex string>
            j = i + 1
            hexd = []
            while j < n and d[j] != 62:
                hexd.append(d[j])
                j = j + 1
            k = 0
            digits = []
            for h in hexd:
                if (h >= 48 and h <= 57) or (h >= 65 and h <= 70) or (h >= 97 and h <= 102):
                    digits.append(h)
            while k + 1 < len(digits):
                hi = digits[k]
                lo = digits[k + 1]
                v = 0
                for x in [hi, lo]:
                    if x <= 57:
                        v = v * 16 + x - 48
                    elif x <= 70:
                        v = v * 16 + x - 55
                    else:
                        v = v * 16 + x - 87
                if v != 0:
                    out.append(v)
                k = k + 2
            i = j + 1
            had = 1
            continue
        if c == 91:
            inarr = 1
        elif c == 93:
            inarr = 0
        if inarr == 1 and c == 45 and i + 1 < n and d[i + 1] >= 48 and d[i + 1] <= 57:
            v = 0
            j = i + 1
            while j < n and d[j] >= 48 and d[j] <= 57:
                v = v * 10 + d[j] - 48
                j = j + 1
            if v >= 200:                            # in a TJ array a big step back between two strings: a space
                out.append(32)
            i = j
            continue
        if (c >= 65 and c <= 90) or (c >= 97 and c <= 122) or c == 39 or c == 34 or c == 42:
            word.append(c)
        else:
            if len(word) > 0:
                w = bytes_text(word)
                if (w == "Td" or w == "TD" or w == "T*" or w == "ET" or w == "'" or w == chr(34)) and had == 1:
                    out.append(10)
                    had = 0
                elif w == "TJ" or w == "Tj":
                    pass
                word = []
        i = i + 1


def pdf_text(data):
    out = []
    at = 0
    while True:
        s = _pk_find(data, "stream", at)
        if s < 0:
            break
        if s >= 3 and data[s - 3] == 101 and data[s - 2] == 110 and data[s - 1] == 100:   # "endstream"
            at = s + 6
            continue
        e = _pk_find(data, "endstream", s + 6)
        if e < 0:
            break
        head_from = s - 400
        if head_from < 0:
            head_from = 0
        head = bytes_text(data[head_from:s])
        p = s + 6
        if p < len(data) and data[p] == 13:
            p = p + 1
        if p < len(data) and data[p] == 10:
            p = p + 1
        body = data[p:e]
        last = head.rfind("obj")
        if last >= 0:
            head = head[last:]
        if head.find("/Image") >= 0 or head.find("/FontFile") >= 0 or head.find("/XRef") >= 0:
            at = e + 9
            continue
        if head.find("/FlateDecode") >= 0:
            try:
                body = zlib_unpack(body)
            except ValueError:
                at = e + 9
                continue
        elif head.find("/Filter") >= 0:
            at = e + 9
            continue
        before = len(out)
        _pdf_ops(body, out)
        if len(out) > before:
            out.append(10)
            out.append(10)
        at = e + 9
    return bytes_text(out)


def _xml_text(x):
    # the letters of an XML document, its marks taken out; a paragraph (</w:p>, </text:p>, <text:h>) a line
    out = []
    i = 0
    n = len(x)
    while i < n:
        c = x[i]
        if c == "<":
            j = x.find(">", i)
            if j < 0:
                break
            tag = x[i + 1:j]
            if tag == "/w:p" or tag == "/text:p" or tag == "/text:h" or tag.startswith("w:br") or tag.startswith("text:line-break"):
                out.append(chr(10))
            elif tag.startswith("w:tab") or tag.startswith("text:tab"):
                out.append(chr(9))
            i = j + 1
            continue
        if c == "&":
            j = x.find(";", i)
            if j > 0 and j - i < 8:
                ent = x[i + 1:j]
                if ent == "amp":
                    out.append("&")
                elif ent == "lt":
                    out.append("<")
                elif ent == "gt":
                    out.append(">")
                elif ent == "quot":
                    out.append(chr(34))
                elif ent == "apos":
                    out.append("'")
                i = j + 1
                continue
        out.append(c)
        i = i + 1
    return "".join(out)


def office_text(data):
    for name in ["word/document.xml", "content.xml"]:
        part = zip_read(data, name)
        if part is not None:
            return _xml_text(utf8_text(part))
    raise ValueError("neither a .docx nor an .odt (no word/document.xml, no content.xml)")


# ---- v3.3.28 (T54): more of the formats in use - all of them text the user reads in Reader -----------------------
#   gzip_unpack(data)          -> the bytes of a .gz (its CRC-32 and length checked)
#   html_text(text)            -> the letters of an HTML page: marks out, scripts and styles out, a line a paragraph
#   rtf_text(text)             -> the letters of an .rtf: control words out, \par a line, \'hh and \uN letters
#   xlsx_text(data)            -> the cells of an .xlsx, a row a line, the cells parted by tabs, sheet after sheet
#   pptx_text(data)            -> the text of a .pptx, slide after slide
#   epub_text(data)            -> the text of an .epub, its chapters in the order of the book

def gzip_unpack(data):
    if len(data) < 18 or data[0] != 31 or data[1] != 139 or data[2] != 8:
        raise ValueError("not a gzip file")
    flags = data[3]
    p = 10
    if flags & 4:
        p = p + 2 + _pk_num(data, p, 2)
    if flags & 8:
        while p < len(data) and data[p] != 0:
            p = p + 1
        p = p + 1
    if flags & 16:
        while p < len(data) and data[p] != 0:
            p = p + 1
        p = p + 1
    if flags & 2:
        p = p + 2
    out = inflate(data, p)
    n = len(data)
    if crc32(out) != _pk_num(data, n - 8, 4) or (len(out) & 0xFFFFFFFF) != _pk_num(data, n - 4, 4):
        raise ValueError("the gzip file is broken (its sum or length is not what was packed)")
    return out


def _ml_entity(x, i, out):
    # &name; or &#NN; / &#xHH; at x[i] -> where the text goes on (a letter past 255 is "?": a byte a letter here)
    j = x.find(";", i)
    if j < 0 or j - i > 10:
        out.append("&")
        return i + 1
    ent = x[i + 1:j]
    v = -1
    if ent == "amp":
        v = 38
    elif ent == "lt":
        v = 60
    elif ent == "gt":
        v = 62
    elif ent == "quot":
        v = 34
    elif ent == "apos":
        v = 39
    elif ent == "nbsp":
        v = 32
    elif len(ent) > 1 and ent[0] == "#":
        v = 0
        hexa = ent[1] == "x" or ent[1] == "X"
        k = 1
        if hexa:
            k = 2
        while k < len(ent):
            c = ent[k].lower()
            d = "0123456789abcdef".find(c)
            if d < 0 or (d > 9 and not hexa):
                v = -1
                break
            if hexa:
                v = v * 16 + d
            else:
                v = v * 10 + d
            k = k + 1
    if v < 0:
        out.append("&")
        return i + 1
    out.append(cp_letter(v))            # (v3.3.29: in the system's letters)
    return j + 1


def html_text(x):
    lines = ["p", "/p", "br", "br/", "/div", "/h1", "/h2", "/h3", "/h4", "/h5", "/h6", "/li", "/tr", "/title", "hr", "/blockquote", "/pre"]
    out = []
    i = 0
    n = len(x)
    space = False
    while i < n:
        c = x[i]
        if c == "<":
            if x[i:i + 4] == "<!--":
                j = x.find("-->", i)
                if j < 0:
                    break
                i = j + 3
                continue
            j = x.find(">", i)
            if j < 0:
                break
            tag = x[i + 1:j].strip().lower()
            name = tag.split(" ")[0]
            if name == "script" or name == "style":
                k = x.lower().find("</" + name, j)
                if k < 0:
                    break
                j = x.find(">", k)
                if j < 0:
                    break
            elif name in lines:
                out.append(chr(10))
                space = False
            elif name == "td" or name == "th":
                out.append(chr(9))
            i = j + 1
            continue
        if c == " " or c == chr(9) or c == chr(10) or c == chr(13):
            if not space and len(out) > 0 and out[len(out) - 1] != chr(10):
                out.append(" ")
            space = True
            i = i + 1
            continue
        space = False
        if c == "&":
            i = _ml_entity(x, i, out)
            continue
        out.append(c)
        i = i + 1
    t = "".join(out)
    while t.find(chr(10) + chr(10) + chr(10)) >= 0:
        t = t.replace(chr(10) + chr(10) + chr(10), chr(10) + chr(10))
    return t.strip()


def rtf_text(x):
    skip = ["fonttbl", "colortbl", "stylesheet", "info", "pict", "header", "footer", "listtable", "listoverridetable", "themedata", "datastore", "xmlnstbl", "generator"]
    out = []
    cyr = x.find(chr(92) + "ansicpg1251") >= 0
    depth = 0
    hidden = -1                         # the depth of a group not shown (-1: none)
    after_u = 0
    i = 0
    n = len(x)
    while i < n:
        c = x[i]
        if c == "{":
            depth = depth + 1
            if x[i + 1:i + 3] == "\\*" and hidden < 0:
                hidden = depth
            i = i + 1
            continue
        if c == "}":
            if hidden == depth:
                hidden = -1
            depth = depth - 1
            i = i + 1
            continue
        if c == chr(13) or c == chr(10):
            i = i + 1
            continue
        if c == "\\":
            d = x[i + 1:i + 2]
            if d == "\\" or d == "{" or d == "}":
                if hidden < 0:
                    out.append(d)
                i = i + 2
                continue
            if d == "'":
                v = "0123456789abcdef".find(x[i + 2:i + 3].lower()) * 16 + "0123456789abcdef".find(x[i + 3:i + 4].lower())
                if hidden < 0 and v >= 0:
                    if after_u > 0:
                        after_u = after_u - 1
                    elif cyr or v < 128:
                        out.append(chr(v))      # a document in Cyrillic (ansicpg1251): its bytes are ours
                    else:
                        out.append(cp_letter(v))   # else Western (1252), much as Latin-1
                i = i + 4
                continue
            j = i + 1
            while j < n and ((x[j] >= "a" and x[j] <= "z") or (x[j] >= "A" and x[j] <= "Z")):
                j = j + 1
            word = x[i + 1:j]
            k = j
            if k < n and x[k] == "-":
                k = k + 1
            while k < n and x[k] >= "0" and x[k] <= "9":
                k = k + 1
            num = x[j:k]
            if k < n and x[k] == " ":
                k = k + 1
            i = k
            if len(word) == 0:
                i = j + 1                   # a control sign: \~ \- \_ and the like
                if d == "~" and hidden < 0:
                    out.append(" ")
                continue
            if word in skip:
                if hidden < 0:
                    hidden = depth
            elif hidden < 0:
                if word == "par" or word == "line" or word == "row":
                    out.append(chr(10))
                elif word == "tab" or word == "cell":
                    out.append(chr(9))
                elif word == "u" and len(num) > 0:
                    v = int(num)
                    if v < 0:
                        v = v + 65536
                    out.append(cp_letter(v))
                    after_u = 1
            continue
        if hidden < 0:
            if after_u > 0:
                after_u = after_u - 1
            else:
                out.append(c)
        i = i + 1
    return "".join(out).strip()


def _ml_tags(x, tag):
    # the texts inside every <tag ...>...</tag> of x, in order (entities read)
    found = []
    at = 0
    while True:
        i = x.find("<" + tag, at)
        if i < 0:
            break
        e = x.find(">", i)
        if e < 0:
            break
        nx = x[i + len(tag) + 1:i + len(tag) + 2]
        if nx != ">" and nx != " " and nx != "/":
            at = e + 1
            continue
        if x[e - 1] == "/":
            found.append("")
            at = e + 1
            continue
        j = x.find("</" + tag + ">", e)
        if j < 0:
            break
        out = []
        k = e + 1
        while k < j:
            if x[k] == "&":
                k = _ml_entity(x, k, out)
            elif x[k] == "<":
                m = x.find(">", k)
                if m < 0 or m > j:
                    break
                k = m + 1
            else:
                out.append(x[k])
                k = k + 1
        found.append("".join(out))
        at = j + len(tag) + 3
    return found


def _ml_attr(tag, name):
    # the value of name="..." in the text of a tag, "" when none
    i = tag.find(" " + name + "=")
    if i < 0:
        return ""
    q = tag[i + len(name) + 2:i + len(name) + 3]
    j = tag.find(q, i + len(name) + 3)
    if j < 0:
        return ""
    return tag[i + len(name) + 3:j]


def _ml_col(ref):
    # "C7" -> 2 (the letters of a cell's name, counted from 0)
    v = 0
    for ch in ref:
        if ch >= "A" and ch <= "Z":
            v = v * 26 + ord(ch) - 64
        else:
            break
    return v - 1


def xlsx_text(data):
    shared = []
    part = zip_read(data, "xl/sharedStrings.xml")
    if part is not None:
        sx = utf8_text(part)
        for si in _ml_tags(sx, "si"):
            shared.append(si)
    out = []
    s = 1
    while True:
        part = zip_read(data, "xl/worksheets/sheet" + str(s) + ".xml")
        if part is None:
            break
        x = utf8_text(part)
        out.append("== sheet " + str(s))
        at = 0
        while True:
            r = x.find("<row", at)
            if r < 0:
                break
            re_ = x.find("</row>", r)
            if re_ < 0:
                re_ = len(x)
            cells = []
            c = x.find("<c ", r)
            while c >= 0 and c < re_:
                ce = x.find(">", c)
                head = x[c:ce + 1]
                val = ""
                if head[len(head) - 2] != "/":
                    end = x.find("</c>", ce)
                    body = x[ce + 1:end]
                    kind = _ml_attr(head, "t")
                    if kind == "inlineStr":
                        ts = _ml_tags(body, "t")
                        val = "".join(ts)
                    else:
                        vs = _ml_tags(body, "v")
                        if len(vs) > 0:
                            val = vs[0]
                        if kind == "s" and len(val) > 0:
                            k = int(val)
                            if k >= 0 and k < len(shared):
                                val = shared[k]
                    c = x.find("<c ", end)
                else:
                    c = x.find("<c ", ce)
                col = _ml_col(_ml_attr(head, "r"))
                while len(cells) < col:
                    cells.append("")
                cells.append(val)
            out.append(chr(9).join(cells))
            at = re_ + 1
        s = s + 1
    if s == 1:
        raise ValueError("not an .xlsx (no xl/worksheets/sheet1.xml)")
    return chr(10).join(out)


def pptx_text(data):
    out = []
    s = 1
    while True:
        part = zip_read(data, "ppt/slides/slide" + str(s) + ".xml")
        if part is None:
            break
        x = utf8_text(part)
        out.append("== slide " + str(s))
        at = 0
        while True:
            p = x.find("<a:p>", at)
            p2 = x.find("<a:p ", at)
            if p < 0 or (p2 >= 0 and p2 < p):
                p = p2
            if p < 0:
                break
            e = x.find("</a:p>", p)
            if e < 0:
                break
            ln = "".join(_ml_tags(x[p:e], "a:t"))
            if len(ln) > 0:
                out.append(ln)
            at = e + 6
        out.append("")
        s = s + 1
    if s == 1:
        raise ValueError("not a .pptx (no ppt/slides/slide1.xml)")
    return chr(10).join(out).strip()


def epub_text(data):
    c = zip_read(data, "META-INF/container.xml")
    if c is None:
        raise ValueError("not an .epub (no META-INF/container.xml)")
    cx = bytes_text(c)
    i = cx.find("<rootfile ")
    if i < 0:
        raise ValueError("the .epub names no book in it")
    opf = _ml_attr(cx[i:cx.find(">", i) + 1], "full-path")
    o = zip_read(data, opf)
    if o is None:
        raise ValueError("the .epub's book is not in it: " + opf)
    ox = bytes_text(o)
    base = opf[0:opf.rfind("/") + 1]
    ids = []
    hrefs = []
    at = 0
    while True:
        i = ox.find("<item ", at)
        if i < 0:
            break
        e = ox.find(">", i)
        tag = ox[i:e + 1]
        ids.append(_ml_attr(tag, "id"))
        hrefs.append(_ml_attr(tag, "href"))
        at = e + 1
    out = []
    at = 0
    while True:
        i = ox.find("<itemref ", at)
        if i < 0:
            break
        e = ox.find(">", i)
        idref = _ml_attr(ox[i:e + 1], "idref")
        at = e + 1
        k = 0
        while k < len(ids):
            if ids[k] == idref:
                part = zip_read(data, base + hrefs[k])
                if part is not None:
                    out.append(html_text(utf8_text(part)))
                break
            k = k + 1
    return (chr(10) + chr(10)).join(out)


# ---- v3.3.29 (T54): the letters of the world in the letters of the system ---------------------------------------
# NinuxOS keeps a letter in one byte, as Windows-1251 (Cyrillic at 0xC0 - 0xFF); the documents of the world keep
# theirs as UTF-8 (.docx, .odt, .xlsx, .pptx, .epub always). These turn the one into the other:
#   cp_letter(code)            -> the system's letter for a code of Unicode ("?" when it has none; a Latin letter with
#                                 a mark is given without it: e for e-acute)
#   utf8_text(data)            -> the text of bytes in UTF-8, in the system's letters; bytes that are not UTF-8 are
#                                 taken as they are (a text written here already)

def cp_letter(v):
    if v < 128:
        return chr(v)
    if v >= 0x410 and v <= 0x44F:
        return chr(v - 0x410 + 0xC0)
    if v >= 0xC0 and v <= 0xFF:
        return "AAAAAAACEEEEIIIIDNOOOOOxOUUUUYPsaaaaaaaceeeeiiiidnooooo/ouuuuypy"[v - 0xC0]
    codes = [0x401, 0x451, 0x2013, 0x2014, 0x2018, 0x2019, 0x201A, 0x201C, 0x201D, 0x201E, 0x2020, 0x2021, 0x2022,
             0x2026, 0x2030, 0x2039, 0x203A, 0x20AC, 0x2116, 0x2122, 0x402, 0x403, 0x404, 0x405, 0x406, 0x407, 0x408,
             0x409, 0x40A, 0x40B, 0x40C, 0x40E, 0x40F, 0x452, 0x453, 0x454, 0x455, 0x456, 0x457, 0x458, 0x459, 0x45A,
             0x45B, 0x45C, 0x45E, 0x45F, 0x490, 0x491, 0xA0, 0xA4, 0xA6, 0xA7, 0xA9, 0xAB, 0xAC, 0xAD, 0xAE, 0xB0, 0xB1,
             0xB5, 0xB6, 0xB7, 0xBB]
    bytes_ = [0xA8, 0xB8, 0x96, 0x97, 0x91, 0x92, 0x82, 0x93, 0x94, 0x84, 0x86, 0x87, 0x95,
              0x85, 0x89, 0x8B, 0x9B, 0x88, 0xB9, 0x99, 0x80, 0x81, 0xAA, 0xBD, 0xB2, 0xAF, 0xA3,
              0x8A, 0x8C, 0x8E, 0x8D, 0xA1, 0x8F, 0x90, 0x83, 0xBA, 0xBE, 0xB3, 0xBF, 0xBC, 0x9A, 0x9C,
              0x9E, 0x9D, 0xA2, 0x9F, 0xA5, 0xB4, 0xA0, 0xA4, 0xA6, 0xA7, 0xA9, 0xAB, 0xAC, 0xAD, 0xAE, 0xB0, 0xB1,
              0xB5, 0xB6, 0xB7, 0xBB]
    i = 0
    while i < len(codes):
        if codes[i] == v:
            return chr(bytes_[i])
        i = i + 1
    return "?"


def utf8_text(data):
    out = []
    i = 0
    n = len(data)
    many = 0
    while i < n:
        b = data[i]
        if b < 128:
            out.append(chr(b))
            i = i + 1
            continue
        k = 0
        v = 0
        if b >= 0xC2 and b <= 0xDF:
            k = 1
            v = b & 0x1F
        elif b >= 0xE0 and b <= 0xEF:
            k = 2
            v = b & 0x0F
        elif b >= 0xF0 and b <= 0xF4:
            k = 3
            v = b & 0x07
        if k == 0 or i + k >= n:
            return bytes_text(data)     # not UTF-8: the bytes as they are
        j = 1
        while j <= k:
            c = data[i + j]
            if c < 0x80 or c > 0xBF:
                return bytes_text(data)
            v = (v << 6) | (c & 0x3F)
            j = j + 1
        if v == 0xFEFF and many == 0 and len(out) == 0:
            i = i + k + 1               # the mark of UTF-8 at the start: not a letter
            continue
        out.append(cp_letter(v))
        many = many + 1
        i = i + k + 1
    return "".join(out)
