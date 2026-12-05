# test/radio/fm_test.py - pyton/fmradio.ptn tried under Python (v3.3.92, T115): a station made of a known tone
# (1 kHz, a swing of 50 kHz, a little noise) written as rtl_sdr writes it (unsigned bytes I, Q at 2 400 000 a second),
# undone by fm_work, and the sound's pitch and strength measured.
#   python test/radio/fm_test.py
import math, os, random
HERE = os.path.dirname(os.path.abspath(__file__))
g = {}
exec(compile(open(os.path.join(HERE, "..", "..", "pyton", "fmradio.ptn"), encoding="utf-8").read(), "fmradio.ptn", "exec"), g)
RATE = 2400000
SECONDS = 0.25
TONE = 1000.0
DEV = 50000.0
random.seed(1)
n = int(RATE * SECONDS)
data = bytearray(n * 2)
ph = 0.0
for i in range(n):
    ph += 2 * math.pi * (12000 + DEV * math.sin(2 * math.pi * TONE * i / RATE)) / RATE   # 12 kHz off the middle
    data[2 * i] = max(0, min(255, int(127.5 + 90 * math.cos(ph) + random.gauss(0, 3))))
    data[2 * i + 1] = max(0, min(255, int(127.5 + 90 * math.sin(ph) + random.gauss(0, 3))))
g["peek"] = lambda a: data[a]
st = g["fm_start"](RATE)
out = []
at = 0
while at < len(data):                     # in pieces, as the program does
    at = g["fm_work"](st, 0, at, min(len(data), at + 100000), out)
print("samples:", len(out), "(want", int(48000 * SECONDS), ")")
s = out[2400:]                             # past the first 50 ms
mean = sum(s) / len(s)
ups = sum(1 for i in range(1, len(s)) if s[i - 1] < mean <= s[i])
print("pitch: %.0f Hz (want 1000)" % (ups * 48000.0 / len(s)))
amp = (sum((v - mean) ** 2 for v in s) / len(s)) ** 0.5 * math.sqrt(2)
print("strength: %.0f of 32767, the middle at %.0f (12 kHz off)" % (amp, mean))
ok = abs(ups * 48000.0 / len(s) - 1000) < 30 and amp > 5000 and len(out) == int(48000 * SECONDS)
print("FM test:", "RIGHT" if ok else "WRONG")
