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
| who writes | the build, and maintenance mode | the programs, through the keeper - each only what is its own (T73, v3.3.17) |
| checked | at every start (the Sentinel: every system object's SHA-256) | every piece, the list and the root carry a seal (below) |

Why option 2 (the owner's choice): the store is new, behind the source - the 16 MB of Base (BASE_AT) stay where they
are and are copied across once, checked, and only then retired. Nothing that is the user's moves before a whole copy
exists.

## 2. What the store keeps (pyton/storedisk.ptn)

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
5. **Each program its own** (step 5, T73 - v3.3.17) - a program reaches the store only through the keeper, which roots
   it in the drawer of its own name: Base asks for `people` and gets `base/people`, and has no way to name anything
   outside `base/`. Who asks is the kernel's own record of the object whose code is running - never a name the program
   gives. The store's sectors answer only while the keeper runs. What the user hands a program (a text of the store
   opened in Npad from Explorer) it reaches, and nothing else outside its drawer: v3.3.20, section 8. Still to come:
   programs added to the store started from it with a user's rights, their SHA-256 checked as the Sentinel checks the
   system's.

Known limit, said plainly: an older root, whole and sealed, copied back by someone who has the disk, turns the store
back to that older state (a roll-back). Closing it needs a counter kept outside the store - in the cabinet's own sealed
head, or the TPM where there is one (step 6).

## 4. The steps

| step | what | state |
|---|---|---|
| 1 | the cabinet's second stretch (behind the UEFI volume): the system's room grows past 16 MB | v3.3.05 |
| 2 | the store's form: root, list, pieces, seals, wipe, step back, power-cut safe - pyton/storedisk.ptn, tested in Python, compiled by PyTon | v3.3.14 |
| 3 | the kernel's part: the store's stretch behind the source, the calls (size, read, write) through the data key with a stream of its own, the seal call | v3.3.15 |
| 4 | Base's tables copied into the store once, each read back and compared; then Base works in the store (its drawer `base`); the old place left untouched until the owner retires it | v3.3.16 |
| 5 | the keeper: each program only its own drawer (T73); Base, Storetry through it | v3.3.17 |
| 5b | what the user hands a program (v3.3.20); a program kept in the store with its SHA-256 (v3.3.21); started from it with a user's rights (v3.3.22) | v3.3.22 |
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

## 6. Base in the store (step 4, v3.3.16 - pyton/based.ptn, pyton/basehere.ptn)

`db_open()` hands `db_start` the store too (`st_here()`). The first time, every table of Base's old place is copied
into the drawer `base` of the store, each read back and compared with what was read; only when all came back whole is
`base/.from` written ("copied N tables from Base's old place") and the store taken. If one does not come back whole the
store is not used and Base goes on in the old place, as before. The old place is not written again and not wiped: until
the owner retires it, the copy can be made anew from it (drop `base/.from` and start Base). Base says where its tables
are: "... sectors are taken (the store, T154)". Tried in QEMU (4.7 GB disk): Base opened - `base/.from` written; a table
`people` made in Base - `base/people` in the store, seen by Storetry.

## 7. The keeper (step 5, v3.3.17 - apps/Keeper.asmo, pyton/storehere.ptn, kernel/New.kasm keeper_service)

- **The way in**: a program asks with `store_ask(question)` (the programs function 0x2A); pyton/storehere.ptn wraps it:
  `sh_save(path, text, kind)`, `sh_load`, `sh_list`, `sh_drop`, `sh_drawer`, `sh_kind`, `sh_length`, `sh_info`,
  `sh_undo`, `sh_bad`, `sh_why(what, path)`. Nothing of storedisk runs in the program any more.
- **Who asks**: the kernel takes `this_object` - the object whose code is running, the record api_guard reads - finds
  its line in the cabinet's table and puts its name, lowercased, on the first line of the question. Code that is not an
  object of the cabinet is not answered. (The first try took the name of the task, and that is the window's title:
  "Deskoff - the ..." for every program run from Deskoff - and a title any program can choose. Not used.)
- **The keeper** is an object of the system the kernel runs itself, in ring 0 (as Lolz). It opens the store, roots the
  path in the asker's drawer, does the one thing asked and answers "ok" or "no" with why. While it runs - and only
  then - `store_service` (0x26 - 0x29) reaches the store's sectors; a program calling them gets nothing (size 0).
- **The programs that see all**: Explorer, Files and Storetry - their work is to show the user his store. Only they
  may take the store a step back.
- **Nothing in the log**: the keeper writes none of what is asked to the log - the names of the things are the user's.
- **Base** (pyton/based.ptn) now takes the store as its calls, `[save, load, list, kind, drop, info]`; on NinuxOS those
  of storehere, rooted by the keeper in `base/` - so the tables written in v3.3.16 (`base/...`) are where they were.
- **Tried** (QEMU, 4.7 GB disk): Base opened - the keeper rooted it in `base/` (`.from`, `people`); Storetry: the top of
  the store `base/`, its sectors asked directly 0, kept, read, listed, dropped, one step back, read again, Base's drawer
  `.from, people`.

## 8. What the user hands a program (step 5b, first half, v3.3.20 - apps/Keeper.asmo, apps/Explorer.asmo, apps/Npad.asmo)

- **The way**: Explorer has a second row at the top of the cabinet, *The store*: everything of the user's, walked by its
  drawers as deep as they go (Backspace goes up a drawer, from the top back to the cabinet). Enter on a text hands it to
  Npad: Explorer asks the keeper `hand PATH` with `npad` in the place of the kind, then starts Npad.
- **The note**: the keeper keeps "npad - that path" in the kernel's memory (hw 35 writes the notes, hw 36 reads a letter
  of them; both answer only while the keeper runs), never in the store - it is gone at the next start, and a step back
  of the store does not take it or bring an old one back. One thing a program; a newer hand replaces it.
