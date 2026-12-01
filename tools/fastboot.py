#!/usr/bin/env python3
# fastboot.py - our own fastboot for Windows: a telephone in fastboot mode, spoken to through WinUSB (T125; v3.2.28 - not yet tried on a telephone).
#
#   (every command WAITS up to 90 s for the phone: run it FIRST, then hold Search and put the cable in)
#   python tools/fastboot.py devices                 is a telephone in fastboot mode there? (its answer to getvar)
#   python tools/fastboot.py boot FILE               FILE sent and started once - NOTHING is written to the telephone
#   python tools/fastboot.py getvar NAME             one of the bootloader's values (version, product, ...)
#   python tools/fastboot.py oem unlock 0xKEY        PERMANENT: unlocks the bootloader and WIPES the telephone's data
#                                                     (factory reset, DRM keys gone). KEY is Sony's unlock code for this
#                                                     telephone's IMEI, from opendevices.sony.net (the owner enters the
#                                                     IMEI there; Sony gives back 0x<16 hex>). A wrong code only FAILs -
#                                                     the wipe happens only on a code the bootloader accepts.
#   python tools/fastboot.py flash PART FILE         PERMANENT: FILE written into partition PART (e.g. boot). Only on the
#                                                     owner's word; the stock firmware (FTF) in the recovery pack restores.
#   python tools/fastboot.py reboot                  start the phone normally (from its boot partition)
#
# Why our own: Google's fastboot.exe finds a telephone only under Google's driver (its own GUID), and Sony's driver for
# the 2011 Xperias is only an INF over Google's signed package - changed, Windows 11 refuses it. Here any WinUSB driver
# will do - the one Zadig puts on the telephone (Zadig: github.com/pbatard/libwdi, "WinUSB" on "S1Boot Fastboot" /
# USB ID 0FCE 0DDE). The telephone is found by its USB ID (Sony: 0FCE) and by the GUID its driver gave it.
# Plain Python (ctypes, winreg), nothing to install. There is no `flash` here on purpose: only `boot`.

import ctypes
import ctypes.wintypes as wt
import sys
import time
import winreg

SONY = 0x0FCE
ANDROID_GUID = '{F72FE0D4-CBCB-407D-8814-9ED673D0DD6B}'          # Google's driver gives fastboot devices this one

k32 = ctypes.WinDLL('kernel32', use_last_error=True)
sapi = ctypes.WinDLL('setupapi', use_last_error=True)
wusb = ctypes.WinDLL('winusb', use_last_error=True)


class GUID(ctypes.Structure):
    _fields_ = [('a', wt.DWORD), ('b', wt.WORD), ('c', wt.WORD), ('d', ctypes.c_ubyte * 8)]

    @classmethod
    def of(cls, text):
        h = text.strip('{}').replace('-', '')
        g = cls(int(h[0:8], 16), int(h[8:12], 16), int(h[12:16], 16))
        for i in range(8):
            g.d[i] = int(h[16 + 2 * i:18 + 2 * i], 16)
        return g


class IFACE(ctypes.Structure):
    _fields_ = [('size', wt.DWORD), ('guid', GUID), ('flags', wt.DWORD), ('reserved', ctypes.c_void_p)]


class PIPE(ctypes.Structure):
    _fields_ = [('type', ctypes.c_int), ('id', ctypes.c_ubyte), ('packet', wt.USHORT), ('interval', ctypes.c_ubyte)]


class IDESC(ctypes.Structure):
    _pack_ = 1
    _fields_ = [('bLength', ctypes.c_ubyte), ('bDescriptorType', ctypes.c_ubyte), ('bInterfaceNumber', ctypes.c_ubyte),
                ('bAlternateSetting', ctypes.c_ubyte), ('bNumEndpoints', ctypes.c_ubyte), ('cls', ctypes.c_ubyte),
                ('sub', ctypes.c_ubyte), ('proto', ctypes.c_ubyte), ('iInterface', ctypes.c_ubyte)]


sapi.SetupDiGetClassDevsW.restype = ctypes.c_void_p
sapi.SetupDiGetClassDevsW.argtypes = [ctypes.POINTER(GUID), wt.LPCWSTR, wt.HWND, wt.DWORD]
sapi.SetupDiEnumDeviceInterfaces.argtypes = [ctypes.c_void_p, ctypes.c_void_p, ctypes.POINTER(GUID), wt.DWORD,
                                             ctypes.POINTER(IFACE)]
sapi.SetupDiGetDeviceInterfaceDetailW.argtypes = [ctypes.c_void_p, ctypes.POINTER(IFACE), ctypes.c_void_p, wt.DWORD,
                                                  ctypes.POINTER(wt.DWORD), ctypes.c_void_p]
