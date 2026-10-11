#!/usr/bin/env python3
# test_acpi.py - apps/Acpi.asmo tried on this PC, before it is tried in the system.
#
#   python test/acpi/test_acpi.py            the tests
#   python test/acpi/test_acpi.py WORDS      what `acpi WORDS` would say (battery, run PATH, names PART)
#
# PyTon is Python's syntax, so the reader of ACPI runs under Python itself when it is handed a
# hw() that reads tables from files instead of the machine. The tables: the DSDT of QEMU's
# machine (test/acpi/qemu_dsdt.bin, taken out of the serial log `acpi dump` leaves) and a table
# made here, battery.aml - a battery, a mains adapter, a lid and an embedded controller, written
# byte by byte - which QEMU is also given (-acpitable) for the test inside the system.

import os
import struct
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.normpath(os.path.join(HERE, '..', '..'))


# ---- a small writer of AML ----------------------------------------------------------------------
def pkg(body):
    n = len(body)
    for extra in (0, 1, 2, 3):
        total = n + 1 + extra
        if extra == 0 and total < 64:
            return bytes([total]) + body
        if extra and total < (1 << (4 + 8 * extra)):
            head = [(extra << 6) | (total & 15)] + [(total >> (4 + 8 * i)) & 255 for i in range(extra)]
            return bytes(head) + body
    raise ValueError('too long')


def seg(s):
    return (s + '____')[:4].encode()


def num(n):
    if n == 0:
        return b'\x00'
    if n == 1:
        return b'\x01'
    if n < 256:
        return bytes([0x0A, n])
    if n < 65536:
        return b'\x0B' + struct.pack('<H', n)
    return b'\x0C' + struct.pack('<I', n)


def text(s):
    return b'\x0D' + s.encode() + b'\0'


def eisa(s):                                    # "PNP0C0A" -> the packed number
    v = ((ord(s[0]) - 64) << 26) | ((ord(s[1]) - 64) << 21) | ((ord(s[2]) - 64) << 16) | int(s[3:], 16)
    return b'\x0C' + struct.pack('>I', v)


def name(n, value):
    return b'\x08' + seg(n) + value


def method(n, args, body):
    return b'\x14' + pkg(seg(n) + bytes([args]) + body)


def device(n, body):
    return b'\x5B\x82' + pkg(seg(n) + body)


def scope(path, body):
    return b'\x10' + pkg(path + body)


def package(items):
    return b'\x12' + pkg(bytes([len(items)]) + b''.join(items))


def ret(v):
    return b'\xA4' + v


def store(v, target):
    return b'\x70' + v + target


def index(src, i):
    return b'\x88' + src + num(i) + b'\x00'


def if_(cond, body, other=None):
    out = b'\xA0' + pkg(cond + body)
    if other is not None:
        out += b'\xA1' + pkg(other)
    return out


LOCAL = [bytes([0x60 + i]) for i in range(8)]
ARG = [bytes([0x68 + i]) for i in range(7)]


