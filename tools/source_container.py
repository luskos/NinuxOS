#!/usr/bin/env python3
# source_container.py - the whole source of the project in one LOCKED container that travels with every build,
# so that the stick alone is enough to get the project back - and only for the one who has the passphrase
# (NinuxOS v3.0.0; locked since v3.1.95).
#
#   python tools/source_container.py pack                 -> build/source/NinuxOS_source.nxc   (the files git knows, the key)
#   python tools/source_container.py pack --all           ... and the whole history (a git bundle of every branch)
#   python tools/source_container.py check FILE           is it whole? (no passphrase is needed for that)
#   python tools/source_container.py unpack FILE [DIR]    take the files out (DIR: default ./NinuxOS_source)
#
# FILE can be the container itself, an image of a stick, or a stick: \\.\PhysicalDrive2
# (Administrator; turn USB write protection on first - see docs). Puffus writes the container onto
# the stick 1 GiB from its start, far behind the system; build_disk.py makes it at every build.
#
# The owner (13 October 2026): "from this version on the source is kept on the stick together with the build ...
# make sure it cannot easily be taken out if someone clones it ... everything that takes room has a sum."
#
# The container: one sector of header, then what gpg made of a zip (OpenPGP, AES-256, the passphrase stretched
# 65 million times with SHA-512 - a guess costs about a second).
#   0   'NINUXSRC2', 0          8 bytes at 16: the length of the locked part     32 bytes at 24: its SHA-256
#   64  the version, 0          96  the day it was made, 0                       128 how it is locked, 0
# The passphrase is the one line of build/key/archive.pass - the owner's, never in git, never on the stick.
# Without it the container is noise: who clones the stick has the sum and the version, nothing else.
# Inside the zip: every file git knows; `_key/build.key` (the key the build signs the Sentinel's list with -
# without it the project could not be built for this system again); with --all `_history/NinuxOS.bundle`.
# A container of before v3.1.95 ('NINUXSRC1', a plain zip) is still read.

import datetime
import hashlib
import io
import os
import shutil
import struct
import subprocess
import sys
import zipfile

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.normpath(os.path.join(HERE, '..'))
OUT = os.path.join(ROOT, 'build', 'source', 'NinuxOS_source.nxc')
PASS = os.path.join(ROOT, 'build', 'key', 'archive.pass')
KEY = os.path.join(ROOT, 'build', 'key', 'build.key')
MAGIC = b'NINUXSRC2\0'
MAGIC_PLAIN = b'NINUXSRC1\0'
SECTOR = 512
STICK_OFFSET = 1 << 30                  # where Puffus puts it on a stick
GIT = shutil.which('git') or r'C:\Program Files\Git\cmd\git.exe'
GPG = shutil.which('gpg') or r'C:\Program Files\Git\usr\bin\gpg.exe'
LOCK = ['--symmetric', '--cipher-algo', 'AES256', '--s2k-mode', '3', '--s2k-digest-algo', 'SHA512',
        '--s2k-count', '65011712', '--compress-algo', 'none']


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


def gpg(args, what):
    r = subprocess.run([GPG, '--batch', '--yes', '--pinentry-mode', 'loopback', '--passphrase-file', PASS] + args,
                       capture_output=True, text=True)
    if r.returncode != 0:
        sys.exit('source: gpg could not %s\n%s' % (what, (r.stderr or r.stdout)[:1500]))


def need_pass():
    if not os.path.exists(PASS) or not open(PASS, encoding='utf-8').read().strip():
        sys.exit('source: no passphrase. The container is never made unlocked: write one line into '
                 'build/key/archive.pass (it stays with the owner) and run again.')


