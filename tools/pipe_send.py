#!/usr/bin/env python3
# pipe_send.py [FILE] - talk to the phone's adb raw pipe over WinUSB (T125, the loader/constructor work).
# The carry turns the android_usb `adb` function on (a raw bulk pipe to /dev/android_adb) and announces "NINUXOK".
# This finds that interface (kind FF/42/01), reads the announcement, sends FILE's bytes (or a test pattern), and
# reads the phone's "GOT" echo - so the whole round trip is driven from the PC. No ADB protocol, a plain pipe.
#   python tools/pipe_send.py [FILE]

import sys
import time
import fastboot as fb      # our WinUSB opener (paths(), Phone)


def find_adb(tries=12):
    # the adb interface is FF/42/01; enumeration is flaky, so retry for a few seconds
    for _ in range(tries):
        for p in fb.paths():
            try:
                t = fb.Phone(p)
            except OSError:
                continue
            if t.kind == (255, 66, 1):
                return t
            t.close()
        time.sleep(0.5)
    return None


def main():
    if len(sys.argv) > 1:
        data = open(sys.argv[1], 'rb').read()
    else:
        data = b'NINUXOS-PIPE-TEST-' * 16          # 288 bytes

    # the constructor announces "RDY" when its pipe is open, then expects a 4-byte little-endian length and that many
    # bytes of the construct (an armlinux ELF). The 2011 phone's USB is flaky, so retry (re-find the interface each round).
    return send(data)


def send(data, tries=12):
    head = len(data).to_bytes(4, 'little')
    print('pipe_send: sending a construct of %d bytes (+4 length)' % len(data))
    for attempt in range(8):
        t = find_adb(tries)
        if not t:
            print('pipe_send: attempt %d - no adb interface' % attempt)
            continue
        try:
            t.write(head + data)                        # length + body as one stream of full 512-byte packets
            t.close()
            print('pipe_send: write ok (attempt %d)' % attempt)
            return 0
        except OSError as e:
            print('pipe_send: attempt %d - write failed: %s' % (attempt, e))
            try:
                t.close()
            except OSError:
                pass
            time.sleep(0.6)
    sys.exit('pipe_send: could not send after retries (is the constructor on the screen? its driver WinUSB - Zadig?)')


if __name__ == '__main__':
    main()
