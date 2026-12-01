import os, pty, sys, time, select, struct
m, sl = pty.openpty()
name = os.ttyname(sl)
os.makedirs('/tmp/phr/sys/class/tty/ttyHS0', exist_ok=True)
open('/tmp/phr/sys/class/tty/ttyHS0/dev', 'w').write('251:0\n')
os.makedirs('/tmp/phr/sys/class/rfkill/rfkill0', exist_ok=True)
open('/tmp/phr/sys/class/rfkill/rfkill0/type', 'w').write('bluetooth\n')
open('/tmp/phr/sys/class/rfkill/rfkill0/state', 'w').write('0\n')
try:
    os.unlink('/tmp/phr/dev/ttyHS0')
except FileNotFoundError:
    pass
os.symlink(name, '/tmp/phr/dev/ttyHS0')
log = open('/tmp/claude-0/wada/bt.log', 'w')
def cc(op, params): os.write(m, bytes([4, 0x0E, 3 + len(params), 1, op & 255, op >> 8]) + params)
buf = b''
end = time.time() + float(sys.argv[1])
while time.time() < end:
    r, _, _ = select.select([m], [], [], 0.2)
    if not r:
        continue
    buf += os.read(m, 4096)
    while len(buf) >= 4 and buf[0] == 1 and len(buf) >= 4 + buf[3]:
        op = buf[1] | buf[2] << 8
        prm = buf[4:4 + buf[3]]
        buf = buf[4 + buf[3]:]
        log.write('cmd %04x %s\n' % (op, prm.hex())); log.flush()
        if op == 0x0C03:
            cc(op, b'\x00')
        elif op == 0x1001:
            cc(op, bytes([0, 4, 0, 0, 4, 13, 0, 0, 0]))
        elif op == 0x1009:
            cc(op, b'\x00' + bytes([0x56, 0x34, 0x12, 0xEF, 0xCD, 0xAB]))
        elif op == 0x0C45:
            cc(op, b'\x00')
        elif op == 0x0401:
            os.write(m, bytes([4, 0x0F, 4, 0, 1, 0x01, 0x04]))
            time.sleep(0.5)
            eir = bytes([11, 9]) + b'Galaxy A35' + bytes(240 - 12)
            os.write(m, bytes([4, 0x2F, 255, 1]) + bytes([1, 2, 3, 4, 5, 6]) + bytes([1, 0, 0x0C, 0x02, 0x5A, 0, 0, 0xC4]) + eir)
            os.write(m, bytes([4, 0x22, 15, 1]) + bytes([9, 8, 7, 6, 5, 4]) + bytes([1, 0, 0x04, 0x04, 0x24, 0, 0, 0xB0]))
            os.write(m, bytes([4, 0x01, 1, 0]))
        elif op == 0x0419:
            os.write(m, bytes([4, 0x0F, 4, 0, 1, 0x19, 0x04]))
            nm = b'Headphones'
            os.write(m, bytes([4, 0x07, 255, 0]) + prm[:6] + nm + bytes(248 - len(nm)))
