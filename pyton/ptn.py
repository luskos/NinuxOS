# ptn.py - PyTon's own files are .ptn (v3.3.30, T158; the owner: "to distinguish and get distinct from the Python a
# bit"). The libraries a PyTon program takes (pyton/formats.ptn, look.ptn, packed.ptn ...) are still Python as well:
# a program runs the same under real Python (pyton/test.py proves it). Python looks only for .py, so this teaches it
# .ptn too:
#   python pyton/ptn.py PROGRAM.py [ARGS]     the program run by real Python, its .ptn libraries found
#   import ptn; ptn.install()                 the same from a tool (tools/source_container.py takes locked.ptn)
# The compilers and tools stay .py: they are Python, not PyTon.
import importlib.machinery as machinery
import os
import runpy
import sys

HERE = os.path.dirname(os.path.abspath(__file__))


def install():
    """.ptn found as Python source wherever Python looks; pyton/ is one of the places"""
    if getattr(sys, '_ptn_on', False):
        return
    sys._ptn_on = True
    hook = machinery.FileFinder.path_hook(
        (machinery.ExtensionFileLoader, machinery.EXTENSION_SUFFIXES),
        (machinery.SourceFileLoader, machinery.SOURCE_SUFFIXES + ['.ptn']),
        (machinery.SourcelessFileLoader, machinery.BYTECODE_SUFFIXES))
    sys.path_hooks.insert(0, hook)
    sys.path_importer_cache.clear()
    if HERE not in sys.path:
        sys.path.append(HERE)


if __name__ == '__main__':
    if len(sys.argv) < 2:
        sys.exit('python pyton/ptn.py PROGRAM.py [ARGS]')
    install()
    sys.argv = sys.argv[1:]
    sys.path.insert(0, os.path.dirname(os.path.abspath(sys.argv[0])))
    runpy.run_path(sys.argv[0], run_name='__main__')