- **The receiver**: Npad, rooted in `npad/` as every program is, may reach that one thing and nothing else outside its
  drawer: `sh_handed()` (its path and kind), `sh_hload()`, `sh_hsave(text)` (its kind kept), `sh_hdone()`. Npad takes it
  when it opens ("From the store: notes/first"), F2 keeps it back where it was, and when Npad closes it lets it go. A
  name typed into Npad's name box turns F2 back to the cabinet.
- **Who may hand**: only the programs that show the whole store (Explorer, Files, Storetry) - the user's choice is made
  there. A rooted program asking `hand` is refused.
- **Found on the way, and closed**: a program started by `spawn` (from Explorer, the desk, a menu) runs a *copy* of its
  object in memory of its own (mux_object_fresh), at an address no line of the cabinet names - so in v3.3.17 the keeper
  found no name for it and never answered it: only programs run by `ob_call` (Deskoff's `run`) reached the store. Who it
  is is not taken from the copy's head (that lies in the program's own memory, and a program could write another's
  identity there): the kernel now notes in the task's record, when it starts the task, the number of the object of the
  cabinet it copied (kernel/Kernel.kasm, the same 11 bytes, `mux_task_whose`; the record's place 0x1F8), and the keeper
  takes that number only for the copy the task that has the turn runs (`keeper_task_whose`).
- **Not yet**: Reader, Paint and the other programs take no handed thing (Paint is still the object of v2.9.59); things
  are texts (pictures and sound as bytes need calls that carry bytes).
- **Tried** (QEMU, a disk of 4.7 GB; test/qemu/store_hand.txt): Storetry kept notes/first and notes/second; Explorer
  showed the store and notes/; Enter on first - Npad showed "Hello, store." from the store; typed, F2 - "Kept in the
  store: notes/first (28"; Npad closed; first handed again - the edited text; Npad run plainly afterwards - its own empty
  note, nothing handed. test/qemu/store_base.txt again: Base and Storetry as in v3.3.17.

## 9. A program kept in the store (step 5b, second half, first part, v3.3.21)

- **The way**: in Explorer, F4 on a program of the cabinet keeps a copy of it in the store, as `programs/NAME`, of the
  kind `program` (only the programs that see all may: Explorer, Files, Storetry). Letters typed in Explorer within a
  second now add up ("storetry" goes to storetry, not to the first name with s).
- **What is kept**: the object as it lies on the disk - never its copy in memory, which is set for the place it lies at
  and whose values change as it runs. The kernel reads it for the keeper (hw 37: the object named, from its sectors in
  the cabinet's table, checked to be an ASMO object, at most 2 MB; its SHA-256 reckoned at once), and the keeper reads it
  a byte at a time (hw 38) and the sum a letter at a time (hw 39) - all three only while the keeper runs.
- **The form**: a first line `NXPROG1 LENGTH SHA256`, then the bytes, two hex letters each - the store keeps texts, and
  an object has zero bytes in it (a first, safe form: twice the room; bytes as bytes come with calls that carry them).
  The store's own seal covers it as it covers everything; the SHA-256 is the sum the system will check the copy against
  before it ever runs it.
- **Found**: the build writes the cabinet's identity of an object into its head (bytes 0x4C - 0x4F) when it puts it into
  the cabinet - the object on the disk differs from build/add/NAME.asmo in those four bytes only. A copy started from the
  store must not keep it: the shield (api_guard) would take the copy for the object of the cabinet with that identity
  and hand it the system's rights.
- **Tried** (QEMU, a disk of 4.7 GB; test/qemu/store_keep.txt): Explorer - archive - "storetry" - F4: "storetry kept in
  the store as programs/storetry (44 KB, SHA-256 ff11cdfcce3b02bf...)" - the SHA-256 of the object in the disk image,
  reckoned outside, is the same; the store shows programs/storetry, a program. F4 on a document: "choose a program".
- **Next**: the program started from the store - its SHA-256 checked, its identity none of the cabinet's, so it runs with
  a user's rights, rooted by the keeper in a drawer of its own.

## 10. A program started from the store, with a user's rights (step 5b, end, v3.3.22)

- **The way**: in Explorer, the store, Enter on a program (kind `program`) - the keeper's `start` (only the programs
  that see all) hands the kernel "NAME, SHA-256, the bytes" (hw 40, only while the keeper runs).
- **The kernel** (kernel/New.kasm, store_task_start) makes it a task as the programs function makes one for an object of
  the cabinet, but puts the bytes straight into the task's own memory and checks them there: an ASMO object of the length
  said, its SHA-256 the one kept with it - else it is not started ("[keeper] ... not the one kept with it"). Its head
  gets no identity of the cabinet (0x4C = -1), then it is set for its place (ob_relocate).
- **A user's rights, always**: the task's record says "of the store" (place 0x1F8, bit 63). The shield (api_guard) asks
  that record first: a program of the store is refused power, the extension's services and any hand on another program -
  not judged by its head (it could write it) nor by the Sentinel's state (which answers "known" for everything where no
  ATA disk is seen - a weakness of its own, for T69 - T90).
- **Its drawer**: the keeper hears it as `@NAME` (the kernel keeps the name with the task) and roots it in `@NAME/`; it is
  never one of the programs that see all, whatever it is a copy of.
- **Tried** (QEMU, 4.7 GB; test/qemu/store_start.txt): Storetry kept, then started from the store - "[mux] new task from
  the store, with a user's rights: Storetry"; it saw an empty store top (only its own drawer), kept and read its notes,
  its step back refused ("one step back: False"), Base's drawer not reachable. The cabinet's own Storetry afterwards:
  the top of the store "programs/, @storetry/". Not tried: a program whose SHA-256 does not match (the check was read,
  not run).
