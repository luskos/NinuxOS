# auth_check.py - Auth.asmo's reckoning under real Python, against the published examples (T110).
# RFC 6238 (TOTP, SHA-1, the secret "12345678901234567890"): at 59 s -> 94287082, at 1111111109 -> 07081804,
# at 1234567890 -> 89005924 (eight digits there; ours are the last six). RFC 3174: SHA-1("abc").
import os
import sys

src = open(os.path.join(os.path.dirname(__file__), '..', '..', 'apps', 'Auth.asmo'), encoding='utf-8').read()
names = {}
exec(compile(src.split('def _seconds')[0], 'Auth.asmo', 'exec'), names)
ok = True


def want(what, got, right):
    global ok
    ok = ok and got == right
    print('%-46s %s%s' % (what, got, '' if got == right else '   WRONG, wanted ' + str(right)))


want('SHA-1("abc")', ''.join('%02x' % b for b in names['_sha1'](list(b'abc'))), 'a9993e364706816aba3e25717850c26c9cd0d89d')
key = list(b'12345678901234567890')
for at, digits in ((59, '287082'), (1111111109, '081804'), (1234567890, '005924'), (2000000000, '279037')):
    want('the digits at %d s' % at, names['_code'](key, at // 30), digits)
want('base32 "GEZDGNBVGY3TQOJQGEZDGNBVGY3TQOJQ"', bytes(names['_base32']('GEZDGNBVGY3TQOJQGEZDGNBVGY3TQOJQ')), b'12345678901234567890')
want('days to 12 October 2026', names['_days'](2026, 10, 12), 20738)
want('days to 29 February 2024', names['_days'](2024, 2, 29), 19782)
sys.exit(0 if ok else 1)
