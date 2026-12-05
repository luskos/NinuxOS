"""figlet_test.py - the port (apps/Figlet.asmo) and the original pyfiglet side by side (v3.4.36, T181).

The rule of docs/OOP_TO_OP.md: the port is right when the same sources give the same products.
    python test/figlet/figlet_test.py PATH/TO/pyfiglet/__init__.py
The original is not kept in NinuxOS; give the path to its __init__.py (pyfiglet, MIT). Without it the port is
run alone on a few known products.
"""
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.normpath(os.path.join(HERE, '..', '..'))
FLF = os.path.join(ROOT, 'assets', 'figlet', 'standard.flf')

TEXTS = ['Hi', 'NinuxOS', 'Hello, world!', 'OP not OOP', 'a', ' ', '', 'The quick brown fox jumps over the lazy dog',
         '0123456789', '!"#$%&()*+,-./:;<=>?@[]^_`{|}~' + chr(92) + "'", 'two' + chr(10) + 'lines', 'x' + chr(10) * 2 + 'y',
         'ÄÖÜäöüß', 'Ninux ' * 9, '//\\\\<<>>[]{}()||__', 'AVAVAV WWW mmm', 'end ', '  lead', 'Ĉeĥoslovakio ŭ',
         'longwordwithoutanyspacesatallthatmustbreaksomewhere']
WIDTHS = [80, 40, 20, 12, 120]
JUST = ['auto', 'left', 'center', 'right']
DIRS = ['auto', 'right-to-left']


def pup(name):
    # a pup package (pup/NAME.ptn) as a Python module, so that `from pup_NAME import ...` works here too (v3.4.38)
    import types
    m = types.ModuleType('pup_' + name)
    exec(compile(open(os.path.join(ROOT, 'pup', name + '.ptn'), encoding='utf-8').read(), name + '.ptn', 'exec'), m.__dict__)
    sys.modules['pup_' + name] = m


def port():
    pup('strings')
    objs = {'font_standard': open(FLF, encoding='utf-8').read()}
    g = {'load_text': lambda n: objs.get(n, ''), 'save_text': lambda n, t: objs.__setitem__(n, t),
         'ob_count': lambda: 0, 'ob_meta': lambda i, k: ''}
    exec(compile(open(os.path.join(ROOT, 'apps', 'Figlet.asmo'), encoding='utf-8').read(), 'Figlet.asmo', 'exec'), g)
    return g, objs


def original(path):
    src = open(path, encoding='utf-8').read().replace('from .version import __version__', "__version__ = 'ref'")
    g = {'__name__': 'pyfiglet_ref'}
    exec(compile(src, 'pyfiglet', 'exec'), g)
    flf = open(FLF, encoding='utf-8').read()
    g['FigletFont'].preloadFont = classmethod(lambda cls, font: flf)
    return g


def main():
    g, objs = port()
    bad = 0
    n = 0
    if len(sys.argv) > 1:
        ref = original(sys.argv[1])
        for d in DIRS:
            for w in WIDTHS:
                if w < 20 and d != 'auto':
                    continue        # the original never ends there (a word wider than the line, right to left)
                for j in JUST:
                    f = ref['Figlet'](font='standard', width=w, justify=j, direction=d)
                    for t in TEXTS:
                        try:
                            want = str(f.renderText(t))
                        except Exception as e:                      # CharNotPrinted and the like
                            want = 'ERR ' + type(e).__name__
                        got = g['draw_text'](t, 'standard', w, j, d)
                        if g['ERR'][0]:
                            got = 'ERR CharNotPrinted'
                        n += 1
                        if got != want:
                            bad += 1
                            if bad <= 3:
                                print('DIFF', repr(t), w, j, d)
                                print(want)
                                print(got)
    # the socket itself: source in, product out
    objs['figlet_in'] = 'OP'
    objs['figlet_set'] = 'font standard' + chr(10) + 'width 80'
    lines = g['render'](0, 0)
    n += 1
    if lines != 6 or 'figlet_out' not in objs or '___' not in objs['figlet_out']:
        bad += 1
        print('render socket', lines)
    objs['figlet_set'] = 'font nosuch'
    n += 1
    if g['render'](0, 0) != -1:
        bad += 1
        print('a missing font is not an error')
    objs['figlet_in_7'] = 'Mine'                            # v3.4.37: a caller's own slot
    n += 1
    if g['render'](7, 0) != 6 or objs.get('figlet_out_7', '') == objs['figlet_out'] or objs['figlet_in'] != 'OP':
        bad += 1
        print('the slot _7 is not its own')
    print('figlet:', n, 'cases,', bad, 'differ')
    return 1 if bad else 0


if __name__ == '__main__':
    sys.exit(main())
