# locked_example.py - pyton/locked.ptn: the key from a passphrase, the stream that hides, the sum.
# Runs the same under real Python (pyton/test.py); the answers are the known ones of SHA-256 and PBKDF2.
from locked import lk_new, lk_key, lk_check, lk_open, lk_sum, lk_sum_new, lk_sum_add, lk_sum_end, lk_hex

L = lk_new()

print("-- the sum (SHA-256), against the known answers")
print(lk_hex(lk_sum(L, [])))
print(lk_hex(lk_sum(L, [97, 98, 99])))
long = []
i = 0
while i < 1000:
    long.append(i & 255)
    i = i + 1
print(lk_hex(lk_sum(L, long)))
s = lk_sum_new(L)
s = lk_sum_add(L, s, long[0:100])
s = lk_sum_add(L, s, long[100:613])
s = lk_sum_add(L, s, long[613:1000])
print(lk_hex(lk_sum_end(L, s)), "in three parts")

print("-- the key (PBKDF2 with HMAC-SHA-256)")
salt = []
i = 0
while i < 16:
    salt.append(i)
    i = i + 1
key = lk_key(L, "a trial", salt, 1)
print(lk_hex(key))
key = lk_key(L, "a trial", salt, 50)
print(lk_hex(key))
print(lk_hex(lk_check(L, key)))

print("-- hidden and shown again")
plain = []
for ch in "The source of NinuxOS lies on the stick, and only its owner reads it.":
    plain.append(ord(ch))
hidden = lk_open(L, key, 7, 0, plain)
print(lk_hex(hidden))
back = lk_open(L, key, 7, 0, hidden)
print(back == plain, len(back))
part = lk_open(L, key, 7, 32, hidden[32:60])
print(part == plain[32:60], "a part from the middle")
other = lk_open(L, key, 8, 0, hidden)
print(other == plain, "another thing's stream")
