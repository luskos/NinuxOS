#!/usr/bin/env python3
# carry.py - NinuxOS carried by a telephone's own Linux kernel (T125; NinuxOS v3.2.27).
#
#   python tools/carry.py initramfs ELF OUT.cpio            our program as /init (and /dev/console) - Linux's first program
#   python tools/carry.py qemu KERNEL ELF [SECONDS]          tried in QEMU: an ARM Linux kernel starts our program first
#   python tools/carry.py screen KERNEL ELF OUT.png          the same with a screen of the Xperia PLAY's size (480 x 854)
#                                                             given to the kernel; what the program drew saved as a picture
#   python tools/carry.py kernel FILE OUT.zImage             the kernel taken out of a boot.img, a Sony kernel.elf or a
#                                                             kernel.sin (what a firmware of the Xperia PLAY carries)
#   python tools/carry.py bootimg KERNEL ELF OUT              the telephone's kernel and our init, two forms: OUT.elf -
#                                                             Sony's (what the Xperia PLAY's own firmware carries) and
#                                                             OUT.img - Android's; for `python tools/fastboot.py boot ...`
#                                                             (boot: run once, nothing is written to the phone)
#
# No Android is started: the kernel's first program is NinuxOS. Plain Python, nothing to install.

import gzip
import os
import socket
import struct
import subprocess
import sys
import tempfile
import time
import zlib

QEMU = r'C:\Program Files\qemu\qemu-system-arm.exe'
W, H, FBAT = 480, 854, 0x4F000000                                     # the screen in QEMU: the top 16 MB of 256 MB


def cpio(entries):
    """the new ASCII cpio format (newc) the Linux kernel unpacks as its first file system.
    entries: [(name, mode, data, (major, minor))]"""
    out = bytearray()
    ino = 1
    for name, mode, data, dev in entries + [('TRAILER!!!', 0, b'', (0, 0))]:
        nm = name.encode() + b'\0'
        head = '070701' + ''.join('%08X' % v for v in (
            ino, mode, 0, 0, 1, 0, len(data), 0, 0, dev[0], dev[1], len(nm), 0))
        out += head.encode() + nm
        out += b'\0' * (-len(out) % 4)
        out += data
        out += b'\0' * (-len(out) % 4)
        ino += 1
    return bytes(out)


def stock_entries(sin):
    """the stock Android ramdisk from a kernel.sin (the ELF piece flagged 0x80000000), as cpio entries, made to sit
    under our init for the dual boot: their `init` becomes `init.android`, and sbin/ueventd (a link to ../init) is
    pointed at it, so Android starts as it always did when our init hands over with execve("/init.android")"""
    e = sin[sin.find(b'\x7fELF'):]
    phoff, phn = struct.unpack_from('<I', e, 28)[0], struct.unpack_from('<H', e, 44)[0]
    cp = b''
    for i in range(phn):
        typ, off, va, pa, fsz, msz, fl = struct.unpack_from('<7I', e, phoff + 32 * i)
        if typ == 1 and fl == 0x80000000:
            cp = gzip.decompress(e[off:off + fsz])
    out, p = [], 0
    while p < len(cp) and cp[p:p + 6] == b'070701':
        mode, fs = int(cp[p + 14:p + 22], 16), int(cp[p + 54:p + 62], 16)
        rmaj, rmin, ns = int(cp[p + 78:p + 86], 16), int(cp[p + 86:p + 94], 16), int(cp[p + 94:p + 102], 16)
        name = cp[p + 110:p + 110 + ns - 1].decode()
        p += 110 + ns
        p += -p % 4
        data = cp[p:p + fs]
        p += fs
        p += -p % 4
        if name == 'TRAILER!!!':
            break
        if name == 'init':
            name = 'init.android'
        if name == 'sbin/ueventd':
            data = b'../init.android'
        out.append((name, mode, data, (rmaj, rmin)))
    if not out:
        sys.exit('carry: no stock ramdisk in that kernel.sin')
    return out


