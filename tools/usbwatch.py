#!/usr/bin/env python3
# usbwatch.py - what Windows sees on USB, live: every device that comes or goes, with its ID, name and driver
# (T125; NinuxOS Mobile M0.6.03). The first test of the phone's cable: run it, then plug and unplug the phone.
#   python tools/usbwatch.py
# A device that is plugged in and shows NOTHING here never reached Windows: the cable (a charge-only cable has no data
# wires), the port, or the phone. Sony's phones are VID 0FCE: 0DDE fastboot, ADDE flashmode, anything else Android.
# Ctrl+C ends it.

import ctypes
import os
import sys
import time

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import fastboot as fb          # noqa: E402  (its SetupAPI declarations)


def present():
    out = {}
    h = fb.sapi.SetupDiGetClassDevsW(None, 'USB', None, 0x6)             # present, all classes, on the USB bus
    if not h or h == ctypes.c_void_p(-1).value:
        return out
    i = 0
    while i < 256:
        d = fb.DEVINFO()
        d.size = ctypes.sizeof(fb.DEVINFO)
        if not fb.sapi.SetupDiEnumDeviceInfo(h, i, ctypes.byref(d)):
            break
        i += 1
        buf = ctypes.create_unicode_buffer(512)
        if not fb.sapi.SetupDiGetDeviceInstanceIdW(h, ctypes.byref(d), buf, 512, None):
            continue
        props = []
        for prop in (0, 4):                                               # the name, the driver
            b = ctypes.create_unicode_buffer(256)
            ok = fb.sapi.SetupDiGetDeviceRegistryPropertyW(h, ctypes.byref(d), prop, None, b, 512, None)
            props.append(b.value if ok else '-')
        out[buf.value] = props
    fb.sapi.SetupDiDestroyDeviceInfoList(h)
    return out


def line(iid, props):
    u = iid.upper()
    vid = u[u.index('VID_') + 4:u.index('VID_') + 8] if 'VID_' in u else '????'
    pid = u[u.index('PID_') + 4:u.index('PID_') + 8] if 'PID_' in u else '????'
    what = ''
    if vid == '0FCE':
        what = {'0DDE': '  <- THE PHONE IN FASTBOOT', 'ADDE': '  <- THE PHONE IN FLASHMODE'}.get(pid, '  <- THE PHONE (Android)')
    return '%s:%s  %-40s driver %s%s' % (vid, pid, props[0][:40], props[1], what)


def main():
    have = present()
    print('usbwatch: %d USB devices now. Plug the phone in / pull it out - what comes and goes is shown (Ctrl+C ends).' % len(have))
    for iid, p in have.items():
        if '0FCE' in iid.upper():
            print('  already here: ' + line(iid, p))
    while True:
        time.sleep(0.3)
        now = present()
        for iid in now:
            if iid not in have:
                print('+ came:  ' + line(iid, now[iid]))
        for iid in have:
            if iid not in now:
                print('- went:  ' + line(iid, have[iid]))
        have = now


if __name__ == '__main__':
    try:
        main()
    except KeyboardInterrupt:
        pass
