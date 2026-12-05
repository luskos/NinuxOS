"""nxseal.py - the Sentinel's list for the image, signed with the build's key.

v3.4.42 (R3): taken out of tools/build_disk.py as it was; build_disk imports it from here.
"""
import hashlib
import struct
import sys
from nxcabinet import SECTOR, TABLE_PLACES, Table, object_hash, object_size, put, q, rebuild_object, type_at   # noqa: E402
from nxkernel import KERNEL_ROOM, version_number   # noqa: E402
from nxsign import public_key, sign, verify   # noqa: E402


REMOVED = set()                         # the lines of the Sentinel's list that speak of objects the build took out


def seal(img, base, tables, seed, old_public, added):
    """the Sentinel's list for this image, signed with our key; returns what it did.
    added: (the name of a line, the place in a table) of the objects the build put in"""
    place = None
    for t in tables:
        if t.at + 16 + 32 * TABLE_PLACES > len(base):      # v3.4.36: a drawer new in this build is not in the base
            continue
        for e, name, lba, sectors, ident in t.entries(base):
            if name == 'sentinel':
                place = e
    if place is None:
        return 'no Sentinel list in this system - not signed'
    sentinel = struct.unpack_from('<I', base, place + 16)[0] * SECTOR
    data = sentinel + q(base, sentinel + 0x10)
    length = q(base, sentinel + 0x58)
    body = bytes(base[data + 64:data + length])
    if body[:4] != b'NXSN' or not verify(old_public, body, bytes(base[data:data + 64])):
        return 'the Sentinel list of the base image is not as expected - left as it is'
    count = struct.unpack_from('<I', body, 4)[0]
    # the objects the build added get lines of their own. The list grows, so its object grows:
    # it is given its new place first (a place in a drawer changes the drawer, which may be listed)
    for t in tables:                        # (v3.2.00: where the list's line is NOW - lines of a table move when
        for e, name, lba, sectors, ident in t.entries(img):     # objects are taken out of it)
            if name == 'sentinel':
                place = e
    listed = set(body[12 + 48 * i:28 + 48 * i].split(b'\0')[0] for i in range(count))
    more = [(n, e) for n, e in added if n.encode('latin-1') not in listed]
    old_object = bytes(base[sentinel:sentinel + object_size(base, sentinel)])
    if more:
        blank = rebuild_object(old_object, bytes(64 + len(body) + 48 * len(more)), 'the Sentinel list')
        put(img, tables, place, blank)
    # which place of which table each line of the list speaks of: found by the hash it has now
    by_hash = {}
    for t in tables:
        if t.at + 16 + 32 * TABLE_PLACES > len(base):      # v3.4.36: (as above) not in the base
            continue
        for e, name, lba, sectors, ident in Table(base, t.at).entries(base):
            if object_size(base, lba * SECTOR):
                by_hash[object_hash(base, lba * SECTOR)] = (name, type_at(base, lba))

    def now(want, kind=None):
        """the hash of the object a line speaks of, as it is in the image now. It is found the way the
        kernel will find it (ob_search): by its name, the first in the cabinet's order; NAME/source is
        the first of type source, a plain name the first that is not a source (v3.1.17) - and a source
        only if nothing else has the name. Not by the place its line had: apps/places.txt moves lines."""
        part = '/' in want or kind == 'source'
        plain = spare = None
        for t in tables:
            for e, n, lba, sectors, ident in t.entries(img):
                if not ((n + '/source')[:15] == want if '/' in want else n == want):
                    continue
                is_source = type_at(img, lba) == 'source'
                if part and is_source:
                    return object_hash(img, lba * SECTOR)
                if not part and not is_source and plain is None:
                    plain = object_hash(img, lba * SECTOR)
                if not part and is_source and spare is None:
                    spare = object_hash(img, lba * SECTOR)
        return plain if plain is not None else spare

    new = bytearray(body)
    fresh = kept = 0
    gone = []
    for i in range(count):
        at = 12 + 48 * i
        name = body[at:at + 16].split(b'\0')[0]
        old = body[at + 16:at + 48]
        if name == b'@kernel':
            h = hashlib.sha256(img[SECTOR:SECTOR + KERNEL_ROOM]).digest()
        elif old in by_hash and now(by_hash[old][0], by_hash[old][1]) is not None:
            h = now(by_hash[old][0], by_hash[old][1])
        else:
            # the list did not match this object before either (the page `donate` of v2.9.59):
            # the line is made true by the object's name
            h = now(name.decode('latin-1'))
            if h is None and name.decode('latin-1') in REMOVED:
                gone.append(i)                  # (v3.2.00: an object the build took out has no line any more)
                continue
            if h is None:
                h = old
                kept += 1
        if h != old:
            fresh += 1
        new[at + 16:at + 48] = h
    for i in reversed(gone):
        del new[12 + 48 * i:60 + 48 * i]
    count -= len(gone)
    for n, e in more:
        h = now(n)
        if h is None:
            sys.exit('build: the object %s that was added is not in the cabinet any more - no line for the Sentinel' % n)
        new += n.encode('latin-1').ljust(16, bytes(1)) + h
    struct.pack_into('<I', new, 4, count + len(more))
    struct.pack_into('<I', new, 8, version_number())     # v3.3.31 (T76): `update` takes no older system than it is
    signature = sign(seed, bytes(new))
    if not verify(public_key(seed), bytes(new), signature):
        sys.exit('build: the signature just made does not check - not built')
    put(img, tables, place, rebuild_object(old_object, signature + bytes(new), 'the Sentinel list'))
    return ('the Sentinel list: %d lines (%d new), %d written anew, %d left as they were; signed'
            % (count + len(more), len(more), fresh, kept))