sapi.SetupDiDestroyDeviceInfoList.argtypes = [ctypes.c_void_p]
k32.CreateFileW.restype = ctypes.c_void_p
k32.CreateFileW.argtypes = [wt.LPCWSTR, wt.DWORD, wt.DWORD, ctypes.c_void_p, wt.DWORD, wt.DWORD, ctypes.c_void_p]
k32.CloseHandle.argtypes = [ctypes.c_void_p]
wusb.WinUsb_Initialize.argtypes = [ctypes.c_void_p, ctypes.POINTER(ctypes.c_void_p)]
wusb.WinUsb_QueryInterfaceSettings.argtypes = [ctypes.c_void_p, ctypes.c_ubyte, ctypes.POINTER(IDESC)]
wusb.WinUsb_QueryPipe.argtypes = [ctypes.c_void_p, ctypes.c_ubyte, ctypes.c_ubyte, ctypes.POINTER(PIPE)]
wusb.WinUsb_SetPipePolicy.argtypes = [ctypes.c_void_p, ctypes.c_ubyte, wt.ULONG, wt.ULONG, ctypes.c_void_p]
wusb.WinUsb_WritePipe.argtypes = [ctypes.c_void_p, ctypes.c_ubyte, ctypes.c_void_p, wt.ULONG,
                                  ctypes.POINTER(wt.ULONG), ctypes.c_void_p]
wusb.WinUsb_ReadPipe.argtypes = wusb.WinUsb_WritePipe.argtypes
wusb.WinUsb_Free.argtypes = [ctypes.c_void_p]


class DEVINFO(ctypes.Structure):
    _fields_ = [('size', wt.DWORD), ('guid', GUID), ('inst', wt.DWORD), ('reserved', ctypes.c_void_p)]


sapi.SetupDiEnumDeviceInfo.argtypes = [ctypes.c_void_p, wt.DWORD, ctypes.POINTER(DEVINFO)]
sapi.SetupDiGetDeviceInstanceIdW.argtypes = [ctypes.c_void_p, ctypes.POINTER(DEVINFO), ctypes.c_wchar_p, wt.DWORD,
                                             ctypes.c_void_p]
sapi.SetupDiGetDeviceRegistryPropertyW.argtypes = [ctypes.c_void_p, ctypes.POINTER(DEVINFO), wt.DWORD, ctypes.c_void_p,
                                                   ctypes.c_void_p, wt.DWORD, ctypes.c_void_p]
MODES = {0x0DDE: 'FASTBOOT (blue)', 0xADDE: 'flashmode (green)'}


def seen():
    """every Sony USB device Windows sees right now: (its ID, its name, its driver) - to tell what the phone is in"""
    out = []
    try:
        h = sapi.SetupDiGetClassDevsW(None, 'USB', None, 0x6)          # present, all classes, on the USB bus
        if not h or h == ctypes.c_void_p(-1).value:
            return out
        i = 0
        while i < 64:
            d = DEVINFO()
            d.size = ctypes.sizeof(DEVINFO)
            if not sapi.SetupDiEnumDeviceInfo(h, i, ctypes.byref(d)):
                break
            i += 1
            buf = ctypes.create_unicode_buffer(512)
            if not sapi.SetupDiGetDeviceInstanceIdW(h, ctypes.byref(d), buf, 512, None):
                continue
            iid = buf.value
            if ('VID_%04X' % SONY) not in iid.upper():
                continue
            props = []
            for prop in (0, 4):                                          # SPDRP_DEVICEDESC, SPDRP_SERVICE
                b = ctypes.create_unicode_buffer(256)
                if sapi.SetupDiGetDeviceRegistryPropertyW(h, ctypes.byref(d), prop, None, b, 512, None):
                    props.append(b.value)
                else:
                    props.append('-')
            out.append((iid, props[0], props[1]))
        sapi.SetupDiDestroyDeviceInfoList(h)
    except Exception as e:                                               # (only a help: never stop the wait for it)
        out.append(('?', str(e), '-'))
    return out


def describe(dev):
    iid, name, driver = dev
    pid = 0
    u = iid.upper()
    if 'PID_' in u:
        try:
            pid = int(u[u.index('PID_') + 4:u.index('PID_') + 8], 16)
        except ValueError:
            pass
    mode = MODES.get(pid, 'Android / charging (not fastboot)')
    tip = ''
    if pid == 0x0DDE and driver.lower() != 'winusb':
        tip = '  <- FASTBOOT, but its driver is not WinUSB: run Zadig now (List All Devices, S1Boot Fastboot, WinUSB)'
    return '  Windows sees %04X:%04X  %s  "%s", driver %s%s' % (SONY, pid, mode, name, driver, tip)


