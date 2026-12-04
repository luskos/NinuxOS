#!/usr/bin/env python3
# source_container.py - the whole source of the project in one LOCKED container that travels with every build,
# so that the stick alone is enough to get the project back - and only for the one who has the passphrase
# (NinuxOS v3.0.0; locked since v3.1.95; opened inside NinuxOS itself since v3.1.96).
#
#   python tools/source_container.py pack                 -> build/source/NinuxOS_source.nxc   (the files git knows, the key)
#   python tools/source_container.py pack --all           ... and the whole history (a git bundle of every branch)
#   python tools/source_container.py pack --texts         -> build/source/NinuxOS_texts.nxc    (only the texts of the
#                                                         project: what build_disk.py puts into disk.img itself)
#   python tools/source_container.py check FILE           is it whole? (no passphrase is needed for that)
#   python tools/source_container.py list FILE            what is inside (the passphrase is needed)
#   python tools/source_container.py unpack FILE [DIR]    take the files out (DIR: default ./NinuxOS_source)
#   python tools/source_container.py stick IMAGE OUT      a copy of IMAGE with the container where Puffus puts it
#                                                         on a stick - for QEMU (`qrun.py --img OUT`)
#
# FILE can be the container itself, an image of a stick, or a stick: \\.\PhysicalDrive2
# (Administrator; turn USB write protection on first - see docs). Puffus writes the container onto
# the stick 1 GiB from its start, far behind the system; build_disk.py makes it at every build.
#
# Two containers are made (v3.1.97). The owner: "the files are to be there in text form, in a program, backed up in
# the build itself - those of the folder with the source." So the TEXTS of the project (every file git knows that is
# a text, without what the tools make again: build/, backup/) lie in disk.img itself, 64 MB from its start
# (IMAGE_OFFSET; behind the system, the backup pool and the database's place) - wherever the image goes, they go, and
# the program Source reads them. The WHOLE container (pictures, images, the conversations, the key) is too big for
# the image and lies on the stick 1 GiB from its start, as before.
#
# The owner (13 October 2026): "from this version on the source is kept on the stick together with the build ...
# make sure it cannot easily be taken out if someone clones it ... an application in which I log in as the
# administrator and look at the source from the container ... the check of the container at every start."
#
# The container, 'NINUXSRC3' (v3.1.96): made so that NinuxOS itself can open any one file of it without the
# others (the program Source; pyton/locked.ptn is the same reckoning in PyTon). One sector of header:
#   0   'NINUXSRC3', 0      16  8 bytes: how many bytes follow the header     24  32 bytes: their SHA-256
#   64  the version, 0      96  the day, 0        128 how it is locked, 0
#   192 16 bytes of salt    208 the rounds of the key (4 bytes)      212 how many things (4 bytes)
#   216 the sector the list begins at (8 bytes)   224 its length in bytes (8)   232 16 bytes that tell a wrong passphrase
# Then the things, each from a new sector, hidden; then the list, hidden as the thing 0xFFFFFFFF: a line a thing -
#   name, tab, its first sector, tab, bytes as they lie, tab, bytes as they were, tab, 1 if squeezed (deflate), tab, SHA-256
# The key: PBKDF2-HMAC-SHA-256 of the passphrase and the salt. The stream that hides thing F: block B (32 bytes)
# is SHA-256(key | F | B). The passphrase is the one line of build/key/archive.pass - the owner's, never in git,
# never on the stick. Without it the container is noise with a sum.
# Inside: every file git knows; `_key/build.key` (the key the build signs the Sentinel's list with); with --all
# `_history/NinuxOS.bundle`. Containers of before are still read: 'NINUXSRC1' (a plain zip), 'NINUXSRC2' (gpg).

