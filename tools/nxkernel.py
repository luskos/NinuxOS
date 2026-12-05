"""nxkernel.py - the kernel assembled and checked against its symbols, the build's signing key, the version as a number.

v3.4.42 (R3): taken out of tools/build_disk.py as it was; build_disk imports it from here.
"""
import os
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.normpath(os.path.join(HERE, '..'))
WORK = os.path.join(ROOT, 'build', 'work')
KEY = os.path.join(ROOT, 'build', 'key', 'build.key')
sys.path.insert(0, HERE)
from nxasm import by_own   # noqa: E402
from nxcabinet import SECTOR   # noqa: E402


KERNEL_SECTORS = 480                    # boot/Boot.kasm: kernel_sectors


KERNEL_ROOM = KERNEL_SECTORS * SECTOR


def kernel_and_symbols(nasm, define, changed):
    """assemble kernel/Kernel.kasm; then make kernel/Kernel.sym.inc say where everything is NOW.
    The suits are linked against the kernel by that file (every name an address as a number),
    so after code was added to the kernel it has to be made anew before the suits are assembled."""
    import re
    wrap = os.path.join(WORK, 'Kernel.map.asm')
    where = os.path.join(WORK, 'Kernel.map')
    out = os.path.join(WORK, 'Kernel.bin')
    now = {}
    if nasm is None:
        now = by_own(os.path.join(ROOT, 'kernel', 'Kernel.kasm'), out, (), define)[1]
    else:
        with open(wrap, 'w') as f:
            f.write('[map symbols %s]\n%%include "Kernel.kasm"\n' % where.replace('\\', '/'))
        r = subprocess.run([nasm, '-f', 'bin', '-w-all'] + ['-D' + d for d in define]
                           + ['-I', os.path.join(ROOT, 'kernel') + os.sep, '-o', out, wrap], capture_output=True, text=True)
        if r.returncode != 0:
            sys.exit('build: nasm stopped on kernel/Kernel.kasm\n%s' % r.stderr[:4000])
        for line in open(where):
            parts = line.split()
            if len(parts) in (2, 3) and all(re.fullmatch('[0-9A-Fa-f]{1,16}', p) for p in parts[:-1]):
                now[parts[-1]] = int(parts[-2], 16)         # the address in memory
    # v3.1.17: the old code has data the processor wants at addresses that divide by 16 (Photon's, for one: it
    # stopped the machine since v3.0.79). So whatever is put into the old code must be a multiple of 16 bytes long:
    # every place of the old code is looked at here, at every build (a name of it says where it lay in v2.9.59).
    if not define:
        for k, v in sorted(now.items()):
            m = re.fullmatch(r'[dLp]_([0-9a-f]{5})', k)
            if m and (v - int(m.group(1), 16)) % 16:
                sys.exit('build: %s lies %d bytes from where it lay in v2.9.59 - not a multiple of 16; data the processor '
                         'wants on 16 would be off. Pad what was put into the old code before it.' % (k, v - int(m.group(1), 16)))
    sym = os.path.join(ROOT, 'kernel', 'Kernel.sym.inc')
    lines = open(sym).read().split('\n')
    moved = 0
    for i, line in enumerate(lines):
        m = re.fullmatch(r'(\w+) equ 0x([0-9A-Fa-f]+)', line)
        if m and m.group(1) in now and now[m.group(1)] != int(m.group(2), 16):
            lines[i] = '%s equ 0x%X' % (m.group(1), now[m.group(1)])
            moved += 1
    if moved:
        with open(sym, 'w', newline='\n') as f:
            f.write('\n'.join(lines))
        changed.append('kernel/Kernel.sym.inc: %d names have other addresses now (the suits follow)' % moved)
    return open(out, 'rb').read()


def build_key():
    """this project's own signing key: made once, kept out of git"""
    if os.path.exists(KEY):
        return bytes.fromhex(open(KEY).read().split()[0])
    seed = os.urandom(32)
    os.makedirs(os.path.dirname(KEY), exist_ok=True)
    with open(KEY, 'w') as f:
        f.write(seed.hex() + '\n# The key the builds of this project are signed with. Keep it; do not give it away.\n'
                '# If it is lost a new one is made at the next build - sticks built before stay as they are.\n')
    print('build: a new signing key was made: build/key/build.key (keep a copy; it is not in git)')
    return seed


def version_number():
    """VERSION as one number, signed into the Sentinel's list: 3.3.31 -> 30331 (`update` refuses a smaller one, T76)"""
    a, b, c = (int(x) for x in open(os.path.join(ROOT, 'VERSION')).read().strip().split('.'))
    return a * 10000 + b * 100 + c
