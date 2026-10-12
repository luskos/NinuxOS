# eu_run.py - a kernel made by eu.py carried out on this machine, instruction by instruction (T92).
# It reads the same numbers the chip is handed and does what the instructions eu.py knows are for, so that
# a kernel's reckoning can be looked at before the owner's machine is asked: `python pyton/eu_run.py` draws
# the picture of `shapes` with the kernel and with the processor's formula (kernel/suits/Words.kasm, shp_band,
# written again here) and says how far apart they are. It proves the reckoning, not the forms of the
# instructions - those the Y520 proved (`chips units`). No classes.
import struct
import sys

import eu

SIZES = {0: 1, 1: 2, 2: 4, 3: 8, 4: 16}
BYTES = {eu.UD: 4, eu.D: 4, eu.UW: 2, eu.F: 4}


def f32(v):
    return struct.unpack('<f', struct.pack('<f', v))[0]


def take(regs, kind, at):
    if BYTES[kind] == 2:
        return struct.unpack_from('<H', regs, at)[0]
    return struct.unpack_from({eu.UD: '<I', eu.D: '<i', eu.F: '<f'}[kind], regs, at)[0]


def put(regs, kind, at, v):
    if kind == eu.F:
        struct.pack_into('<f', regs, at, f32(v))
    else:
        struct.pack_into('<I', regs, at, int(v) & 0xffffffff)


def source(regs, n, file, kind, word, place):
    if file == eu.IMM:
        return take(struct.pack('<I', word), kind, 0)
    reg, part = word >> 5 & 0xff, word & 0x1f
    if file == eu.ARF:
        return 0
    wide = word >> 21 & 0xf                 # 0: one number for every place
    return take(regs, kind, reg * 32 + part + (place * BYTES[kind] if wide else 0))


def run(kernel, x, y, memory):
    """one thread: kernel = lists of four numbers; x, y = which thread; memory = the buffer it writes"""
    regs = bytearray(128 * 32 + 64)
    struct.pack_into('<I', regs, 4, x)
    struct.pack_into('<I', regs, 24, y)
    flag = [False] * 16
    live = [True] * 16
    at = 0
    steps = 0
    while True:
        w0, w1, w2, w3 = kernel[at]
        steps += 1
        op, n, how, flagged = w0 & 0x7f, SIZES[w0 >> 21 & 7], w0 >> 24 & 0xf, w0 >> 16 & 0xf
        everywhere = bool(w1 & 4)
        dfile, dkind, dreg, dpart = w1 >> 3 & 3, w1 >> 5 & 0xf, w1 >> 21 & 0xff, w1 >> 16 & 0x1f
        afile, akind = w1 >> 9 & 3, w1 >> 11 & 0xf
        bfile, bkind = w2 >> 25 & 3, w2 >> 27 & 0xf
        if op == eu.SEND:
            if how == eu.THREAD_SPAWNER:
                return steps
            kind, mlen = w3 >> 14 & 0xf, w3 >> 25 & 0xf
            assert how == eu.DATA_CACHE_1 and kind == eu.UNTYPED_WRITE and mlen == 2 * n // 8, 'a message eu_run does not carry'
            reg = w2 >> 5 & 0xff
            for p in range(n):
                if live[p]:
                    where = struct.unpack_from('<I', regs, reg * 32 + p * 4)[0]
                    memory[where:where + 4] = regs[reg * 32 + n * 4 + p * 4:reg * 32 + n * 4 + p * 4 + 4]
            at += 1
            continue
        if op == eu.WHILE:
            going = [live[p] and flag[p] for p in range(n)]
            if any(going):
                live[:n] = going
                at += struct.unpack('<i', struct.pack('<I', w3))[0] // 16
            else:
                live = [True] * 16
                at += 1
            continue
        for p in range(n):
            if not (everywhere or live[p]):
                continue
            a = source(regs, n, afile, akind, w3 if afile == eu.IMM else w2, p)
            b = source(regs, n, bfile, bkind, w3, p) if afile != eu.IMM else 0
            if op == eu.CMP:
                r = a
            elif op == eu.SEL:
                if flagged:
                    r = a if flag[p] else b
                else:
                    r = a if {eu.LESS: a < b, eu.NOT_LESS: a >= b}[how] else b
            elif flagged and not flag[p]:
                continue
            elif op == eu.MOV:
                r = a
                if akind == eu.F and dkind != eu.F:
                    r = int(a)
                if akind != eu.F and dkind == eu.F:
                    r = float(a)
            elif op == eu.ADD:
                r = a + b
            elif op == eu.MUL:
                r = a * b
            elif op == eu.MATH:
                r = {eu.SQRT: lambda: f32(a) ** 0.5, eu.INV: lambda: 1.0 / a}[how]()
            elif op == eu.SHL:
                r = a << b
            elif op == eu.SHR:
                r = a >> b
            elif op == eu.OR:
                r = a | b
            elif op == eu.AND:
                r = a & b
            elif op == eu.XOR:
                r = a ^ b
            else:
                sys.exit('eu_run does not know instruction %d' % op)
            if dkind == eu.F or akind == eu.F and op != eu.MOV:
                r = f32(r)
            if how and op in (eu.CMP, eu.ADD):
                against = b if op == eu.CMP else 0
                flag[p] = {eu.EQUAL: r == against, eu.NOT_EQUAL: r != against, eu.GREATER: r > against,
                           eu.NOT_LESS: r >= against, eu.LESS: r < against, eu.NOT_GREATER: r <= against}[how]
            if dfile == eu.GRF:
                put(regs, dkind, dreg * 32 + dpart + p * 4, r)
        at += 1


