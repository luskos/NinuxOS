# report.py - take the object `report` (what `autotest` gathered) out of a NinuxOS stick or image (T116).
#
#   python tools/report.py IMAGE [NAME]        from an image file (disk.img, or a copy of a stick)
#   python tools/report.py --disk N [NAME]     straight from the USB disk number N (an Administrator's console;
#                                              powershell Get-Disk says the numbers). Nothing is written to it.
# The text goes to docs/reports/NAME_vX.Y.ZZ.txt and its first lines are shown. NAME is `report` unless said.
import os
import re
import struct
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
sys.path.insert(0, HERE)
import build_disk as b

args = sys.argv[1:]
if not args:
    sys.exit(__doc__ or 'report.py IMAGE [NAME]  |  report.py --disk N [NAME]')
size = os.path.getsize(os.path.join(ROOT, 'disk.img')) + (64 << 20)        # the image and what the system may have added
if args[0] == '--disk':
    path, args = r'\\.\PhysicalDrive%d' % int(args[1]), args[2:]
    try:
        f = open(path, 'rb', buffering=0)
    except OSError as e:
        sys.exit('report: the disk does not open (%s). Start the console as Administrator.' % e)
    img = bytearray()
    while len(img) < size:
        piece = f.read(1 << 20)
        if not piece:
            break
        img += piece
else:
    path, args = args[0], args[1:]
    img = bytearray(open(path, 'rb').read())
name = args[0] if args else 'report'
said = sorted(set(m.group().decode() for m in re.finditer(rb'NinuxOS v3\.\d\.\d\d', img[:600 * 512])))
found = None
for t in b.all_tables(img):
    for e, n, lba, sectors, ident in t.entries(img):
        if n == name:
            found = lba * b.SECTOR
if found is None:
    sys.exit('report: no object `%s` in the cabinet of %s (the system there says %s). Was `autotest` run, and from this stick?'
             % (name, path, ', '.join(said) or 'nothing'))
data = found + struct.unpack_from('<Q', img, found + 0x10)[0]
text = bytes(img[data:data + struct.unpack_from('<Q', img, found + 0x58)[0]]).decode('latin-1')
version = (said[0].split()[-1] if said else 'v?')
out = os.path.join(ROOT, 'docs', 'reports')
os.makedirs(out, exist_ok=True)
out = os.path.join(out, '%s_%s.txt' % (name, version))
open(out, 'w', encoding='utf-8', newline='\n').write(text)
print('report: `%s` of %s, %d bytes, %d lines -> %s' % (name, version, len(text), text.count('\n'), os.path.relpath(out, ROOT)))
print('\n'.join(text.split('\n')[:12]))
