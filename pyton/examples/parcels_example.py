# parcels_example.py - pyton/parcels.ptn: the protocols of NET as code. Runs the same under real Python (pyton/test.py).
from parcels import sha256_hex, parcel_new, parcel_get, parcel_data, parcel_text, parcel_from, parcel_ok, parcel_pieces, parcel_join
from parcels import msg_text, msg_seen, cmt_text, pic_image, snd_clip, link_to, video_frame, video_short, video_ad, who_hello

print("-- the sum (SHA-256), against the known answers")
print(sha256_hex(""))
print(sha256_hex("abc"))
print(sha256_hex("abcdbcdecdefdefgefghfghighijhijkijkljklmklmnlmnomnopnopq"))
long = ""
i = 0
while i < 200:
    long = long + "NinuxOS "
    i = i + 1
print(sha256_hex(long))

print("-- a message, written and read again")
m = msg_text("luskos@7f3a91c2", "mira@0b55e410", "Are you there?\nTwo lines.", 845210000)
t = parcel_text(m)
print(t)
back = parcel_from(t)
print("read:", parcel_get(back, "proto"), parcel_get(back, "kind"), parcel_get(back, "from"), "->", parcel_get(back, "to"), parcel_get(back, "re") == "")
print("the same data:", parcel_data(back) == "Are you there?\nTwo lines.", " whole:", parcel_ok(back))

print("-- changed on the way")
bad = parcel_from(t[0:len(t) - 6] + "lies. ")
print("data changed:", parcel_ok(bad))
bad = parcel_from(t.replace("mira@0b55e410", "eve@66666666"))
print("receiver changed:", parcel_ok(bad))
for wrong in ["hello", "type:parcel\nproto:nx.msg/1\n\nno id", "type:letter\nproto:x\nid:1\n\n", "a line with no colon\n\n"]:
    try:
        parcel_from(wrong)
        print("taken?!")
    except ValueError as err:
        print("refused:", err)

print("-- an answer, read, a comment")
a = msg_text("mira@0b55e410", "luskos@7f3a91c2", "Here.", 845210060, parcel_get(m, "id"))
s = msg_seen("luskos@7f3a91c2", "mira@0b55e410", parcel_get(a, "id"), 845210070)
c = cmt_text("ivan@11112222", "luskos@7f3a91c2", parcel_get(m, "id"), "Good question.", 845210100)
print(parcel_get(a, "re") == parcel_get(m, "id"), parcel_get(s, "kind"), parcel_data(s) == "", parcel_get(c, "proto"), parcel_get(c, "re") == parcel_get(m, "id"))
try:
    cmt_text("ivan@11112222", "luskos@7f3a91c2", "", "About nothing.", 1)
except ValueError as err:
    print("refused:", err)

print("-- the other kinds")
kinds = [pic_image("a@1", "b@2", 2, 2, "ff0000 00ff00 0000ff ffffff", 10),
         snd_clip("a@1", "b@2", 8000, "0 12 40 12 0 -12 -40 -12", 11),
         link_to("a@1", "b@2", "sunset", "0b55e410", 12),
         video_frame("a@1", "b@2", 7, "frame seven", 13),
         video_short("a@1", "b@2", 12, "twelve seconds", 14),
         video_ad("shop@3", "b@2", 6, "six seconds", 15, "bread"),
         who_hello("a@1", "b@2", "the public key", 16)]
for p in kinds:
    q = parcel_from(parcel_text(p))
    extra = ""
    for pair in q["meta"]:
        if pair[0] not in ["type", "proto", "kind", "from", "to", "time", "id", "re"]:
            extra = extra + " " + pair[0] + "=" + pair[1]
    print(parcel_get(q, "proto"), parcel_get(q, "kind"), parcel_ok(q), len(parcel_get(q, "id")), extra)

print("-- too big to go at once: pieces, in any order")
big = ""
i = 0
while i < 300:
    big = big + "line " + str(i) + " of a long letter\n"
    i = i + 1
whole = msg_text("luskos@7f3a91c2", "mira@0b55e410", big, 845210200)
pieces = parcel_pieces(whole, 2000)
print("pieces:", len(pieces), parcel_get(pieces[0], "proto"), parcel_get(pieces[0], "kind"), parcel_get(pieces[0], "part"), parcel_get(pieces[len(pieces) - 1], "part"), parcel_get(pieces[0], "re") == parcel_get(whole, "id"))
travelled = []
for q in pieces:
    travelled.append(parcel_from(parcel_text(q)))
mixed = []
i = len(travelled) - 1
while i >= 0:
    mixed.append(travelled[i])
    i = i - 1
joined = parcel_join(mixed)
print("joined:", parcel_ok(joined), parcel_data(joined) == big, parcel_get(joined, "id") == parcel_get(whole, "id"))
print("one that fits is not cut:", len(parcel_pieces(m, 2000)), parcel_join([m]) == m)
short = []
i = 0
while i < len(travelled) - 1:
    short.append(travelled[i])
    i = i + 1
for case in [short[1:], short]:
    try:
        parcel_join(case)
        print("joined?!")
    except ValueError as err:
        print("refused:", err)
spoiled = []
for q in travelled:
    spoiled.append(q)
spoiled[2] = parcel_from(parcel_text(spoiled[2]).replace("of a long", "of a LONG"))
try:
    parcel_join(spoiled)
    print("joined?!")
except ValueError as err:
    print("refused:", err)
