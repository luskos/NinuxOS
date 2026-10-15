#!/usr/bin/env python3
# check_stick.py - has anything on a NinuxOS stick been touched? (15 October 2026)
#
#   python tools/check_stick.py [build/work/stick.img]      (made by tools/read_stick.py - the stick itself is never opened here)
#
# 1. the version the stick's kernel says
# 2. the Sentinel's list on the stick: is it signed with this project's build key? (if anyone changed the list, or
#    signed one of their own, it is not)
# 3. every line of that list: the kernel and every system object hashed as they are on the stick, against the list -
#    what the Sentinel itself checks at every start
# 4. the stick against the image the build released for that version (git tag), byte for byte: the boot sector, the
#    kernel, every object. What NinuxOS writes itself when it runs (the machine's identity and key, logs, the tables of
#    the drawers, what the user saved) is said apart - it differs on a stick that was started, and that is no harm

import hashlib
import os
import struct
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.normpath(os.path.join(HERE, '..'))
sys.path.insert(0, HERE)
import build_disk as bd                                                # noqa: E402

RUNTIME = {'machine', 'netkey', 'chainlog', 'accounts', 'notices', 'desk2_places', 'wifi_status', 'bt_status',
           'strain_next', 'basepage_out', 'pages_open', 'npad_open', 'bags_bag', 'clipboard', 'note'}


def objects(img):
    out = {}
    for t in bd.all_tables(img):
        for e, n, lba, sec, ident in t.entries(img):
            o = bytes(img[lba * bd.SECTOR:lba * bd.SECTOR + sec * bd.SECTOR])
            if o[:4] == b'OMSA' and bd.q(o, 8) <= len(o):
                out.setdefault(n, (o[:bd.q(o, 8)], bd.type_at(img, lba), lba))
    return out


def main():
    path = sys.argv[1] if len(sys.argv) > 1 else os.path.join(ROOT, 'build', 'work', 'stick.img')
    img = bytearray(open(path, 'rb').read())
    if img[510:512] != b'\x55\xaa':
        sys.exit('check_stick: the first sector is not a start sector - is this the right disk?')
    k = bytes(img[bd.SECTOR:bd.SECTOR + bd.KERNEL_ROOM])
    i = k.find(b'NinuxOS v')
    version = k[i + 8:i + 16].split(b' ')[0].decode('latin-1', 'replace') if i >= 0 else '?'
    print('the stick says: NinuxOS %s' % version)

    # 2 + 3: the Sentinel's list
    objs = objects(img)
    if 'sentinel' not in objs:
        sys.exit('check_stick: NO Sentinel list on the stick')
    o, kind, lba = objs['sentinel']
    data = bd.q(o, 0x10)
    length = bd.q(o, 0x58)
    sig, body = o[data:data + 64], o[data + 64:data + length]
    key = bd.public_key(bd.build_key())
    signed = body[:4] == b'NXSN' and bd.verify(key, body, sig)
    print('the Sentinel list: %s' % ('SIGNED with this project\'s build key - not changed since the build' if signed
                                     else 'NOT signed with this project\'s build key - changed, or someone else\'s'))
    count = struct.unpack_from('<I', body, 4)[0]
    bad, fine = [], 0
    for n in range(count):
        at = 12 + 48 * n
        name = body[at:at + 16].split(b'\0')[0].decode('latin-1')
        want = body[at + 16:at + 48]
        if name == '@kernel':
            have = hashlib.sha256(k).digest()
        else:
            plain = name.split('/')[0]
            hit = [bd.object_hash(img, l * bd.SECTOR) for t in bd.all_tables(img)
                   for e, nm, l, s, ident in t.entries(img)
                   if nm == plain and ((bd.type_at(img, l) == 'source') == name.endswith('/source'))]
            have = hit[0] if hit else None
        if have == want:
            fine += 1
        else:
            bad.append(name + (' (missing)' if have is None else ''))
    print('the kernel and the system objects against that list: %d of %d as signed%s' % (
        fine, count, '' if not bad else ' - DIFFERENT: ' + ', '.join(bad)))

    # 4: against the released image of that version
    tag = 'v' + version.lstrip('v')
    r = subprocess.run(['git', '-C', ROOT, 'show', '%s:disk.img' % tag], capture_output=True)
    if r.returncode != 0:
        print('the released image of %s: not found in git (%s) - step 4 not done' % (tag, r.stderr.decode()[:80].strip()))
        return
    ref = r.stdout
    print('the released image of %s: %d bytes' % (tag, len(ref)))
    same_boot = img[0:446] == ref[0:446]
    same_kernel = k == ref[bd.SECTOR:bd.SECTOR + bd.KERNEL_ROOM]
    print('  the start sector: %s; the kernel: %s' % ('the same' if same_boot else 'DIFFERENT',
                                                     'the same' if same_kernel else 'DIFFERENT'))
    robjs = objects(bytearray(ref))
    same, differ, gone, new = [], [], [], []
    for n, (ro, rk, rl) in robjs.items():
        if n not in objs:
            gone.append(n)
        elif objs[n][0] == ro:
            same.append(n)
        else:
            differ.append(n)
    new = [n for n in objs if n not in robjs]
    tables = [n for n in differ if objs[n][1] == 'cabinet']
    runtime = [n for n in differ if n in RUNTIME]
    other = [n for n in differ if n not in tables and n not in runtime]
    print('  objects the same as released: %d of %d' % (len(same), len(robjs)))
    if tables:
        print('  drawers whose table differs (they list where things lie - they change when anything is saved): ' + ', '.join(tables))
    if runtime:
        print('  what NinuxOS itself writes when it runs: ' + ', '.join(runtime))
    if other:
        print('  OTHER objects that differ - look at these: ' + ', '.join(other))
    if gone:
        print('  objects of the release not on the stick: ' + ', '.join(gone))
    if new:
        print('  objects on the stick the release did not have: ' + ', '.join(new))


if __name__ == '__main__':
    main()
