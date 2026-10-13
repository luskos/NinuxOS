#!/usr/bin/env python3
# pack_git.py - the project to GitHub as one file nobody reads without the password (v3.0.54).
#
#   python tools/pack_git.py            make build/work/NinuxOS.bundle.gpg - the whole history
#   python tools/pack_git.py --push     and push it as the only file of the branch `sealed`
#
# The owner asked (11 October 2026) that the project go to git packed with a password. What is
# packed is a git bundle: every commit and tag in one file, so nothing is lost by it. It is
# sealed by gpg (AES-256, the gpg that comes with Git for Windows).
#
# The password: one line in build/key/archive.pass - written by the owner, kept only on this
# PC (build/key/ is not in git). Without that file nothing is made.
#
# To open it on another machine:
#       gpg -d -o NinuxOS.bundle NinuxOS.bundle.gpg        (asks for the password)
#       git clone NinuxOS.bundle NinuxOS_v3
#
# The sealed file is cut into parts of 90 MB (GitHub takes no file over 100 MB); joined again
# they are the one file. The branch `sealed` holds one commit with those parts; each push puts a new one in its place.
# The other branches and tags on GitHub are not touched by this.

import os
import shutil
import subprocess
import sys
import tempfile

ROOT = os.path.normpath(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..'))
WORK = os.path.join(ROOT, 'build', 'work')
PASS = os.path.join(ROOT, 'build', 'key', 'archive.pass')
GIT = shutil.which('git') or r'C:\Program Files\Git\cmd\git.exe'
GPG = shutil.which('gpg') or r'C:\Program Files\Git\usr\bin\gpg.exe'


def run(cmd, cwd=ROOT):
    r = subprocess.run(cmd, cwd=cwd, capture_output=True, text=True)
    if r.returncode != 0:
        sys.exit('pack: %s stopped\n%s' % (os.path.basename(cmd[0]), (r.stderr or r.stdout)[:2000]))
    return r.stdout.strip()


def main():
    if not os.path.exists(PASS) or not open(PASS, encoding='utf-8').read().strip():
        sys.exit('pack: no password. Write one line into build/key/archive.pass (it stays on this PC) and run again.')
    if subprocess.run([GIT, 'check-ignore', '-q', PASS], cwd=ROOT).returncode != 0:
        sys.exit('pack: build/key/archive.pass is NOT ignored by git - it would be committed. Stopped.')
    if run([GIT, 'status', '--porcelain']):
        sys.exit('pack: there are changes not committed yet. Commit first.')
    os.makedirs(WORK, exist_ok=True)
    bundle = os.path.join(WORK, 'NinuxOS.bundle')
    sealed = bundle + '.gpg'
    run([GIT, 'bundle', 'create', bundle, '--all'])
    if os.path.exists(sealed):
        os.remove(sealed)
    run([GPG, '--batch', '--yes', '--pinentry-mode', 'loopback', '--passphrase-file', PASS,
         '--symmetric', '--cipher-algo', 'AES256', '-o', sealed, bundle])
    os.remove(bundle)
    size = os.path.getsize(sealed)
    version = open(os.path.join(ROOT, 'VERSION')).read().strip()
    print('pack: %s, %d bytes (v%s, the whole history)' % (os.path.relpath(sealed, ROOT), size, version))
    if '--push' not in sys.argv:
        return 0
    PART = 90 * 1024 * 1024                 # GitHub takes no file over 100 MB: the sealed file goes in parts
    data = open(sealed, 'rb').read()
    parts = [data[i:i + PART] for i in range(0, len(data), PART)]
    remote = run([GIT, 'remote', 'get-url', 'origin'])
    name = run([GIT, 'config', 'user.name'])
    mail = run([GIT, 'config', 'user.email'])
    with tempfile.TemporaryDirectory() as d:
        for i, part in enumerate(parts):
            open(os.path.join(d, 'NinuxOS.bundle.gpg.%03d' % (i + 1)), 'wb').write(part)
        with open(os.path.join(d, 'README.md'), 'w', newline='\n') as f:
            f.write('NinuxOS v%s, sealed, in %d part(s).\n\n'
                    '    copy /b NinuxOS.bundle.gpg.001 + NinuxOS.bundle.gpg.002 NinuxOS.bundle.gpg     (Windows; all the parts, in order)\n'
                    '    cat NinuxOS.bundle.gpg.* > NinuxOS.bundle.gpg                                 (elsewhere)\n'
                    '    gpg -d -o NinuxOS.bundle NinuxOS.bundle.gpg\n    git clone NinuxOS.bundle NinuxOS_v3\n' % (version, len(parts)))
        run([GIT, 'init', '-q'], d)
        run([GIT, 'add', '-A'], d)
        run([GIT, '-c', 'user.name=' + name, '-c', 'user.email=' + mail, 'commit', '-q', '-m', 'NinuxOS v%s, sealed' % version], d)
        run([GIT, '-c', 'http.version=HTTP/1.1', '-c', 'http.postBuffer=1048576000',      # (v3.1.97: half a gigabyte in one push - sent whole, not in pieces: the line was cut twice)
             'push', '-q', '--force', remote, 'HEAD:refs/heads/sealed'], d)
    print('pack: pushed to the branch `sealed` of ' + remote)
    return 0


if __name__ == '__main__':
    sys.exit(main())