import datetime
import hashlib
import io
import os
import shutil
import struct
import subprocess
import sys
import zipfile
import zlib

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.normpath(os.path.join(HERE, '..'))
OUT = os.path.join(ROOT, 'build', 'source', 'NinuxOS_source.nxc')
OUT_TEXTS = os.path.join(ROOT, 'build', 'source', 'NinuxOS_texts.nxc')
PASS = os.path.join(ROOT, 'build', 'key', 'archive.pass')
KEY = os.path.join(ROOT, 'build', 'key', 'build.key')
MAGIC = b'NINUXSRC3\0'
MAGIC_GPG = b'NINUXSRC2\0'
MAGIC_PLAIN = b'NINUXSRC1\0'
SECTOR = 512
STICK_OFFSET = 1 << 30                  # where Puffus puts it on a stick
IMAGE_OFFSET = 131072 * 512             # where the texts lie in disk.img itself: behind the database's place (sector 98304 + 32768)
NOT_TEXTS = ('build/', 'backup/')       # what the tools make again is no source
ROUNDS = 20000                          # of the key: what PyTon inside NinuxOS reckons in some seconds
SQUEEZE_FROM = 1 << 20                  # a thing this big is squeezed; the smaller lie as they are, to be read in parts
TEXT_UP_TO = 16 << 20                   # ... but not a text smaller than this (kernel/Kernel.kasm): Source shows it
LIST = 0xFFFFFFFF
GIT = shutil.which('git') or r'C:\Program Files\Git\cmd\git.exe'
GPG = shutil.which('gpg') or r'C:\Program Files\Git\usr\bin\gpg.exe'


def version():
    try:
        return open(os.path.join(ROOT, 'VERSION')).read().strip()
    except OSError:
        return '?'


def tracked_files():
    try:
        r = subprocess.run([GIT, '-C', ROOT, 'ls-files', '-z', '--cached', '--others', '--exclude-standard'],
                           capture_output=True)
        if r.returncode == 0 and r.stdout:
            return sorted(f for f in r.stdout.decode('utf-8').split('\0') if f)
    except OSError:
        pass
    found = []                              # no git here: every file, without what the tools make
    for base, dirs, files in os.walk(ROOT):
        dirs[:] = [d for d in dirs if d not in ('.git', '__pycache__', 'work', 'out')]
        for f in files:
            found.append(os.path.relpath(os.path.join(base, f), ROOT).replace('\\', '/'))
    return sorted(found)


def passphrase():
    if not os.path.exists(PASS) or not open(PASS, encoding='utf-8').read().strip():
        sys.exit('source: no passphrase. The container is never made unlocked: write one line into '
                 'build/key/archive.pass (it stays with the owner) and run again.')
    return open(PASS, encoding='utf-8').read().strip().encode('utf-8')


def key_of(word, salt, rounds):
    return hashlib.pbkdf2_hmac('sha256', word, salt, rounds, 32)


