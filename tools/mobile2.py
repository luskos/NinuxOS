#!/usr/bin/env python3
# mobile2.py - NinuxOS Mobile kept on the Xperia PLAY for good: no cable, no PC at each start (T125; v3.3.81).
#
#   python tools/mobile2.py make      build/carry/ninux_full.img: Sony's kernel, the constructor, NinuxOS Mobile AND
#                                     its look (/res.pack) all inside - the phone needs nothing from the cable
#   python tools/mobile2.py try       ninux_full.img started from RAM once (nothing written; a restart: as before)
#   python tools/mobile2.py install   ninux_full.img WRITTEN into the boot partition - Power starts NinuxOS Mobile
#   python tools/mobile2.py card      build/carry/ninux_card.img: Sony's kernel, the loader and the card constructor
#                                     (cardboot) - NinuxOS Mobile itself is taken from the SD card: PHONE.ELF and
#                                     MOBILE.RES in the card's top folder (any card, exFAT, read only)
#   python tools/mobile2.py install-card   ninux_card.img WRITTEN into the boot partition
#   python tools/mobile2.py internal  no card reader: ninux_card.img written, Android started once from RAM, its adb
#                                     puts PHONE.ELF and MOBILE.RES into the phone's memory (/data/local/tmp),
#                                     a restart - the card constructor finds them there
#   python tools/mobile2.py stream    NinuxOS Mobile (build/carry/phone.elf + mobile.res) poured into the phone down the
#                                     cable, when its screen says WAITING FOR THE PC
#   python tools/mobile2.py listen    what the card constructor says down the cable (and the kernel's log), shown and
#                                     kept in build/carry/phone_log.txt (install-card listens by itself after writing)
#   python tools/mobile2.py android   Android's own boot (from Ninux/phone/R800i/kernel.sin) written back
#
# Every command that talks to the phone waits for it with no end (Ctrl+C stops it), so there is no hurry:
#   1. the cable OUT of the phone, the battery out and in, do not press Power;
#   2. run the command;
#   3. hold Search (the magnifier) FIRST, then put the cable in; keep holding until it says "found the phone".
# Only the boot partition is written - Android's system and data stay where they are; fastboot lives in its own
# partition, so Search + cable always comes back, whatever is in the boot partition.

import gzip
import os
import struct
import sys
import time

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import carry                   # noqa: E402  (the boot image and the ramdisk)
import fastboot as fb          # noqa: E402  (our WinUSB fastboot)

HERE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CARRY = os.path.join(HERE, 'build', 'carry')
PHONE = os.path.join(CARRY, 'ninux_phone.img')      # Sony's kernel + the constructor + NinuxOS Mobile
PACK = os.path.join(CARRY, 'mobile.res')            # its look (tools/mobile/build_res.py)
FULL = os.path.join(CARRY, 'ninux_full.img')
SIN = os.path.join(os.path.dirname(HERE), 'phone', 'R800i', 'kernel.sin')
STOCK = os.path.join(CARRY, 'android_boot.img')
LOADER = os.path.join(CARRY, 'loader.img')         # Sony's kernel + the loader alone (proven: PIPE 4 ... WAIT)
CARDBOOT = os.path.join(HERE, 'build', 'cardboot', 'armlinux', 'ninux_arm')   # pyton/examples/carry/cardboot.py
CARD = os.path.join(CARRY, 'ninux_card.img')
GOOD = os.path.join(CARRY, 'ninux_m0952.img')       # M0.9.52 with its look inside: the last seen on the phone (4 Dec 2026;
                                                    # M0.9.53/54 stop at the white line). `install FILE` for another


def pieces(img):
    """an Android boot image -> (kernel, ramdisk)"""
    if img[:8] != b'ANDROID!':
        sys.exit('mobile2: not an Android boot image')
    ks, _, rs = struct.unpack_from('<3I', img, 8)
    page = struct.unpack_from('<I', img, 36)[0]
    k_at = page
    r_at = page + (ks + page - 1) // page * page
    return img[k_at:k_at + ks], img[r_at:r_at + rs]


def entries(cp):
    """a newc cpio -> [(name, mode, data, (major, minor))], the trailer left out"""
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
        out.append((name, mode, data, (rmaj, rmin)))
    return out