def pack(out=OUT, history=False):
    need_pass()
    skip = os.path.relpath(out, ROOT).replace('\\', '/')
    os.makedirs(os.path.dirname(out), exist_ok=True)
    plain = out + '.zip.tmp'
    locked = out + '.gpg.tmp'
    count = 0
    try:
        with zipfile.ZipFile(plain, 'w', zipfile.ZIP_DEFLATED, compresslevel=6) as z:
            for f in tracked_files():
                path = os.path.join(ROOT, f)
                if f == skip or f.startswith('build/source/') or not os.path.isfile(path):
                    continue
                z.write(path, f)
                count += 1
            if os.path.exists(KEY):
                z.write(KEY, '_key/build.key')
            if history:
                bundle = out + '.bundle.tmp'
                r = subprocess.run([GIT, '-C', ROOT, 'bundle', 'create', bundle, '--all'], capture_output=True, text=True)
                if r.returncode != 0:
                    sys.exit('source: git could not make the bundle of the history\n' + r.stderr[:1500])
                z.write(bundle, '_history/NinuxOS.bundle', zipfile.ZIP_STORED)
                os.remove(bundle)
        if os.path.exists(locked):
            os.remove(locked)
        gpg(LOCK + ['-o', locked, plain], 'lock the container')
        size = os.path.getsize(locked)
        sha = hashlib.sha256()
        with open(locked, 'rb') as f:
            for part in iter(lambda: f.read(1 << 20), b''):
                sha.update(part)
        head = bytearray(SECTOR)
        head[0:len(MAGIC)] = MAGIC
        struct.pack_into('<Q', head, 16, size)
        head[24:56] = sha.digest()
        v = ('NinuxOS v' + version()).encode()[:31]
        head[64:64 + len(v)] = v
        day = datetime.date.today().isoformat().encode()
        head[96:96 + len(day)] = day
        how = b'locked: OpenPGP AES-256, the passphrase is the owner\'s' + (b'; with the history' if history else b'')
        head[128:128 + len(how)] = how
        with open(out, 'wb') as o:
            o.write(head)
            with open(locked, 'rb') as f:
                shutil.copyfileobj(f, o, 1 << 20)
            o.write(b'\0' * (-size % SECTOR))
    finally:
        for t in (plain, locked, out + '.bundle.tmp'):
            if os.path.exists(t):
                os.remove(t)
    print('source: %d files%s, locked, %d bytes -> %s' % (count, ' and the whole history' if history else '',
                                                           os.path.getsize(out), os.path.relpath(out, ROOT)))
    return out


def read(path):
    """-> (is it locked, what lies inside FILE: the locked part or the old plain zip), checked;
    looks at the start and 1 GiB in"""
    with open(path, 'rb', buffering=0) as f:
        for off in (0, STICK_OFFSET):
            try:
                f.seek(off)
                head = f.read(SECTOR)
            except OSError:
                continue
            if head[:len(MAGIC)] not in (MAGIC, MAGIC_PLAIN):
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
            locked = head[:len(MAGIC)] == MAGIC
            print('source: %s, made %s, %d bytes, whole, %s' % (what, day, length, 'locked' if locked else 'NOT locked (made before v3.1.95)'))
            return locked, data
    sys.exit('source: no container found in ' + path)


def unpack(path, to):
    locked, data = read(path)
    if locked:
        need_pass()
        os.makedirs(to, exist_ok=True)
        tmp = os.path.join(to, '_locked.tmp')
        zipped = os.path.join(to, '_plain.tmp')
        try:
            with open(tmp, 'wb') as f:
                f.write(data)
            gpg(['-o', zipped, '--decrypt', tmp], 'open the container: is build/key/archive.pass the passphrase it was locked with?')
            with zipfile.ZipFile(zipped) as z:
                z.extractall(to)
                n = len(z.namelist())
        finally:
            for t in (tmp, zipped):
                if os.path.exists(t):
                    os.remove(t)
    else:
        with zipfile.ZipFile(io.BytesIO(data)) as z:
            z.extractall(to)
            n = len(z.namelist())
    print('source: %d files -> %s' % (n, to))


def main():
    a = sys.argv[1:]
    if a[:1] == ['pack'] and a[1:] in ([], ['--all']):
        pack(history=a[1:] == ['--all'])
    elif a[:1] == ['check'] and len(a) == 2:
        read(a[1])
    elif a[:1] == ['unpack'] and len(a) in (2, 3):
        unpack(a[1], a[2] if len(a) == 3 else 'NinuxOS_source')
    else:
        sys.exit('usage: source_container.py pack [--all] | check FILE | unpack FILE [DIR]')


if __name__ == '__main__':
    main()
