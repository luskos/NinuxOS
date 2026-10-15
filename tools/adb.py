#!/usr/bin/env python3
# adb.py - our own adb for Windows: a telephone with USB debugging on, spoken to through WinUSB (T125; v3.2.29).
#
#   python tools/adb.py devices                     is a telephone there, and what it says of itself
#   python tools/adb.py shell "COMMAND" [SECONDS]   a command run on the telephone (as the user `shell`); what it said
#   python tools/adb.py push FILE PATH              FILE put on the telephone at PATH (mode 0755 - it can be run)
#   python tools/adb.py carry [ELF]                 NinuxOS put into /data/local/tmp and started over Android's kernel
#                                                   (the way without unlocking: nothing of the system is touched)
#
# Like tools/fastboot.py: Google's adb.exe finds a telephone only under Google's driver; here any WinUSB driver will do
# (Zadig, on the telephone's ADB interface - "Interface 1", class FF 42 01). The protocol of Android 2.3 (no keys yet:
# AUTH came with 4.2): 24-byte messages - CNXN, OPEN, OKAY, WRTE, CLSE - and the `sync:` service for files.

import os
import struct
import sys
import time

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import fastboot as fb                                                 # noqa: E402

CNXN, OPEN, OKAY, WRTE, CLSE = 0x4E584E43, 0x4E45504F, 0x59414B4F, 0x45545257, 0x45534C43
MAXDATA = 4096


class Adb:
    def __init__(self):
        self.t = None
        for p in fb.paths():
            try:
                t = fb.Phone(p)
            except OSError:
                continue
            if t.kind == (0xFF, 0x42, 0x01):
                self.t = t
                break
            t.close()
        if self.t is None:
            sys.exit('adb: no telephone with USB debugging found. On it: Settings - Applications - Development - USB '
                     'debugging;\n     its driver: Zadig, "Xperia PLAY (Interface 1)" or the USB ID ending in 01 - WinUSB')
        self.local = 0
        self.send(CNXN, 0x01000000, MAXDATA, b'host::\0')
        while True:
            cmd, a0, a1, data = self.recv(10)
            if cmd == CNXN:
                self.banner = data.rstrip(b'\0').decode('latin-1')
                break

    def send(self, cmd, a0, a1, data=b''):
        self.t.write(struct.pack('<6I', cmd, a0, a1, len(data), sum(data) & 0xFFFFFFFF, cmd ^ 0xFFFFFFFF))
        if data:
            self.t.write(data)

    def recv(self, secs):
        end = time.time() + secs
        while True:
            h = self.t.read(24, quiet=True)
            if h is not None and len(h) == 24:
                break
            if time.time() > end:
                raise TimeoutError
        cmd, a0, a1, n, crc, magic = struct.unpack('<6I', h)
        data = b''
        while len(data) < n:
            data += self.t.read(n - len(data))
        return cmd, a0, a1, data

    def open(self, service):
        self.local += 1
        self.send(OPEN, self.local, 0, service.encode() + b'\0')
        while True:
            cmd, a0, a1, data = self.recv(10)
            if cmd == OKAY and a1 == self.local:
                return self.local, a0
            if cmd == CLSE and a1 == self.local:                       # (a late CLSE of an earlier stream is not ours)
                raise OSError('the telephone refused ' + service)

    def shell(self, command, secs=10, out=sys.stdout):
        local, remote = self.open('shell:' + command)
        end = time.time() + secs
        while time.time() < end:
            try:
                cmd, a0, a1, data = self.recv(max(0.5, end - time.time()))
            except TimeoutError:
                break
            if cmd == WRTE:
                out.write(data.decode('latin-1'))
                out.flush()
                self.send(OKAY, local, remote)
            elif cmd == CLSE:
                return True
        self.send(CLSE, local, remote)                                   # still running: we stop listening
        return False

    def push(self, data, path, mode=0o100755):
        local, remote = self.open('sync:')
        target = ('%s,%d' % (path, mode)).encode()
        stream = b'SEND' + struct.pack('<I', len(target)) + target
        for at in range(0, len(data), 65536):
            part = data[at:at + 65536]
            stream += b'DATA' + struct.pack('<I', len(part)) + part
        stream += b'DONE' + struct.pack('<I', int(time.time()))
        for at in range(0, len(stream), MAXDATA):
            self.send(WRTE, local, remote, stream[at:at + MAXDATA])
            while True:
                cmd, a0, a1, d = self.recv(10)
                if cmd == OKAY:
                    break
                if cmd == CLSE:
                    raise OSError('the telephone closed the transfer')
        cmd, a0, a1, d = self.recv(10)
        self.send(OKAY, local, remote)
        self.send(WRTE, local, remote, b'QUIT' + struct.pack('<I', 0))
        self.send(CLSE, local, remote)
        if not d.startswith(b'OKAY'):
            raise OSError('the telephone did not take the file: %s' % d[8:].decode('latin-1'))

    def close(self):
        self.t.close()


def main():
    a = sys.argv[1:]
    if not a or a[0] not in ('devices', 'shell', 'push', 'carry'):
        sys.exit('adb: devices | shell "COMMAND" [SECONDS] | push FILE PATH | carry [ELF]')
    d = Adb()
    try:
        if a[0] == 'devices':
            print('adb: ' + d.banner)
            d.shell('getprop ro.product.model; getprop ro.build.version.release; uname -a; id', 5)
        elif a[0] == 'shell':
            d.shell(a[1], int(a[2]) if len(a) > 2 else 10)
        elif a[0] == 'push':
            data = open(a[1], 'rb').read()
            d.push(data, a[2])
            print('adb: %s -> %s (%d bytes)' % (a[1], a[2], len(data)))
        else:
            elf = a[1] if len(a) > 1 else os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'build',
                                                       'carry', 'armlinux', 'ninux_arm')
            data = open(elf, 'rb').read()
            d.push(data, '/data/local/tmp/ninux')
            print('adb: NinuxOS (%d bytes) -> /data/local/tmp/ninux; started:' % len(data))
            d.shell('/data/local/tmp/ninux', 30)
    finally:
        d.close()


if __name__ == '__main__':
    main()
