# a test card for the phone's exFAT reader: folders and files written straight into a freshly made exFAT image
# (entries with NoFatChain, contiguous clusters; set checksums left 0 - this card is for the reader's test only)
import struct, sys
img = bytearray(open(sys.argv[1], 'rb').read())
bs = img[:512]
fat_off, fat_len, heap, ccount, root = struct.unpack('<IIIII', bs[80:100])
bps = 1 << bs[108]
spc = 1 << bs[109]
clb = bps * spc
nextc = ccount + 1            # allocate from the top of the heap downwards


def coff(c):
    return (heap + (c - 2) * spc) * bps


def alloc(nbytes):
    global nextc
    n = max(1, (nbytes + clb - 1) // clb)
    nextc -= n
    return nextc + 1, n


def entries(name, attr, first, size, nofat=True):
    u = name.encode('utf-16-le')
    nl = len(name)
    nn = (nl + 14) // 15
    out = bytearray(32 * (2 + nn))
    out[0] = 0x85
    out[1] = 1 + nn
    struct.pack_into('<H', out, 4, attr)
    s = out[32:64]
    s[0] = 0xC0
    s[1] = 0x01 | (0x02 if nofat else 0)
    s[3] = nl
    struct.pack_into('<Q', s, 8, size)
    struct.pack_into('<I', s, 20, first)
    struct.pack_into('<Q', s, 24, size)
    out[32:64] = s
    for k in range(nn):
        e = bytearray(32)
        e[0] = 0xC1
        part = u[k * 30:(k + 1) * 30]
        e[2:2 + len(part)] = part
        out[64 + 32 * k:96 + 32 * k] = e
    return bytes(out)


def add_dir_entries(dir_off, blob):
    # after the last used entry of a directory's first cluster
    p = dir_off
    while img[p] != 0:
        p += 32
    img[p:p + len(blob)] = blob


def mkfile(dir_off, name, data, attr=0x20):
    c, n = alloc(len(data))
    img[coff(c):coff(c) + len(data)] = data
    add_dir_entries(dir_off, entries(name, attr, c, len(data)))


def mkdir(dir_off, name, attr=0x10):
    c, n = alloc(clb)
    img[coff(c):coff(c) + clb] = bytes(clb)
    add_dir_entries(dir_off, entries(name, attr, c, clb))
    return coff(c)


r = coff(root)
mkfile(r, 'Read me.txt', b'This card is read by NinuxOS Mobile.\nexFAT, read only for now.\n' * 20)
m = mkdir(r, 'Music')
mkfile(m, 'Brahms - Lullaby.mp3', b'ID3' + bytes(300000))
mkfile(m, 'Ode to Joy.ogg', b'OggS' + bytes(90000))
ph = mkdir(r, 'Photos')
mkfile(ph, 'IMG_0001.jpg', b'\xff\xd8\xff' + bytes(2400000))
g = mkdir(r, 'PlayStation')
mkfile(g, 'My game (disc 1).bin', bytes(700000))
mkfile(g, 'My game (disc 1).cue', b'FILE "My game (disc 1).bin" BINARY\n  TRACK 01 MODE2/2352\n    INDEX 01 00:00:00\n')
mkdir(r, 'System Volume Information', 0x16)
mkfile(r, 'a very long file name to see how the list cuts a name that does not fit.txt', b'long\n')
open(sys.argv[2], 'wb').write(bytes(1024 * 1024) + img)
mbr = bytearray(512)
mbr[446 + 4] = 7
struct.pack_into('<II', mbr, 446 + 8, 2048, len(img) // 512)
mbr[510] = 0x55
mbr[511] = 0xAA
d = bytearray(open(sys.argv[2], 'rb').read())
d[:512] = mbr
open(sys.argv[2], 'wb').write(d)
print('card', len(d), 'clusters of', clb)