def initramfs(elf, construct=None, stock=None):
    keys = [('dev/input/event%d' % n, 0o020600, b'', (13, 64 + n)) for n in range(8)]  # the keys: char 13, minor 64+
    # the SD card and the built-in flash: block devices, major 179; mmcblk0 is minor 0 (p1 = 1), mmcblk1 minor 8
    # (p1 = 9) - which is the removable SD we find out by trying to mount each.
    blocks = [('dev/block/mmcblk0', 0o060600, b'', (179, 0)), ('dev/block/mmcblk0p1', 0o060600, b'', (179, 1)),
              ('dev/block/mmcblk1', 0o060600, b'', (179, 8)), ('dev/block/mmcblk1p1', 0o060600, b'', (179, 9))]
    return cpio((stock or []) +                                # dual boot: Android's own ramdisk underneath
                [('dev', 0o040755, b'', (0, 0)),
                 ('dev/console', 0o020600, b'', (5, 1)),       # a character device: 5, 1 - the console
                 ('dev/tty0', 0o020600, b'', (4, 0)),
                 ('dev/fb0', 0o020600, b'', (29, 0)),          # the screen (29, 0); Android's kernels call it so too
                 ('dev/graphics', 0o040755, b'', (0, 0)),
                 ('dev/graphics/fb0', 0o020600, b'', (29, 0)),
                 ('dev/input', 0o040755, b'', (0, 0))] +       # the gamepad, the slide keyboard, the touch - event0..7
                keys +
                [('dev/block', 0o040755, b'', (0, 0))] +       # the SD card / the flash, for loading constructs
                blocks +
                [('sd', 0o040755, b'', (0, 0)),                # where the SD card's file system is mounted
                 ('sys', 0o040755, b'', (0, 0))] +             # sysfs goes here (the telephone's backlight)
                ([('construct', 0o100755, construct, (0, 0))] if construct else []) +   # the first program
                [('init', 0o100755, elf, (0, 0))])


def fdt_read(b):
    """a device tree (what an ARM kernel is told the machine has) -> [name, [(prop, bytes)], [children]]"""
    off_s, off_str = struct.unpack_from('>II', b, 8)

    def text(at):
        return b[at:b.index(b'\0', at)].decode()
    at, stack, root = off_s, [], None
    while True:
        tok = struct.unpack_from('>I', b, at)[0]
        at += 4
        if tok == 1:
            name = text(at)
            at += (len(name) + 4) & ~3
            node = [name, [], []]
            if stack:
                stack[-1][2].append(node)
            else:
                root = node
            stack.append(node)
        elif tok == 3:
            ln, no = struct.unpack_from('>II', b, at)
            stack[-1][1].append((text(off_str + no), b[at + 8:at + 8 + ln]))
            at += 8 + ((ln + 3) & ~3)
        elif tok == 2:
            stack.pop()
        elif tok == 9:
            return root


def fdt_write(root):
    names, st = {}, bytearray()

    def name_at(n):
        if n not in names:
            names[n] = len(st)
            st.extend(n.encode() + b'\0')
        return names[n]

    def node(n):
        o = struct.pack('>I', 1) + n[0].encode() + b'\0'
        o += b'\0' * (-len(o) % 4)
        for k, v in n[1]:
            o += struct.pack('>III', 3, len(v), name_at(k)) + v + b'\0' * (-len(v) % 4)
        for c in n[2]:
            o += node(c)
        return o + struct.pack('>I', 2)
    body = node(root) + struct.pack('>I', 9)
    off_rsv = 40
    off_s = off_rsv + 16
    off_str = off_s + len(body)
    head = struct.pack('>10I', 0xD00DFEED, off_str + len(st), off_s, off_str, off_rsv, 17, 16, 0, len(st), len(body))
    return head + bytes(16) + body + bytes(st)


def with_screen(dtb):
    """QEMU's machine, told it has 16 MB less memory and a screen there instead (simple-framebuffer: a piece of
    memory the kernel draws into as a screen - Debian's kernel has it built in)"""
    root = fdt_read(dtb)
    for n in root[2]:
        if n[0].startswith('memory'):
            n[1] = [(k, struct.pack('>QQ', 0x40000000, FBAT - 0x40000000) if k == 'reg' else v) for k, v in n[1]]
    root[2].append(['framebuffer@%x' % FBAT, [
        ('compatible', b'simple-framebuffer\0'), ('reg', struct.pack('>QQ', FBAT, W * H * 4)),
        ('width', struct.pack('>I', W)), ('height', struct.pack('>I', H)), ('stride', struct.pack('>I', W * 4)),
        ('format', b'a8r8g8b8\0'), ('status', b'okay\0')], []])
    return fdt_write(root)