def guids():
    """the GUIDs the drivers of Sony's devices gave them (Zadig writes its own), and Google's"""
    out = [ANDROID_GUID]
    try:
        usb = winreg.OpenKey(winreg.HKEY_LOCAL_MACHINE, r'SYSTEM\CurrentControlSet\Enum\USB')
    except OSError:
        return out
    i = 0
    while True:
        try:
            dev = winreg.EnumKey(usb, i)
        except OSError:
            break
        i += 1
        if not dev.upper().startswith('VID_%04X' % SONY):
            continue
        dk = winreg.OpenKey(usb, dev)
        j = 0
        while True:
            try:
                inst = winreg.EnumKey(dk, j)
            except OSError:
                break
            j += 1
            for name in ('DeviceInterfaceGUIDs', 'DeviceInterfaceGUID'):
                try:
                    v = winreg.QueryValueEx(winreg.OpenKey(dk, inst + r'\Device Parameters'), name)[0]
                except OSError:
                    continue
                for g in (v if isinstance(v, list) else [v]):
                    if g and g.upper() not in [x.upper() for x in out]:
                        out.append(g)
    return out


def paths():
    """the Windows paths of the Sony devices WinUSB can open"""
    found = []
    for g in guids():
        guid = GUID.of(g)
        h = sapi.SetupDiGetClassDevsW(ctypes.byref(guid), None, None, 0x12)     # present, by interface
        if not h or h == ctypes.c_void_p(-1).value:
            continue
        n = 0
        while True:
            itf = IFACE()
            itf.size = ctypes.sizeof(IFACE)
            if not sapi.SetupDiEnumDeviceInterfaces(h, None, ctypes.byref(guid), n, ctypes.byref(itf)):
                break
            n += 1
            need = wt.DWORD()
            sapi.SetupDiGetDeviceInterfaceDetailW(h, ctypes.byref(itf), None, 0, ctypes.byref(need), None)
            buf = ctypes.create_string_buffer(need.value)
            ctypes.c_uint32.from_buffer(buf).value = 8 if ctypes.sizeof(ctypes.c_void_p) == 8 else 6
            if sapi.SetupDiGetDeviceInterfaceDetailW(h, ctypes.byref(itf), buf, need, None, None):
                p = ctypes.wstring_at(ctypes.addressof(buf) + 4)
                if ('vid_%04x' % SONY) in p.lower() and p not in found:
                    found.append(p)
        sapi.SetupDiDestroyDeviceInfoList(h)
    return found


class Phone:
    def __init__(self, path):
        self.file = k32.CreateFileW(path, 0xC0000000, 3, None, 3, 0x40000080, None)   # read+write, overlapped
        if not self.file or self.file == ctypes.c_void_p(-1).value:
            raise OSError('the telephone does not open (%d) - is another program using it?' % ctypes.get_last_error())
        self.h = ctypes.c_void_p()
        if not wusb.WinUsb_Initialize(self.file, ctypes.byref(self.h)):
            raise OSError('WinUSB does not take it (%d) - is its driver WinUSB?' % ctypes.get_last_error())
        d = IDESC()
        wusb.WinUsb_QueryInterfaceSettings(self.h, 0, ctypes.byref(d))
        self.kind = (d.cls, d.sub, d.proto)                                       # fastboot FF 42 03, adb FF 42 01
        self.inp = self.out = None
        for i in range(d.bNumEndpoints):
            p = PIPE()
            wusb.WinUsb_QueryPipe(self.h, 0, i, ctypes.byref(p))
            if p.type == 2:                                                       # bulk
                if p.id & 0x80:
                    self.inp = p.id
                else:
                    self.out = p.id
        if self.inp is None or self.out is None:
            raise OSError('this interface has no bulk pipes - not the fastboot one')
        t = wt.ULONG(5000)
        for pipe in (self.inp, self.out):
            wusb.WinUsb_SetPipePolicy(self.h, pipe, 3, 4, ctypes.byref(t))       # PIPE_TRANSFER_TIMEOUT

    def write(self, data):
        at = 0
        while at < len(data):
            part = data[at:at + 65536]
            n = wt.ULONG()
            buf = ctypes.create_string_buffer(part, len(part))
            if not wusb.WinUsb_WritePipe(self.h, self.out, buf, len(part), ctypes.byref(n), None):
                raise OSError('writing to the telephone failed (%d)' % ctypes.get_last_error())
            at += n.value

    def read(self, size, quiet=False):
        """one transfer from the telephone, at most size bytes; None when it said nothing in time (quiet)"""
        buf = ctypes.create_string_buffer(size)
        n = wt.ULONG()
        if not wusb.WinUsb_ReadPipe(self.h, self.inp, buf, size, ctypes.byref(n), None):
            if quiet and ctypes.get_last_error() == 121:                          # the time ran out
                return None
            raise OSError('no answer from the telephone (%d)' % ctypes.get_last_error())
        return buf.raw[:n.value]

    def answer(self):
        """the bootloader's answers until OKAY / FAIL / DATA (INFO lines are shown)"""
        while True:
            buf = ctypes.create_string_buffer(256)
            n = wt.ULONG()
            if not wusb.WinUsb_ReadPipe(self.h, self.inp, buf, 256, ctypes.byref(n), None):
                raise OSError('no answer from the telephone (%d)' % ctypes.get_last_error())
            r = buf.raw[:n.value].decode('latin-1')
            if r.startswith('INFO'):
                print('  telephone: ' + r[4:])
                continue
            return r[:4], r[4:]

    def command(self, text):
        self.write(text.encode())
        return self.answer()

    def close(self):
        wusb.WinUsb_Free(self.h)
        k32.CloseHandle(self.file)


