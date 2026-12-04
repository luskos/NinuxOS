#!/usr/bin/env python3
# source_check.py - apps/Source.asmo proved under real Python (NinuxOS v3.1.96, v3.1.97): the two containers - the
# texts that lie in the build, the whole one of a stick - are made with a trial passphrase (never the owner's), the
# program's own functions open them through stubs of source_read / peek, and what they show is set against the
# files of the project.
#
#   python test/try/source_check.py [--image | --stick]
#       --image: also build/work/disk_trial.img  - disk.img with the trial texts in the place of the real ones
#       --stick: also build/work/stick_trial.img - the same and the trial whole container 1 GiB in
#     for QEMU: test/qemu/q_v3_source*.txt
# The trial passphrase is the one line of TRIAL below; it opens nothing but the trial container.

import builtins
import hashlib
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.normpath(os.path.join(HERE, '..', '..'))
WORK = os.path.join(ROOT, 'build', 'work')
TRIAL = 'trial 3196'
SHOWN_TOO = ''.join(chr(n) for n in (0x401, 0x451, 0x2014, 0x2013, 0x201C, 0x201D, 0x201E, 0x2018, 0x2019, 0x2026,
                                        0x2116, 0xAB, 0xBB, 0xA7, 0xB0, 0xB1, 0xB5, 0xB7, 0xA9))     # letters the system has besides Cyrillic
sys.path.insert(0, os.path.join(ROOT, 'tools'))
sys.path.insert(0, os.path.join(ROOT, 'pyton'))
import source_container as sc          # noqa: E402


