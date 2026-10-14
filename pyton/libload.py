# libload.py - a library as an object of compiled code, loaded into the program and called directly
# (NinuxOS v3.2.12; T122 way 2, PARADIGM 6.3). The other way - an object that serves - is serve.py.
#
#   from libload import lib_load
#   L = lib_load("wordkit")        -> {name: function} of the library object wordkit, or None if there is none
#   L["shout"]("hi")
#
# Compiled by py2asm this file is not used: lib_load is pyton/libload.inc, which copies the object's code (made by
# py2asm --library) into the program's memory, gives it the addresses of the program's runtime and calls it.
# Under Python (the proof of pyton/test.py) the library is the module of that name.

import importlib


def lib_load(name):
    try:
        m = importlib.import_module(name)
    except ImportError:
        return None
    found = {}
    for k, v in vars(m).items():
        if callable(v) and not k.startswith('_') and getattr(v, '__module__', None) == name:
            found[k] = v
    return found
