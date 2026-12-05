"""nxasm.py - assembling for the build: NASM found, NinuxOS's own assembler (tools/asm.py), a source assembled,
a program compiled.

v3.4.30 (R3): taken out of tools/build_disk.py as it was; build_disk imports it from here.
"""
import os
import shutil
import subprocess
import sys

import asm as own                       # noqa: E402  the assembler of NinuxOS
HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.normpath(os.path.join(HERE, '..'))
WORK = os.path.join(ROOT, 'build', 'work')


def find_nasm():
    p = shutil.which('nasm')
    if p:
        return p
    for d in (os.environ.get('NASM_DIR', ''),
              os.path.expandvars(r'%LOCALAPPDATA%\bin\NASM'),
              r'C:\msys64\mingw64\bin', r'C:\msys64\ucrt64\bin', r'C:\Program Files\NASM'):
        if d and os.path.exists(os.path.join(d, 'nasm.exe')):
            return os.path.join(d, 'nasm.exe')
    sys.exit('build: cannot find nasm (put it on the PATH or set NASM_DIR)')


def by_own(path, out, include=(), define=()):
    """a source made into a flat image by pyton/asm.py; returns (the bytes, {a name: its address})"""
    try:
        code, names = own.assemble_file(path, include, define)
    except own.Wrong as e:
        sys.exit('build: the assembler stopped on %s\n%s' % (os.path.relpath(path, ROOT), e))
    with open(out, 'wb') as f:
        f.write(code)
    return code, names


def assemble(nasm, src, name, define=()):
    """nasm is where NASM is, or None: then the assembler of NinuxOS does it (so everywhere below)"""
    out = os.path.join(WORK, name)
    path = os.path.join(ROOT, src)
    if nasm is None:
        return by_own(path, out, (), define)[0]
    r = subprocess.run([nasm, '-f', 'bin', '-w-all'] + ['-D' + d for d in define]
                       + ['-I', os.path.dirname(path) + os.sep, '-o', out, path],
                       capture_output=True, text=True)
    if r.returncode != 0:
        sys.exit('build: nasm stopped on %s\n%s' % (src, r.stderr[:4000]))
    return open(out, 'rb').read()


def compile_program(nasm, source, name, out):
    """a PyTon text of apps/ -> an ASMO object, by pyton/py2asm.py and the assembler"""
    asm = os.path.join(WORK, name + '.asm')
    r = subprocess.run([sys.executable, os.path.join(ROOT, 'pyton', 'py2asm.py'), os.path.join(ROOT, 'apps', source),
                        '--target', 'ninux', '--name', name, '-o', asm], capture_output=True, text=True)
    if r.returncode != 0:
        sys.exit('build: py2asm stopped on apps/%s\n%s' % (source, (r.stderr or r.stdout)[:4000]))
    if nasm is None:
        return by_own(asm, out, [os.path.join(ROOT, 'pyton')])[0]
    r = subprocess.run([nasm, '-f', 'bin', '-w-all', '-I', os.path.join(ROOT, 'pyton') + os.sep, '-o', out, asm],
                       capture_output=True, text=True)
    if r.returncode != 0:
        sys.exit('build: nasm stopped on the program %s\n%s' % (name, r.stderr[:4000]))
    return open(out, 'rb').read()
