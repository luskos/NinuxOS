#!/usr/bin/env python3
# read_stick.py - the first part of a stick copied into a file, to be checked (NinuxOS, 15 October 2026).
# It ONLY READS: the stick is opened for reading, nothing is ever written to it.
#
#   python tools/read_stick.py 2          (run as administrator - Windows lets only the administrator read a whole disk)
#
# The number is the disk's number (PowerShell: Get-Disk). 160 MB are read - more than a NinuxOS image is - into
# build/work/stick.img; then tools/check_stick.py checks it against the build's signature and the released image.

import os
import sys

if len(sys.argv) != 2 or not sys.argv[1].isdigit():
    sys.exit('read_stick: python tools/read_stick.py DISK_NUMBER   (Get-Disk shows the numbers; run as administrator)')
ROOT = os.path.normpath(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..'))
out = os.path.join(ROOT, 'build', 'work', 'stick.img')
size = 160 * 1024 * 1024
with open(r'\\.\PhysicalDrive' + sys.argv[1], 'rb') as f:          # 'rb': reading only
    with open(out, 'wb') as o:
        done = 0
        while done < size:
            chunk = f.read(4 * 1024 * 1024)
            if not chunk:
                break
            o.write(chunk)
            done += len(chunk)
print('read_stick: %d MB of disk %s read into %s - nothing was written to the stick' % (done // (1024 * 1024), sys.argv[1], out))