def battery_table():
    ec = device('EC0', b''.join([
        name('_HID', eisa('PNP0C09')),
        b'\x5B\x80' + seg('ERAM') + b'\x03' + num(0) + num(0xFF),                     # OperationRegion (EmbeddedControl)
        b'\x5B\x81' + pkg(seg('ERAM') + b'\x01' + b'\x00' + bytes([0x40, 0x08])      # Field: a gap of 0x80 bits, then
                          + seg('BRC0') + b'\x08' + seg('BRC1') + b'\x08' + seg('BSTA') + b'\x08'),
        name('ECOK', num(0)),
        method('_REG', 2, if_(b'\x93' + ARG[0] + num(3), store(ARG[1], seg('ECOK')))),
    ]))
    bat0 = device('BAT0', b''.join([
        name('_HID', eisa('PNP0C0A')),
        name('BFCC', num(42000)),
        method('_STA', 0, ret(num(0x1F))),
        name('PBIF', package([num(0), num(45000), num(42000), num(1), num(11400), num(4200), num(2100),
                              num(264), num(3856), text('L16M3P24'), text('1234'), text('LION'), text('LENOVO')])),
        method('_BIF', 0, store(seg('BFCC'), index(seg('PBIF'), 2)) + ret(seg('PBIF'))),
        method('_BST', 0, b''.join([
            store(package([num(0), num(0), num(0), num(0)]), LOCAL[0]),
            b'\x77' + seg('BFCC') + num(73) + LOCAL[1],                              # Multiply (BFCC, 73, Local1)
            b'\x78' + LOCAL[1] + num(100) + LOCAL[2] + LOCAL[3],                     # Divide (Local1, 100, Local2, Local3)
            store(LOCAL[3], index(LOCAL[0], 2)),
            if_(b'\x5C\x2F\x03' + seg('_SB') + seg('EC0') + seg('ECOK'),
                store(num(2), index(LOCAL[0], 0)), store(num(1), index(LOCAL[0], 0))),
            store(num(1500), index(LOCAL[0], 1)),
            store(num(11800), index(LOCAL[0], 3)),
            ret(LOCAL[0]),
        ])),
    ]))
    bat1 = device('BAT1', b''.join([                                                  # one that asks the controller
        name('_HID', eisa('PNP0C0A')),
        method('_STA', 0, ret(num(0x1F))),
        method('_BIF', 0, ret(package([num(0), num(1000), num(1000), num(1), num(11000)] + [num(0)] * 8))),
        method('_BST', 0, ret(package([num(0), num(0),
                                       b'\x5C\x2F\x03' + seg('_SB') + seg('EC0') + seg('BRC0'), num(0)]))),
    ]))
    bat1 = bat1.replace(b'\x12', b'\x12', 1)
    ac = device('AC', name('_HID', text('ACPI0003')) + method('_PSR', 0, ret(num(1))))
    lid = device('LID0', name('_HID', eisa('PNP0C0D')) + method('_LID', 0, ret(b'\x01')))
    # a touchpad on I2C, the way a laptop's tables describe one
    source = b'\\_SB.I2C1\0'
    serial = bytes([2, 0, 1, 2, 0, 0, 1, 6, 0]) + struct.pack('<IH', 400000, 0x15) + source
    gpio_src = b'\\_SB.GPO1\0'
    gpio = bytes([1, 0, 0, 0, 0x18, 0, 0, 0, 0, 0, 0]) + struct.pack('<H', 23) + bytes([0]) + struct.pack('<H', 25) + struct.pack('<HH', 0, 0) + struct.pack('<H', 0x1B) + gpio_src
    crs = bytes([0x8E]) + struct.pack('<H', len(serial)) + serial + bytes([0x8C]) + struct.pack('<H', len(gpio)) + gpio + bytes([0x79, 0])
    uuid = bytes([0xF7, 0xF6, 0xDF, 0x3C, 0x67, 0x42, 0x55, 0x45, 0xAD, 0x05, 0xB3, 0x0A, 0x3D, 0x89, 0x38, 0xDE])
    buffer = lambda data: b'\x11' + pkg(num(len(data)) + data)
    tpd = device('TPD0', b''.join([
        name('_HID', text('ELAN0611')),
        name('_CID', eisa('PNP0C50')),
        method('_STA', 0, ret(num(0x0F))),
        name('_CRS', buffer(crs)),
        method('_DSM', 4, if_(b'\x93' + ARG[0] + buffer(uuid), if_(b'\x93' + ARG[2] + num(1), ret(num(0x20)))) + ret(buffer(b'\0'))),
    ]))
    i2c = device('I2C1', name('_ADR', num(0x00150001)) + tpd)
    body = scope(b'\\' + seg('_SB'), ec + bat0 + bat1 + ac + lid + i2c)
    head = bytearray(b'SSDT' + struct.pack('<I', 36 + len(body)) + bytes([2, 0]) + b'NINUX ' + b'BATTERY ' + struct.pack('<I', 1) + b'NNX ' + struct.pack('<I', 1))
    table = head + body
    table[9] = (-sum(table)) & 255
    return bytes(table)


def tables_from_log(log):
    out, cur = [], None
    for line in open(log, encoding='latin-1'):
        if line.startswith('[acpi-table]'):
            cur = bytearray(); out.append(cur)
        elif line.startswith('[acpi-hex]') and cur is not None:
            cur += bytes.fromhex(line.split()[1])
    return [bytes(t) for t in out]


def say(words, tables, ec=None, pci=None, mem=None):
    """what `acpi WORDS` prints, as a list of lines"""
    lines = []
    ec = ec or {}

    def hw(what, a, b, c):
        if what == 0:
            return len(tables)
        if what == 1:
            return len(tables[a])
        if what == 2:
            return tables[a][b]
        if what == 12:
            return ord(words[a]) if a < len(words) else 0
        if what == 9:
            return ec.get(a, -1) if ec is not None else -1
        if what == 10:
            ec[a] = b
            return 0
        if what == 22:
            lines.append('brief %d %d' % (a, b))
            return 0
        if what == 7 and pci is not None:
            return pci.get(a, 0xFFFFFFFF if (a & 0xFF) == 0 else 0)
        if what == 5 and mem is not None:
            return mem.get(a, 0)
        if what in (3, 5, 7):
            return 0
        return 0
    g = {'hw': hw, 'log': lambda s: None, 'print': lambda *a: lines.append(' '.join(str(x) for x in a))}
    exec(compile(open(os.path.join(ROOT, 'apps', 'Acpi.asmo'), encoding='utf-8').read(), 'Acpi.asmo', 'exec'), g)
    g['main']()
    return lines


