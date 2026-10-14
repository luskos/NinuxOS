#!/usr/bin/env python3
# vdna.py - vDNA for NinuxOS: objects as genes, a bakery of pieces kept once, updates as signed strains (T136, T139).
#
#   python tools/vdna.py measure IMG                     what repeats in the cabinet of IMG (the bakery's gain)
#   python tools/vdna.py strain OLD.img NEW.img OUT      the strain that takes OLD to NEW: only what changed, signed
#   python tools/vdna.py construct OLD.img STRAIN OUT.img  the strain checked and applied: OUT = OLD + the strain
#   python tools/vdna.py prove OLD.img NEW.img           strain + construct, and every object compared with NEW's
#
# The owner's demo (github.com/luskos/vDNA): a chain is a JSON "gene" in a string; a constructor reads it and grows
# the thing. Here (docs/VDNA.md):
#   a gene      {"t": "asmo", "n": name, "h": its SHA-256, "len": bytes, "p": [the ids of its pieces, in order]}
#               (the kernel's region is a gene too: "t": "kernel")
#   a piece     a run of bytes cut where its content says (a rolling sum hits a pattern - the same bytes give the same
#               pieces wherever they lie); its id: the first 16 letters of its SHA-256 in hex
#   the bakery  every piece once: id -> base64 of the piece packed (deflate). The machine's own bakery is the pieces
#               of the objects it has: a strain carries only the pieces it does not have yet
#   a strain    one JSON text: {"v", "kind": "strain", "from", "to", "genes": [...], "gone": [names], "pieces": {...},
#               "key": the build's public key, "sig": the build's signature over all the rest}
# construct: the signature checked with the key the Sentinel already knows (the same build key); every gene put
# together from pieces, its SHA-256 checked, written in the place of the object of that name; nothing else touched.

import base64
import hashlib
import json
import os
import sys
import zlib

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import build_disk as bd                                                # noqa: E402

KERNEL_SECTORS = (1, 480)                                               # sectors 1 .. 480: the kernel (build_disk.py)


# ---------------------------------------------------------------- pieces, genes, the bakery

def pieces(d, bits=8, lo=64, hi=2048):
    """d cut by its content: about 2^bits bytes a piece, never under lo nor over hi"""
    out, start, h = [], 0, 0
    mask = (1 << bits) - 1
    for i, c in enumerate(d):
        h = ((h << 1) + c) & 0xFFFFFFFF
        if (i - start >= lo and (h & mask) == mask) or i - start >= hi:
            out.append(d[start:i + 1])
            start, h = i + 1, 0
    if start < len(d):
        out.append(d[start:])
    return out


def piece_id(p):
    return hashlib.sha256(p).hexdigest()[:16]


def deconstruct(kind, name, data, bakery):
    """bytes -> a gene; its pieces go into the bakery (id -> bytes)"""
    ids = []
    for p in pieces(data):
        k = piece_id(p)
        bakery.setdefault(k, p)
        ids.append(k)
    return {'t': kind, 'n': name, 'h': hashlib.sha256(data).hexdigest(), 'len': len(data), 'p': ids}


def grow(gene, bakery):
    """a gene -> its bytes, from the bakery; None if a piece is missing or the whole does not check"""
    parts = []
    for k in gene['p']:
        if k not in bakery:
            return None
        parts.append(bakery[k])
    data = b''.join(parts)
    if len(data) != gene['len'] or hashlib.sha256(data).hexdigest() != gene['h']:
        return None
    return data


# ---------------------------------------------------------------- an image as genes

def objects_of(img):
    """{name: the object's bytes} for every object of the cabinet and its drawers"""
    out = {}
    for t in bd.all_tables(img):
        for e, n, lba, sec, ident in t.entries(img):
            o = bytes(img[lba * bd.SECTOR: lba * bd.SECTOR + sec * bd.SECTOR])
            if o[:4] == b'OMSA' and bd.q(o, 8) <= len(o):
                out[n] = o[:bd.q(o, 8)]
    return out


def kernel_of(img):
    a, b = KERNEL_SECTORS
    return bytes(img[a * bd.SECTOR:(b + 1) * bd.SECTOR])


def genes_of(img):
    """the image as genes and its bakery"""
    bakery = {}
    genes = {name: deconstruct('asmo', name, o, bakery) for name, o in objects_of(img).items()}
    genes['/kernel'] = deconstruct('kernel', '/kernel', kernel_of(img), bakery)
    return genes, bakery


def version_of(img):
    k = kernel_of(img)
    i = k.find(b'NinuxOS v')
    return k[i + 8:i + 16].split(b' ')[0].decode('latin-1', 'replace') if i >= 0 else '?'


# ---------------------------------------------------------------- strains

def where_of(img):
    """every piece of the image's objects -> where it lies: [the object's name, from which byte, how many]"""
    where = {}
    for name, o in sorted(objects_of(img).items()):
        at = 0
        for p in pieces(o):
            where.setdefault(piece_id(p), [name, at, len(p)])
            at += len(p)
    return where                        # (not the kernel's sectors: a program of the system cannot read them - the
                                        #  pieces only the old kernel has travel in the strain)


