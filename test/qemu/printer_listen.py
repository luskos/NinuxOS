# printer_listen.py - a printer on port 9100 for the QC of Printer (test/qemu/qc_printer.txt): what comes is kept
# in the file given, as it came. Runs on the host; QEMU's guest reaches it as 10.0.2.2.
import socket, sys, time
out, wait = sys.argv[1], float(sys.argv[2]) if len(sys.argv) > 2 else 600
s = socket.socket()
s.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
s.bind(('127.0.0.1', 9100))
s.listen(1)
s.settimeout(wait)
got = b''
try:
    c, _ = s.accept()
    c.settimeout(10)
    try:
        while True:
            d = c.recv(65536)
            if not d:
                break
            got += d
    except socket.timeout:
        pass
    c.close()
except socket.timeout:
    pass
open(out, 'wb').write(got)
print('printer_listen: %d bytes' % len(got))