def main():
    dsdt = os.path.join(HERE, 'qemu_dsdt.bin')
    log = os.path.join(ROOT, 'test', 'qemu', 'out_all', 'q_v3_acpirun', 'serial.log')
    if not os.path.exists(dsdt) and os.path.exists(log):
        got = tables_from_log(log)
        if got:
            open(dsdt, 'wb').write(got[0])
    bat = battery_table()
    open(os.path.join(HERE, 'battery.aml'), 'wb').write(bat)
    tables = [open(dsdt, 'rb').read(), bat]
    if len(sys.argv) > 1:
        print('\n'.join(say(' '.join(sys.argv[1:]), tables)))
        return 0
    bad = 0

    def check(words, want, ec=None, pci=None, mem=None):
        nonlocal bad
        got = say(words, tables, ec, pci, mem)
        ok = all(any(w in line for line in got) for w in want)
        print('%-34s %s' % (words, 'ok' if ok else 'WRONG'))
        if not ok:
            bad += 1
            print('    wanted: %s\n    said:   %s' % (want, got))
    check('battery', ['BAT0 (L16M3P24): 73%, charging', '30660 of 42000 mWh', '11.8 V now', 'BAT1', 'does not answer',
                      'On the mains.', 'The lid is open.'])
    check('battery', ['BAT1: 25%', '250 of 1000'], ec={0x10: 250})            # the controller answers: its byte 0x10 is what is left
    check('run \\_SB.BAT0._STA', ['= 31 (0x1F)'])
    check('run \\_SB.BAT0._BST', ['Package(4) [1 (0x1), 1500', '30660', '11800'])
    check('run \\_SB.EC0.ECOK', ['= 0 (0x0)'])
    check('names BAT0', ['method  \\_SB_.BAT0._BST', 'name    \\_SB_.BAT0.PBIF'])
    check('names PCI0.S08_.KBD_', ['\\_SB_.PCI0.S08_.KBD_'])
    check('run \\_SB.PCI0.S08.KBD._STA', ['='])
    check('run \\_SB.HPET._STA', ['='])
    check('run \\_SB.LNKA._STA', ['='])
    check('run \\_SB.LNKA._CRS', ['Buffer('])
    check('i2c', ['TPD0 (ELAN0611): there', 'at address 0x15 of the I2C controller \\_SB.I2C1, 400 kHz', 'at register 0x20', 'pin 27 of \\_SB.GPO1', 'PCI device 21.1'])
    check('touch', ['it cannot be talked to'])
    check('wifi', ['Intel Wireless-AC 8265 (8086:24FD) at PCI 3.0.0', 'iwlwifi-8265'],
          pci={0: 0x12348086, 8: 0x06000000, 12: 0, (3 << 16): 0x24FD8086, (3 << 16) | 8: 0x02800078, (3 << 16) | 12: 0})
    check('wifi', ['No Wi-Fi card answers'], pci={})
    check('usbc', ['a host controller, USB 3 (xHCI) (PCI 0.20.0, 8086:A12F)', 'Realtek RTL8111 / 8168', 'No controller here can be a device'],
          pci={0: 0x12348086, 8: 0x06000000, 12: 0, (20 << 11): 0xA12F8086, (20 << 11) | 8: 0x0C033031, (20 << 11) | 12: 0,
               (2 << 16): 0x816810EC, (2 << 16) | 8: 0x02000015, (2 << 16) | 12: 0})
    check('usbc', ['can be a DEVICE', 'can be the answering side'],
          pci={0: 0x12348086, 8: 0x06000000, 12: 0x00800000, (1 << 8): 0xA1308086, (1 << 8) | 8: 0x0C03FE31, (1 << 8) | 12: 0})
    check('usbc', ['it has the debug capability', 'can stand in for one'],
          pci={0: 0x12348086, 8: 0x06000000, 12: 0, (20 << 11): 0xA12F8086, (20 << 11) | 8: 0x0C033031, (20 << 11) | 12: 0, (20 << 11) | 0x10: 0xF0000004, (20 << 11) | 0x14: 0},
          mem={0xF0000010: 0x02000000, 0xF0000800: 0x00000401, 0xF0000810: 0x0000000A})
    check('battery brief', ['brief 73 130'])                                 # 73 %, charging (2), on the mains (128)
    print('%d wrong' % bad)
    return 1 if bad else 0


if __name__ == '__main__':
    sys.exit(main())