def phone(wait=90):
    """the telephone in fastboot mode. The bootloader keeps the blue light only while the PC talks to it - a light that
    blinks once and goes off is a bootloader nobody answered. So this WAITS: start the command FIRST, then hold Search
    and put the cable in; the moment Windows shows the phone it is opened and spoken to."""
    t0 = time.time()
    told = False
    last = None
    shown = None
    while True:
        now = seen()
        if now != shown:
            if not now and shown:
                print('  Windows sees no Sony device now (the cable out, or the phone went off)')
            for dev in now:
                print(describe(dev))
            shown = now
        for p in paths():
            try:
                return Phone(p)
            except OSError as e:
                last = e
        if time.time() - t0 > wait:
            break
        if not told:
            print('fastboot: waiting for the phone (%d s) - NOW: phone off, hold Search, put the cable in, keep holding\n'
                  '          until this says it found it' % wait)
            told = True
        time.sleep(0.2)
    if last:
        sys.exit('fastboot: %s' % last)
    sys.exit('fastboot: no Sony telephone in fastboot mode came. The telephone off, then held its key while the cable\n'
             '          goes in (the light turns blue); its driver must be WinUSB (Zadig: "S1Boot Fastboot", 0FCE 0DDE)')


def boot(t, path):
    """FILE sent and started once (nothing written to the phone)"""
    data = open(path, 'rb').read()
    kind, rest = t.command('download:%08x' % len(data))
    if kind != 'DATA':
        sys.exit('fastboot: the telephone will not take %d bytes: %s %s' % (len(data), kind, rest))
    print('fastboot: sending %s (%d bytes)' % (path, len(data)))
    t.write(data)
    kind, rest = t.answer()
    if kind != 'OKAY':
        sys.exit('fastboot: sending failed: %s %s' % (kind, rest))
    kind, rest = t.command('boot')
    print('fastboot: boot - %s %s' % (kind, rest))
    if kind != 'OKAY':
        sys.exit(1)


def main():
    a = sys.argv[1:]
    if not a or a[0] not in ('devices', 'boot', 'getvar', 'oem', 'flash', 'reboot'):
        sys.exit('fastboot: devices | boot FILE | getvar NAME | oem unlock 0xKEY | flash PART FILE | reboot')
    t = phone()
    print('fastboot: found the phone')
    try:
        if a[0] == 'devices':
            for v in ('version', 'product', 'serialno'):
                print('%-9s %s' % (v, ' '.join(t.command('getvar:' + v))))
        elif a[0] == 'getvar':
            print(' '.join(t.command('getvar:' + a[1])))
        elif a[0] == 'reboot':
            print('fastboot: reboot - %s %s' % t.command('reboot'))
        elif a[0] == 'flash':
            # PERMANENT: the file is downloaded, then written into the partition (the same download as `boot`)
            data = open(a[2], 'rb').read()
            kind, rest = t.command('download:%08x' % len(data))
            if kind != 'DATA':
                sys.exit('fastboot: the telephone will not take %d bytes: %s %s' % (len(data), kind, rest))
            print('fastboot: sending %s (%d bytes)' % (a[2], len(data)))
            t.write(data)
            kind, rest = t.answer()
            if kind != 'OKAY':
                sys.exit('fastboot: sending failed: %s %s' % (kind, rest))
            kind, rest = t.command('flash:' + a[1])
            print('fastboot: flash %s - %s %s' % (a[1], kind, rest))
            if kind != 'OKAY':
                sys.exit(1)
        elif a[0] == 'oem':
            # oem unlock 0xKEY is PERMANENT: the bootloader is opened and the telephone's data wiped. The whole
            # fastboot word ('oem unlock 0x...') is sent as one command; the bootloader answers OKAY or FAIL.
            cmd = 'oem ' + ' '.join(a[1:])
            print('fastboot: %s' % cmd)
            kind, rest = t.command(cmd)
            print('fastboot: %s %s' % (kind, rest))
            if kind != 'OKAY':
                sys.exit(1)
        else:
            boot(t, a[1])
    finally:
        t.close()


if __name__ == '__main__':
    main()