def far_from(px, py, pz, c):
    out = f32(7.0)
    for n, radius in enumerate((0.62, 0.55, 0.48)):
        a = f32(f32(f32(px - c[3 * n]) ** 2) + f32(f32(py - c[3 * n + 1]) ** 2))
        a = f32(a + f32(f32(pz - c[3 * n + 2]) ** 2))
        s = f32(f32(a ** 0.5) - f32(radius))
        h = max(f32(f32(0.55) - abs(f32(out - s))), 0.0)
        h = f32(h * f32(1.8181819))
        out = f32(min(out, s) - f32(f32(h * h) * f32(0.1375)))
    return out


def dot(x, y, c):
    """the processor's formula for one dot (shp_band)"""
    dx, dy = f32((x - 160) * f32(0.005)), f32((y - 100) * f32(0.005))
    dz = f32(1.0 / f32(f32(dx * dx + dy * dy + 1.0) ** 0.5))
    dx, dy = f32(dx * dz), f32(dy * dz)
    t = 0.0
    hit = False
    for step in range(28):
        px, py, pz = f32(dx * t), f32(dy * t), f32(dz * t - 3.0)
        d0 = far_from(px, py, pz, c)
        if d0 < f32(0.004):
            hit = True
            break
        t = f32(t + d0)
        if t > 7.0:
            break
    if not hit:
        e = (y >> 3) + 0x0c
        return (e | e << 8 | e << 16) + 0x000408
    small = f32(0.002)
    nx = f32(far_from(f32(px + small), py, pz, c) - d0)
    ny = f32(far_from(px, f32(py + small), pz, c) - d0)
    nz = f32(far_from(px, py, f32(pz + small), c) - d0)
    inv = f32(1.0 / f32(f32(nx * nx + ny * ny + nz * nz + 1e-12) ** 0.5))
    nx, ny, nz = f32(nx * inv), f32(ny * inv), f32(nz * inv)
    light = max(f32(nx * -0.5025 + ny * -0.7035 + nz * -0.5025), 0.0)
    bright = f32(f32(light * 0.82 + 0.18) * 255.0)
    return int((nx * 0.5 + 0.5) * bright) << 16 | int((-ny * 0.5 + 0.5) * bright) << 8 | int((-nz * 0.5 + 0.5) * bright)


if __name__ == '__main__':
    centres = (0.0, 0.45, 0.25, -0.0, 0.0187, 0.0, 0.25, 0.0, 0.0)
    kernel = eu.kernel_shapes(centres)
    W, H = eu.SHAPES_W, eu.SHAPES_H
    picture = bytearray(W * H * 4)
    lines = range(0, H, int(sys.argv[1]) if len(sys.argv) > 1 else 1)
    most = 0
    for y in lines:
        for x in range(W // 16):
            most = max(most, run(kernel, x, y, picture))
    worst = differ = dots = 0
    for y in lines:
        for x in range(W):
            got, want = struct.unpack_from('<I', picture, (y * W + x) * 4)[0], dot(x, y, centres)
            apart = max(abs((got >> s & 255) - (want >> s & 255)) for s in (0, 8, 16))
            worst, differ, dots = max(worst, apart), differ + (apart > 2), dots + 1
    print('the kernel of shapes: %d instructions; a thread carried out at most %d' % (len(kernel), most))
    print('%d dots drawn by the kernel and by the processor\'s formula: %d differ by more than 2 of 255 in a colour; the most: %d'
          % (dots, differ, worst))
    if len(sys.argv) > 2:
        import zlib
        raw = b''.join(b'\0' + b''.join(bytes((picture[(y * W + x) * 4 + 2], picture[(y * W + x) * 4 + 1], picture[(y * W + x) * 4]))
                                        for x in range(W)) for y in range(H))

        def chunk(name, data):
            return struct.pack('>I', len(data)) + name + data + struct.pack('>I', zlib.crc32(name + data))
        open(sys.argv[2], 'wb').write(b'\x89PNG\r\n\x1a\n' + chunk(b'IHDR', struct.pack('>IIBBBBB', W, H, 8, 2, 0, 0, 0))
                                      + chunk(b'IDAT', zlib.compress(raw)) + chunk(b'IEND', b''))