def png(path, w, h, rgb):
    raw = b''.join(b'\0' + rgb[y * w * 3:(y + 1) * w * 3] for y in range(h))

    def chunk(k, d):
        return struct.pack('>I', len(d)) + k + d + struct.pack('>I', zlib.crc32(k + d) & 0xFFFFFFFF)
    open(path, 'wb').write(b'\x89PNG\r\n\x1a\n' + chunk(b'IHDR', struct.pack('>IIBBBBB', w, h, 8, 2, 0, 0, 0)) +
                           chunk(b'IDAT', zlib.compress(raw, 6)) + chunk(b'IEND', b''))


def run(kernel, elf, secs, screen=None):
    """the kernel started in QEMU with our program as its first; what it said; with screen: the screen as a picture"""
    work = tempfile.mkdtemp().replace('\\', '/')
    ird = os.path.join(work, 'init.cpio')
    open(ird, 'wb').write(initramfs(open(elf, 'rb').read()))
    log = os.path.join(work, 'serial.log')
    cmd = [QEMU, '-M', 'virt', '-cpu', 'cortex-a15', '-m', '256', '-kernel', kernel, '-initrd', ird,
           '-append', 'console=ttyAMA0 rdinit=/init panic=-1' + (' mem=240M' if screen else ''), '-display', 'none', '-no-reboot',
           '-serial', 'file:' + log]
    if screen:
        dtb = os.path.join(work, 'virt.dtb')
        subprocess.run([QEMU, '-M', 'virt,dumpdtb=' + dtb, '-cpu', 'cortex-a15', '-m', '256', '-display', 'none'],
                       capture_output=True)
        tree = with_screen(open(dtb, 'rb').read())
        open(dtb, 'wb').write(tree)
        cmd += ['-dtb', dtb, '-monitor', 'tcp:127.0.0.1:45719,server,nowait']
    else:
        cmd += ['-monitor', 'none']
    p = subprocess.Popen(cmd, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
    t0 = time.time()
    while p.poll() is None and time.time() - t0 < secs:
        time.sleep(1)
        if screen and os.path.exists(log) and b'drawn' in open(log, 'rb').read():
            break
    if screen and p.poll() is None:
        mem = os.path.join(work, 'fb.bin').replace('\\', '/')
        c = socket.create_connection(('127.0.0.1', 45719))
        c.sendall(('pmemsave 0x%x %d "%s"\n' % (FBAT, W * H * 4, mem)).encode())
        for _ in range(50):
            time.sleep(0.2)
            if os.path.exists(mem) and os.path.getsize(mem) == W * H * 4:
                break
        time.sleep(0.5)
        c.close()
        b = open(mem, 'rb').read()
        rgb = bytearray(W * H * 3)
        rgb[0::3], rgb[1::3], rgb[2::3] = b[2::4], b[1::4], b[0::4]
        png(screen, W, H, bytes(rgb))
    if p.poll() is None:
        p.kill()
    return open(log, encoding='latin-1').read() if os.path.exists(log) else ''


def kernel_of(b):
    """the zImage inside what a firmware carries: an Android boot.img, Sony's kernel.elf (the kernel is the piece
    loaded at 0x00208000), or a kernel.sin (Sony's wrapping around that ELF)"""
    if b[:8] == b'ANDROID!':
        ksize, page = struct.unpack_from('<I', b, 8)[0], struct.unpack_from('<I', b, 36)[0]
        return b[page:page + ksize]
    at = b.find(b'\x7fELF')
    if at < 0:
        sys.exit('carry: no boot.img, no ELF in this file')
    e = b[at:]
    phoff, phn = struct.unpack_from('<I', e, 28)[0], struct.unpack_from('<H', e, 44)[0]
    for i in range(phn):
        typ, off, va, pa, fsz = struct.unpack_from('<5I', e, phoff + 32 * i)
        if typ == 1 and (va & 0xFFFFF) == 0x08000:
            return e[off:off + fsz]
    sys.exit('carry: an ELF, but no piece of it is loaded where a kernel is')


def bootimg(kernel, ramdisk, cmdline=b'console=ttyMSM1 androidboot.hardware=semc', base=0x00200000, page=4096):
    """the boot image Android's bootloaders and fastboot take (header 'ANDROID!', then the kernel, then the ramdisk,
    each on whole pages). The Xperia PLAY (MSM7x30) loads its kernel at 0x00208000"""
    def pad(b):
        return b + b'\0' * (-len(b) % page)
    head = struct.pack('<8s10I16s512s32s', b'ANDROID!', len(kernel), base + 0x8000, len(ramdisk), 0x01000000,
                       0, base + 0x00F00000, base + 0x100, page, 0, 0, b'', cmdline.ljust(512, b'\0')[:512], b'')
    return pad(head) + pad(kernel) + pad(ramdisk)


def sony_elf(kernel, ramdisk):
    """the form of Sony's kernel.elf for the 2011 Xperias, as the R800i's own kernel.sin has it: an ELF whose pieces are
    the kernel, loaded at 0x00208000 from offset 0x1000, and the ramdisk at 0x01000000 (marked by 0x80000000 in its
    flags). Sony's third piece - its signature ('SIN!') - is left out: the bootloader is unlocked"""
    pieces = [(0x00208000, kernel, 0), (0x01000000, ramdisk, 0x80000000)]
    off = 0x1000
    head = b'ELF' + bytes([1, 1, 1, 0]) + bytes(8) + struct.pack('<HHIIIIIHHHHHH', 2, 40, 1, 0x00208000, 52, 0, 0,
                                                                     52, 32, len(pieces), 0, 0, 0)
    ph = body = b''
    for at, d, flags in pieces:
        ph += struct.pack('<8I', 1, off + len(body), at, at, len(d), len(d), flags, 0)
        body += d
    return (head + ph).ljust(off, b'\0') + body


def main():
    a = sys.argv[1:]
    if not a:
        sys.exit('carry: initramfs | qemu | screen | kernel | bootimg  (see the head of tools/carry.py)')
    if a[0] == 'initramfs':
        open(a[2], 'wb').write(initramfs(open(a[1], 'rb').read()))
        print('carry: %s - %s as /init' % (a[2], a[1]))
    elif a[0] == 'qemu':
        print(run(a[1], a[2], int(a[3]) if len(a) > 3 else 40))
    elif a[0] == 'screen':
        print(run(a[1], a[2], 60, a[3]))
        print('carry: the screen -> %s' % a[3])
    elif a[0] == 'kernel':
        k = kernel_of(open(a[1], 'rb').read())
        open(a[2], 'wb').write(k)
        print('carry: %s - the kernel, %d bytes%s' % (a[2], len(k), '' if k[36:40] == b'\x18\x28\x6f\x01'
                                                         else ' (no zImage mark at 36 - look at it)'))
    elif a[0] == 'bootimg':
        k = open(a[1], 'rb').read()
        first = open(a[4], 'rb').read() if len(a) > 4 else None                   # bootimg ... OUT [CONSTRUCT [SIN]]
        stock = stock_entries(open(a[5], 'rb').read()) if len(a) > 5 else None     # + kernel.sin = dual boot
        rd = gzip.compress(initramfs(open(a[2], 'rb').read(), first, stock), mtime=0)   # as Sony's own ramdisk is
        out = a[3][:-4] if a[3].endswith(('.img', '.elf')) else a[3]
        open(out + '.elf', 'wb').write(sony_elf(k, rd))
        open(out + '.img', 'wb').write(bootimg(k, rd))
        print("carry: %s.elf (Sony's form) and %s.img (Android's) - the kernel %s, our init %s" % (out, out, a[1], a[2]))
        print('       python tools/fastboot.py boot %s.elf      (nothing is written; if refused, the .img)' % out)
    else:
        sys.exit('carry: initramfs | qemu | screen | kernel | bootimg')


if __name__ == '__main__':
    main()
