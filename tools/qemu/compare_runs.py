# compare_runs.py - two runs of the same QEMU script (tools/qemu/qrun.py --out A, --out B) set side by side: the serial
# logs line by line with every number of 3 digits or more taken as the same (times, addresses, speeds), and every
# picture dot by dot. Made for the new core (v3.3.04, K2): "everything consistent and up and running the same".
#   python tools/qemu/compare_runs.py A B
import os
import re
import sys

from PIL import Image, ImageChops


def lines(path):
    out = []
    for l in open(path, encoding='latin-1').read().splitlines():
        out.append(re.sub(r'[0-9]{3,}', 'N', l))
    return out


def main(a, b):
    import difflib
    la, lb = lines(os.path.join(a, 'serial.log')), lines(os.path.join(b, 'serial.log'))
    diff = [d for d in difflib.unified_diff(la, lb, a, b, lineterm='', n=0) if not d.startswith(('---', '+++', '@@'))]
    print('serial: %d and %d lines, %s' % (len(la), len(lb), 'the same' if not diff else '%d lines differ:' % len(diff)))
    for d in diff[:40]:
        print('  ' + d)
    same = 0
    for f in sorted(os.listdir(a)):
        if f.endswith('.png') and os.path.exists(os.path.join(b, f)):
            x = Image.open(os.path.join(a, f)).convert('RGB')
            y = Image.open(os.path.join(b, f)).convert('RGB')
            box = ImageChops.difference(x, y).getbbox() if x.size == y.size else (0, 0) + x.size
            if box is None:
                same += 1
            else:
                print('picture %s: differs in %s' % (f, box))
    print('pictures: %d the same' % same)


if __name__ == '__main__':
    main(sys.argv[1], sys.argv[2])