def main():
    os.makedirs(WORK, exist_ok=True)
    sc.PASS = os.path.join(WORK, 'trial.pass')
    sc.OUT = os.path.join(WORK, 'trial.nxc')
    with open(sc.PASS, 'w', encoding='utf-8') as f:
        f.write(TRIAL + '\n')
    sc.OUT_TEXTS = os.path.join(WORK, 'trial_texts.nxc')
    sc.pack(sc.OUT_TEXTS, texts=True)
    sc.pack(sc.OUT)
    texts = open(sc.OUT_TEXTS, 'rb')
    whole = open(sc.OUT, 'rb')
    room = bytearray(64 * 512)

    def source_read(sector, sectors):
        box = whole if sector & 0x40000000 else texts
        sector &= 0x3FFFFFFF
        box.seek(sector * 512)
        d = box.read(sectors * 512)
        if len(d) != sectors * 512:
            return 0
        room[:len(d)] = d
        return 4096

    def nothing(*a):
        return 0

    for name in ('fill', 'fill_round', 'text', 'window', 'cursor_show', 'poll', 'key', 'mouse_x', 'mouse_y',
                 'mouse_buttons', 'cabinet_changes', 'window_w', 'window_h'):
        setattr(builtins, name, nothing)
    builtins.meta_of = lambda a, b: ''
    builtins.load_text = lambda a: ''
    builtins.source_read = source_read
    builtins.peek = lambda a: room[a - 4096]
    g = {}
    exec(compile(open(os.path.join(ROOT, 'apps', 'Source.asmo'), encoding='utf-8').read(), 'Source.asmo', 'exec'), g)
    g['LK'].append(g['look_load']())
    g['LKD'].append(g['lk_new']())
    bad = 0

    def say(ok, what):
        nonlocal bad
        bad += 0 if ok else 1
        print('%-7s %s' % ('ok' if ok else 'WRONG', what))

    say(g['_head']() == 1 and g['state'] == 1, 'the header is read: ' + g['about'])
    g['word'] = 'not the passphrase'
    say(g['_login']() == 0 and g['state'] == 1 and len(g['NAMES']) == 0, 'a wrong passphrase opens nothing: ' + g['said'])
    g['word'] = TRIAL
    say(g['_login']() == 1 and g['state'] == 2 and g['word'] == '', 'the right one opens the list: %d things' % len(g['NAMES']))
    g['flt'] = 'locked'
    g['_filter']()
    say([g['NAMES'][i] for i in g['SHOWN']] == [n for n in g['NAMES'] if 'locked' in n] and len(g['SHOWN']) > 0,
        'narrowed by "locked": ' + ', '.join(g['NAMES'][i] for i in g['SHOWN']))
    for name in ('pyton/locked.ptn', 'docs/OPISANIE.md', 'DIRECTIVE.md', 'docs/OBZOR.md', 'kernel/New.kasm'):
        g['flt'] = name
        g['_filter']()
        g['sel'] = 0
        g['KEEP'] = 1 << 30
        g['_open']()
        while g['_part']() == 1:
            pass
        raw = open(os.path.join(ROOT, name), 'rb').read()
        want = raw.decode('utf-8').replace('\r', '').replace('\t', '    ')
        want = ''.join(c if ord(c) < 128 or 0x410 <= ord(c) <= 0x44F or c in SHOWN_TOO else '?' for c in want)
        got = '\n'.join(g['lines'])
        cols = g['_cols']()
        folded = []
        for line in want.split('\n'):
            while len(line) >= cols:
                folded.append(line[:cols])
                line = line[cols:]
            folded.append(line)
        while folded and folded[-1] == '':
            folded.pop()
        shown = [l.encode('latin-1').decode('cp1251') for l in g['lines']]
        while shown and shown[-1] == '':
            shown.pop()
        say(shown == folded, '%s: %d lines shown as they are in the file' % (name, len(shown)))
        if len(raw) < 100000:
            say(g['_verify']() == 1, g['said'])
    # a long thing with only 8 parts kept: down to its end, back up to its start - the same lines either way
    every = list(g['lines'])
    g['KEEP'] = 8
    g['_open']()
    while g['_part']() == 1:
        pass
    tail = list(g['lines'])
    say(g['first'] > 0 and tail == every[len(every) - len(tail):], 'kernel/New.kasm, 8 parts kept: the last %d lines of %d, from byte %d' % (len(tail), len(every), g['first']))
    seen = 0
    while g['first'] > 0:
        g['ftop'] = 0
        g['_key_thing'](0x80)
        seen += 1
    say(g['lines'][:200] == every[:200] and seen > 1, 'back up to the start in %d steps: the first lines again' % seen)
    # Tab: the whole container of the stick, with its own key; and back
    g['state'] = 2
    in_texts = len(g['NAMES'])
    say(all(sc.is_text(os.path.join(ROOT, n)) for n in g['NAMES']) and 'disk.img' not in g['NAMES'] and 'apps/Source.asmo' in g['NAMES'],
        'the build carries %d things, every one a text of the project' % in_texts)
    g['_key_list'](9)
    say(g['which'] == 1 and g['state'] == 1 and len(g['NAMES']) == 0, 'Tab: ' + g['about'])
    g['word'] = TRIAL
    say(g['_login']() == 1 and len(g['NAMES']) > in_texts and 'disk.img' in g['NAMES'], 'its list: %d things, disk.img among them' % len(g['NAMES']))
    g['_key_list'](9)
    say(g['which'] == 0 and g['state'] == 1, 'Tab again: ' + g['about'])
    g['word'] = TRIAL
    g['_login']()
    texts.close()
    # a byte changed in a thing: its sum must say so
    i = g['NAMES'].index('DIRECTIVE.md')
    data = bytearray(open(sc.OUT_TEXTS, 'rb').read())
    data[g['SECS'][i] * 512 + 100] ^= 1
    spoilt = os.path.join(WORK, 'trial_spoilt.nxc')
    open(spoilt, 'wb').write(data)
    texts = open(spoilt, 'rb')
    g['cur'] = i
    say(g['_verify']() == 0 and g['said'].startswith('CHANGED'), g['said'])
    texts.close()
    whole.close()
    os.remove(spoilt)
    if '--image' in sys.argv or '--stick' in sys.argv:
        out = os.path.join(WORK, 'disk_trial.img')
        with open(out, 'wb') as f:
            f.write(sc.into_image(open(os.path.join(ROOT, 'disk.img'), 'rb').read(), open(sc.OUT_TEXTS, 'rb').read()))
        print('source: %s = disk.img with the trial texts 64 MB in' % out)
        if '--stick' in sys.argv:
            sc.stick(out, os.path.join(WORK, 'stick_trial.img'))
    print('%d wrong' % bad)
    return 1 if bad else 0


if __name__ == '__main__':
    sys.exit(main())