def hide(key, thing, data, at=0):
    """the bytes hidden (or shown again: the same step); `at`: where in the thing they lie, a multiple of 32"""
    head = key + struct.pack('>I', thing)
    first = at // 32
    stream = b''.join(hashlib.sha256(head + struct.pack('>I', b)).digest()
                      for b in range(first, first + (len(data) + 31) // 32))
    n = len(data)
    return (int.from_bytes(data, 'big') ^ int.from_bytes(stream[:n], 'big')).to_bytes(n, 'big')


def self_check():
    """the PC's reckoning and pyton/locked.ptn are one: else what is made here could not be opened in NinuxOS"""
    sys.path.insert(0, os.path.join(ROOT, 'pyton'))
    import ptn                          # v3.3.30 (T158): locked.ptn is PyTon's own file
    ptn.install()
    import locked
    L = locked.lk_new()
    salt = bytes(range(16))
    key = key_of(b'a trial', salt, 3)
    data = bytes(range(200))
    if (bytes(locked.lk_key(L, 'a trial', list(salt), 3)) != key
            or bytes(locked.lk_open(L, list(key), 5, 64, list(data))) != hide(key, 5, data, 64)
            or bytes(locked.lk_check(L, list(key))) != hashlib.sha256(key + b'check').digest()[:16]):
        sys.exit('source: this tool and pyton/locked.ptn do not reckon the same - nothing was made')


def is_text(path):
    """no zero byte in it - but for those at its very end (the sources recovered from the stick end with one)"""
    with open(path, 'rb') as f:
        return b'\0' not in f.read(1 << 16).rstrip(b'\0')


def pack(out=None, history=False, texts=False):
    out = out or (OUT_TEXTS if texts else OUT)
    word = passphrase()
    self_check()
    skip = os.path.relpath(out, ROOT).replace('\\', '/')
    os.makedirs(os.path.dirname(out), exist_ok=True)
    things = []                             # (name inside, path)
    for f in tracked_files():
        path = os.path.join(ROOT, f)
        if f == skip or f.startswith('build/source/') or not os.path.isfile(path):
            continue
        if texts and (f.startswith(NOT_TEXTS) or os.path.getsize(path) >= TEXT_UP_TO or not is_text(path)):
            continue
        things.append((f, path))
    if os.path.exists(KEY) and not texts:
        things.append(('_key/build.key', KEY))
    bundle = out + '.bundle.tmp'
    if history:
        r = subprocess.run([GIT, '-C', ROOT, 'bundle', 'create', bundle, '--all'], capture_output=True, text=True)
        if r.returncode != 0:
            sys.exit('source: git could not make the bundle of the history\n' + r.stderr[:1500])
        things.append(('_history/NinuxOS.bundle', bundle))
    salt = os.urandom(16)
    key = key_of(word, salt, ROUNDS)
    whole = hashlib.sha256()
    lines = []
    tmp = out + '.tmp'
    try:
        with open(tmp, 'wb') as o:
            o.write(bytes(SECTOR))
            sector = 1

            def put(data):
                nonlocal sector
                data += bytes(-len(data) % SECTOR)
                o.write(data)
                whole.update(data)
                sector += len(data) // SECTOR

            for number, (name, path) in enumerate(things):
                raw = open(path, 'rb').read()
                lies, squeezed = raw, 0
                if len(raw) >= SQUEEZE_FROM and not name.endswith('.bundle') and (len(raw) >= TEXT_UP_TO or b'\0' in raw[:1 << 16]):
                    c = zlib.compressobj(6, zlib.DEFLATED, -15)
                    small = c.compress(raw) + c.flush()
                    if len(small) < len(raw) * 9 // 10:
                        lies, squeezed = small, 1
                lines.append('%s\t%d\t%d\t%d\t%d\t%s\n' % (name, sector, len(lies), len(raw), squeezed, hashlib.sha256(raw).hexdigest()))
                for at in range(0, max(len(lies), 1), 1 << 22):
                    part = hide(key, number, lies[at:at + (1 << 22)], at)
                    if at + (1 << 22) < len(lies):
                        o.write(part)
                        whole.update(part)
                        sector += len(part) // SECTOR
                    else:
                        put(part)
            index = ''.join(lines).encode('utf-8')
            index_at = sector
            put(hide(key, LIST, index))
            body = (sector - 1) * SECTOR
            head = bytearray(SECTOR)
            head[0:len(MAGIC)] = MAGIC
            struct.pack_into('<Q', head, 16, body)
            head[24:56] = whole.digest()
            v = ('NinuxOS v' + version()).encode()[:31]
            head[64:64 + len(v)] = v
            day = datetime.date.today().isoformat().encode()
            head[96:96 + len(day)] = day
            how = b'locked: the passphrase is the owner\'s' + (b'; with the history' if history else b'') + (b'; the texts' if texts else b'')
            head[128:128 + len(how)] = how
            head[192:208] = salt
            struct.pack_into('<II', head, 208, ROUNDS, len(things))
            struct.pack_into('<QQ', head, 216, index_at, len(index))
            head[232:248] = hashlib.sha256(key + b'check').digest()[:16]
            o.seek(0)
            o.write(head)
        if os.path.exists(out):
            os.remove(out)
        os.rename(tmp, out)
    finally:
        for t in (tmp, bundle):
            if os.path.exists(t):
                os.remove(t)
    print('source: %d %s%s, locked, %d bytes -> %s' % (len(things), 'texts' if texts else 'files', ' with the whole history' if history else '',
                                                           os.path.getsize(out), os.path.relpath(out, ROOT)))
    return out


def read(path, where=None):
    """-> (the header, what follows it in FILE), checked by its sum; looks at the start, 1 GiB in (the whole
    container of a stick) and 64 MB in (the texts in an image); `where`: only there"""
    with open(path, 'rb', buffering=0) as f:
        for off in ((0, STICK_OFFSET, IMAGE_OFFSET) if where is None else (where,)):
            try:
                f.seek(off)
                head = f.read(SECTOR)
            except OSError:
                continue
            if head[:10] not in (MAGIC, MAGIC_GPG, MAGIC_PLAIN):
                continue
            length = struct.unpack_from('<Q', head, 16)[0]
            data = b''
            want = length + (-length % SECTOR)
            while len(data) < want:
                part = f.read(min(1 << 20, want - len(data)))
                if not part:
                    break
                data += part
            data = data[:length]
            if len(data) != length or hashlib.sha256(data).digest() != head[24:56]:
                sys.exit('source: the container at %d is damaged (its SHA-256 does not match)' % off)
            what = head[64:96].split(b'\0')[0].decode(errors='replace')
            day = head[96:128].split(b'\0')[0].decode(errors='replace')
            kind = {MAGIC: 'locked', MAGIC_GPG: 'locked (gpg, v3.1.95)', MAGIC_PLAIN: 'NOT locked (made before v3.1.95)'}[head[:10]]
            print('source: %s, made %s, %d bytes, whole, %s' % (what, day, length, kind))
            return head, data
    sys.exit('source: no container found in ' + path)


def opened(head, data):
    """-> the key and the list [(name, sector, bytes as they lie, bytes as they were, squeezed, sum)]"""
    rounds, count = struct.unpack_from('<II', head, 208)
    index_at, index_len = struct.unpack_from('<QQ', head, 216)
    key = key_of(passphrase(), bytes(head[192:208]), rounds)
    if hashlib.sha256(key + b'check').digest()[:16] != head[232:248]:
        sys.exit('source: the passphrase of build/key/archive.pass is not the one this container was locked with')
    at = (index_at - 1) * SECTOR
    rows = []
    for line in hide(key, LIST, data[at:at + index_len]).decode('utf-8').splitlines():
        name, sector, lies, real, squeezed, sha = line.split('\t')
        rows.append((name, int(sector), int(lies), int(real), int(squeezed), sha))
    return key, rows


def thing(key, data, number, row):
    name, sector, lies, real, squeezed, sha = row
    at = (sector - 1) * SECTOR
    raw = hide(key, number, data[at:at + lies])
    if squeezed:
        raw = zlib.decompress(raw, -15)
    if len(raw) != real or hashlib.sha256(raw).hexdigest() != sha:
        sys.exit('source: %s is not what was put in (its sum does not match)' % name)
    return raw


def unpack(path, to, where=None):
    head, data = read(path, where)
    if head[:10] == MAGIC:
        key, rows = opened(head, data)
        for number, row in enumerate(rows):
            target = os.path.join(to, row[0])
            os.makedirs(os.path.dirname(target) or '.', exist_ok=True)
            with open(target, 'wb') as f:
                f.write(thing(key, data, number, row))
        n = len(rows)
    else:
        if head[:10] == MAGIC_GPG:
            passphrase()
            r = subprocess.run([GPG, '--batch', '--yes', '--pinentry-mode', 'loopback', '--passphrase-file', PASS, '--decrypt'],
                               input=data, capture_output=True)
            if r.returncode != 0:
                sys.exit('source: gpg could not open the container\n' + r.stderr.decode(errors='replace')[:1500])
            data = r.stdout
        with zipfile.ZipFile(io.BytesIO(data)) as z:
            z.extractall(to)
            n = len(z.namelist())
    print('source: %d files, each with the sum it was put in with -> %s' % (n, to))


def into_image(img, box):
    """the bytes of an image with the container of the texts at its place (what was there before is let go)"""
    img = bytearray(img[:IMAGE_OFFSET])
    img += bytes(IMAGE_OFFSET - len(img))
    return img + box


def stick(image, out):
    """IMAGE with the container 1 GiB in, as Puffus leaves a stick"""
    box = open(OUT, 'rb').read()
    shutil.copyfile(image, out)
    with open(out, 'r+b') as f:
        f.seek(STICK_OFFSET)
        f.write(box)
    print('source: %s = %s and the container (%d bytes) 1 GiB in' % (out, image, len(box)))


def main():
    a = sys.argv[1:]
    where = None
    if '--texts' in a[2:]:                  # check / list / unpack IMAGE --texts: the texts in an image, not the whole one
        a.remove('--texts')
        where = IMAGE_OFFSET
    if a[:1] == ['pack'] and a[1:] in ([], ['--all'], ['--texts']):
        pack(history=a[1:] == ['--all'], texts=a[1:] == ['--texts'])
    elif a[:1] == ['check'] and len(a) == 2:
        read(a[1], where)
    elif a[:1] == ['list'] and len(a) == 2:
        head, data = read(a[1], where)
        if head[:10] != MAGIC:
            sys.exit('source: a container of before v3.1.96 has no list - unpack it')
        for name, sector, lies, real, squeezed, sha in opened(head, data)[1]:
            print('%10d  %s  %s' % (real, sha[:16], name))
    elif a[:1] == ['unpack'] and len(a) in (2, 3):
        unpack(a[1], a[2] if len(a) == 3 else 'NinuxOS_source', where)
    elif a[:1] == ['stick'] and len(a) == 3:
        stick(a[1], a[2])
    else:
        sys.exit('usage: source_container.py pack [--all | --texts] | check FILE [--texts] | list FILE [--texts] | '
                 'unpack FILE [DIR] [--texts] | stick IMAGE OUT')


if __name__ == '__main__':
    main()
