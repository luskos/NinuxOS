# The store (T154): where everything of the user's lives

The owner (2 December 2026): *"we're up for limitless drawers but secure for the os and database or database like
structure for the hdd or ssd"* - *"t154 - store, like storage store ... design it good, 2, and here is about privacy
again and security most than anything."*

## 1. The two places

| | the cabinet | the store |
|---|---|---|
| holds | the system: the kernel's objects, the programs that come with it, its pages and pictures | everything that is the user's: programs added, pictures, music, texts, films, the tables of Base |
| size | 16 MB + 6 MB (sectors 489 - 51199) | the rest of the disk behind the source |
| drawers | 63 places a table, one level | none of that: a path, as deep as one likes (`music/2026/song`) |
| who writes | the build, and maintenance mode | the programs, through the system - each only what is its own (T73, to come) |
| checked | at every start (the Sentinel: every system object's SHA-256) | every piece, the list and the root carry a seal (below) |

Why option 2 (the owner's choice): the store is new, behind the source - the 16 MB of Base (BASE_AT) stay where they
are and are copied across once, checked, and only then retired. Nothing that is the user's moves before a whole copy
exists.

## 2. What the store keeps (pyton/storedisk.py)

- **The root**, twice (sectors 0 and 1 of the store): its generation, where the list lies (and its length and seal),
  where the list before lies, and the root's own seal. A change writes the new root into the slot of the older one.
- **The list**: a line a thing - path, kind, length, its pieces. It lies in the store as a thing among the others, at
  no fixed place; only the root says where. It has no end but the store.
- **The pieces**: a thing is cut into pieces of at most 64 KB, each wherever there is room. A film need not find one
  free stretch, and it is read a piece at a time.

A change, always in this order: the new pieces into free room - the new list into free room - the new root. A cut at
any moment leaves the old store or the new one, whole (tested at every single write: pyton/examples/storedisk_example.py).

## 3. Security - "most than anything"

1. **Hidden** - the kernel writes every sector of the store under the data key (kernel/Key.kasm, T140: the stick's
   secret and the PIN; the recovery code on paper). On the disk the names, the kinds, the lengths, how many things
   there are and how they lie in drawers cannot be read - the list itself is hidden among the pieces. What anyone can
   see is how much of the store is used.
2. **Sealed** - every piece carries a seal reckoned by the system with a key it never hands to a program (HMAC-SHA-256
   in the kernel). The seal of a piece takes in its path, its number and its place: a piece edited on the disk, moved
   to another place or put under another name fails, and so does a list or a root made by someone without the key.
   What fails is not taken (st_load answers None and st_bad names it); the store opens with the last root that holds.
3. **Nothing left behind** - what is dropped, or written over by a newer version, is wiped (its sectors written over)
   as soon as neither of the two kept lists needs it.
4. **One step back** - the list before is kept with all its pieces; `st_undo` turns the store back to it. After a
   program wrote what it should not have (the owner's T86, "a program that rewrites many things at once").
5. **Each program its own** (step 5, with T73) - a program reaches the store only through the system, which gives it
   the paths under its own drawer and the things the user handed to it; programs added to the store start from there
   with a user's rights, their SHA-256 checked as the Sentinel checks the system's.

Known limit, said plainly: an older root, whole and sealed, copied back by someone who has the disk, turns the store
back to that older state (a roll-back). Closing it needs a counter kept outside the store - in the cabinet's own sealed
head, or the TPM where there is one (step 6).

## 4. The steps

| step | what | state |
|---|---|---|
| 1 | the cabinet's second stretch (behind the UEFI volume): the system's room grows past 16 MB | v3.3.05 |
| 2 | the store's form: root, list, pieces, seals, wipe, step back, power-cut safe - pyton/storedisk.py, tested in Python, compiled by PyTon | v3.3.14 |
| 3 | the kernel's part: the store's stretch behind the source, the calls (size, read, write) through the data key with a stream of its own, the seal call | v3.3.15 |
| 4 | Base's tables copied into the store once, each read back and compared; then Base works in the store (its drawer `base`); the old place left untouched until the owner retires it | v3.3.16 |
| 5 | programs added to the store start from it; each program only its own paths (T73) | to come |
| 6 | the roll-back closed (a counter outside the store); the store on the machine's own disk (T140 step 2's way) | to come |

The library, for a program:

    d = st_open([size, read, write, seal])
    st_save(d, "music/2026/song", text, "sound")    st_load(d, path)      st_list(d, "music")
    st_drawer(d, "photos")    st_drop(d, path)    st_undo(d)    st_bad(d)    st_used(d)    st_size(d)

For now the things are texts (as Base's tables are); pictures and sound as bytes need calls that carry bytes.

## 5. The kernel's part (step 3, v3.3.15 - kernel/New.kasm, store_service)

- **Where**: on the stick, from 4 GiB past the start of the system to the end of the disk (at most 1 TB). Before it
  lie the cabinet, the pool, Base, the texts (64 MB) and the whole container (1 GiB) - **the container Puffus writes
  must stay under 3 GiB**. A stick of 4 GiB or less has no store; the store on the machine's own disk is step 6.
- **The calls** (the programs function): 0x26 its size, 0x27 read, 0x28 write (1 .. 256 sectors, all inside), 0x29 a
  seal. In PyTon: `store_room()`, `store_read(at, n)`, `store_write(at, text)`, `store_seal(text)`; `st_here()` opens
  the store with them.
- **Hidden**: with the data locked to the key and opened (`key open`), every sector is hidden by the data key - the
  store's own stream (sector + 2^62), never the stream of a sector of Base. Locked and not opened: the store is not
  there (size 0).
- **The seal**: SHA-256(K | SHA-256(K | text)), its first 16 bytes as 32 letters; K = SHA-256("NXSEAL1" | the data
  key) when the data is open, SHA-256("NXSEAL0" | the stick's secret, netkey) when it is not locked. No program sees K.
  A stick without a netkey has no secret to seal with: its seals still find a piece changed by chance, not one changed
  on purpose.
- **Tried** (apps/Storetry.asmo, in the archive; QEMU, a disk of 4.7 GB): kept, read, listed, dropped, one step back,
  opened again - by a second run of the program too, which found the store at its generation 4.

## 6. Base in the store (step 4, v3.3.16 - pyton/based.py, pyton/basehere.py)

`db_open()` hands `db_start` the store too (`st_here()`). The first time, every table of Base's old place is copied
into the drawer `base` of the store, each read back and compared with what was read; only when all came back whole is
`base/.from` written ("copied N tables from Base's old place") and the store taken. If one does not come back whole the
store is not used and Base goes on in the old place, as before. The old place is not written again and not wiped: until
the owner retires it, the copy can be made anew from it (drop `base/.from` and start Base). Base says where its tables
are: "... sectors are taken (the store, T154)". Tried in QEMU (4.7 GB disk): Base opened - `base/.from` written; a table
`people` made in Base - `base/people` in the store, seen by Storetry.