def make_strain(old_img, new_img, seed):
    """-> the strain as text: one line of JSON, then a line `sig <base64>` - the build's signature over the first line
    exactly as it is (so a constructor checks those bytes, it never has to write the JSON again the same way).
    A piece the old system has is given by where it lies there ("where"); only the others travel ("pieces")"""
    old_genes, _ = genes_of(old_img)
    old_where = where_of(old_img)
    new_genes, new_bakery = genes_of(new_img)
    changed = [g for n, g in sorted(new_genes.items()) if n not in old_genes or old_genes[n]['h'] != g['h']]
    gone = sorted(n for n in old_genes if n not in new_genes)
    need, where = {}, {}
    for g in changed:
        for k in g['p']:
            if k in old_where:
                where[k] = old_where[k]
            elif k not in need:
                need[k] = base64.b64encode(zlib.compress(new_bakery[k], 9)).decode('ascii')
    strain = {'v': 1, 'kind': 'strain', 'from': version_of(old_img), 'to': version_of(new_img),
              'genes': changed, 'gone': gone, 'pieces': need, 'where': where, 'key': bd.public_key(seed).hex()}
    body = json.dumps(strain, sort_keys=True, separators=(',', ':'))
    return body + '\nsig ' + base64.b64encode(bd.sign(seed, body.encode('ascii'))).decode('ascii') + '\n'


def construct(old_img, text, trusted_key):
    """the strain (its text) checked and applied to a copy of old_img -> (the new image, what was done)"""
    body, _, rest = text.partition('\n')
    if not rest.startswith('sig '):
        raise ValueError('the strain has no signature line')
    strain = json.loads(body)
    if strain.get('kind') != 'strain' or strain.get('v') != 1:
        raise ValueError('not a strain of vDNA 1')
    if strain['key'] != trusted_key.hex():
        raise ValueError('the strain is signed by a key this system does not know')
    if not bd.verify(bytes.fromhex(strain['key']), body.encode('ascii'), base64.b64decode(rest[4:].strip())):
        raise ValueError('the strain\'s signature does not check - it was changed after it was signed')
    img = bytearray(old_img)
    have = objects_of(img)
    have['/kernel'] = kernel_of(img)
    bakery = {}
    for k, v in strain['where'].items():
        name, at, n = v
        if name in have:
            bakery[k] = have[name][at:at + n]
    for k, v in strain['pieces'].items():
        bakery[k] = zlib.decompress(base64.b64decode(v))
    done = []
    for g in strain['genes']:
        data = grow(g, bakery)
        if data is None:
            raise ValueError('the gene %s cannot be grown: a piece is missing or it does not check' % g['n'])
        if g['t'] == 'kernel':
            a, b = KERNEL_SECTORS
            img[a * bd.SECTOR:a * bd.SECTOR + len(data)] = data
            done.append('the kernel')
        else:
            said, line = bd.add_object(img, bd.all_tables(img), data, g['n'])
            done.append(said)
    return img, done


# ---------------------------------------------------------------- the words

def measure(img):
    genes, bakery = genes_of(img)
    total = sum(g['len'] for g in genes.values())
    kept = sum(len(p) for p in bakery.values())
    packed = sum(len(zlib.compress(p, 9)) for p in bakery.values())
    print('vdna: %d genes, %d bytes; the bakery %d pieces, %d bytes (%.1f %% less), packed %d bytes (%.1f %%)' % (
        len(genes), total, len(bakery), kept, 100 - 100.0 * kept / total, packed, 100.0 * packed / total))


def main():
    a = sys.argv[1:]
    if not a:
        sys.exit(__doc__ if __doc__ else 'vdna: measure | strain | construct | prove')
    if a[0] == 'measure':
        measure(open(a[1], 'rb').read())
    elif a[0] == 'strain':
        text = make_strain(open(a[1], 'rb').read(), open(a[2], 'rb').read(), bd.build_key())
        open(a[3], 'w', encoding='ascii', newline='\n').write(text)
        s = json.loads(text.partition('\n')[0])
        print('vdna: the strain %s -> %s: %d genes (%s), %d gone, %d new pieces, %d found on the machine, %d letters'
              % (s['from'], s['to'], len(s['genes']), ', '.join(g['n'] for g in s['genes']), len(s['gone']),
                 len(s['pieces']), len(s['where']), len(text)))
    elif a[0] == 'construct':
        text = open(a[2], encoding='ascii').read()
        img, done = construct(open(a[1], 'rb').read(), text, bd.public_key(bd.build_key()))
        open(a[3], 'wb').write(img)
        print('vdna: constructed - ' + '; '.join(done))
    elif a[0] == 'prove':
        old, new = open(a[1], 'rb').read(), open(a[2], 'rb').read()
        seed = bd.build_key()
        text = make_strain(old, new, seed)
        s = json.loads(text.partition('\n')[0])
        img, done = construct(old, text, bd.public_key(seed))
        want, got = objects_of(new), objects_of(img)
        bad = [n for n in want if got.get(n) != want[n]]
        same_kernel = kernel_of(img) == kernel_of(new)
        print('vdna: strain %s -> %s, %d letters (the new image: %d bytes); %d genes written' % (
            s['from'], s['to'], len(text), len(new), len(s['genes'])))
        print('vdna: after construct every object as in the new image: %s; the kernel: %s' % (
            'yes' if not bad else 'NO - ' + ', '.join(bad[:5]), 'yes' if same_kernel else 'NO'))
        # a strain changed by one letter must be refused
        t = text.replace('"kind":"strain"', '"kind":"strain" ', 1)
        try:
            construct(old, t, bd.public_key(seed))
            print('vdna: a changed strain was NOT refused')
        except ValueError as e:
            print('vdna: a changed strain is refused: %s' % e)
    else:
        sys.exit('vdna: measure | strain | construct | prove')


if __name__ == '__main__':
    main()
