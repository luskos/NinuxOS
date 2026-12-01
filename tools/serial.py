# serial.py - a serial number for one machine, as a maker of a program would give it (v3.2.67, T130 / T138).
#
# A serial is the maker's Ed25519 signature of "PRODUCT:MACHINE" - MACHINE being the machine's identity, the 64 hex
# letters its Auth form shows ("this machine: ..."). The program carries only the maker's PUBLIC key and checks the
# signature itself (auth_verify), so a serial works on that one machine only and cannot be made without the maker's key.
#
#   python tools/serial.py MACHINE                 a serial of the demo program Unlock (the demo maker's key below)
#   python tools/serial.py MACHINE PRODUCT SEEDHEX a serial of your own product, signed with your own 32-byte seed
#   python tools/serial.py --public SEEDHEX        the public key to put into the program
#
# The demo maker's key is NOT a secret (it is written here): it only shows how a real maker's serials work.
import hashlib, os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from build_disk import sign, public_key

DEMO_SEED = hashlib.sha256(b'NinuxOS demo maker key - not secret').digest()

if __name__ == '__main__':
    a = sys.argv[1:]
    if a[:1] == ['--public']:
        print(public_key(bytes.fromhex(a[1]) if len(a) > 1 else DEMO_SEED).hex())
        sys.exit(0)
    if not a:
        sys.exit(__doc__ if __doc__ else 'serial.py MACHINE [PRODUCT SEEDHEX]')
    machine = a[0].strip().lower()
    product = a[1] if len(a) > 1 else 'unlock'
    seed = bytes.fromhex(a[2]) if len(a) > 2 else DEMO_SEED
    print(sign(seed, ('%s:%s' % (product, machine)).encode()).hex())
