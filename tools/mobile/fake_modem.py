import os, pty, sys, time, select
m, sl = pty.openpty()
name = os.ttyname(sl)
os.makedirs('/tmp/phr/sys/class/tty/smd0', exist_ok=True)
open('/tmp/phr/sys/class/tty/smd0/dev', 'w').write('250:0\n')
try:
    os.unlink('/tmp/phr/dev/smd0')
except FileNotFoundError:
    pass
os.symlink(name, '/tmp/phr/dev/smd0')
log = open('/tmp/claude-0/wada/modem.log', 'w')
buf = b''
sent_inbox = False
cmgs = None
t_end = time.time() + float(sys.argv[1])
while time.time() < t_end:
    r, _, _ = select.select([m], [], [], 0.2)
    if not r:
        continue
    buf += os.read(m, 4096)
    while True:
        if cmgs is not None:
            if b'\x1a' in buf:
                text, buf = buf.split(b'\x1a', 1)
                log.write('SMS to %s: %r\n' % (cmgs, text)); log.flush()
                os.write(m, b'\r\n+CMGS: 12\r\n\r\nOK\r\n')
                cmgs = None
                continue
            break
        if b'\r' not in buf:
            break
        line, buf = buf.split(b'\r', 1)
        line = line.strip().decode('latin1')
        log.write('<< %s\n' % line); log.flush()
        if not line:
            continue
        if line.startswith('AT+CMGS='):
            cmgs = line[8:]
            os.write(m, b'\r\n> ')
            continue
        rep = {'AT+CPIN?': '+CPIN: READY', 'AT+CSQ': '+CSQ: 18,99', 'AT+CREG?': '+CREG: 0,1',
               'AT+COPS?': '+COPS: 0,0,"A1 BG"', 'AT+CFUN?': '+CFUN: 1'}.get(line)
        out = b'\r\n'
        if rep:
            out += rep.encode() + b'\r\n\r\n'
        if line.startswith('AT+CMGL') and not sent_inbox:
            sent_inbox = True
            out += b'+CMGL: 3,"REC UNREAD","+359888123456",,"26/12/01,22:10:00+08"\r\nHello from the fake network\r\n\r\n'
        out += b'OK\r\n'
        os.write(m, out)