def make():
    kernel, rd = pieces(open(PHONE, 'rb').read())
    ent = [e for e in entries(gzip.decompress(rd)) if e[0] != 'res.pack']
    pack = open(PACK, 'rb').read()
    ent.insert(len(ent) - 1, ('res.pack', 0o100644, pack, (0, 0)))   # NinuxOS Mobile reads /res.pack before the cable
    rd2 = gzip.compress(carry.cpio(ent), mtime=0)
    img = carry.bootimg(kernel, rd2)
    open(FULL, 'wb').write(img)
    print('mobile2: %s - %d bytes (the kernel %d, the ramdisk %d with the look %d KB inside)'
          % (FULL, len(img), len(kernel), len(rd2), len(pack) // 1024))
    return img


def card():
    """the loader's image with the card constructor as /construct: a small ramdisk, the system comes from the card"""
    kernel, rd = pieces(open(LOADER, 'rb').read())
    ent = [e for e in entries(gzip.decompress(rd)) if e[0] not in ('construct', 'res.pack')]
    ent.insert(len(ent) - 1, ('construct', 0o100755, open(CARDBOOT, 'rb').read(), (0, 0)))
    if os.environ.get('NX_CARRY_PHONE'):                          # no card in the phone: NinuxOS Mobile in the image
        ent.insert(len(ent) - 1, ('phone', 0o100755, open(os.path.join(CARRY, 'phone.elf'), 'rb').read(), (0, 0)))
        ent.insert(len(ent) - 1, ('res.pack', 0o100644, open(PACK, 'rb').read(), (0, 0)))
    img = carry.bootimg(kernel, gzip.compress(carry.cpio(ent), mtime=0))
    open(CARD, 'wb').write(img)
    print('mobile2: %s - %d bytes; on the card top folder: PHONE.ELF and MOBILE.RES' % (CARD, len(img)))
    return CARD


def android():
    """Android's own boot from Sony's kernel.sin: its kernel and its ramdisk, unchanged"""
    sin = open(SIN, 'rb').read()
    kernel = carry.kernel_of(sin)
    e = sin[sin.find(b'\x7fELF'):]
    phoff, phn = struct.unpack_from('<I', e, 28)[0], struct.unpack_from('<H', e, 44)[0]
    rd = b''
    for i in range(phn):
        typ, off, va, pa, fsz, msz, fl = struct.unpack_from('<7I', e, phoff + 32 * i)
        if typ == 1 and fl == 0x80000000:
            rd = e[off:off + fsz]
    if not rd:
        sys.exit('mobile2: no Android ramdisk in %s' % SIN)
    img = carry.bootimg(kernel, rd)
    open(STOCK, 'wb').write(img)
    print('mobile2: %s - Android\'s own boot (%d bytes)' % (STOCK, len(img)))
    return STOCK


def steps():
    print('mobile2: 1. the cable OUT of the phone; the battery out and in; do not press Power')
    print('         2. hold Search (the magnifier) FIRST, then put the cable in; keep holding until "found the phone"')
    print('         (waiting with no end - Ctrl+C stops it)')


def flash(t, path, part='boot'):
    data = open(path, 'rb').read()
    kind, rest = t.command('download:%08x' % len(data))
    if kind != 'DATA':
        sys.exit('mobile2: the phone will not take %d bytes: %s %s (nothing written)' % (len(data), kind, rest))
    print('mobile2: sending %s (%d bytes)' % (os.path.basename(path), len(data)))
    t.write(data)
    kind, rest = t.answer()
    if kind != 'OKAY':
        sys.exit('mobile2: sending failed: %s %s (nothing written)' % (kind, rest))
    kind, rest = t.command('flash:' + part)
    print('mobile2: flash %s - %s %s' % (part, kind, rest))
    if kind != 'OKAY':
        sys.exit('mobile2: the phone refused to write it - the boot partition is as it was')
    kind, rest = t.command('reboot')
    print('mobile2: reboot - %s %s' % (kind, rest))


def main():
    a = sys.argv[1:]
    if a and a[0] == 'install' and len(a) > 1:                     # install FILE: another full image (an older build)
        path = a[1]
        print('mobile2: this WRITES %s into the phone\'s boot partition' % path)
        return go('install', path)
    if a and a[0] == 'internal':
        return internal(card())
    if a and a[0] in ('card', 'install-card'):
        path = card()
        if a[0] == 'card':
            return 0
        print('mobile2: this WRITES the card constructor into the boot partition')
        go('install', path)
        return listen()
    if a and a[0] == 'stream':
        return stream()
    if a and a[0] == 'listen':
        return listen()
    if not a or a[0] not in ('make', 'try', 'install', 'android'):
        sys.exit(__doc__ if __doc__ else 'mobile2: make | try | install | android')
    if a[0] == 'make':
        make()
        return 0
    if a[0] in ('try', 'install') and os.path.exists(GOOD):
        path = GOOD                                                 # the last build seen working on the phone
    elif a[0] in ('try', 'install'):
        if not os.path.exists(FULL) or os.path.getmtime(FULL) < max(os.path.getmtime(PHONE), os.path.getmtime(PACK)):
            make()
        path = FULL
    else:
        path = android()
    if a[0] != 'try':
        what = 'NinuxOS Mobile' if a[0] == 'install' else "Android's own boot"
        print('mobile2: this WRITES %s into the phone\'s boot partition (Android\'s system and data stay)' % what)
    return go(a[0], path)


def internal(path):
    import adb
    while any('PID_0DDE' in d[0].upper() for d in fb.seen()):
        print('mobile2: the phone is on the blue light already')
        break
    else:
        steps()
    t = blue()
    print('mobile2: found the phone; 5 seconds before anything (the owner, 4 Dec 2026)')
    time.sleep(5)
    for _ in range(15):
        try:
            t.command('getvar:version')
            break
        except OSError:
            t.close()
            time.sleep(1)
            t = fb.phone(10)
    data = open(path, 'rb').read()
    kind, rest = t.command('download:%08x' % len(data))
    t.write(data)
    print('mobile2: card constructor sent - %s %s' % t.answer())
    kind, rest = t.command('flash:boot')
    print('mobile2: flash boot - %s %s' % (kind, rest))
    if kind != 'OKAY':
        sys.exit('mobile2: the phone refused to write it')
    fb.boot(t, STOCK if os.path.exists(STOCK) else android())      # Android once, from RAM: nothing written
    t.close()
    print('mobile2: Android is starting (its screen may be garbage - it does not matter); waiting for its adb')
    a = None
    end = time.time() + 300
    while a is None and time.time() < end:
        time.sleep(3)
        try:
            a = adb.Adb()
        except (SystemExit, OSError):
            a = None
    if a is None:
        sys.exit('mobile2: no adb from Android in 5 minutes (the card constructor is written; Power: it looks anyway)')
    print('mobile2: adb - %s' % a.banner)
    for name in ('PHONE.ELF', 'MOBILE.RES'):
        a.push(open(os.path.join(CARRY, 'card', name), 'rb').read(), '/data/local/tmp/' + name, 0o100644)
        print('mobile2: %s put into the phone memory' % name)
    a.shell('ls -l /data/local/tmp; cat /proc/mtd; grep yaffs /proc/filesystems', 10)
    a.shell('reboot', 3)
    a.close()
    print('mobile2: restarting - the card constructor takes NinuxOS Mobile from the phone memory')
    return 0


def listen(secs=600):
    """the loader's pipe (FF/42/01 on E15D) read: the constructor's lines and the kernel's log"""
    log = os.path.join(CARRY, 'phone_log.txt')
    print('mobile2: listening to the phone (%d s) - the lines also go to %s' % (secs, log))
    end = time.time() + secs
    out = open(log, 'ab')
    t = None
    while time.time() < end:
        if t is None:
            for p in fb.paths():
                try:
                    c = fb.Phone(p)
                except OSError:
                    continue
                if c.kind == (0xFF, 0x42, 0x01):
                    t = c
                    print('mobile2: the pipe is open')
                    break
                c.close()
            if t is None:
                time.sleep(0.5)
                continue
        try:
            d = t.read(16384, quiet=True)
        except OSError as e:
            print('mobile2: the pipe went (%s)' % e)
            t.close()
            t = None
            continue
        if d:
            out.write(d)
            out.flush()
            sys.stdout.write(d.decode('latin-1'))
            sys.stdout.flush()
    out.close()
    return 0


def stream():
    import pipe_send
    phone = open(os.path.join(CARRY, 'phone.elf'), 'rb').read()
    pack = open(PACK, 'rb').read()
    data = struct.pack('<II', len(phone), len(pack)) + phone + pack
    data += bytes(-len(data) % 512)
    print('mobile2: waiting for the phone pipe (its screen: WAITING FOR THE PC)')
    while True:
        t = pipe_send.find_adb(4)
        if t is None:
            time.sleep(1)
            continue
        try:
            t.write(data)
            t.close()
            print('mobile2: NinuxOS Mobile poured in (%d + %d bytes) - it starts by itself' % (len(phone), len(pack)))
            return 0
        except OSError as e:
            print('mobile2: the pipe went (%s) - again' % e)
            try:
                t.close()
            except OSError:
                pass
            time.sleep(1)


def blue():
    """the phone on the blue light only: the loader's own link (E15D, WinUSB too) is not fastboot"""
    while True:
        if any('PID_0DDE' in d[0].upper() for d in fb.seen()):
            try:
                return fb.phone(30)
            except (OSError, SystemExit):                         # the light went before it opened: wait again
                pass
        time.sleep(0.5)


def go(what, path):
    steps()                                                       # already on the blue light: taken at once
    t = blue()
    print('mobile2: found the phone - you may let go of Search; 5 seconds before anything (the owner, 4 Dec 2026)')
    time.sleep(5)
    for _ in range(15):                                           # the first word may fall on a link not yet steady
        try:
            t.command('getvar:version')
            break
        except OSError:
            t.close()
            time.sleep(1)
            t = fb.phone(10)
    try:
        if what == 'try':
            fb.boot(t, path)
            print('mobile2: started from RAM - NinuxOS Mobile comes up with its look, no cable needed')
        else:
            flash(t, path)
            print('mobile2: done - the cable may come out; Power starts %s from now on'
                  % ('NinuxOS Mobile' if what == 'install' else 'Android'))
    finally:
        try:
            t.close()
        except OSError:
            pass
    return 0


if __name__ == '__main__':
    sys.exit(main())
