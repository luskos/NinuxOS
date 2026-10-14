# vdna.py - the constructor of vDNA, in PyTon (NinuxOS v3.2.25; T136, docs/VDNA.md): a strain made by tools/vdna.py
# read, its pieces unpacked or taken from what the machine has, its genes grown and checked.
#
#   parts = vdna_split(text)        [the first line - what the signature is over, the signature as bytes (a text)];
#                                   ["", ""] if the strain has no signature line
#   s = json_read(parts[0])         the strain itself (formats.py): from, to, genes, gone, pieces, where, key
#   names = vdna_needs(s)           the names of the machine's objects the strain takes pieces from
#   data = vdna_grow(s, gene, have) one gene grown - have: {name: that object's bytes as a text} for the names above;
#                                   "" if a piece is missing or the whole does not give the gene's SHA-256
#
# The signature is not checked here: PyTon's numbers are 63 bits, ed25519 wants 256 - the kernel checks it with the
# Sentinel's own code and key (the build's). Bytes are texts, a byte a letter. Plain PyTon and plain Python:
# pyton/test.py runs examples/vdna_example.py by both.

from formats import json_read
from packed import zlib_unpack, bytes_text
from parcels import sha256_hex


def vdna_split(text):
    k = text.find("\n")
    if k < 0 or text[k + 1:k + 5] != "sig ":
        return ["", ""]
    sig = text[k + 5:].strip()
    return [text[0:k], bytes_text(_vd_b64(sig))]


def _vd_b64(t):
    # base64 -> a list of numbers 0 .. 255
    al = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
    val = {}
    i = 0
    while i < 64:
        val[al[i]] = i
        i = i + 1
    out = []
    acc = 0
    bits = 0
    for ch in t:
        if ch in val:
            acc = ((acc << 6) | val[ch]) & 0xFFFFFF
            bits = bits + 6
            if bits >= 8:
                bits = bits - 8
                out.append((acc >> bits) & 255)
    return out


def vdna_needs(s):
    names = []
    for k in s["where"]:
        nm = s["where"][k][0]
        if nm not in names:
            names.append(nm)
    return names


def vdna_grow(s, gene, have):
    parts = []
    for k in gene["p"]:
        if k in s["pieces"]:
            parts.append(bytes_text(zlib_unpack(_vd_b64(s["pieces"][k]))))
        elif k in s["where"]:
            w = s["where"][k]
            if w[0] not in have:
                return ""
            parts.append(have[w[0]][w[1]:w[1] + w[2]])
        else:
            return ""
    data = "".join(parts)
    if len(data) != gene["len"] or sha256_hex(data) != gene["h"]:
        return ""
    return data
