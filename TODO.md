# NinuxOS - what is left to do

State on 10 October 2026, project v3.4.86 (everything that is compiled has a source now; the build
writes the version, adds objects, signs).
Versions: v3.x.xx - a small update raises xx, a big one x. How the work goes: DIRECTIVE.md.
Order inside a part = importance.

## Where the work stands - a new session (also one from another account) reads this first

Written on 14 October 2026 at the owner's word ("write it down somewhere: the usage is running out and I shall
have to go on from another account"). Kept current by whoever works next.

**How to work**: DIRECTIVE.md, then docs/PARADIGM.md. A release is one step: write a notes file as
tools/release_notes_example.py shows and run `python tools/release.py NOTES.py` from this folder (papers, build,
proof against NASM, commit, tag, push to GitHub; `--sealed` also pushes the locked archive). Since 30 November 2026 the
chat is no longer zipped into docs/chat. Scripts that patch files are written as files and
run - never typed into the shell (backslashes are lost there). The owner tries things on his Lenovo Y520; the
system can be run here in QEMU (`python tools/qemu/qrun.py SCRIPT --img IMAGE --out DIR`, scripts in test/qemu).

**The owner's decisions of 14 October 2026**:
- *Changed by the owner on 30 November 2026: the project goes to GitHub plainly again (`main` and the version tags,
  every release); the locked archive is now optional (`release.py NOTES.py --sealed`). The facets: docs/MODULES.md.*
- (14 October, no longer standing:) The project stays on the PC and goes to GitHub as before, **only as the locked archive**
  (`tools/pack_git.py --push`; nothing is deleted there: "I have one stick only - if something happens to it I
  lose the whole project"). The source goes onto the stick with every build as now (the texts in disk.img, the
  whole container 1 GiB in). The passphrase is the one line of build/key/archive.pass - his, never read aloud.
- The passphrase of Source may be the same as the Administrator's of the machine (he sets it so at Setup).
- `format` and Source were seen working on the Y520 with v3.2.02. The `update` that failed there before is not
  to be chased ("a small misunderstanding"): the disk was formatted and installed anew.
- **The order now: T122** - "go on with T122, stop only if there is something to ask me; write and test until it
  works. The idea is that the newer paradigm is easy and intuitive, that everybody can write all that is needed
  and put objects together easily from the machine with Ninux itself - many people will use intelligences, but it
  is no bad thing to make it as it should be and as I have explained it." After it: the Relay (the real USB wire).

**T122 is closed (14 October 2026, v3.2.12)** - the four steps of its order are done or settled out of scope (see
the T122 entry below, and docs/PARADIGM.md section 9). **The order now: the Relay** (the real USB wire, through
Link) - not begun; wait for the owner's word on how to start it.

**Checked in QEMU at the owner's word (14 Oct, v3.2.13's disk.img - no code changed by the check itself)**:
test/qemu/q_v3_3212_libs.txt - both new objects of v3.2.11-12 start by their name in the shell, exactly as `calc`
does. Libtry's window shows wordkit's four functions linked and called correctly (`wordkit linked in 1 ticks:
adder, count_words, shout, total`, then the right answers); Notifier opens and says `(no notices yet)`, no
refusal, no crash. Both ways of T122's libraries-as-objects work in NinuxOS itself, not only natively on Windows.

**v3.2.08 - v3.2.16 checked in QEMU (the owner, 14 Oct: "verify that it is up to the mark")**: q_v3_verify_3208.txt
and q_v3_verify_pages.txt. Works: a notice from Base reaches Notifier (toast and list); acpi really writes
`wifi_status`/`bt_status`; Base -> P -> Pages, all three buttons start their socket. **Two faults found in Pages
(v3.2.08) and put right in v3.2.17**: a box with a border and no background was filled white, so the answer -
in the page's light letters - could not be seen at all; and `white-space: pre` lost its line breaks (the parser
squeezed the spaces before it knew the style). Not run: Interfacer -> Pages (v3.2.10) through Interfacer's window.
**The Bible (T38) is parked on the git branch `wip-bible`** (in the sealed bundle, not in the build): the King
James text (Project Gutenberg #10, public domain, assets/bible/kjv_pg10.txt), tools/make_bible.py, a reader
apps/Bible.asmo. It does not fit: 4.3 MB takes the cabinet past sector 0x8000, where the UEFI start lies. The
owner's choice: move the UEFI start further out (the old open question), or pack the text (~1.4 MB with deflate -
but PyTon builds a long text by adding letter to letter, square time: a linear way to make text is needed first).
**The order now (the owner, 14 Oct): refactoring - T131.** Each step changes no behaviour and is proved so:
- [x] **R1 (v3.2.18)**: the look helpers copied into 34 programs (`_c` x31 + 3, `_look_new` x27, two more inline)
  are `look_c(LK, role)` / `look_renew(LK)` in pyton/look.ptn; look.py reads the theme's head in one place, and by
  find/split instead of letter by letter. Proof: Python, old and new look_load give the same; QEMU, the same
  screens pixel for pixel (q_v3_verify_3208).
- [x] **R2 (v3.2.19)**: text built in linear time - `"".join`, `.replace`, `repr` of lists and dicts (prelude) make
  the result once at its full length; `bytes_text` (packed), the table text of tables.py, the quoting and REPLACE of
  sql.py build lists and join. 40 000 pieces: 16.8 s -> 1.4 s. Proof: pyton/test.py 13 of 13; old and new tables.py
  agree on 3000 random values. Unblocks the packed Bible.
- [x] **R2b (v3.2.20)**: the kernel's later shell words were a chain of 24 compares (23 bytes each) - now a table
  (8 bytes a word) and one loop: 256 bytes of the kernel freed (it had 8), the room the new `help` took 40 of.
- [ ] **R3**: tools/build_disk.py (1306 lines) in parts by what they do (the cabinet's tables, objects, kernel and
  suits, UEFI, signing); proof: the same disk.img byte for byte. [v3.4.26: step 1 - the signature and the packing
  (tools/nxsign.py) and the cabinet's objects, tables and places (tools/nxcabinet.py) out, moved as they were,
  build_disk 1522 -> 1183 lines and imports them (build_disk.sign, make_object ... still there for the other tools).
  Proof: byte for byte cannot be - the image carries the sources, build_disk's among them, and a new key each build;
  so: the build's report line for line the same (every object, its size and sector), only the two new files more in
  the sources. Left: the kernel and suits, UEFI, the guest's area, the seal - the same way.] [v3.4.30: step 2 -
  assembling (tools/nxasm.py: find_nasm, by_own, assemble, compile_program) and the areas outside the cabinet
  (tools/nxuefi.py: the UEFI volume, the guest's area) out; build_disk 1183 -> 1025 lines; the report the same. Left:
  the kernel and the suits, the seal, the disk's map, and main (370 lines - R5's kind).]
- [x] **R4**: the other code copied between programs - the resizable window (`_resized`, 11 near-copies), `_frame`,
  `_bar`, `_status` - one helper each where they truly are one thing. [v3.4.27: measured and closed - they are not
  one thing: `_resized` 23 copies of 23 kinds, `_frame` 19 of 18 kinds (each the program's own parts in its own
  order), `_status` 22 of 16 kinds (their place and colour differ). The only one alike, `_c(role)` (41 copies), is a
  line: `return look_c(LK, role)` - a helper would save nothing. A library here would only move code, not share it.]
- [ ] **R5**: long functions of the big programs (Desk2's run loop, Acpi, Pages, Base) split by what they do.
- **Asked of the owner**: the programs of v2.9.59 still in apps/ that no build compiles (Ask, Calc, Chronos, Console,
  ... 21, and two `*.other@0x...` copies) - keep them as they are, or move them out of apps/? Not touched.
- Not refactored: kernel/Kernel.kasm (the core of v2.9.59, disassembled). *v3.3.04 (K2, K3): its body moved to 1 MB and is free to grow - docs/CORE.md.*

**Since then (session 0b369c3f, 14 October 2026)**: the DeepSeek talks read for the engine (docs/ENGINE_IDEAS.md,
T126), a Python Photon with 20 trials (test/photon_lab, docs/ENGINE_LAB.md), **v3.2.04** Photon key 7 `lit` (suit
k_light), **v3.2.05** Benchmarks (word `benchmark`, suit k_bench, app on the desk) and the shield mended for programs of
the desk. **The kernel has 8 bytes of room left**: everything new goes into suits. A program's META label must be its
object name. Waiting on the Y520: Photon 7, Benchmarks (A, three times). New ideas written: T127 (memory zipper), T128
(Vatman's engine instructions), the owner's "bake an animated body from the inside out" (in the v3.2.05 entry).
**T122, where it stands (v3.2.03)**: the round page -> socket of an object -> answer works in QEMU for Base (key P;
test/qemu/q_v3_basepage.txt). The rule found: the PyTon of pages takes no call inside a call - a line each.
Interfacer writes the wiring (a button that DOES `object.socket`, `keep()` for the fields). **Step 1 is written and not
yet applied**: build/work/patch_3205.py with build/work/Basepage.asmo (`python build/work/patch_3205.py
build/work/Basepage.asmo`) - the page of Base an object of its own (pages/Basepage.asmo), sockets `tables`, `show`,
`ask` writing only into its element `out`. Then: the answer read without three clicks (T123's `call`); Based folded into
Base; the five small programs; the libraries as objects.

**Owner's note (14 Oct, after v3.2.12)**: **Alt + \*** (the display off and on, v3.0.11) does not turn the screen off
on the Y520 - to be tested again (test/qemu/q_v3_... shows it works under QEMU; a real machine is different). **Coming
from the owner**: files for transducing speech - a method to archive and a method to record from the microphone. The
mic recording is tested: terrible quality, but the file is tiny - a "deducer" (reconstructor) is to be written for it,
made specially for human speech, to clean it up. Wait for the files, then make the task.

**T122, the libraries as objects (v3.2.11 - 12)**: both ways the owner asked for ("make both, why not have options")
are written: way 1 - an object that serves (pyton/serve.ptn, Notifier); way 2 - a library as an object of compiled code
(py2asm --library, pyton/libload.inc: copied into the program, linked to its runtime by name, called directly; Wordkit +
Libtry in the drawer archive; proved natively on Windows by pyton/test.py libs_example). **Next**: move the libraries
of PARADIGM 9.2 (formats, tables, sql ...) to one of the two ways where it pays; then the Relay.

**No more QEMU (the owner, 14 October 2026)**: "you will test nothing in QEMU - it spends many tokens; we write down that
we tested version 07 last, and you go on." So **v3.2.07 is the last version run in QEMU**; from v3.2.08 on Claude writes,
builds, checks the code under Python where it can - and the owner tries it on the Y520.

**Open, the owner's to decide**: the cabinet grows towards the UEFI start (objects end near sector 23500, the UEFI
start is at 32768: about 4 MB of new objects - the kernel's `disk_find_room` knows no limit); the whole cabinet
hidden on the disk with a passphrase at every start; T125 (a telephone, over its own Linux kernel).
**Open, small**: Puffus.exe in the project is still the one of before v3.1.98 (it was open on the owner's PC and
could not be written over): the new one is build/work/Puffus_3198.exe, or `tools/puffus/make_puffus.cmd` makes it.
The kernel has 472 bytes of room left: new kernel code goes into a suit (k_words: 25 KB of 32).

**The owner's aim, 4 December 2026 (keep it in mind with every task)**: "performance gains, goal of the system is
being superior in this aspect and coming prepacked with stuff much needed for everyday use that comes at a price,
better design and usage flow, more reliable, this must be ensured". So every change is weighed by: is it faster (or no
slower), does it give the everyday user what others sell, is the flow better, is it more reliable - and a QC batch
checks the last.

## IMPERATIVE - the kernel written anew: NinuxOS 4 (the owner, 5 December 2026)

- [ ] **T188. The kernel written anew from a description, not kept as a disassembly with addresses - it leads
  NinuxOS 4 (the owner, 5 December 2026: "the kernel must not be disassembled code with addresses, so that we can
  work with it normally ... describe everything it can do and begin rewriting the whole kernel in a new version, with
  a task to test everything with the rewritten kernel ... this will lead a new main version of Ninux").** Why:
  kernel/Kernel.kasm (52 000 lines) is the v2.9.59 kernel recovered by tools/kdis from its bytes - 4 900 labels named
  by address (fn_/L_/d_ADDR), tables of fixed places, data reached by absolute numbers (0x43f60 the tasks, 0x1a000
  the kernel's PD, d_11220 the doors' marks ...), 146 patches that must keep every byte's place (`%ifdef PLAIN_KERNEL
  / call near X / times N nop`), new code put aside in New.kasm (14 000 lines). Every change is done on tiptoe: a
  name that clashes with Kernel.sym.inc, a byte too many, a table read as code (v3.4.51 Network). A kernel of our own
  words is the ground the rest stands on - T70 (own tables, SMAP), T90, T117 paging, T186 trust by key, the desk on
  its own tables, the drivers.
  **What is done, in order - each step its own release, the old kernel builds and runs until the last one:**
  (a) **The map - everything the kernel does, written down** (docs/KERNEL4.md): the start (the loader in front, real
  -> long mode, the extension unpacked at 1 MB, the objects at 2 MB), memory (the tables, the heap, own pages, the
  arena of 8 MB), the multiplexer (8 tasks at 0x43f60, the slots, the guard, the faults and the red line), the doors
  (each number: what it takes, what it checks, what it gives back; the programs function 0x118 and its services up to
  0x38), the cabinet (cabinet_entry, objects, META, drawers, keys), the screen (the card, pictures, letters, the
  desk / deskoff), input (keyboard, mouse, touchpad on I2C), disks (AHCI, NVMe, USB, the stick, the Vault, the Key),
  the suits (Network, Sound, Chips, Light, Rays, Tuner, USB12, Words, Tools, Puffer, Bench - 24 000 lines), the
  guests (Linux, Windows wrapped - 7 500 lines with Vault, Key, Deskoff), the switches (`sys ...`), the log, the
  shield. For every door and service: its inputs, its outputs, its errors - this list becomes the tests of (d).
  Every fixed address in it named: what lives there and who reads it.
  (b) **The layout of NinuxOS 4's kernel**: sources by part (start, memory, tasks, doors, cabinet, screen, input,
  disks, suits, guests), every place by name and laid out by the assembler, the tables built from lists (no hand-put
  bytes), the doors described once in a table that makes both their dispatch and their checks (door_check, handle_ok
  and d_0ebd1 become one), the protection T70 has added (own tables, NX, SMEP, the copies of the cabinet) in it from
  the start; the ABI programs see (the doors' numbers, the registers, the objects' heads, the runtime's NINUX_API)
  kept the same - no program written anew for it.
  (c) **Written part by part**, each part beside the old one: the new part built in, the old one left out, the same
  programs run; a part that does not run as before is not taken. First the parts with the most patches (doors,
  memory, tasks), the suits and guests last.
  (d) **The full test of the new kernel** (test/kernel4/ - scripts for tools/qemu/qrun.py, and a sheet in
  docs/QC_RUN.md for the Y520): every door and service of the map (a) called with good and bad inputs - what comes
  back as described, a bad address refused, nothing in the log that should not be; every program of the cabinet
  started and closed, desk mode and deskoff, `ownpages on`; the old programs (NET, Studio); the start on UEFI and
  BIOS, from the stick and from the disk; Puffer writing a stick; the net (mnet, Printer), sound, the guests; the
  switches; a fault in a program (the red line, the system goes on). Run after each part of (c) and at the end in
  full; the old kernel's results are the yardstick.
  (e) **NinuxOS 4.0.00**: when (d) passes in full on QEMU and the owner's Y520, the old Kernel.kasm, the patches and
  Kernel.sym.inc are retired, VERSION goes to 4, and from then a kernel change is an ordinary edit.
  Not begun (v3.4.58: written). The 3.4 line goes on meanwhile - its fixes are written so they can be carried over
  (in New.kasm, by name).

## Partial tasks - begun, not finished (the owner, 5 December 2026)

Open tasks with a step already done and a part left (each written in full further down - search "**T<number>.";
the list is made from the entries: an open task with a [vX] step and a "Left"). Kept up to date with each release.

- **T140** The key: NinuxOS on the stick, the machine keeps only data (left: (c) guest keys - a kernel job of its own; (e), (f) wait for hardware) - last step v3.4.42
- **T98** One sign for a path: the bar `|` - last step v3.1.09
- **T100** Npad and its reader - last step v3.1.15
- **T103** Printer (tried in QEMU v3.4.42: the network sends a stale buffer, the relay box not taken - T184) - last step v3.4.42
- **T125** The telephone: NinuxOS Mobile on the Xperia PLAY (M0.9.55 to be tried) - last step v3.4.07
- **T03** More desks when the screen is split (side by side v3.4.41 to try; left: a desk of its own in every part) - last step v3.4.41
- **T181** From OOP to OP (the first port, Figlet, done; left: bigger ports - T160, T165) - last step v3.4.37
- **T182** pup, the packages of PyTon (left: imports in the META card, packages from another machine) - last step v3.4.38
- **T185** The guards that wait for hardware (from T81 - T89) - last step v3.4.43
- **T183** The overhaul (the QC run sheet done; left: a page of every program, the programs gone through) - last step v3.4.39
- **T12** XML - last step v3.4.04
- **T70** The kernel's own switches of the processor turned on (ownpages on by default, the cabinet read through copies; next: the desk on its own tables, SMAP) - last step v3.4.57
- **T187** Aparathus, a phone on the desktop (the prototype with made-up contents; left: the taskbar button, apps inside its screen, the sync with NinuxOS Mobile) - last step v3.4.56
- **T176** Widgets (dragged, kept on the grid, as their own programs, in the start menu; left: more widgets) - last step v3.4.41

## The open tasks by kind (the owner, 14 October 2026: "split the tasks: kernel / functions of the OS / interface / programs")

Only the number and a few words - each task is written out in full further down (search "**T<number>.").

**Kernel** (kernel/*.kasm, its suits; the machine itself): **T188 IMPERATIVE: the kernel written anew from a
description - NinuxOS 4 (written v3.4.58, not begun)** - T27 governor mode (NinuxOS on every disk) - T66 Gearbox
(Windows drivers wrapped; Wi-Fi first) - T189 an instance on every disk, each for its work, entered from the
Drive Manager (written v3.4.60, not begun) - T69 - T90 protection (NX, SMEP/SMAP, checked addresses, fences, own objects
only, proved start, self-check, signed updates, closed network, keys to the front program, sticks, DMA ports, CPU
leaks, rowhammer, wiping, limits, undo, the refusal log, lock, honesty, random numbers) - T91 room in the kernel ->
suits - T92 GPU kernels in PyTon - T93 / T96 / T105 / T128 Vatman (circuits in memory, fast, on the SSD, the engine's
own instructions) - T186 trust by key, not by code (the owner's key signs what runs, a circle of machines, a measured start; written v3.4.50, not begun) - T94 work and current - T95 floors - T97 / T126 the 3D engine - **T206** the light and physics of Unreal and Unity, set against Photon (the list to choose from; written v3.4.79) - T98 the bar `|` (texts left) -
T117 paging - T120 many channels - T142 the GPU path, what is left (textures, frames without a copy, the GPU at boot) - T121 a kernel for every architecture - T125 a telephone - T127 the memory zipper.

**Functions of the OS** (services, formats, protocols, data - for every program): **T203** shared spaces between machines: a handshake by a #name handle, machines found through a signed register, copies that follow their original (written v3.4.75, not begun) - **T204** Wookipedia, the first page of the shared space (a mock-up first) and the templates / guide for pages - **T205** the Net Sphere: NET's content as icons on a 3D sphere, search and the index with no domains - T12 - T14 XML / JSON / CSV
(an interface drawn from them) - T24 - T26, T67, T68 languages - T46 / T47 Zipper - T53 PDF - T54 the formats in use -
T55 - T60 protocols (messages, comments, pictures, video, sound, links) - T61 the link-icon - T62 updating by itself
- T63 NET with no search field - T64 the Dock socket - T65 a part kept for the infrastructure - T107 GPS and maps -
T108 / T119 the database, its engine behind a relay - T109 biometrics - T118 NET / META with no IP - T129 drawers for
the system, the user's things in Base - T130 Auth at the level of the system - T191 copyright, terms, licences in the ASMO's own slots, agreed to at the first
start (written v3.4.60, not begun) - T161 naked files: the formats of the world opened as they are (JPEG, GIF, MP3 ...) - T166 RelayPlay (the picture, sound and controls of a program carried between machines) - T167 console mode (an old machine as a games console, a market of what it can run).

**Interface** (the desk, windows, what is seen): **v3.3.00: the look of the mobile (smooth letters, iOS looks, the Bulgarian buttons) - next T147 colours by role everywhere, T148 the buttons on the right (option), T149 the scale for 1920 x 1080, T150 windows that feel like iOS, T151 the page shared by the mobile and the desk** - T03 more desks when split - T05 every window resizable - T08 - T11
sliding (to decide: freely or by a grid) - T17 a loading screen - T18 a login screen - T104 two programs in one
window - T106 a double click makes every window whole - T114 the desk put together from objects - **T132 [v3.2.20]**
flat icons of the theme on the taskbar: the network, Bluetooth, battery, sound - **T133 [v3.2.20; part of T48]** Bags
on the taskbar: a small B at the far right, past the clock; a click opens the bags as a widget - no title bar, a
rounded panel of the theme with slots; programs dragged onto it go in and take a slot as items do in WoW, shown
small, as icons only; the mouse resting on one shows its name above its META - **T163** no shadows left when a window closes or goes down - **T164** Bags show the programs' own icons, smaller - **T134 [v3.2.20]** `help` lists every
word of the shell (it shows only the words of v2.9.59 now) in columns; `help WORD` says what it does and what for. -
**T201** the taskbar sometimes flickers (the owner, 5 December 2026; v3.4.78: two causes mended, to be seen by the owner).

**Programs**: T202 Devices - every device of the machine as Windows' Device Manager shows them, a `!` on one with a problem (written v3.4.75, not begun) - T199 GICON - icons that move (GIF or frames of our own; written v3.4.63) - T190 a browser and an office suite with the system (guest first, then ports; written v3.4.60) - T28 Nizon - T29 Nether - T30 / T31 video editor, player - T33 Airxonix - T36 Blender - T37 Codex - T38
Bible (parked: branch wip-bible) - T39 cloud - T40 webcam - T41 FTP - T42 VPS - T43 / T123 Studio and NET anew - T44
Interfacer - T45 PyNamp - T48 Bags (WoW) - T49 Notepad++ - T50 Explorer - T51 Mail - T52 AIR - T99 Doom - T100
Npad's reader - T102 MarsCraft - T103 printer - T111 NVision - T112 Fast - T115 TV and radio from the air - T165 a game brought in as a sealed vDNA program - T160 the open programs of the world ported (Blender, LibreOffice ...) - T162 the suit of the system (facets worn in slots).

**Across all of them**: T131 refactoring (the order now - see the top).

**Claude's seven, taken (5 December 2026)**: T192 an automatic test at every version - T193 an update with a way
back - T194 the first start all at once - T195 game pads - T196 accessibility - T197 sleep and waking (S3) - T198 a
search through everything (section J further down).

**The owner, 14 October 2026 (evening) - the direction and three new tasks:**
- **T125 is the way ahead**: "what we have to do is a carry onto an Android kernel - it takes us on, and we take over
  the system and its resources." (NinuxOS on a telephone, over the telephone's own Linux kernel.)
  **The telephone (15 Oct)**: the owner's Sony Ericsson Xperia PLAY R800i - Snapdragon MSM8255 (1 GHz, one core, ARMv7-A,
  32 bits), 512 MB, Android 2.3.4, build 4.0.2.A.0.84, kernel `2.6.32.9-perf SEMCUser@SEMCHost #1` (Sony's own - not
  changed), **bootloader already unlocked** (by the one before him). The way: our boot.img - Sony's kernel and our init,
  no Android at all; NinuxOS draws into /dev/graphics/fb0 and reads /dev/input. `fastboot boot` first (nothing written).
  **v3.2.27, the first step**: pyton/many/arm.py `armlinux` - the A32 back as a program of Linux (svc #0; sys(N, a, b, c)
  and sys6 in the language; a letter out = write(1, ...); the end = exit); a test program compiles to a 1724-byte ARM
  ELF. **Run (v3.2.27)**: a Debian armhf kernel (Linux 6.1, the owner allowed the download) in qemu-system-arm starts
  our program as its first and only one - "NinuxOS on Linux ARM - the carry, step one" (Linux maps a program's file by
  pages: base.elf(paged=True) for armlinux). **The screen**: pyton/examples/carry/screen.py opens /dev/fb0 (or
  /dev/graphics/fb0), asks its size and colours (ioctl), maps its memory (mmap2), draws NINUXOS / CARRY, pans (msm_fb
  shows nothing without it), never ends; in QEMU a 480 x 854 screen (simple-framebuffer) - seen: build/carry/screen.png.
  **tools/carry.py**: initramfs / qemu / screen / kernel (the zImage out of a boot.img, a Sony kernel.elf or kernel.sin)
  / bootimg (Sony's ELF form and Android's). **v3.2.28**: Sony's kernel found - R800i_4.0.2.A.0.69_World.ftf (androidfilehost, the
  owner allowed it): its kernel.sin holds `Linux version 2.6.32.9-perf (SEMCUser@SEMCHost) #1` - the owner's string;
  msm_fb in it, no fbcon. Sony's own layout copied: the kernel at 0x00208000 from offset 0x1000, the ramdisk (gzip) at
  0x01000000; build/carry/ninux_play.elf / .img (kept off git). screen.py turns the backlight on itself (sysfs,
  lcd-backlight) and unblanks the screen. **tools/fastboot.py**: our own fastboot over WinUSB (Sony's driver is gone,
  edited it breaks Google's signature on Windows 11): Zadig puts WinUSB on the telephone (phone/zadig-2.9.exe, signed by
  Akeo), our fastboot finds it by Sony's USB ID and the GUID the driver gave - devices / getvar / boot, no flash.
  **Waits for the owner**: fastboot mode (the Search key held while the cable goes in, blue light), Zadig, then
  `python tools/fastboot.py boot build/carry/ninux_play.elf`. Not tried:
  16-bit screens (the code is there), the keys (/dev/input), the seed and the full PyTon over armlinux.
- [ ] **T135. `update` without a reinstall; an update touches only what changed.** "On `update GO` / `update FORCE` the
  Sentinel sometimes gets in the way and a full reinstall over it is needed - so a key should be made for it, it is
  updated and knows the new Sentinel is genuine; perhaps: it updates, restarts by itself, and the update goes on in a
  second phase." And: "it seems to update many things that have nothing to do with what we improved - there may be
  inner dependencies; I expect only what we worked on to be updated - call it fragmentation of the design with
  dependencies; best to try removing modules one by one and see whether anything else is touched; one module of the
  system changed should not touch everything else, or where it must, be made so that they fit - a standard where the
  dependencies cannot be avoided." [To read first: how `update` decides what to write and how the Sentinel's list is
  checked against the new kernel.]
  **Found (v3.2.22)**: one reason the update touched everything - every program compiled by py2asm carried the
  system's version in its META (`made: py2asm (v3.2.19)`): Chess of v3.2.19 and of v3.2.20 differed in 2 bytes and in
  nothing else, and so did all 41 programs, though only Desk2 and Help had changed. Now `made` carries the compiler's
  own fingerprint (`py2asm (compiler d81ff0d6)`): an object changes only when its source or the compiler changes.
  The kernel still has the version in its texts (it is one piece; it changes with every version). **Next**: `update`
  is in the suit k_tools (kernel/suits/Tools.kasm, read back from v2.9.59 - much of it "not read yet"): read how it
  picks what to write and where the Sentinel refuses; then the owner's two phases (the Sentinel and the kernel first,
  a restart, then the objects) and a key the old Sentinel knows the new one by.
- [ ] **T136. vDNA: the system as a string - a constructor instead of image files.** The owner's idea in full in
  docs/VDNA.md: a constructor that starts first (before the kernel, or as one with it) and weaves files and functions
  from one thread of symbols - construct, deconstruct, autoconstruct, autoseed; the kernel seeded back into its DNA at
  every shutdown; a function constructed only when it is called, so the kernel never lies whole anywhere to be copied
  or scraped out; updates and patches as a strain of DNA, not packages. To talk through before anything is written.
  **The owner's answers (14 Oct)**: the demo is https://github.com/luskos/vDNA/tree/main/vDNA; both first steps (the
  strain for updates and the constructor before the kernel) - "if both are options, both"; the thread signed with the
  build's key (updates come for every machine; one per machine is a hard complication).
  **v3.2.24, step 1 in Python (tools/vdna.py)**: deconstruct (an object or the kernel -> a gene: a list of pieces
  cut by their content), the bakery (every piece once), strain (OLD.img -> NEW.img: only the genes whose hash
  changed and the pieces OLD does not have, signed with the build's key), construct (the signature checked, every
  gene grown and its SHA-256 checked, written in the place of its object). Proved: the cabinet of v3.2.23 is 162 genes,
  7.3 MB; the bakery 6.1 MB, packed 2.78 MB (38 %). The strain v3.2.22 -> v3.2.23 is 134 KB of text (the image: 79 MB)
  and holds exactly what changed - the kernel (its version text), desk2, npad, diskmap, the Sentinel's list; OLD +
  the strain = every object and the kernel of NEW byte for byte; a strain changed by one letter is refused.
  **Next, step 1 in NinuxOS**: `update` takes a strain (read how k_tools' update writes an object; the signature
  checked with the kernel's own ed25519 - the Sentinel's - not in PyTon, whose numbers are 63 bits).
  **v3.2.26, step 3 - a strain applied inside NinuxOS, in the owner's two phases (seen in QEMU)**: `strain NAME`; the
  kernel runs the object strain (apps/Construct.asmo) and gives it four new services (hw 26 - 29: a whole object
  written by name, the strain's signature checked with the build's key, the kernel's sectors written, where an object
  lies) - 26 and 28 do nothing until 27 has passed in the same run. Test: image A, and B = A with the version 3.2.99
  and Notifier changed; the strain A -> B (4 genes: the kernel, the Sentinel's list, diskmap, notifier; 245 KB) put
  into A; `strain s1`: signature checked, the kernel and the Sentinel's list written; restart: the system starts on
  the new kernel (v3.2.99); `strain`: diskmap and notifier written; a third start: "151 system objects checked - all
  genuine". Every object of B is in the system byte for byte (but for the drawers' tables and the machine's own
  objects), and the kernel. A strain made for another system (a piece it takes from the machine is not as it was)
  is refused before anything is written. **Open**: the map of the disk still says the texts (the locked sources,
  11 MB, enciphered anew by every build) are not as the build left them - strains do not carry them: carry them
  (11 MB each time) or leave them out of the map's check - the owner's choice. Under QEMU's emulation a strain of
  245 KB takes some minutes (PyTon unpacks and hashes the kernel a byte at a time).
- [x] **T137. [v3.2.70: done as the Deskoff desktop - run, start beside, sys, keep, autorun; to come: Python packages as portware (`import`)] deskoff: the console as a mode of its own that runs scripts and keeps them running.** The owner (14 Oct):
  "the aim of the console, as I see it: Python packages ported - say I want to run a trading bot, as you saw in our
  talks - load the packages it needs through Python; and if the device is not switched off, the console works in a
  deskoff mode - a console mode that always runs with the start if set so: after a restart it starts straight away
  with given values from a bat-like file, or a context function puts it there, so it starts by itself. It runs as
  Python scripts run, but no changing paths all the time and writing different things for different Pythons
  (python3 -m script, python -m script, python script.py) - none of that. To see the application and load it full
  screen, you go into deskoff, where the whole desktop is in fact a cmd - not in the kernel, of course: high up, like
  the desktop, but a kind of background mode one may keep. That is exactly what I need: to start a bot on a mobile
  device that is always with me and always runs in the background, does not complain, and I know that when I
  restart it the script starts by itself at once. And so we can add the traditional `import`." [Pieces there: the
  shell; programs started by name; PyTon's `from X import` (only the libraries of pyton/ - a Python package is not
  PyTon: T54-like porting); the start already runs the desk by itself (T15) - deskoff would be the same seat for a
  console program with an autostart list; T125 for the telephone.]
- [x] **T138. [v3.2.67: done as the vault beside the object - see the v3.2.67 entry for why not inside its bytes] Auth in the ASMO object itself (with T130).** The owner (14 Oct): "a new version of ASMO objects that
  holds Auth: an application that needs, say, an API authentication with a name and a password - it is entered once,
  and it authenticates itself wherever it must, with what it must, because Auth are special extra data that are
  asked for, written once, you have them always, asked automatically; and a field for a serial key you fill in, and
  so you are legitimate to any server. And a serial key of a paid application from one machine cannot work on
  another machine, because they can be a pair, and the server checks whether the application is registered with
  that key on that particular machine." [The machine has its own identity and key already (`whoami`, ed25519 made at
  the first start): a serial bound to it = the server signs (serial, machine's public key); the object keeps it in an
  Auth part only the system opens.] **The owner, later (14 Oct)**: "not only a serial key and the machine - API keys
  too, instead of a system registry: they stay in the program under Auth, instead of making you type passwords and
  type them again; once Auth is entered right, it can be locked - or even not: it is not in your interest to change
  it - but it can be changed, say after the administrator's password is asked: they are sensitive data and someone
  could use them."
- **T137, the owner (14 Oct)**: "when we speak of packages here, we mean portware - the same functions, but running
  under our system, perhaps a little different in their nature."
- [ ] **T139. The bakery: what repeats in the objects kept once (with T136).** The owner (14 Oct): "perhaps we need a
  system object: much of the templates that are ASMO may repeat as configurations on the disk - the same text, the same
  substance at the same places in the file; a sys bakery could watch for that and, if they repeat, reference them
  somewhere - the template object made a skeleton; parts of an object in memory may be repetition after repetition,
  filled in dynamically so as not to fill the disk for nothing - the dough of the file, with the same signature on
  the disk and in memory, referenced by a template loaded once in memory and on the disk and copied where it is
  needed at the start. Check this!" **Checked (build/work/bakery_measure.py, the cabinet of v3.2.23)**: 161 objects,
  7.08 MB; cut into pieces by their content (so the same bytes give the same piece wherever they lie), 1.2 MB occur
  more than once: 258 KB of it zeros (padding), 940 KB real bytes - above all the runtime and prelude every PyTon
  program carries (about 33 KB each: Libtry is 40 KB, its own code a few) and the 13 planned programs made from one
  template. Kept once, the cabinet is 17 % smaller; in memory each running program carries its own copy of the
  runtime too. **The form**: a vDNA gene is a list of pieces by their hash; the pieces lie once, in the bakery; a
  strain carries only the pieces the machine does not have yet.

- [ ] **T145. Other file systems on external memory - a MUST, for the PC's Files too (the owner, 1 December 2026).**
  "exFAT support, NTFS support and NinuxOS's native database support for external memory - this is something even
  the file manager on the desktop version can have, so in its todo support for other file systems of external
  memory is a must." What is to be done, the same code for both (PyTon, one module, built for x86-64 and for ARM):
  (a) exFAT read (boot sector, FAT, allocation bitmap, directory entry sets with their checksums, long names in
  UTF-16), then write (with the bitmap and the checksums kept right); (b) FAT32 / FAT16 read and write (cards and
  sticks up to 32 GB); (c) NTFS read (MFT, runs, resident / non-resident data) - write only later and carefully;
  (d) the native NinuxOS cabinet + database (docs/BAZA.md) on a partition of a card or stick, the same bytes on the
  PC and the phone; (e) Files on the PC and on the phone browse all of them alike. *Done: (a) exFAT read on the
  phone (M0.9.30 - pyton/examples/carry/phone.py, xinit / xreaddir / xopen).* Found so far (the phone's
  M0.8.02): the owner's 125 GB card, one exFAT partition from sector 32768 (its first four bytes odd: "RRaA").
  *On the desktop (found 2 December 2026)*: reading is there since v3.0.67 - `files` reads FAT32 itself and hands NTFS,
  exFAT, ext and FAT12/16 to the object lolz (seen again in QEMU on test/lolz/exfat.img: the folders, a long name, a
  Cyrillic one). Tried for (e), Explorer walking the stick by asking the shell (shell_ask "files", "files cd #N"):
  `usb on` comes back, but what lolz says while the desk runs is not in the answer (it goes to the log) - so a program
  of the desk cannot list a stick yet. To be done first: lolz's listing kept where a program can read it (or the
  capture of the shell's letters followed into hw_call), then Explorer's "USB stick" row (written once, set aside).

- [x] **T143. Scripts of many commands: `*command *command *command` (the owner, 1 December 2026; for later).** "running
  multiple commands one after another for CMD scripts ... it's simple copy paste text into console or run from a file with
  multiple commands, but separation is by line of execution, *command *command *command, executing in sequential manner
  when copy pasting - when 1 command is done the next starts, it halts until then - on * (STAR), that's the command
  delimiter; that's how you can make it do sequential work fast instead of copy pasting one liners or writing them by
  hand." What is to be done:
  - The star `*` at the start of a command is the delimiter: a line (pasted, typed, or a file) is cut at every `*` into
    commands; empty pieces are skipped; a `*` inside quotes is a letter, not a cut.
  - The commands run ONE AFTER ANOTHER: the next starts only when the one before has ENDED (a program run: when it
    returns; `sys LINE`: when the kernel's answer is there; `wait N`: after N seconds). Nothing runs side by side unless
    the command itself is `start NAME`.
  - Where: Deskoff (as the desktop and in its window) and CMD on the desktop (Desk2's console) - the same cutter in both.
    Pasting a text of many lines works too: every line is cut the same way, the lines in order.
  - From a file: `run FILE` (or `FILE` alone) when FILE is a text, not a program - its lines and stars are carried out the
    same way (a .ncmd or any text object; the autorun text of Deskoff becomes just such a file).
  - On an error the rest stops and the console says which command failed (`*` scripts are for work done in order - a
    failed step must not let the next ones run on a wrong state); ESC stops the rest too.
  - Shown as it goes: `[2/5] run marscraft` before each command, so the screen tells where the script is.

- [ ] **T144. To try on the Y520, for later: the key flow of v3.2.71 / v3.2.72 from a fresh stick (the owner, 1 December 2026:
  "write for later testing of this, half-assing it through an already installed version doesn't run alright").** The
  map, in this order, with nothing done on top of an older install:
  1. Write a NEW stick with v3.2.72 or later (Puffus.exe) - not an update of the stick used before. Boot the Y520 from it
     (F12, the stick). The start must say the version.
  2. `key disks` - every disk but the stick: its number, its size, and whether it HOLDS A NINUXOS SYSTEM or the data.
     Write down the number of the internal SSD (it should say it holds a system: the earlier install).
  3. `key make` (only if the data is not locked yet - `key` alone says) - choose the PIN, WRITE DOWN THE RECOVERY CODE.
  4. `key place N ERASE` (N = the SSD) - the system on the SSD is wiped (its first 80 MB and last 33 MB), the locked data
     placed at sector 2048. It must say so; `key disks` again: the SSD now holds the data, no system.
  5. Take the stick out, restart: the Y520 must start NOTHING from the SSD (no NinuxOS - "no bootable device" or the BIOS).
  6. The stick back in, start: `key open` + the PIN -> master mode (the data on the SSD is opened and used).
  7. Another stick (a second v3.2.72 stick, no key on it): it must start in GUEST mode - the SSD's data stays shut.
  8. `key recover` on that other stick with the recovery code -> it becomes the key (master mode with it).
  What to tell back: each step's words on the screen (a photo is enough), and where it differs from the above.

- [ ] **T140. [v3.2.68: step 1 - the data locked to the stick + PIN, a recovery code; v3.2.71: step 2 - the data on the machine's disk, master / guest mode; left: (c) - (f), the whole disk] The key: NinuxOS lives on the stick, the machine keeps only data (the owner, 30 November 2026 - an architectural
      turn, for after the GPU path).** The owner's words, in short: the system is a key, like a car's - a pen drive (later
      perhaps a device of its own, NFC to say who you are) that the machine starts from; nothing of the system is ever put on
      the machine's disks. The disks hold only data - cabinets and the database, no file system - bound to the key: without
      it the machine is an empty shell and its disks unreadable; with it the system runs from memory until the power goes.
      Lose or break the key: the programs are lost, not the data - make a new key, set it up, go on. Programs are installed
      onto the key. A guest's key (a cousin reading his mail) starts the machine too, with the machine's processor and
      screen but not its data: the disk opens only to a key signed by the master key. Unlocking where the key alone is not
      enough: something the owner has (passport / ID) or where the machine is (GPS - home).
      What NinuxOS has for it already: it starts from a stick and runs from memory; the cabinet and the database's place
      are its own formats; the Sentinel and Ed25519 signatures (the build's key) to say who signed what; the backup pool.
      **Claude's notes (to weigh, not decided):**
      1. *Encryption is what keeps the disk safe, and its key must not live only on the stick* - else losing the stick
         loses the data too, the opposite of the aim. Usual shape: the data is encrypted with a data key (AES-256-XTS or
         ChaCha20 for sectors); the data key is kept on the disk wrapped by the key's secret AND by a recovery code printed
         on paper (or a second master key in a drawer). A new key is then made by unwrapping with the recovery code.
      2. *A stick can be copied*: a secret kept as a file on it is only as safe as the stick in the pocket. Better: a
         passphrase or PIN with it (two things: what you have + what you know), and later a secure element (a chip that
         signs but never gives its key out - a smart card, a YubiKey-like device; NFC fits here well).
      3. *NFC is for saying who you are, not for loading*: it carries a few hundred kbit/s - the system comes from USB
         (or a card), the NFC tap unlocks it.
      4. *"Nothing to hack while it is off" is true of the disks, but not of the machine's firmware* (UEFI, the management
         engine): someone with the machine for an hour could change it to catch the key next time. So the key should check
         what it starts on (measured start: the TPM's records, or at least a sum of the firmware it can see), and the
         running system is attacked as any other while it runs (the network, what it opens) - the key does not change that.
      5. *GPS*: easy to fake and weak indoors, and most laptops have none - good as one more condition, not as the only one.
      6. *Guest keys*: the guest's system has its own place (a cache in memory, or a guest area of its own on the disk,
         encrypted with the guest's key); the owner's data stays sealed - the disk's header says which keys may open what.
      7. Known relatives to learn from: live sticks (Tails), ChromeOS's verified start, disk encryption bound to a token
         (LUKS with a FIDO2 / smart-card key). None is a functional-object system that keeps only data on the machine.
      **Steps when it is begun:** (a) key mode - NinuxOS never installs, the internal disk gets a NinuxOS data volume (its
      header, the cabinet, the database); (b) the data key, wrapped by the key + PIN and by a recovery code; sectors
      encrypted; (c) the master key signs guest keys, the disk's header lists who may open what; (d) programs installed onto
      the key; (e) a secure element / NFC; (f) the extra conditions (ID, place).
      **v3.4.42 (weighed, the owner: "go on with T140"):** (d) is how it is already - since step 2 only the data
      lives on the machine's disk; the cabinet with every program stays on the stick, and what is added (`files get`,
      a build) goes there. (c) is a job of its own in kernel/Key.kasm (1400 lines): a guest area on the disk under
      its own data key, the volume's head listing the keys signed by the master's (Ed25519, as the Sentinel's list)
      - to be done in one piece, with a QEMU test of its own. (e) and (f) need hardware NinuxOS has no driver for
      (an NFC reader or a smart card; a GPS) - they wait for it.

- [ ] **T142. The GPU path, what is left for later (the owner, 1 December 2026: "we have acceleration, this was the
      main thing ... 1-4 left for later in todo").** Where it stands: v3.2.66 - the guest on a core of its own (`guest
      start`), nxgpu on the GTX 1050 Ti, the `gpu` library (models kept on the card, a free eye, fog), Gpu3d and
      MarsCraft seen working on the Y520. Left, in the order Claude proposed:
      1. *Textures*: pictures on the faces (rock, dust, layered stone for MarsCraft), for every program by pyton/gpu.ptn
         (a TEXTURE command: a picture sent once and kept, like a model; corners get u, v).
      2. *Frames without the kernel's copy*: nxgpu writes the picture straight into the program's own picture (its
         pages lent to the guest by EPT for the time it runs), not into the guest's memory for the kernel to copy.
      3. *The GPU ready by itself*: a setting that starts the guest at boot (`guest start` after the desk is up), so a
         program finds the GPU without the shell; `guest vbios` once, kept.
      4. *MarsCraft grows* (T102, the owner says what it is): the world kept and loaded, the mouse to look, a bigger
         world loaded piece by piece as one walks, more kinds of blocks.
      Later still: NVIDIA's own driver (580: the owner downloads the .run; room on the stick), the desk's windows
      composed on the GPU (on the Y520 the screen hangs on the Intel side, so it gains less than it sounds).

## What the system is for - read this first

`docs/OPISANIE.md` (in Bulgarian, v3.0.40): the aim, the five ideas it stands on, META, how it
differs from other systems, its strengths and weaknesses said plainly, what is new in it, the
open questions and the order towards a finished system. Everything below serves that.

From the owner's account of 11 October 2026, not in the list before:
- [ ] **Dock** and **pin**: what a machine shares stands in its Dock, one socket open to it and
      nothing else of the machine seen or listed; found by a pin, not an address or a domain.
- [ ] **The health of the cabinet** watched by algorithms (the owner: on Fibonacci) - what they
      watch is to be decided.
- [ ] **META's worlds**: photon maps - blocks worked out beforehand, loaded like video
      ("3D-avi"); colour with more dimensions than ARGB (time, variation, volume ...); cheap
      pixel shaders over them; collision as a UV map, detailed only in the sphere of a moving
      thing; players joined peer to peer sharing the rendering.
- [ ] **META, local or global** (the owner, 11 October 2026): a world on one's own machine,
      or worlds with servers and gates between them. **Games are not installed - their objects
      are streamed**: a game made or ported for Ninux starts META, its icon stands there, and
      when chosen the server streams GameManager, SceneManager, LoginScreen, then the assets
      of each scene as objects when they are needed; the laws of physics one object, the
      lights another; the game's interface may be HTML + CSS. An object in META works as a
      program of the desktop does - sockets run when something happens - so a game is made the
      way a program is. To decide: servers beside peer-to-peer rendering; what stays on the
      machine after play; how a gate leads from world to world.
- [ ] **The supercluster** (the owner, 11 October 2026): the whole ecosystem one cluster made of
      local clusters, every machine a node; each gives some per cent of its processor and a
      share of its disk to a common pool that NET and META live on; one intelligence may run
      on it and serve everyone. How (Claude, `docs/OPISANIE.md` part 3a): pin = the print of a
      machine's key and a spread table to find machines and blocks; blocks named by their
      SHA-256, kept several times, in a reserved part of the disk like the backup pool; work
      cut into pieces sent as parcels, each done twice and compared. Fits what can wait
      (baking photon maps), not a frame of a game across the internet. 10 petaflops is about a
      million machines at 5%. Answering with a model spread over nodes can be done; training a
      large one on processors over home links is the weak place.
- [ ] **pow-spc and the cache** (the owner, 11 October 2026): a least share everyone gives; above
      it a trade - space given earns processor time, processor time earns space - the pair
      power-space as the measure. Content lives in caches: a page visited is kept, what many
      see many have; a SEED machine for each content; the holders indexed; under a threshold
      the system seeds it elsewhere by itself, as torrents do. Claude's notes (OPISANIE 3a):
      what is given must be checkable (ask for a piece; compute twice); pin = bookmark = keeping
      a copy; "left on one machine" must not mean "cut off" (everything new begins on one);
      receipts between two machines may do instead of a chain all carry; the list of holders
      must not tell who read what.
- [ ] **The fair trade** (the owner, 11 October 2026): cheating is stopped as a blockchain does
      it - blocks of information are verified; people offer information for processor time;
      time is spent, information is not, but it loses worth as it loses relevance or leaves
      the disks. The point: everyone is paid for what they give, where today corporations
      take it for nothing. Claude: a chain proves what a block is and who gave what, not that
      it is still kept or rightly computed - the checks stay and the chain records them; what
      is truly scarce is making a thing first and keeping it at hand.
- [ ] **Every architecture**: a version for whatever metal it is to run on; py2asm with a back
      end a machine. And more dialects (ruby2asm ...).

- [ ] **Trainman - the conductor of memory** (begun in v3.0.92, see below; the owner, 11 October 2026; the name from the
      Matrix: nobody gets in or out without him). The whole memory of the machine is taken at the
      start; there is no free memory, only banks the conductor has given to somebody; every bank
      begins and ends with a mark, so that memory is one format that can be walked from end to end.
      The aim: nothing can be put into the machine from outside (no code injected). Worked out in
      the conversation, Claude's notes:
      - *A full bag does not stop it by itself*: who injects code does not look for an empty
        place, he writes over what is already there, or the system itself lets him in (`load`).
        What stops it is three rules of the conductor: (1) everyone writes only in his own bank;
        (2) a bank is written to or carried out, never both; (3) only the conductor brings code in,
        checks it, and locks its bank. Taking all the memory is what makes the rules keepable:
        every byte has an owner and a kind, and nothing is nobody's.
      - *The marks* do not stop an enemy (who can write, can write a mark); they catch mistakes
        (a program that ran over its bank crushed its end) and make memory describe itself: a bank
        in memory and an object in the cabinet one form, `view` of the whole machine, saving as
        copying. One letter is too little for a mark; a head with kind, length, owner, seal.
        Filling 32 GB at every start costs seconds: mark the heads, clear a bank when it is given.
      - *When a passenger gets off*: by the ticket the bank was given with - to the end of the
        call (as objects have now), to the end of the program, until the owner gives it back, for
        good (an object of the cabinet). The owner leaves - all his banks leave. A bank is handed
        over, not shared. A bank that left is cleared before the next takes it. So memory cannot
        leak: no bank is nobody's.
      - *The collector is the program's own* (the owner): inside its bank a program tidies as it
        knows best - none, by pieces that die together, the general one, or its own - chosen when
        it is compiled and carried by the object like the rest. The conductor knows nothing of
        collectors; a fault in one stays in its bank.
      - *The conductor made once and left alone* (the owner): a few words that never change (give
        a bank, take it back, hand it over, lock it as code, say whose it is); what is decided -
        how much one may take, the kinds of tickets, who may bring code - a table beside it. In
        low PyTon, so the same on every machine and tried like the seed; small enough to be tried
        in every combination.
      - **Open, the owner is thinking**: the relay (the second way in: a program fooled through
        what it is handed); who decides what code comes in (Claude: the conductor compiling from
        the text of the full PyTon is the strongest and works on every machine, a signature for
        what must come as bytes - both); what in the place of a plain ceiling for a passenger
        (Claude: the conductor's own reserve that is never given, and a share of what is left
        rather than a fixed number); drivers; machines with no protection in the processor (the
        owner: a software patch for the AVR - Claude: an AVR cannot take code into its memory at
        all, so only the walls between data are missing there, and those the language keeps);
        what walls do not stop - timing, the cache, a hand on the machine (the owner: encryption
        perhaps).
      - Where things stand: the seed has none of this (one memory, `load` takes code from
        anybody); the x86 kernel has page tables and the Sentinel.

## The owner's list of 11 October 2026 (evening) - one task for each thing he named

The owner: "all this goes into TODO"; and, after seeing it written short: "before we begin, for each of the things I
explained I shall tell you what we do." So every thing is a task of its own here, with a number to call it by. None is
begun unless it says so. The order of the large pieces: the two faults of the desk; the desk first at the start;
languages; NET; Blender. Claude's notes stand in square brackets.


### P. First now (the owner, 11 October 2026, night)

The owner: "pull everything back - what I write here now has priority, the other things are numbered further back;
the formats and the rest we shall think of later." So these three stand before the whole list below.

- [x] **T91. Room in the kernel: out into suits** - the owner: "then move things into suits". The kernel has 480 sectors
  on the disk (the cabinet's table stands right after it). [v3.1.04: begun - the reader of AML (`acpi devices`) lives in
  the suit k_tools; 1904 bytes back. v3.1.05: `parts` too - 6920 free. Next that are words of the shell and nothing the kernel stands on:
  `lolz P` (v3.0.49), `install N FREE` (v3.0.79), the keyboard on the screen (v3.0.23), `tasks`
  (v3.0.19). k_tools has 4.7 KB of room left in its place, k_net 82 KB: the next ones want a suit of their own or k_net's place.
  4 December 2026: the kernel is 176875 bytes of its 245760 (480 sectors) - 68 KB free, so room no longer presses;
  what is left of T91 is the other half of its reason: every word that need not run in ring 0 is a door less below
  the floors. Next by that measure: `keyboard` (v3.0.23, 329 lines) and the split screen (v3.0.32).] [v3.4.33: closed (the owner, 5 December 2026:
  "no, leave it"). A suit is ring 0 too (loaded at 0x30000 with the kernel's rights), so moving into one frees room,
  not a door - and room no longer presses. `keyboard` out of ring 0 would need the kernel to let a program put keys
  into another's input - a new, worse door (T79); the desk has Keys, a program, already. The split screen is the
  multiplexer's own drawing of the screen. Both stay in the kernel.]
- [ ] **T92. Kernels for the GPU written in PyTon** - the owner read of NVIDIA's CUTLASS in Python ("high velocity GPU
  kernel authoring") and asks whether it can help us. [Claude: the tool itself cannot - it needs NVIDIA's driver and
  CUDA under it, and a "kernel" there is a function that runs on the graphics chip, not a system's kernel. Its idea is
  ours already: the function is written in Python and compiled, not interpreted (py2asm does that for the processor).
  What it would take here: a back of pyton/many for a graphics chip's own instructions, and a way to hand the chip the
  code - which is the hard part, no maker says how. The open roads: Intel's and AMD's chips through what Mesa
  documents; SPIR-V as the form to compile to.] The owner, later that night: "the built-in one; the Y520" (his
  machine for trying: a Lenovo Y520 - by its model an Intel HD Graphics 630, ninth generation, beside a GTX 1050 Ti;
  not read from the machine itself). [So: Intel's ninth generation first. Steps: (1) the kernel finds the chip on the PCI
  bus, maps its registers, wakes it and says what it is - a word of the shell, to be seen on the Y520; (2) a back of
  pyton/many for the instructions of its execution units; (3) the chip handed a batch that runs such a function over a
  row of memory (the path Intel calls GPGPU walker), and the result compared with the processor's. The NVIDIA chip: not
  without its maker's driver. v3.1.06: the first half of step 1 - the word `chips` reads the bus and says what is
  there; to be run on the Y520.] **v3.1.11, seen on the Y520: the chip carried out a command of ours through the old ring
  (`chips ring`). Next: a first kernel for its execution units.** **The owner ran it on the Y520 (v3.1.06, so the system starts there with `work_start`)**:
  "8086:591B, Intel's, built into the processor; registers at 0xB00000000, window of memory at 0xA00000000; ninth
  generation, Kaby Lake; memory the firmware kept: 32 MB" (typed by hand: whether the addresses have eight or nine
  digits - below or above 4 GB - is to be asked; the owner: "with seven noughts at the end" - 0xB0000000 and 0xA0000000,
  below 4 GB; and no NVIDIA line). [So: HD Graphics 630, 24 execution units. Next: its registers mapped
  and read (nothing written): is it awake, which engines it has; then the chip woken.]
- [ ] **T93. Processing in memory with virtual circuits (the owner's idea)** - real PIM builds circuits into the memory
  chips beside the cells. The owner: make the circuits virtual, straight in memory: a circuit is a sketch with elements
  on it; a bank holds an array with the links of the circuit; when an element at the end of a chain has to work, a
  system controller does what that element does and puts the result into the nest of memory where the virtual chip
  stands, and the chain goes on. "We have the conductor already; if need be we shall make a tram driver (Vatman) in
  memory for PIM." [Claude, said to the owner: it can be made, and Trainman's banks are the right ground - a circuit as
  a bank of the kind "circuit", elements as lines (what it does, where its inputs come from, where its result goes), the
  Vatman as the one that walks the chain. What it does not give by itself is the speed of real PIM: there the gain is
  that data never leaves the chip; here the processor still does every element's work. What it does give: one form in
  which a computation is data in memory, not code - checked by the conductor, run by anything (the processor now, many
  cores, a graphics chip (T92), a real PIM or FPGA later), and whole rows worked at once with the processor's wide
  instructions. v3.1.05: the first step is made - kernel/seed/Vatman.asmo, the seed's word `vatman`, tried on the
  machines of the seed.]

- [ ] **T94. How much work and how much current an instance has used (the owner, 11 October 2026)** - "a program that
  follows how much current went through the machine while the instance works; or, with Tuner, how many MHz we have
  spent - MHz per second for the processor - so we know how much work was done; roughly will do: how the processor
  worked, and the average of the disks and the memory." [Claude: on Intel's processors it need not be a guess for the
  processor - it counts its own energy (RAPL: the registers 0x606, 0x611 for the whole package, 0x639 cores, 0x641
  graphics, 0x619 memory on some) and its own work (0xE7 / 0xE8: cycles at the speed it truly ran; the fixed counter
  of instructions carried out). Read at the start and at intervals by the suit k_tuner (ring 0), kept per program by
  the multiplexer at every turn. Disks, screen and the rest: an average from a small table, said as an estimate. A word
  `work` and a panel of Tuner: joules and watt-hours since the start, cycles and instructions, per program. QEMU has no
  such counters: to be seen on the Y520 only. v3.1.06: the word `work` is written - the whole machine since the start;
  per program and the panel in Tuner are left.]
- [ ] **T95. Floors and a lift that only goes up (the owner, 11 October 2026)** - "the most needed of protection on floor
  -1; an empty floor 0; secondary kernel functions we may expose on floor 1; and so on, the desk with its programs on
  the last floor. If something gets on the lift from the desk downward it can never reach floor -1, because the lift
  only runs from there upward. The task of floor 0 is protection: if something uses the lift to go down it goes off at
  once with a RSOD - with random values, or with the test RSOD, so that what the trouble was cannot be learnt."
  The owner, later: "the idea is the greatest protection against breaking in through the desk downward. The ground
  floor lets through only from the cellar upward - what comes up through 0 comes from the kernel that must be
  guarded. If somebody from the desk tries to go down he cannot pass floor 0: that floor only waits for somebody
  from above to come down and stops the system at once. It need not be a RSOD - better the machine simply goes
  out; a RSOD is too much for the one who breaks in. The RSOD was meant as a mask."
  [Claude: it fits what the processor gives. Floor -1 (the keys, the Sentinel's list, the page tables, the conductor's
  rules) is in no table of pages that is in force while a floor above runs, and has no door that can be called: it
  runs only on its own beat - the clock's interrupt and the start - looks at the floors above and goes back. Floor 0
  is memory that is mapped for nobody, on both sides of it: any reach into it, from above or by a wild pointer, is a
  fault the processor itself raises, and the answer is: the machine goes out, saying nothing. Floor 1 is the table of functions programs
  call today; the top floor is ring 3. One thing to add: the true reason of the red screen is written by floor -1 into
  the log that cannot be rewritten, for the owner alone - the screen lies to the one who caused it, not to the one who
  owns the machine. Joins T69, T70, T74, T75.]
- [ ] **T96. Vatman made fast (the owner: "the aim is to raise performance with it - will it? how much?")** [Claude,
  said to the owner: not for elements worked one at a time - that is slower than compiled code, many times. It can
  for whole rows: (1) rows worked with the processor's wide instructions (256 bits at once); (2) rows split among the
  cores; (3) a circuit that passed the check turned into machine code by the controller, so its elements cost what
  compiled code costs; (4) rows handed to the graphics chip (T92). What to expect is to be measured, not promised: a
  word that drives the same row work by plain PyTon, by Vatman as it is and by each of these, and says the times.
  v3.1.06: measured - test/vatman/RESULTS.md. Worth making, in this order: a checked circuit turned into machine
  code (13 times); rows cut to the size of the caches and given to the cores (4 times); wide instructions inside
  that (up to 2.8 times). For rows far larger than the caches nothing helps: the memory is the limit.]
  The owner then: "can we think up instructions of our own, an extension of the assembly as it were - parallel work,
  3D, 4D ...? If triangles are not its strength, what can 3D that goes through Vatman work with?" [Claude: a kind of
  element is an instruction of our own - the controller carries it out with the best the processor at hand has, and
  another processor carries out the same circuit with its best. Kinds worth having: rows of fractions (add, multiply,
  multiply-and-add); vectors of 3 and 4 and a 4 x 4 matrix over a whole row of points; compare and choose over rows
  (masks); a row looked up in a table; a row brought down to one value (sum, least, greatest, count of bits); shifts.
  What 3D it suits: everything that is one formula over many points or dots - the turning of all points of a body,
  what is done to every dot of a picture (mixing, see-through, colour), distance fields and rays marched dot by dot,
  voxels, particles, clouds of points, the owner's own wave-front rendering. A circuit worked for every dot of a
  picture is a shader: so the circuit is also the form kernels for the graphics chip are compiled from (T92) - PyTon
  to a circuit, the circuit to the processor's code or to the chip's. And one circuit with words in its inputs is 64
  circuits at once (256 with wide instructions): where many of the same are wanted, that is a gain plain code has not.]

- [ ] **T97. The 3D engine and Vatman's own instructions (the owner, 11 October 2026, night)** - "our own instructions
  can be made for the graphics chip? Instead of triangles can we reckon pyramids? circles? three circles instead of
  three triangles - three spherical surfaces, the space between them averaged ... what shall we think up that works?
  Vatman should do well with AI things, there the work is matrices. Our 3D engine is to be photon-oriented anyway, the
  shaders per dot, cheap, but working in many layers for the effects we need. A normal colour is ARGB - OUR format:
  ARGBTWXH..., as many levels as needed, all after the first four programmable; T for time, time-based things."
  [Claude, as said to the owner:
  *Shapes instead of triangles.* A body made of round shapes whose space between is averaged is a known thing and a
  good one: every shape is a formula that says how far a point is from it (a sphere: one subtraction and a root; a
  pyramid or any body with flat sides: the greatest of a few planes), two shapes are joined by a smooth "least of the
  two", and the picture is made by sending a ray for every dot and stepping along it until the distance is nought.
  No triangles anywhere, round things are truly round, and it is one formula for every dot - what Vatman and a
  graphics chip are best at. The other known way with round shapes: thousands of soft, see-through blobs laid over
  one another in order. Both suit a photon-oriented engine, because both follow rays.
  *The colour of our own.* Every level a row of its own: a row of A, of R, of G, of B, of T (time), of W, X, H ... -
  not the levels of one dot side by side. Then a shader is a circuit whose inputs are those rows and whose result is
  a row, a layer is one more circuit, and a new level costs one more row and nothing else.
  *Instructions of our own (kinds of elements), by what they are for:*
    rows of fractions: add, subtract, multiply, multiply-and-add, divide, root, least, greatest;
    points: a 4 x 4 matrix over a row of points; the dot and the cross of two rows of vectors; length, made-to-one;
    choosing: compare two rows into a mask; choose by a mask; a row looked up in a table;
    bringing down: the sum, the least, the greatest of a row; how many bits stand;
    rays: step along a ray by the distance; the smooth least of two distances; mix two colours by a third row;
    matrices for AI: a matrix times a matrix, a matrix times a vector, add a vector, the "nought if below nought"
      and the other bends, the greatest of a row with its place - what a small model needs to answer;
    time: a row moved on by T (what changes with time is a latch per dot).
  *What is to be expected, plainly:* models for AI of the small kind (to tell things apart, to guess the next word of
  a small one) can run so; the large ones want the graphics chip. And a kind is worth having only if it does much per
  element (T96: the element itself costs about two billionths of a second).
  *One form for both.* PyTon -> a circuit -> the processor's code or the chip's: see the answer to the owner
  (v3.1.07) and T92, T96.]

- [ ] **T98. One sign for a path: the bar `|` (the owner, 11 October 2026)** - not `/`, `\`, `\\` or `//`. [v3.1.09: the
  kernel takes `NAME|part`; the slash is still understood. Left: the system's own texts and the papers written with the
  bar; PyTon's programs; what a path is between drawers, if there is to be one (today an object is found by its name
  wherever it lies - no path is needed).]

- [ ] **T99. Doom as an ASMO object (the owner, 11 October 2026)** - "it is the inside joke: when new software is
  written, see whether Doom can be played on it ... it would be interesting to have an ASMO with Doom, so every kind of
  device could run it." [Claude: the game's code was given out by its makers under the GPL in 1997-99, and the first
  episode's data (the shareware file, 4 MB) may be passed on freely: nothing stands in the way by right. By work: it is
  36000 lines of C. Two roads. (a) The road everybody takes: the code as it is, compiled by a C compiler, with five
  small functions of ours under it (put a picture on the screen, give a key, say the time, wait, start) - days of
  work, but it brings a C compiler into the making of one object [the owner chose (b), the port of our own: v3.1.16 is
  its first piece. The owner, 12 October 2026: "Doom is not a priority now - leave what we have; we tried it, it works! We shall polish it later." Seen working by the owner. Next for it when taken up again: the walls with their textures.], against "nothing downloaded to build with". (b) Our
  road: the game written anew in PyTon - its map reader, its walls drawn column by column, its things - much longer,
  and then it runs on every processor the seed runs on, which is what the owner asks for. To be decided by the owner;
  either needs his leave to fetch the code and the data file. This machine has no C compiler.]

- [ ] **T100. Npad and its reader (the owner, 11 October 2026)** - Notepad renamed npad; marked text shown a word at a
  time at one place, the pace by how known the word is. [v3.1.15: made - apps/Npad.asmo; to be seen by the owner.
  Left: everyday words of other languages; the settings; other programs' texts. v3.3.40: the everyday words of
  Bulgarian, Russian and Spanish (a Cyrillic capital made small, as cp1251 keeps it; a Cyrillic capital inside a
  sentence counts as a name), and the reader's pace kept between starts (the text object `npad_reader`). Left: other
  programs' texts read by the reader (a program hands its marked text to Npad through the relay).]

- [x] **T101. A picture of a program's own, handed to the system in one call** - today a program draws with `fill`,
  `text`, `image` (an object's picture): to show a picture it has worked out itself it must draw it dot by dot. Doom,
  `shapes` as a program of the desk, a player of video, Photon as an object all want: here are W x H dots, put them
  at x, y (times N). [Claude: a number of the programs function and a kind of drawing for the multiplexer that
  carries the dots; found wanting while Doom was begun (v3.1.16).]

- [ ] **T102. The game MarsCraft (the owner, 12 October 2026)** - "applications for the list: a game, MarsCraft."
  [Nothing more was said of it yet: to be described by the owner before it is begun - what kind of game, on Asmoncraft's
  ground or anew.]
- [ ] **T103. Printer: a program, and the functions to join a printer (the owner, 12 October 2026)** - "an application
  `printer` and functions for connecting a printer!" [Claude: two parts. The joining: a printer on USB (the printer
  class: a device that takes a stream of bytes), a printer on the network (port 9100, raw; IPP later). The speaking:
  what bytes to send - plain text first, then pages in a language most printers take (PCL or PostScript; or a picture
  of the page for those that take only pictures). The program: choose a printer, see its state, print an object - a
  text, a page, a picture. v3.3.40: begun - apps/Printer.asmo (the object `printer`): printers on the network kept in
  the text object `printers` (name, address, port, Text or PCL), the test page, any text object or the clipboard sent
  raw to port 9100 (lines with CR LF, a form feed after; PCL wrapped in ESC E). QC: test/qemu/qc_printer.txt with a
  listener on the host (test/qemu/printer_listen.py). Next: the printer on USB (the class driver in the kernel's USB),
  a program handing its text to Printer through the relay, pages laid out (margins, page breaks), pictures.] [v3.3.85: pages laid out - a margin, long lines broken at a space, 58 lines a sheet,
  its number at the foot. Left: USB, the relay, pictures.]

- [x] **T104. Two programs joined in one window (the owner, 12 October 2026)** - "I dreamt of this when I made trading
  bots: on Android the screen can be parted in two and two applications share it, and you slide how much each takes.
  The same way a joint window: two applications in one window with a divider in the middle. The user works in one,
  which talks to the other and hands it data, without Alt + Tab - say the second is a console program: the console
  simply stands open below; we can use the console we wrote for the desk. And the two can talk through a channel
  straight through the joint window - if that is no risk for security." [Claude: it fits the multiplexer - a joined
  window is one frame with two surfaces and a divider that is dragged; each program keeps its own memory and its own
  turn. The channel: yes, and it need be no risk if it is made as everything between objects is here - a relay: each
  side hands over messages (bytes with a length), neither sees the other's memory, the system carries them and may
  look at them; a program gets a channel only to the one it is joined with, and only because the person joined them.
  What it must not be: shared memory, or one program driving the other's keys. First step: the frame and the divider
  for any two programs; then `join_send` / `join_take` for PyTon; then the console as the lower half.
  v3.3.41: the first two steps made (kernel/New.kasm, "two programs joined in one window"): Alt + J joins the window
  in front with the highest one under it - the other stands right beside it, as tall if it draws by its size (both
  kept on the screen); Alt + J again stands it below, once more parts them; either taken by its bar moves both; the
  last 8 dots of the first, by the side of the second, are the divider - held, a blue bar shows it, let go, both take
  their sizes. The channel: the programs function 0x2B (my other half's place), pyton/join.ptn (join_other,
  join_send, join_has, join_take) over the relay boxes NAME.join. Used: Npad's F6 hands the marked text (or all) to its
  other half; Printer prints what its other half hands it. Seen in QEMU: Npad joined with the console Deskoff (the
  owner's example - the console beside, then below). Left: the divider drawn between the two (now the desk shows in
  the gap), joining by dragging one window onto another, more than one pair, the console following its size.
  v3.3.42: the divider is drawn (a dark bar with the accent in its middle, painted at the end of every repaint, so
  nothing wipes it); the console Deskoff draws by its size, so as a joined half it takes the height (beside) or the
  width (below) of the other; the pair below is lifted when the lower half would fall off the screen. Left: joining
  by dragging one window onto another, more than one pair.
  v3.3.43: both made - up to four pairs at once (a window in one pair at most; Alt + J works on the pair of the window
  in front), and a window dragged by its bar with Shift held and let go over another is joined to it (over its lower
  quarter: below it, else beside it), as tall or as wide as it if it draws by its size. Left: a pair of pairs (three
  programs in one window), the divider of a pair pulled while the other pair stands beside.
  v3.3.87: both - a window in a pair takes one more on a free side, all follow as one (join_chain), each divider is
  held on its own and the windows joined further follow it. Whole (v3.3.91).]
- [ ] **T105. Vatman on the SSD (the owner, 12 October 2026)** - "the SSD is almost RAM ... is there a way to put Vatman
  there too?" [Claude: a row can lie on the disk as well as in memory - a circuit's row element then names sectors,
  and the controller brings a piece of the row into memory, works it and writes it back, piece after piece: rows far
  larger than the memory there is. What it is not: fast as memory - a good SSD gives 0.5 to 3 GB a second, memory gave
  4 to 37 in our own measure, and every write wears the disk. Where it earns its keep: sums, searches and filters over
  whole stores of data that never fit in memory; and the conductor's rules can hold there too (banks on the disk).
  Wants a driver for NVMe first - the Y520's SSD may be one; the system reads SATA.]

- [x] **T106. A double click makes a window whole (the owner, 12 October 2026)** - "I need a double click to make the
  windows of the desk full size!" [v3.1.26: made for windows that follow their size (Files, Npad); seen in QEMU. Left:
  the other programs (each must follow its size first: T05). v3.3.40 - v3.3.42: Layers, Printer, Engine, Deskoff,
  Interfacer follow it too. Every program with a window now does, but those whose picture has a size of its own -
  Doom (320 x 200), Gpu3d (the GPU's picture), Bags (a grid of places), Unlock (a demo of Auth) - and MarsCraft
  (not to be touched). v3.3.88: Doom, Gpu3d (the biggest whole size that fits) and Unlock follow it too. Bags stays
  as it is by its nature: a bare panel (no window) with a grid of nine places, as a bag of a game; MarsCraft not to
  be touched. Whole (v3.3.91).]
- [ ] **T107. GPS, and maps (the owner, 12 October 2026; a nicety, low)** - "we need GPS - so, are there free good maps
  somewhere?" [Claude: there are - OpenStreetMap's, free to use and to carry along (the whole of Bulgaria is some
  hundreds of MB as raw data, far less cut and packed). Two parts: a receiver (USB or serial ones speak plain lines of
  text, NMEA - easy to read; a laptop has none built in) and the maps drawn from OSM's data in our own form.]
- [x] **T108. Databases (the owner, 12 October 2026)** - "we need support for databases." [4 December 2026: this
  line was never brought up to date - the owner decided long ago (v3.1.53 - v3.1.54, docs/BAZA.md: the language of
  PostgreSQL, strict or free tables, transactions) and it was made in v3.1.52 - v3.1.75: pyton/sql.ptn, Base speaks
  SQL (joins, groups, indexes, views, REFERENCES, dates and sequences, DEFAULT / CHECK / RETURNING, COPY with CSV), a
  place of its own on the disk (v3.1.65), db_open / db_ask for any program (v3.1.75); the engine behind the relay
  (T119, v3.1.76 - v3.1.77); v3.3.89: a file of SQLite read - Base's `import sqlite OBJECT` (pyton/sqliteread.ptn).] [Claude, before: to be said which: a
  store of the system's own - tables of objects with keys, searched and kept safe over a power cut - or the speaking
  of the ones the world uses (SQLite's file, the SQL language). The first fits the cabinet; the second is a port.]
- [ ] **T109. Biometrics (the owner; for later, a nicety at this stage)** - a finger, a face. [Wants the devices'
  drivers first; joins T18 (the login) and T88 (the machine under lock).]
- [x] **T110. Authenticator (the owner, 12 October 2026)** - "an application with a special protocol that writes out
  six digits, say, from some network for the operating system: wherever you sign up in NET or META, authentication
  may be wanted." [Claude: the six digits the world uses are a sum (HMAC) of a shared secret and the time, new every
  30 seconds (TOTP) - small to make, and the system has SHA-256 and a clock. Ours can be the same, so that it also
  works with what exists, plus a kind of our own signed with the machine's key.]
- [ ] **T111. NVision - television channels (the owner; for now only as an idea)** - "it would be very easy for a
  television to run one server that broadcasts and you get the signal directly ... you pay some provider from the
  list in NVision and get a list of channels; you could use your phone as the remote for the television, and enter
  the remote by biometrics - everybody of the household with a phone with Ninux could change the channel over Wi-Fi
  or Bluetooth, if everything goes through the router, or if the television has Ninux." [Stands on: the protocol for
  video (T58), the video player (T31), Wi-Fi (T21), biometrics (T109).]
- [ ] **T112. Fast - ordering food, built in (the owner, 12 October 2026)** - "somebody signs up inside as a provider
  and you can order food; how it will be, we shall think out." [Stands on NET: offers, messages, Authenticator.]
- [x] **T113. A QR program (the owner; for later)** - [to make and to read the squares; the object `qr_donate` of the
  system is a picture of one, made outside.]
- [x] **T114. The desk put together by its user, from objects (the owner, 12 October 2026)** [Closed v3.4.41 - the owner, 5 December 2026: the bar at the top works. More parts of his own come as new tasks.] - on the news that
  Microsoft finds it hard to please a milliard users of Windows 11 with one desk ("some want one thing, others
  another; search can do everything, so what is the start menu for"): "This goes into the list at once! A desk that
  is configured: the desk has a program where, the way Bags works, elements are added - the first desktop had one
  bar, Desk2 has quite another - like a puzzle the users take elements out and put them in as they want their desk
  to be. Some want one bar, others another, others want it to look like Windows 11 with the start button and the
  programs in the middle; with ticks / flags it is easily said what is to be there. The whole desk and the way the
  system behaves can be changed: you want another facet of the system - you use another ASMO version. Things that
  touch the operating system can easily be coded into the objects as input / output - so a user who wants it can
  make himself a bin for files that is a media player ... a silly example perhaps, but we need not please everybody:
  we please them by taking everything apart and putting it into objects, and how it all looks depends on which of
  them stand in the desk's configuration. Plug and play, easy." [Claude: it fits what is here - a desk element
  (a bar, a start button, a clock, the row of running programs, the field of icons, a bin, search) becomes an object
  with the sockets every element has (where it stands, draw, a click, a key, a tick of the clock) and named ones for
  what it takes in and gives out; the desk itself becomes a small program that reads one object - the configuration:
  a list of elements with their places and flags - and calls them. Changing the desk is then editing that list, by
  a program like Bags (take out, put in, drag to an edge, tick flags), and a ready look ("one bar", "Desk2",
  "the middle") is just a configuration object that can be sent to another machine. To be decided by the owner before
  it is begun: do elements run inside the desk (fast, but a faulty one takes the desk with it) or each as a program
  of its own behind a relay; what of today's Desk2 is taken apart first; where the flags live. Not begun.] [4 December 2026, by the standing rule "when there is a choice, the safe one first" - to be confirmed by the
  owner before code: (1) elements as objects of their own, run as ring-3 programs behind the relay (a faulty clock
  cannot take the desk down - the floors' rule); the desk asks them to draw into pictures of their own and lays the
  pictures out (picture_show, the joined windows' way); (2) first taken out of Desk2: the bar at the bottom (the row
  of running programs, the clock, the tray) - it is already a strip of its own; (3) the flags in one text object,
  `desk_layout` (an element a line: its name, its edge or place, its flags), so a look is sent to another machine as
  one object; Bags' way to take out and put in.] [v3.4.12, the owner: "давай 114" - step (3) and part of (2) done:
  the object `desk_layout` (a part a line: start, shell, tasks left / middle, tray, bags, pages, icons, peek,
  widgets - on / off) is read by Desk2 at its start and whenever the cabinet changes; every part of the bar and the
  desk can be left out and the bar's buttons stand on the left or in the middle. apps/Deskset.asmo writes it - ticks,
  and three ready looks: Desk2, the middle, one bar. Still to do: the parts as objects of their own behind the relay
  (step 1), the bar at another edge, a part a user writes himself.] [v3.4.14, step 1 begun - the way and the first
  part: pyton/deskpart.ptn (a part answers the desk's question through the relay with a drawing as text; the desk
  draws it clipped to the part's place, at most 400 marks); the tray (apps/Trayp.asmo, object trayp) runs as a task of
  its own when desk_layout says `tray part` (Deskset: "its own program"); a part that leaves three questions
  unanswered is asked no more for a minute and the desk draws the tray itself. Parts get no bubble on the bar. Next:
  the widgets and the bubbles the same way; clicks handed to a part (its socket `press`).]
- [ ] **T115. Television and radio from the air (the owner, 12 October 2026; a question, for the list)** - "can the
  laptop, with what it has as an adapter, catch BNT, which is broadcast over the air? It would be great to watch BNT
  on the laptop straight from the air - decode the signal and show it in an application ... maybe not with the
  wireless adapter, but with some kind of antenna, say a USB cable - cables catch the waves ... and radio is a
  way too." [Claude, the answer given: **not with what the laptop has.** Its Wi-Fi adapter listens only at 2.4 and
  5 thousand million a second and hands over only finished Wi-Fi packets - it cannot be tuned to television (in
  Bulgaria 470 - 694 million, DVB-T) or to radio (87.5 - 108 million), and it gives no raw signal. A cable does
  catch the waves, but a wire is only the antenna: what is missing is the receiver that turns the wave into
  numbers. **With a part for some 20 leva it can be done**: a USB stick sold as "DVB-T / RTL-SDR" (chip RTL2832U).
  It works two ways. (1) As a radio of numbers: it hands the raw signal, 2 million samples a second, and the
  program does the rest - FM radio is then a small sum per sample (a good first work for Vatman and the chip's
  kernels), and aeroplanes, weather satellites and the like come with it. (2) As a television receiver: it hands
  the stream of the channel; BNT is broadcast unencrypted in Bulgaria, but the picture is H.264 and the sound AAC
  or MPEG - a decoder for H.264 is a large piece of work of its own (it is the same one the video player, T31,
  wants). What it takes here: USB for that stick (bulk transfers; the system has xHCI), its few commands, then FM
  first, the television after the video decoder. Not begun; wants the stick bought.]
- [x] **T116. `autotest`: all the tests into one file on the stick (the owner, 12 October 2026)** - "an autotest goes
  through all the functions and makes a dump in one file ... on the stick, so that I can easily hand it to you."
  [v3.1.36: made - the word `autotest`, the object `report`, tools/report.py; seen in QEMU. Left: seen on the Y520
  from the stick; more words in the list as they are written; words that draw (shapes, the desk) cannot be read
  this way - a picture of the screen kept as an object would be the way for those.]
- [ ] **T117. Paging, and a pager for Vatman (the owner, 12 October 2026)** - "does it make sense to do paging, to set
  room aside - it plays the part of more RAM ... and in that sense a pager version of Vatman, to reckon on the disk
  as well? Is that possible, by analogy?" [Claude, the answer given: **as "more RAM" - not now; as "rows that live
  on the disk" - yes, and it is the same thing as T105.** (1) The plain use of paging in other systems is to pretend
  there is more memory than there is: what does not fit is written to the disk and brought back when touched. This
  system uses some 15 MB of the Y520's 16 GB; nothing here is short of memory, and a disk is 10 to 100 times slower
  than memory - so as a spare tank it would only cost. (2) What it is good for here is the other half of the idea:
  **memory that is really a piece of the disk**. A bank of Trainman whose pages are not in memory until they are
  touched: the processor stops at the first touch (a page fault), the kernel reads that page from the disk, lets
  the program go on; a page written to is marked and goes back to the disk later. Then a row of Vatman may be
  larger than the memory, and - more useful - **it is still there after the power was off**: a table, an index, a
  world of blocks that is simply "there" as memory, with no loading and no saving. (3) It is possible by what the
  system has: page tables of its own for a piece of memory are made already (the floors, T95), the place where a
  fault arrives is in the kernel's hands (`floor_fault`), the cabinet reads and writes sectors. What is missing:
  the fault answered by *bringing the page* instead of reporting; a list of which pages are in and which were
  written; a rule for what goes out when memory is full; and a fast disk under it - NVMe for the Y520's SSD (the
  system reads SATA and USB). (4) What to expect: an SSD gives 0.5 to 3 GB a second against memory's 4 to 37 in
  our own measure, and every write wears it - so the pager is for rows that are *large* or *must last*, worked a
  piece at a time, never for what is reckoned again and again in a loop. Steps: a bank "on the disk" in the seed's
  Trainman first (QEMU, one machine); then in the kernel beside the floors; then Vatman's rows through it. Not
  begun. Joins T105.]
- [ ] **T118. NET / META with no IP addresses (the owner, 12 October 2026)** - "for the inner net-meta network I
  propose that there be no IPs: the infrastructure for joining is used, but instead of IPs the devices are
  registered, on the principle of a blockchain, in a tree structure, and are found by the system identifier they
  were written into the chain with - that will be like an IP; it can be done!" [Claude: it can, and it is where
  the project already points - "found by a pin, not by an address" (OPISANIE 2.4), the pin being the print of the
  machine's key; Meta Net already knows a machine by its key and signs what it sends. What it takes: (1) *the
  name* - a machine's identifier is the print of its public key: nobody hands it out, nobody can take another's,
  and what a machine sends proves it is that machine; (2) *the register* - who is known: a chain of signed
  entries ("this key joined, vouched for by that one"), which is the tree the owner speaks of - each machine hangs
  under the one that let it in; every machine can check the chain by itself; (3) *the finding* - the part a chain
  does not do: where a machine IS right now changes with every network it joins, and a chain is too slow and too
  public for that; machines keep a small table of neighbours by nearness of identifier and pass a question on (a
  distributed table), or ask the machine above them in the tree; (4) *the carrying* - between two machines the
  parcels still travel over what there is (today IP, a cable, a phone's network): the IP becomes a thing under
  the floor that no program and no person sees or types, as a network card's own number is today. To be decided
  by the owner: who may let a machine in (anyone already in? only the one above?), what is written into the chain
  and what is never (where a machine is must not be public), and what a machine does that knows nobody yet (the
  first meeting wants one known place or a neighbour on the same cable). Joins the pin, the Dock (T64) and the
  protocols (T55 - T60). Not begun.]


- [ ] **T120. Many channels in the kernel (the owner, 12 October 2026; an architectural decision, for later)** - "can the
  kernel have many channels? ... a channel for every architecture!" [Claude: the relay of v3.1.76 is its seed - a name
  is a channel. A channel proper: a queue behind a name, the one who waits woken, rights (who may open which), more than
  8, an end outside the machine (cable, NET). A channel for each thing that carries out code - the processor, the
  graphics chip (T92), Vatman (T97): work is left in the channel of the one that can do it. It carries work and data;
  it does not make code run elsewhere.]
- [ ] **T121. A kernel for every architecture (the owner, 12 October 2026; an architectural decision, for later)** - "boot >
  kernel[0] x86-64, kernel[1] RISC-V, kernel[2] ... with a shell made for the architecture and its assembly, then
  desks made for it - or do we make things too hard?" [Claude: a kernel for each is right and cannot be avoided; UEFI
  already picks the file by the processor (BOOTX64.EFI, BOOTAA64.EFI, BOOTRISCV64.EFI), so one stick starts everywhere.
  Apart for each: the kernel, the suits, a coder in asm.py (as eu.py is for the chip). Not apart: the desk and the
  programs - one PyTon source, a back end of py2asm for each. The cost is the kernel, 240 KB of x86 written by hand:
  new parts in PyTon, a thin layer of assembly for each architecture. A first step when it is taken up: RISC-V in
  QEMU. Belongs with "Every architecture" above.]

- [ ] **T125. [v3.3.82, the owner on the Xperia PLAY: NinuxOS Mobile from the boot image runs, but it stopped while
  Tetris was played with the slider open - "a bug with the refresh in slide mode". The screen's update can hang (the
  kernel waits for a "sent" signal of the display chip that may not come); the constructor makes the screen ready
  first (cardboot.py prime). To do: phone.py's own update that cannot stick - in a child, or the chip started by hand
  (MDP registers via /dev/mem) when the kernel's does not return.] [v3.4.07, the owner, 4 Dec 2026 - the phone
  "behaves very badly" in play mode, to be fixed in the mobile line: (1) lines and artifacts on the screen while in
  play mode; (2) sometimes the screen is not refreshed at all; (3) once play mode was swapped: with the slider CLOSED
  it showed play mode, and opened it showed the normal icons - the slider's state is read the wrong way round (or
  kept stale) somewhere. The phone was reinstalled that day with the card constructor (ninux_card.img); with it, going into play mode FROZE
  the screen again and play mode did not turn back to the normal icons properly - so it was rewritten with M0.9.52
  (ninux_m0952.img, `mobile2.py install`). The freeze on entering play mode is the first to fix. M0.9.52 did not start at all (the USB sound again and
  again), so the card constructor went back. The owner then saw it: ON the cable play mode works, OFF the cable it
  freezes. M0.9.55 (v3.4.09): the processor kept awake by NinuxOS Mobile itself (wake lock, power collapse off,
  cpu_dma_latency 0), and only the slide's switch turns play mode. To see on the phone.] [NinuxOS Mobile is its own line since M0.1.01 (VERSION_MOBILE, docs/MOBILE_CHANGELOG.md); M0.1.02: `python tools/mobile.py` - run first, then Search + cable; M0.2.00: the mockup itself is the look (tools/mobile/build_res.py -> build/carry/mobile.res, Inter + open emoji), phone.py its player; M0.3.00: pinch zoom, upright/sideways, the cast ticker, Notes real with the sideways keyboard - the road to nothing mocked: docs/MOBILE_ROADMAP.md; one core with the PC (must / optional, security first): docs/MOBILE_CORE.md; v3.2.73: NinuxOS Mobile - the phone's own face after the owner's mockup (pyton/examples/carry/phone.py, docs/XPERIA_PLAY.md); next: the apps' ASMO objects] NinuxOS on a telephone, carried by the telephone's own Linux kernel (the owner, 14 October 2026; to be decided)** -
  "it will be hard, from the side of the corporations, to take Linux out of Android - it is a Linux kernel, if I am right ...
  can we find a minimal version, the kernel of Linux alone, that we use as the carry system: the telephone knows it and starts
  well, and from there on it loads our operating system?" [Claude: yes, and it is the realistic road - but the carrier has to be
  the kernel of that very telephone (from its `boot.img`, or built from the source its maker must publish), not any small kernel:
  the drivers of the screen, the touch, the storage and the modem are only there. Under it a small initramfs of ours whose one
  program starts NinuxOS instead of Android. Two ways from there: (1) Linux stays underneath as the layer of the hardware and
  NinuxOS takes four things from it - screen, touch, disk, network - nothing of Linux is seen (recommended); (2) Linux only starts
  us and goes (kexec): then all its drivers are lost and ours must be written for the chip - the very work to be avoided. What
  is hard: the processor is ARM64 and our kernel is x86-64 assembly - the kernel's part is written anew as a thin layer over
  Linux, the programs go through PyTon (py2many makes ARM code already); the bootloader must be unlocked by the owner himself
  (it wipes the telephone; whether his A35 allows it is not looked up); the graphics chip's driver is closed - the processor
  draws at first. A first step with no risk to the telephone: the same layer on the PC - NinuxOS as a program over a plain
  Linux in QEMU. Joins T121 (a kernel for every architecture) and the Android relay. Not begun: the owner decides.]

- [ ] **T126. The 3D engine - six ideas of the owner to be talked through ARCHITECTURALLY before anything is written (the
  owner, 14 October 2026: "write them down so that we discuss architecturally how they will be done")**. Ideas from before
  v2.9.59 that the v2.9.59 Photon (docs/PHOTON.md) does not have yet:
  1. **Photon maps / "3D-avi"**: blocks of light worked out beforehand and loaded like video.
  2. **Our own colour format ARGBTWXH...**: the levels after the first four programmable, T = time. [Claude's proposal:
     every level a row of its own; a shader is a Vatman circuit over those rows.]
  3. **Cheap per-dot shaders in many layers.**
  4. **Collision as a UV map**, detailed only in the sphere around a moving body.
  5. **Players joined peer to peer sharing the rendering; games streamed as objects** (see "META, local or global" above).
  6. **Pyramids or circles instead of triangles**: three spherical surfaces, the space between them averaged (T97; the
     smooth-joined spheres of `chips picture` / Photon's ray way are a first piece of it).
  For each, to be decided with the owner: where it lives (an object with sockets, Photon's way by a key, a suit), its data
  format (DATA described in the common language of PARADIGM), what runs on the CPU cores, what on the Intel chip (eu.py),
  what is baked at build/once and what per frame. Claude's note: PPCI (light baked per phase) + temporal mean a frame mostly
  reads and mixes - the work the Intel chip is good at; photon maps and ARGBTWXH rows on top of that make an engine of its own.
  The owner's DeepSeek talks (deepseek/graphics, 70 talks) were read on 14 October 2026: docs/ENGINE_IDEAS.md (in
  Bulgarian) - 14 ideas with what each is today, where it would live in NinuxOS, a proposed order (each a key in
  Photon with pictures a second) and four questions to the owner. Found: the v2.9.59 Photon descends from the
  NPK2 Unity shader of those talks (emitters, PPCI_THRESHOLD, UCM_GAIN, TEMPORAL_ALPHA).
  **Measured on a Python Photon (14 October 2026): docs/ENGINE_LAB.md, test/photon_lab (`python run.py`).** Worth it:
  photon maps per point and phase instead of the screen table (54 dB vs 19, camera free); colour kept on the photon
  and shaded in companies, a quarter a frame (52.6 dB at 30% of the light work - our own "DLSS"); T axis (25% of the
  work with a still camera, exact); companies instead of random photons (full in N/P frames); an in-between frame
  made backward with no shading (32.8 dB); half floats (65 dB); supern3 with its blur at quarter size (68 dB, ~70x
  cheaper); live RGBATW texture (4096 texels vs 52266 floor dots); collisions in three projections (118
  candidates of 499500 pairs, none missed); a body's cost no longer follows its triangles. To think out: the phase
  jump in companies, the rim of soft spots, even seeding of points on triangles, supern3 settings as a `look` object. Second round (his answers): a meter on the photons (1 visible point in 64)
  calls a True Frame below 40 dB - worst frame 51.7 dB instead of 29.5 at 55% of the light work; a tile equaliser
  helps little here; a fish-eye buffer (5 x 3 views around the eye) gives turning in place with no geometry and no
  shading (32.5 dB), must be built lazily; the photon cloud with colour on it is itself the all-viewpoints buffer.
  **The studio (the owner, 4 December 2026, with a picture of an engine's studio: "take the engine on as a Ninux
  program; T126 is exactly for the engine").** v3.3.40: apps/Engine.asmo (the object `engine`) - the menu (Save, Load,
  New box, New light, Delete, Play, Stop, Help), the modes (Select, Move, Rotate, Scale), the scene's things on the
  left, the view in the middle (Scene, Game, Profiler), the inspector on the right (where, turn, size by - and +, the
  colour, the components), a line of state. The view is drawn by the CPU into a picture of its own: a floor of tiles,
  boxes of six faces turned away or kept, far to near, lit by the sun; the chosen thing outlined, the axes in the
  corner; the camera round a point (arrows, the mouse), Play turns and floats things and Stop puts them back; the
  scene kept as the text object `engine_scene`. Next for it, in this order: Photon draws the view (its keys already
  work: photon maps, the T axis), shapes other than boxes (the spheres of T97), collision (idea 4), a scene as an
  object with DATA in PARADIGM's common language instead of text, scripts of a thing in PyTon.
  The owner, on seeing it (4 December 2026): "it does not look like an engine ... at least leave the stubs with the
  menus as you were shown ... it has to be seen, tested, worked on in that direction ... we are after DLSS 5".
  v3.3.41: Engine Studio laid out as the picture, every part in its place - the menu File, Edit, GameObject,
  Component, Window, Help | Play, Pause, Stop | Build, Cook, Settings with its lists (what is not made yet is marked *
  and says so in the console); the tools Select, Move, Rotate, Scale | Snap, Grid | Camera, Lighting | Script,
  Material, Blueprint | Debug, Console; Hierarchy with the picture's 15 objects, their marks (Static, BP, C++), the
  folders, + Del Copy; the view's tabs Scene, Game (through the camera object), Blueprint (the chosen object's
  logic as nodes, read only), Profiler (the frame's cost and the road to our DLSS); under the view triangles, FPS,
  Perspective, Lit, World; Inspector: Transform, Mesh & Materials (Metallic, Roughness - metal mirrors the sky),
  Components (Edit / Open), Tags & Layers; the console; the line of state. Undo (Ctrl+Z), Duplicate, Delete, Snap,
  Grid, Lighting, Debug (edges). The first real step to our DLSS: Settings - Upscale 2x / 3x draws a quarter or a
  ninth of the dots and shows them bigger. Next on that road (docs/ENGINE_LAB.md): the photons that keep their
  colour, shading in turns, a frame made between two, the meter that calls a True Frame, the Intel chip mixing.
  v3.3.55: the second step on that road - Temporal 2x (Settings, Upscale): while anything moves a quarter of the dots
  is drawn and shown twice as big; once the view stands still the full picture is drawn in two turns of every other
  column, then only shown - a still scene costs nothing (the T axis of ENGINE_LAB: exact with a still camera). A key
  of the eye, every thing and the switches says when anything changed. Next: the turns while moving too (the colour
  kept from the last turn, moved by the camera's step - the frame made between two), then the meter.
  v3.3.56, the turns while moving looked at before they are made: the studio's camera goes ROUND a point (yaw, pitch,
  dist about T), it does not turn in place - so a dot moves on the screen by FOC x the step x (1 - dist / its depth):
  the things at the point stand, the far ones go one way, the near ones the other. The last picture cannot be moved as
  a whole; each dot needs its depth. The road, in order: (a) a depth picture beside the colour one - _fill_quad writes
  the face's depth with the same strip (faces are drawn far to near, so the nearest stays), only in Temporal;
  (b) `picture_reproject(new, old, depth, the step)` in the runtime (asm, ring 3, pyton/ninux_system.inc): every dot
  of the last picture carried to where the new eye sees it (camera space from its depth, the step's turn, back to
  the screen), the nearer kept where two meet; (c) the holes it leaves (what the last eye did not see) drawn in the
  turn's columns, the rest kept - a frame between two at a fraction of the work; (d) then the meter - a few dots drawn
  exactly each frame, compared with the carried ones: below 40 dB a True Frame (the whole picture drawn).
  v3.3.57: (a) - (c) made. The runtime has picture_reproject (new, old, old depths, new depths, the step - every dot
  carried by its depth, the nearer kept) and picture_holes (a hole takes its row's nearest known dot), both asm in
  pyton/ninux_system.inc, ring 3. Engine, Temporal 2x: a depth picture beside the full one (each face's depth with
  the same strip); when only the eye moved the last picture is carried, a quarter of the columns drawn exactly (a turn
  of 4) and the holes filled; still, the turns go on until all 4 are exact, then nothing is drawn. Up to 300 000
  dots (four full pictures in the program's 8 MB); bigger - the small picture while moving. Left: one depth a face
  (a big floor tile at a low angle carries a little wrong - the depth along the column next); (d) the meter.
  **Four tricks for the engine (the owner, 5 December 2026, from the talk on emulating quantum computing - what of
  "a free block with intentions, nothing until measured" really gains speed):**
  (1) *Lazy memory* (demand paging, copy-on-write) - a block is not made until touched: the world's chunks, textures
  and models reserved but not filled until the eye comes near; a world copied (a save, a second view) shares its
  pages until one of them changes - no zeroing, no copying of what nobody looks at. Needs the kernel's pages (T117
  paging) for the real thing; inside a program, a table of "not made yet" slots filled on first use.
  (2) *Lazy evaluation* - a value worked out only when asked, and never if nobody asks: a block's light, a face's
  normal, a chunk's mesh, the far LOD made when first seen and kept until the block changes (a "dirty" mark); what
  stays behind the eye or under the ground is never computed.
  (3) *Probabilistic structures* - almost right answers for a fraction of the memory and time: a Bloom filter
  "might this chunk hold anything visible / any of these block kinds?" (a no is certain - the chunk is skipped
  without being opened); HyperLogLog for how many different blocks / objects a world holds (for the meter, the
  pools' sizes) without a set of them all; a count-min sketch for which textures are used most (kept on the card).
  (4) *Randomised algorithms* - chance as a tool: Monte Carlo for light and shadow (a few random rays a dot, the
  picture settles over frames - with Temporal 2x), random sampling for ambient occlusion, a random hash's seed for
  the chunk tables (no bad case a world could hit on purpose), random rotation of the samples so their pattern
  turns to fine noise, not stripes.
  The order proposed when the engine is taken up: (2) and (3) first - they need nothing from the kernel; (4) with the
  light; (1) with T117.
  v3.4.59, step 4 of the road - the meter and the True Frame (tried in QEMU): while the eye moves in Temporal 2x the
  carried picture is read at 1 dot in 64 of the columns this turn draws exactly (picture_at, new in the runtime) and
  compared with what was drawn there, as dB; below the threshold the whole picture is drawn at once (a True Frame).
  Settings: Meter 40 dB (ENGINE_LAB's) / 20 dB (by default) / off. Measured: a slow pull of the view 20 - 25 dB -
  flat colours and sharp edges make a carried frame exact or wrong at full contrast at ~4% of the dots, so 40 dB
  calls a True Frame at every step; a jump of the eye (an arrow key) 12 - 19 dB - a True Frame at 20. With it: each
  face writes its depth along the column (picture_ramp, from its corners), not one depth a face; the sky has a far
  depth and is carried (it was a hole in every row); a run of holes takes the farther of the two dots beside it (what
  the eye uncovered), not always the left one. Two old faults found: the runtime's collector gave back every picture
  but the last one made (a picture is held as a number, which it did not count) - Engine's four pictures came to lie
  over each other and a carried frame was never right; now a number that is a block's address keeps it. And the
  still picture was made sharp only while the mouse moved; now the turns go on by themselves. Next on the road: the
  colour kept on photons (Photon draws the view), the Intel chip mixing.
  v3.4.61, step 2 of the road - Photon draws the view (Settings: Photon light; tried in QEMU): the scene is sown with
  photons PS = 16 apart on every face (the floor's tiles in their colours, every box turned as it is; 10 587 in the
  sample scene, at most 40 000), each a row of a picture: where, its lit colour, its own colour, its face's normal.
  The light is the sun - towards the DirectionalLight from the middle, so moving it turns the shadows - and a ray
  from the photon to the sun through every box (its three pairs of sides) says whether it lies in shadow: ambient
  330, lit 330 + 700 x the sun on its face, as the faces were - but now with shadows. The light is worked out in four
  companies (every fourth photon a frame) and only when the scene changed (a key of the things, the floor, the
  switches); a moving eye only draws the points: picture_points (asm, the runtime) puts each as a square as big as
  its spacing looks there (at most 12), the nearest kept. Measured in QEMU: 50 FPS while the eye moves, 160 ms a
  frame while a company is lit (the ray tests in PyTon). Left: near the eye the squares leave gaps (a wall close by
  shows teeth - bigger squares or sowing by distance), the companies' work in asm or on the Intel chip, more lights
  than the sun, soft edges of shadows (several rays), the faces' metal not on the photons yet, the meter and the
  carried frame with photons.
  v3.4.62, idea 2 - ARGBTW, the colour's own levels (the owner's: "after the first four programmable, T for time, W
  for variability"), made on the photons (tried in QEMU): a photon's row is x, y, z, what it shows, its colour, its
  normal, the light it gets (kept, so a level changes with no ray), T, W and its rule. W is sown with it (a hash of
  where it is) and makes no two neighbours quite alike; T is what the rule moves on. The rule is chosen by a tag of
  the thing - Component: Live: Wet / Autumn / Glow / none - and a new kind of level is a rule more in _level and a
  name in LEVELS. Wet: drops fall on a few photons a frame (T 255), they dry by 10 a step, the wet ones darker and
  bluer with a glint in the sun; Autumn: T is the year, W makes each leaf turn sooner or later (its colour, orange,
  brown, back); Glow: T a pulse that opens the light inside (no sun, no shadow needed - the owner's light through
  alpha). The levels live a company a frame on the photons, not on the screen's dots: 6 407 living photons in the
  sample scene (a wet floor, the front wall a hedge, the pickup glowing), 100 FPS in QEMU. A row of 12 numbers: at
  most 24 000 photons now (40 000 ran out of the program's 8 MB). Next: the rules as small programs of their own
  (sockets of a `type:texture` object, Vatman circuits - ENGINE_IDEAS 6), T as a trigger (a level crossing a mark
  starts an action), more levels by a list (X, H ...), the levels on the faces' textures too.
  v3.4.63 - the rules are small programs, T a trigger (tried in QEMU): a rule is a line of text, `Name: op a b, op
  a b, ...`, read from the object `engine_levels` at Engine's start (written in Npad; built-in lines when there is
  none, said in the console). Ops that move T: add a, set a, cycle a m (T = time x a - W, & m), fold m, shift s,
  drop n v (once in n steps T = v), when v W (T crossing v upwards: W becomes W - the action of a trigger); ops that
  colour: tint C k, glow k, season, glint, variant C W. Built in: Wet, Autumn, Glow and Burn (`add 1, when 250 255,
  tint 0xFF6020 2, variant 0x181410 255` - the sample crate heats, at the mark it chars: 150 triggers). Component -
  Live: Burn. 50 FPS in QEMU with 6 557 living photons. Next: the rules as sockets of a `type:texture` object (any
  program's), Vatman / the Intel chip running them, more levels than T and W by a list, a trigger's action reaching
  further (a sound, a neighbour's T, a script).
  v3.4.64 (tried in QEMU): no gaps near the eye - a photon's square is its spacing as seen there + 2, up to 48 dots
  (12 left a wall close by in teeth); metal on the photons as on the faces (the sky mixed in, the less rough the
  more - the barrel, the weapon); two ops more: spread a (when a trigger fires, the photons sown beside it, of the
  same rule, get T + a, up to 249 so they cross the mark themselves) and heat a (T grows by a once above 0). Burn is
  now `drop 4000 250, heat 3, when 250 255, spread 200, tint ..., variant ...` - it catches at one place by chance
  and creeps over the crate, charring. "Beside" is the order of sowing (the next along a face's row): a real
  neighbourhood (the photons within a distance, a grid of cells) is next, then the companies' work in asm.
  v3.4.65 (tried in QEMU): true neighbours - after the sowing a grid of cells 2 spacings a side holds the living
  photons whose rule has spread; each keeps up to 8 of the same rule within 1.5 spacings (NB, a picture 8 wide).
  spread walks them: the fire crosses the rows and goes round the crate's edges, the whole crate burns. Next: the
  companies' work in asm; the rules as sockets of a type:texture object; more levels by a list.
  v3.4.66 (tried in QEMU): the light companies in asm - picture_light(points, boxes, c, n, lit) lights every fourth
  photon from c: n . L, the ray to the sun against every box (slabs), the light in its row, the colour of one with
  no rule. The boxes and the sun in a picture 8 wide (row 0: L, how many). 20 -> 50 FPS while the light is made.
  Next: _photon_live's ops in asm too; the rules as sockets of a type:texture object; more levels by a list.
  v3.4.67 (tried in QEMU): the rules as textures - objects of Engine's own memory, not of the cabinet (the owner:
  why a drawer, why written? - they are Engine's). A line `Name: ops | trigger: ops`: the name is the tag that
  chooses it, the sockets follow a |; op ask runs the socket trigger (its ops on W: set v, drop n v) when the rule's
  trigger fired. Built in: Rust on the sample barrel (browns, then dark flakes, one photon in four). Tried first as a
  program object of the cabinet (META type: texture, a socket called by ob_call): ob_call from Engine answers -1 for
  every program, figlet too - a thing to look into (the 32 MB arena of v3.4.63?). Next: the sockets live and
  variant; the textures shown in Hierarchy (a folder of Engine's memory) and saved with the scene; more levels.
  v3.4.70 (tried in QEMU): the levels in asm - picture_live(points, lv, ops, st, nb) runs a company of the living
  photons in one call: T moved on by the rule's ops (add, set, cycle, fold, shift, drop, when, spread, heat, ask -
  the socket trigger too) and the colour made again (tint, glow, season, glint, variant), word for word as the
  program's loop had them; the rules handed over as a picture (a row a rule: the ops, then the trigger's). The
  lit companies are shown through their levels by the same call (colour only). With 6647 living photons the frame
  is 5 ms (200 FPS; with lighting it was about 50): fire over the crate, rust on the barrel, the autumn wall as
  before. Next: the sockets live and variant, more levels (X, H) and alpha, points from real models.
  v3.4.71 (tried in QEMU): models as clouds of points - an .obj of assets/models/ (its .mtl colours) becomes at the
  build the object model_NAME (tools/obj_points.py: every triangle sown 16 apart of the model's 1024, colour and
  normal; the DATA a picture, read where data_take puts it). An object with a model (a scene line's 15th value) is
  sown from its points instead of its box's faces - scaled, turned, one photon a cell and a way it faces. The sample
  scene's Ship (assets/models/ship.obj, 8579 points). Not yet: its shadow (the box is left out of the shadows, not
  to shade the model in itself), the triangle view (still its box), a model chosen in the Inspector, a model
  from Doom.
  v3.4.72 (tried in QEMU): its shadow and its choice - obj_points.py makes the model of a few boxes too (the cells
  its points touch, filled bottom to top, joined; the ship: 12), and Photon tries the sun against them; a photon
  knows whose it is (a 13th of its row), so a model's boxes shade every photon but its own. Inspector, Mesh: a click
  goes from the box through the models of model_list (the build writes it) and back. Not yet: the triangle view
  (still the box), a model from Doom.
  v3.4.73 (tried in QEMU): the sockets live and variant - `live: ops` on W every step (add, set, cycle, fold,
  shift, drop; in asm, as the trigger's, which takes them all now), `variant: count n, scale k, patch s` - W at the
  sowing: one of n, times k, alike within s spacings. Built in: the wet floor twinkles (live), the pickup glows in
  patches (variant). Next: the textures in Hierarchy and saved with the scene, more levels (X, H) and alpha.
  v3.4.74 (tried in QEMU): the textures in the Hierarchy - a folder Textures that opens, a row a texture (colour,
  name, its photons); one clicked: the Inspector shows its ops, sockets, photons and who wears it. Saved with the
  scene (`texture Name: ops | sockets` lines of engine_scene); a scene read adds the ones Engine has not got. Next:
  a texture made or changed in the Inspector, more levels (X, H) and alpha.
  v3.4.75 (tried in QEMU): a texture made and changed in the Inspector - a row an op (its name: the next op; - +
  its numbers; a colour: the next; x out), + op for the ops, trigger and live, variant's fields; Wear / Take off on
  the selected object; + on the Hierarchy's Textures row: a new one. The scene's saved textures win over those of
  the same name. Next: more levels (X, H) and alpha, a texture renamed, deleted.
  v3.4.76 (tried in QEMU): X, H and alpha - a photon's row of 16: X (out along the normal by X / 2), H (free), A
  (0 not seen, 255 solid, between: mixed over what is behind; drawn in a second pass); the op `level L` makes the
  next ops move L and the colour ops read it. Built in: the pickup half see-through, Pulse (the weapon). X out
  along the normal and H free were Claude's choice; the owner kept them (v3.4.77: "yes, they stay"). Next: a
  texture renamed, deleted; the levels on the walls' textures (picture_tex), "every level its own row".
- [ ] **T206. The light and the physics of Unreal Engine and Unity - set against Photon, to choose what we work on
  (the owner, 5 December 2026: "list in the TODO the techniques taken for light and physics from Unreal Engine and
  Unity, to see what we will work on").** Written v3.4.79, nothing begun from it. Each line: what it is, who has it
  (UE = Unreal Engine 5, U = Unity 6 with HDRP / URP), and where Photon stands - **[have]**, **[part]**, **[no]**.

  **LIGHT - the lights themselves**
  1. *Light types*: directional (the sun), point, spot, rect / area, sky light; IES profiles (a lamp's real spread),
     light functions / cookies (a pattern through the light). UE, U. Photon: **[part]** - the sun only.
     The owner (6 December 2026), for H or X: a shadow with a pattern that changes with time at random on an object
     (leaves moving in the wind) - our way: a texture op `dapple` that multiplies the photon's light by a noise of
     its place and the time (the light function of UE, a cookie of Unity), no rays. Not begun.
  2. *Many lights at once*: deferred and Forward+ shading (U URP Forward+, UE deferred), MegaLights (UE 5.5: hundreds
     of shadowed lights, sampled). Photon: **[no]** - one sun; a photon could take the nearest few lights.
  3. *Physically based materials (PBR)*: base colour, metallic, roughness, the GGX highlight, the Fresnel edge; UE
     Substrate (layered materials), U Lit / StackLit. Photon: **[part]** - metal mixes the sky in by roughness, no
     highlight that follows the eye yet.
  4. *Emissive*: a material that gives light. UE, U. Photon: **[have]** - the op glow, the level H.
  5. *Translucency and alpha*: see-through things drawn after the solid ones. UE, U. Photon: **[have]** - the level A
     (v3.4.76).
  6. *Subsurface scattering*: light under skin, wax, leaves. UE, U HDRP. Photon: **[no]** - a photon's light could
     borrow from its neighbours (NB, v3.4.65).

  **LIGHT - shadows**
  7. *Shadow maps*: cascaded (CSM, both), Virtual Shadow Maps (UE 5: one huge sparse map), soft shadows by filtering
     (PCF / PCSS). Photon: **[part]** - a ray from every photon to the sun against the boxes and the models' boxes
     (exact, no map); v3.4.81: soft edges - five rays to the sun a little apart, wider the farther the box.
  8. *Contact shadows, capsule shadows, distance field shadows* (UE): small near shadows; soft shadows from a body's
     distance field. Photon: **[part]** (v3.4.81) - the soft edges and the short rays of item 13 give the near shadows.
  9. *Ray-traced shadows* (UE, U HDRP, with a GPU that traces rays). Photon: **[have]** in its own way - every shadow
     is a ray, on the CPU.

  **LIGHT - the light that bounces (global illumination, GI)**
  10. *Baked lightmaps*: UE Lightmass, U Progressive Lightmapper (CPU / GPU) - the bounces worked out once, kept in a
      texture. Photon: **[part]** (v3.4.82) - one bounce baked into the photons (picture_bake): once the scene
      stands, every photon gets the shown colour of the photons around it (every 4th, 160 far, faces turned to
      each other) as light, over 32 frames; kept till the scene changes. Not yet: walls between them (light leaks
      through a thin wall), more bounces, kept on the disk with the scene ("3D-avi", ENGINE_IDEAS point 10).
  11. *Light probes, volumetric lightmaps, Adaptive Probe Volumes* (U APV, UE volumetric lightmap): points in the air
      that keep the light, so moving things are lit by the baked light. Photon: **[no]** - a probe is a photon of the
      air.
  12. *Real-time GI*: UE Lumen (software tracing through distance fields and a surface cache, or hardware rays), U
      Enlighten and SSGI (screen space). Photon: **[no]** - closest to us: each photon gathers the light of photons it
      can see (a radiosity of photons), spread over frames as the companies are.
  13. *Ambient occlusion*: SSAO, GTAO (U, UE), distance field AO (UE), ray-traced AO. Photon: **[have]** (v3.4.81) -
      short rays out of a photon's face (up to 14 ways, 60 far) against the boxes; the sky's light less by how many
      meet one. Not yet: the models' own points (only their shadow boxes count).
  14. *Reflections*: reflection probes / captures (both), screen-space reflections (SSR, both), Lumen reflections,
      ray-traced. Photon: **[part]** - the sky in metal; next: the photon the mirror ray hits.

  **LIGHT - air, sky, the camera**
  15. *Sky and atmosphere*: UE Sky Atmosphere, U Physically Based Sky (the sun's colour by the air it goes through).
      Photon: **[have]** (v3.4.80) - the sky from high up to the horizon by the sun: orange and dusk violet when it
      is low, the sun drawn on the sky, the picture graded warm.
  16. *Fog and volumetrics*: exponential height fog, volumetric fog with light shafts (both), volumetric clouds.
      Photon: **[no]** - photons of the air with A low would be it.
  17. *The camera's work after the picture*: auto exposure (eye adaptation), tone mapping (ACES / filmic), bloom,
      colour grading, depth of field, motion blur, lens flare, vignette - UE post-process volumes, U Volume. Photon:
      **[part]** (v3.4.80) - exposure that follows the picture's brightness, a tone curve with a shoulder, bloom
      (picture_post, asm; Settings: Exposure + tone, Bloom; Profiler: a line). Not yet: depth of field,
      motion blur, lens flare, vignette, the PostProcessVolume carrying the numbers.
  18. *Upscaling and the time between frames*: TAA, UE TSR, U STP, NVIDIA DLSS, AMD FSR, frame generation. Photon:
      **[part]** - Temporal 2x, upscale, carried frames, the meter (the road to our DLSS, Profiler).
  19. *Geometry that costs nothing*: UE Nanite (virtualised meshes, as fine as the screen), U GPU Resident Drawer;
      Gaussian splatting outside both. Photon: **[part]** - models as clouds of points (v3.4.71), one photon a cell.
  20. *Path tracing* (UE Path Tracer, U HDRP path tracing): the reference picture, slow. Photon: **[no]** - would
      give us the picture to measure our own against (the meter).

  **PHYSICS**
  21. *Rigid bodies*: mass, velocity, gravity, forces, sleeping. UE Chaos, U PhysX (Rigidbody), U Physics / Havok
      for DOTS. Photon: **[no]** - Play moves things by Logic only.
  22. *Colliders and collision*: box, sphere, capsule, convex hull, mesh; collision channels / layers; continuous
      collision (CCD) for fast things; raycasts and overlaps. Both. Photon: **[part]** - BoxCollision in the
      Inspector shows only; the models' shadow boxes (v3.4.72) are ready-made colliders; planned: `collide` (three
      projection grids, ENGINE_IDEAS point 8).
  23. *The step of physics*: a fixed time step apart from the frames (U FixedUpdate, UE substepping), interpolation
      between steps, async physics. Photon: **[no]** - to come with 21.
  24. *Physical materials*: friction, bounciness, the surface's kind (for sounds, footprints). Both. Photon: **[no]** -
      a texture's level could be it (a socket `physics`?).
  25. *Joints and constraints*: hinge, fixed, spring, configurable; U articulation bodies (robots). Photon: **[no]**.
  26. *Characters*: a character controller (kinematic, steps and slopes; UE Character Movement), ragdolls (UE
      Physics Asset, physical animation). Photon: **[no]** - PlayerCharacter moves by Logic.
  27. *Destruction*: UE Chaos Destruction (geometry collections, fracture, fields). Photon: **[no]** - a cloud of
      points breaks easily: its photons given velocities (we have the fire's spreading already).
  28. *Cloth, hair, soft bodies*: UE Chaos Cloth, Chaos Flesh, U Cloth. Photon: **[no]** - points tied by springs.
  29. *Vehicles*: UE Chaos Vehicles, U Wheel Collider. Photon: **[no]**.
  30. *Particles and fluids*: UE Niagara (with Niagara Fluids), U VFX Graph (GPU particles colliding with the depth)
      and the Particle System. Photon: **[part]** - photons that live by rules are almost particles; they do not move.
  31. *Water and buoyancy*: UE Water plugin, U HDRP Water. Photon: **[no]**.

  **What we have that they have not** (to keep): the light of every photon by rules that live (T, W, X, H, A, the
  sockets) - a texture that is a small program on the texture, not on every dot of the screen; the shadows as rays
  with no shadow map; a body as points with no triangles.

  **A proposed order (Claude) - the owner to choose:** (a) the light of the air and the camera: sunset colour (15),
  exposure, tone mapping and bloom (17) - cheap, the picture looks finished at once; (b) more lights (1, 2) and the
  highlight that follows the eye (3); (c) ambient occlusion and soft shadow edges from the neighbours and the boxes
  (8, 13); (d) the light that bounces - baked photon maps first (10), then the photons gathering from one another
  (12); (e) physics: `collide` and rigid bodies with a fixed step (21 - 23), then destruction as photons flying (27);
  (f) fog and light shafts (16), particles that move (30).

- [ ] **T127. A memory "zipper" (the owner, 14 October 2026).** "Can a zipper go through the data of a bank and zip it,
  with a database of bit patterns written beforehand ... shortening the information would raise the MT/s." [Claude:
  general zipping (LZ, deflate) loses - a core undoes it at 2-4 GB/s and reads memory at ~20; what wins is cheap coding
  with a dictionary made beforehand, as the owner says: a block of noughts one bit, numbers near a base kept as small
  differences, frequent patterns by their number (known as FPC and BDI: 1.5-2x the effective bandwidth, in hardware).
  In software it pays only where data is foreseeable: Photon's buffers (half floats already 2x), the T axis, textures,
  the database's tables. Next: a lab trial on real memory contents - how much it shrinks, what decoding a byte costs.]
- [ ] **T128. Vatman's own instructions for the engine (the owner, 14 October 2026; with T97).** "Instructions the chip
  has not got - a square root, E = mc2 - for the 3D." [Claude: Vatman makes them out of the real ones (AVX2/FMA, the quick
  reciprocal root and one Newton step) and runs them a whole row at once, on the cores or the Intel chip: the gain is no
  interpreter, one pass, the best road chosen per kind. First for Photon: light on a point (key 7), the move over time,
  the tone; then root, reciprocal root, dot, cross, matrix x points, smooth least, a step along a ray, mix.]
  (And to T117: a pager on the disk gives MORE memory, never faster - a disk is 10-400 times slower and 1000 times later.)

- [ ] **T129. The drawers for the system only; everything of the user in the database of Base (the owner, 14 October 2026;
  to talk through).** "The drawers stay for the operating system ... the database of Base for everything of the user and
  for program objects that do not come with Ninux - so the drawers can be locked, and the other is fast, at hand, can be
  used for anything the user needs, without the limits we have now." [Claude: the 63 places a table is what bit us three
  times in v3.2.04 - v3.2.06 (Source pushed off the desk, the drawer system full). To decide: how a program in the
  database is started and found by its name (the kernel finds objects in the cabinet), how the Sentinel judges what
  lies there, how its sums are kept (base_check does it for the tables already), what the desk shows of it.]
  [Claude, v3.3.96: the talk-through is answered by T154, the store (docs/STORE.md) - the same idea, made since: the
  cabinet keeps the system only and is written by the build and maintenance mode; everything of the user's lies in the
  store behind the source - Base's tables first (base/..., v3.3.16), drawers as deep as one likes, hidden and sealed.
  The four questions: (1) started and found by name - a program kept in the store with its SHA-256, started from it
  with a user's rights (v3.3.21 - 22); (2) judged - its SHA-256 checked as the Sentinel checks the system's; (3) sums -
  every piece, the list and the root sealed (HMAC in the kernel, no program sees the key); (4) the desk - Explorer's row
  "The store". Left of T129: the store's step 6 (the roll-back closed; the store on the machine's own disk) and Base's
  old place retired once the owner says so. To close when the owner agrees.]
- [x] **T130. [v3.2.67: done - the vault, Desk2's "Auth ...", verify sockets; to come: a PIN / biometrics instead of the administrator's password, subscriptions' end dates] Auth at the level of the system (the owner, 14 October 2026; to talk through).** "A right click on a
  functional object, a menu Auth: login / password / API keys / a serial key - entered ONCE and locked, never again; the
  desk version authenticates with a password, a phone with biometrics, a PIN, a face ... at the level of the system:
  one password or your own biometrics; the program has its Auth loaded and locked, in case someone asks it of the
  program itself; then at the server it presents itself - you do not have to remember." [Claude: the system's one key
  (the Administrator's, as Source already uses) unlocks a locked store of each object's secrets; a program asks the
  system for its own secret by its socket and never sees the others' (the relay rule); the right-click menu is the
  desk's (Desk2) - the system sockets of an object (VIEW, HIDE, LOCK ...) get AUTH beside them. Joins T110
  (Authenticator) and T109 (biometrics).]
  **The owner again (1 December 2026) - verification sockets**: "any functional object, for example a game, can have
  extra sockets - verification sockets: a right click and fields for an API key and Secret and a Serial Number. When
  someone makes software or a game and you fill the serial number socket, or a bot needs an API key and secret, you
  shove them inside with a right click and the verification is automatic. Launchers sometimes need verification - it
  could be automated or semi-automatic if the carrying object holds the information and verifies internally instead
  of asking all the time; demos or subscription-based software can unlock that way." [Claude: the object declares
  its verification sockets in META (`auth:serial`, `auth:api_key`, `auth:secret` - which fields, and the socket that
  checks them); Desk2's right-click menu shows a form for those fields only; what is entered goes into the object's
  locked Auth part (T130), bound to the machine's key (`whoami`) so it does not work copied elsewhere; at start the
  object's own check socket runs by itself - offline (a signature from the maker over serial + machine key) or online
  through the relay (Ask / NET) - and answers full / demo / expired; a subscription keeps its end date in the same part
  and is checked again only when that date passes. A launcher's login becomes the same thing: asked once, then
  presented by the object itself.]
- **Decided by the owner (14 October 2026)**: the small games (Sudoku, Solitaire, Chess ...) and full-screen 3D programs
  belong to META, not to NET (NET is instead of a browser) - they are NOT made into NET pages under T122.

### A. The desk

- [x] **T01. Stripes and tears when the desk is split in 4 or in 9** - as if lines of a refresh. [Mended in v3.0.93; the owner: "works, no stripes any more".]
- [x] **T02. Studio and Interfacer lose parts of their window while they are moved** - horizontal bands of the window missing; they come back when the window is let go; only while moving. [Mended in v3.0.94; the owner: "the problem is mended, it no longer tears".]
- [ ] **T03. More desks when the screen is split (multibox)** - split in 4 or 9 the owner sees one desk only and does not know how to start more. Wanted: a function of the system that starts a multibox - several desks, each in its part. [Today a part shows a running program's window; there is one desk, task 0.] [v3.4.00: a click on an empty part asks the desk for a program; it starts and the screen is split again. Left: a desk of its own in every part; keys and the mouse to a part while split.] [v3.4.28: keys and the mouse to a part while split - an active part (Deskset, "Split screen: a part made active by": a click - ESC makes the screen whole with it in front; or a double click - one click makes it whole as before); the kernel turns the mouse from the small picture to the program's own window (kernel/New.kasm, split_forward; split_mode 0x33). Left: a desk of its own in every part.] [v3.4.41 - the owner, 5 December 2026: split in 4, "everything is barely visible, the text cramped and pixelated"; a double click did not take. So: **Side by side: 4 / 9** in the start menu - the windows laid in tiles at their own size (the kernel's tile_service, 0x35, tile_windows in py2asm: moved, given the part's size, laid out anew by their programs, as when made whole), nothing made small, keys and the mouse as always; a program started or ended - laid again; "Side by side: off" (or a double click on a bar) puts each back. "All at once" (the small pictures) stays as an overview.]
- [x] **T04. Drag and drop** - not sure it works as wanted: an icon taken hold of sticks to the mouse and goes with it. [v3.1.02: written in Desk2; to be seen by the owner.]
- [x] **T05. Resizing of windows** [v3.1.02: the kernel can, for a program that asks for its size; Files does - seen by the owner on v3.1.03. Left: then the other programs, one by one. v3.3.06: the outline while the corner is held.] [v3.4.01: Console, Search, Mail, Ask, Device, Projector compiled by the new py2asm in the place of their old objects, following their size. Left on purpose: the fixed panels (Calc, Copycat, Phone, Keys, Widgets, PyNamp, Paint, Nest, Chronos); Notepad has Npad.] [v3.4.26: closed - every program that should follow its size does; the fixed panels stay fixed on purpose.]
- [x] **T06. Snapping of windows** - to an edge, to one another. [v3.1.02: written; to be seen by the owner.]
- [x] **T07. Alt + Tab** - from window to window. [v3.1.02: written; to be seen by the owner.]
- [x] **T08. The interface can slide** [Closed v3.4.41 - the owner, 5 December 2026: lists slide; the wheel is NOT tried on a machine (his mouse's wheel is broken) - closed with that warning, expected to work. Pages and panels, a USB wheel: new tasks if wanted.] - the system cannot slide anything yet (lists, pages, panels). [v3.4.02: pyton/slide.ptn - a list held and pulled goes with the hand and glides on when let go; Files first. Left: the other lists, pages and panels, the mouse's wheel.] [v3.4.11: every list. v3.4.20: the mouse's wheel - PS/2 in the kernel (mouse_wheel), three rows a notch in every sliding list. Left: pages and panels, a USB mouse's wheel.]
- [ ] **T09. The desk slides** - Shift held, an empty place of the desk pressed, and the desk is slid as on a phone, in any direction. [v3.4.03: done - Shift held, the desk pulled; to be seen by the owner.]
- [ ] **T10. The desk slides freely or by a grid** - a choice. [v3.4.03: done - the desk's menu, "Slide: by pages / freely".]
- [ ] **T11. The desk without an end, with parallax** - as in games; an option that is on only if one wants it so. [v3.4.03: done - "Parallax: on" in the desk's menu, freely only.]
- [ ] **T12. XML** - a format that helps make the interface fluid. [v3.1.03: read and written in PyTon (pyton/formats.ptn), tried. Left: an interface drawn from such a description - with T45, Interfacer.] [v3.4.04: pyton/uiform.ptn draws a window from a form in XML, JSON or CSV; the program Forms. Left: Interfacer and Studio using it (T44, T123).] [v3.4.42: Interfacer's Save also writes the page as a form (NAME_form, uiform's XML - Forms F4 and any program draw it), its Load takes a form in XML, JSON or CSV (NAME_form or a text NAME) and makes its items parts; Studio edits a form as the text it is. Left: uiform's own slider, a title kind (Interfacer's title and slider become labels in a form).]
- [ ] **T13. JSON** - the same. [v3.1.03: as T12.] [v3.4.04: as T12.]
- [ ] **T14. CSV** - the same. [v3.1.03: as T12.] [v3.4.04: as T12.]
- [ ] **T178. The taskbar's bubble opens and closes, always (the owner, 5 December 2026)** - *his words*: "a click of the
  mouse on the bubble should open it or close it, always: if it is open, minimise it; if it is closed, show it - one of the
  two it does not do." [v3.3.98: Desk2 only showed (task_focus), it never put a window away. Now the bubble asks the
  kernel to flip it (programs function 0x2e, `task_flip` in PyTon): the window in front is put away; one put away, or
  lying behind another, comes to the front with the keys - as Windows' taskbar does. To be seen by the owner.] [v3.3.99: the right
  button on a bubble - its own menu, Close for now (the owner: "others we may add"); by the program's place
  (function 0x2f, `task_close`).]
- [ ] **T179. Pine: Windows games on NinuxOS - Wine, or our own port of it (the owner, 5 December 2026)** - *his words*:
  "can we get Linux's Wine running, or, since it is open source, make our own version so we can run Windows games?
  the port will be called Pine." [Claude's view, not begun: Wine is open (LGPL - our own version may be made, what is
  changed in Wine's own files is published), but it is not one program: it is the Windows calls written over a POSIX
  system (Linux's calls, threads, files, X11 / Wayland), and the games' DirectX goes through DXVK / vkd3d to Vulkan and
  a GPU driver (Mesa, NVIDIA's). NinuxOS has none of these, so Wine as it is cannot just be compiled for us. Three
  ways, smallest first: (1) **Pine in the guest** - Wine run inside `guest linux` (kernel/GuestLinux.kasm, Linux 6.12),
  its picture and sound carried to the desk and the keys and mouse back (as RelayPlay, T166); quickest, but a 3D game
  wants the GPU in the guest (passing the GTX 1050 through - with T142, T66 Gearbox). (2) **Pine of our own for the old
  and 2D games** - a loader of PE files (.exe, .dll) in a nest of their own (no virtual machine, as T165 named it) and
  the Windows calls they use made ours, kernel32 / user32 / gdi32 / DirectDraw / DirectSound / winmm / dinput first,
  taken from Wine where it fits (its tables, its logic); every call maps onto NinuxOS's own (the window, the drawing,
  the keys, the sound) - a game of the 1995 - 2005 kind runs this way. (3) **Pine with 3D** - Direct3D 9 / 11 onto
  NinuxOS's GPU path (T142) as DXVK does onto Vulkan; the biggest, it needs our own GPU driver first. The order
  proposed: (1) to see a game at all, then (2), (3) last. The games' anti-cheat and the DRM that check the kernel will
  not run in any of the three.]
  **The way (1) step by step** (the owner, 5 December 2026: "write them out"; `guest linux` today has 512 MB, the
  processor, the timer and the serial line only - no PCI devices, screen, disk, network, sound, keys): (a) **the screen**
  - the guest's frame shown in a window of the desk (its memory GL_FRAME is there already, the 3D test leaves frames in
  it) - a framebuffer the guest's Linux draws into (simplefb / a small virtio-gpu); (b) **the keys and the mouse** (the
  wheel of v3.4.20 too) carried into the guest - a virtio-input or a PS/2 shown to it; (c) **a disk** - a place of the
  guest's own on NinuxOS's disk (virtio-blk) where Wine and the games stay and are kept; (d) **the network** - or the
  game taken down by NinuxOS (NET) and handed to the guest's disk; (e) **the sound** - the guest's (virtio-snd or an
  HDA shown to it) played by NinuxOS's sound; (f) **more memory** - 2 - 4 GB for Wine and a game (512 now); (g) **the
  GPU for 3D** - the GTX 1050 passed into the guest (VT-d / IOMMU: its windows into memory locked to the guest's),
  NVIDIA's or Mesa's driver inside; the hardest piece. After (a) - (f) the 2D and the old games run; (g) for 3D.
  **The hybrid way (the owner, 5 December 2026: "or our own Pine from Wine's source, and the guest loaded only with the
  3D renders")** - the one proposed: Pine runs on NinuxOS itself (the way (2): the PE loader and the Windows calls,
  Wine's source taken where it fits) - its window, keys, mouse, sound, files and network are NinuxOS's own, so (a) -
  (f) are not needed in the guest at all. Only Direct3D goes to the guest: Pine writes the game's 3D calls into a
  ring in shared memory (as VirGL / Venus carry a guest's GL / Vulkan to a host - here the other way round), a small
  program in the guest's Linux plays them through DXVK / vkd3d onto Vulkan and the GPU's driver, and the finished
  frame comes back through GL_FRAME into Pine's window. The guest is then a renderer only - no screen, disk or keys of
  its own; it needs (f) (less: 1 - 2 GB) and (g). The order: Pine's 2D (games without 3D, on NinuxOS alone), then the
  3D ring with the guest rendering in software (lavapipe - slow, but shows the way works), then (g) and the real GPU.
  The cost to watch: every frame's calls cross into the guest and its picture back - on one machine through shared
  memory, so a copy of a frame (8 MB at 1080p, a few ms), not a network.
  **Correction (the owner, 5 December 2026: "we tested it already with guest vbios; guest linux ... the card worked and
  ran the tests on the 1050")** - (g) is there, for tests: T142, v3.2.66 - the guest on a core of its own (`guest
  start`, `guest vbios`), nxgpu on the GTX 1050 Ti, the `gpu` library (pyton/gpu.ptn: commands to the guest, models
  kept on the card, the frame back), Gpu3d and MarsCraft seen working on the Y520. So the hybrid way's renderer
  exists in its first form: Pine's 3D is a translation of the game's Direct3D calls into that same command path, not
  a new one. Two depths: (i) Direct3D (8 / 9 first - the old games) turned by Pine itself into the `gpu` library's
  commands, nxgpu draws - needs what nxgpu lacks (T142 1: textures; shaders as the games bring them - the big part);
  (ii) NVIDIA's own driver in the guest (T142 "later still": 580) with DXVK / vkd3d over its Vulkan - the full
  Direct3D 9 - 12, Pine only carries the calls across. (i) first for the old games, (ii) for the new. What T142 has
  left counts for Pine too: frames without the kernel's copy (2) and the GPU ready by itself at boot (3).
  **The whole plan, in detail: docs/PINE.md** (v3.4.24; the owner: "write in detail how it can be done, we will think
  about it when we get there") - the loader (PE, 32 bits by a segment the kernel gives, the nest), the Windows calls in
  order (kernel32, user32, gdi32, ddraw, dsound, dinput ...), the 3D's three depths (nxgpu's commands; wined3d or
  Gallium Nine in the guest over Mesa - the first real step; NVIDIA's 580 with DXVK - nouveau cannot raise a Pascal
  card's clocks), the ring, the eight steps, what will not run, and the big questions (C in NinuxOS, threads, memory).
- [x] **T180. The keyboard (sometimes the mouse) stops after the machine stands idle a while - kept awake (the owner,
  5 December 2026)** [Closed v3.4.41 - the owner, 5 December 2026: "the machine sits long because we write, it does not happen" - with the PS/2 watchdog of v3.4.34 the hang is not seen any more.] - *his words*: "after some time idle the keyboard hangs, to check what it is and keep it awake;
  sometimes it is the mouse." Not looked into yet. Where to look first: (1) the PS/2 controller - a byte left unread
  in the port (0x60) blocks the next IRQ 1 / 12, or a packet out of step after a pause (mouse_byte's resync; with the
  wheel since v3.4.20 the packets are four bytes); a watchdog that reads the port when it says full while no IRQ came
  for long; (2) USB keyboards and mice - the hub or the device suspended by itself (selective suspend), xHCI's event
  ring or the interrupt transfer not renewed after an idle stretch; the port's power kept on, a transfer re-armed if
  nothing came back; (3) the machine's own idle - the EC / ACPI turning the built-in keyboard off, the CPU's deep
  C-states (hlt in mux_input) and an interrupt lost on waking; (4) on the Y520 the keyboard and the touchpad sit
  behind the EC (PS/2 emulated) - test there and in QEMU with a long pause. Kept awake: a heartbeat every few seconds
  while idle (the controller's status read, the USB transfers checked) and a line in the log when one had to be woken.
  [v3.4.34: (1) done - ps2_watch (kernel/New.kasm, from split_step every loop): twice a second, a byte waiting in
  the PS/2 port that no interrupt took is taken as the interrupt would (ps2_take); the keys and the mouse share the
  controller, so one lost interrupt silenced both for good. The log says `[ps2] a byte waited ...` the first time and
  every 64th - if the owner sees it after a hang that did not come, this was it. Left: (2) USB keyboards and mice, if
  the hang is seen with one; (3) - (4) if it still comes with the built-in keys.]
- [ ] **T181. From OOP to OP: ported code rewritten into objects, not translated (the owner, 5 December 2026)** -
  *his words*: "parts of the OOP code will be rewritten to be OP compliant - everything is an object, it has the
  functions it needs, you call it and it runs them locally; data is source or product, no more complex than that;
  there must be a simple way to see a thing as it is in OOP and say AHA, this is how it is turned." The AHA sheet:
  docs/OOP_TO_OP.md (v3.4.35) - a table of OOP patterns and what each becomes (a class -> an object with sockets,
  an instance -> a source, a method's answer -> a product, inheritance flattened - the object carries the functions
  it needs, small value classes melted into numbers and lists, state into the source), one example both ways, and
  how a port goes (checked by the same sources giving the same products). With T160, T165, T179 Pine, Trainman.
  The first real port (v3.4.36): pyfiglet (MIT) -> the object `figlet` (apps/Figlet.asmo; the font font_standard),
  same products as the original - test/figlet/figlet_test.py, 722 cases, 0 differ. Left: bigger ports by it
  (T160, T165).
- [ ] **T182. pup - packages for PyTon, and a socket `imports` in the next ASMO standard (the owner, 5 December 2026)** -
  *his words*: "an import for PyTon like pip - pyp or pup ... installed through CMD; it would make some programs easier,
  instead of 80 lines it may be 800 or 8000 ... an import socket for the next iteration of the ASMO standard - a mark
  whether it allows or uses ... a carrier socket with the imports straight in the package instead of installing them
  apart, or autoimport with a list of what has to run ... what it relies on." The pain seen in the Figlet port (T181):
  about 80 lines were PyTon's missing pieces written by hand (words, hex, rstrip of a letter, `in` with an empty text),
  not the port itself. Plan: (a) **pup**: a package = a text object of PyTon functions (`pup_strings`, `pup_re` ...),
  signed like any object; `pup add NAME` in the shell takes it in, `pup list`, `pup drop`. (b) **META `imports`**: the
  program says what it relies on (`imports: pup_strings 1, pup_re 1`); py2asm puts the used functions in at the build
  (nothing to install for the program to run - the carrier way), and the cabinet knows who needs what. (c) **autoimport**:
  a program whose import is missing is not refused - the shell is told what to take (`pup add ...`), does it and closes.
  (d) a mark in META: `imports: none` (stands alone) or the list - seen in the META card. Start with the pieces Figlet
  wrote by hand, as `pup_strings`.
  **Done (v3.4.38):** (a) without the network: pup/NAME.ptn -> the text object pup_NAME (drawer pupkits); in Deskoff
  (ring 3, not the kernel - the owner) `pup list`, `pup show NAME`, `pup needs PROGRAM`, `pup add TEXT NAME`;
  (b) `from pup_NAME import ...` built in by py2asm, META `imports` written by it; (c) at the build: a missing
  package stops it with its name; on the machine `pup needs` tells; (d) seen with `pup needs`. pup_strings is
  the first (from Figlet). Left: the META card showing imports; packages fetched from another machine (reach);
  more packages as ports need them.
- [ ] **T186. Trust by key, not by code - the owner's question (v3.4.50): the system open source, a hacked version
  that goes round everything?** Nobody can stop a changed copy running on its own machine, and bits hidden in open
  code are not hidden. What stays secret in the open is a key (Kerckhoffs) - the owner's own, one per person and
  machine. So: (a) the person's data enciphered by the person's key - a hacked system reading the disk gets noise
  (so it is: T140, T88); (b) on the owner's machines only code signed by the build AND by the owner's key runs or
  installs (updates, packages, a new system on the disk) - a hacked build cannot be put on them; (c) a circle of
  machines: mnet takes only machines whose keys the owner admitted once, by their fingerprint (as a Bluetooth
  pairing; T78 keeps them already) - a hacked machine may join the net with a key of its own, never the circle;
  (d) a measured start (TPM, T185 (f)): a machine proves to the others which build it started, so a peer can refuse
  a changed one; without it a hacked version can say it is the true one. No blockchain is needed: signatures and
  a circle of keys do it, lighter.
- [ ] **T185. The guards that wait for hardware or a piece of their own (from T81 - T89, v3.4.43)** - what is
  left of the protection list once the software is done: (a) T81 the VT-d / AMD-Vi fence (the DMAR table) and
  the bus-master bit of devices we do not drive - tried on the machine first (a blank screen if it is the GPU);
  (b) T82 the maker's microcode loaded at the start, a word that keeps the second thread of a core off; (c) T83
  Rowhammer - the processor's counters of cache misses per program read at each turn; (d) T84 a GPU's picture
  memory wiped, once a GPU driver keeps a program's pictures; (e) T85 the disk by a share for each program;
  (f) T89 a measured start through a TPM driver (T74's sums its first measurements).
- [ ] **T184. Printer's network send and its relay box - found by Claude's QEMU test (v3.4.42, T103)** -
  test/qemu/qc_printer2.txt (Deskoff sets the printer up and hands the text; host: test/qemu/printer_listen.py).
  Seen: (1) the Test page "Handed to office", but what reached port 9100 was 494 bytes of an old DHCP frame (the
  `cSc5` mark), not the page - net_ask (the network door 0x150, the old core's TCP) sends a stale buffer; to look
  whether other programs' net_ask (Mail, Reach, pages) send the same; (2) `relay Printer TEXT` was taken by the
  relay (its length back) but Printer's relay_has never saw it - not the stack pointer relay_has hands (tried: no
  change). Both to be found with the serial log and the kernel's chan_service / the TCP send, one at a time.
- [ ] **T183. The overhaul - every program known, every QC point clear (the owner, 5 December 2026)** - *his words*: "the
  system looks stable after each iteration, but there are many things now and one by one will take terribly long ...
  at one point an overhaul of everything, to smooth it, with quality, when it is explained from the context of the
  conversations what is what in full and how it was explained what it must do ... some things are written but do not
  look familiar, I even forget which program we wrote for what." So: (a) a page of every program and object - what
  it is for, who asked and when, its state (works / partial / waits a test), where it is reached; (b) docs/QC.md
  rewritten so that each point says the program, where to find it, the exact steps and what must be seen - nothing
  that needs the conversation to understand; open points grouped by program, not by version; (c) then the programs
  gone through by that page, the unfinished ones finished or closed. Until then: the QC points are tried first.
  **Begun (v3.4.39):** (b) as a run sheet - docs/QC_RUN.md (102 open points by program, one pass, in Bulgarian, a
  result arrow each); Deskoff `put`, `show`, `call` so sockets without a window can be tried. Left: (a), (c), and QC.md
  itself regrouped once the results come back.
- [x] **T15. The desk starts first** - "I am tired of typing desktop": the system starts into the desk; who needs the shell goes in from the menu; with no desk - the shell. [Done in v3.0.95; the owner: "the desk is first at the start".]
- [x] **T16. From the shell into the desk by the Windows key** - the other way: tapped twice, so that it is not done by chance. [Done in v3.0.95; the owner: "the double key works".]
- [x] **T17. A loading screen** (the owner, 30 November 2026: keep the lines of the start as they are - no loading screen.)
- [x] **T18. A login screen** (v3.3.07: apps/Login.asmo; Settings > Screen > Login screen) - with the picture of the person from Socials.asmo; under it a few icons: new notifications, new mail, new messages, new updates.
- [x] **T19. Notifications** - the system supports them.
- [x] **T20. An icon for the battery** - the per cent and the charging/low colour were there since v3.0.69, and a
  small crossed battery where the machine has none since v3.1.50, but the icon itself (v3.1.46: "an icon in place
  of the number is what is left of T20") was not. **v3.2.15**: a small battery filled to the per cent beside the
  number - but it widened the taskbar's fixed 42-dot place, and clipped the `>` of the desktop switcher `< 1/1 >`
  next to it (found while fitting T21/T22 into the same corner; not seen before this). **v3.2.16, put right**: the
  number is gone - the icon alone, the same fixed place as the crossed one always had, filled to the per cent in
  the same colour it was (green, red under 15%). Seen in QEMU with the switcher whole (test/qemu/q_v3_3216_curtain.txt).
  The Y520 has a real battery to show it on.
- [x] **T21. An icon for Wi-Fi** - none is seen; and is Wi-Fi kept in full? [No driver.]
- [x] **T22. An icon for Bluetooth** - none is seen; and is Bluetooth kept in full? [No driver.]
  **v3.2.16, T21 and T22 together**: the taskbar had no room left for two more icons (T20 alone needed the fix
  above), so they stand in the curtain (the top edge, already shows the machine's own CPU/memory/screen/version) -
  a small badge each, bright if a card of that kind answers on the PCI bus, dim if not. **Presence only, said
  plainly**: this is not "kept in full" (a signal level, a connection) - there is no driver for either yet, and
  most laptops carry Bluetooth behind an internal USB bus, not PCI, so a machine that has it may still say "not
  found" here (apps/Acpi.asmo, `_net_once`, piggy-backed on the existing once-a-minute "battery brief" call - no
  kernel room touched; `wifi_status`/`bt_status`, read by any program). Seen in QEMU (q_v3_3216_curtain.txt): both
  dim, since QEMU's PCI bus has neither - correct, no crash. The Y520 has a real Wi-Fi card to show the bright
  case; waits for the owner to try it (and for its actual kind, if "not found" there too - USB, likely).
- [x] **T23. System programs in the start menu, not on the desk** - copycat need not be on the desk; calc, chronos, notepad, paint - system programs somewhere in the start menu. [v3.1.01: written - the drawer `system` and "System programs" in the menu; to be seen by the owner.]

- [ ] **T66. Gearbox** (the owner, 11 October 2026) - so that drivers need not be written: on a Windows machine the driver that is loaded there (NVIDIA's, say) is cloned; in NinuxOS a program, the gearbox, loads the clone and gives it everything it needs - the driver is Windows' own and believes it runs on Windows; the gearbox makes only what it asks for and passes it a stream of what is to be worked on: a tunnel in and out of the closed clone. [Claude: the idea is real and has been done - for the drivers of network cards (ndiswrapper on Linux ran Windows' Wi-Fi drivers for years), because a network driver speaks to Windows through one small, written-down gate (NDIS: some hundreds of functions). There it is the best way to Wi-Fi without a driver for every chip, and worth doing. For a GPU it is another size of thing: a graphics driver is two halves (one in the kernel, one inside every program that draws) that lean on the whole of Windows - its memory manager, its scheduler, its graphics kernel with thousands of calls, Direct3D above - and are signed and check where they run; to carry one is to write a large part of Windows anew, which ReactOS has tried for twenty-five years. Surer roads to a GPU: the picture the firmware gives (as now); the makers' open drivers of Linux read and written anew (Intel, AMD; NVIDIA has opened its kernel part); virtio-gpu in a virtual machine. A cloned driver is the maker's: a person may carry his own from his own Windows, the system may not come with it. To decide: begin the gearbox with Wi-Fi.]

- [x] **T163. No shadows left behind (the owner, 4 December 2026)** - *his words*: "there is shadows left after
  programs were closed or minimized so hard refresh after or bug clearance". When a window closes or goes down to the
  taskbar, the place it stood - and its soft shadow (window_shadow, 4 dots lower, 10 wide), and the outlines of the
  closing (T150) - must be drawn anew from what lies under it: the desk's picture, the icons, the windows behind. First
  find which way leaves them (close by ESC, by the red button, by kill, minimised, a program that ends by itself), then
  one repaint of the whole place with its shadow's margin; a full repaint of the desk as the last resort. [v3.3.33: a window that closes has the whole screen composed again (mux_free_task) - Langs left a pale ghost of itself, now nothing (seen in QEMU). Left: minimising (a program whose META names its buttons), a program `run` inside Deskoff.] [v3.4.05: a window put away composes the whole screen again (park_whole); Deskoff takes its window back after `run`. To be seen by the owner.] [Closed v3.4.40 - the owner, 5 December 2026: "no traces are left any more, close this point".]

- [ ] **T201. The taskbar sometimes flickers (the owner, 5 December 2026: "the taskbar sometimes flickers").** Not
  begun. To find first when: on a window's move, on the clock's minute, on a program's start, on the bubble (T178)? -
  likely the taskbar drawn in two steps (wiped, then drawn) on a frame the screen shows between them; then the fix:
  drawn whole off the screen and put at once, or drawn only when something on it changed. To be seen by the owner.
  **v3.4.78 (tried in QEMU), two causes mended:** (1) once a second the desk drew the tray again though nothing in
  it changed - with the theme glass the whole bar put back and drawn anew, with the plain look the tray wiped and
  drawn; now only when what it shows changes (_tray_key: network, Bluetooth, battery, the bags lit, the look). (2) A
  notice going away after five seconds drew the whole desk anew, the taskbar with it; now what lay under it is kept
  (rect_save) and put back. In QEMU the bar stayed the same over seconds; the notice's way was not seen there. Left
  as it was: a program started or ended draws the bar whole (one blink, rarely). The owner to say if it still blinks.

### B. Languages

- [ ] **T24. Support for more languages laid in** - a list is made and every language is kept, as far as can be.
- [ ] **T25. The first languages** - those most people speak, to cover more of the world now: Spanish, Russian, Mandarin, Hindi (beside English and Bulgarian). [v3.0.97: Spanish and Russian begun - the way is made, 125 texts each, seen by the owner: "the languages are tried and work"; Mandarin and Hindi wait for letters of more than one byte - their letters are fetched (v3.0.98).]
- [x] **T156. A program's language is its own pack, the user's to change (the owner, 4 December 2026)** - *his words*:
  "each program can have .lang or other file easy to get user modified or language tree and users can fit their own
  language easy, not like hardcoded so much ... it's a pain for a program to be always english and people can't
  properly use it just because they can't enforce their own language if they so want ... like movie sub change easy
  and peasy." So: every program carries its texts as a pack of its own (English and the translation, line by line, as
  a subtitle file is), packed for it when it has none; a fan's or user's pack is enough to share it; the system picks
  it up without a new build. [v3.3.30: begun - the build makes a language TREE for each language (tree_es, tree_ru:
  a section a program, a line "English, a tab, the translation", like a subtitle file), in the drawer `locales`; Langs
  changes it and makes the table lang_XX from it, no build; the programs' own texts now pass the translation (the
  kernel's door, programs function 0x11 with 1). Left: a program's section taken out as a pack of its own to share,
  and taken in again.] [v3.4.31: done in Langley -
  E puts the chosen program's texts out as the object pack_XX_NAME, I takes such a pack in (each line whose English
  the program has gets the translation; F2 keeps and speaks it).]
- [x] **T157. Langs - the system's program that opens a program's language pack** (the owner, 4 December 2026: "special
  program of the os that can open a language pack of a program ... and can edit and replace, what needed") - a program
  chosen, its pack shown English beside the translation, a line edited, the pack kept and the program speaks it at once.
  [v3.3.30: apps/Langs.asmo, in the drawer system - L the next language, Tab programs / texts, Enter changes a line, F2
  keeps the tree and speaks it (the table of a system language is changed only with the administrator's password).]
- [x] **T158. PyTon's own files called .ptn** (the owner, 4 December 2026: "call and retrieve all system .py files as
  .ptn PyTon to distinguish and get distinct from the Python a bit") - the libraries of the system written in PyTon
  (pyton/look.ptn, formats.py, packed.py, storehere.py ...) become .ptn; py2asm finds them so; real Python still runs
  them for pyton/test.py. The compilers and tools stay .py: they are Python. [v3.3.30: the 20 libraries are .ptn;
  py2asm takes them (and a program's own library, .ptn or .py); pyton/ptn.py teaches real Python .ptn - pyton/test.py
  runs the examples through it, tools/source_container.py takes locked.ptn so.]
- [ ] **T159. Languages kept up with every change (the owner, 4 December 2026: "make it recurrent language update when
  you do something")** - each release that adds or changes texts on the screen brings lang/ up to it (tools/texts.py)
  and writes the new texts in the languages there are. [v3.3.30: kept so - 235 texts each in Spanish and Russian.]
- [ ] **T26. One file with everything the system writes on the screen** - so that the system is translated by translating that file, not piece by piece. [v3.0.96: the file is made - lang/texts.tsv, 2427 texts, and a file for each of the four languages; the system does not use them yet. Needs letters beyond the 256 of the font object.]

### C. The disks

- [ ] **T189. An instance of NinuxOS on every physical disk, each for its own work, entered from the Drive Manager
  (the owner, 5 December 2026).** *His words*: "on every physical disk its own instance ... one disk kept for games,
  NinuxOS in console mode with menus like a PlayStation, because that is its desktop there, and the other the normal
  one ... one disk only an office suite, another the media ... through the Drive Manager with a click you leave one
  instance and enter the other - it restarts and boots there ... like a Linux and Windows dual boot, only it is
  always NinuxOS and the boot is done from inside." Each instance holds only what its work needs: its desk (Desktop,
  Deskoff, Desk2, the console's menu of T167), its programs, its settings; the system's things in drawers as now,
  everything else a database of objects on that disk (T108 / T119 / T129).
  [Claude: not foolish - it is what game consoles and ChromeOS do with profiles, and a clean answer to "one system
  that does everything slowly": each instance starts with less, so it is faster and breaks less. It is T27 (governor
  mode, NinuxOS on every disk) given a purpose per disk. The road: (a) **the instance's card** - an object on each
  disk: its name, its purpose, its desk, its programs, its look, the version of NinuxOS on it; (b) **the Drive
  Manager** - a program (none yet; Puffer writes sticks) that lists the disks and the
  instance on each, and a button "go into it": it writes the next start's choice (a one-time mark the loader reads,
  as UEFI's BootNext) and restarts - the loader then starts that disk's kernel and desk, and the mark is gone, so a
  start that fails comes back to the instance it left; (c) **the console instance** - T167's menu for a pad as its
  desk; (d) **what is shared** - to be decided with the owner: the user's own things (pictures, saves, the key of
  T140) seen from every instance or each its own; (e) a new instance made from the Drive Manager on an empty disk
  (Puffer's writing, with the purpose chosen: games / office / media / all). Not begun.]

- [ ] **T27. Governor mode** - the system written on every disk; one is the governor, the leading one; each disk may have its own version of NinuxOS; all share their space; when one disk fails there is always a NinuxOS on another to mend it from. An idea still, to be worked out.

### D. Programs to make

- [ ] **T190. The programs that come with the system: a browser and an office suite (the owner, 5 December 2026).**
  *His words*: "I need programs: a browser, a port of some kind, in a package with the system, and an office suite
  like Libre - to test loading it through the guest, or a port of an office suite from its source, Libre again."
  Two roads, both to be tried: (1) **through the guest** (kernel/GuestLinux.kasm): LibreOffice and a browser run in the
  Linux guest, their windows shown on the desk - quick to have, heavy; (2) **a port** (T160, T181): a browser with a
  small engine of its own carried over - NetSurf (GPL, C, its own HTML / CSS engine, made for small machines) is
  the right first one, NET (T123) to take its engine or stand beside it; the office suite's parts one at a time -
  the writer first (LibreOffice is MPL 2.0, its source to be kept open as T160 says; AbiWord a smaller step). What
  "in a package with the system" means: in a drawer of the stick, started from the start menu like any program, its
  terms shown at the first start (T191). Not begun.

- [ ] **T191. Copyright, terms of service, licences - read and agreed to at a program's first start (the owner,
  5 December 2026).** *His words*: "we have to put copyright and terms of service messages; in the META of programs we
  can add such slots that are called by themselves at the first start ... or you cannot run the application ... a
  mock-up application made for the case, that does not start unless you have read and agreed to these ... extra
  sockets for data in a new version of the ASMO objects where these are held and called at the first start."
  The road: (a) **the ASMO object's new slots** (a new version of the head, the old objects still read): COPYRIGHT,
  LICENCE (its name and text - GPL, MPL ... for ported code with where its source is), TERMS, PRIVACY - each a text
  in DATA, named in META; (b) **the first start**: the kernel's start of a program (programs function 0) asks
  whether this machine (later this user) has agreed to this program's terms at this version; if not, a window of
  the system shows them - Agree / Do not agree - and only Agree starts it; the answer kept in a drawer (per object,
  per version of its terms: new terms ask again); a program with no such slots starts as now; (c) **the mock-up
  program** (apps/Terms.asmo) that carries all four slots and does nothing but show that it started - to try (b);
  (d) NinuxOS's own notice and licence at the first start of the system (T17 / T18 - the loading and login screens);
  (e) `terms NAME` in the shell shows what was agreed to and when. Not begun.

- [ ] **T199. GICON - icons that move (the owner, 5 December 2026).** *His words*: "GICON, gif icons that are
  little gifs with animations; the system can have such a function natively." An icon may be a short animation:
  a GIF (frames, their times, a palette - read by the system, T54 formats) or the frames of NinuxOS's own kind (an
  ASMO object with a socket `frames`), shown by the desk, the start menu, the taskbar, Bags and Aparathus. Played on
  hover or always (a switch), still when the machine saves power (T197) or the owner asks less motion (T196); the
  first frame is the still icon. A program's META names its GICON; draw() as today stays for those without one.
  Not begun.

- [x] **T200. A program started as its own task cannot call a socket of another program (found 5 December 2026,
  v3.4.68).** ob_call from Engine answered -1 for every program (figlet, a test object rust); from deskoff the same
  calls answer (`call figlet fonts` -> 1, `call rust trigger 3 1` -> 2). The object is found by name (meta_of
  answers, the -2 of "not found" did not come), the socket's own code never runs (its runtime said no error), and
  the kernel says no refusal (Sentinel, gate, keys) - so it is lost between api_ob_call and the code: the
  multiplexer's road for a task (mux_ob_call_gate, mux_object_fresh - a fresh copy of the object in the task's
  memory, no `[mux]` line said) or the ring-3 call under the task's own tables. The same with the 8 MB arena: not
  from v3.4.63. Wanted: a log of which way it leaves (kernel/Kernel.kasm, the alignment check needs padding in
  16s), then the fix; a test: a started program calling figlet. Engine's textures do not need it (v3.4.67).
  **Done in v3.4.69 (tried in QEMU).** The cause was `ownpages` (switched on at every start): with it off the calls
  answered. Two faults behind it: handle_ok (New.kasm) compared the handle with what memory_user_ok left in rax - 0
  when it said no - so a call's object of the cabinet never passed the door; and the socket's code lay in the
  cabinet, closed in the program's tables - the multiplexer's road (a fresh copy in the program's own memory, its
  code open to be run) is now taken with ownpages too, not only on every core (own_call_road). The owner's picture
  of it: the clone in the room was asked for the papers of the one outside.

- [ ] **T187. Aparathus - a phone on the desktop, and later the synced clone of a real one (the owner, 5 December
  2026).** Beside Bags, a second small thing that opens like a widget: a device in the style of an Android phone -
  its own wallpaper, its own settings, screens that slide (the leftmost a news feed, as on the owner's A35), and
  programs inside it as mobile apps. Two kinds of program: (a) those that run only inside its screen, while it is
  open, as apps of a phone; (b) programs of the cabinet pinned to it that go out to the taskbar and run on the full
  desktop. The far idea: NinuxOS Mobile on a real phone and Aparathus on the desk synced - a digital clone of the
  phone over Wi-Fi (a relay), so that while the phone charges or lies in another room its messages, its
  notifications, its apps can be seen and answered from the desk.
  The road: (1) the prototype, made-up contents (v3.4.56: done - below); (2) a small button on the taskbar beside the
  bags (Desk2, as T133) that opens it; (3) a program of kind (a): an object with a socket that draws into a part of
  the screen it is given - Aparathus hands it its screen (the same idea as T03's parts and T176's widgets); (4) the
  notifications of the system (Notifier) shown in its shade; (5) with NinuxOS Mobile (T125) - the sync: a pairing by
  key (T186 (c): a circle of the owner's machines), the messages and notifications carried over mnet, sealed.
  [v3.4.56: the prototype (apps/Aparathus.asmo, an icon on the desk as Bags; `start aparathus` too): the frame, the
  wallpaper (four, chosen in Settings, kept), the status bar with the clock, the notification shade (a click on the
  bar), three screens - the news, home (clock, weather), the pinned programs (+ pins one, a click sends it out to the
  desktop, the right button unpins) - slid by Left / Right, a drag of the mouse or the dots; four mini apps inside:
  Messages (three talks, an answer typed and sent), Phone (a dial pad, no call), Notes (kept), Settings. The news,
  messages, weather and notifications are made up. Seen in QEMU: docs/aparathus_v3456.png.]
- [ ] **T28. Nizon** (the owner renamed it from Ninazon, 11 October 2026) - a program for shopping.
- [ ] **T29. Nether** - a program for second-hand things, like eBay.
- [ ] **T30. A video editor**
- [ ] **T31. A video player**
- [x] **T32. A sudoku game for META**
- [x] **T33. A clone of Airxonix** - a game. (v3.2.43: apps/Airxonix.asmo, in the drawer arcades.)
- [x] **T34. Chess** - a game.
- [x] **T35. Solitaire** - a game.
- [ ] **T36. Blender ported** - the owner has the source of the oldest version there is; it is ported, then version after version is climbed to the newest - so that the port is as sure as the original, and the old versions are there in any case.
- [ ] **T37. Asmodian Codex** - a program for ASMO objects or pieces of code, and for fetching packages (not begun), as Python has packages. A new function too. (v3.2.43: part one - the code of the cabinet, apps/Codex.asmo; the packages wait for NET.)
- [ ] **T38. Holy Bible** - an ASMO program, "just to be there"; who does not want it hides it; to hallow the space of the software. Perhaps asked at installing whether to write it. [The system has no installing and no questions: to decide how.]
- [ ] **T39. A cloud storage program**
- [ ] **T40. A webcam program** - is there one, and can the camera be read at all?
- [ ] **T41. FTP** - the function.
- [ ] **T42. A virtual private server** - the function.

- [ ] **T160. The programs of the world, ported (the owner, 4 December 2026)** - *his words*: "open source products
  that are for most use like Blender, LibreOffice ... we are doing Ninux versions by directly porting code as a
  Program". Each is a program of its own (an ASMO object), its code carried over, not written anew. The list, by what
  people use most (licence in brackets - GPL / AGPL ones keep their source open in NinuxOS too):
  office - LibreOffice (MPL 2.0), OnlyOffice (AGPL), AbiWord (GPL), Gnumeric (GPL), Scribus (GPL), Calibre (GPL),
  Zotero (AGPL), Anki (AGPL); pictures - GIMP (GPL), Krita (GPL), Inkscape (GPL), darktable (GPL), RawTherapee (GPL),
  digiKam (GPL), Tux Paint (GPL); 3D and making - Blender (GPL), FreeCAD (LGPL), OpenSCAD (GPL), KiCad (GPL),
  Godot (MIT); sound and video - VLC (GPL / LGPL), mpv (GPL / LGPL), FFmpeg (LGPL / GPL), Audacity (GPL), Ardour
  (GPL), LMMS (GPL), MuseScore (GPL), OBS Studio (GPL), Kdenlive (GPL), Shotcut (GPL), HandBrake (GPL); the net -
  Firefox (MPL 2.0), Thunderbird (MPL 2.0), FileZilla (GPL), qBittorrent (GPL), Pidgin (GPL), Wireshark (GPL);
  tools - 7-Zip (LGPL, its unRAR part is not free), Notepad++ (GPL), Code - OSS (MIT), Git (GPL), KeePassXC (GPL),
  SQLite (public domain), PostgreSQL (PostgreSQL licence), Python (PSF), QGIS (GPL), Stellarium (GPL); games - 0 A.D.,
  SuperTuxKart, The Battle for Wesnoth (GPL).
  [Claude: the big ones are millions of lines over a C / C++ library world (Qt, GTK, Boost, a whole libc) - a port
  needs pyton/c2asm and c++2asm to take real C / C++ and a libc of NinuxOS under them first. So the order: the small
  self-standing libraries that read the formats (T161) - they prove the C path and are needed by everything after -
  then SQLite, Lua, QuickJS, mupdf (AGPL), FreeType; then a whole program of middle size (7-Zip, mpv); the giants
  (LibreOffice, Blender, GIMP, Firefox) last, perhaps one part at a time. Not begun.]

- [ ] **T202. Devices - the machine's devices as Windows' Device Manager shows them (the owner, 5 December 2026).**
  Not begun. A program of the desk: a tree by kind - processors, memory, display (the GPU, the screen), disks and
  sticks, network (Ethernet, Wi-Fi), sound, input (keyboard, mouse, touchpad), USB (its ports, what is in them), PCI
  (every device found: vendor, device, class), battery, ACPI. Each with its state: working (its driver: a suit of
  the kernel or a Gearbox driver, T66), found but with no driver, or with a problem - a yellow `!` on it and the
  words of the problem (a driver refused, an error its driver gave, the device not answering). A click: its
  properties (the numbers of the bus, what it uses, its driver, the kernel's log about it). What the kernel already
  knows is read through hw() (the PCI list, the disks, the battery - acpi, `hw`); what it does not say yet is added
  to it. Later: a driver turned off / on again from here.

### E. Programs to update or make anew

- [ ] **T43. Studio - an update**
- [ ] **T44. Interfacer - an update**
- [ ] **T45. PyNamp like Winamp** - it looks nothing like what was asked - the structure of Winamp. As made it is fine for a built-in player; the menus, the whole interface and what Winamp does are carried over so that it looks and works like it.
- [x] **T46. Zipper for the person's own things** (v3.2.45: apps/Zipper.asmo) - today it works on the things of the system only (kept packed, Zipper loaded and waiting for what to unpack and hand over). A working Zipper for the user's things beside it.
- [x] **T47. Zipper among the system programs of the menu** (v3.3.13)
- [ ] **T48. Bags like the bags of World of Warcraft** - not as pictured: a menu at the right of the taskbar; bags that open, are sorted, things dropped - here programs and functional objects. For clearing the desk; for programs kept under a password. As near a copy of WoW's inventory as can be.
- [ ] **T162. The suit of the system: facets put on and taken off as armour (the owner, 4 December 2026)** - *his
  words*: "in WoW there's the Suit Window of the Character where armor goes, we can have such program where we can
  facet off and on stuff to make the build as we like it by dropping in and out facets into slots, they also have
  descriptions what options they open when worn". A program like the character window: the system as a figure,
  slots around it (the kernel's suits, the drivers, the services, the languages, the looks, the programs of the
  desk); a facet (docs/MODULES.md) is dragged into a slot or out of it; the mouse resting on one shows its card -
  what it opens when worn, what it takes (memory, room), what it needs beside it. The build follows what is worn
  (build_disk.py takes the list), and what can be put on while the system runs is put on at once (a suit, a
  language, a look). Joins T48 (Bags: the facets not worn wait there) and T91 (suits). [Claude: the cards can be made
  from each facet's META and MODULES.md; "needs" stops a slot from being emptied while something worn needs it.
  Not begun.]
- [x] **T164 [v3.3.34]. Bags show the programs' own icons, smaller (the owner, 4 December 2026)** - *his words*: "i'd like
  bagz to show same icons but smaller, fit to programs inside so they can be properly viewed". A program dropped into
  a bag keeps the icon it has on the desk (the same picture of the look), scaled to the slot, so it is known at a
  glance; its name when the mouse rests on it (T48).
- [x] **T49. Notepad nearer to Notepad++** - in what it does. (v3.2.46: apps/Npad.asmo - line numbers, code colours, find, replace, go to line, undo, Ln/Col)
- [x] **T50. An Explorer** - walked forward and back with ease, as Windows Explorer on other systems. (v3.2.46: apps/Explorer.asmo)
- [ ] **T51. Mail - an update**
- [ ] **T52. AIR, the AI relay - an update**

### F. Formats

- [x] **T53. PDF** - loaded and shown. (v3.2.45: its text, in apps/Reader.asmo)
- [x] **T54. The file formats most in use** - supported. (v3.2.45: .docx, .odt, .txt, .md, .csv, .json, .xml read by Reader; ZIP by Zipper; v3.3.28: .xlsx, .pptx, .epub, .html, .rtf, .gz, .ods, .odp; v3.3.29: UTF-8 shown in the system's letters, Cyrillic as written. What a new format asks for later is a task of its own.)

- [ ] **T161. Naked files: the formats of the world opened as they are (the owner, 4 December 2026)** - *his words*:
  "supporting of naked files not ninux objects, like jpg ... a jpg viewer, supporting as many common or rare file
  formats from the get go". A file that is not an ASMO object (from a stick, the store, the net) is opened by a viewer
  for its kind, as Reader opens documents (T54). By kind, the first wave: pictures - JPEG, PNG (done), BMP (done),
  GIF, WebP, TIFF, ICO, TGA, PPM / PGM, PSD (the flat picture), HEIC / AVIF (later: their decoders are large), SVG;
  sound - WAV, MP3, FLAC, OGG / Vorbis, Opus; video - the containers (MP4, MKV, WebM, AVI) and their pictures later;
  archives - ZIP (done), GZ (done), TAR, 7Z, XZ, ZSTD, BZ2; documents - what Reader has, PDF (more of it), EPUB (done),
  CSV / JSON / XML (done); fonts - TTF / OTF; rare ones as they come (PCX, XPM, MIDI, MOD / XM trackers, RTF done).
  Explorer and the stick list hand a file to the viewer of its kind. [Claude: the free decoders that are small and
  self-standing are the way in - stb_image (JPEG, GIF, TGA, PSD, PPM; public domain), libwebp (BSD), minimp3 and
  dr_flac / dr_wav (public domain), stb_vorbis, libopus (BSD), zstd / lz4 (BSD), xz (public domain), FreeType (FTL).
  Each in PyTon as packed.ptn was done, or by the C path of T160. Not begun.]

### G. NET, META, between machines

- [ ] **T165. A game brought in: Python and its assets made a PyTon program, packed as vDNA, played sealed (the owner,
  4 December 2026)** - *his words*: "wrap up an exe that will get Python code and assets and PyTonize it all, pack it
  into vDNA and we build vDNA construct that will actually unpack it safely for play without looking at the source
  code because it's packed already by the rules of it". A tool (an .exe for Windows, made from Python as Puffus is):
  the game's .py files and its assets in, out one vDNA strain - the program compiled by py2asm (no source in it), the
  assets as objects, all signed; on NinuxOS the constructor checks the signature and grows the game into objects that
  run, the source never on the machine. Only with the game maker's consent (a demo he sends).
  [Claude: possible, with what must come first: a game in Python is nearly always written with classes and with
  pygame - PyTon has no `class` (docs/PARADIGM.md: programs are ASMO objects) and no pygame. So the tool needs (1) the
  classes of a game turned into PyTon's way (functions over dicts - py2asm can do it for the common forms: fields,
  methods, one level of inheritance), (2) a pygame of PyTon - the drawing, the keys, the clock, sound, pictures loaded
  (PNG done, packed.ptn) - over the system's own calls, (3) assets as objects, (4) tools/vdna.py's strain and construct
  (made, v3.2.24) for a program and its objects, not only for a whole image. What cannot be turned (numpy, threads,
  C extensions) is said plainly by the tool, file and line. Not begun.] **On hold (the owner, 4 December 2026)**: "the game is most certain not in python but in a class
  hierarchy in something else ... if [I] ask for the source of it all it'd be done but I'd never have it, better to
  present the dev with complete set for AI instructions how to build ASMO out of it instead and present me the object
  to test". So the way, when it is taken up: not a tool of ours run on the game's source, but a kit given to the game's
  maker - the rules (docs/PARADIGM.md, the ASMO form, the system's calls, PyTon's drawing, keys, sound), written as
  instructions an AI of his follows on his own machine to build the ASMO object from his code; he sends only the
  sealed object, the owner tests it, the source never leaves the maker. Also named, not chosen ("not sure that's the
  path I want to take"): running Windows games' .exe natively in a nest of their own - not a virtual machine, a space
  where they reside (a loader of PE files and the Windows calls they make, as Wine does).
- [ ] **T167. Console mode: an old machine made a games console, its own market of what it can run (the owner,
  4 December 2026)** - *his words*: "console mode of the system where it's connecting to private company markets and
  you play games on hardware that's obsolete like my bareback 1050 Y520 Lenovo ... if you just hook it online and with
  a controller you are set, you open a console market and you play on a trash console ... it has built in
  console-ware system menu where you turn to special market where you play what you can run with thrashware console
  of sort". NinuxOS started as a console: a menu for the television and a controller (no keyboard needed), the
  market of games (T154 the store; companies' own markets beside ours, each signed - T76), and the market shows only
  what this machine can run - each game says what it needs (processor, memory, the GPU's kind, the screen), the
  machine knows what it has (`system`, the benchmarks), the rest is not offered. [Claude: possible, and the old
  machine is the point - NinuxOS asks little of it. What it takes: (1) controllers - USB HID game pads and the XInput
  kind (an Xbox pad), Bluetooth later; (2) the menu - Desk2 in a large, pad-driven form; (3) the market's side: games
  as signed ASMO objects (the kit of T165 for their makers), a list per market with what each needs; (4) the GPU - the
  GTX 1050 of the Y520 has no open documentation for 3D (as nouveau knows), so at first the games draw by the
  processor on the screen the firmware gives (an i7-7700HQ does 2D and light 3D well), the GPU's own path later (T142);
  (5) the net - the Y520's wired Realtek and its Intel Wi-Fi. Joins T166 RelayPlay (a stronger machine plays, the
  console shows). Not begun.]
- [ ] **T168. Tuner crashes (the owner, 4 December 2026)** - "Tuner crashes; before it did not crash - but before I had
  no access to the Linux drivers." [Claude: to be found on the owner's machine, not in QEMU. What changed since it
  last worked: the guest with Linux's drivers (the GPU path, T142; `guest start`), and, in this run of the work, the
  closed kernel heap (v3.3.37 - v3.3.39), NX and W^X on programs' memory (v3.3.35 - v3.3.36), SMEP for the desk's
  turn (v3.3.42). Tuner is the kernel suit k_tuner (ring 0, at 0x38000) with a panel in the desk: the first suspects
  are a reach of k_tuner into memory that is now closed or not runnable, and the guest's drivers holding what Tuner
  reads (the processor's MSRs, its clocks). Needed from the owner: what he did before it crashed (opened Tuner from
  the desk? `tuner` in the shell?), with the guest started or not, and what the screen or `log` said.]
  [Claude, 4 December 2026, read in the code (no QEMU): **the cause found and fixed**. (1) Fixed: Tuner's governor
  (`tune_govern`, kernel/suits/Tuner.kasm) puts a new setting on all cores by `jmp 0x61105` - a number, the address
  the kernel's routine had in v3.0 (after `core_setting_apply`). The kernel has grown since: that routine is now at
  about 0x11D565, and 0x61105 is the middle of other code, so the first time Tuner changes the processor's speed
  (a mode A / M / S / N, `+` / `-`, or the auto mode on its own) the machine ran into nothing. Now `jmp L_61104 + 1`
  (L_61104 is the lone `retq` just before it; a name, so the build keeps it where the kernel puts it). Built in a
  copy: it assembles, 11 suits signed. Why "it did not crash before": the code at 0x61105 changed as the kernel grew
  (the closed heap, NX, SMEP versions added code before it) - what was there happened to survive, now it does not.
  The guest is likely not the cause. (2) Ruled out: SMEP (the first 2 MB, where k_tuner lies, are the kernel's own,
  supervisor pages); the MSRs Tuner reads (0x198, 0x19C, 0x1A0, 0x1A2, 0x1AD, 0xCE, 0xE7/0xE8, 0x606, 0x610/0x611,
  0x64F, 0x1FC, 0x770/0x771/0x774) are all on the Y520's Kaby Lake. (3) Still a suspect, weaker: with the guest on
  a core of its own, `L` (load on all cores) and the setting put on all cores send an IPI (0xF0) to every other core,
  the guest's too - that core leaves the guest and serves it, it should hold, but it is not tried. (4) The same
  kind of bug elsewhere, not touched: kernel/suits/Network.kasm `call 0x6b87a` (4 places) - also a v3.0 number with
  no name in the kernel now; to be looked at as its own task.
  To try (the owner): open Tuner from the desk and from the shell (`tune`), press A, M, S, N, `+`, `-`, then `L`;
  once with the guest off, once after `guest start`. Ask the owner: did it crash at once on opening, or on a key?]
- [ ] **T169. A page of switches: what starts with the system, on and off by ticks (the owner, 4 December 2026)** -
  "make these things start - access to the 1050 is expected, why should it not be automatic; there are settings in
  the shell, but why not a new function: a list of settings turned on and off with ticks, one page made well - and
  the new function may be the autorun; so on one page we can turn things on and off as the user wants, as would be
  expected." [Claude: one page (a program of the system, in the look of Settings) with a row for every thing that
  can start with the system or be switched: the GPU through the guest (the 1050 on the Y520, `guest start`), the
  network (`net on`), the floors (`floors on`), the processor's guards (`switches on`), sound, USB, Deskoff as the
  desktop, the cores (`cores all`), the backup ... each a tick: on now / off now, and a second tick: at every start.
  What is ticked "at every start" is written into the autorun (the text the start already reads - Deskoff's
  `autorun`, the kernel's own start list), so the page and the shell's words stay one and the same thing, nothing
  hidden. A switch that cannot be turned (no such device here) shows why, greyed. Joins T144 (the Y520), T142 (the
  GPU path), T95 (the floors on from the start - this page is where the owner turns them on), T168.]
  **Status (branch t169-switches, not tried in QEMU):** apps/Switches.asmo made - a row each for the guest's GPU,
  the network, the floors, the guards (`switches`), the cores, sound, USB, Deskoff as the desktop, the backup (greyed:
  always on); "now" asks the shell (shell_ask, as Deskoff's `sys`), "at every start" writes `sys WORD` lines into the
  text autorun (its first line stays Deskoff on / off). With Desk2 as the desktop, Desk2 calls the socket `start` of
  switches once a start (one line in Desk2). No kernel change. docs/QC.md: Switches.
- [ ] **T170. Every bug fixed in one place is looked for everywhere (the owner, 4 December 2026)** - "if we had a
  bug somewhere, we check whether it is not a global bug - whether bugs are not always everywhere but not yet shown."
  [Claude: the way: for each bug fixed (CHANGELOG, the T-lines marked fixed), name its kind, then search the whole
  tree for that kind - the kernel, the suits, PyTon's library, the programs. Some are a program's own and stay so.
  Done so far (v3.3.46): the kind of T168 - a suit jumping to a fixed kernel address from v2.9.59/v3.0, which moved
  as the kernel grew. Searched: every jmp/call/jcc to a bare number in kernel/ and pyton/*.inc, every [0x.....] in the
  suits. Found one more: k_net (Network) called X25519 as `call 0x6b87a` four times - now at 0x127DAA, so the key
  exchange (SSH, TLS) would have run into other code; now `call L_6b853 + 0x27`, a name the build keeps true. The
  suits' `dq` headers and Chips' register numbers are not addresses. Next kinds to sweep: (a) PyTon text in cp1251
  vs UTF-8 (Npad), (b) a program that does not follow its size (T106), (c) the 16-byte alignment of the old code
  (the build checks it since v3.1.17), (d) the closed heap / NX / SMEP reaches (T70's SMAP pass), (e) save_text's
  0-is-success read the wrong way round, (f) short jumps that stop reaching as code grows - each a search, then a
  line here. v3.3.47: (e) swept - Engine, Notepad, Npad and Projector read 0 as kept; Langs and Switches took only a
  number below 0 as a failure - now any number but 0 is. (f) needs no sweep: nasm stops the build on a short jump
  that no longer reaches, it cannot hide. (c) is held by the build. v3.3.48: (a) swept - the whole build compiles every program, so no text that cp1251 cannot
  hold is left; no program reads bytes as UTF-8 (no 0xD0 / 0xD1 / 0xC3 tests) - Npad's was the only one. Left: (b) = T106,
  (d) = T70. The sweep goes on with every bug fixed from now on.]
- [ ] **T166. RelayPlay: a game run on the strong machine, played on the weak one over Wi-Fi (the owner, 4 December
  2026)** - *his words*: "the capable A35 will run the GPU stuff and present the framebuffer over wifi with a
  considered protocol for the mobile ninux and ping-pong controls, ninux will play the game, A35 will do hard stuff
  ... we have plenty battery and can in essence run apps not entirely possible otherwise ... could be very much wified
  from the laptop too". A service of the system: the host (the Samsung A35, the laptop with NinuxOS) runs the program
  and sends its picture and sound; the player (the Xperia PLAY with mobile NinuxOS, T125) shows them and sends back
  its keys and touches. A protocol of our own (PROTOCOLS): the picture as changed parts of the frame, packed; the sound
  as short packed pieces with their time; the controls as small messages answered at once (the delay measured and
  shown); both ends known to each other by their keys (T78), nothing open to the net besides. Joins T125 (the phone),
  T119 (the relay), T142 (the GPU path). [Claude: the Xperia's Snapdragon has a video decoder, but NinuxOS does not
  speak to it - so the picture must be cheap to unpack by its one core: a small frame (480 x 854 is its screen) of
  changed tiles, deflate or a simple run coding, 30 a second as the aim. The A35 runs Android: the host side there is
  an Android program (or the laptop first, where NinuxOS itself is the host). Not begun; the phone waits (on hold).]


- [ ] **T55. A protocol for messages**
- [ ] **T56. A protocol for comments**
- [ ] **T57. A protocol for pictures**
- [ ] **T58. A protocol for video, short video, advertisement**
- [ ] **T59. A protocol for sound**
- [ ] **T60. A protocol for links**
- [ ] **T61. The link-icon object** - fetching an ASMO object from NET or META by an icon: if something can be fetched, one need not remember links - only have its icon, which knows where it is and begins to fetch it.
- [ ] **T62. Patching and updating by itself** - from a set server, from other NinuxOS machines, from a stick (known); security and quality updates.
- [ ] **T63. The architecture of NET with no search field** - no domains and hosts - the others are machines with NinuxOS; pages made with ease, NET objects put together.
- [ ] **T64. The Dock socket** - NET objects go into it; it alone is exposed; nothing deeper in the machine can be entered; only what is there can be shared in NET.
- [ ] **T65. A part of the system kept for the upkeep of the infrastructure** - spoken of before; to talk over how best.

- [ ] **T203. Shared spaces between machines - a handshake by a handle (the owner, 5 December 2026).** Not begun.
  *His words, short*: two machines of the net find each other by a `#usernameXXXX` handle, shake hands and open a
  passage - a shared space; very easy sharing; the machines registered "on a blockchain" by their identity so that
  they find one another, by static addresses or through a dynamic relay. **The simplest way to build it (Claude):**
  1. *Who a machine is*: its own key pair (ed25519; the kernel signs already, hw 27). The handle is a name the
     owner picks plus four digits from the hash of the public key: `#ivan4821` - two people may both be Ivan.
  2. *The register* ("the blockchain"): a chain of signed lines - handle, public key, how to reach it (a static
     address, or "through the relay R"), the time; each line holds the hash of the one before, so a line cannot be
     changed unseen. Every machine keeps a copy and passes new lines on to the machines it knows (gossip). No
     mining, no coins: a handle is its key's - the first signed line for a handle holds it; a line of a newer time,
     signed by the same key, moves it (a new address).
  3. *Finding*: a static address - straight; behind a router - through a relay, a machine everyone can reach that
     holds an open line to it (later: the two connected straight, "hole punching", the relay only introducing).
  4. *The handshake*: A sends hello + its handle + a number signed by its key; B checks it against the register,
     its owner sees "#ivan4821 wants to open a shared space - accept?"; both make a key of the session (X25519),
     everything after it ciphered.
  5. *The shared space*: a drawer `space_<handle>` on both machines - an object put in it is copied to the other.
  6. *Copies that follow their original* (the owner: "the clones look for their original to update"): every object
     carries its origin (handle), a version and the origin's signature. A machine that loaded a page keeps the copy;
     when the origin changes it, the new version - signed by the origin only - goes from machine to machine (p2p,
     whoever has it seeds it); a copy takes a version only with the origin's signature. So the origin needs only to
     be online sometimes - the users seed one another.
  Built on T118 (NET / META with no IP), T186 (trust by key), T64 (the Dock socket), T61 (the link-icon).
- [ ] **T204. Wookipedia - the first page of the shared space, and the templates for pages (the owner, 5 December
  2026).** Not begun. A mock-up first (made-up content, on one machine), then on T203. *His words, short*: an
  encyclopedia of what people saw themselves - a template, and anyone puts in a historical fact they know because
  they were there: in first person (the towers on 11 September, a concert of Madonna or Michael Jackson - something
  concrete of the event). The name: an inside joke with Star Wars. **The simplest way (Claude):** an article is a
  page object (type:page) of a template - the event, when, where, "I was there" (the account in first person), what
  I saw, pictures; others who were there confirm it or add theirs, each signed by its handle (witnesses, not edits
  over one another). With it: **templates of internet applications** and a guide (docs/WEB_APPS.md) how to vibe-code
  one - a page object with its sockets, put on the Dock (T64): it is published - shared into the META space,
  indexed (T205), and from another machine it is loaded as a copy that follows its original (T203). No registrars,
  no domains: a page's address is its handle and its name - `#ivan4821/wookipedia`.
- [ ] **T205. The Net Sphere - NET's content as icons on a 3D sphere, and search (the owner, 5 December 2026).** Not
  begun. *His words, short*: no domains - a Net Sphere, a 3D object where NET's content is: icons stuck on it, no
  geographic map (not where the servers are) but clusters of where the information is; zoomed, turned, pinned,
  scanned; levels - businesses keep their brand (a handle of theirs with their icon, indexed and shown); a search
  bar too. **The simplest way (Claude):** every published page gives the index a line - handle, name, title, its
  words, its icon, its hash; the index is shared as the register is (each machine keeps the lines of what it saw
  and asks the others: words -> the machines that have them, a distributed hash table). A page's place on the sphere
  comes from its words (pages of near words near one another: clusters - history, music, games ...); a layer of
  people, a layer of businesses (verified handles, brand icons), the pinned. The search bar asks the same index; the
  sphere is drawn by the engine (T126: Photon - icons as points). The way to it: T203, then T204's pages, then this.

### I. Protection - what breaks into systems, and a fence for the bulk of it (the owner, 11 October 2026)

The owner: "everything you know of how software is broken into and of the dangerous things viruses do - let us make
protection; not for all of it perhaps, but for the bulk of what can make us trouble: CPU, GPU, RAM, the network and
other ways round." A task for each fence; each says what it stops. [Claude's list.]

- [x] **T69. Data is never carried out, code is never written** - the processor's own switch for it (NX) on every page of data, and pages of code closed to writing - the kernel's own first. Stops the commonest way in: bytes smuggled in as data and then run. [Trainman's second rule, kept by the processor.] [v3.3.32, read: a program's code lies in its own 8 MB together with its heap and stack (the object is copied there; the store's programs and libload's libraries too), so NX needs the code apart first - a layout of a program's memory with code pages and data pages, then EFER.NXE.] [v3.3.35: done for a program's own 8 MB - 4 KB pages, all NX but the pages code is copied into (the object, a store program, a library by libload); `switches` counts them. Left: code pages closed to writing (py2asm keeps a program's values beside its code - they need pages of their own first), the kernel's own memory, the desk (task 0, the kernel's tables).] [v3.3.36: a PyTon program's code pages are closed to writing and its values' pages never run (py2asm puts the values in pages of their own, 'CODE' says where). Left: the programs of the store and libraries of libload (no 'CODE': only NX), and the kernel and the desk - they run in the kernel's tables of 2 MB pages, where code and data share pages; the desk needs tables of its own first (as for SMEP, T70).]
  [v3.4.52: closed for the programs (built, not run) - a program of the store is closed as one of the cabinet
  (its code pages read only, its values never run, when py2asm made it); a library of libload, once copied in
  and given its addresses, asks 0xB0 with bit 61 and its pages become read only (only pages that may run, only
  in the program's own 8 MB, never its object). Every program's code is now never written and its data never
  run. What is left is the kernel's and the desk's own memory - 2 MB pages where code and data lie together;
  it needs the desk's own tables first, the same step as SMEP/SMAP, so it goes on under T70.]
- [ ] **T70. The kernel's own switches of the processor turned on** - SMEP (the kernel never carries out a program's memory), SMAP (never reads it by mistake), UMIP (a program cannot ask where the kernel's tables lie), write-protect in ring 0. Each is one bit; each closes a family of attacks. [v3.3.32: SMEP is on for the turn of every program with memory of its own (work_turn) and off for the desk's (task 0 runs in ring 0 from a program's memory) and around the build's own objects the kernel runs in ring 0 (hw_call: the keeper, acpi ...); found in QEMU - the keeper stopped the machine before. WP and UMIP on since v3.1.50. Left: SMEP for the desk (the desk as a ring-3 task), SMAP (a guard around every reach into a program's memory).] [v3.3.37: the desk does run in ring 3 (through the shield), but in the kernel's tables, where every page over 2 MB is open to ring 3 - the kernel's tables of pages for programs and the tasks' kernel stacks are now in 4 MB closed to it (kpool). SMEP for the desk's turn stops the machine (QEMU resets once the first program starts; seen twice) - something of the kernel still runs from the open pages in the desk's turn; to be found. Left also: the kernel's heap itself is open to ring 3 (windows' pictures, lists, the network's buffers) - it needs two heaps, the objects' (open) and the kernel's (closed).] [v3.3.38: the closed heap (kpool, 16 MB) holds besides the keys, the Sentinel's lists, the ring-0 stack of hw_call, the keeper's rooms, the list of windows and the rings of AHCI, USB, the GPU. Left open, as they must be: the cabinet's objects, the programs' memory, the windows' pictures (the runtime draws into its own), the shield's doors (writable by ring 3 - a page of their own, read-only, next). Not moved yet: the network's buffers, the photon, the split and scale buffers - each to be checked for a reader in ring 3 first.] [v3.3.39: the doors moved to a page ring 3 reads and runs but cannot write; the network card's rings in the closed heap. Left: the floors on from the start (off since v3.1.24: the desk did not start with them on the Y520 - to be tried there with `floors on`), SMEP for the desk's turn, the photon, the split and scale buffers.] [v3.3.42: SMEP for the desk's turn while it runs in ring 3 behind the shield (work_turn: d_16250); the trial passed four QEMU runs. Left: SMAP, the photon, the split and scale buffers, the floors on from the start.. The photon, split and scale buffers stay in the open heap, decided (4 December 2026): they hold only dots - written by ring 3 they could spoil the picture, never give it a way down; and they are big (a screen each, the photon's 22) - in the closed heap's 16 MB they would push out what must be there (tables of pages, stacks, keys, which then would fall back to the open heap). SMAP: every place the kernel reads or writes a program's memory (memory_ok and the copies after it, the doors, the relay, the pictures) must be opened by STAC and closed by CLAC first - a pass over all of them, then the bit, tried on the Y520] [v3.3.49, the SMAP pass looked at before it is made: it cannot be a pass over "the reaches into a program's
  memory" yet. SMAP stops the kernel on ANY page marked for ring 3, and in the kernel's tables every page over 2 MB is
  (shield_map, New.kasm "v3.3.37"): the kernel's open heap - windows, lists, the network's buffers, the photon - is
  ring-3 memory to the processor, so with the bit on nearly every function of the kernel would stop the machine, not
  only the doors and memory_ok. The road, each step safe on its own and tried before the next:
  (1) the kernel's heap made a supervisor heap: what only the kernel touches out of the open heap - more into kpool,
  or a second, closed heap beside it (T70 v3.3.38's list; the photon, split and scale stay open by decision);
  (2) the programs' tables: a page over 2 MB open to ring 3 only if it is that program's memory, an object it opened,
  its window's picture, the shield's doors - the rest closed (today the tables are copies of the kernel's, all open);
  (3) the guard on the reaches: memory_ok and the copies after it, the doors, the relay, the pictures between STAC
  and CLAC - written as two macros that are nothing on a processor without SMAP (CPUID 7: EBX bit 20; STAC/CLAC are
  #UD there), patched to the two instructions at start where it has it;
  (4) the flags: the system call's mask clears AC on the way in (MSR 0xC0000084, bit 18), the interrupt gates the same
  by a CLAC at their head - so ring 3 cannot carry AC=1 down;
  (5) the bit (CR4 bit 21) behind a switch in Switches (T169), off until the Y520 has run with it.
  Step (2) is also what gives every program its own view of memory - it closes more than SMAP does.] [v3.3.50, step (1)
  begun: kpool_alloc stands for api_memory anywhere (any size, zeroed, the heap when full; mem_free gives either
  back), so a move is one line where the memory is only the kernel's. Moved: the relay's boxes (chan_room - till now
  any program could read every other's messages in them) and what the shell says (ask_room). Left open on purpose:
  the language table (lang_find gives its texts out as they are), the backup's buffer (it becomes an object), the
  screen-sized buffers (decided). Still to look at, one by one: api_memory in Kernel.kasm (63 places), Tools (21),
  Words (13), USB12 (4), Chips (3), the rest (1 each) - for each: does its address ever reach ring 3?] [v3.3.51: looked at all 105. Already the
  kernel's own (behind `%ifdef PLAIN_KERNEL`, kpool in the real kernel): the mux's lists and rooms, the doors, the
  pages for programs' tables - 14. Moved now: install's and the copy's buffer (the machine's keys pass through it;
  Kernel.kasm by machine_keys_back, Puffer), the FAT reader's sector, table and cluster memory (Tools). Must stay open:
  the program's stack (d_16228 - ring 3 runs on it), the doors' page (made read-only v3.3.39), the objects the
  shell's words make (auto_room, src_room in Words: they become objects of the cabinet), the screen-sized buffers,
  the language table. Not yet sure, to look at deeper: the disk's read buffers in Kernel.kasm (shl rdi,9 - about 15:
  read into, then given as an object or copied?), USB12's rings (4), Chips' (3), Sound's ring, Bench's buffer.] [v3.3.52: the deeper look done. Moved:
  the Sentinel's two reads of the kernel (a program could have changed the kernel's bytes between read and check),
  the EFI volume's sector, a USB stick's answer and its sectors, and the rings a device reads by DMA - USB 1/2's
  four, the GPU's (Chips), the sound card's list and buffer: a program writing a DMA ring could send the device to
  write anywhere. The rest of the disk's buffers are freed in the same function (a temporary - next, as they are
  small or after a size limit: copy, recover, room_load, the install's whole disk stays open: too big). To watch:
  the old USB controllers take only addresses under 4 GB - the pool is taken early, low; if a machine with much
  memory gives it high, USB 1/2 stops (QC). Step (1) is done but for the temporaries; step (2) is next.] [v3.3.53, step (2) made
  behind a switch: `ownpages on` (the shell, or the last row of Switches) - a program started after it gets tables
  where every 2 MB over the first is closed to ring 3 but its own 8 MB and the doors' 2 MB (own_tables in New.kasm,
  after nx_tables). Off at the start. What a program reaches outside its own shows as that program stopped by a
  fault of the page; each such place is then given to it (copied into its memory, or opened for it alone). Not
  covered yet: a program that ends gives its 8 MB back open in the others' tables (mux_memory_guard, as before - the
  heap's again then); memory over 4 GB (the copy holds 4 tables, 4 GB). Next after the owner's run: on by default.] [v3.3.54,
  steps (3) - (5) looked at closer - one more thing stands before them: SMAP looks at the tables in use. In a
  program's turn with `ownpages on` they are its own (the heap closed - good), but the desk runs in ring 3 on the
  KERNEL's tables, and so do the interrupts that come in the desk's turn and the kernel's own round: there every page
  over 2 MB is still open, the heap among it - with the bit on, they would stop. So, in order:
  (2b) the desk on tables of its own, as a program's (its memory, the doors, the cabinet's objects it shows -
  the desk reads objects in place, so they stay open to it at first);
  (2c) then the kernel's tables close every page over 2 MB (no ring 3 runs on them any more);
  (3) the doors (int 0x80, the 43 system functions) run with the reach opened (STAC at the door, CLAC at the way back,
  int 0x81) - one pair, not one per function; the reaches outside a call - the multiplexer copying a program's
  picture into its window (picture_service, kind 9), the relay - get their own pair;
  (4) CLAC at the head of every other interrupt (an interrupt gate keeps AC);
  (5) the instructions as 3-byte NOPs at those places (0F 1F 00), written over with STAC 0F 01 CB / CLAC 0F 01 CA at
  the start only where CPUID 7 says SMAP (bit 20 of EBX) - write-protect off for that moment - then CR4 bit 21.
  Waits for the owner's run of `ownpages on`.]
  [v3.4.52: T69's last part comes here - once the desk has its own tables, the kernel's and the desk's code pages
  closed to writing and their data pages never run (4 KB pages where code and data meet).]
  [v3.4.53: `ownpages on` by default - a machine with no autorun written yet starts with it (Switches' AUTORUN_FIRST,
  as the floors in v3.4.49); it ran in QEMU in v3.3.79 (Explorer, Npad, typing). Its row in Switches unticked, it
  stays off. A machine whose autorun is written already keeps it as written - the row ticked turns it on. Next:
  (2b) the desk on tables of its own - to be tried in QEMU before (2c), (3) - (5).]
  [v3.4.54: read before (2b) - the kernel's tables already close every running program's 8 MB (mux_memory_guard),
  so the desk cannot reach a program now; tables of its own give it nothing more until SMAP, they are for (2c).
  Found and closed instead: a program that ended gave its 8 MB back open in EVERY other program's tables - the
  kernel's heap again (windows, lists, buffers), seen by programs running with `ownpages on`. Tables made by
  own_tables now carry a mark (bit 9 of their first line, which the processor leaves alone) and keep it closed
  (own_guard); the kernel's and the older programs' are opened as before. Left: (2b) - (5), the SMAP road.]
  [v3.4.55: `ownpages on` by default taken back - the owner: no program ran (v3.4.54). Seen in QEMU: every program
  stopped at its first text - the smooth letters of the runtime (pyton/ninux_system.inc, ninux_letters) read the
  object `letters` in place, in the cabinet that ownpages closes; with `sys ownpages off` Npad runs. The runtime
  reads the cabinet in place in 8 more places (each `call [rax + 0x68]` of ninux_system.inc, and libload's
  plat_lib_find). Next for ownpages: those reads through a door that copies into the program's memory (letters
  once per program), each tried in QEMU, then on by default. The red line also named every program 'test object'
  (the fault looked for among the cabinet's objects, a program runs from its own copy): now the task's name.]
  [v3.4.57: done, `ownpages on` by default again - tried in QEMU. (1) The runtime's reads of the cabinet go through
  copies: ninux_find_copy (pyton/ninux_system.inc) asks the kernel (programs function 0x36, by name, the same keys
  as the search) for a copy of the whole object in the program's own memory and keeps 32 of them until the cabinet
  changes - load_text, data_*, own_*, pictures, sound, the big letters' font, the frame's look, libload's library;
  the smooth letters a copy of their own; META values copied by 0x37, an object's head by 0x38. (2) The doors let
  an object of the cabinet through as a HANDLE where the kernel only reads it (META 14, a call 15 / 16, META's lines
  25, opening a program and the copies through 35) - cabinet_holds: inside an object the cabinet has loaded; never
  where the kernel writes. (3) The old programs (no 'CODE' of py2asm - NET, Studio ...) read the cabinet with a
  runtime of their own: their tables are opened again as before (own_reopen, said in the log) until T123 writes them
  anew. Seen running with it: Npad, Engine (desk mode too), Aparathus, Libtry (a library), Switches, Base, Printer,
  NET started from Aparathus; no refusal in the log. Left: an object bigger than 7 MB is not copied (none to read);
  a copy given back while the multiplexer still draws a picture from it (32 kept) - a picture drawn wrong, once.]
- [x] **T71. Every address a program hands the system is looked at** - the system does for a program what the program may not do itself only if every pointer and length it is given lies in that program's own memory (the confused deputy). A walk through every function of the system's table. [`memory_ok` is there for some.] [v3.3.59: memory_ok itself was short -
  behind the shield it asked only whether the FIRST and the LAST byte were the program's: a block from its own pages
  over the kernel's closed pool (tables of pages, stacks) into its own again passed, and the kernel wrote into its
  own tables for it. Now every page of the block is asked (memory_pages_ok). Next: the walk through the 43 doors -
  which takes a pointer and does not ask memory_ok.] [v3.3.61, the walk made: the programs functions 0x10 - 0x2B
  (split_service) all ask memory_ok where they take an address, or take none (the ink, the login, the battery, the
  window's size, the join). The 43 doors of api_table are guarded at the door (d_0ebd1): a byte a function
  (d_11220) says which of rdi, rsi, rdx, rcx is an address, and each such address is asked memory_user_ok - but only
  its FIRST byte, as memory_ok did before v3.3.59: api_text / api_print read on to the string's 0, api_rect_save,
  api_random, api_clip, api_poll write a length - over the program's last page into the kernel's pool. Next, the
  door's second byte a function: which argument is the length (or a fixed size, or "a string: up to 4 KB"), and the
  door asks memory_pages_ok over the whole of it. Each function's signature to be read from Kernel.kasm first.] [v3.3.62: read - api_rect_save, api_clip, api_random, api_poll take no address
  (x, y, sizes, or nothing), so they write nowhere a program names. The texts done: door_texts says which argument
  of print (rdi), text (rdx), the search by name (rdi), two words (rdi, rsi), the log (rdi), big letters (rdx) is a
  text, and door_check walks it to its 0 a page at a time (memory_user_ok, up to 1 MB) before the call - a text that
  runs out of the program's pages is refused at the door. Left: the objects handed to ob_meta, ob_call,
  api_ob_call, meta_lines (the kernel reads their header and length - to be asked as a whole), the pictures of
  api_image / api_image_fit (their width x height), mem_free (only a block of the program's own heap).] [v3.3.63:
  mem_free at the door: a program with memory of its own gives back only a block inside its own 8 MB (door_free) -
  before, any address its tables let it touch passed, and a block of the kernel's open heap given back would have
  been handed out again while the kernel still used it. The desk (no memory of its own yet) as before.] [v3.3.64: the
  pictures of api_image (rdx) and api_image_fit (r8) asked whole at the door - the head, then width x height x 4 of
  dots (door_picture_ok; a side over 16384 refused). Left at the doors: the objects of ob_meta, ob_call, api_ob_call,
  meta_lines - their head's length to be read first, then asked whole; with T73's keys they are asked once more:
  is this object of a kind the program has a key to.] [v3.3.65: the objects of ob_meta, ob_call, api_ob_call and
  meta_lines asked whole at the door - the head's 16 bytes, then the length the head says at +8 (door_object; over
  256 MB refused). With this every address the 43 doors take is asked over all of it: texts to their 0, pictures,
  objects, mem_free's block. T71's doors done; left in T71: the extension's services (api_extension, rcx 0x80
  bytes - memory_ok already), and a new door is to say its kind in door_texts or door_check when it is made.]
  [v3.4.43: closed - T71a below was never open while the multiplexer runs (seen in QEMU), the rest done.]
  - [x] **T71a. The bouncer (the owner's idea, v3.3.72)** - at the kernel's door only whoever's turn it is may talk:
    (1) the keys and the mouse only for the window in front (no program reads another's typing); (2) each program a
    measure of calls a tick - one that floods the door waits, the others go on; (3) one call through the door at a
    time per program (no second core slipping in between the check and the use, for when there are more cores).
    [v3.3.78, walked: (3) is so already - every call through the door takes kernel_lock and gives it back at its
    end, one at a time for the whole machine. And on one core only the program whose turn it is can call at all -
    the clock's turns are the bouncer; (2) adds nothing until there are more cores (a program that floods the door
    only spends its own turn). (1): the desk's own table (p_554d2) gives a program only its own queue, and the
    desk puts keys only into the queue of the window in front (mux_focused). Open: the door table of a program
    behind the shield (d_16230) leads door 8 straight to api_poll - the keyboard itself, not the program's queue.
    To try (docs/QC.md v3.3.78) whether a store program behind can take keys typed into another; if it can, the
    fix is ready in thought: door 8 under the desk led to the program's own queue (as p_554d2, without mux_yield -
    the door holds kernel_lock).]
    [v3.3.80, tried in QEMU at the owner's word and taken back: door 8 led to the task's own queue for every task
    but the desk (task 0 must keep reading the keyboard - led to its own queue, the desk heard nothing). Then Deskoff
    (a task behind the shield) got its first letter and no more. So: programs behind the shield take their keys
    from the keyboard itself today (whoever asks first) - the hole is real; the desk's queues are filled in another
    form or at another time than such a program reads. Next: read how the desk fills a shielded task's queue
    (mux_event, L_5568c, the key's form in rdx/rcx/r8 vs api_poll's) and what sys_key reads after poll; then again.]
    [v3.4.43, closed - seen in QEMU by Claude (test/qemu/q_t71a_keys.txt): door 8 of a program behind the shield goes through api_table, and mux_hooks_on puts p_554d2 there while the multiplexer runs - the program's own queue, filled by mux_input only for the window in front. Two Npads, 38 letters typed into the one in front: all there, none in the one behind. v3.3.78 had read the doors as leading straight to api_poll; door_poll (v3.3.81) did the same a second time and is out of kernel/New.kasm. (2) and (3) as walked in v3.3.78.]
- [x] **T72. A fence at the end of every stack and bank** - a page nobody may touch after each stack and between banks, and a number at the foot of a frame that must still be there on the way back: an overrun stops at once instead of becoming somebody's way in. [v3.3.36: a page nobody may touch under every program's stack (256 KB; `switches` counts the fences). Left: the kernel's stack of each task (in the kernel's 2 MB pages), fences between the blocks of a program's memory (a page each - costly for many small ones; the PyTon heap is one block), the number at the foot of a frame (a cost on every call; PyTon checks its bounds itself).] [v3.3.69: the fence under
  each task's kernel stack - its lowest page of the pool made not there (kstack_alloc; the 2 MB split into 4 KB
  pages once, kpage_present), lifted when the stack is given back (kstack_free). With `ownpages on` only, until the
  owner has run it. Left: between the blocks of a program's memory (costly), the number at the foot of a frame.]
  [v3.4.45: closed (built, not run) - every block of api_memory is 8 bytes longer and ends in a number no program can know (fence_put / fence_look, kernel/New.kasm: the start's secret mixed with the block's place); given back without it, the log says who wrote past its end. Between blocks no page of nothing (4 KB each); the number at the foot of a frame is a compiler's work - the kernel is written by hand, PyTon checks its bounds.]
- [x] **T73. A program sees its own objects and no others** - today a program of the desk can read any object of the cabinet. Each should reach its own, and another's only through the relay. Stops the stealing of what a person keeps. [The owner,
  4 December 2026 - the keymaker of the Matrix, the corridors of doors: every program is an object with data, and a
  program is bound to the kinds of data its work is. A viewer of pictures opens pictures; an editor takes a picture's
  data from another object relationally, through its door - not the object whole; a program whose aim is not zip
  files has no key to a zip's blob and cannot work with it. A program reaches only the drawer it is given to look
  in, and only the objects of its kinds: no key to the path where they lie, no key to work with what is in them.
  Claude: so a program's META says its keys - the kinds it opens (picture, text, zip ...), the drawers it may look
  in, what it may write; the system's search and open (ob_by_name, ob_by_number, ob_meta, ob_call, load_text,
  data_take) answer it only with objects its keys fit, the rest as if they were not there; another's data only
  through a door (the relay, T119) that hands the part asked, never the blob. The Sentinel signs the keys with the
  program, so a program cannot give itself more. The settings page (T169) shows each program's keys.] [v3.3.66, the
  first lock: a program's META may say `"keys": "picture, text"`; the search by number (door 12) and by name (door 13)
  then give it only its own object and objects whose `type:` is among its keys - else 0, as if there were none, and
  the log says so (the first 16). No `keys` - as before; no program has them yet (the owner tries it first). Behind
  the shield only. Left: (1) the program reaches the object's memory itself today (the cabinet is open to ring 3) -
  with `ownpages on` (T70) it cannot, and data comes only through doors: data_take / load_text to copy what its keys
  fit; (2) drawers: `"drawers": "pictures"` - only objects in those; (3) another's data through the relay, the part
  asked; (4) the keys shown in Switches (T169).] [v3.3.67: (2) made - `"drawers": "pictures, texts"` in a program's
  META: the search gives it only objects that lie in those drawers ("top": the top of the cabinet), with the kinds
  of `keys` if it has both (key_filter: ob_number_of, cabinet_entry_find, the drawer's own line; key_in_list).] [v3.3.68: (4) made - Switches, K: every program of the cabinet with its kinds and drawers.
  Left: (1) the data only through doors (with `ownpages on`), (3) another's data through the relay, the part asked.] [v3.3.84: (1) - the doors that take an object (META 14, its lines 25, ob_save 28) ask
  key_filter too, so an address had by another way opens nothing the keys do not fit; ob_call (15, 16) stays the
  relay's way. Left: (3) the relay handing a part, never the blob (T119).]
  [v3.4.48: closed (built, not run) - (3): the relay hands texts, never an address; pup/relay.ptn (pup_relay)
  makes asking one way for all: ask_begin / ask for the asker (the answer in its own box "<me>.<n>"), question
  / answer for the owner - an answer only into a box of the program that asked (relay_from) - and lines_part
  for handing some lines. Base asked so already (basehere); any program can now.]
- [x] **T74. The start is proved from the first sector on** - the boot sector checks the kernel, the kernel its suits and the Sentinel's list (this last is done); nothing a program can reach may write the first sectors. On UEFI: our own key for Secure Boot. Stops a kit that settles under the system. [v3.3.71: disk_write refuses the sectors below the cabinet's table (the loader, the kernel) unless the [v3.3.79: maintenance mode opens the first sectors too - `sys update GO` from the desk's console
  (found by QC: T74 had refused it).]
  line was typed in the shell itself (no program running, no desk) or the kernel is the build's signed one (`strain`);
  desk_asks and the autorun can no longer reach them, a refusal is said and logged. Left: the boot sector checking
  the kernel's sum, the kernel its suits, our own Secure Boot key.]
  [v3.4.50: closed (built, not run) - the map of the disk (diskmap, signed) holds the boot sector's, the kernel's
  and the UEFI start's SHA-256; the start's check (k_words entry 8) now keeps the desk from starting by itself
  when one differs (words_unproved at 0x8E078 -> start_unproved, desk_first): the red lines stay with what they
  mean, `desk` goes on. The kernel checks its suits by the Sentinel's list already. The boot sector checking the
  kernel: its 512 bytes are full, and a sum beside it is written anew by the same hand - a start proved from the
  firmware up is Secure Boot with our key / a TPM (T185 (f), T186 (d)).]
- [x] **T75. The kernel looks at itself while it runs** - now and then the Sentinel's sums are taken again of the kernel's code in memory and of the tables programs call through; a change is said and the machine stops. Stops what hides inside the kernel. [v3.3.31: the cellar (T95) watches api_table and the IDT once a second - a changed line must lead into the kernel, else the machine stops; only while the floors stand (`floors on`). Left: the kernel's code itself (it mixes data, so a sum of it changes rightly), the floors on by default.] [v3.3.72: the cellar
  also watches the processor's own guards - CR0.WP and EFER.NXE may not go off, EFER.SCE (a SYSCALL door the kernel
  never opens) may not come on; otherwise the machine stops. Left as before.]
  [v3.4.49: closed (built, not run) - the floors on at every start: with no autorun written yet Switches carries
  out `sys floors on` once Desk2 is up (AUTORUN_FIRST, apps/Switches.asmo) - after the desk, not before it, where
  the Y520's desk did not start (v3.1.24); unticked in Switches, autorun is written without them and that stays.
  `floors off` had made them (it begins with o) - now it says how. The kernel's code itself stays unsummed: it
  mixes data, its sum changes rightly.]
- [x] **T76. Updates and packages only signed, never older** - what comes by NET to be run is taken by the build's signature alone, and never a version older than the one in place (an old fault brought back). [nx.update, nx.pack.] [v3.3.31: the build signs its version into the Sentinel's list; `update` from a stick refuses an older system (seen in QEMU). Left: the same for what comes by NET, when nx.update is written.] [v3.3.76: still waits for nx.update - nothing comes by NET to be run yet.]
  [v3.4.51: closed (built, not run) - nothing comes by the net to be run: Meta Net carries only plain objects
  (no code, checked by ob_is_plain) of the kinds page, style, image, text; a page's PyTon script is compiled by
  the build, never on the machine. The list of those kinds and the table of the other side's answers were bare
  bytes pointing to the old places since v3.3.76 - the kinds check compared with whatever lay there; now by
  name. What comes from a stick: the build's signature and never an older version (v3.3.31). A program that
  comes by the net, when nx.update is written, takes the same check - and the owner's key with it (T186 (b)).]
- [x] **T77. The network closed unless opened** - nothing listens until the person says so (so it is: the inbox is closed); what comes in is measured before it is read - every length against what truly arrived; a ceiling on how much one stranger may send in a time; a parcel is taken once (its number and time), so an old one cannot be played again. [v3.3.76: a frame no longer than a buffer holds; an IP packet's own length against what truly came (it
  was believed - a short packet read on past its end); DHCP's options read only as far as the message came. Left: a
  ceiling for one stranger, a parcel taken once.]
  [v3.4.45: closed (built, not run) - one machine at most 3000 frames a second (net_ceiling, kernel/suits/Network.kasm: eight counted, the one least heard taken for a new one), the rest of the second not taken and said in the log with its address. A parcel taken once: mnet makes each session's key from fresh chance of both sides (mnet_bytes_join), so an old parcel fails its check; TCP's numbers do the rest - read, not tried.]
- [x] **T78. Nobody in the middle** - the machines of the local net are not believed by their word (ARP, DHCP can lie): what matters is signed and closed end to end (PROTOCOLS, part 5), and a machine is known by its key, not by its address. [The pin.] [v3.3.76: ARP - a machine known keeps its hardware address (another that says it is that address is
  not believed, logged); only machines of our own network are noted; the gateway's place is never taken for another.
  Left: what matters signed end to end, a machine known by its key.]
  [v3.4.47: closed (built, not run) - mnet's greeting was signed (Ed25519) and its parcels sealed already; now
  mnet_key_known (kernel/suits/Network.kasm) asks the key first: a key kept is that machine wherever it is (its
  address moves with it), an address kept with another key is refused and logged with the address, both new
  are remembered (the first meeting); eight kept, the oldest forgotten for a ninth (said); kept in the cabinet as
  netpins. On the way: Network.kasm's bare buffer addresses (0x8aa60, 0x8ab8c, 0x8b78c, 0x89df2 ...) had gone
  wrong since v3.3.76 moved the buffers - the network key's making and saving wrote beside them; now names.
  Left as a piece of its own if wanted: the person confirming a new machine's key (its fingerprint) once.]
- [x] **T79. Keys and the screen belong to the program in front** - only it gets the keys (so it is); sending keys to another, taking a picture of the screen or of another's window - only for a program the Sentinel knows, and said in the log. [v3.3.70: rect_save (what the screen shows, kept and handed to the program) only for a
  program the Sentinel knows (api_guard, door 0x1a) - a program of the store is refused and said in the log. Left:
  sending keys to another program, a picture of another's window (none exists today).] Stops listening to the keyboard and looking over the shoulder.
  [v3.4.43: closed - the keys only for the window in front (T71a, seen in QEMU); no door sends keys to another program or hands a picture of another's window, and rect_save is the Sentinel's programs' alone.]
- [x] **T80. A stick that says it is a keyboard** - a new keyboard or mouse that appears while the system runs is said on the screen and takes nothing for a few seconds; a stick's programs never start by themselves (so it is). Stops the stick that types. [v3.3.70: a USB keyboard made ready while the multiplexer runs is said
  on the screen and its keys are not taken for 3 seconds (hid_new at both ready places, hid_hold in hid_key_send);
  one at the start is taken at once.]
  [v3.4.43: closed - made in v3.3.70, nothing left.]
- [x] **T81. Ports that reach memory by themselves** - Thunderbolt, USB4, FireWire, a card in a slot can read all memory past the processor. The processor's fence for devices (VT-d / AMD-Vi) set up so that a device reaches only what it was given; until then such ports are not started. Stops the cable that reads the machine. [v3.3.77: NinuxOS starts no Thunderbolt, USB4 or FireWire controller of its own (there is no driver);
  what the firmware started stays as it left it. Left: the VT-d / AMD-Vi fence (DMAR table), then the bus-master bit
  cleared for devices we do not drive - both to be tried on the machine first (a blank screen if the GPU is one).]
  [v3.4.43: closed here, carried in T185 - the VT-d fence is to be tried on the machine first.]
- [x] **T82. The processor's own leaks** - Spectre, Meltdown and their kin: the maker's microcode loaded at the start; the kernel's memory not mapped while a program runs (so it mostly is: programs have their own tables); the switches the processor offers (IBRS, IBPB, STIBP, SSBD) turned on; what was guessed forgotten when the turn passes to another program; a word to switch the second thread of a core off. Stops one program reading another through the processor's guessing. [v3.3.73: IBPB (the processor forgets what it guessed of jumps) when a program's turn begins and
  when it ends, where CPUID 7 EDX bit 26 offers it. Left: STIBP and SSBD (they cost speed always - a switch for them),
  the microcode at the start, the second thread's word, IBPB in `switches`.]
  [v3.4.43: `switches` says IBPB, STIBP and SSBD - has it, on or off; `switches leaks` turns STIBP and SSBD on (IA32_SPEC_CTRL, only where CPUID 7 says so), `switches leaks off` off - they cost speed, so they are the person's word. Closed; the maker's microcode at the start and a word for the second thread wait for hardware - T185.]
- [x] **T83. Memory that is hammered** - rows of memory read so fast that bits beside them turn (Rowhammer): a program that does little else is seen by the counters of the processor and slowed; what must not turn (page tables, the Sentinel's list) kept apart from what programs own. [v3.3.77: not started - needs the processor's counters per program (cache misses) read at each turn;
  the page tables already lie in the kernel's own pages (kpool, v3.3.37), apart from programs' memory.]
  [v3.4.43: closed here, carried in T185 - needs the processor's counters per program.]
- [x] **T84. What a program leaves behind is wiped** - memory given back is cleared (Trainman does), so is the picture memory a program drew in, and at switching off the keys in memory. Stops reading what the one before left - in RAM and in the GPU. [v3.3.24: the keys forgotten before the power goes (power_wipe_log). v3.3.74: a block given back is
  cleared at once (mem_free_wipe), not only when next taken. Left: the picture memory of a GPU (no GPU driver of
  ours holds a program's pictures yet - when one does).]
  [v3.4.43: closed - the GPU's picture memory waits for a GPU driver that keeps a program's pictures (T185).]
- [x] **T85. One that takes everything is held** - memory by a share (Trainman), the processor by turns that cannot be kept, the disk by a share, the number of programs by a ceiling (8 today). A program that only burns the processor (a miner) is seen in `tasks` with how much it took. Stops the machine being stopped or used for another's gain. [So it stands (v3.3.75): memory by a share (Trainman, the 8 MB own), the processor by the clock's turns
  and counted for each program (v3.1.13, `tasks`), 8 programs at most. Left: the disk by a share; a program that
  burns the processor long said on its own, not only in `tasks`.]
  [v3.4.43: a program that took more than nine tenths of the processor for 30 s is written in the log with its name on its own (burn_watch, kernel/New.kasm), once while it runs. Closed; the disk by a share - T185.]
- [x] **T86. What is written over can be had back** - a program that rewrites many objects in a short time (as one that locks them for ransom would) is held and said; the backup pool keeps the old ones and no program can write there (so it is since v3.0.25) - to be made surely unreachable from a program. [v3.3.75: a program behind the shield that saves more than 30 objects in 10 seconds is refused the
  rest of those 10 seconds, said on the screen and in the log with its name. Left: the backup pool made surely
  unreachable from a program (checked by the floors).]
  [v3.4.46: closed (built, not run) - one gate for the whole disk (pool_gate in disk_write_gate, kernel/New.kasm):
  a write that touches the pool's stretch is refused unless backup_io writes (it opens the pool for that write
  alone), the shell itself (format, install) or maintenance mode - said with who asked. On the way: the base's
  three words (sector, memory, count) taken into the kernel's own before the check, so another core cannot
  change them between the check and the write.]
- [x] **T87. Everything refused is written down** - the log that cannot be rewritten (chainlog) gets every refusal of the guard, of the Sentinel, of the conductor and of the network, with who asked. One place to look when something tried. [v3.3.60: memory_ok's refusals behind the shield said in the
  log with who asked (guard_say_who_this), the first 16 of a start - a program probing the kernel's memory cannot fill
  the log. Already said since v3.3.23: the guard's refusals of power, the extension, another program. Left: the
  Sentinel's, the conductor's and the network's into the same words.] [v3.3.83: made - the Sentinel's two refusals and the conductor's
  "free refused" end with who asked (guard_say_who_this); a machine that asks to connect where nothing is open, or to
  the closed inbox, is logged with the port and its address (net_knock_refused, the first 16 of a start).]
  [v3.4.43: closed - made in v3.3.83.]
- [x] **T88. The machine under lock** - a login before the desk and after a time away; the cabinet enciphered on the disk by a key from the person's password, so that a disk taken out says nothing. [So it stands: the data enciphered by the key and a PIN (Key.kasm, v3.2.68, T140). v3.3.77: open and
  no key typed for 15 minutes, the data key is forgotten as by `key close`. Left: a login screen before the desk and
  when one comes back (today `key open` in the shell); the mouse counted as somebody here; the time as a setting.]
  [v3.4.44: closed, seen in QEMU by Claude - where the data is locked every start of the desk asks the PIN
  before anything else (login_step in the desk's round, the dialog of `key open`), and so does the desk at once
  when a time away closed the data; a wrong PIN asked again, ESC goes on with the data locked (logged). The mouse
  counts as somebody here (mouse_here). `key away N` - the minutes, 0 never (until the power goes; kept on the
  disk when the settings are). test/qemu/q_t88_login.txt, q_t88_login_start.txt.]
- [x] **T89. What is under us, said plainly** - the firmware (UEFI, SMM, Intel ME, the chips of the devices) runs before and beneath the system and no system can clean it. What can be done: start measured (TPM) so that a change is seen; say at the start what could not be checked. [v3.3.77: not started - TPM's measured start needs a TPM driver (T74's sums would be its first
  measurements); to say at the start what could not be checked is one line once T74's sums exist.]
  [v3.4.43: closed here, carried in T185 - needs a TPM driver.]
- [x] **T90. Numbers that cannot be guessed, comparisons that tell nothing** - one source of chance for all keys (the processor's, mixed with the times of keys and of the network), and secrets compared in the same time whatever they are. [v3.3.58: the network's MAC (HMAC-SHA256 of
  the secure channel) compared in even time (ct_equal32; repe cmpsb stopped at the first wrong byte, and how long it
  took told how much was right). The other repe cmpsb compare what is not secret (names, public keys, a PIN with its
  own repetition, sectors). random_bytes takes the processor's own chance too (RDRAND where CPUID says it, XORed into
  the clock's word before the hash). Left: the times of keys and of the network mixed in.] [v3.3.82: made - chance_stir (New.kasm) stirs one word with the processor's
  cycle at every key (display_key) and every frame the network brings (net_frame); random_mix XORs it in.]
  [v3.4.43: closed - made in v3.3.82.]

### J. Seven proposals of Claude, taken by the owner (5 December 2026: "put them as tasks")

- [ ] **T192. An automatic test at every version.** The QEMU scripts (tools/qemu/qrun.py) start every program of the
  cabinet in turn, desk mode and deskoff, `ownpages on`, take a picture of each and keep the log; the pictures and
  the log are compared with the last version's (what changed is shown side by side, a new "[shield] refused", page
  fault or red line stops the release). Run by the release script before the papers are written. It is the ground of
  T188 (d) - the full test of the new kernel - and would have caught v3.4.59's collector at once (Engine's pictures
  lying over each other). Not begun.
- [ ] **T193. An update with a way back.** The new version is written beside the old one (two places for the kernel
  and the cabinet on the stick / disk); the loader starts the new one with a mark "being tried"; a start that does
  not reach the desk (or the owner's "keep it") within a time falls back to the old one by itself, said on the
  screen. T189's instances per disk give most of it: an update is an instance written anew. Not begun.
- [ ] **T194. The first start, all at once.** Language, keyboard, Wi-Fi, the user (T18 the login), the terms of
  T191, the look (Setup already offers iOS) - one set of screens at the first start, each can be skipped and done
  later from Switches; T17 the loading screen before it. Not begun.
- [ ] **T195. Game pads - USB HID and the XInput kind (an Xbox pad).** A pad's buttons and sticks read by the kernel
  (USB HID report descriptors; the Xbox pad's own protocol), given to programs as keys and a new event of the pad;
  the desk moved with it (the console mode of T167 cannot be without it); Bluetooth pads later. Not begun.
- [ ] **T196. Accessibility.** Big letters for the whole system (a scale of the theme), high contrast (a look of
  its own), everything done with the keyboard alone (Tab through every window's parts, the start menu, the taskbar),
  later a reader of the screen (the words of a window said - with the voice of T45 / the sound suit). Not begun.
- [ ] **T197. Sleep and waking (ACPI S3) for the laptop.** The lid or a word puts the machine to sleep: the devices
  told (USB, the disk, the card, Wi-Fi), the memory kept, the processor off; the power button or the lid wakes it
  where it was. On the Y520 every day; QEMU can try it (`-global PIIX4_PM.disable_s3=0`). Not begun.
- [ ] **T198. A search through everything.** One line (a key from anywhere) that finds objects by name, their META,
  the texts inside them, the programs, the settings, the words of the shell - as one list, the nearest first; the
  cabinet keeps a small index that changes with it (the 0xF0 counter). Not begun.

### H. Last of all (the owner, 11 October 2026: "leave Chinese and Hindi for later, at the end of the list - it loses priority now")

- [ ] **T67. Mandarin and Hindi** - letters of more than one byte in the kernel's drawing (a letter is one byte today), a font of thousands of letters as an object (GNU Unifont is fetched: assets/fonts/unifont), Hindi's letters joined as they are written; and before it, room in the kernel (4.9 KB are left of what the boot sector reads). Then the 2431 texts written in both.
- [ ] **T68. The rest of Spanish and Russian** - 125 of 2431 texts are written in each (lang/es.tsv, lang/ru.tsv); the others in batches. [Claude's: not the owner's words - it follows from T25.]

## Asked on 11 October 2026, after the owner tried Desk2 on the test machine

Desk2 works on the real machine when started as `desk desk2`. Typed alone (`desk2`) it runs
outside the multiplexer and next to nothing works.
- [x] **A desk typed by its name runs as a desk** (v3.0.46, seen in QEMU): a word that begins
      with `desk` (desk2 ...) is run the way `desktop` is. By the name, not by META.

The owner's order of 11 October 2026 for the kernel - 1, 2, 3, 4, 5, 9, 10, 13:
- [x] 1. the desk by its name (above).
- [x] 2. `[ata] read error` on a disk with no room for the backup pool: an ATA disk is asked
      its size first (v3.0.46; `backup` on the 16 MB image says "No backup pool here", the
      log is clean). A USB disk is still asked for the sector.
- [ ] 3. The first click on the desk after a window only gives the desk the keys back and is
      lost. **v3.0.51: not so for icons** - with a window holding the keys, one click on an
      icon of Desk2 opens it at once (test/qemu/q_v3_click.txt). What was seen in v3.0.32 is
      left only for the choice in "All at once: 9"; to try there. Read in v3.0.50: mux_input does send it - to the task under the mouse
      first the place with no button, then the place with the button (L_558e4) - so the click
      is lost later, in mux_focus or in how the desk takes two mouse events in one turn.
      Next: log what task 0 gets from api_poll after such a click.
- [x] 4. Five people: tried with levels 18, 16, 12, 7, 0 (test/qemu/q_v3_v46.txt). Four are
      added, the fifth is refused with "Five people are known by now" - rightly: **the image
      carries one person already, `petya` (opens up to 12), come with the stick of v2.9.59.**
      **v3.0.47: taken out by the build (the owner's word) - the image begins with nobody.**
- [ ] 5. The refusal of api_guard. **Tried in v3.0.51 and it found a hole.** A program the
      Sentinel's list does not hold (apps/Stranger.asmo, put in by `build_disk.py
      --unknown-program`, test/qemu/q_v3_guard.txt) was run from the shell, asked for power -
      and **the machine switched off**. Two causes, both mended:
      1. *Every object the build added carried identity 0* (Bags, Files, Socials, Desk2, the new
         pages). The kernel knows a genuine object by its identity, so 0 was "genuine" and
         whatever else carried 0 passed. The build now gives each a number of its own.
         After that the system's own rule works again, seen in QEMU: "This object's code is
         not verified by the Sentinel: it runs only as a program in a window, never from the
         shell."
      2. *ob_known says "known" to everything when asked under a program's page tables* - and
         the gate is passed under them. api_guard now puts the kernel's tables on for the
         question and keeps the answer for the object. Seen: a known program passes as before.
      **Not seen yet: the refusal itself inside a window** - the stranger has no icon on the
      desk (why: to find), so it was not started there. Until that is seen, 5 is open.
- [x] 9. **Done in v3.0.63: Tuner and Puffer are kernel suits of their own**, k_tuner and
      k_puffer (kernel/suits/Tuner.kasm, Puffer.kasm), cut out of k_tools.
      - Each was one unbroken piece of the suit. Tuner's one way out is a line into the chain
        log (it stays in k_tools; reached through the kernel's gate tools_entry_12). Puffer's:
        "does a stick answer" (those few lines stand in both suits) and the mark it leaves for
        `uproot` when the copy is made - that mark stands in the kernel now (puffer_done).
      - No new memory: k_tools had 0x30000 - 0x3F000 and took 42 KB; now k_tools is 24 KB
        (room to 0x38000), k_tuner stands at 0x38000 (15.5 KB of 18), k_puffer at 0x3C800
        (2.7 KB of 10). suit_load's four tables have six lines; the gates of `tune`, of
        `puffer` and of the desk go to the new suits. The build makes their objects after
        k_tools' and signs them (6 suits).
      - Seen in QEMU: `tune safe`, `tune volt`, the charts; `puffer` with no stick and with
        one; **`puffer GO` wrote a 20 MB stick whose boot sector and kernel are the system's
        own, and that stick starts and its Sentinel finds everything genuine**; `update` and
        `files` still work. test/qemu/q_v3_tuner.txt, q_v3_puffer.txt, q_v3_puffer_stick.txt,
        q_v3_puffer_go.txt.
      - Not seen: `puffer CLONE`, `uproot`, Puffer and Tuner asked for by the desk (their
        icons), Tuner's modes on a real processor, `tune boot`. `suits` (the list of suits)
        still knows four.
      - META and Photon as ordinary programs (the other half of the owner's word): not begun.
- [x] 9. (as it stood) Tuner and Puffer as suits of their own. **v3.0.62, a first part:**
      - **`tune volt N`** (the owner asked for it: a laptop's locked cores gain from less
        voltage) - the cores and their cache N millivolts under, 0 to 150; `tune volt` alone
        says what is set; not kept after the machine is switched off, so a value too low
        costs one restart. Through MSR 0x150 (Intel, 4th generation on). Refused on a virtual
        machine, on another processor, and where the firmware locked the voltage (MSR 0x194
        bit 20). **Seen in QEMU only that it refuses; the writing itself is for the owner to
        try on the Y520: `tune volt 50`, then on by 10 while `bench` and work stay steady.**
      - **A fault of v3.0.49 found and mended**: the suit k_tools held 21 bare addresses in
        three tables (the five words of `tune`, the texts of `keyboard test`) and one in the
        code of `update`. Code put in before them (`lolz`, v3.0.49) moved what they aimed at:
        `tune auto | max | safe | min | off` were not known from v3.0.49 to v3.0.61. They are
        names now and move with the code (test/qemu/q_v3_tunewords.txt). With that the suit
        can be cut.
      - Still to do: the cut itself. Room: the slot of k_tools is 0x30000 - 0x3F000 and the
        suit takes 42 KB of it; without Tuner and Puffer it is about 25 KB, so k_tuner can
        stand at 0x38000 and k_puffer at 0x3C000 inside the same slot - no new memory. Needs:
        what each of the three reaches from its entries (functions and data), the helpers
        two of them share written into both, a loader for suits 4 and 5 (suit_load has
        tables for four), the gates of `tune`, `puffer` and of the desk turned to them.
- [x] 10. **Done in v3.0.61 - and to be kept true:** when a function named "by its use" or "by its text" is read to its end and turns out to be something else, its line in tools/kdis/renames.txt is set right (five were, on the way: guard_tables, pt_too_big, pt_break_continue, usb_boot_command, the first point_from_bytes).
- [x] 10. **Where it stands, v3.0.61:** every function of the kernel and of the four suits has a name for what it does - the last 62 named from their bodies (Photon's tables, Tuner, the network's ARP, IP, TCP and DHCP, HD Audio, update's check of an image). Where a comment in renames.txt begins with 'by its use' or 'by its text' the body was not read to its end. **0 functions are still placed and not read**: none.
- [ ] 10. (as it stood in v3.0.60:) **** the larger functions named from their beginning, what they call and who calls them (74): the loader, the multiplexer's windows, the old PyTon's statements, the network (ARP, IP, TCP, DHCP, Meta Net), update, sound, USB transfers. The project now goes to GitHub sealed (branch sealed). **62 functions are still placed and not read**: tools 15, net 13, photon 11, sysop 5, sound 5, subgpu 2, usb1 2, loader 1, pt 1, machine 1, smp 1, install 1, usb 1, update 1, files 1, ehci 1.
- [ ] 10. (as it stood in v3.0.59:) **** the suits' small functions and the extension's mid-size ones read and named (about 115): files and Tuner, the network, xHCI and USB sticks, HID, the old PyTon's expressions, Ed25519's points, the GPU's queues. **139 functions are still placed and not read**: net 26, tools 22, photon 14, pt 9, sound 8, sysop 7, loader 6, mux 6, usb 6, usb1 5, install 4, files 4, ext 3, subgpu 3, mnet 3, ehci 3, ed25519 2, update 2, lock 1, sentinel 1, machine 1, smp 1, pci 1, trace 1.
- [ ] 10. (as it stood in v3.0.58:) **** the small functions of the extension read and named (160): the multiplexer, the old PyTon's code writer, Ed25519 and SHA-512, USB, install, the GPU, Photon. **255 functions are still placed and not read**: net 45, tools 42, pt 25, usb 23, photon 16, sysop 15, sound 10, usb1 9, mux 8, ed25519 8, subgpu 7, loader 6, install 6, mnet 6, files 6, gpu 4, ehci 4, ext 3, update 3, sentinel 2, gate 1, crypto 1, lock 1, machine 1, smp 1, pci 1, trace 1.
- [ ] 10. (as it stood in v3.0.57:) ** the core of the kernel is read to the end** - every one
      of its functions has a name for what it does (60 read in this step: the screen's start,
      themes, letters big and small, PS/2, the interrupts and the clock, the map of memory,
      the page tables for programs, the cabinet's lines and drawers, identities, `scan`), and
      so have the gates of the core and the gates into the suits (41). **412 functions are
      still placed and not read**, all in the extension and the suits: pt 53, net 45, tools 42, usb 41, ed25519 28, sysop 25, mux 25, photon 23, gpu 17, install 15, subgpu 13, sound 10, loader 9, usb1 9, ext 7, sentinel 7, mnet 6, files 6, smp 5, pci 4, ehci 4, machine 3, ahci 3, nvme 3, update 3, trace 2, shield 1, gate 1, crypto 1, lock 1.
- [ ] 10. (as it stood in v3.0.56:) ** no function of the kernel or of the suits carries `fn_`
      any more.** About 400 are named by what they do (read, or - where the comment says "by
      its use" - told from what they call, what data they touch and who calls them:
      tools/kdis/digest.py prints that for every function). **513 are placed, not read**:
      they carry the part they lie in and their address (`usb_67401`, `ed25519_6b24e`,
      `core_0fbc0`). To finish 10 is to read those 513; a line `usb_67401 new_name` in
      renames.txt gives each its name when it is read.
      Found while reading: **the cabinet already counts in Fibonacci numbers** - the room an
      object gets on the disk is its sectors rounded up to the next of 1, 2, 3, 5, 8 ...
      (fib_at_least, entry_room). And `guard_tables` was the kernel's main function: it is
      kernel_main now.
- [ ] 10. (as it stood in v3.0.55:) about 310 functions and data named by what they do;
      **259 functions placed, not read** - they carry the part of the system they lie in and
      their address (`usb_67401`, `mux_55e87`, `tools_31519`): a reader sees where a call
      goes, not yet what it does; **350 still carry `fn_`** - mostly in the core, where the
      parts lie mixed. "Finished" is when each of both kinds has been read. They get real
      names as the parts are read for other work (renames.txt takes `usb_67401 new_name`).
- [ ] 10. Names for the kernel's functions. **v3.0.50: 92 more, v3.0.52: 51 more** (v3.0.54: 15 more, read in the multiplexer; v3.0.53: 57 more - the suits, the Sentinel, ACPI, FAT32 of `files`; about 290 named now, 617 functions of kernel and suits still carry an address for a name; the 51 are the gates of the core and what stands behind them in the extension, named one from the other), by the
      texts each function prints - the start of the machine (video, memory, keyboard, mouse,
      font, shield, crash screen), the old PyTon in the kernel, Sentinel, ACPI, the cores, PCI,
      AHCI, NVMe, USB, the GPU, SUB-GPU, Photon. Same bytes. Left: about 500 functions that
      print nothing - each must be read to be named (tools/kdis/renames.txt, a line a name).
      Order by the owner (11 October 2026): 10, 13, 9, 3, 5.
- [ ] 13. Drivers. **AHCI and NVMe are in the kernel already** (v2.x: SATA and NVMe disks, an
      installer onto them) - Claude said they were missing, wrongly. What the machine has is
      shown by `pci` (the controllers), `disk` (the boot disk), `install` alone (the SATA
      disks it could go onto). Missing: Wi-Fi, touchpad, battery. For winlolz / linlolz this
      means the readers can begin from the disks as they are.
      **v3.0.52: `acpi`** - looks through the machine's DSDT and says which of these it names:
      a battery, an embedded controller, a lid, a touchpad or screen on I2C, a PS/2 mouse or
      touchpad, a PS/2 keyboard. Seen in QEMU (PS/2 mouse and keyboard there, the rest not).
      **For the owner to run on the laptop** - the answer says what is to be written:
      - PS/2 touchpad "there": it should move the pointer already; if it does not, the PS/2
        mouse driver is to be looked at.
      - touchpad on I2C "there": an I2C controller driver and HID over I2C - and the place of
        the device is told by code in the table (AML), which nothing here runs yet.
      - battery "there": its state is asked through AML too. So **an AML interpreter is the
        first big piece** for both battery and I2C touchpad; none is in the kernel
        (acpi_start finds \_S5_ by its bytes).
      - Wi-Fi: the card is on PCI (`pci`); a driver needs the maker's firmware, 802.11 and
        WPA2 - the biggest of all, after the rest.
- Seen on the way: the first line of the screen still says **NinuxOS v2.9.59** - the
  kernel's own text, not taken from VERSION.

- [x] **(done in v3.0.79: `install N FREE`)** **The system in unallocated space** - no partition, no volume, nothing another system
      can list. Today the boot sector carries one partition of kind 0x7F over the whole disk
      (v3.0.11, so that Windows would not take a stick for a diskette and write over it).
      What is known:
      - On a disk of its own: the partition line can go. Then Windows calls the disk "not
        initialised" and offers to initialise it - one click writes a new table over sector
        0. The line was the guard against that; without it the guard is the copy of the boot
        sector and of the table (to be written).
      - Beside another system on an **MBR** disk: the first partition begins at sector 2048,
        so sectors 1-2047 (1 MB) are free - the kernel (480 sectors) fits there. The cabinet
        does not (4.3 MB); it goes into the free space at the end of the disk, and the
        kernel is told where by a number in its own sectors, not by a partition line. Sector
        0 keeps the other system's table and gets our loader or a choice of the two.
      - Beside another system on a **GPT** disk: sectors 1-33 and the last 33 belong to GPT,
        the rest of the first megabyte is free the same way. But such machines start by
        UEFI, and NinuxOS starts by BIOS only - an own UEFI loader is needed first (a file
        on the EFI partition, which *is* a listed place), or the start stays on a stick and
        only the cabinet lies on the disk.
      - Unallocated is unprotected: any partitioning tool may give the space away. What
        keeps the system is finding itself by its own marks (`NXEXT1`, `CABN`, `NXPOOL1`) and
        its copies, not a line in someone's table.
      - The work: `install` asks where (whole disk / free space at the end), finds the free
        space by reading MBR or GPT, writes the kernel's place and the cabinet's place as
        numbers; the kernel adds that number to every sector it reads. Every sector number
        in the kernel today counts from the start of the disk - that is the part to change.

- [ ] **winlolz and linlolz** - read the disks of Windows and Linux and copy files out of
      them, to save what is on a machine that no longer starts. Not small. The parts:
      1. *The disks.* What is read today is ATA and USB sticks. A dead laptop of these years
         holds an **NVMe** disk, older ones AHCI - a driver for each comes first, or nothing
         of this is of use. (To check on the test machine: does `disks` show its inner disk?)
      2. *The partitions*: MBR and GPT read, listed with kind and size. Small.
      3. *The file systems, reading only*: FAT32 and exFAT (small - sticks and cards);
         NTFS (large: the MFT, attribute lists, runs, compressed and sparse files; BitLocker
         cannot be read without its key); ext4 (middling: extents, directories as trees);
         later btrfs, LUKS not.
      4. *Where the copy goes*: a file becomes an object (DATA = the file, META = its name,
         path, date) in a drawer of the cabinet or on a second stick; big files need the
         cabinet to hold more than it does now.
      5. *By the rules of the system*: a program has no way to sectors. The readers are a
         kernel suit (`k_lolz`), and the program that shows folders and copies is an ordinary
         one that asks the suit - Files with two more kinds of place.
      Order: 2, FAT32/exFAT, the program, NVMe/AHCI, NTFS, ext4.
      - [x] **Part 2, v3.0.48: `parts [N]`** in the shell - the table of SATA disk N (MBR or
        GPT) and each partition: kind, name, first sector, size. Seen in QEMU on a GPT disk
        made by the test (test/qemu/q_v3_parts.txt). For the owner to try on the machine with
        the 1 TB disk. N counts SATA disks only (`install` counts all kinds together); NVMe
        and IDE disks are not read by it yet; extended partitions of MBR are named, not opened.
      - The owner's machine (11 October 2026): `pci` shows the SATA controller, `install`
        shows disk 0, 953869 MB, ST1000LM035 - the inner disk is read.
      - Found on the way: **`install N BESIDE` is there since v2.0.5** - a partition after the
        others, which stay. The start of "beside another system"; not yet "unallocated".
      - [x] **FAT32 of an inner disk, v3.0.49.** The reader was there already: `files` (suit
        k_tools, v2.9.18) reads FAT32 from a USB stick - list, cd, get. Now `parts` numbers
        the partitions and **`lolz P`** makes partition P what `files` reads (`lolz off`: the
        stick again). Seen in QEMU on a SATA disk made by the test: the folder listed, a
        folder entered, a file brought into the cabinet (test/qemu/q_v3_lolz.txt). Reading
        only - a write to such a disk is refused in lolz_io. The owner's parts on the real
        disk worked (v3.0.48).
        Left as it was: the heading still says "On the USB stick"; a file over 8 MB is not
        brought in; long names as `files` shows them; no folder brought in whole.
      - Next: exFAT, then NTFS (both new readers - `files` says so itself when it meets
        them), ext4; bigger files; a whole folder; then a suit of their own (`k_lolz`) and
        the two kinds of place in the program Files.

## To make the project fly - asked by the owner on 11 October 2026 (v3.0.71: written down, not begun)

- [ ] **Ask, tied to an intelligence** (the owner's priority). What is there: the program Ask
      (apps/Ask.asmo, v2.9.56) - it sends "NX1 SERVICE LENGTH" and the question to a relay on
      another machine, port 7080, and shows the answer; it keeps an answer as a text object.
      What is lost: the relay itself (tools/relay/ninux_relay.py of the old tree is unreadable).
      To do: the relay written anew in Python for this PC - it speaks Ask's protocol towards
      NinuxOS and HTTPS towards the intelligence's API (the owner's own key, kept on this PC
      beside build.key, never in git). That is the owner's own rule: the ordinary internet only
      through a relay. Then: an answer that carries an object (a patch as a text object, kept
      and built in the system by `build NAME`). And the way between the two machines: `net`
      knows the Intel e1000 card only - the laptop's own wired card may want a driver; a phone
      on USB (tethering) works.
- [ ] **An importer: source onto the stick without the build.** Half is there since v3.0.68:
      any other stick or disk (FAT32, exFAT, NTFS, ext) with the sources on it - `files get
      NAME` or `files get *` brings them in as text objects. The other half: `build NAME`
      compiles an object of type:script inside the system - with the PyTon the kernel carries
      (the older, smaller dialect), not with py2asm, which is a Python program and runs on a
      PC. To try in the system what py2asm takes, py2asm has to be written in PyTon itself
      (it leans on Python's own reader of the language today) - the long way, and the right
      one. To do first: `files get` giving a script the type the build wants; a word that
      does both (`import NAME`); what `build` says when the dialect is too new for it.
- [ ] **What a page can hold** - today HTML, CSS, pictures in the system's own form. What
      pages elsewhere hold, by how much each would give the interfaces:
      1. **PNG with see-through dots** (alpha) - pictures laid over one another; the ground
         under the owner's layers of the desk. A reader of PNG wants inflate (the packing
         PNG and zip share - it serves Zipper too).
      2. **SVG** - drawings as lines and curves, sharp at any size: icons, signs, charts. A
         part of it (paths, rectangles, circles, fills, strokes) is enough for most icons.
      3. **Fonts as outlines** (TrueType) - letters of any size, smooth at the edges, instead
         of one size of 8 x 16 dots.
      4. **CSS that lays things out by itself**: flex and grid, rounded corners, gradients,
         shadows, changes that take time (transitions).
      5. **JSON** - data between programs and for the envelope of a parcel; CSV for tables;
         XML where others send it. Markdown for texts people write.
      6. Sound and moving pictures as files (WAV is played already).
- [ ] **Two computers joined by a cable.** A USB-C cable alone between two computers carries
      nothing: both ends are hosts, and a host only asks - there must be a device to answer.
      It works only if (a) one machine's port can be a device (a controller of that kind,
      xDCI, on PCI - `pci` shows whether the laptop has one), or (b) the cable has a chip in
      the middle that is a device to both ends (a "transfer cable"), or (c) both ports are
      USB4 / Thunderbolt, which join hosts but want a driver of their own. The owner's
      ping-pong - two relays that wait for one another - is how (b) works. **What works
      today between two machines is the network**: a network cable from one to the other and
      Meta Net (`serve`, `send`, `get`, `look`) - if the card is one NinuxOS drives.
- [ ] **A phone that is only a screen.** Two programs: on a computer that runs NinuxOS the
      phone itself (its screen drawn there, everything worked out there); on an old Android
      phone a small program that does three things - sends where the finger is, shows the
      picture it is sent, plays the sound. A protocol, not a platform: touch one way, picture
      and sound the other, over the network the phone already shares by USB. For the oldest
      phones the program must ask nothing new of them: plain Java, Android 4, no libraries,
      pictures as JPEG (every phone unpacks those itself). Not on this PC yet: the tools that
      build an Android program. What the phone's own radio does (calls, SMS) stays in the
      phone - the program there would have to pass those on; that is a later question.

## Done since v3.0.66, in the order the owner gave (11 October 2026)

- [ ] **v3.4.86** **Photons scattered, not on a grid; fewer and bigger far off.** The owner: the photons fall always on the same place,
uniform. A box's photons are now sown each at a place of its own in its cell (up to 4 off, by a hash of where it is),
so no grid shows; picture_points draws far off (1400 on) every other point, half as big again, and farther (2800)
every fourth - the density by the distance. Seen in QEMU: the floor without its grid, no holes, 50 FPS. Next (not
begun): the points moved a little every frame and the frames summed (as TAA); living surfaces (grass, flowers) by a
rule that moves them along the normal like wind; a point fading out when the distance drops it, not at once.
- [ ] **v3.4.85** **The planes respected: a photon is drawn as a disc lying on its surface, not a ball facing the eye.** The owner saw
blobs: every point a round spot turned to the camera. Now picture_points turns each point (a row of 18: its normal)
into the ellipse the eye sees of a disc on its surface (squashed along the normal, at least 0.3); the outer part of
each is soft (half its colour, half what lies there); a model's own point that faces away is not drawn (its back -
less work). Seen in QEMU: the floor flat, the hero sharper, no holes. Next (written, not begun): our own format of the
surface - small tiles lying on the model, each with a piece of its texture (4 x 4 or 8 x 8), made by the build from
the FBX into the store; the photons only light them where they fall (photon mapping), the density by the distance.
- [ ] **v3.4.84** **The store opens; the owner's hero from the FBX comes in its place of the ship; round, finer points instead of
squares.** The owner wrote the stick and saw the ship, not the hero, and "not pixelated - squared". (1) Why the ship:
the store never opened for the keeper - the keeper runs in the kernel's ring and handed the store its question (24
bytes) from its stack, which the system does not take for a program's memory, so store_room, store_read, store_write
and store_seal all came back "none" (also before v3.4.83). Now the question goes from the program's own memory
(ninux_store_call). (2) The keeper then ran out of memory writing a part of 512 KB in hex byte by byte: the kernel
writes it at once now (hw 43). Seen in QEMU on a disk of 5 GB: "2 things the build carried in", "girl: from the
store", she stands on her stand. (3) The squares: every photon was drawn as a square of the spacing (16); now a round
point (picture_points), and a model's photons are sown three times as fine (MPS 5) and drawn that big (a photon's own
spacing, its 18th). The hero's detail shows; Engine in QEMU 50 FPS where it was 100 (more points, round ones a little
wider).
- [ ] **v3.4.83** **The carry-in: what the build brings for the user goes to the store, never to the cabinet (the owner: "the user's
files do not use the cabinet"); the owner's stylized hero in Engine (File - Demo: hero).** assets/carry.txt names
the user's things (a drawer, a path, how: fbx or file, the source); the build lays them plain behind the texts (from
128 MB, parts of 512 KB) and puts only their list, carry_list (drawer, path, kind, sector, length, SHA-256), into the
cabinet, signed with the system. The keeper (`carry`, kernel hw 41 - 42: read with the SHA-256, wipe) takes into a
program's drawer of the store only its own things, each checked by its sum, once, then wipes them. tools/fbx_read.py
reads a binary FBX, tools/fbx_points.py makes points of it coloured from its textures - the hero: 23 942 points.
Engine loads a model from its drawer (picture_hex, asm) when the cabinet has none. Demo: hero - the hero on a stand,
orbs Glow and Pulse, pillars Rust and Autumn, a wet floor, Photon with all its light; the eye goes round her. Not seen
in QEMU: the store's part (the store gives nothing there, also before this) - to be seen on the stick.
- [ ] **v3.4.82** **T206 (d): baked photon maps begun - the light bounced once, kept in the photons (Photon light; tried in QEMU).**
Once the scene stands and its light is worked out, picture_bake (asm) lets every photon give the photons around it
its shown colour as light (every 4th photon, 160 far, the two faces turned to each other, by cos . cos . area / pi
d^2) - the floor under the white ship is lit from it, a coloured wall tints the ground beside it. A slice a frame, 32
slices; then the light is worked out again with it and kept in the photons (a 17th of their row) till the scene
changes - the eye moving costs nothing. picture_light and picture_live add it, colour by colour. Settings: Bounce
light; Profiler: a line. Not yet: walls between (a thin wall lets it through), more bounces, kept on the disk.
- [ ] **v3.4.81** **T206 (c): soft shadow edges and ambient occlusion (Photon light; tried in QEMU).** picture_light (asm) now sends
five rays to the sun a little apart and lights a photon by how many get through - the shadow's edge is soft, and
wider the farther the box that throws it (as a real sun's). Ambient occlusion: short rays out of the photon's face
(up to 14 ways, 60 far) against the boxes and the models' boxes; the sky's light is less by how many meet one -
corners, the foot of walls and the ground under things go darker. A box whose sphere is far from a ray is not tried,
so the extra rays cost little; the light is still worked out only when the scene changes. Settings: Soft shadows,
Ambient occlusion; Profiler: a line "soft light".
- [ ] **v3.4.80** **T206 (a) begun: the sky by the sun, and the camera's work after the picture - exposure, tone, bloom (Photon light;
tried in QEMU).** The sky goes from high up to the horizon (picture_rows, asm): by day the SkySphere's colour, lighter
at the horizon; when the sun is low, orange at the horizon and a dusk violet above, and the whole picture graded warm.
The sun is drawn on the sky where it stands. After the photons, picture_post (asm): the exposure follows the
picture's mean brightness slowly (the eye getting used to the light, 0.75x .. 1.75x), a tone curve with a shoulder
keeps the bright from burning out, and bloom - the bright dots at a quarter size, blurred twice across and down, laid
back eased between the dots - makes the sun, the light and white things glow. Settings: Exposure + tone, Bloom;
Profiler: a line "after (camera)". 100 FPS as before.
- [ ] **v3.4.79** **T206 written: the light and the physics of Unreal Engine 5 and Unity 6, set against Photon.** 31 techniques - the
lights, shadows, the light that bounces (Lumen, lightmaps, probes), air, sky and the camera (fog, exposure, tone
mapping, TSR / DLSS, Nanite), and physics (Chaos / PhysX rigid bodies, colliders, the fixed step, joints, characters,
destruction, cloth, vehicles, Niagara / VFX Graph, water) - each with where Photon stands ([have], [part], [no]) and
a proposed order for the owner to choose from. Nothing in the system changed.
- [ ] **v3.4.78** **T201: the taskbar's flicker - two causes found and mended (tried in QEMU; to be seen by the owner).** (1) Once a
second the desk drew the tray again even when nothing in it had changed - on the theme glass the whole bar was put
back and drawn anew, on the plain one the tray was wiped and drawn: the bar blinked. Now the tray is drawn only when
what it shows changed (the network, Bluetooth, the battery, the bags lit, the look; a tray program of its own is
still asked each second). (2) When a notice went away after five seconds the whole desk was drawn anew - the
wallpaper over the taskbar, then the bar again. Now what lay under the notice is kept and put back.
- [ ] **v3.4.77** **T126 Photon: X and H kept (the owner, 5 December 2026: "yes, they stay").** X pushes a photon out along its
normal (by X / 2), H is a level free to the rules, A is the alpha - written as decided in TODO and
docs/ENGINE_IDEAS.md (point 6). Nothing in the system changed.
- [ ] **v3.4.76** **T126 Photon: more levels - X, H and alpha (tried in QEMU).** A photon's row is 16 now: besides T and W it has
X (pushed out along its normal, by X / 2 - a swelling, a bubbling, armour), H (a level free to the rules) and A
(how solid: 0 not seen, 255 solid, between: mixed over what is behind - the owner's ARGBTWXH, "the levels after the
first four programmable"). A new op `level L` (T, X, H or A): the ops after it move L, and the colour ops read L
(tint by H ...) - in asm, picture_live. picture_points draws the solid photons first, then the see-through ones mixed
over them (their depth not kept), each moved out by its X. Built in: the pickup half see-through (Glow: level A, set
150); a new texture Pulse - X bubbling, H a yellow tint, A pulsing (the weapon wears it). The Inspector shows level
with its letter (a click: the next).
- [ ] **v3.4.75** **T126 Photon: a texture made and changed in the Inspector (tried in QEMU).** The texture's panel is an editor
now: a row an op - a click on its name gives the next op, - + its numbers (by 1, 10 or 100), a colour clicked gives
the next, x takes it out; + op adds one to the ops, the trigger or live; variant's count, scale, patch with - +.
Wear puts the texture on the selected object (first of its tags, another texture's tag taken off), Take off takes
it away. In the Hierarchy, + on the row Textures makes a new texture (a blue pulse). Every change writes the
texture's line again and sows the photons anew; the Hierarchy's counts follow at once. The textures saved with a
scene now win over those of the same name (what was changed and saved comes back).
Written as tasks (the owner): T201 the taskbar sometimes flickers; T202 Devices (as Windows' Device Manager, a ! on
a device with a problem); T203 shared spaces between machines (a handshake by a #name handle, a signed register,
copies that follow their original); T204 Wookipedia and the templates for pages; T205 the Net Sphere and search.
- [ ] **v3.4.74** **T126 Photon: the textures in the Hierarchy, kept with the scene (tried in QEMU).** The Hierarchy has a folder
Textures (how many) that opens with a click: a row a texture of Engine's memory - its colour, its name, how many
photons wear it (counted at the sowing). A texture clicked shows in the Inspector: its ops, its sockets (each part
after a |), its photons, the objects that wear it. File: Save keeps the textures in engine_scene too (a line each,
`texture Name: ops | sockets`); a scene read adds the textures whose names Engine has not got (its own, of
engine_levels or built in, stay). A new texture sows the photons anew.
- [ ] **v3.4.73** **T126 Photon: the texture sockets live and variant (tried in QEMU).** A texture's line takes two more sockets after
a |: `live: ops` - ops on W every step (add, set, cycle, fold, shift, drop; the trigger's socket can use them all
now too), run in asm by picture_live; `variant: count n, scale k, patch s` - how its photons differ from the start
(W one of n, times k; within s spacings alike, in patches), set when they are sown. Built in: the wet floor
twinkles (live: drop 30 0, drop 900 1 with the colour op variant - a few photons bright for a moment), the pickup
glows in patches (variant: count 4, scale 128, patch 2 - four phases of its pulse). The console counts the sockets.
- [ ] **v3.4.72** **T126 Photon: a model's shadow, a model chosen in the Inspector (tried in QEMU).** obj_points.py also makes the
model of a few boxes (the cells its points touch, filled from bottom to top and joined; the ship: 12) - Photon tries
the sun's rays against them, so the model throws its shadow. A photon knows whose it is now (a 13th of its row), and
picture_light lets a model's boxes shade every photon but the model's own (they would darken it from inside). The
build writes the object model_list (the models' names); Inspector, Mesh: a click goes from the box through every
model and back to the box (Undo keeps it).
- [ ] **v3.4.71** **T126 Photon: models as clouds of points (tried in QEMU).** The road from a real model to Photon: an .obj in
assets/models/ (with its .mtl colours) becomes at the build the object model_NAME - tools/obj_points.py sows every
triangle with points 16 apart (of the model's 1024), each with its colour and the face's normal; its DATA is a picture,
so Engine reads it where data_take put it. An object of the scene with a model (the 15th value of a scene line) is
sown by Photon from the model's points instead of its box's faces: scaled to its half sizes, turned as it is, one
photon a cell of the spacing and a way it faces. The sample scene has a Ship (assets/models/ship.obj, an original
little ship: hull, canopy, wings, fin, two engines with a glow). The frame was the same with it and without it.
- [ ] **v3.4.70** **T126 Photon: the levels in asm - picture_live (tried in QEMU).** The rules' ops of the living photons ran in the
program, a photon at a time (about 6500 a frame); now one asm call does a company: T moved on by the ops (add, set,
cycle, fold, shift, drop, when, spread, heat, ask with the socket trigger), then the colour through the levels
(tint, glow, season, glint, variant) - as the program's loop had them. The lit companies are shown by it too. With
lighting on the frame went from about 20 ms to 5 ms in QEMU; fire, rust and the autumn wall look as before.
- [ ] **v3.4.69** **T200 done: a started program calls another program's socket, with ownpages on (tried in QEMU).**
Two things stood in the way. (1) At the door a call's object is a handle (with ownpages the cabinet is closed to
the program): handle_ok asked memory_user_ok first, which gives 0 back when it says no - and then compared the handle
with that 0, so the cabinet's objects (v3.4.57) were never let through for a call: -1, not a word. The address is
kept now. (2) The socket's code lay in the cabinet, closed in the program's tables: the multiplexer's road - a fresh
copy of the object in the program's own memory, its code open to be run - was taken only when programs run on every
core; now with ownpages too (own_call_road, New.kasm). door_object asks a handle of the cabinet quietly (it said
"refused" of every call it then let through). Engine calling a test object and figlet answered 2 and 1, with
ownpages on and off; Engine, Aparathus, Npad, Solitaire and Base ran with no refusal and no fault.
- [ ] **v3.4.68** **The kernel draws smooth letters - deskoff's (tried in QEMU).**
The owner likes deskoff's letters: they are face 0 of the object `letters` - JetBrains Mono in the kernel's own cell,
8 x 16, a byte a dot of how solid it is. draw_letter now comes to them first (New.kasm, smooth_draw): once the
kernel's font is loaded the 256 cells are copied into a table of the kernel's own (32 KB), and each dot is mixed
between the background and the colour by how solid it is - the same place, the same size, nothing moves. The shell,
the boot's words, every letter of the kernel. `letters_way` saying "classic" (Settings), or no `letters`: as before.
Found while asking why Engine's ob_call answered -1: T200 written (a program started as its own task cannot call a
socket of another program; from the desk and deskoff it can - not new with the 32 MB arena, the same with 8).
- [ ] **v3.4.67** **T126 Photon: the rules as textures - objects of Engine's own memory with a socket trigger (tried in QEMU).**
A rule of the colour's levels is a texture now: its name (the tag that chooses it), its ops, and its sockets after
a | - "Name: ops | trigger: ops". The new op ask runs the texture's trigger when the rule's trigger fired: its ops on
W (set v, drop n v). The textures live in Engine's memory (the built-in lines or engine_levels), not as objects of
the cabinet: nothing is written, no drawer. Built in: Rust (the sample barrel) - it browns slowly, at the mark its
trigger leaves dark flakes on one photon in four. Found on the way: ob_call from Engine answers -1 for every program
(figlet too) - to look into (since the 32 MB arena of v3.4.63?).
- [ ] **v3.4.66** **T126 Photon: the light companies in asm - picture_light (tried in QEMU).**
A company of the photons (every fourth) is lit in one call: the sun on its face and a ray to the sun tried against
every box (the slabs of _shadowed), the light kept in its row and, for a photon with no rule, its colour in that light.
The boxes and the sun go in a small picture; the photons with a rule are shown through their levels by the program.
The scene went from 20 to 50 FPS in QEMU while the light is made.
- [ ] **v3.4.65** **T126 Photon: true neighbours - a trigger reaches the photons within 1.5 spacings (tried in QEMU).**
After the sowing a grid of cells (2 spacings a side) is built for the living photons whose rule has spread; every
such photon keeps up to 8 neighbours of the same rule within 1.5 spacings (the 27 cells round it). spread now walks
them, not the next one sown - so the fire crosses a face's rows and goes round the crate's edges to the other faces.
- [ ] **v3.4.64** **T126 Photon: no gaps near the eye, metal on the photons, a trigger that reaches its neighbours (tried in QEMU).**
A photon is drawn a little over its spacing, up to 48 dots (12 left a wall close by in teeth); the metal of a thing
takes the sky into its photons as the faces did; two ops more for the rules - spread a (the action of a trigger
reaches the photons sown beside it) and heat a (T grows once it has caught) - so Burn now catches somewhere on the
crate by chance and creeps over it, charring as it goes.
- [ ] **v3.4.63** **A program's own memory 32 MB (was 8) - tried in QEMU; T126: the levels' rules are small programs, T a trigger;
T199 GICON written.** The kernel gives every program 32 MB of its own (one constant, ARENA_SIZE, in every place
that knew 8: the arena, its map of pages, its tables, the guards); Npad, Aparathus, Base, Solitaire, Engine run.
The colour's levels: each rule a line of text (`Name: op a b, ...` - add, set, cycle, fold, shift, drop, when;
tint, glow, season, glint, variant) in the object `engine_levels` (written in Npad), built in when there is none;
`when` makes T a trigger (crossing its mark changes W - the sample crate heats and chars). GICON: animated icons.
- [ ] **v3.4.62** **T126 idea 2 - ARGBTW, the colour's own levels, on the photons (tried in QEMU); T192 - T198 written (Claude's seven,
taken by the owner).** A photon's row now holds, after its colour, the light it gets, T (time: water, a season, a
pulse), W (its variant) and the rule that reads them, chosen by a tag (Component - Live: Wet / Autumn / Glow). The
sample scene: a wet floor where drops fall and dry, a hedge that turns through the year (W makes each leaf turn
sooner or later), a pickup that glows from inside. The levels live a company a frame, no ray cast again: 100 FPS.
- [ ] **v3.4.61** **T126: Photon draws the Engine's view (Settings - Photon light) - tried in QEMU.** The scene becomes photons sown
evenly on every face (16 apart, 10 587 in the sample scene); each keeps its colour, lit by the sun - the
DirectionalLight where it stands - with its shadow found by a ray through the boxes (shadows the faces never had);
the light is worked out in four companies, a quarter a frame, only when the scene changes, so a moving eye only draws
the points (picture_points, asm in the runtime): 50 FPS in QEMU while moving, 160 ms a frame while lighting.
- [ ] **v3.4.60** **T189, T190, T191 written (the owner's ideas): an instance of NinuxOS on every disk, each for its work (games in
console mode, office, media), entered from the Drive Manager by a restart from inside; a browser and an office suite
that come with the system (through the guest first, then ports - NetSurf, LibreOffice's writer); copyright, terms
and licences in new slots of the ASMO object, agreed to at a program's first start, with a mock-up program to try
it. Not begun; only the TODO changed.
- [ ] **v3.4.59** **T126 (the DLSS road, step 4): the meter and the True Frame - tried in QEMU.** While the eye moves in Temporal 2x,
the carried picture is compared at 1 dot in 64 of the columns the turn draws exactly; below the threshold (Settings:
Meter 40 dB / 20 dB / off, 20 by default) the whole picture is drawn at once. Faces write their depth along each
column; the sky is carried as far away; holes take the farther dot beside them. Found and mended on the way: the
runtime gave back every picture but the last one made (pictures are held as numbers) - Engine's four pictures
overlapped, so the carried frame was never right; and the still picture was made sharp only when the mouse moved.
- [ ] **v3.4.58** **T188 written - IMPERATIVE: the kernel written anew from a description, not kept as a disassembly with addresses;
it leads NinuxOS 4.** The map of everything the kernel does (docs/KERNEL4.md), the layout of the new kernel by
parts with every place by name and the programs' ABI kept, the parts written one by one beside the old, the full
test of the new kernel (every door and service, every program, both starts, Puffer, the net, the guests), then
4.0.00. Not begun; only the TODO changed.
- [ ] **v3.4.57** **T70: the cabinet read through copies - `ownpages on` by default again, and the programs run with it (tried in
QEMU).** A program behind ownpages sees only its own memory; the runtime read the cabinet's objects in place, so in
v3.4.54 every program stopped. Now what a program reads of an object itself is a copy in its own memory, made by the
kernel with the same keys as the search (kept until the cabinet changes); META values and an object's head are
copied too; the doors take an object of the cabinet as a handle only where the kernel reads it, never where it
writes. The old programs (NET, Studio - not made by py2asm) see the heap as before until they are written anew.
Npad, Engine, Aparathus, Libtry, Switches, Base, Printer and NET ran with it, desk mode too, no refusal in the log.
- [ ] **v3.4.56** **T187 written, and its prototype made: Aparathus, a phone on the desktop (seen in QEMU).** The owner's idea: beside
Bags, a widget in the style of an Android phone - its own wallpaper and settings, screens that slide (the leftmost a
news feed), apps that run only inside its screen, programs pinned to it that go out to the full desktop; later the
synced digital clone of a real phone with NinuxOS Mobile, over Wi-Fi. The prototype (apps/Aparathus.asmo, an icon
on the desk): frame, wallpaper (four, kept), status bar and clock, the notification shade, three screens (news,
home, pinned programs) slid by keys, a drag or the dots, and four mini apps inside - Messages, Phone, Notes,
Settings. The news, messages and notifications are made up.
- [ ] **v3.4.55** **The programs run again; the red line names the program (tried in QEMU).** The owner on v3.4.54: the system runs,
but no program does - each stops with a red line. Seen in QEMU: `ownpages on` by default (v3.4.53) closed the
cabinet to the programs, and the runtime's smooth letters read the object `letters` in place at every text - every
program stopped at its first word. ownpages is off by default again (`sys ownpages on` still turns it on); it comes
back when the runtime's reads of the cabinet (letters and 8 more) go through doors that copy. The red line said
'test object' for every program: the fault was looked for among the cabinet's objects, and a program runs from its
own copy - now it says the program's name.
- [ ] **v3.4.54** **T70: an ended program's memory stays closed to the others (built, not run).** A program that ended gave its 8 MB
back - the kernel's heap again, where windows, lists and buffers go next - and it was opened in every other program's
tables, so a program running with `ownpages on` saw that part of the kernel's heap from then on. Tables made for
`ownpages` now carry a mark and keep it closed; the kernel's and the older programs' are as before. Read on the way:
the kernel's tables already close every running program's memory, so the desk cannot reach a program now - tables
of its own for the desk are for SMAP, the next step.
- [ ] **v3.4.53** **T70: every program sees only its own pages, from the start (built, not run).** A machine with no autorun written yet
starts with `ownpages on` beside the floors (Switches' AUTORUN_FIRST, as in v3.4.49): a program started then gets
tables where the kernel's heap, the cabinet's objects and every other program's memory are closed to it - and with
it the fences under the tasks' kernel stacks and the data only through doors. It ran in QEMU in v3.3.79. Unticked in
Switches it stays off; a machine whose autorun is written keeps it. T186 moved from the partial tasks to the open
ones (not begun). Next for T70: the desk on tables of its own.
- [ ] **v3.4.52** **T69 done for the programs: their code is never written, their data never run (built, not run).** A program of the
store is now closed as one of the cabinet: its code pages read only, its values' pages never run (when py2asm made
it). A library of libload, once copied into the program and given its addresses, asks the kernel to close its pages
(0xB0 with bit 61): only pages that may run, only in the program's own 8 MB, never the block of its object. Left is
the kernel's and the desk's own memory, where code and data share 2 MB pages - the desk's own tables first, the same
step as SMEP/SMAP: it goes on under T70.
- [ ] **v3.4.51** **T76 done: nothing comes by the net to be run (built, not run).** Meta Net carries only plain objects - no code - of
the kinds page, style, image and text; a page's PyTon script is compiled by the build, never on the machine. Two
tables of the network suit were bare bytes pointing to the places the data had before v3.3.76: the list of the kinds
that may travel (the check compared with whatever lay there) and the words for the other side's answers ("no object of
that name there" and the rest). Both are by name now. A stick's update already takes only the build's signature and
never an older version (v3.3.31); code by the net, when nx.update comes, takes the same and the owner's key (T186).
- [ ] **v3.4.50** **T74 done: a start not as built is not passed by (built, not run); T186 written - trust by key, not by code.** The map
of the disk (signed in the Sentinel's list) holds the SHA-256 of the boot sector, the kernel and the UEFI start; the
check at every start said a change only in red on the shell's screen, which the desk covered at once. Now a change
keeps the desk from starting by itself: the red lines stay, a word says what it means, `desk` goes on. The boot sector
cannot check the kernel (its 512 bytes are full, and a sum beside it is written anew by the same hand); a start proved
from the firmware up is Secure Boot / a TPM - T185, T186. T186, from the owner's question (open source: a hacked
version that goes round everything?): in the open only a key can stay secret - the person's data under the person's
key, only code the owner signed runs on his machines, the machines of a circle admitted by the owner (a fingerprint
once), and a measured start through a TPM so a machine can prove which build it runs.
- [ ] **v3.4.49** **T75 done: the floors on at every start, after the desk is up (built, not run).** A machine whose text autorun is
not written yet starts as if it said `sys floors on`: Switches makes the floors once Desk2 has started (made before
the desk, the Y520's desk did not start - v3.1.24; made after it, as `floors on` from the desk, they were tried).
Untick the floors in Switches and autorun is written without them - that stays. `floors off` made the floors too
(it begins with o); now it says they stand until the next start and how to keep them off then. The kernel's own code
stays unsummed: it mixes data, a sum of it changes rightly.
- [ ] **v3.4.48** **T73 done: another program's data the part asked, never the whole - the package pup_relay (built, not run).** The
relay of the kernel hands texts, never an address, so what comes through it is only what the owner chose to give.
pup/relay.ptn makes the asking one way for every program: ask_begin / ask (the question into the owner's box, the
answer awaited in the asker's own), question / answer for the owner (it answers only into a box of the one who
asked - the relay says who), lines_part for handing some lines of a text. Base already asked this way (basehere);
now any program can. Compiled with a small program and assembled; the build lays it in pupkits.
- [ ] **v3.4.47** **T78 done: a machine known by its key, not by its address (built, not run).** The machines' channel (mnet) already
signed its greeting (Ed25519) and sealed what it carries; now a key kept before is that machine wherever it is (a new
address from DHCP moves with it), an address kept with another key is refused and said in the log, and what is kept
is in the cabinet (netpins) - a restart forgets nobody. Found on the way, older than this: kernel/suits/Network.kasm
held the places of its own buffers as bare numbers (0x8aa60, 0x8ab8c, 0x8b78c ...); code added since v3.3.76 moved
those buffers, so making and saving the network's key wrote beside them. The numbers are the buffers' names now.
- [ ] **v3.4.46** **T86 done: the backup pool surely unreachable from a program (built, not run).** Every write of the disk passes one
gate (disk_write); one that touches the pool's stretch is refused unless the backup itself writes there (backup_io
opens it for its own write alone), the person works in the shell itself (format, install) or in maintenance mode -
said in the log with who asked. Found on the way: the database's sectors were read twice from the program's memory
(once to check, once to use) - a program on another core could change them between; now taken into the kernel's
own first.
- [ ] **v3.4.45** **T77 and T72 done (built, not run - the owner: without QEMU).** T77: one machine may send at most 3000 frames a
second (about 4 MB a second of full frames); the rest of that second is not taken and the log says its address (the
first 16 of a start) - eight machines counted, the one least heard taken for a new one. A parcel taken once: the
machines' own channel (mnet) makes each session's key from fresh chance of both sides, so an old parcel played again
fails its check; TCP's own numbers do the rest. T72: every block of memory is 8 bytes longer and ends in a number
no program can know (the start's secret mixed with its place); when it is given back the number must be there - a
block written past its end is said in the log with who did it. The number at the foot of a frame is for compilers:
the kernel is written by hand, PyTon checks its bounds itself.
- [ ] **v3.4.44** **T88 the login, seen in QEMU by Claude.** Where the data is locked (`key make` was done), every start of the desk
asks the PIN before anything else - the dialog of `key open`; so does the desk at once when the data was closed by a
time away. A wrong PIN is asked again; ESC goes on with the data locked (said in the log). The mouse counts as
somebody here too. `key away N`: the minutes before the data is closed (0: never; 15 at the start, until the power
goes). Tried: test/qemu/q_t88_login.txt (away one minute, a wrong PIN, the right one) and q_t88_login_start.txt
(locked in the shell, the desk started: the login first, ESC - the desk, the data locked).
- [ ] **v3.4.43** **The security list T69 - T90 gone through by Claude, tried in QEMU; the tray's icons from the mobile.**
T71a closed: a program behind the shield never read the keyboard itself while the multiplexer runs - its poll door
goes through api_table, where mux_hooks_on puts the program's own queue; QEMU (test/qemu/q_t71a_keys.txt): 38
letters into the Npad in front, none into the one behind; the unused door_poll is out of the kernel. T82: `switches`
says IBPB, STIBP, SSBD, and `switches leaks` / `switches leaks off` turn STIBP and SSBD on and off. T85: a program
that takes more than nine tenths of the processor for 30 s is written in the log with its name (burn_watch). Closed:
T71, T79, T80, T82, T84, T85, T87, T90; T81, T83, T89 and the hardware parts of T82, T84, T85 carried in T185.
Still open, each a piece of its own: T69, T70, T72 - T78, T86, T88. The tray: Wi-Fi and the battery drawn as on
the mobile (tools/smooth_letters.py --icons makes only the icons' face anew).
- [ ] **v3.4.42** **T12 Interfacer's forms; R3 finished; T140 weighed; T103 tried in QEMU by Claude - two bugs found (T184).**
Interfacer's Save also writes the page as a form (NAME_form, the XML of pyton/uiform.ptn - Forms and any program draw
it); its Load takes a form in XML, JSON or CSV and makes its items parts (round trip tried under Python). R3: the last
parts of tools/build_disk.py in modules of their own - nxkernel (the kernel, the key, the version), nxsuits, nxseal, nxmap;
the build's report the same line for line. T140: (d) is so already (only data on the machine's disk, every program on
the stick); (c) guest keys - a job of its own in kernel/Key.kasm; (e), (f) wait for hardware. T103: Claude ran Printer
in QEMU (test/qemu/qc_printer2.txt - Deskoff sets it up, no clicking of fields; Deskoff got `relay BOX TEXT`): the
printer is kept and listed, but the Test page's bytes at port 9100 were an old DHCP frame and a text handed to the box
Printer was not taken - T184.
- [ ] **v3.4.41** **Side by side (T03); the widgets in the start menu (T176); T180, T08, T114 closed (the owner, 5 December 2026).**
The owner split the screen in 4: "everything is barely visible, the text cramped and pixelated" - the parts are pictures
made small. Now the start menu has **Side by side: 4 / 9**: the kernel (tile_service, programs function 0x35;
tile_windows in py2asm) moves the first 4 (9) windows into the parts and gives each the part's size - its program lays
itself out anew, as when a window is made whole; nothing is made small, keys and the mouse go to the window as always.
A program started or ended is laid in again; "Side by side: off" (or a double click on a bar) puts each back. "All at
once: 4" stays as the overview. The owner did not know where the widgets are: the start menu has "Widget: the clock"
and "Widgets ..." (Deskset). Closed by the owner: T180 (no hang while the machine stands), T08 (the wheel NOT tried -
his mouse's wheel is broken; closed with that warning), T114 (the bar at the top works).
- [ ] **v3.4.40** **T163 closed: no shadows left behind (the owner, 5 December 2026: "no traces are left any more, close this point").**
A window closed (v3.3.33), put away (v3.4.05) or a program run inside Deskoff (v3.4.05) leaves nothing of itself or of
its shadow. Marked in TODO, docs/QC.md and docs/QC_RUN.md (3.3, 6.1); out of the list of partial tasks.
- [ ] **v3.4.39** **T183 begun: the QC run - docs/QC_RUN.md; Deskoff's put, show, call.** The owner: "sometimes I am confused what to
test." All 102 open points of docs/QC.md gathered by program, in the order of one pass through the system (the start,
the shell's words, the desk, joined windows, sliding lists, Deskoff, the programs, the phone), in Bulgarian, each with
where, what to do, what must be seen, and an arrow for the result; the points that need a special build or tool apart.
Two QC points could not be tried by hand (Figlet's sockets have no window): Deskoff got `put NAME TEXT` (a text object
written), `show NAME` (its lines), `call OBJECT SOCKET [N [M]]` (any object's socket, its answer shown).
- [ ] **v3.4.38** **T182 started: pup - packages of PyTon functions (the owner: "the CMD shell of the desk - deskoff - with normal
rights; no need to go into the kernel for packages; they live in the object and in the cabinet").** A package is
pup/NAME.ptn: PyTon functions only. A program takes it with `from pup_NAME import ...`; py2asm builds the functions
straight into the program (the carrier way - nothing to install for it to run) and writes `imports: pup_NAME` into its
META. The build puts each package into the cabinet as the text object pup_NAME (kind pup, the drawer pupkits) - its
source, to read. Deskoff has the command `pup`: list, show NAME (its functions and what they do), needs PROGRAM (what
it relies on), add TEXT NAME (a text of functions kept as a package). The first package, pup_strings (words, rtrim,
ltrim, rstrip_ch, lead, num, hex_num, has, spaces, lines, is_space), was taken out of Figlet, which now imports it
(723 cases, 0 differ). No kernel change.
- [ ] **v3.4.37** **Figlet: a slot per caller; T182 pup and the socket `imports`; T183 the overhaul (the owner, 5 December 2026).**
`ob_call("figlet", "render", N, 0)` reads figlet_in_N / figlet_set_N and writes figlet_out_N (0: the plain names), so two
programs drawing at once never take each other's text (723 cases, 0 differ). TODO T182: pup - packages of PyTon
functions taken in from the shell, a META `imports` the build fills in (the carrier way), autoimport, a mark in META.
TODO T183: the overhaul - a page of every program (what for, who asked, its state), QC rewritten point by point so
that nothing needs the conversation; until then the QC points go first. docs/OOP_TO_OP.md: ob_call hands numbers.
- [ ] **v3.4.36** **T181: the first port by docs/OOP_TO_OP.md - pyfiglet (MIT) became the object `figlet` (apps/Figlet.asmo).**
Big letters made of letters. pyfiglet's classes became one object: FigletFont -> a source (the text object
font_standard, assets/figlet/standard.flf, in the drawer figlets), FigletBuilder -> the state of one call,
FigletProduct -> the product figlet_out, Figlet's arguments -> the source figlet_set (font, width, justify,
direction), the text -> the source figlet_in. Sockets: render, fonts. The rules of putting letters together
(smushing, the hard blank, breaking at the last blank, right to left, justify) are pyfiglet's, rule by rule.
test/figlet/figlet_test.py puts the port and the original side by side: 722 cases, 0 differ. build_disk: the
Sentinel's list skips a drawer that is new in the build (it is not in the base image).
- [ ] **v3.4.35** **T181: from OOP to OP - docs/OOP_TO_OP.md (the owner, 5 December 2026).** Ported OOP code is rewritten into objects,
not translated: a class becomes an object with the functions it needs as sockets, an instance a source, an answer a
product, inheritance flattened, small value classes melted into numbers and lists. The page is the AHA sheet - each
OOP pattern beside what it becomes, one example both ways, and the steps of a port.
- [ ] **v3.4.34** **T180: the keys kept awake (the owner, 5 December 2026).** The keyboard and the mouse share the PS/2 controller; it
raises its interrupt once when a byte comes, and if that one is lost the byte stays, no new interrupt comes, and both
go silent for good - the likeliest cause of the hang after an idle while. ps2_watch (kernel/New.kasm, every loop of
the multiplexer): twice a second a byte left waiting in the port is taken as the interrupt would (ps2_take); the log
says so the first time and every 64th. USB keys and mice not touched - looked at if the hang is seen with one.
- [ ] **v3.4.33** **T91 closed (the owner, 5 December 2026: "no, leave it").** The screen keyboard of the shell and the split screen
stay in the kernel: a suit runs in ring 0 too, so moving into one frees room, not a door (and the kernel has 68 KB
free); `keyboard` as a program would need a way for a program to put keys into another's input (T79) - worse than
what it removes; the desk has Keys already.
- [ ] **v3.4.32** **The papers of v3.4.30 - v3.4.31 completed (5 December 2026):** T156 marked done in TODO with what v3.4.31 did, out
of the partial tasks; docs/QC.md got the two entries to try (windows made whole under a top bar; Langley's packs).
- [ ] **v3.4.31** **T156 done: a program's language pack out and in (5 December 2026).** Langley - E puts the chosen program's texts
in this language out as the object pack_XX_NAME ("[NAME]", then "English, a tab, the translation" a line, like a
subtitle file), to share as it is; I takes such a pack in - every line whose English the program has gets its
translation, F2 keeps the tree and speaks it, no build.
- [ ] **v3.4.30** **T114: the kernel knows the bar's edge; R3 step 2 (5 December 2026).** With the bar at the top (desk_layout `bar
top`) a window made whole by a double click on its bar now stands under the bar, not over it, and pulling by the
corner and snapping to the edges keep off it too - Desk2 tells the kernel (bar_edge, 0x34; kernel/New.kasm: the
taskbar's height taken from bar_top_dots / bar_bottom_dots instead of a fixed 34 at the bottom). R3: assembling
(tools/nxasm.py) and the UEFI volume with the guest's area (tools/nxuefi.py) out of build_disk (1183 -> 1025 lines);
the build's report the same.
- [ ] **v3.4.29** **T180 written down (the owner, 5 December 2026):** the keyboard, sometimes the mouse, stops after the machine stands
idle a while - to be looked into and kept awake: the PS/2 port, USB suspend and the transfers, the machine's idle
(EC / ACPI, C-states), the Y520's EC. In full under T180.
- [ ] **v3.4.28** **T03: a part of the split screen that works (the owner, 5 December 2026: "both can be options, a system option how
they work").** While the screen is split in 4 or 9, a part can be made the active one: the keys go to its program, and
the mouse over it is turned from the small picture to where it is in the program's own window. Deskset - "Split
screen: a part made active by": a click (ESC makes the screen whole with it in front), or a double click (one click
makes it whole as before - after a third of a second, waiting for a second). desk_layout `split click / double`;
Desk2 tells the kernel (split_mode, 0x33; kernel/New.kasm: split_forward, split_whose, split_part_at, the parts'
places kept by split_part). Left: a desk of its own in every part. And TODO has a list of the partial tasks now -
begun, not finished, with their last step (the owner: "what is not finished ... partial tasks").
- [ ] **v3.4.27** **R4 measured and closed (5 December 2026).** The "copies" between programs are not one thing: `_resized` 23 of 23
kinds, `_frame` 19 of 18, `_status` 22 of 16 (place and colour differ); the only one alike, `_c(role)`, is one line.
One helper each would only move code, not share it - closed with the numbers in TODO.
- [ ] **v3.4.26** **R3 step 1, T05 closed (the owner, 5 December 2026: "we continue with T05, T03, R3 - R5").** tools/build_disk.py
in parts: the signature and the packing in tools/nxsign.py, the cabinet's objects, tables and places in
tools/nxcabinet.py - moved as they were, build_disk imports them (1522 -> 1183 lines). The build's report is the same
line for line (every object, its size, its sector); only the two new files more among the sources. T05 closed: the
fixed panels stay fixed on purpose, the rest follow their size.
- [ ] **v3.4.25** **T126: four tricks for the 3D engine (the owner, 5 December 2026).** From the talk on emulating quantum computing -
what really gains speed: lazy memory (demand paging, copy-on-write), lazy evaluation, probabilistic structures
(Bloom filter, HyperLogLog, count-min), randomised algorithms (Monte Carlo light, random sampling). Written into T126
with where each fits in the engine and the order.
- [ ] **v3.4.24** **T179 Pine, the plan in detail: docs/PINE.md (the owner, 5 December 2026).** Pine on NinuxOS (a PE loader, Wine's
Windows calls onto NinuxOS's), the guest only for 3D through a ring (wined3d / Gallium Nine over Mesa first, NVIDIA's
580 with DXVK for speed), eight steps from a hello-world .exe to the market, what will not run, the open questions.
To be thought through again when taken up.
- [ ] **v3.4.23** **T179 Pine: the GPU in the guest is there already (the owner, 5 December 2026).** guest vbios / guest start, nxgpu
on the GTX 1050 Ti and the gpu library (T142, v3.2.66) are the hybrid way's renderer in its first form - Pine's 3D
turns the game's Direct3D into that command path: (i) by Pine itself onto nxgpu (Direct3D 8 / 9, the old games;
textures and shaders needed), (ii) NVIDIA's driver in the guest with DXVK for the new ones. In full under T179.
- [ ] **v3.4.22** **T179 Pine, the steps written out (the owner, 5 December 2026).** The guest's way in seven steps (the screen, the keys,
a disk, the network, the sound, more memory, the GPU passed through) and the hybrid way the owner asked for: Pine on
NinuxOS itself from Wine's source, the guest loaded only with the 3D renders (the game's Direct3D through a ring in
shared memory to DXVK in the guest, the frame back) - proposed as the way. In full under T179.
- [ ] **v3.4.21** **T179 Pine written down (the owner, 5 December 2026):** Windows games on NinuxOS - Wine in the Linux guest first,
then a Pine of our own (a PE loader and the Windows calls, Wine's code where it fits) for the old and 2D games, 3D
last over the GPU path. The task in full under the desk's tasks (search "**T179.").
- [ ] **v3.4.20** **T08: the mouse's wheel (the owner, 4 December 2026).** The kernel asks the PS/2 mouse for its wheel as it starts
(the IntelliMouse knock: the sample rate 200, 100, 80, then "who are you" - 3: a wheel; the rate back to 100); with
one, its packets are four bytes and the fourth, the wheel's turn, is added up until a program asks: mouse_wheel()
(0x32; more than 0 - down, towards the user; asked, it is zero again). The old code keeps its places (calls of the
same size into kernel/New.kasm: ps2_f6_wheel, mouse_pkt_byte, mouse_byte4; the plain kernel as before). slide.ptn:
slide_idle turns the wheel into three rows a notch - every list that slides (Explorer, Zipper, Codex, Search, Device,
PyNamp, Switches, Source, Reader, Reach, Projector, Files) scrolls by the wheel. Left: a USB mouse's wheel (the boot
protocol has none), the wheel goes to whichever program asks first (not only the one in front), pages and panels.
- [ ] **v3.4.19** **T114: the bar at the top or at the bottom (the owner, 4 December 2026: "start with the small things of the
interface").** The small tasks of the interface named in the list are done already (T17, T18, T104, T106, T164; T163
and T09 - T11 wait to be seen by the owner); T08's mouse wheel needs the kernel (the PS/2 mouse is read in packets of
three bytes - the wheel's fourth byte and a word for programs), so it stays for a step of its own. Done now, what T114
had left: desk_layout `bar top / bottom` - Deskset, "The bar's edge": top / bottom. At the top the desk lies under the
bar (the icons, widgets and parts moved down by its height, the icons' places kept as they were), the start menu, the
bubble's menu and the bags open under it, and the curtain's peek is not drawn (its edge is the bar's). Left: windows
made whole still take the whole screen less the bottom (the kernel's), with the bar at the top they cover it.
- [ ] **v3.4.18** **The META card: a line, and the system's live values under it (the owner, 4 December 2026).** "In the metadata window
add a dynamic value from the system - how big the object is on the disk - and a divider, so other dynamic values of
the system can be shown at the bottom of the bubble after it; the divider can be just a line." The card of an icon
(the mouse resting on it) shows META above a thin line; under it what the system says now: on disk (the size rounded
up to whole sectors of 512 bytes, and how many sectors) and the size with its DATA, read the way people read sizes
(B / KB / MB). New live values go under the same line.
- [ ] **v3.4.17** **Widgets moved by hand; the owner's own parts placed (T176, T114; 4 December 2026).** T176: a widget taken with the
left button and dragged goes with the mouse (its frame) and, let go, stands there - on the grid, the nearest cell
(desk_layout grid on), freely when the grid is off; the places are kept in the object widgets_pos (name x y a line);
a widget never moved stays down the right side. A press without a drag is still a click (tap / press), now with the
place inside the widget. T114: desk_layout takes `place NAME X Y W H` - a part of the owner's own, run as its own
program (its socket paint answers the desk's question with a deskpart drawing, as trayp and the widgets), drawn at
X, Y, W x H (a minus X / Y counts from the right edge / from the bar); a click goes to its box NAME.tap as
"tap x y"; while it does not answer, a quiet placeholder with its name. Still open: the bar on another edge.
- [ ] **v3.4.16** **The desk is a grid (the owner, 4 December 2026).** "Divide the desktop into a grid, a 2D matrix, and make the
programs move to positions in that matrix when they are moved - the grid's way, not freely; in the system's settings
one may choose the free way, where the objects are left." An icon let go goes to the nearest cell of the grid (the
cells of the icons' own order, CW x CH); a cell taken by another icon of that desktop - the next free one, down the
column, then the next columns. Deskset: "Icons on a grid (off: where let go)" - desk_layout `grid on / off`, on unless
it says off. Fixed with it: v3.4.14 - v3.4.15 named the list of the desk's parts PN, the name the places of the icons
already had - the parts' names went into the places and the places were lost on a save; now PRN.
- [ ] **v3.4.15** **T114 step 1, more parts: the widgets as programs of their own, and clicks to them.** Desk2 asks any number of parts
now (one box each, desk2.p0, p1 ...), each with its own count of missed answers and its minute of rest. The widgets
make their picture as a drawing (pyton/deskpart.ptn) and have both ways: draw (the desk draws them inside itself, as
before) and paint (run as their own programs - Deskset, the widgets' row: "its own program"; desk_layout `widgets
part`); a widget whose program does not answer is shown as an empty square with its name, never drawn inside the desk.
A click on a widget: the clock and the calendar open Chronos, the note opens `note` in Npad (sockets press and tap).
The build: an object that had to go behind the first stretch was put on the UEFI volume when the stretch ended exactly
at its start (tools/build_disk.py put(): `lba < CAB2_AT`) - the build stopped; now it goes into the second stretch.
Left of step 1: the bubbles of the running programs (they must follow the tasks at once - kept in the desk for now).
- [ ] **v3.4.14** **T114 step 1: a part of the desk as a program of its own.** By the safe choice - a faulty part must not take the
desk down - a part now can run as a task of its own: once a second Desk2 asks it through the relay (pyton/serve.ptn)
what to draw in its place, and the part answers with a drawing written as text (pyton/deskpart.ptn: fill, rounded,
text, smooth letters, large letters). The desk draws the answer clipped to the part's place - at most 400 marks, a
line it does not know is passed by - so a part can draw nothing outside its place. A part that leaves three questions
unanswered is asked no more for a minute, and the desk draws that part its old way meanwhile. The first part is the
tray (apps/Trayp.asmo: network, Bluetooth, sound, the battery), turned on in Deskset - "its own program" on the tray's
row (desk_layout: `tray part`). Parts get no bubble on the bar. test/deskpart/deskpart_test.py. Next: the widgets and
the bubbles the same way, and clicks handed to a part.
- [ ] **v3.4.13** **T176, more widgets.** Three more beside the clock, each an object of the kind widget drawn by the desk once a
second: the calendar (calendw - the day of the week on a red band, the day large, the month and the year), the
battery (batteryw - drawn as iOS draws it, green while it charges, red under a fifth, the number large) and a note
(notew - the text object `note` on a yellow square; written with Npad). All four are chosen in Deskset, under the
desk's parts, and kept in widgets_on as before; the desk takes a change at once. The new widgets lie in the drawer
archive (apps/places.txt) - the top of the cabinet is full, and a widget is found by its name.
- [ ] **v3.4.12** **T114, the desk put together from its parts - the first step.** The desk's parts are written in one text object,
desk_layout: a part a line, its name and then on / off - the start button, the shell's button, the running programs'
bubbles (left / middle), the tray, the bags, the desktops' switcher, the icons, the curtain's peek, the widgets. Desk2
reads it when it starts and whenever the cabinet changes, and leaves out what is off; the bar's buttons stand on the
left or all in the middle. A new program, Deskset (also in the desk's menu: "The desk's parts ..."), writes it: a tick
for each part, and three ready looks - Desk2, the middle, one bar. A look is one object, so it can be sent to another
machine. Next: the parts as objects of their own behind the relay, the bar at another edge.
- [ ] **v3.4.11** **T150 in every list: slid by the hand, with the bounce.** pyton/slide.ptn has the whole of it in two calls now -
slide_mouse (on every mouse event: a pull, a click let go, or the list to draw again) and slide_idle (the glide and
the bounce when nothing happens) - and slide_over, the dots the rows are drawn shifted by. Every program with a list
or a page that scrolls has them: Explorer, Zipper, Codex, Search, Device, PyNamp (the songs), Switches, Source (the
list and the text), Reader (the documents and the page), Reach (the page) and Projector (the diary), as Files had. A
click on a list is taken when the button is let go, so that a pull is not a click. PyNamp is compiled by the new
py2asm now (apps/py2asm.txt), in the place of its v2.9.59 object. Not in it: the editors (Npad, Notepad), where a pull
is to choose text.
- [ ] **v3.4.10** **T150, the bounce at the end of a pull.** A list pulled past its last row (or before its first) gives a little - a
third of the pull, at most three rows - and comes back by itself when let go; a list that glides into an end bounces
off it, as far as it was fast (at most two rows), and settles. pyton/slide.ptn: slide_spring(SL), the dots past the
end now; Files draws its list shifted by it, the rows kept inside their place. test/slide/slide_test.py covers it.
That closes T150 (the window opening and closing from its middle were done in v3.3.10 and v3.3.27). T169 (Switches)
is already in, since v3.3.45 - it waits for its QC.
- [ ] **v3.4.09** **T125, NinuxOS Mobile M0.9.55: play mode off the cable.** The owner found it: on the cable play mode works, off the
cable it freezes. USB keeps the PLAY's processor out of its deep idle sleep (power collapse), where the screen's update
can stick. NinuxOS Mobile now keeps it awake itself (a wake lock, the power collapse modes off, cpu_dma_latency 0 held
open). And play mode turned over by the wrong switch (the headphones', the cable's): only the slide's switch counts
now, and a D-pad press with the slide "closed" turns the start's state round. docs/MOBILE_CHANGELOG.md.
- [ ] **v3.4.08** **T125, the phone froze entering play mode (the owner, 4 Dec 2026).** With the card constructor (ninux_card.img) the
screen froze when the slider opened into play mode, and closing it did not bring back the normal icons properly. The
phone was rewritten with M0.9.52 (ninux_m0952.img, the last image seen working). The freeze on entering play mode is
the first thing to fix in the mobile line.
- [ ] **v3.4.07** **T125, the phone in play mode (the owner, 4 Dec 2026).** NinuxOS Mobile on the Xperia PLAY "behaves very badly" in
play mode: lines and artifacts on the screen; sometimes the screen is not refreshed at all; once play mode was swapped -
with the slider closed it showed play mode, and opened it showed the normal icons (the slider's state read the wrong way
round, or kept stale). Written down for the mobile line; the phone was reinstalled with the last image that worked (the
card constructor, ninux_card.img).
- [ ] **v3.4.06** **T176, the first widget: an analog clock that lives on the desk.** A widget is an object of the kind widget with one
socket, draw(x, y) - no task, no window, no buttons, no close. Desk2 draws the widgets that are on down its right side
under the curtain's peek, under the windows on its own layer, and draws them anew once a second. The first: the clock
(apps/Clockw.asmo, the object clockw) - a rounded square, a dial with the twelve marks, the hour, the minute and the
red second hand, drawn from a table of sines in whole numbers. It is turned on and off in the desk's menu (the right
button on the desk: "Widget: the clock" / "no clock"), kept in the object widgets_on. Next of T176: more widgets (the
weather, the battery, a note), a widget put where the user drops it, and the choice moved into Looks with the rest.
- [ ] **v3.4.05** **T163, what was left: no shadows after a window is put away, nor after a program run inside Deskoff.** A window that
closes has had the whole screen composed again since v3.3.33. A window put away - its bar's middle button, the desk key,
the taskbar's bubble (v3.3.98) - had only its own place and its shadow's band drawn again; now, as when one closes, the
whole screen is composed again from the windows (park_whole, kernel/New.kasm; the two calls of the old core changed for
calls of the same five bytes). And one way that did leave a ghost was found: `run NAME` in Deskoff's window runs the
program inside Deskoff's own window - the program's window() made the window its own (its frame, its size, its
shadow), and when it ended Deskoff painted only its console's inside, so the rest of the program stayed on the
screen. Deskoff now makes the window its console's again when the program ends.
- [ ] **v3.4.04** **T12, T13, T14: an interface drawn from XML, JSON or CSV.** The formats were read and written since v3.1.03; what was
left was a window drawn from such a description. pyton/uiform.ptn reads a form in any of the three - labels, boxes,
fields, checks and buttons, where they stand and what they say, a size of its own kind where one is left out - draws
it, finds what the mouse is on, lets a field be typed into and a check be ticked, and gives back what the form holds.
The same form written in the three is read into the very same things (test/uiform/uiform_test.py). Forms (a new
program, apps/Forms.asmo) shows it: F1 the example in XML, F2 in JSON, F3 in CSV, F4 a text object of the user's own
that holds a description; a button pressed says what the form holds. Next: Interfacer and Studio writing and reading
their pages this way (T44, T123), and a program's own window laid out from a description it carries.
- [ ] **v3.4.03** **T09, T10, T11: the desk slides.** Shift held, an empty place of the desk pressed and pulled: the desk goes with the
hand, in any direction - its icons, and the icons of the desktops beside it come in from the side (a new programs
function 0x31, `keys_held` in PyTon, tells which of Shift, Ctrl, Alt are held now: key_mods tells only what went with
the last key). T10, the choice, in the desk's own menu (the right button on the desk): "Slide: by pages" - let go a
fifth of the screen to a side, the next desktop; less, back - or "Slide: freely" - the desk stays where it was let go,
the desktops lie side by side as one plane, an icon put down goes to the desktop it was let go on. T11, "Parallax: on"
(freely only): the wallpaper goes a quarter as far as the hand, round and round - the desk has no end. Kept in the
object desk_slide; a free slide starts again at its place at every start. Desk2 is 115 KB now (its old note said ~104:
it has been past that since v3.3.45 and runs).
- [ ] **v3.4.02** **T08, the first step: a list slides by the hand.** The owner: the system cannot slide anything yet. pyton/slide.ptn,
a library for every program: a list held with the left button and pulled up or down goes with the hand, a row per
row's height of the pull; let go while it moves, it glides on, slows down by itself and stops (or stops at an end);
a press that moves less than 6 dots is still a click, taken when the button goes up. Whole numbers only. Files is the
first that slides. Tried under Python (test/slide/slide_test.py). Next of T08: the same in Search, Explorer, Npad, Base
and the lists of the old programs; pages and panels; the mouse's wheel (the kernel does not read it yet - the PS/2
mouse must be switched to its four-byte reports, a USB mouse gives it in its report).
- [ ] **v3.4.01** **T05 goes on: six programs v2.9.59 came with now follow their size.** Every program the new py2asm compiles already
followed its window (except Bags, a folder panel of a fixed grid, on purpose). Left were the programs v2.9.59 came with,
compiled by the transpiler that was lost, whose old objects cannot ask their size. All fifteen of them compile and
assemble with the new py2asm today (tried one by one). Six whose content is a list or a text are now compiled by it -
in the place of their old objects - and lay themselves out again when they are pulled by the corner or made whole:
Console (as many rows as fit), Search (the list grows, the part below it stays), Mail (the message and the letter
being written grow, the lines are as wide as the window), Ask (the talk and its lines), Device (the list) and Projector
(the diary, taller and wider). Each keeps its first size as the least. Left of T05, said plainly: Calc, Copycat, Phone,
Keys, Widgets, PyNamp, Paint, Nest and Chronos are panels of a fixed size (a calculator, a keyboard, a player, a canvas
of one size) - they stay the old objects; Notepad is followed by Npad, which already does.
- [ ] **v3.4.00** **T03, the first step: more programs started from the split screen.** The owner split the screen in 4 or 9, saw one
desk, and had no way to start more. Now a click on an EMPTY part of the split screen makes it whole and tells the desk
(the programs function 0x30, `split_empty` in PyTon); Desk2 opens the drawer of the system's programs and says "A program
for the empty part: open one"; the one opened starts and the screen is split again in as many parts, with it in an empty
part. Again and again, until the parts are full. Left of T03: a desk of its own in every part (icons, its own menu) and
the keys and the mouse reaching a part while the screen stays split - today a click on a part makes it whole.
- [ ] **v3.3.99** **T178 goes on: the bubble's own menu, Close.** The owner: on the bubble, a new function of the system called up by the
right button, in place - Close for now, more later. The right button on a program's bubble in the taskbar opens a menu
over it with one line, Close; it ends that program (the programs function 0x2f, `task_close` in PyTon;
kernel/New.kasm task_close_service) - by its place, not by its name as `kill` does, so that of two windows of one program
only the one clicked is closed. The log says "[mux] a program was closed from the taskbar". More lines (put away, the
whole screen, to another desk) can be added to the same menu.
- [ ] **v3.3.98** **T178 (new): the taskbar's bubble opens and closes, always.** The owner: a click on a program's bubble should minimise
it when it is open and show it when it is put away - one of the two it did not do. Desk2 called task_focus only, which
shows and never puts away. Now the bubble asks the kernel to flip it (the programs function 0x2e, `task_flip` in PyTon;
kernel/New.kasm task_flip_service): the window in front - the highest in the order that is not put away, read from the
order and not from who has the keys, since the click on the taskbar may have handed the keys to the desk - is put away
as its bar's middle button does; one put away, or lying behind another, comes to the front with the keys. The new task
stands in the list of the interface, after T14.
- [ ] **v3.3.97** **The mouse and the keyboard as in v3.3.79 again: v3.3.81's poll route taken out (T71a).** The owner: the mouse and
the keyboard begin to have problems again. v3.3.81 sent door 8 (poll) of a program behind the shield through the desk's
own poll (p_554d2) - the same way v3.3.80 had tried and taken back after QEMU showed the desk deaf and Deskoff given one
letter - and it was built, not run. The two lines that route it are out; door_poll stays in kernel/New.kasm, not
called. So T71a's hole is open again (a program behind may read keys meant for the window in front) until the desk's
queues are read the way those programs poll - to be tried in QEMU before it goes back in. If the trouble stays with
v3.3.97, the next suspects are v3.3.87 (joined windows repainted while dragged) and v3.3.86 (a printer looked for on
every USB device the kernel does not drive).
- [ ] **v3.3.96** **T129 talked through: it is T154, the store.** The owner's "drawers for the system only, everything of the user in a
database" is what the store (docs/STORE.md) made since: the cabinet holds the system and is written only by the build and
maintenance mode; the user's things lie in the store behind the source, Base's tables first, in drawers as deep as one
likes, hidden by the data key and sealed. The four open questions of T129 are answered there - a program in the store is
found by its path and started from it with a user's rights (v3.3.21 - 22), judged by its SHA-256 as the Sentinel judges
the system's, every piece and the list sealed in the kernel, shown on the desk in Explorer's row "The store". What is
left: the store's step 6 (the roll-back closed by a counter outside it; the store on the machine's own disk) and Base's
old place retired when the owner says so. T129 stays open until the owner agrees. Nothing in the system changed.
- [ ] **v3.3.95** **T128: Vatman's own instructions for the engine - the first five.** The shell's `vatman engine` (kernel/suits/Words.kasm)
makes instructions the chip has not got out of those it has and runs each over a whole row of 1 MB of fractions: root,
1 / root, the dot of points (x, y, z), mix (a + (b - a) t - also a step along a ray) and smooth least (the join of two
shapes, k = 4). Each is timed one at a time and - where the processor has the 256-bit instructions - eight at once
(1 / root there by the quick road: the processor's estimate and one Newton step; the dot by its own dot of three, two
points at once), and the last value of every row is checked against the right answer (" - right"). The AVX lines are
written as their bytes (NASM, as tools/vex_bytes.py does). Next of T128: cross and FMA where the processor has it,
then Photon's light on a point (key 7) through these rows instead of one number at a time.
- [ ] **v3.3.94** **T127: the memory zipper - the lab trial on real contents (its "next").** test/zipper/zipper_lab.py codes what NinuxOS
really holds a line of the cache (64 bytes) at a time, in the two forms named before - BDI (a base and small
differences; one vector addition to undo) and FPC (patterns of a word; walked mark by mark) - and undoes every BDI line
again (all came back byte for byte). Measured (test/zipper/RESULTS.md): the desk's screen 1.86 times smaller with BDI
(flat panels - 16 dots of one colour in 8 bytes), a whole disk of the system 2.27 times (55 lines in 100 are all
noughts), compiled programs 1.12, Photon's lit frames 1.13, Doom's data 1.03 - 1.12, texts and sources 1.00 - 1.05.
So: a zipper pays for the screen and its buffers, for memory taken and not yet written, for tables of numbers - not for
code or text; and if one is made, it is BDI (undone in about a cycle a line). Next of T127: the same on a dump of a
running system's memory (QEMU's dump-guest-memory), BDI undone by wide instructions and timed against a plain copy -
then the screen's buffers first. Nothing in the system changed.
- [ ] **v3.3.93** **T120: the relay's channels get rights and a known sender (a step of "many channels").** The relay (v3.1.76 -
v3.1.77) was a box behind every name, taken only by its owner - but anyone could put into any box, and a box filled
by one program pushed out the texts others waited for, with no word of who sent what. Now (kernel/New.kasm,
chan_service): every text keeps the name of the program that put it ("system" for the kernel); the programs function
0x2C takes as 0x1C and gives that name too - PyTon's relay_take uses it, relay_from() says it (Printer: "handed in by
Npad"); 0x2D - relay_allow("Npad Printer") - lets only the programs named put into the boxes of the one that asks
(its name, and its name with a dot after; "" opens them again; 16 boxes with rules at once); another's text is
refused and written down (the first 16 of a start, T87). Left of T120: the one who waits woken when a text comes
(now it polls), channels for the graphics chip and Vatman (work left where it can be done), an end outside the
machine for every channel (the wire, v3.1.94, is one line). Built in a copy, not tried in QEMU.
- [ ] **v3.3.92** **T115: Radio - FM heard out of raw samples of the air (the first step, before the stick).** What a radio does with
the numbers of the air is now in the system and can be tried on a recording: pyton/fmradio.ptn takes what an RTL-SDR
stick gives (`rtl_sdr` writes it: bytes I, Q), cuts one station's band out (averaged down to 240 000 a second),
undoes the FM (the angle the wave turned between two samples, by a quick arctangent of whole numbers), puts the high
notes back down (de-emphasis, 50 us) and makes 48 000 sound samples a second. apps/Radio.asmo (the object `radio`):
a recording's name and rate, Enter - heard, kept as radio_sound (a new call, save_sound: the sound device's own form)
- Space plays it a piece at a time. Tried under Python: a station made of a 1 kHz tone with noise came back at
1000 Hz, strong, every sample in place (test/radio/fm_test.py). Left of T115: the stick itself (RTL2832U, not bought):
its USB driver (bulk IN on xHCI, its few commands, the tuner chip) so that Radio listens live; stereo and RDS; the
television (DVB-T) after a decoder of H.264 (T31). Built in a copy, not tried in QEMU.
- [ ] **v3.3.91** **T105: Vatman on the disk - the first step; T104 and T106 closed.** `vatman disk [MB]` (kernel/suits/Words.kasm,
vat_disk): a row that lies on the disk, far larger than memory if need be, brought in pieces of 64 KB (128
sectors) through the disk the system starts from, each piece worked as it comes - here brought down to one value,
the sum and the XOR of its words (Vatman's "a row brought down to one value": what sums, searches and filters over
data that never fits in memory are made of) - and the time said beside the same work on a piece in memory: how
many times the disk is the limit. Only reads: nothing on the disk is written, so it can be tried on any machine;
64 MB if not said, stops where the disk ends. Left of T105: rows written back (a place of the disk kept for them),
the circuit's own kinds over a disk row, and NVMe (the Y520's SSD may be one: its driver first). T104 (v3.3.87: a
pair of pairs, each divider its own) and T106 (v3.3.88; Bags is a bare panel with a grid of its own by nature,
MarsCraft not to be touched) are marked whole. Built in a copy, not tried in QEMU.
- [ ] **v3.3.90** **T103: Printer speaks PostScript, prints pictures, and takes a text from any program.** (1) PS, a third language
beside Text and PCL: the sheets as PostScript - A4, Courier 10 points, the same margin, lines and numbers. (2) A
picture (an object of type image) in "Print it": its dots in grey, as large as A4 takes them with half an inch round
(at most three points a dot), the printer's own screen makes the grey. Only to a PS printer: what reaches a printer
ends at a zero byte (net_ask and usb_print take texts), and a picture in PCL is bytes with zeros - in PostScript it is
hex letters. (3) The box "Printer" on the relay: any running program hands a text with relay_put("Printer", text)
and Printer prints it on the printer chosen. Left of T103: IPP (printers that take only that), and pictures for
printers that speak neither PCL nor PostScript (GDI printers need the maker's own language). Built in a copy, not
tried in QEMU.
- [ ] **v3.3.89** **T108: Base reads a file of SQLite (the owner: "yes, SQLite read").** pyton/sqliteread.ptn reads the file the world
carries its databases in (phones, browsers, programs): the header, sqlite_master, each table's B-tree with its
overflow pages, the records (NULL, whole numbers, reals, texts in UTF-8, blobs as \x...), INTEGER PRIMARY KEY put
back as the rowid. In Base, `import sqlite OBJECT` (the first screen or Q) takes every table in - a free table of
Base, the rowid its id (so what points between tables still points right), names Base keeps for itself or has
already with _ after them, each table whole or not at all. The file is only read, never written; WITHOUT ROWID
tables, UTF-16 files, indexes and views are left (said). Tried under Python against files made by Python's
sqlite3 (test/sqlite/sqlite_read_test.py: 3000 rows in a tree of several levels, rows over many pages, reals,
blobs, a column added later - all equal) and carried into Base's own SQL; built in a copy, not tried in QEMU. T108
is whole now: T119 (the engine behind the relay) was made in v3.1.76 - v3.1.77.
- [ ] **v3.3.88** **T106: Doom, Gpu3d and Unlock follow their size.** Left: the programs whose picture has a size of its own. Doom
(320 x 200) and Gpu3d (320 x 240) showed theirs twice as big, always; now, pulled by the corner or made whole by a
double click on the title, the picture is shown the biggest whole number of times that fits, in the middle of the
window (on a 1920 x 1080 screen Doom is 5 times: 1600 x 1000). Unlock lays itself out in the size it is given. Left
as it is: Bags (a grid of places, and without a frame when its look says so) and MarsCraft (not to be touched).
Built in a copy, not tried in QEMU.
- [ ] **v3.3.87** **T104: three (or more) programs in one window.** Left in v3.3.43: "a pair of pairs". A window may now stand in more
than one pair: let go with Shift over a window that is in a pair already, the one dropped joins it on a side still
free - beside it or below it (the side chosen; taken: the other; both taken: nothing). The pairs make a tree, so
following ends: a window taken by its bar moves every window joined to it and to those (join_chain in
kernel/New.kasm), each drawn again where it was; a divider let go or Alt + J (below) moves the rest too; each pair's
divider is held on its own (before, a window that was the first of two pairs found only one). The channel (0x2B) is
the first pair a window stands in. Up to four pairs. Built in a copy, not tried in QEMU.
- [ ] **v3.3.86** **T103: a printer on USB.** Printer spoke only to a printer on the network (port 9100). Now the kernel takes a USB
printer too: when xHCI finds a device it has no driver for, its configuration is read, and an interface of class 7
(printer) with a bulk OUT endpoint gets a ring of its own and is kept (kernel/New.kasm usb_printer_try; the newest
one, as `mnt` finds them again). A program hands it a text through the network door (0x150, edi = 3; `usb_print`
in PyTon) - behind the shield only a text of its own pages - and it goes down the cable 4 KB at a time, each piece
waited for (30 s at most). In Printer a printer's address may be the word `usb`; the same sheets (Text or PCL) go to
it. Only xHCI ports; an EHCI-only machine does not see the printer. Built in a copy, not tried in QEMU.
- [ ] **v3.3.85** **T103: Printer lays a text out in sheets.** What went to the printer was the text as it was - long lines ran off the
sheet or were cut by the printer, and nothing said where a sheet ended. Now: a margin, a long line broken at its last
space that fits (76 letters, hard where it has no space), 58 lines a sheet, and under them the sheet's number
("- 2 / 5 -") and a form feed - every sheet comes out numbered. PCL as before, around all of it. Checked under Python
(200 lines: 3 sheets of 60 lines, none wider than 80); built in a copy, not tried in QEMU.
- [ ] **v3.3.84** **T73: another's META and another's object written over - only with keys that fit.** The search (doors 12, 13)
gave a program with `keys` / `drawers` only the objects those fit, but an object's address had by another way still
opened its META (door 14), its lines (door 25) and could be saved over (door 28). Now those three ask key_filter too:
the program's own object, or one of its kinds in its drawers - else refused, and the log says who (the first 16).
Calling another's socket (doors 15, 16) stays open: that is the relay's way, the part asked. A program with no `keys`
is as before, and no program has them yet. With `ownpages on` (T70) the objects' memory is not in a program's pages,
so these doors are its only way. Built in a copy, not tried in QEMU.
- [ ] **v3.3.83** **T87: the Sentinel's, the memory's and the network's refusals say who.** The Sentinel's two refusals (a changed
system object, code it has not verified) and the conductor's (a program giving back memory that is another's) now
end with who asked - the object of the cabinet or @NAME of the store - as the guard's do (guard_say_who_this; the
same five bytes in the old code). And the network said nothing when a machine asked to connect where nothing is
open, or to the inbox while it is closed: now the log has the port and the machine's address - the first 16 of a
start, so a scan cannot fill it. Built in a copy, not tried in QEMU.
- [ ] **v3.3.82** **T90: chance from the moments of keys and of the network.** random_bytes took the clock and the processor's
own chance (RDRAND); now also one word stirred by the processor's cycle at every key (display_key - the built-in and
the USB keyboards both pass it) and at every frame the network brings (net_frame): chance_stir in kernel/New.kasm,
mixed in by random_mix. Built in a copy, not tried in QEMU. And the owner's note from the phone: NinuxOS Mobile
stopped while Tetris was played with the slider open - in T125.
- [ ] **v3.3.81** **T71a: a program behind the shield takes its keys from its own queue; the Xperia PLAY starts NinuxOS Mobile by
itself.** Door 8 (poll) of a program behind the shield led to the keyboard itself, so whoever asked first took the
key - typing meant for another window could be read. Now it is the desk's own poll (p_554d2): the program's queue,
which the desk fills only for the window in front, and an empty queue gives the turn to the desk, which reads the
keyboard (v3.3.80 tried it without that turn: the first letter and no more). The desk itself reads the keyboard as
before. Built in a copy, not tried in QEMU. And the phone (T125): the boot image is a constructor
(pyton/examples/carry/cardboot.py) that looks for NinuxOS Mobile on the SD card, in the phone's memory, in the image
itself, and else waits for `python tools/mobile2.py stream` from the PC; `NX_CARRY_PHONE=1 python tools/mobile2.py
card` puts it inside - the owner saw it start on its own. The phone's screen took only one picture per start that
day (the kernel's update waits for a "sent" signal that does not come); notes in the constructor.
- [ ] **v3.3.80** **T71a's keys fix tried in QEMU and taken back; T177 written.** Leading "poll" behind the shield to a program's own
queue: first the desk heard nothing (it must read the keyboard itself), then the console took its first letter and
no more - so it is taken back, the keys as in v3.3.79. What it showed is in T71a: programs behind the shield take
their keys from the keyboard itself, and the desk's queues are not yet in the form they read. And the owner's P2P
sharing - the store as its face, the nearest machines seeding, the build's signature instead of a blockchain - is in
the second list as T177.
- [ ] **v3.3.79** **QC of the security pass, and one fix it found.** Run in QEMU: with the floors and own pages on, programs run, the
cellar watched the processor's guards and stopped nothing, the network gets its address and the gateway answers,
typed letters reach the window in front. The run's script showed T74 had shut `sys update GO` from the desk's
console out of the first sectors - maintenance mode (the administrator's password, which update and install need
anyway) opens them now. And the owner's widgets - rounded, no buttons, chosen in the settings, an analog clock first
- are in the second list as T176.
- [ ] **v3.3.78** **T71a, the owner's bouncer, walked.** One call through the kernel's door at a time is so already (kernel_lock), and
on one core only the program whose turn it is can call at all - the clock's turns are the bouncer; a measure of
calls a tick adds nothing until there are more cores. The keys: the desk puts them only into the queue of the window
in front, but the door table of a program behind the shield leads "poll" straight to the keyboard - a trial in
docs/QC.md says whether a program behind can take another's typing; the fix is written in T71a. No code changed.
- [ ] **v3.3.77** **T88: the data closes itself after a time away.** The data is enciphered by the key and a PIN since v3.2.68; now,
open and no key typed for 15 minutes, the data key is forgotten as by `key close` - a machine left alone says no
more of the data than a locked one; `key open` opens it again. T81, T83 and T89 are written as they stand: what each
needs (the device fence, the processor's counters, a TPM driver) and why it waits for a trial on the machine. Built in
a copy, not tried in QEMU (docs/QC.md).
- [ ] **v3.3.76** **T77, T78: the network measures what came, and believes no ARP liar.** An IP packet said how long it was and the
network believed it - a short packet was read on past its end; now its length is held against what truly came, a
frame against the buffer, DHCP's options against the message. And the one in the middle: a machine already known
keeps its hardware address - another that claims that address is not believed and the log says so; only machines
of our own network are noted, and the gateway's place is never given to another. Built in a copy, not tried in QEMU
(docs/QC.md).
- [ ] **v3.3.75** **T86: one that rewrites many objects fast is held.** A program that saves more than 30 objects in 10 seconds -
as one that locks them for ransom would - is refused the rest of those 10 seconds; the screen and the log say which.
T85 is written as it stands (memory by a share, the processor counted, 8 programs). And the owner's TrashStation -
a console of old iron, its trashmeter and trashjam - is in the second list as T175, with where emulators' sources
stand. Built in a copy, not tried in QEMU (docs/QC.md).
- [ ] **v3.3.74** **T84: what a program leaves behind is cleared at once.** Memory was cleared when it was next taken; between being
given back and being taken again, what a program left lay there to be read. Now it is cleared the moment it is given
back. With the keys forgotten at switching off (v3.3.24), T84 is done for memory; the GPU's picture memory waits for
a GPU driver of ours. Built in a copy, not tried in QEMU (docs/QC.md).
- [ ] **v3.3.73** **T82, a first step: the processor forgets its guesses at each turn.** A processor guesses where a jump will go
from what it saw before - so one program can teach it a wrong guess that the kernel or the next program then
follows (Spectre's kin). Now, where the processor offers it, it is told to forget everything it learned (IBPB) when
a program's turn begins and when it ends. A few thousand cycles a turn: nothing one feels. Built in a copy, not tried
in QEMU (docs/QC.md).
- [ ] **v3.3.72** **T75: the cellar watches the processor's own guards.** Once a second, while the floors stand, the cellar now also
looks at WP (the kernel may not write over what is marked read only), NX (data is never run) and SYSCALL (a second
door into the kernel, which NinuxOS never opens). A guard that goes off, or that door opening, stops the machine -
the first things a kit that hides in a kernel does. And the owner's bouncer - only whoever's turn it is talks to the
kernel - is written in as T71a. Built in a copy, not tried in QEMU (docs/QC.md).
- [ ] **v3.3.71** **T74, a first step: the first sectors are written only from the shell itself.** The loader and the kernel lie
below the cabinet's table; a write there is now refused unless the person typed the line in the shell (no program
running, no desk) or the kernel being written is the build's signed one (`strain`). A program asking the shell
(desk_asks, the autorun) or any slip of the cabinet can no longer settle a kit under the system; the refusal is said
and logged. Built in a copy, not tried in QEMU (docs/QC.md).
- [ ] **v3.3.70** **T79 and T80: no looking over the shoulder, no stick that types.** A program may keep what the screen shows (and so
read it) only if the Sentinel knows it - one from the store is refused and the log says so. A USB keyboard that
appears while the desk runs is said on the screen and its keys are not taken for 3 seconds: a stick that pretends to
be a keyboard and types a command at once types into nothing, and the person sees it come. Built in a copy, not
tried in QEMU (docs/QC.md).
- [ ] **v3.3.69** **T72: a fence under every task's kernel stack (with `ownpages on`).** A task's kernel stack is 256 KB of the kernel's
pool; its lowest page is now made not there, so a stack that runs over its end stops the machine at once instead of
writing quietly into the next block - another task's stack or a table of pages. The fence is lifted when the stack is
given back. On only with `ownpages on` until the owner has run it. Built in a copy, not tried in QEMU (docs/QC.md).
- [ ] **v3.3.68** **T73: the keys shown.** Switches has a second page (K): every program of the cabinet with the kinds of data it has a
key to and the drawers it may look in - "every kind" for one that has no keys yet. Compiled, not tried in QEMU.
- [ ] **v3.3.67** **T73, the second lock: drawers.** A program's META may name the drawers it may look in - `"drawers": "pictures"`; the
system's search gives it only objects that lie there (and its own), together with the kinds of its `keys`. No line -
anywhere, as before. Built in a copy, not tried in QEMU (docs/QC.md).
- [ ] **v3.3.66** **T73, the first lock of the keymaker: a program finds only the kinds of objects it has a key to.** A program's META
may say which kinds of data its work is - `"keys": "picture, text"`; the system's search by number and by name then
gives it only its own object and objects of those kinds, the rest as if they were not there, and the log says what
was asked. A program with no keys is as before; none has them yet - the owner tries it first (docs/QC.md). Built in
a copy, not tried in QEMU.
- [ ] **v3.3.65** **T71: objects checked whole at the door - every address the doors take is now asked over all of it.** An object
handed to the system (to read its META, to run it, its lines) is asked whole: its head, then the length its head
says. With the texts, the pictures and mem_free before it, no door of the 43 lets the kernel read or write past a
program's own memory on its word. Built in a copy, not tried in QEMU (docs/QC.md).
- [ ] **v3.3.64** **T71: pictures checked whole at the door; T73 gets the owner's keymaker.** A picture handed to the system to draw is
asked whole - its head, then all its dots - so it cannot run over into the kernel's memory and show it. T73 now holds
the owner's design: a program has keys only to the kinds of data its work is and the drawers it is given; the rest is
as if it were not there, another's data only through a door. T171 notes: the other assemblies when there is hardware
to try them on; PyTon's win64 target makes Windows programs of PyTon, it runs none on NinuxOS. Built in a copy, not
tried in QEMU.
- [ ] **v3.3.63** **T71: a program gives back only its own memory.** The door of mem_free let a program give back any block it could
touch - one of the kernel's open heap too, which the kernel would then hand out again while still using it. Now a
program with memory of its own may give back only what lies in its own 8 MB. Built in a copy, not tried in QEMU.
- [ ] **v3.3.62** **T71: the doors walk a program's texts to their end; the second list begun in TODO.** Six of the system's doors read
a text on to its 0 - print, text, the search by name, two words compared, the log, big letters; the door asked only
whether its first byte was the program's, so a text could run on into the kernel's memory and be shown. Now each is
walked a page at a time to its end before the call. And TODO has a second list for after the first: every kind of
assembly (T171), CyTon, SharpTon, JasTon, JayTon (T172), tricks of speed (T173), the foundation start (T174, to talk
through). Built in a copy, not tried in QEMU (docs/QC.md).
- [ ] **v3.3.61** **T71: the walk through the system's functions made.** The programs' functions 0x10 - 0x2B all ask whether an address
is the program's own. The 43 doors are guarded at the door, but by the first byte only - a function that reads a
string or writes a length could run past the program's last page. The next step is written in T71: the door told
each function's length, and the whole of it asked. TODO only, no code.
- [ ] **v3.3.60** **T87: a program that hands the system memory not its own is written down.** The refusal of memory_ok behind the
shield is said in the log with who asked - the first 16 of a start, so a program that keeps trying cannot fill the
log. Built in a copy, not tried in QEMU (docs/QC.md).
- [ ] **v3.3.59** **T71: the kernel no longer writes into its own tables for a program.** memory_ok, which says whether what a program
hands the system is its own, asked behind the shield only about the first and the last byte. A block that began and
ended in the program's pages but ran over the kernel's closed pool between - its tables of pages, its stacks - was
let through, and the kernel would write there on the program's word. Now every page of the block is asked. Built in
a copy, not tried in QEMU (docs/QC.md).
- [ ] **v3.3.58** **T90: the secure channel's MAC compared in even time, and the processor's own chance in every key.** The network
compared a message's MAC byte by byte and stopped at the first wrong one - how long it took told how much of it was
right; now every byte is looked at whatever differs. random_bytes mixed only the clock; now it mixes the processor's
own chance too (RDRAND, where it has it). Built in a copy, not tried in QEMU.
- [ ] **v3.3.57** **Engine: the frame made between two (T126, the DLSS road).** When only the camera moves, Temporal 2x no longer draws
the whole view: the last full picture is carried dot by dot to where the new eye sees it - by each dot's depth, kept
in a picture beside it - a quarter of the columns is drawn exactly, and the holes the move opens are filled from
their row. Still, the turns go on until all is exact, then nothing is drawn. Two new functions of PyTon's runtime do
the carrying: picture_reproject and picture_holes. Built in a copy, not tried in QEMU (docs/QC.md).
- [ ] **v3.3.56** **Engine: the frame between two looked at before it is made (T126).** The studio's camera goes round a point, so when
it turns the near and the far things move opposite ways on the screen - the last picture cannot be moved as a whole.
The road is written in T126: a depth picture beside the colour one, a reprojection of every dot in the runtime, the
holes drawn in turns, then the meter that calls a True Frame. TODO only, no code.
- [ ] **v3.3.55** **Engine: Temporal 2x, the next step on the road to our DLSS (T126).** Settings - Upscale - temporal 2x: while
anything moves, a quarter of the dots is drawn and shown twice as big; when the view stands still, the full picture
is drawn in two turns of every other column and then only shown - a scene that does not change costs nothing. The
Profiler counts the frames shown with nothing drawn. Compiled, not tried in QEMU (docs/QC.md).
- [ ] **v3.3.54** **SMAP's last steps planned closer (T70).** One thing more stands before the bit: the desk and the kernel's own round
run on the kernel's tables, where the heap is still open to ring 3 - with SMAP on they would stop. So first the desk
gets tables of its own and the kernel's close; then one guard pair at the doors instead of one per function, a CLAC
at the head of every other interrupt, and the instructions written in at the start only on a processor that has
SMAP. Waits for the owner's run of `ownpages on`. TODO only, no code.
- [ ] **v3.3.53** **SMAP's road, step 2: a program sees only its own pages - behind a switch (T70).** `ownpages on` in the shell (or the
new last row of Switches): every program started after it gets page tables where the open heap, the cabinet's
objects and every other program's memory are closed to it - only its own 8 MB and the shield's doors stay open. Off
at every start until the owner has run with it; a program that reaches outside its own stops alone, and the log says
where. Built in a copy, not tried in QEMU (docs/QC.md).
- [ ] **v3.3.52** **SMAP step 1 nearly done: the Sentinel's read and the devices' DMA rings closed to ring 3 (T70).** The Sentinel
reads the kernel into the closed pool now - no program can change the bytes between the read and the check. The rings
the USB 1/2 controllers, the GPU and the sound card read by DMA left the open heap too: a program that wrote one could
have sent the device to write anywhere in memory. The EFI sector and the USB stick's sectors went with them. Built in
a copy, not tried in QEMU (docs/QC.md).
- [ ] **v3.3.51** **SMAP step 1 goes on: install's copy and the FAT reader closed to ring 3 (T70).** The buffer install and the copy
(Puffer) carry the system through - the machine's own keys among it - and the FAT reader's sector, table and cluster
memory now come from the kernel's closed pool. All 105 places that take the open heap were looked at: which are the
kernel's already, which must stay open and why, and which wait for a deeper look - in T70. Built in a copy, not
tried in QEMU (docs/QC.md).
- [ ] **v3.3.50** **SMAP's road, step 1 begun: the relay's boxes and the shell's words closed to ring 3 (T70).** Till now every program
could read the texts other programs sent each other through the relay, and what the shell said - they lay in the
kernel's open heap. Both now come from the kernel's closed pool. The rest of the open heap is listed in T70 to be
looked at one place at a time. Built in a copy, not tried in QEMU (docs/QC.md).
- [ ] **v3.3.49** **SMAP looked at before it is made (T70): not yet a pass, a road of five steps.** SMAP stops the kernel on any page
marked for ring 3 - and every page over 2 MB is, the kernel's own open heap among them; with the bit on, nearly all
of the kernel would stop the machine. The road is written in T70: the kernel's heap closed, each program's tables
opening only its own pages, the guards on the reaches (nothing on a processor without SMAP), AC cleared on the way
down, and the bit behind a switch in Switches. TODO only, no code.
- [ ] **v3.3.48** **Langs is Langley now (the owner's wish), the texts list gathered anew, T170's text sweep done.** The languages
program is called Langley (`start langley`; the drawer system). lang/texts.tsv and the four language files took in
the texts of the programs made since (Engine, Printer, Switches ...) - 4123 texts, what was written in Russian kept
(235). T170 (a): no text left that cp1251 cannot hold, and no program reads text as UTF-8 bytes. Built in a copy,
not tried in QEMU.
- [ ] **v3.3.47** **T170 goes on: how programs read "was it kept".** save_text answers 0 when the object is kept. Engine, Notepad, Npad
and Projector read it so; Langs and Switches took only a number below 0 as a failure, so another failure would have
been shown as kept - now any answer but 0 is a failure. Short jumps cannot hide a bug (the build stops on them), and
the 16-byte places are checked by the build. Compiled, not tried in QEMU.
- [ ] **v3.3.46** **Tuner's bug looked for everywhere (T170): Network had it too.** k_net called the kernel's X25519 at its old fixed
address (0x6b87a) four times; the kernel has grown, so SSH's and TLS's key exchange would have run into other code.
Now it calls a name the build keeps true. T170 is the owner's rule written down: every bug fixed in one place is
looked for in the whole system - the kinds still to sweep are listed there. Built, not tried in QEMU.
- [ ] **v3.3.45** **Tuner crashes no more (T168); Switches, one page of ticks for what starts with the system (T169).** (1) Tuner's
speed governor jumped to an old fixed kernel address from v3.0 (0x61105); it now jumps to a kernel name the build
keeps true. (2) Switches: a row for each thing that can be switched - each with "now" and "at every start"; what is
ticked for every start is written into the autorun the start already reads, so the page and the shell's words stay
one thing; in the desk's menu. Built, not tried in QEMU (docs/QC.md, T168's steps).
- [ ] **v3.3.44** **Two new lines from the owner: Tuner crashes (T168), and a page of switches with ticks (T169).** (1) Tuner crashes
now, where it did not before the Linux drivers came (the guest, T142) - the suspects and what is needed from the
owner are written in T168. (2) One well-made page where what starts with the system is turned on and off by ticks
(the GTX 1050 through the guest, the network, the floors, the guards, the cores ...), each with "now" and "at every
start", written into the autorun so the page and the shell's words stay one thing (T169). TODO only, no code.
- [ ] **v3.3.43** **Joined windows: several pairs, and a window dropped onto another (T104); the shield's open questions answered;
T108 brought up to date.** (1) Up to four pairs of joined windows at once; Alt + J works on the pair of the window in
front; a window dragged by its bar with Shift held and let go over another is joined to it - over its lower quarter
below it, else beside it. (2) The photon, split and scale buffers stay in the open heap, decided: dots only, no way
down from them, and too big for the closed heap's 16 MB; SMAP written out as a pass over every reach into a program's
memory (T70). (3) T108 was made in v3.1.52 - v3.1.75 (SQL in the language of PostgreSQL, a place on the disk,
db_open / db_ask) - its line says so now; T114 has the safe road written for the owner to confirm. Built, not tried
in QEMU (docs/QC.md).
- [ ] **v3.3.42** **The unfinished finished (the owner: "fix what is unfinished").** (1) SMEP for the desk: while the desk runs in ring
3 behind the shield, its turn has SMEP on like every program's - the kernel can carry out nothing of ring 3's memory
then (the trial of v3.3.39 passed qc_shield, qc_bags, qc_smep, qc_shadow); `switches` says so. (2) T104: the divider
between two joined windows is drawn; the console Deskoff draws by its size, so it can be the lower half the owner
asked for; a pair standing below is lifted onto the screen. (3) T106: Deskoff and Interfacer follow their size - every
program with a window now does, but those whose picture has a size of its own (Doom, Gpu3d, Bags, Unlock). Built,
not tried in QEMU: the owner tests (docs/QC.md).
- [ ] **v3.3.41** **Two programs in one window (T104); Engine Studio as the owner's picture (T126).** The owner (4 December 2026): "go
on with T104, then come back to this step and finish it as a mockup, at least the menus as they should be ... we are
after DLSS 5". (1) T104: Alt + J joins the window in front with the one under it - side by side, Alt + J again one
below the other, once more apart; the two move as one; the divider between them is pulled (a blue bar while held);
the channel between the two halves: the programs function 0x2B and pyton/join.ptn over the relay (Npad F6 hands its
text, Printer prints what it is handed). (2) Engine Studio: the menu with its lists, the tools, Hierarchy with the
picture's objects, marks and folders, the tabs Scene, Game, Blueprint, Profiler, the Inspector with Mesh & Materials,
Components, Tags & Layers, the console, the line of state; Undo, Duplicate, Snap, Grid, Lighting, Debug; Upscale 2x /
3x, the first step to our own DLSS. Tried in QEMU (docs/QC.md, Interface and Programs).
- [ ] **v3.3.40** **Engine, the studio of the 3D engine (T126); Printer (T103); Npad's reader in four languages (T100); Layers follows
its size (T106).** The owner (4 December 2026), with a picture of an engine's studio: "take the engine on as a Ninux
program ... T126 is exactly for the engine", and to work the P list in its order. (1) apps/Engine.asmo, the object
`engine`: the menu (Save, Load, New box, New light, Delete, Play, Stop), the modes (Select, Move, Rotate, Scale), the
scene's things on the left, the view in the middle (Scene, Game, Profiler), the inspector on the right (where, turn,
size by - and +, the colour, the components), a line of state; the view drawn by the CPU into a picture of its own -
a floor of tiles, boxes whose faces turned away are dropped, the rest far to near, lit by the sun, the chosen one
outlined, the axes in the corner; the camera round a point (arrows, the mouse pulled over the view), Play and Stop;
the scene kept as the text object `engine_scene`. (2) apps/Printer.asmo, the object `printer`: printers on the
network kept in `printers`, the test page, a text object or the clipboard sent raw to port 9100 (Text, or PCL). (3)
Npad knows the everyday words of Bulgarian, Russian and Spanish and keeps its reader's pace (`npad_reader`). (4)
Layers is drawn anew to its size. T91 measured: the kernel has 68 KB free; T95 waits for the owner's try on the Y520.
Tried in QEMU (docs/QC.md, Programs).
- [ ] **v3.3.39** **The shield's doors closed to writing, the network's rings to ring 3 (the owner: "nothing is reaching kernel ... no
program or anything can reach down the floors - that's the concept"; "do your best to shield the system").** (1) The
doors a program calls the system through - the table, the 43 little doors (int 0x80), the way back (int 0x81) - lay
in a page of the heap ring 3 could write: a program could have changed the doors of every other. They are moved into
a page of the kernel's own that ring 3 reads and runs but never writes (that 2 MB of the closed heap is mapped in
4 KB pages, all closed to ring 3 but the doors'). (2) The rings the network card reads and writes by itself are in
the kernel's own pages too. `switches` says both. (3) The floors are not yet on from the start: on the owner's Y520
the desk did not start with them (v3.1.24), and why is not known - `floors on` there, then the desk, and `floors`
says what reached in. New, written only: T167 console mode (an old machine as a games console, a market of what it
can run). Tried in QEMU (docs/QC.md, Kernel).
- [ ] **v3.3.38** **The heap split: the kernel's own pages, closed to ring 3, for what only the kernel touches (the owner: "Yes, split
the heap").** The pool of v3.3.37 grows into a heap of its own - 16 MB (8 or 4 when memory is short), its map in its
own first pages, closed to ring 3 in the kernel's tables and closed again after the shield opens every page over 2 MB.
Besides the tables of pages and the kernel stacks it now holds: the stack the build's objects run on in ring 0
(hw_call), the Sentinel's lists, the keys of HMAC, of the lock and of the store's seal, the keeper's rooms and object,
the list of windows, and the rings the devices read and write by themselves (the disk by AHCI, USB, the GPU) - a
program that wrote those could make a device write anywhere. Every block finds its way back: mem_free gives a block
of the pool to the pool. Left open to ring 3, as they must be: the objects of the cabinet (the desk and programs run
and read them), the programs' memory, the pictures of the windows (the runtime draws into its own), the shield's
doors. Tried in QEMU on the old PC and on q35 with the disk on AHCI (docs/QC.md, Kernel).
- [ ] **v3.3.37** **The kernel's own pages out of ring 3 (the owner: "the desk next").** Looking at the desk showed it already runs in
ring 3 through the shield like every program - but in the kernel's tables, and these leave every page over 2 MB open
to ring 3 (shield_map: the cabinet's objects, the programs' memory and the kernel's heap lie together), and each
program's tables are copies of them. So a program, or the desk, could have written its own tables of pages or
another task's kernel stack - the way to everything. Now 4 MB of the kernel's own are taken once (two 2 MB pages
closed to ring 3 in the kernel's tables before any program's are copied) and from them come each task's kernel stack
and saved registers and each program's tables of pages; when they are full, the heap as before. `switches` says how
many of the 1024 pages are used and that they are closed to ring 3. SMEP for the desk's turn was tried and stops the
machine (QEMU resets; seen twice) - left off, written in T70. Tried in QEMU (docs/QC.md, Kernel).
- [ ] **v3.3.36** **Code never written, a fence under every stack (T69 second part, T72 first part; the owner: "Yes T72 and what's
left of previous").** (1) py2asm lays a program out anew: its code first, its values (the program's variables, the
runtime's, the texts) after it in pages of their own, and 'CODE' with the place they start just before the end. When
the system copies the program in and sets its addresses, the code's pages are closed to writing and the values' pages
are never run (the first page - the object's head, META, the tables of its sockets, which the kernel writes - stays
as it was). So no page of a PyTon program is both written and run. (2) Under each program's stack (256 KB) one page
is nobody's: a stack that runs over stops there with a fault of the page, instead of writing over what lies under it.
`switches` counts each program's pages that may run, how many of them are closed to writing, and its fences. Cost: up
to 4 KB more on the disk a program (the code made to end at a page), nothing slower. Tried in QEMU (docs/QC.md,
Kernel); pyton/test.py as before (15 of 16, storedisk_example as before).
- [ ] **v3.3.35** **Data is never carried out (T69, first part; the owner: "then you go Program memory").** The processor's NX is
turned on at the start (EFER.NXE, where the firmware lets it) and a program's own 8 MB is mapped in its own tables in
4 KB pages, every one marked not to be run - its heap, its stack, its texts, what it reads. Only the pages the system
copies code into may run: the program's object, a program of the store (Storetry's kind) and a library linked by
libload (it asks the memory with bit 62 of the size). A block given back and given again is marked data anew. Bytes
smuggled in as data and jumped to make a fault of the page instead of running. `switches` says it: NX on, and for
each program how many of its 2048 pages may run (12 - 16 in QEMU; the rest data). Cost: 16 KB of tables a program;
nothing slower (the same pages, the same tables walked). Tried in QEMU (docs/QC.md, Kernel). T165 is on hold by the
owner's word, with his way written in it (a kit of instructions for the game's maker, who sends only the object).
- [ ] **v3.3.34** **Bags show the programs' own icons (T164; the owner: "bagz to show same icons but smaller, fit to programs
inside").** A thing in a bag is drawn as the desk draws it: its picture fitted to the slot, or the program's own
drawing (its draw socket), or the desk's letter tile in the desk's colour of its kind - before, a bare letter in one
colour. The bags of the taskbar have larger places (58 dots, 9 x 3) so a program's 48-dot drawing fits whole; the
bag on the desk and the program Bags draw the same way. Seen in QEMU (docs/QC.md, Interface).
- [ ] **v3.3.33** **No ghost left when a window closes (T163; the owner: "shadows left after programs were closed or minimized so hard
refresh after").** mux_free_task drew again only the closed window's own place - not its shadow's band - and a large
window (Langs) left a pale ghost of itself on the desk. Now the whole screen is composed again from the windows when
one goes (once; a few milliseconds). Seen in QEMU: the desk as it was. The owner's aim written at the top of the open
tasks (performance, prepacked everyday tools, flow, reliability); new, written only: T165 (a Python game made a sealed
vDNA program), T166 (RelayPlay - picture, sound and controls carried between machines over Wi-Fi).
- [ ] **v3.3.32** **Kernel, second batch: SMEP for the programs (T70).** The processor's SMEP (the kernel never carries out a program's
memory) is on for the turn of every program that has memory of its own (work_turn sets it before the turn and clears
it after); the desk keeps it off for its own turn - it is started from a program's memory and runs in ring 0 - and
hw_call lowers it around the build's own objects the kernel runs in ring 0 (the keeper, acpi ...). Found in QEMU:
without that the keeper stopped the machine during Storetry's turn. The cellar's beat lowers it for its own code.
Read, not changed: NX (T69) needs a program's code apart from its data first. New from the owner, written only: T163
(no shadows left when a window closes), T164 (Bags with the programs' own icons). Tried in QEMU (docs/QC.md, Kernel).
- [ ] **v3.3.31** **Kernel, first batch (T75, T76; the owner's order: "... Languages, Kernel, programs").** (1) **T75**: the cellar
(floor -1, T95) watches the tables the kernel is called through - the one programs call (api_table) and the
interrupts' (the IDT, as the processor holds it) - beside the build's key and the table of segments. They change
rightly (the desk puts its functions in, a driver its interrupt), so a change is read line by line: each line must
lead into the kernel (0x7E00 - 2 MB, its code and its suits); then it is counted and its sum kept - a line leading
anywhere else stops the machine, as a changed key does. `floors` says how many times. The cellar stands only after
`floors on` (since v3.1.24). (2) **T76**: the build signs its version into the Sentinel's list (after 'NXSN' and the
count: 3.3.31 is 30331); `update` refuses a stick whose system is older than the one running - an image before
v3.3.31 has none and counts as older; `update back` still returns to the backup. Tried in QEMU (docs/QC.md, Kernel).
- [ ] **v3.3.30** **The languages reach the programs; Langs; PyTon's files are .ptn (T68, T156 - T159).** `language es` said there was no
such language: the build put the drawer `project` with the languages inside another drawer while the top of the
cabinet was full, and the kernel sees the drawers of the top only. Now the languages lie in a drawer of their own at
the top, `locales`, made after the sources are closed. The programs' own texts were never translated - a PyTon program
draws its letters itself and never passes the kernel's door; it now asks the kernel first (programs function 0x11
with 1: the text and a place in its own memory, both checked to be its own), so Desk2, Explorer, Reader and the rest
speak the language. 104 more texts each in Spanish and Russian (235). The build makes a language TREE for each
language (tree_XX: a section a program, a line "English, tab, translation"); Langs (drawer system) opens it, a line
changed, F2 keeps it and makes lang_XX anew - the program speaks it at once, no build. The PyTon libraries of the
system are .ptn (pyton/look.ptn, formats.ptn ...); pyton/ptn.py lets real Python run them. Tried in QEMU
(docs/QC.md, Languages); pyton/test.py 15 of 16 (storedisk_example did not end before this change either).
- [ ] **v3.3.29** **T54, the letters of the world in the system's own.** NinuxOS keeps a letter in a byte (Windows-1251, Cyrillic at
0xC0 - 0xFF); the documents of the world keep theirs in UTF-8 - .docx, .odt, .xlsx, .pptx and .epub always - so a
Bulgarian document was shown as noise. pyton/packed.ptn: `utf8_text(data)` (a text that is not UTF-8 is kept as it is),
`cp_letter(code)` (Cyrillic, the quotes, dashes, euro, No. and the rest of 1251; a Latin letter with a mark without it;
"?" for what it has not). Used by every format of Reader, by HTML's &#NNNN; and by RTF's \uN (\'hh kept as it is in a
document of \ansicpg1251). A sample in Bulgarian, assets/samples/zdravei.txt. Tried: the example the same under
Python and PyTon; Reader in QEMU shows the Bulgarian text as written (docs/QC.md, Formats).
- [ ] **v3.3.28** **T54, more of the formats in use, read by Reader** (pyton/packed.ptn, PyTon and Python both): **.xlsx** (the cells, a
row a line, shared and inline texts), **.pptx** (slide after slide), **.epub** (the chapters in the book's order),
**.html / .htm** (marks, scripts and styles out, entities read), **.rtf** (control words out, \par, \'hh, \uN),
**.gz** (gzip, its CRC-32 and length checked); .ods / .odp through the OpenDocument path already there. Explorer opens
them in Reader. A sample of each in assets/samples (the drawer example). Tried: formats_more_example.py the same under
Python and PyTon; in QEMU, Reader shows every sample (docs/QC.md, Formats). Left of T54: letters past one byte (UTF-8)
are shown as one byte each - for every format of Reader, not only these.
- [ ] **v3.3.27** **T150, a window closes as it opened**: four outlines from whole into its middle, 20 ms each (mux_task_closing, a hook
of the same length in mux_free_task; only a window that was on the desk, never the desk itself or a task that never
showed). The Interface QC batch run (docs/QC.md): windows that follow their size, whole and back, the closing - passed.
**Seen, left for the owner**: the red button of a window closes only a program whose META names its buttons (Chronos,
Copycat, Phone, Widgets); for every other a press there is taken as a pull of the title. Making the red one close every
window is a choice of the desk's - not made here. Left of T150: the bounce at the end of a pull - done in v3.4.10 (slide_spring, Files).
- [ ] **v3.3.26** **T05 / T106, more windows that follow their size.** The ten planned programs (Nizon, Nether, Vedit, Vplay, Blender,
Bible, Cloud, Webcam, Ftp, Vps) can be pulled by their corner and made whole by a double click; tools/planned.py's
template is now what those files are (the look, icon_name, the window that follows its size), so running it again loses
nothing. Notifier and Storetry the same. The locked texts (Search, Keys, Ask, PyNamp, Chronos, Calc and the others) are
not touched. Not run: docs/QC.md, Interface.
- [ ] **v3.3.25** **The security QC batch (docs/QC.md; the owner: "finish the tasks, then test everything in one good batch").** Run in
QEMU on a debug image of the worktree with a throwaway key (test/qemu/qc_security.txt, qc_key.txt; store_base and
store_hand again): a program of the store with a wrong SHA-256 is not started; the shield says who it refused
(@storetry); the keeper holds @storetry after 200 writes in a minute and never the programs that see all; the key opens
with the right PIN only (even-time compare); restart and power-off work with the keys forgotten. **Found and fixed**:
the keeper's refusals of rights were never said in the log (v3.3.23 compared 22 letters with a 21-letter start). Not
run: the Sentinel with no list, the Ask relay with a raw pointer, Auth's passphrase (written in docs/QC.md).
- [ ] **v3.3.24** **Security, second batch.** (1) **T71**: the Ask relay checks what a program hands it - ask_service checks each letter
of the question with memory_ok, and ask_answer checks where the answer goes - so a pointer outside the program's own
memory is refused, not read or written by the kernel. The other calls of the core (43 functions, 11 with memory_ok) are
not all read yet: left in T71. (2) **T86**: the keeper holds a program not of the system that writes or drops more than
200 things in a minute (as one that locks them for ransom would) until its minute is over; said once in the log
("[keeper] held NAME"); the step back stays with the user. (3) **T84**: before power-off and restart the kernel forgets
the data key, the vault's key, the seal's key and the typed password (power_wipe_log, two hooks of the same length in
api_power), and the key is locked if the power does not go. Not run: docs/QC.md.
- [ ] **v3.3.23** **Security, first batch (T69 - T90; the owner, 4 December 2026: "respect the security weakness you found ... go with
security, then QC in QEMU").** (1) **The Sentinel fails closed**: where no disk can be read it answered "known" to every
object, and with no signed list in the cabinet (state 1) too - so dropping the list gave every program the system's
rights. Now both answer "not known" (kernel/Kernel.kasm, sentinel_knows, two hooks of the same length). (2) **T87**: the
shield's refusal says who asked - the object of the cabinet, or @NAME of the store, from the kernel's own records
(guard_say_who); the keeper's refusals of rights are logged with the program and the question, never a path.
(3) **T90**: the key's check value, the vault's seal and the passwords' hashes are compared in even time (ct_equal) -
repe cmpsb stopped at the first byte that differed. **Read, not changed** (written in TODO): T69 - EFER.NXE is off and
programs keep code and data in the same 2 MB pages, so NX needs a new layout of a program's memory; T70 - write-protect
and UMIP are on, SMEP waits for the desk to start as a program, SMAP needs a guard around every reach into a program's
memory. Not run: everything is in docs/QC.md (new) for the QC batch.
- [ ] **v3.3.22** **The store, step 5b done: a program kept in the store started from it, with a user's rights (T154, T73).** In Explorer,
the store, Enter on a program: the keeper's `start` hands the kernel its name, SHA-256 and bytes (hw 40); the kernel
makes a task as for an object of the cabinet, but the bytes go straight into the task's own memory and are checked there
(an ASMO object of the length said, its SHA-256 the one kept) - else not started. Its head gets no cabinet identity; the
task's record says "of the store" (0x1F8, bit 63), and the shield asks that record first: a program of the store never
gets power, the extension's services or a hand on another program - whatever its head says or the Sentinel's state. The
keeper knows it as @NAME, rooted in @NAME/. **Found**: sentinel_knows answers "known" for everything where no ATA disk is
seen (for T69 - T90). **Tested** in QEMU (test/qemu/store_start.txt): Storetry from the store saw only its own drawer,
its step back refused; the cabinet's Storetry then saw "programs/, @storetry/". Not run: a SHA-256 that does not match.
docs/STORE.md, section 10.
- [ ] **v3.3.21** **The store, step 5b (second half, first part): a program of the cabinet kept in the store, with its SHA-256 (T154).**
In Explorer, F4 on a program of the cabinet keeps a copy of it as programs/NAME, of the kind "program" (only the programs
that see the whole store may). What is kept is the object as it lies on the disk, never its copy in memory (set for its
place, changed as it runs): the kernel reads it for the keeper from its sectors in the cabinet's table and reckons its
SHA-256 (hw 37; hw 38 a byte of it, hw 39 a letter of the sum - only while the keeper runs). The form: "NXPROG1 LENGTH
SHA256", then the bytes in hex (the store keeps texts). Explorer: letters typed within a second add up when jumping to a
name. **Found**: the build writes the object's cabinet identity into its head (0x4C - 0x4F) - a copy started from the
store must not keep it, or the shield would hand it the system's rights. **Tested** in QEMU on a disk of 4.7 GB
(test/qemu/store_keep.txt): Storetry kept - its SHA-256 the same as the object's in the disk image reckoned outside;
programs/storetry in the store; F4 on a document refused; store_base and store_hand as before. docs/STORE.md, section 9.
Next: the program started from the store with a user's rights.
- [ ] **v3.3.20** **The store, step 5b (first half): what the user hands a program (T154, T73).** Explorer has a second row at the top of
the cabinet, *The store*: everything of the user's, walked by its drawers as deep as they go. Enter on a text hands it to
Npad: the keeper notes "npad - that path" in the kernel's memory (hw 35 / 36, only while the keeper runs; never in the
store, so it is gone at the next start and a step back does not touch it), and Npad - rooted in npad/ like every
program - may reach that one thing and nothing else: sh_handed, sh_hload, sh_hsave (its kind kept), sh_hdone
(pyton/storehere.ptn). Npad shows it ("From the store: notes/first"), F2 keeps it back there, closing lets it go. Only the
programs that see the whole store may hand. **Found and closed on the way**: a program started by `spawn` runs a copy of
its object at an address the cabinet does not name, so since v3.3.17 the keeper never answered it (only `run` from
Deskoff reached the store). The kernel now notes in the task's record, when it starts the task, which object of the
cabinet it copied (kernel/Kernel.kasm, the same 11 bytes -> mux_task_whose, the record's place 0x1F8); the keeper takes it
only for the copy the running task runs - never the copy's own head, which the program could write. **Tested** in QEMU on
a disk of 4.7 GB (test/qemu/store_hand.txt): handed, shown, edited, kept back, handed again with the edit, a plain Npad
afterwards has nothing; store_base.txt as before. docs/STORE.md, section 8. Next (5b, second half): programs added to the
store started from it with a user's rights, their SHA-256 checked.
- [ ] **v3.3.19** **The handoff written down: docs/HANDOFF.md.** Where the work stands at v3.3.18, the owner's standing rules, the
layout of the sources and the PyTon traps, how to build and test in QEMU with a throwaway key, what comes next in
order (T154 step 5b and 6, T150, T145 writing, Doom, T05 / T106, T135, T140, T142, security T69 - T90), and a first
message to paste into the next session. The QEMU scripts of the last tests kept in test/qemu (store_keeper.txt,
store_base.txt). docs/NEXT_SESSION.md points to it.
- [ ] **v3.3.18** **T155 written down: the relay network** (the owner's design: reach a person by a Ninux number over Wi-Fi relays;
the protocol negotiated at every handshake from a family of variants; a breach answered by a signed patch wave relay
to relay - "you don't patch the ship, you make the water dry"). docs/RELAY_NET.md: the number, the tree of relays, a
call step by step, negotiation and diversity, end-to-end sealing, the patch wave, and what is still to be decided. The
README has a section on it. Nothing built: design only.
- [ ] **v3.3.17** **The store, step 5: the keeper - each program only its own (T154, T73).** A program no longer runs the store
itself: it asks the keeper (apps/Keeper.asmo, a part of the system the kernel runs in ring 0, as Lolz) through
`store_ask` (the programs function 0x2A; pyton/storehere.ptn: sh_save, sh_load, sh_list, sh_drop, sh_drawer, sh_kind,
sh_length, sh_info, sh_undo, sh_bad, sh_why). The kernel says who asks - the object whose code is running (`this_object`,
the record api_guard reads), by its name in the cabinet's table, never a name the program gives; code that is not an
object of the cabinet gets no answer. The keeper roots every program in the drawer of its own name: Base asks for
`people` and gets `base/people`, and cannot name anything outside `base/`. Explorer, Files and Storetry see the whole
store (their work is to show it) and only they may take it a step back. The store's sectors (0x26 - 0x29) answer only
while the keeper runs - a program calling them directly finds no store. Nothing of what is asked goes to the log.
pyton/based.ptn takes the store as its calls; Base's tables of v3.3.16 stay where they were. **Tested** in QEMU on a disk
of 4.7 GB: Base rooted in base/; Storetry through the keeper - kept, read, listed, dropped, one step back, read again;
the sectors asked directly: 0. Found on the way: the task's name is the window's title ("Deskoff - the ..." for
everything run from Deskoff, and a title anyone can choose) - so it is not who asks. Next (5b): what the user hands a
program, and programs added to the store started from it with a user's rights.
- [ ] **v3.3.16** **The store, step 4: Base works in the store (T154).** `db_open()` (pyton/basehere.ptn) hands the store to
`db_start` (pyton/based.ptn). The first time, every table of Base's old 16 MB place is copied into the store's drawer
`base`, each read back and compared; only when all are whole does `base/.from` say so and the store take over. If one
does not come back whole the store is not used and Base goes on in its old place. The old place is not written again
and not wiped - the copy can always be made anew from it until the owner retires it. Base, Basetry and every program of
the database now name storedisk among their imports; `db_used`, `db_size`, `db_fresh` speak of whichever place is in
use; Base says "(the store, T154)". *Puffus*: a source container larger than 3 GiB is left out - it would reach the
store at 4 GiB. **Tested**: under Python (pyton/examples/based_example.py: two tables copied, asked, written to, a second
start copies nothing again); in QEMU on a disk of 4.7 GB - Base opened (base/.from written), a table made in Base
(base/people in the store, seen by Storetry). Next: programs added to the store start from it, each only its own (step
5, with T73).
- [ ] **v3.3.15** **The store, step 3: the kernel's part (T154).** The store lies on the stick from 4 GiB past the start of the system
to the end of the disk (at most 1 TB): the cabinet, the pool, Base, the texts and the container lie before it - the
container Puffus writes must stay under 3 GiB. The programs function 0x26 its size, 0x27 read, 0x28 write (1 .. 256
sectors, all inside it), 0x29 a seal; in PyTon store_room, store_read, store_write, store_seal, and st_here() opens
it (pyton/storedisk.ptn). *Hidden*: with the data locked to the key (T140) and opened, every sector goes under the data
key with the store's own stream (sector + 2^62: never the stream of a sector of Base); locked and not opened, there is
no store. *The seal*: SHA-256(K | SHA-256(K | text)), 32 letters; K = SHA-256("NXSEAL1" | the data key) when the data is
open, SHA-256("NXSEAL0" | the stick's secret, netkey) when it is not locked - no program ever sees K. *Found and put
right on the way*: the system writes a zero after a text - a text that fills its sectors takes one more - so a wipe of
one sector wrote over the next (the second thing of the try came back empty); the library now counts sectors as the
system writes them, and a piece holds 65 535 letters (128 sectors). **Tested in QEMU** on a disk of 4.7 GB with
apps/Storetry.asmo (in the archive): kept two things in a drawer, read, listed, dropped one, took the step back, opened
the store again - all there, no seal failed; a second run found the store at its generation 4 and did it again. The
example under Python as before (the power cut at every write). Next: Base's 16 MB copied into the store (step 4).
- [ ] **v3.3.14** **The store, step 2: its form - root, list, pieces, seals, wiping, one step back (T154; the owner, 2 December 2026:
"t154 - store, like storage store ... design it good, 2, and here is about privacy again and security most than
anything").** The design is docs/STORE.md; the form is pyton/storedisk.ptn, a library of PyTon like basedisk. *What it
keeps*: two roots (a change writes into the older slot: a cut leaves the other whole), the list - a line a thing:
path, kind, length, pieces - lying among the pieces at no fixed place, and the pieces, at most 64 KB each, wherever
there is room (a film needs no free stretch of its own). Paths are drawers as deep as one likes (music/2026/song);
st_list shows what lies right inside one; st_drawer makes an empty one. *Security*: every piece, the list and the root
carry a seal reckoned by the system with a key no program sees (the seal call - the kernel's HMAC-SHA-256 in step 3);
a piece's seal takes in its path, its number and its place, so a piece edited, moved or renamed on the disk fails, and
a store made with another key is not taken at all. What is dropped or written over is wiped as soon as neither kept
list needs it; st_undo turns the store back one step (T86). All or nothing: pieces, then the list, then the root. The
known limit is said in the design: an older sealed root copied back turns the store back (closed in step 6 by a
counter outside it). **Tested** (pyton/examples/storedisk_example.py, under Python): deep drawers, a 198 890-byte
thing in four pieces, found again after a start, dropped and brought back, the old version wiped, a changed piece
found (st_bad), another key's store refused, the power cut after 0 .. 7 writes of a save - the old found 4 times, the
new 4, never neither; a torn root - the other taken. Compiled and assembled by PyTon (83 functions); not run as a
program here (it is a Windows program: pyton/test.py runs both on the owner's machine). Next, step 3: the kernel's
part - the store's stretch behind the source, its calls through the data key, the seal call.
- [ ] **v3.3.13** **Zipper among the system programs of the menu (T47).** The drawer `system` was full (63 places); the pages donate
and qr_donate - opened by name, never from that drawer - went to the archive, and Zipper took the room (apps/places.txt).
Seen in QEMU: N > System programs shows Copycat, Calc, Chronos, Paint, Theme, Zipper.
- [ ] **v3.3.12** **The window's three buttons with volume, in balanced colours (2 December 2026; the owner: "light green were better
and a bit orange red ... enough to make a point but balanced, check the japanese book color scheme ... make them
volumed as like 3d or 2.5d, i don't like them flat").** The colours from the traditional Japanese names (nippon no
iro): white - shiro 0xFFFFFF (white is white); green - midori 0x3EB370, lighter than the flag's 0x00966E; red - beni-hi
0xF35336, a scarlet leaning to orange, softer than 0xD62612. Each button is drawn with volume (kernel/New.kasm,
window_button_draw, in place of the one flat fill; PyTon's light frame the same - ninux_btn3d): a rim of its own colour
at 72 per cent (on the light bar the white has a grey one), the body inside it, a shade over its lower half and a shine
across its top - as a small bead lit from above. Seen in QEMU (the dark frame of Files).
- [ ] **v3.3.11** **Explorer walks a USB stick or card - FAT, exFAT, NTFS, ext (T145 e; the owner: "even the file manager on the desktop
version can have" it).** At the top of the cabinet Explorer has a first row **USB stick**: Enter wakes the USB (the
first time), reads the stick and shows its folder as it shows a drawer - folders first with their mark, files with
their sizes, the path above ("USB stick > exFAT volume, the folder /DOCS"); Enter on a folder goes in, Backspace goes up,
and from the stick's top back to the cabinet; Enter on a file asks for it to come into the cabinet (files get - in
maintenance mode); letters jump. *What made it possible*: the system reads these volumes since v3.0.67 (`files`; the
object lolz for all but FAT32), but what lolz printed while the desk ran went to the log, never to the program that had
asked. Now lolz also hands the kernel the folder it listed (hw 33, hw_list_keep - 8 KB) and a program of the desk reads
it with `stick_list()` (the programs function 0x25). **Tested in QEMU** with test/lolz/exfat.img as a USB stick: the
top folder (DOCS, big.bin, hello.txt, Кирилица.txt), into DOCS (a long name with spaces, notes.txt). Not yet: what
`files get` answers comes back the same way (Explorer says it was asked); writing to such a stick; the cabinet of
NinuxOS on a card (T145 a, b, d).
- [ ] **v3.3.10** **Windows that feel like the phone, part 2 (T150): a pressed button darkens, a new window opens from its middle (2
December 2026; the owner: "ok keep working on it").** *The press*: a click on the white, green or red button of a
window's bar darkens that button to 60 per cent for 90 ms, then puts it back and does what it does (close, put away,
enlarge) - on whichever side the buttons stand (window_press, called from window_hit_x, so it reads the click as the
buttons' side says). *The opening*: when a program's window first appears, four outlines in the blue of the look grow
from its middle - a quarter, a half, three quarters, whole - 25 ms each, then the window (window_open_zoom, in place of
mux_place_window). The waits go by the clock, or by a count if the clock should stand still there (press_wait).
**Tested in QEMU**: Files opens, the green button puts it away (on the taskbar), no fault. The moment itself is shorter
than a picture can catch here - to be seen on the Y520. Left of T150: the closing the other way round, and the bounce at
the end of a pull.
- [ ] **v3.3.09** **Scripts of many commands: `*A *B *C` (T143; the owner, 1 December 2026: "on * (STAR), that's the command delimiter
... when 1 command is done the next starts, it halts until then").** *The kernel's shell*: a line with a star is cut at
every star (a star between quotes is a letter, empty pieces are skipped); shell_line then hands the shell the pieces one
at a time instead of reading keys, so each starts only when the one before has ended - the shell's own order. Before
each the shell says `[*N] piece`. (The line of the shell holds 76 letters, so a long script goes into Deskoff or a text.)
*Deskoff* (the console desktop, and its window on the desk): the same cutting; `[2/5] command` before each; a command
that fails (it says so in red - an unknown word, a program not in the cabinet, a refused `sys` line, a `kill` or `start`
that did not happen) stops the rest - "[3/4] failed: ... - the rest not run"; ESC between two commands stops them too;
`run TEXT` (or TEXT alone, or NAME.ncmd) carries out a text object's lines and their stars the same way; the autorun's
lines go through it too; `help` says so. Pasted text of many lines: every line is a command line, in order. **Tested in
QEMU**: in the shell `echo a *version *echo "x*y" *echo b` - four commands in order, the quoted star kept; in Deskoff
`echo one *echo two *nosuch *echo three` - two ran, the third failed, the fourth not run.
- [ ] **v3.3.08** **Doom has its textures: the walls, the floors and the ceilings (T99; 2 December 2026, the owner: "leave MarsCraft ... you
can keep working on Doom instead").** MarsCraft is not touched. *The data* (tools/doom_pack.py): three lumps of our own
beside the map's - **NXTEX**, every wall texture E1M1 names put together from its patches as the game does it (32
textures, 345 KB, a byte a dot, column after column); **NXPAL**, the game's 32 lightings (COLORMAP) as colours;
**NXFLAT**, its floors and ceilings (64 x 64). The object doom_e1m1 is 513 KB. *The drawing* (apps/Doom.asmo): the walls
perspective-correct along their length (u / z and 1 / z go evenly across the screen, the length of each wall from its
two ends), pegged to the ceiling or the floor by the line's flags (upper / lower unpegged) as r_segs.c does, the side's
offsets; the floors and ceilings a dot at a time down each column - the distance from the row, the place on the floor
from the column's direction, the flat's dot there (r_plane.c does it by rows; by columns it fits the walls' order);
both in the game's lightings: darker where the room is darker and farther away. The sky keeps its colour. Two new
functions of the system for it, in the program's own picture (pyton/ninux_system.inc): `picture_tex` (a texture's
column, repeated downwards, in a lighting) and `picture_flat` (a floor or ceiling down a column). **Seen in QEMU**: the
first room of E1M1 as the game shows it - the hexagons of the floor, the ceiling's beams, the blue carpet, the brown and
grey walls; walked and turned. Next for Doom: the sky, the things (barrels, monsters), doors, walls that stop the
player.
- [ ] **v3.3.07** **The taskbar's icons as the mobile's (T132, T133), the light look reaches the smooth letters (T147), windows with a
shadow (T150), the login screen (T18) (2 December 2026; the owner: "t132 yes better visuals like those on the mobile
ninux, they are pretty for wifi, battery bluetooth etc ... t147 has green light ... t17/t18 ok maybe you can generate
something pretty").** *T132 / T133*: the object `letters` has two new faces (tools/smooth_letters.py): **face 5,
icons**, drawn 8 times larger and made small so their edges are smooth, tinted to any colour - Wi-Fi as iOS's fan
(struck through when there is none), Bluetooth, sound (and muted), the battery as an outline with the level filled
inside (green while it charges, with a bolt; red under 20%), a crossed battery when the machine has none, a pouch for
the bags (B), and bell, envelope, bubble, update for the login screen; **face 6, clock**: Inter Light 76 px, the
digits. Desk2's taskbar draws them (the 1-bit glyphs are gone; the classic letters fall back to plain letters).
*T147*: the kernel already drew every program's blocks and its own letters by the look (v3.1.91, look_fills /
look_inks); the smooth letters, drawn by the program itself, went past it - now they ask (the programs function 0x23,
look_ink_service), so iOS day turns them dark as it turns the blocks light. White that must stay white on the
wallpaper (the names under the icons) is 0xFFFFFE, which no look changes. Seen in QEMU: Files in iOS day - light
frame, light body, dark letters. *T150*: the multiplexer darkens what lies under every framed window around it - a
soft shadow 4 dots lower, fading over 10 (window_shadow; the parts repainted when a window moves or opens take it in,
so none is left behind). Not yet: a window that slides open and closed, a bounce at the end of a pull, the press
darkening a button. *T18*: **the login screen** (apps/Login.asmo, the object `login`, run by Desk2 in its place when
the desk starts): the wallpaper darkened, the time large, the date, the person - the picture `me` if there is one,
else a circle with the first letter - the name (Setup's), four tiles with how many notices, mail, messages and updates
are new (a red dot when any), "Click or press Enter"; with an administrator's password the kernel asks for it in its
own window (the programs function 0x24, login_service: admin_ask) and the desk opens only when it is right. Settings,
Screen: **Login screen: With a password (the usual) / Always / Never** (object `login_screen`). *T17*: as the owner
said on 30 November - the lines of the start stay; the login screen is the first picture. *T134*: `help` already
lists every word (115, in seven columns; checked against the kernel's tables - none missing). **Found**: Desk2 is run by
its first function without _ (run) - a helper named without _ before it is run instead and the desk ends at once.
**Tested in QEMU**: the taskbar's icons; iOS day; the shadow, a window moved leaves none; the login screen with
Always, Enter opens the desk; q_v3_core.txt as v3.3.06 but for the version and the object login. Not tried here: the
login with a password (the test image has none; the kernel's window is the one Auth uses).
- [ ] **v3.3.06** **Windows: the buttons on either side (T148), the desk scaled for 1920 x 1080 (T149), an outline while a window is
pulled (T05), every desk icon's name in Inter (2 December 2026; the owner: "t148 stay but as a setting for windows ...
t149 do scaling properly ... i vouch for better resolution handled").** *T148 - a setting*: Settings (Curtain, Screen)
has a row **Window buttons: Left / Right / Right, close outside**; it writes the object `frame_side` ("left", "right",
"mirror"). Option 1 *Right*: white, green, red in the same order at the right end of the bar (the flag reads the same);
option 2 *Right, close outside*: mirrored, the white (close) at the far right. The kernel draws them so (api_window:
window_btn_1/2/3) and answers the clicks so (mux_input: window_hit_x reads the click as if they were on the left); it
reads `frame_side` again only when the cabinet has changed, so every window follows at once; PyTon's frame (the light
look too) the same. *T149 - the scale*: the GPU is not the matter (on the Y520 the picture hangs on the Intel side): the
desk was laid out for 1024 x 768. Settings, Screen: **Scale 100% / 125% / 133% / 150%** (object `screen_scale`) and
**Edges when scaled: Smooth / Sharp** (`scale_edges`). When the desk starts with a scale, the system draws everything -
desk, windows, the arrow, the old programs too - into memory of the smaller size (1920 x 1080 at 150%: 1280 x 720) as if
it were the screen, and shows what changed on the real screen enlarged: smooth mixes the four nearest dots (bilinear),
sharp repeats the nearest. The mouse moves over the smaller screen; the shell keeps the real one (kernel/New.kasm,
scale_begin, scale_present, scale_end; mux_repaint shows its part, the arrow both its places). *T05*: while a window is
held by its corner a blue outline (0x0A84FF) shows the size it will get. *Desk icons*: the objects that draw their own
icon (the old ones in the kernel's letters, PyTon ones in text()) draw only the picture now - Desk2 clips them and
writes every name in Inter as its own; new `icon_name(x, y, name)` for PyTon; text_meta in Inter. *Window titles*:
PyTon gives the kernel the title marked with a 1 in front, so the kernel draws none and the program's Inter title is
alone (before, the kernel's was covered by a block of the bar's colour, seen where the glass look shines). **Tested in
QEMU** (a key made for the test only): the buttons on the right and mirrored, a click on the mirrored white closed
Settings; 1920 x 1080 with 150%: Setup says "Screen: 1280 x 720", everything larger and smooth, a click lands where the
arrow is; Files pulled by its corner shows the outline, takes the size, a double click makes it whole; q_v3_core.txt the
same as v3.3.05 but for the version and the objects added. tools/qemu/qrun.py: `home`, `press`, `release`.
- [ ] **v3.3.05** **T154 step 1: the cabinet has room again - a second stretch of the disk (2 December 2026; the owner: "t154 yes").**
The UEFI volume reached from sector 32768 to the end of the image (13 368 sectors at the build); it is cut to what it
holds - 6144 sectors (FAT16, 6005 clusters, BOOTX64.EFI). Behind it the cabinet's **second stretch**: sectors 38912 -
51200 (6 MB; 16 MB before the UEFI start, as ever). The guest's files moved behind it, from 0xB800 to 0xC800
(GuestLinux.kasm says so too). **The kernel** gives an object a place only inside one stretch: `cab_find_room` (in place
of v2.9.59's disk_find_room, which knew no end - an object too big for what was left went across the UEFI start); install
and Puffer copy the system up to the second stretch's end (0xC800, was 0xC000). **The build** puts an object into the
second stretch when the first is full, refuses one across the UEFI volume, writes the volume only over its own 6144
sectors; the map of the disk has a line `cabinet2`. **Tested in QEMU** (a key made for the test only): BIOS and UEFI
start ("SHA-256 ok", "[map] whole"); q_v3_core.txt the same as v3.3.03 but for the version and the moments the pictures
were taken; `copy guestlinux gl2` in maintenance mode (3 MB, no room left in the first stretch) put gl2 at sector 38912,
the first of the second stretch, the UEFI volume and the guest's area untouched; the build grew an object past the
first stretch into the second. Next of T154: the store (the database's place) for everything of the user.
- [ ] **v3.3.04** **K2 and K3: the core of the kernel freed from v2.9.59's limits - the same kernel, tested the same (2 December 2026;
the owner: "a new core that can do everything the same but is not stagnant to v2.9.59 constraints ... take notes what is
done how ... test everything is consistent and up and running the same as latest").** The whole account: docs/CORE.md.
**K2**: the body of the core - the kernel's main loop, the shell, the cabinet, the drivers, the API, 49 KB and 7 666
names - lay at 0x8600 - 0x15100 under the page tables at 0x18000 and could not grow. It is moved into the extension's
room at 1 MB (packed on the disk, unpacked by ext_up), not one instruction changed. The low core keeps only the loader,
the switch to 64 bits, the UEFI door, ext_up and the extension's SHA-256: 53 904 bytes -> 4 752. Put right on the way:
two places that were numbers (the UEFI path's jump - now `jmp near go_up`; the four names of `colors`), every old name
kept in its place modulo 16 (the build's check), the extension's SHA-256 now of its own part only (from `ext_tail`; the
head says where: `NXEXTT`). **K3**: the packed extension waits at 16 MB (`EXT_STAGE`), copied there by the BIOS's move
(`loader_ext_stage`) and by the UEFI start - 1 MB of room instead of 192 KB under the stack. **Tested here**, old and new
built side by side (a key and a passphrase made for the trial, then deleted): q_v3_core.txt (new: the start, version,
sentinel, colors, cores, room, ls, autotest, help, desktop, a menu) - the serial logs line for line the same, the
pictures the same but for a measured speed, an address in memory, one digit of a size; a UEFI start - "SHA-256 ok",
"all genuine"; Photon (4 cores), cores and bench, Base - the same; a window of Desk2 - the new look of v3.3.00 seen
working (the frame, its white, green, red buttons, Inter, the smooth text). tools/qemu/compare_runs.py compares two
runs. **Now free**: the body can grow as the extension can (1 MB, then OBJ_BASE moves); the cabinet's format is code in
the body - T154 can change it. **Still of v2.9.59** (docs/CORE.md, 4): 480 sectors on the disk (168 KB used), the suits'
fixed slots under 1 MB, the disassembler's names, the old data's place modulo 16.
- [ ] **v3.3.03** **Written down at the owner's word (2 December 2026)**: T154 - why the limits of 2.9.59 are still there (its kernel
core carries the cabinet's format and cannot move; v3 built around it in fixed regions of the disk) and the plan
past them: the cabinet for the system, given room; the database's place grown into the store of everything of the
user - the size of the disk, a list with no end, big things in runs, PNG / MP3 / AVI as they are, drawers in drawers
with no limit; programs started from the store; locked by the key. No code changed; waiting for the owner's yes to
step 1 (it moves the UEFI start: a stick made before must be made again).
- [ ] **v3.3.02** **Written down at the owner's word (2 December 2026)**: T152 - infrastructure nodes (the village's digital telephone
exchange - 5917, numbers 5917-361-362, registering with the nearest node through the router, presence and Ghost
Mode, relaying 5917 -> 1000 Sofia -> 1000-1, 1000-2) and the pension mode that makes a device one; T153 - what makes
the cabinet's room short (63 places a table, drawers one deep, 15.7 MB before the UEFI start, no room reused) and
three ways out. No code changed.
- [ ] **v3.3.01** **The build of v3.3.00 stopped on the owner's PC: "no free place for diskmap - the cabinet and every drawer are full"
(2 December 2026).** The object `letters` took the last place of the drawer `system`, where the map of the disk goes
after it. Now the letters and the two looks of iOS have a drawer of their own, `visuals` (made as `guestos` and
`example` are). The looks are style objects made by the build from assets/looks/theme_ios.css and theme_iosday.css
(as pages they would have become pages, not styles). *Found on the way*: there is no object `theme` in the cabinet at
all - the first start's Setup makes it; Setup now puts iOS on before anything is picked, and offers iOS and iOS day
first (pages/Theme.asmo is back as it was - an old copy no table speaks of). *Built here to a throwaway image (a
passphrase made for the trial only, then deleted - nothing of it kept)*: the build ends well, the letters in
`visuals` at sector 17776, the map of the disk at sector 32740. **The room**: the cabinet now ends 28 sectors before
the UEFI start (32768) - the open question of moving the UEFI start further out is near (the letters are 160 KB).
- [ ] **v3.3.00** **The look of NinuxOS Mobile on the desk - step 1: smooth letters, the iOS looks, the Bulgarian frame (2 December
2026; the owner: "updating the visuals of desktop and desk2 and all the system appearance to the standards of the
mobile version as iOS spirit and feel ... same font and same structure for windows ... close, enclose and enlarge to
stay with colors White Green Red - it is a nationality pride thing for Bulgaria"; "work your way through the list
uninterrupted; if there is a choice, consider both as option 1, option 2").**
*The letters*: a new object `letters` (system drawer; tools/smooth_letters.py makes assets/letters/letters.bin from
the open fonts in assets/fonts - Inter, JetBrains Mono): five faces of smooth letters, a byte of how solid each dot
is - face 0 JetBrains Mono in the kernel's own cell (8 x 16: every program keeps its columns, nothing moves), 1 Inter
15 px (the words of an interface), 2 Inter SemiBold 15 (titles), 3 Inter Light 28 (big), 4 Inter 12 (small); the
letters of Windows-1251 (Bulgarian, Russian) and the Spanish places of tools/lang.py. **text() of every program draws
with face 0** (pyton/platform_ninux.inc), **text_ui(x, y, text, colour, face) -> width** and **text_ui_w(text, face)**
are new functions of PyTon (pyton/ninux_system.inc): a letter is tinted once per colour and kept, then drawn as one
picture mixed with what is under it (+0x20, way 2) - kept, because the multiplexer draws a window's notes later from
where the picture lies. **Option 1 / option 2**: Settings > Screen > Letters: Smooth (the default) or Classic (the
kernel's own; the object `letters_way` says which; no object `letters` is classic too).
*The frame*: the kernel's window (api_window) in the colours of iOS at night - rim #3A3A3C, body #1C1C1E, bar
#2C2C2E - and its three buttons **white (enclose), green #00966E (enlarge), red #D62612 (close): the flag of
Bulgaria**, where they always were (their clicks unchanged); the title in Inter SemiBold over the kernel's (sys_window).
**Option 1 / option 2**: the frame dark (iOS) or light (iOS day: the object `frame_look` says "light"; the whole frame
drawn light over the kernel's, the white button with a rim).
*The looks*: theme_ios (dark) and theme_iosday (light) - the colours of iOS by role, green and red of the flag for
"on" and "bad"; **iOS is the look by default now** (the object `theme`); Glass, Night, Day, Ocean are still there.
Settings > Screen: iOS, iOS day, Glass, Night, Day, Ocean; Letters: Smooth, Classic.
*Desk2*: the icons' names, the taskbar's programs, its message, the menus and the notices in Inter (text_ui).
*Seen here, not in the system*: tools/look_preview.py draws the new look the way the system draws it (the kernel's
geometry, the same letters) - build/work/look_v33.png. Both assemblers give the same bytes for the programs.
*Left for the next steps (new tasks)*: T147 the programs that still have colours of their own, so that iOS day turns
them light too; T148 the buttons on the right (option 2 - the kernel's clicks must move with them); T149 the scale for
1920 x 1080 (option 1 x1.25, option 2 x1.5); T150 windows that feel like iOS - shadows, slides, bounce (the multiplexer
already gives every window a surface of its own); T151 the page as the one unit of the mobile and the desk (symbiosis).
- [ ] **v3.2.74** **T125: how to get NinuxOS Mobile onto the phone, written out step by step (1 December 2026; the owner:
"need better instructions ... the blue light was glowing, while now it just blinks once when I remove the battery, put it
back, hold Search and plug the cable").** docs/XPERIA_PLAY.md: a new first part, "Step by step": the two ways (the
constructor booted, then phone sent over the cable - the way already proven; or the one image with phone inside), each
key, each light and each command in order, and what a single blue blink means and what to do about it (the key released
too soon, a USB 3 port, a flat battery after many NinuxOS starts - NinuxOS does not charge it yet).
- [ ] **v3.2.73** **T125: NinuxOS Mobile - the phone's own interface on the Xperia PLAY, after the owner's mockup (1 December
2026; the owner: "deepseek mockup ... as I see it actually is a healthy backbone for starting, whole OS interfaces already
done, only functional ASMO objects missing ... expect it perfected ... make it at least use the screen properly with
calibrations and at first just load a functional carry of the mockup, then we progress").** pyton/examples/carry/phone.py
(a construct, 60 KB, A32): the mockup's interface drawn by NinuxOS itself on the framebuffer of Sony's kernel - a lock
screen (the time, the date, battery and system widgets, a notice, swipe up or Start), a home screen (12 apps in a grid with
gradient icons, the dock, a search bar, page dots, the home bar; a wallpaper of gradients drawn once), an app's own view
with the way back, the control centre (tap the right of the status bar: airplane / Wi-Fi / Bluetooth / cellular, the
brightness slider) and the notifications (the left). Real already: the clock (the phone's own, the time zone in
Settings), the battery (sysfs), the brightness (the backlight), Settings (the switches, the time zone, CALIBRATE TOUCH -
the two crosses again, the kernel's version), Clock and a working Calculator; the other apps are their shape, waiting
for their ASMO objects. The touch is calibrated as shell.py's (/cal; asked at the first start). Keys: Home, Back (on the
lock screen: back to the constructor), Start. The names are NinuxOS's (NET, not Safari). build/carry/ninux_phone.img:
the kernel + the constructor + phone as its first construct. The soft division of PyTon now rounds down for negative
numbers too (a tap above or left of a calibration corner was wrong). Seen under qemu-arm with a simulated screen and
touch; not yet on the phone.
- [ ] **v3.2.72** **T140: the machine's disk must not start by itself (1 December 2026; the owner, v3.2.71 on the Y520: "i
expected to encrypt the disk and be able to run only with pendrive ... ssd however ran fine the OS without pendrive").**
`key place` moved only the data; the SSD still held a NinuxOS system installed on it before, so the machine started
from it without the key. Now `key disks` says of every disk (not the one the system runs from) whether it HAS A NINUXOS
SYSTEM (the table of a cabinet at its sector 481); `key place N GO` refuses such a disk; **`key place N ERASE`** wipes the
system off it first - its first 80 MB and its last 33 MB, where `install` and `update` put it - and then places the data;
with the data on a disk already, ERASE only wipes the system off disk N and keeps the data where it is. Seen in QEMU: a
disk holding a whole system: GO refused, ERASE wiped and placed (sectors 0, 1, 481, the tail zero; the head there);
that disk alone then starts nothing; a disk with the data AND a system written back in front of it: ERASE wiped the
system, the data's head untouched.
- [ ] **v3.2.71** **T140, step 2: the data on the machine's own disk; master and guest mode (1 December 2026; the owner: "it
doesn't have windows, the goal is to have 1 OS ... you use the pendrive as engine start, the engine however is the stick +
hardware, data on hdd ssd is waiting for proper key for master mode or can run in guest mode").** kernel/Key.kasm:
`key disks` lists the machine's disks (number, MB, name; which one the system runs from; which holds the data);
`key place N GO` (the data locked and open) copies the place as it is - still hidden - onto disk N, 2048 sectors in
(the first MB is left alone), its head last, marked 'DATA' and read back; then the stick's place is wiped - the stick
keeps only its key. At every start the disks are looked at first: a volume found IS the data. This stick and its PIN
(`key open`) open it - MASTER mode; without them it stays noise and programs get the stick's own place - GUEST mode;
`key` says which. Another stick: `key recover` with the code and a new PIN binds the machine's data to it. Seen in QEMU
(the stick as IDE, a 64 MB disk on AHCI as the machine's): key make, key place 0 GO, the head and a sector of the disk
opened by an independent reckoning from the recovery code (zeros), the stick's head wiped; a restart: GUEST, key open:
MASTER; a second, new stick with the same disk: GUEST, "NOT this one", its key open refused, key recover with the code:
MASTER, bound to the new stick. **Left of T140**: the volume as big as the disk (Base still has 16 MB - its size is the
engine's: basedisk / the tables), guest keys signed by the master key (c), programs installed onto the key (d), a secure
element / NFC (e), ID / place (f), a seal per sector (XTS or a MAC).
- [ ] **v3.2.70** **T137 again: deskoff is a desktop, not the kernel's shell (1 December 2026; the owner: "deskoff is NOT
KERNEL SHELL as it's dangerous, it's just desktop that's black and essentially CMD program but in full screen, so we lift
from the basement where kernel can be hurt from script itself ... just simply run my_pyton_script.ptn ... as with any
script that you can run on cmd in windows; that's also the goal of CMD in desktop mode").** **Deskoff** (apps/Deskoff.asmo,
a PyTon program in ring 3, at the top of the cabinet): its META says type desktop (so the kernel runs it under the
multiplexer as task 0, its socket `run`: the whole screen, black) and kind app (so Desk2 shows its icon - Desk2's
_collect takes such desktops too - and opens it in a window by its socket `open`: the same console, ESC closes).
Its commands: `run NAME` (the program takes the screen until it ends; `NAME.ptn` and a bare `NAME` work too), `start
NAME` (in a window beside - it goes on while the console is used: the background T137 asked for), `tasks`, `kill NAME`,
`sys LINE` (a word of the system - guest start, guest status, key, cores ... - carried out by the kernel for a program of
the system through shell_ask, what it says shown), `ls`, `cls`, `echo`, `wait N`, `autorun`, `keep run NAME` (again
whenever it ends, ESC in the two seconds stops it), `exit`; Up repeats. At its start it runs the lines of the text
`autorun` (first line on / off) - its own commands, not the kernel's. The kernel (kernel/Deskoff.kasm) only chooses now:
`deskoff` alone starts the console desktop, `deskoff on / off` makes it the desktop of the start instead of Desk2,
`deskoff add LINE / clear / show` keep the text autorun. Seen in QEMU: the console desktop, autorun's `echo` and
`sys guest status` (its answer shown), `unlock.ptn` run and back, `start gpu3d` in a window beside while the console
takes the keys, `tasks`, `sys key`. **The cabinet is full**: the top, every drawer; one more object fits only where
one goes - T139 (the bakery: the runtime every program carries, kept once) is now what makes room.
- [ ] **v3.2.69** **T137: deskoff, the console mode that runs scripts at the start (1 December 2026).** kernel/Deskoff.kasm,
the shell's word `deskoff`. The "bat-like file" is the text object `deskoff`: its first line `on` or `off`, then lines of
the shell. On: the start does not go to the desk - it says "deskoff: the console mode", waits a second (ESC: not run, the
way out if a line goes wrong) and carries the lines out in order, as if typed; then the console stays (the Windows key
twice: the desk). A line `keep LINE` is started again whenever it ends (two seconds between; ESC in them stops the
keeping) - a bot that must always run. `deskoff` shows it; `deskoff on / off`, `deskoff add LINE`, `deskoff clear`,
`deskoff run` (now); the file can be written in Npad too. With `guest start` among the lines the GPU runs beside it on
its own core. Seen in QEMU: lines added, `deskoff on`, a restart ran `key`, `guest status`, `keep run unlock` - Unlock
closed and started again, ESC in the two seconds ended the keeping, `deskoff off`. **Not yet** (T137 asks for it):
programs kept running in the background while the console is used (the multiplexer runs only under the desk - a console
desk under the multiplexer, or programs on the other cores as the guest is), and Python packages as portware (`import`).
- [ ] **v3.2.68** **T140, step 1: the data locked to the key (1 December 2026).** kernel/Key.kasm, the shell's word `key`.
The database's own place (BASE_SIZE sectors - what Base and every program keep there) is hidden sector by sector (block
b of sector s: SHA-256(data key | s | b)) by a data key that is kept only wrapped: by THIS STICK's own secret (netkey)
together with a PIN, and by a RECOVERY CODE (20 letters, shown once at `key make` - for paper). The wrapping: SHA-256 a
hundred thousand times over (label | salt | the stick's secret | the PIN) or (label | salt | the code). The head of the
volume is the place's last sector ('NXKEY1': the salt, both wrapped keys and their checks, the stick it is bound to).
`key` says not locked / locked / open and whether it is bound to this stick; `key make` (a PIN twice, every sector
hidden, the code shown); `key open` (the PIN; open until the power goes); `key close`; `key recover` (the code, then a
new PIN: bound to THIS stick - a new stick or a forgotten PIN). While locked, base_read / base_write give programs
nothing; open, they read and write as before (New.kasm, base_service -> key_base_io). Seen in QEMU: make (a marker
written before into sector 5 was hidden on the disk - and opened again by an independent Python reckoning from the
recovery code: "NINUX MARKER 1234", the empty sectors open to zeros), close, a wrong PIN refused, the right one opens,
recover with the code and a new PIN, open with the new PIN; after a restart the data is locked. Found on the way:
ob_find changes r8; cpuid changes rbx (that one wrote into the page tables). **Step 2, with the owner's word** (it
writes onto the machine's own disk): the same volume on the internal disk of the machine instead of the stick - which
disk, which part of it (nothing of Windows touched), the driver for it (the Y520's SATA / NVMe); then guest keys (c),
programs installed onto the key (d), a secure element / NFC (e), ID / place (f). Weak spots to know: the stream has no
seal per sector yet (XTS or a MAC to come); a copied stick with a watched PIN opens the data - a secure element ends that.
- [ ] **v3.2.67** **T130 + T138: Auth at the level of the system, and the verification sockets (1 December 2026; the owner:
"t130 and t138 then t140 and t137 work on all of them").** *The vault* (kernel/Vault.kasm, +0x118 number 0x22): the Auth of
every object - its login, password, API key, secret, serial ... - kept by the kernel in the object `vault` (type data,
not on the desk), hidden by a stream of SHA-256 and sealed (SHA-256 of key | entries | key) with a key made from this
machine's own secret key (`netkey`): the vault of one machine opens on no other. A program reads only its OWN fields
(`auth_get(field)`: the kernel knows who asks - this_object, the object whose code runs); changing them is for programs
of the system only (the Sentinel's list) and asks the administrator's password, checked by the kernel as admin_ask does
(none set yet: none asked). Why not inside the object's bytes (T138): every object is signed, a secret written into it
would break its signature and a copy of it would carry the secret away - beside it, by its name, it is the object's
own all the same. *The verification sockets*: an object names the fields it wants in its META (`auth: serial` or
`auth: api_key, secret`); Desk2's right button has "Auth ..." - the fields, set or not, Enter types one (password and
secret shown as stars), Tab takes it from a text object (a licence file), Del empties it, then the administrator's
password; at once the desk calls the object's socket `verify`, and shows what it says (verified / NOT valid); the
machine's identity is shown for the maker. Also `auth_machine()` (the machine's public key, 64 hex) and
`auth_verify(message, signature, public key)` (Ed25519, the kernel's own). *Unlock* (apps/Unlock.asmo, arcades): a demo
until a serial signed for THIS machine is in its Auth - tools/serial.py MACHINE makes one with the demo maker's key.
Seen in QEMU: the demo; the serial typed into Auth -> "verified"; a wrong administrator password refused; a serial made
for another machine "NOT valid"; the full version - and again after a restart of the same disk (the vault read back and
its seal checked). Found on the way: api_ob_save refuses a name lying in the kernel's own memory (below 2 MB), so the
object guest_log was never really kept - mended (the name copied into the object's room).
- [ ] **v3.2.66** **Models kept on the card, and MarsCraft begun on them (1 December 2026; the owner: "tested it works ...
gpu3d works ... what next?" - "ok go").** nxgpu keeps models from one request to the next: MODEL id (up to 64, each a
vertex buffer on the card), DRAW id, FREE id; a free eye, VIEW x y z yaw pitch (a first-person camera); FOG colour near
far (in the shader). Its head says how many models it keeps and a number taken at its start (+0x118 0x21, what 4:
`gpu_started`) - a new one means the models are gone. pyton/gpu.ptn: `g3_model`, `g3_show`, `g3_free`, `g3_view`,
`g3_fog`, `g3_start`. **MarsCraft (T102) is begun** (apps/MarsCraft.asmo; out of the drawer planned, into arcades): a
piece of Mars 48 x 48 columns of blocks - hills of value noise, a crater in the middle, the colours of Mars by height -
built in PyTon into nine models of 16 x 16 columns sent once (three a frame); then every frame is about 30 numbers
(the eye, nine DRAWs), the butterscotch sky and its dust as fog. Arrows walk and turn (a wall higher than the eye stops
you), Q / A look up and down, space digs the block ahead, B builds one - only that model is made and sent again. What
MarsCraft is to become stays the owner's to say. Tried here: nxgpu on llvmpipe drew the world and kept its models (the
second frame drew the same from 31 numbers); in QEMU MarsCraft ran against a stand-in servant and the commands found in
the guest's memory were right (CLEAR, FOG, VIEW 24.5 9 33.5 0 -12, DRAW 0 .. 8).
- [ ] **v3.2.65** **The GPU for NinuxOS's programs: the `gpu` library (1 December 2026; the owner: "all tested in 64 version
all works we continue ... keep with gpu step as intended").** `guest start` now tells the guest "nxserve" and its init
(tools/guest/init, now also in the guest area so it overrides the kernel's own) runs **nxgpu** (tools/guest/nxgl/nxgpu.c)
instead of the cube test: it watches the 16 MB at guest-physical 0x1F000000 - a head ('NXGP', ask, done, the size), the
commands 4 KB on, the picture 4 MB on - draws each request on the card (EGL / GBM / GLES2 into a framebuffer object, up
to 1600 x 1200) and reads it back. The commands: CLEAR, CAMERA, TURN, MOVE, TRIS, CUBE (16.16 numbers). The kernel
carries both ways: +0x118 number 0x21 (kernel/GuestCore.kasm, gpu_service: the state, the commands in, the picture out
into the program's own picture - flipped and turned to 0x00RRGGBB -, the renderer's name). PyTon: `gpu_state`,
`gpu_send`, `gpu_frame`, `gpu_name` (pyton/ninux_system.inc) and the library **pyton/gpu.ptn** (`g3_scene`, `g3_camera`,
`g3_turn`, `g3_move`, `g3_cube`, `g3_tri`, `g3_draw`, `g3_ready`, `g3_name`). **Gpu3d** (apps/Gpu3d.asmo, the drawer
arcades): a floor and five turning cubes built in PyTon, drawn by the GTX 1050 Ti, shown twice as big, the frames a
second at the bottom. Also: `picture_show` from a program run in the shell (no multiplexer) now draws straight onto the
screen (New.kasm, picture_direct) - before it drew nothing there. Tried here: nxgpu on Mesa's llvmpipe with a file for
the memory (the scene of Gpu3d drawn right); the whole road kernel -> other core -> picture in QEMU with a stand-in for
the servant. On the Y520: `guest start`, wait for "nxgpu: ready" (guest status), then `run gpu3d` or Gpu3d from arcades.
- [ ] **v3.2.64** **The guest on a core of its own (1 December 2026; the owner: "it's running cube more than once what's next
it's working lets go").** `guest start` makes the guest's memory on the first core (the kernel, the initrd, the guest
area read from the stick), then the first free core of the others takes it (Kernel.kasm, the loop of the cores: gc_go;
kernel/GuestCore.kasm, gc_take): VT-x on that core, the card's MSI sent to that core, the VMX-preemption timer for an exit
every millisecond (that core has no clock of its own). The shell is free at once; the cube's frames are still drawn at the
top right. `guest status` says running or ended, the exits, frames, the card's interrupts, lines - and the last 12 lines
of the log; once ended it keeps guest_log. `guest stop` ends it. On that core nothing is printed: what the host would say
goes into the guest's log (gx_print and the others). A core without a TSS gets one made up for VT-x. `guest linux` is
as before (ESC). Tried here in QEMU with 4 cores (no VT-x there): the hand-over to core 3, status, the log. Next: the
`gpu` library for PyTon programs (a ring of commands and frames shared with a render daemon in the guest).
- [ ] **v3.2.63** **T141: the card fresh for every run (1 December 2026; the owner: "ok go").** A second `guest linux` in the
same start did not repeat the cube: the guest's nouveau leaves the card as it left it at poweroff, and the next one did not
take it again (a restart did - the firmware resets it). Now (kernel/GuestGpu.kasm, gg_reset): the first run after a start
takes the card as the firmware left it and keeps its config (0x00 - 0x3F); every later one resets it first - a secondary
bus reset by the PCI Express port above it (bridge control bit 6: 2 ms on, then 300 ms, then until it answers, a second at
most) - and puts back its config as the firmware made it (BARs, ROM, cache line, interrupt line, command). nouveau then
starts it from the VBIOS (gpu_initrd) as from cold.
- [ ] **v3.2.62** **The GPU path: the frames reach NinuxOS's screen (30 November 2026).** Why the cube was not seen: the guest's
kernel had no CONFIG_X86_IOPL_IOPERM (tinyconfig leaves it out), so nxgl's iopl(3) was refused and it never said "a frame is
there" on port 0xEC - it drew and read back all the same. The kernel built with it; nxgl now says whether NinuxOS is told.
**Seen working on the Y520 by the owner, first time: the cube on NinuxOS's screen - drawn by the GTX 1050 Ti in the guest
(hardware acceleration).** But a second `guest linux` in the same start does not repeat it (a restart does): the card is
left as nouveau left it at poweroff - to mend (T141: reset the card between runs).
- [ ] **v3.2.61** **The GPU path, step 5b: the 3D test (30 November 2026).** Mesa 25.2.8 built here from Ubuntu's source with
only what nouveau needs (gallium nouveau, EGL, GBM, GLES 2; no LLVM): 23 MB; with glibc, libstdc++, zlib, zstd, libdrm and
the test nxgl (tools/guest/nxgl/nxgl.c, build.sh) a cpio packed with xz, 7.0 MB: assets/guest/guestfs.cpio.xz. The cabinet
has no room for it: tools/build_disk.py puts it in the stick's free stretch behind the UEFI volume - the guest area, sector
0xB800 ('NXGUEST1', its length, its SHA-256, then the bytes; its own line in the table of partitions, type 0xDA, and in the
disk's map; the UEFI line measured by its own volume now). `guest linux`: 512 MB; the guest area read in (disk_io) to
144 MB and given with the VBIOS as one initrd (Linux unpacks one archive after the other); the last 16 MB of its memory
not RAM to Linux: nxgl draws a turning cube on the GPU (EGL on GBM, renderD128, a framebuffer object 640 x 480), reads each
frame back into that place (/dev/mem) and says so with an OUT to port 0xEC: NinuxOS puts it on its screen, top right, the
right way up. At the end nxgl says GL_RENDERER, the frames, the frames a second. printk.devkmsg=on: the guest's lines all
come. Seen in QEMU: the disk's map whole with the guest area, the area read in (6 968 900 bytes); the guest with both
archives in QEMU: vbios.rom and nxgl there, nxgl runs (no GPU there: "no DRM device"). **Seen on the Y520 by the owner**:
nxgl drew 2016 frames in 12 s - 168 frames a second, each read back - on the GTX 1050 Ti; but no cube on the screen.
- [ ] **v3.2.60** **The GPU path, step 5a: the card's firmware in the guest (30 November 2026; the owner: "can we run an
accelerated test now").** On Pascal nouveau turns the graphics engine on only with NVIDIA's signed firmware (ACR, GR, SEC2,
NVDEC's scrubber): nvidia/gp107 from Ubuntu's linux-firmware-nvidia-graphics, unpacked (376 KB), inside the guest's
initramfs (/lib/firmware/nvidia/gp107; build.sh fetches it). The init says at the end what nouveau said (its last 25 lines
of nouveau / drm) and the DRM devices. Step 5b (next): a 3D test - Mesa's nouveau driver and a small EGL program in the
guest that draws and hands the picture to NinuxOS; it needs a place on the stick past the cabinet (Mesa is tens of MB).
**Seen on the Y520**: PCI 00:01.0 10de:1c8c driver nouveau, DRM card0 and renderD128, 839 interrupts given (the card's: 9),
poweroff clean. (nouveau's own lines did not come: /dev/kmsg lets only ten lines a burst through - mended in v3.2.61.)
- [ ] **v3.2.59** **The GPU path: the card's last interrupt (30 November 2026).** The Y520 with v3.2.58: the guest ran through
to its poweroff (R14 0xFEE1DEAD, Linux's reboot magic) - and then NinuxOS stopped: a general protection fault at vmx_out+8,
error 0x75B = the IDT's entry 0xEB: the card had sent an MSI (so its driver had turned them on) that waited in the LAPIC
while interrupts were off; the card's MSI was turned off and our handler taken out of the IDT, and when popfq turned
interrupts on it came to an empty gate. Now, the card's MSI off, interrupts are let in a moment while the handler is still
there; then the handler goes. **Seen on the Y520 by the owner**: runs to the end with no error, guest_log kept.
- [ ] **v3.2.58** **The GPU path: the guest's timer on before its first worker (30 November 2026).** The guest's Linux is built
SMP now (CONFIG_SMP, NR_CPUS 4; one processor in the MP table): with an MP table its LAPIC timer (the TSC deadline) is put
on in smp_prepare_cpus(), the first thing kernel_init does - before workqueue_init() and its sleep of one tick. The numbers
of the tasks' walk are made from each build: tools/guest/guest_syms.py -> kernel/GuestSyms.kasm (and System.map); build.sh
runs it. The guest's kernel packed with xz (3.10 MB, was 3.64 with gzip: the SMP one no longer fit its place in the cabinet
and went past 0x8000, where the UEFI start lies). Seen in QEMU: the timer put on at smp_prepare_cpus (QEMU's TCG has no
TSC deadline, so there it fails). *To do*: the cabinet ends at sector ~31 900 of 32 768 - the guest's larger things (NVIDIA's
driver, its firmware) need a place of their own on the stick, past the UEFI start.
- [ ] **v3.2.57** **The GPU path: the guest's tasks read out of its memory (30 November 2026).** At the end of `guest linux`
NinuxOS walks the guest's own page tables (its CR3) and its list of tasks (init_task, tasks, __state, comm, thread.sp - the
numbers of this build of the guest's kernel; tools/guest/System.map kept beside it) and says, for each task, its name, its
state and the kernel's code addresses on its stack - looked up in System.map, they say who waits and on what. The walk
checked here on a memory image of the same kernel in QEMU: swapper in rest_init, kthreadd, the kworkers, ksoftirqd ...
**Seen on the Y520**: pid 1 in create_worker -> wait_task_inactive -> schedule_hrtimeout_range_clock - it waits one tick for
the new kworker to go off the processor, on an hrtimer, and there is no timer yet: a UP kernel puts the LAPIC timer on only
in up_late_init(), after that.
- [ ] **v3.2.56** **The GPU path: the guest's time goes (30 November 2026).** Why it stood still (Linux 6.12, apic_needs_pit()):
with neither an MP table nor ACPI ("virtual wire, no configuration") and with no ARAT in CPUID leaf 6, Linux takes the
PIT for its clock - and this machine has no PIT: its jiffies never went on, the first task that slept slept for good, the
processor went idle for ever. QEMU's firmware gives an MP table and its processor ARAT, so there it went on. Now the guest
is given an MP table at 0xF0000 (spec 1.4: one processor, x2APIC 0, the boot one; one PCI bus; the checksums made when it
is put in) and leaf 6 says ARAT: Linux takes the path of any PC - no PIT, the x2APIC's TSC deadline. **Seen on the Y520**:
"symmetric I/O mode", no PIT - but idle again at the same place (before up_late_init puts the timer on).
- [ ] **v3.2.55** **The GPU path: when the guest stops, it says what it was doing (30 November 2026).** At every end (ESC,
poweroff, an exit not expected) NinuxOS shows, while the VMCS is still there: the last 15 lines the guest wrote; its exits,
all and by reason; the interrupts given to it, the card's, the MSRs not known; its timer (LVT, the deadline: how far, or
passed); where it was (RIP), its RFLAGS, the vectors waiting. One photograph says why it stood still. **Seen on the Y520**:
the guest in default_idle (one HLT, interrupts on), its LVT as at power-on, no deadline, 0 interrupts given.
- [ ] **v3.2.54** **The GPU path: the guest's Oops mended (30 November 2026).** The Y520 with v3.2.53: the card handed over
(bus 1 -> 00:01.0, its BARs, VT-d on the unit at FED91000, 4 levels), then the guest's Linux: BUG, a page fault at
ffffffffff7fd030 in native_apic_mem_read - init_bsp_APIC() reads the APIC through memory before Linux has put on its
x2APIC driver (no MP table, no MADT: the case of no machine but ours). The guest's Linux patched (tools/guest/patches/
0001-x2apic-no-mp-table.patch, build.sh applies it). The guest's interrupts now wait in a list of 256 vectors and are given
highest first: the timer, the card, and what the guest sends itself (ICR to itself, SELF IPI - printk's irq_work). The
keyboard is asked for ESC ten times a second (was a thousand: asking USB is slow - the guest ran at a crawl). After a Call
Trace the 24 lines that follow are shown too. **Seen on the Y520**: no Oops, the speed right (0.009 s where it was 16 s);
after "Failed to register legacy timer interrupt" (no PIC - expected) the guest stood still.
- [ ] **v3.2.53** **The GPU path: the guest's log (30 November 2026; the owner: "too much prints, can't see nouveau").**
What the guest writes is kept whole as the object guest_log (text: Npad / Reader show it, 1 MB at most); the screen shows
only the lines that matter (NinuxOS, nouveau, [drm], PCI, firmware, error, fail, panic, BUG, Oops, Call Trace, RIP:,
Linux version) and a dot for every 20 lines that are not. **Seen on the Y520**: the card handed over, the guest's Oops seen.
- [ ] **v3.2.52** **The GPU path, step 4b / 4c: the card handed to the guest, nouveau (30 November 2026; the owner: nouveau
first, then speed).** kernel/GuestGpu.kasm: the NVIDIA card found, its BARs measured (decoding off a moment) and mapped into
the guest at the same addresses (EPT, uncached), its I/O ports passed; VT-d on the unit that guards every other device -
every device passes through as before, the card's DMA turned into the guest's memory (2 MB pages, its own domain); the
guest's PCI: 00:00.0 a made-up i440FX host bridge, 00:01.0 the card (config space on the real card, but the BARs shown
and never moved, no ROM, and the MSI: the guest's kept here, the card sends vector 0xEB to NinuxOS, whose handler marks
it, and the guest is given its own vector). The guest: 256 MB; Linux with MSI, DRM and nouveau built in; `guest vbios`
also makes gpu_initrd (a cpio: /lib/firmware/vbios.rom), given as the initrd; nouveau.config=NvBios=vbios.rom. The init
lists the PCI devices with their drivers. Mended: the init's lines were lost (/dev/kmsg before /dev was there). At the end
the card's MSI off, the IOMMU off, the IDT as it was. The new code checked against NASM byte for byte (but the jumps).
- [ ] **v3.2.51** **The GPU path, step 4a: the card's VBIOS (30 November 2026).** On a laptop with two graphics the NVIDIA
card's firmware is handed out by ACPI (_ROM of its device), and the guest has no ACPI: `guest vbios` (the object acpi)
finds the devices with _ROM, reads 4 KB at a time, takes the one that begins 55 AA, measures its images (PCIR: length,
the last one) and keeps it as the object gpu_vbios - for the guest's driver. Seen in QEMU (no _ROM there: said so).
**Seen working on the Y520 by the owner**: \_SB_.PCI0.PEG0.PEGP._ROM, 167 936 bytes, 55 AA, "IBM VGA Compatible".
- [ ] **v3.2.50** **The GPU path, step 3: Linux as the guest (30 November 2026).** `guest linux` (kernel/GuestLinux.kasm):
the object guestlinux (assets/guest/bzImage - Linux 6.12, busybox inside; tools/guest/build.sh, linux.config, init; in the
drawer guestos) put into 128 MB of its own and started in 64 bits by Linux's boot protocol (boot_params, e820, the command
line, a GDT, 1 GB pages). The guest's machine: 128 MB by EPT; CPUID with VT-x / XSAVE / AVX / MTRR / the PMU hidden and an
x2APIC with the TSC-deadline timer shown; the x2APIC's MSRs answered (the timer given as an interrupt when due, also
one-shot and periodic); COM1 a 16550 whose letters are printed in the shell; every other port nothing; the syscall MSRs
passed through and put back; the host's interrupts exit and are served. ESC stops it; Linux's poweroff ends it. The guest
says through the kernel's log (the tty needs an interrupt controller - next). tools/build_disk.py: a packed kernel is
measured once packed (the plain one is 248 KB now). Seen in QEMU: the object, 128 MB, the kernel put in (no VT-x there).
**Seen working on the Y520 by the owner**: Linux boots as NinuxOS's guest, its init says what it is, the ticks go, poweroff.
- [ ] **v3.2.49** **The GPU path, step 2: VT-x on, the first guest (30 November 2026).** The Y520 with the BIOS on 'discrete':
GTX 1050 Ti (10DE:1C8C) at PCI 1.0.0, 3D only, the Intel HD 630 drawing the screen - `guest` says YES. `guest test`
(kernel/Guest.kasm): IA32_FEATURE_CONTROL, CR0 / CR4 as VMX wants them, VMXON, a VMCS (the host as it is; a real-mode
guest, unrestricted, 8 KB of memory by EPT), VMLAUNCH; the guest (tools/guest/hello16.asm) writes a line to port 0xE9 -
each OUT an exit the host prints - asks CPUID 0x4E494E58 and the host answers "NinuxOS host", stops with HLT; VMXOFF.
Each step says what failed (VMX's error number, the exit's reason). Seen in QEMU (no VT-x: said so); Bochs too slow to wait for.
**Seen working on the Y520 by the owner, first time**: VMXON, VMLAUNCH, the guest's line and "NinuxOS host", HLT after 93
exits, VMXOFF, the shell on.
- [ ] **v3.2.48** **The GPU path, step 1b: where is the NVIDIA card (30 November 2026).** The Y520 answered v3.2.47: i5-7300HQ,
VT-x on, EPT (4-level, write-back, 2 MB and 1 GB pages), VPID, unrestricted guest; IOMMU with two units (one for the
Intel graphics, one for every other device), two memory ranges kept back; Intel HD 630 at 0.2.0 - but no NVIDIA card on
the bus and no empty port. `guest` now says, when no NVIDIA card answers: the host bridge's DEVEN (is the port 0.1.0
hidden), every device of bus 0 with the buses behind each bridge, and the ACPI device of the port 0.1.0 with what can
power the card (_PS0 / _PR0 / _ON / _DSM ...) - only read, nothing switched on.
- [ ] **v3.2.47** **The GPU path, step 1 (30 November 2026; the owner: batch 4 set aside, the GPU first).** The plan:
docs/GPU_PATH.md - NinuxOS the host, a small Linux the guest that drives the NVIDIA card and hands back the frames.
`guest` (the object acpi; apps/Acpi.asmo): VT-x and whether the BIOS locked it, EPT / VPID / unrestricted guest, the
IOMMU (DMAR: units, what each guards, memory kept back), the graphics on the PCI bus, a port with nothing behind it;
kept in the object gpu_check. Kernel (New.kasm): hw services 30 cpuid, 31 the VT-x registers, 32 an ACPI table by
name. Seen in QEMU (AMD and Intel processors, with and without an IOMMU).
- [ ] **v3.2.46** **The TODO run, batch 4: programs (30 November 2026) - seen working on the Y520 by the owner.** *Npad* (T49; apps/Npad.asmo) nearer to Notepad++: line
numbers, colours for code, Ctrl+F find, Ctrl+H replace (all), Ctrl+G go to a line, Ctrl+Z undo, Ln / Col in the status line.
*Explorer* (T50; apps/Explorer.asmo): the cabinet walked as folders - drawers first, Enter goes in, Backspace / Alt+Left back,
Alt+Right forward, Alt+Up to the top; Enter on a program starts it, on a document opens it in Reader, on a text in Npad.
Reader opens the document it is asked to (`reader_open`). Seen in QEMU: find / replace / undo in Npad; Explorer -> Reader
with welcome.pdf on the desk.
- [ ] **v3.2.45** **The TODO run, batch 3: the formats (30 November 2026) - seen working on the Y520 by the owner.** *Zipper* (T46; apps/Zipper.asmo): the ZIP archives of the
cabinet - what is in one, one file or all unpacked into objects of their own (typed by the file's ending, `file:` its
name); the person's own objects marked and packed into a new archive (stored). *Reader* (T53, T54; apps/Reader.asmo): the
text of PDF, .docx, .odt and of .txt / .md / .csv / .json (laid out) / .xml objects, wrapped to the window, scrolled.
*pyton/packed.ptn*: crc32, zip_write, pdf_text (the streams unpacked, Tj / TJ / ' / " read, a big step back in a TJ a space),
office_text. *PyTon*: str.rfind (prelude.py). *The runtime*: save_object keeps the DATA's own length - a text with zeros in
it (an archive, a picture) is no longer cut at its first zero (ninux_system.inc). *The build*: every file of assets/samples
an object in the new drawer `example` (welcome.pdf, letter.docx, notes.odt, archive.zip, readme.md; a name taken gets its
ending: archive_zip, readme_md) - `samples` stays empty, the drawers are made from it. *T17*: the owner keeps the lines of the
start, no loading screen. Seen in QEMU: Zipper unpacks archive_zip's three files; Reader shows the PDF (two pages), the
.docx, the .md and the unpacked .json laid out. Left: T47 (Zipper in the taskbar's menu - the drawer system is full), PDFs
whose fonts keep letters their own way (CID), pictures in documents; packing with deflate (stored only for now).
- [ ] **v3.2.44** **The TODO run, batch 2 part 1: T05 / T106 for seven more programs (30 November 2026).** Dock, Socials, Reach, Basetry, Pages,
Codex and Airxonix ask how big their window is (so the kernel lets it be pulled by its corner and made whole by a double
click) and lay themselves out again when poll() says 3: Codex and Files-like lists take more rows, Pages lays its page out
anew for the width, Airxonix keeps its field in the middle; each keeps its first size as the least. Seen in QEMU: Codex,
Pages and Dock made whole by a double click on their bar. Left of T05/T106: the programs v2.9.59 came with that the new
py2asm does not compile yet (Calc, Chronos, Mail, Notepad ...: their old objects cannot ask), Interfacer (its canvas is the
page's own size), Doom (its picture has one size), and the outline while a corner is held.
- [ ] **v3.2.43** **The TODO run, batch 1 (30 November 2026; the owner: "go from most trivial to complicated, bulk jobs first"; QEMU allowed for the
whole run).** *T33 Airxonix*: the game written (apps/Airxonix.asmo) - land, sea, a line drawn, closed lines fill every part
of the sea no ball is in (a flood from each ball), a ball on the line costs a life, 75 % for the next level with a ball more;
its logic run in Python too (a cut top to bottom: 16 % -> 43 %, the side with balls stays sea; a ball on the line: a life
less, the line gone). *T37 Codex, part one*: the code of the cabinet (apps/Codex.asmo) - programs, libraries, kernel suits,
their language, size, sockets, who made them; Tab for a kind, letters to find, Enter starts a program. Part two (packages
from NET) waits for NET. *The desk*: the top of the cabinet was full (63) - the games went into a drawer of their own,
`arcades` (sudoku, solitaire, chess, doom, asmoncraft, airxonix); tools/build_disk.py makes a drawer of seven letters named
in apps/places.txt. Seen in QEMU: both programs, the desk with arcades and Codex.
*Left for later, by the owner's "no preference"*: Nizon, Nether, Cloud, FTP, VPS, Webcam wait for NET / drivers; the video
editor and player for a video format; MarsCraft for a description.
- [ ] **v3.2.42** **K1 step 2c: the extension packed on the disk (30 November 2026; the owner: "go pack").** tools/build_disk.py packs the
extension as LZ4 packs a block (`nx_pack`, plain Python) after it is hashed, and proves with `nx_unpack` that it comes back
whole before it writes the image; its head is 'NXPAK1', the length on the disk, the length unpacked. The loader and the UEFI
start carry it to 0x50000 as before (the UEFI start takes the mark NXPA as well as NXEX); `ext_up` (the core's end, its own
page, no stack) unpacks it to 1 MB. An extension not packed (PLAIN_KERNEL) is copied as before. *Measured*: the extension
183 784 bytes -> 104 861 on the disk (57%); **the kernel 158 765 bytes: 86 995 bytes free in its 480 sectors** (8 at the
start of the day). *Seen in QEMU*: the BIOS start (11.2 s to the desk) and **the UEFI start** (OVMF, 17 s) both whole,
"SHA-256 ok"; the shell, `version`, `chips`, `play`, Apitest 26 ok / 0 FAIL. (The UEFI start had not been tried for v3.2.40 -
41; in QEMU v3.2.41 starts by UEFI too.) *To try (the owner)*: the start as before; the UEFI start if it is used.
*Next*: the room spent - new kernel work as suits; then the texts of the kernel into an object (2d) and more sectors (2e)
when they are needed.
- [ ] **v3.2.41** **K1 step 2b mended: v3.2.40 did not start; v3.2.41 does, tried in QEMU (30 November 2026) - and seen working whole on the Y520 by the owner.** The owner saw v3.2.40 on the Y520
draw blinking rectangles and letters at once, and allowed QEMU here to find it (DIRECTIVE: an exception for this piece of work).
*Fault 1*: the 16-bit loader finds the extension as a segment (`d_085dc` / 16) - the 26 bytes of `ext_up` put it at 0x14C5A,
not on 16, so the loader read its head 10 bytes early, took a wrong length and copied over its own stack (QEMU: real mode,
CS:IP 0812:FED4, A20 off). Mended: the core ends `align 16`. *Fault 2* (QEMU only, seen as a start ten times slower: 132 s
for 12.6): `ext_up` stood in the same page as the state of sha256 (d_169fc), written millions of times; QEMU watches pages it
has run code from. Mended: `ext_up` on a page of its own (by the address - the core begins at 0x7E00). *Seen in QEMU (v3.2.41)*:
the start in 11.6 s (as v3.2.39), "[ext] core 53280 bytes, extension 183784 bytes: SHA-256 ok", 500 MB usable, the desk drawn
whole, `version`, `chips`, `tune`, `play`, Apitest in the shell 26 ok / 0 FAIL / 3 desktop only. The kernel: 8 184 bytes free.
tools/build_disk.py reads the table's Windows paths on Linux too (so QEMU can be run here). *To try (the owner)*: the same as
v3.2.40 (BIOS and UEFI start, the desk, programs, Apitest, suit words, Photon) - the UEFI start was not tried here.
- [ ] **v3.2.40** **K1 step 2b: the extension runs at 1 MB (30 November 2026; v3.2.39 seen whole on the Y520 by the owner).**
The loader (16 bits) and the UEFI start still leave the extension at 0x50000; the first thing in 64 bits (`ext_up`, at the
end of the core, reached by a jump of the same 5 bytes at L_08754 - no stack) moves it to EXT_BASE = 1 MB, where it is
now assembled (`section .ext vstart=0x100000`). The objects of the cabinet begin at OBJ_BASE = 2 MB (were 1 MB: the 16-bit
loader and boot/Uefi.kasm). Below OBJ_BASE is the kernel's: the first 2 MB closed to ring 3 (shield_map), memory_ok and the
gate's check of addresses (d_11220: which values of each system function are addresses) refuse it; the crash screen
counts 1 - 2 MB as kernel code. Checked here: all 128 eight-byte addresses of the extension followed the move, none was
left as a number; every v2.9.59 name keeps its place modulo 16; what the loader puts under 16 MB ends at 11.6 MB (was
10.6). 0x50000 - 0x9F000 is free memory after the move. Room: the extension may be 1 MB in memory; on the way in it still
passes 0x50000 (under the 64-bit stack at 0x80000) - that is what packing it (2c) ends.
*To try (the owner)*: BIOS start and UEFI start; the line "[ext] ... SHA-256 ok" (log, or `version`/`info`); the desk, a few
programs, Apitest all ok; a few shell words of the suits (`benchmark`, `tune`, `chips`, a tone with `play`), and Photon -
code not yet read as code would show itself there.
- [ ] **v3.2.39** **K1 step 2a: 9 176 bytes of room on the disk (30 November 2026; the owner chose all three ways: the extension packed and above 1 MB, more sectors, the texts out of the kernel).**
The core's tail (Kernel.kasm, from d_124a7 to core_end) is data only - no instruction - and is reached by name. Two texts
of it left the kernel: the old list of `help` (5.5 KB; `help` is the object help since v3.2.20 and the old code is
reached only in PLAIN_KERNEL) and the history of v2.x printed by `version` (4 KB; it says now "every version and what it
brought: view changelog", and still begins "NinuxOS v2.9.59" for the build to write the version over). Both stay whole in
PLAIN_KERNEL. Padding keeps what was taken out a multiple of 16 in each place: all 5 133 names of v2.9.59 keep their
place modulo 16 (checked on pyton/asm.py's map). The kernel: 236 584 bytes, **9 176 bytes left in its 480 sectors (was 8)**.
The UEFI start reads where the extension lies from the kernel itself (+0x7DC), so it follows.
*To try (the owner)*: it starts (BIOS; UEFI too if used), the kernel line says "SHA-256 ok", `version` says the short line,
`help` lists the words, the desk and Apitest as before.
*Next, 2b*: the extension placed above 1 MB (the loader reads sectors to high memory already - loader_load_high; the
objects then begin after its room), its pages closed to ring 3, memory_ok refusing it; then packed on the disk (2c);
then the texts of the kernel into an object (2d) and more sectors (2e).
- [ ] **v3.2.38** **K1, the kernel made to have room - step 1 of 3 (30 November 2026; the owner chose "the kernel: make it movable").**
*Measured*: the kernel is 245 752 bytes and the boot sector reads 480 sectors (245 760) - **8 bytes are left on the
disk**; the extension runs from 0x50000 and the first suit stands at 0x80000 - **12 824 bytes are left in memory**. The
extension may already move inside itself (v3.0.18); the core could not grow because the place of the extension in
the read kernel was the number 0x17010 (`d_085dc`). *Step 1 (this)*: that place is `dd core_end`, worked out by the
assembler - code may now be added at the end of the core. pyton/asm.py gives the very same 245 752 bytes as before
(and as the owner's build): nothing to try on the machine. *Step 2*: suits above 1 MB - the suit loader (`suit_load`:
the signed object, its address at +0x40, its length at +0x48, the code copied there) given places in memory above
1 MB, kept out of what `api_memory` hands out, so a suit may be as big as it needs and as many as needed: new kernel
code goes into suits, each its own object, signed, changed and tried alone. *Step 3*: parts of the full kernel moved
out into such suits, a part at a time, giving its sectors back.
- [ ] **v3.2.37** **Apitest test v5; the Apitest round closed (30 November 2026).** Test v4 on the Y520 (both modes): data_len/data_code of `about` 0 (refused by the lookup's rating/protection checks; v5 reads `font`, which text_big proves); the relay's has/take in desktop mode refused because a box belongs to the asking task and a program opened from the desk runs in the desk's task (v5 uses task_name(task_mine())); relay_take in shell mode a real fault, open (docs/API.md). The owner: no more rounds of this - the open points stay in docs/API.md, work goes on.
- [ ] **v3.2.36** **Apitest test v4 (30 November 2026).** The owner ran Apitest on the Y520 in both modes. Found: a program has no DATA by design (data_len of a program is 0 - the test now reads the page `about`; docs/API.md); the relay check failed in both modes with every number looking right - now four lines (put, has, take with the text and its length, has after take). Lines numbered; window and task lines say "desktop only" in shell mode; the title shows the test version and the system version.
- [ ] **v3.2.35** **Back on GitHub; the facets and the API written down (30 November 2026).** The project goes to GitHub plainly
again (the owner: the old "archive only" was paranoia): `main` and every version tag, history cleaned of the chat zips and
the 121 MB QEMU log. tools/release.py pushes the commit and its tag itself (`--sealed` for the locked archive as before);
docs/MODULES.md - every facet of the system, its files, its contract, its own test, how self-standing it is, and the
order of work, one facet at a time; docs/API.md - the 44 places of the system's table, the numbers of +0x118 and +0x110,
what the Sentinel guards, the rules of the contract and what is still open; apps/Apitest.asmo (`apitest`) - every safe
system function called once. T125 work-in-progress kept: the dual boot in tools/carry.py and `fastboot flash` (not tried).
- [ ] **v3.2.34** **T125: the first NinuxOS shell on the Xperia PLAY, fed by the constructor.** pyton/examples/carry/shell.py is a
construct: a scrolling console and a keyboard drawn on the screen (the PLAY slides out a gamepad, not a QWERTY) - tap
a key with a finger (the touchscreen is calibrated once by tapping two corners twice and kept in /cal while the
constructor lives) or move the highlight with the D-pad and press cross (square deletes, triangle is a space, Start
is Enter, Back leaves). Words: HELP VER BAT MEM UP LS CLEAR RECAL EXIT - battery, memory, uptime and the root's
files read from /sys and /proc. The owner tried them all on the phone: they work (the touch keyboard misses a little
near A; the D-pad way is good). The real program screen.py also leaves on Back now. tools/carry.py bootimg takes an
optional first construct, and loader.py runs it at start - build/carry/ninux_shell.img is the constructor with the
shell inside, so after a power cycle the shell comes up by itself (not yet tried). Next, with the owner's word only:
flash it to the boot partition so the phone starts NinuxOS without a PC.
- [ ] **v3.2.33** **T125/T136: the constructor runs on the Xperia PLAY - flashed once, fed over the cable.**
pyton/examples/carry/loader.py switches the phone's USB gadget to the adb function through
/sys/class/usb_composite (adb/enable 1, usb_mass_storage/enable 0), makes /dev/android_adb, and then forever reads a
construct (4-byte length + an armlinux ELF) from it, writes /construct and runs it with fork+execve, waiting for it to
exit before reading the next. tools/pipe_send.py FILE sends one from the PC over WinUSB. Proved: three constructs sent
back to back with no fastboot between. The lessons: this phone's USB (msm72k + f_adb) drains only whole 512-byte
reads, f_adb refuses reads over 4096, and a write to the pipe blocks until the PC reads - so never announce before the
read is posted. Probes kept: usbprobe.py, sdprobe.py (the microSD did not mount, errno 6). Next: an exit key in the
real constructs so the constructor gets control back, then vDNA strains as the construct format.
- [ ] **v3.2.32** **T125, the carry: a full packed font and text on the Xperia PLAY.** The carry's font now holds every capital
letter and digit, packed (two hex letters a byte, unpacked once at start into a 252-byte table) so the whole thing
stays under the ~24 KB that the phone will boot - a lesson learned the hard way. A line of text draws after
calibration. The serial debug was dropped to make room. Next, the owner's architecture turn: a small stable
loader/constructor flashed once, that reads the real program ("constructs") from the 128 GB microSD and runs it -
removing the size ceiling and the re-flash churn (see the ninux-carry-loader memory and docs/XPERIA_PLAY.md).
- [ ] **v3.2.31** **T125, the carry: a touch pointer on the Xperia PLAY, calibrated.** The touchscreen's multi-touch axes
(ABS_MT_POSITION_X/Y, range ~966x853, read with EVIOCGABS) move a cursor; plain ABS_X/Y are the accelerometer
(tilt) and are left for a future tilt control. Calibration: tap two opposite corners (top-left, bottom-right),
twice each averaged, auto-advancing on finger-up; Select re-runs it. Lesson that cost several boots: keep the
carry's init ELF lean - a ~25 KB build with deep nested ifs ran in QEMU but would not boot on the real phone (it
reset to Android); ~24 KB boots. Next on the roadmap (docs/XPERIA_PLAY.md): text (a full font + a console), then a
shell, then PyTon over armlinux.
- [ ] **v3.2.30** **T125, the carry: NinuxOS boots STANDALONE on the real Xperia PLAY (R800i) and reads its keys.** The owner
unlocked the bootloader (his choice: path 3, not rooting Android) and we boot our own image - Sony's 2.6.32 kernel
with NinuxOS as its init - by `python tools/fastboot.py boot build/carry/ninux_play.img` (the Android .img form;
the Sony .elf is refused "Not an android image"). The screen is ours alone, no Android over it. tools/fastboot.py
gained `oem unlock`; pyton/examples/carry/screen.py reads /dev/input (the gamepad): the D-pad moves a cursor, the
four game buttons colour it, the touchpads (EV_ABS) are left for later; tools/carry.py puts the event nodes in the
initramfs. The one phone is written up in docs/XPERIA_PLAY.md with a recovery pack (firmware, kernel) kept in
Ninux/phone/R800i off git. Next: the touchpads as a pointer, then the seed and full PyTon over armlinux.
- [ ] **v3.2.29** **T125, the carry: NinuxOS SEEN RUNNING ON THE OWNER'S OWN XPERIA PLAY - over Android's kernel, no unlock, no
root.** The owner has his telephone connected (R800i, 2.3.4). The way A: not the first program of the kernel (fastboot
boot refused - "The Device must be rooted first", the bootloader is unlock-allowed but not unlocked), but a program sent
over USB and run on Android's running kernel. **tools/adb.py**: our own adb over WinUSB (like tools/fastboot.py; Google's
adb needs Google's driver) - the ADB protocol of Android 2.3 (CNXN/OPEN/OKAY/WRTE/CLSE, no AUTH yet; sync: for files):
devices, shell, push, carry. `python tools/adb.py carry` pushes build/carry/armlinux/ninux_arm to /data/local/tmp and
runs it. **Seen on the telephone**: "screen 480 x 854, 32 bits ... red at 0 green at 8 blue at 16" (the telephone's own
screen, colours the other way round from QEMU - screen.py reads them and fits), "drawn" - and the owner SAW NINUXOS /
CARRY appear on the telephone's screen. As the user `shell` (uid 2000, groups graphics/input): the screen is ours to
draw, but **Android draws back over us** (it owns /dev/graphics/fb0 too) - the words flash and Android takes the screen
back. screen.py now draws both screen pages and redraws 4x a second, but that is not enough. **The next step is root**:
to stop Android's surfaceflinger so the screen is NinuxOS's alone, then /dev/input for the keys. The owner agrees root
is needed.
- [ ] **v3.2.28** **T125, the carry: everything for the first try on the Xperia PLAY is ready.** The owner (15 Oct): "prepare what
depends on you; find what is to be downloaded". **Sony's kernel**: from R800i_4.0.2.A.0.69_World.ftf (androidfilehost),
its kernel.sin - `Linux version 2.6.32.9-perf (SEMCUser@SEMCHost) #1`, the very string the owner's telephone shows.
**The boot images** (tools/carry.py): Sony's layout copied from that kernel.sin - the kernel at 0x00208000 from offset
0x1000, our ramdisk (gzip, /init = NinuxOS) at 0x01000000; build/carry/ninux_play.elf and .img, kept off git.
**screen.py** turns the backlight on itself (no Android to do it) and unblanks the screen. **tools/fastboot.py**: our
own fastboot over WinUSB - Sony's driver is gone from its site (only an INF over Google's package, which Windows 11
refuses once edited); Zadig (signed, from its GitHub) puts WinUSB on the telephone, ours finds it by Sony's USB ID:
devices, getvar, boot - no flash, nothing is written to the telephone. Not tried on a telephone yet.
- [ ] **v3.2.27** **T125, the carry - the mobile version, its first steps: NinuxOS as the first program of a telephone's Linux kernel.**
The owner (15 Oct): "my priority now is to make a mobile version too, developed in parallel - I want to test it"; his
telephone is the Xperia PLAY R800i (Linux 2.6.32 of Sony, ARMv7, bootloader unlocked). **armlinux** (pyton/many/arm.py):
the A32 back as a program of Linux - sys(N, a, b, c) and sys6 (svc #0), a letter out is write(1, ...); its ELF lies in
the file by pages, as Linux wants (base.elf paged=True). **Run in QEMU**: a Debian armhf kernel starts our program
first - it prints its line. **The screen**: pyton/examples/carry/screen.py opens /dev/fb0 (or /dev/graphics/fb0, as
Android's kernels have it), asks its size and colours, maps its memory, draws NINUXOS / CARRY and pans the screen (the
PLAY's msm_fb wants it); seen in QEMU on a 480 x 854 screen like the PLAY's - build/carry/screen.png. **tools/carry.py**:
initramfs, qemu, screen, kernel (the zImage out of a boot.img, Sony's kernel.elf or kernel.sin), bootimg (Sony's ELF
form and Android's boot.img). **Waits for the owner**: Sony's own kernel of his firmware, then `fastboot boot` on the
telephone - nothing is written to it. Next: the keys (/dev/input), then the seed and the full PyTon over armlinux.
- [ ] **v3.2.26** **vDNA step 3: `strain NAME` - a strain applied inside NinuxOS, in two phases; seen in QEMU end to end.** The owner
(14 Oct): "it updates, restarts by itself, and the update goes on in a second phase". **The word `strain NAME`**: the
kernel runs the object strain (apps/Construct.asmo, PyTon, with pyton/vdna.ptn) on the strain kept as the object NAME
(brought from a stick with `files get`). **Four services of the kernel** (kernel/New.kasm, hw 26 - 29): 27 checks the
strain's signature with the build's key the Sentinel trusts (the kernel's own ed25519); only after it, in the same run,
26 writes a whole object by name and 28 writes the kernel's sectors; 29 says where an object lies (the constructor takes
the pieces the machine already has from there). Room: the help's fallback to the list of v2.9.59 gave its bytes, the
word table's entries count from their own line. **The constructor**: reads the strain, has its signature checked, grows
every gene and checks its SHA-256 before anything is written; phase one - the kernel and the Sentinel's list, and
"restart, then type `strain`"; phase two - every other gene. **Seen in QEMU**: A and B = A with the version 3.2.99 and
Notifier changed; the strain A -> B (the kernel, the Sentinel's list, diskmap, notifier; 245 KB) put into A; `strain s1`
- signature checked, kernel and list written; restart - the system starts on the new kernel, v3.2.99; `strain` -
diskmap and notifier written; a third start - "151 system objects checked - all genuine"; every object of B in the
system byte for byte, and the kernel. A strain made for another system is refused before anything is written. Open: the
map of the disk still marks the texts (the locked sources, enciphered anew by every build) - to carry them or to leave
them out of the check is the owner's choice. tools/vdna.py: a strain no longer points into the old kernel's sectors.
- [ ] **v3.2.25** **vDNA, step 2: the constructor in PyTon (pyton/vdna.ptn); the strain's final form.** The strain (tools/vdna.py) is now one
line of JSON and a line `sig <base64>` - the build's signature over the first line exactly as it is, so the constructor
checks those bytes and never has to write the JSON again in the same form; and a piece the machine already has is given
by where it lies there (`where`: the object, from which byte, how many) - the constructor takes it from its own object
and need not cut 7 MB into pieces itself. v3.2.22 -> v3.2.23: 163 KB, 5 genes, 332 pieces in it, 626 taken from the
machine; still byte for byte, a changed strain refused. **pyton/vdna.ptn** (PyTon and Python): `vdna_split` (the body and
the signature), `vdna_needs` (which objects of the machine give pieces), `vdna_grow` (a gene grown from the strain's
pieces - base64, then unpacked by packed.py - and the machine's own, its SHA-256 checked by parcels.py). The signature
itself is the kernel's to check (ed25519 wants 256-bit numbers; PyTon's are 63) - with the Sentinel's code and the
build's key. pyton/test.py: 14 of 14 the same as Python, examples/vdna_example.py among them. **py2asm**: a library
that imports another (vdna -> packed, parcels, formats) no longer needs the program to import those too - add_library
follows a library's own imports, once each; all 41 programs compile. Next: the kernel's two services (the signature
checked; an object written whole by name) and the word that hands a strain to the constructor.
- [ ] **v3.2.24** **vDNA, step 1 (T136, T139): objects as genes, the bakery, the update as a signed strain - in Python, proved.** The owner
(14 Oct): "go on with vDNA - you understood it exactly"; and the bakery: "the same text, the same substance at the same
places in many objects - kept once and referenced; check this!". tools/vdna.py, after the owner's demo (a chain is a JSON
gene in a string; a constructor grows the thing): **deconstruct** - an object (or the kernel's region) into a gene: its
name, its SHA-256 and the list of its pieces, cut by their content so the same bytes give the same piece wherever they
lie; **the bakery** - every piece once; **strain** - the genes whose hash changed between two images, the pieces the old
one lacks (packed, base64), signed with the build's key - the key the Sentinel already trusts; **construct** - the
signature checked, every gene grown from the pieces and its SHA-256 checked, written in the place of its object, nothing
else touched. **Measured**: the cabinet of v3.2.23 - 162 genes, 7.3 MB; the bakery 6.1 MB (16 % repeats - the runtime
every PyTon program carries, the 13 planned programs from one template), packed 2.78 MB. **Proved**: the strain v3.2.22
-> v3.2.23 is 134 KB of text (the image 79 MB) and holds exactly what changed: the kernel (its version text), desk2,
npad, diskmap and the Sentinel's list; the old image + the strain = every object and the kernel of the new one byte for
byte; a strain changed by one letter is refused. Next: `update` in NinuxOS takes a strain.
- [ ] **v3.2.23** **A dropdown for every program (pyton/look.ptn); Npad's age is one; Readme opens from Desk2.** The owner (14 Oct): "a
dropdown menu is missing - in Npad the rating of the file is a button that changes; that is not serious where it can be
a dropdown or a slider"; "Readme does not open on Desk2". **look.py**: `look_dropdown(L, x, y, w, label, opened)` - a
box of the theme with the chosen value and an arrow (down, up while open) - and `look_list(L, x, y, w, items, chosen)`
- the open list under it, the chosen one lit; a program keeps what lay under the list and finds the row clicked.
**Npad**: the age (0, 7, 12, 16, 18) is such a dropdown. **Readme** is an object of v2.9 (kind text: a 48 x 48 picture,
then the text); its own `open` did nothing under Desk2. Now Desk2 hands a `kind: text` object to Npad (the text
`npad_open`, as Pages has `pages_open`), and Npad reads a DATA that is no text of the system a byte at a time, the
picture in front skipped. Seen in QEMU (q_v3_readme_dropdown.txt): Readme opened (628 letters); the list of ages
opened; 12 chosen. Written down: T137 deskoff (the console as a mode that starts scripts by itself and keeps them
running), T138 Auth inside the ASMO object (with T130), the owner's answers on vDNA (T136).
- [ ] **v3.2.22** **T135, the first cause found: every program carried the system's version, so every update rewrote them all.** The
owner (14 Oct): "the update seems to update many things that have nothing to do with what we improved". py2asm wrote
`made: py2asm (vX.Y.ZZ)` into the META of every object it made - Chess of v3.2.19 and of v3.2.20 differed in those 2
bytes and in nothing else, and so did all 41 programs, though only Desk2 and Help had changed between them; each new
version therefore gave every program a new hash in the Sentinel's list and gave `update` every program to write.
Now `made` carries the compiler's own fingerprint (`py2asm (compiler d81ff0d6)`, the first 8 letters of the SHA-256
of py2asm.py, prelude.py, runtime.inc and the platform files): a program changes only when its source or the compiler
does. The kernel keeps the version in its texts (one piece, it changes anyway). Next for T135: read `update` in the suit
k_tools and where the Sentinel refuses; then the two phases the owner proposed.
- [ ] **v3.2.21** **The curtain slides and always shows a little; its clock goes on; the chat history no longer goes to GitHub.** The owner
(14 Oct, evening): "the curtain at the top with Settings, Files, Shell - a slide, and a little of it always shown so one
knows something is there; the mouse on it and a click, and it comes down; it shows the clock, it can show the date too,
and the bar below need not show them; with the curtain down the clock does not move - neither in it nor in the bar -
until it is closed: a fault". Desk2 (apps/Desk2.asmo): a grip of 140 dots at the middle of the top edge, always drawn,
lit in the theme's accent while the mouse is on it; a click there slides the curtain down in eight steps; the curtain has
the time and the date in a box of their own, drawn anew every second while it is down (the loop of the desk drew the
clock only with nothing over the desk). The bar keeps, from the right: B (the bags), Wi-Fi, Bluetooth, sound, the
battery; the clock is in the curtain. Seen in QEMU (q_v3_curtain.txt; and the curtain's clock going from 11:51 to 11:52
while it stayed down). **The chat history** (docs/chat/*.zip, 153 MB, a new copy in every release - the reason every
push took half an hour: the history of the project is 1.7 GB, most of it these copies) is still made on this PC but no
longer kept in git ("we will not upload them for now"). New in TODO.md: T125 is the way ahead (the carry onto the
Android kernel), T135 (update without a reinstall, only what changed; module dependencies), T136 (vDNA - docs/VDNA.md,
the owner's idea in full with Claude's notes and questions).
- [ ] **v3.2.20** **`help` shows every word (T134); flat icons and the bags on the taskbar (T132, T133); room in the kernel (T131).**
The owner (14 Oct): "help does not show all the commands - put them in columns, and help + a command says what it does
and what for"; "flat icons of the theme on the taskbar: the network, Bluetooth, battery, sound; the bags as a small B at
the far right, past the clock, opening like the inventory of WoW - no title bar, a rounded panel of the theme with
slots; programs dragged onto it go in and take a slot, shown small, icons only; their names above their META".
**help**: the core's help of v2.9.59 knew 87 words; the 24 written into kernel/New.kasm since were nowhere. Now the
core's `help` jumps (the same 10 bytes) to help_new, which has the kernel run the object help (apps/Help.asmo, as acpi
and lolz are run) with the words typed after it: `help` - all 111 words in seven columns; `help WORD` - its line, and
for the newer words what it is for. The lines of v2.9.59 are kept word for word. With no object help: the old list.
**Kernel room**: the 24 words of New.kasm were a chain of compares (23 bytes each) - now a table and one loop; 256
bytes freed (the kernel had 8). **Taskbar** (apps/Desk2.asmo), from the right: B (the bags), the clock, four flat icons
drawn dot by dot in the theme's colours - Wi-Fi (bright: a card on the PCI bus), Bluetooth (the same), sound, the
battery filled to its per cent - then the desktops' switcher. A click on the icons or the clock opens the curtain.
**The bags**: B opens a panel of the theme, 27 slots (the places of the object bags, bags_bag - the program Bags
shows the same and can lock them); a desk icon let go on B or on the open panel goes into the first free slot and
leaves the desk; the mouse on a slot shows its name above its META; a click starts it, the right button takes it back
out to the desk. A thing with no picture of its own is a small tile of its first letter. Seen in QEMU:
q_v3_help.txt (the columns, help format, help copy, an unknown word, tasks and usbc from the table), q_v3_bags.txt
(the tray, the bags empty, Chess dragged in, its name and META, taken out); an object still starts by its name.
- [ ] **v3.2.19** **T131 refactoring, R2: texts built in linear time; the open tasks split by kind.** PyTon made a text by adding piece
after piece, and every + copies everything before it - square time: `"".join`, `.replace` and `repr` of lists and
dicts (pyton/prelude.ptn) did so, as did `bytes_text` (packed.py), the table text of tables.py (every save of a table
in Base) and the quoting and REPLACE of sql.py. Now the prelude makes the result once at its full length
(`_join_list`, `_scopy`), and the libraries build a list and join it. 40 000 pieces joined: 16.8 s -> 1.4 s, and the
gap grows with the size. Proof: pyton/test.py 13 of 13 the same as Python; the old and the new tables.py give the
same on 3000 random values and a whole table. At the top of TODO.md the open tasks are now listed by kind - kernel,
functions of the OS, interface, programs (the owner, 14 Oct) - with three new ones: T132 flat icons on the taskbar,
T133 Bags as a widget on the taskbar (part of T48), T134 a `help` that lists every word.
- [ ] **v3.2.18** **T131 refactoring, R1: the look helpers in one place.** The owner (14 Oct): "the priority now is the refactoring". The
two helpers every themed program carried - `_c(role)` (a colour by role, the look loaded the first time) in 34
programs and `_look_new()` (Settings changed the look: load it anew) in 27, plus the same three lines inline in Reach
and Source - are now `look_c(LK, role)` and `look_renew(LK)` in pyton/look.ptn; each program's `_c` / `_look_new` is one
line that calls them, so nothing that calls them changed. look.py itself reads the theme's head in one function
(`_lk_head`, it was written out twice) and by find/split, no longer a letter at a time. Proof that nothing changed:
under Python the old and the new look_load give the same look; in QEMU (q_v3_verify_3208.txt) the desk, Base and
Notifier are the same pixel for pixel as before. The plan of the refactoring (R1 - R5) is at the top of TODO.md.
- [ ] **v3.2.17** **v3.2.08 - v3.2.16 checked in QEMU, two faults of Pages put right.** At the owner's word ("verify that it is up to
the mark"): test/qemu/q_v3_verify_3208.txt and q_v3_verify_pages.txt. Works as written: a notice from Base reaches
Notifier (the toast, then Notifier's list); acpi writes wifi_status / bt_status (seen with `view`); Base -> P -> Pages,
the buttons Tables, Show the table and Ask each start their socket of base. **Faults of v3.2.08 (Pages), put right**:
(1) a box with a border and no background was filled white - the answer, drawn in the page's light letters, could not
be seen at all; now such a box is see-through, only its four edges drawn; (2) `white-space: pre` lost its line breaks
(the parser squeezed the spaces before it knew the style); a text node now keeps the text as written too, and a pre box
lays it out by its own lines. Seen in QEMU: the list of tables, a table, an SQL answer, each on its lines. Not run:
Interfacer -> Pages through Interfacer's window. The Bible (T38) is parked on the branch wip-bible (it does not fit
before the UEFI start - the owner's choice, see the top of this file).
- [ ] **v3.2.16** **T20 put right; T21 and T22 finished.** v3.2.15's battery icon widened the taskbar's fixed place and clipped the `>`
of the desktop switcher `< 1/1 >` beside it - found while fitting Wi-Fi/Bluetooth into the same corner. Put right:
the per-cent number is gone, the icon alone (as the owner's own v3.1.46 note asked: "an icon in place of the
number"), in the same fixed place the "no battery" crossed icon always had - no more room taken than before
v3.2.15. **T21, T22**: the taskbar had no room left for two more icons, so Wi-Fi and Bluetooth stand in the
curtain (the top edge) instead - a small badge each, bright if a card of that kind answers on the PCI bus, dim if
not (apps/Acpi.asmo's `_net_once`, piggy-backed on the existing once-a-minute "battery brief" call - no kernel
room touched). Presence only: there is no driver for either, and most laptops carry Bluetooth behind an internal
USB bus, not PCI, so a machine that has it may still say "not found" here. Seen in QEMU
(test/qemu/q_v3_3216_curtain.txt): the switcher whole, both badges dim (QEMU's bus has neither), no crash. The
Y520 has both a battery and (likely) a Wi-Fi card to try the bright cases on.
- [ ] **v3.2.15** **T20 finished: a real battery icon on the taskbar.** The per cent and the charging/low colour were there since
v3.0.69, and a small crossed battery where the machine has none since v3.1.50, but the icon itself was missing
(v3.1.46: "an icon in place of the number is what is left of T20"). Now Desk2's `_clock_draw` draws a small
battery beside the number, filled to the per cent, in the same colour as the digits (green while charged, red
under 15%) - the same shape and style as the crossed "no battery" one beside it. Pure PyTon, no kernel room
touched. Seen in QEMU (test/qemu/q_v3_battery_desk.txt, a battery at 73%, charging - a crop sent to the owner).
- [ ] **v3.2.14** **Checked in QEMU at the owner's word**: test/qemu/q_v3_3212_libs.txt - `libtry` and `notifier` (v3.2.11-12) typed in
the shell, exactly as `calc` starts. Libtry: wordkit linked in 1 tick, its four functions called correctly (HELLO!,
word counts, the sum, adder(5)(10)=15). Notifier: opens, says "(no notices yet)", no refusal, no crash. T122's both
ways of the libraries as objects work in NinuxOS itself, not only natively on Windows. Also: a stale duplicate TODO
entry for the icon that hangs on the mouse (already T04, seen on v3.1.02-03) is marked done. No code changed; only
TODO.md and the new QEMU script.
- [ ] **v3.2.13** **T122 is closed.** Its own order is done or settled out of scope: Base as a page with sockets (v3.2.06), Based folded
into Base (v3.2.07), the five small programs (the owner decided 14 Oct: small games and full-screen programs are
META's, not NET's - that step does not apply), the libraries as objects both ways he asked for (an object that
serves, v3.2.11; a library of compiled code loaded and called directly, v3.2.12). **The order now, by the owner's own
word: the Relay** (the real USB wire, through Link) - not begun; waiting for his word on how to start it.
- [ ] **v3.2.12** **T122, the libraries as objects - way 2: a library as an object of compiled code, loaded into the program and called
directly** (the owner, 14 October 2026: "make both"). NOT RUN IN QEMU; proved natively on Windows (pyton/test.py
libs_example, with our assembler and with NASM: the same output as Python). **py2asm --library** (or a source whose META
says "type": "library"): functions only, no values at the top; they are compiled with the prelude functions they need
into code of their own; the names of the runtime it uses (rt_..., i_..., sys_...) are found by assembling it twice with
them 16 bytes apart - the four bytes that move are its fix-ups, kept by name - and once elsewhere (nothing else may move:
the code names nothing of its own by address). For NinuxOS the result is an object with META type:library and
exports:..., its DATA the code. **A program says** `from libload import lib_load`; `W = lib_load("wordkit")` gives
{name: function} or None: pyton/libload.inc finds the object by name, copies its code into memory of its own (on
Windows within 2 GB of the program, runnable), gives every fix-up the address of that name in this program (each
program that loads libraries carries the table of its runtime's names) and calls the library's entry, a function the
compiler made: `return {"shout": shout, ...}`. What the library makes lives in the program's heap. Under Python
(pyton/libload.ptn) the library is the module of that name. **New objects (drawer archive)**: Wordkit (a library:
shout, count_words, total, adder) and Libtry (loads it and shows the answers). **Next**: the libraries of PARADIGM 9.2
moved to one of the two ways where it pays; then the Relay.
- [ ] **v3.2.11** **T122, the libraries as objects - way 1: an object that serves (the owner, 14 October 2026: "make both, why not have
options").** NOT RUN IN QEMU. **pyton/serve.ptn**: a thing several programs need is a program of the cabinet with a
socket, asked by the relay of the kernel - svc_call(OBJECT, LABEL, SOCKET, TEXT) hands the text over and starts the
socket as a task; svc_ask(..., TICKS) also waits for the answer in the asker's own box; the serving socket takes the
questions with svc_next(LABEL) and answers with svc_reply. Nothing is written to the disk on the way. **The first such
object: Notifier** (apps/Notifier.asmo, in the drawer archive): `notify()` (pyton/notices.ptn) hands the line to it, its
socket `add` keeps every line waiting among the notices (the text `notices` the desk shows); opened, it lists them.
With no Notifier, notify keeps the line itself as before. (The database is already such an object: Base, v3.2.07.)
Way 2 - a library as an object of compiled code loaded into the program and called directly - comes next.
*On the way*: a new object that apps/places.txt sends to a drawer now goes there at once (tools/build_disk.py
drawer_named) - it no longer takes a place at the top first and pushes Source off the desk.
- [ ] **v3.2.10** **T123, step 3: Interfacer's pages shown by Pages.** NOT RUN IN QEMU. Interfacer's Show now saves the page and has Pages
show it (`pages_open` + spawn) - a button whose DOES is `object.socket` answers there with one click; NET still shows
the same page when asked (open_with net show). The fields Interfacer writes with `onenter="keep()"` (the script NET
needs) are taken by Pages as what it does anyway: every field kept as PAGE_FIELD. **Next**: T122 - the libraries as
objects with sockets (PARADIGM 6.3); then the Relay.
- [ ] **v3.2.09** **T123, step 2: Pages draws buttons and fields as the element objects of the system's theme.** NOT RUN IN QEMU (checked
under Python). The owner's rule of 13 October - a system theme is followed everywhere by itself - and PARADIGM 5.2/5.5:
in Pages every `<button>` is drawn as the theme's element `PREFIX_button` (gl_button in glass) and every `<input>` as
`PREFIX_field` - the picture for its state (a button that has the keys: down; a field that has them: focus), the words
in the middle in the theme's ink, through pyton/look.ptn (look_element, look_size: the element's pictures read from its
`parts:`). **A page may name its element object**, as it names a picture: `<button src="gl_go" onclick="...">` - drawn as
that object (PARADIGM 5.5, the way NET names `src` and `href`). A label too long for the element's picture, or a theme
with no element objects, falls back to the page's CSS as before. *Checked under Python* (build/work/pages_try.py with no
theme, pages_try2.py with element objects): the page of Base laid out both ways. **Next**: Interfacer putting out pages
for Pages (its buttons' DOES = object.socket, no script); T122 - the libraries as objects.
- [ ] **v3.2.08** **T123, the first step: Pages - the new shower of pages, by the standard; a socket answers with ONE click.** NOT RUN IN
QEMU (the owner, 14 October 2026: no more QEMU; v3.2.07 was the last version run there) - checked under Python only.
*The object, described first*: `pages` (apps/Pages.asmo, a program of the desk; NET stays beside it, PARADIGM 7.3). It
shows a page object (HTML + CSS) with **no script needed for what an interface does**: a button `onclick="object.socket"`
or a field `onenter="object.socket"` - every field of the page is kept as the text object PAGE_FIELD, the object's socket
is started as a task (open_with - the way NET starts it), Pages waits for the answer (up to 15 s, giving its turn away)
and **shows it at once**: if the socket wrote PAGE_out as a page, that page (what was typed stays typed); if as a text,
it goes into the element id="out". So Enter -> Ask -> See of NET becomes one click. `href="page"` opens another page,
`onclick="program"` starts a program; a script function (`keep()`) is said so, not run. What a program wants shown:
`save_text("pages_open", NAME)` + `spawn("pages")`; with nothing asked Pages lists the pages of the cabinet. Keys: Tab
to the next field or button, Enter presses it, arrows scroll, Backspace back, ESC closes; the mouse clicks.
It reads div span p h1 h2 h3 b strong a button input pre br img ul li, and CSS by tag, .class, #id, tag.class (and the
last part of "A B"): color, background, border, border-radius, padding, margin, display flex/block/none, gap,
font-size (24 and up: big letters), font-weight, width, height, max-width, white-space: pre, text-align: center; the
style sheet `theme` (else `theme_glass`) by <link>. **Base P now opens its page in Pages.**
*Checked under Python* (build/work/pages_try.py: the drawing calls paint into a picture): the page of Base laid out -
the title big, the two rows of field and button, the hint, the answer in its frame as `pre`; the buttons and fields
found where they are drawn (base.tables, t, base.show, q, base.ask, the link). *Not run*: in the system at all (the
owner tries it on the Y520: Base > P > a table's name, Enter, Show the table - the rows must come at once).
*On the way*: Pages took a place at the top of the cabinet and pushed Source into a drawer once more - the page `setup`
(opened by its name) went into `archive`. **Next**: element objects drawn by their theme pictures (T123: `<button
obj="gl_button">`), then Interfacer putting pages out for Pages; T122 - the libraries as objects.
- [ ] **v3.2.07** **T122: Based folded into Base - while Base runs, it is the engine of the database for every other program.**
Before, the engine was a program of its own (Based, v3.1.76) and Base chose with the key R who answered its lines
of SQL - itself, or Based by the relay, or Based by the cabinet. Now there is one object: **Base answers the
questions of other programs by both roads the owner wanted ("both, we shall see which works better")** - the relay of
the kernel (the letter box "Base": anyone puts, only Base takes; the answer goes into the asker's own box) and the two
texts of the cabinet (`dbask` / `dbans`). An answer to another program that changed a table makes Base read its
tables again. Base's bar says `answered another program (N): ...`. Based and the key R are gone (Base asking itself
by the relay would only wait for itself). pyton/basehere.ptn: the box is "Base", the error says "is Base running?".
**Basetry** (apps/Basetry.asmo, in the drawer `archive`): a small program that asks Base a line of SQL by the relay (1)
or by the cabinet (2) and shows what came back - the proof that another program reaches the engine. *Seen in QEMU*
(test/qemu/q_v3_basetry.txt): Base open with a table `people`; Basetry 1 -> by the relay: Ivan | 9, Maria | 34,
SELECT 2; 2 -> by the cabinet: the same; Base: answered another program (1), (2). *Not on the Y520.* With v3.2.06 the
object base now has its page (sockets tables, show, ask) and is the engine (the relay, the cabinet) - one object for
the database. **Next for T122**: the libraries as objects with sockets (PARADIGM 6.3). (The small games are META's, not NET
pages - the owner, 14 October 2026.)
- [ ] **v3.2.06** **T122, step 1: Base whole as a page - the page an object of its own, its buttons three sockets of the object base.**
*The object, described first (PARADIGM 8.2)*: `basepage` - type page, pages/Basepage.asmo: HTML + CSS + a PyTon script;
a field `t` (a table's name) and a field `q` (a line of SQL), each kept on Enter as a text object (`basepage_t`,
`basepage_q`: the page's PyTon takes no call inside a call - a line each); buttons **Tables** = `base.tables`, **Show the
table** = `base.show`, **Ask** = `base.ask`; a link **See**; the answer's place is the element `id="out"`. *The sockets*
(apps/Base.asmo): `tables` (the tables in the database's place and how much of it is taken), `show` (every row of the
kept table), `ask` (the kept line of SQL; at most 40 rows shown, the rest counted). Each writes its answer, as HTML
says it (& < >), into the element `out` of a copy of the page - and nothing else. **Base no longer holds its page as a
text in its code** (PARADIGM 9.5 put right); P in Base opens the page.
*Found on the way*: (1) a page the build puts into the cabinet is the system's: a socket that wrote it made the system
ask for the Administrator - so the page of the build is a pattern never written, and the answer goes into the user's
copy `basepage_out`, which See opens and whose buttons are the same (PARADIGM 9.7); (2) the new page took a place at
the top of the cabinet and pushed programs off the desk again - it lies in the drawer `archive` (opened by its name);
the drawer `system` is full (63). *Seen in QEMU* (test/qemu/q_v3_basepage2.txt): the page, Tables -> `people`, 40 of
32768 sectors; Show the table `people` -> its two rows; Ask `select name, age from people where age > 10` -> Maria | 34,
SELECT 1. *Not on the Y520.* **Still clumsy**: Enter, a button, See - three steps where one is wanted; that needs the
new shower of pages (T123: a page function `call("object.socket")`). **Next for T122**: Based folded into Base; the
five small programs; the libraries as objects.
- [ ] **v3.2.05** **Benchmarks: this machine measured by NinuxOS itself - the processor, the memory, the disk - each number beside what
Windows and Linux are known to give on the owner's Y520; the word `benchmark` and a program on the desk.** The owner
(14 October 2026): "a benchmark app for the desk ... the processor, the disk, the memory under the most load ... the time
to write and read the disk, from the memory ... average values ... known benchmarks to compare with known values ...
the Y520's memory is DDR4, it would be great if its effective speed were DDR5".
**The word `benchmark`** (`cpu`, `memory`, `disk`, alone: all; the suit **k_bench**, kernel/suits/Bench.src -> Bench.kasm,
in the wardrobe's place 0x96000). `bench` is the owner's own word of v2.9.59 (in the core's table; loops, copying,
SHA-256, the screen, text, the disk, one core against shared work) and stays as it is. What `benchmark` measures:
the clock (the processor's counter against the system's 100 ticks a second), the cores that take work, whole-number
work (four chains, 14 instructions a turn), fractions with AVX2 + FMA on one core and on all (ten sums of eight, 160
flops a turn; the 256-bit registers turned on per core), the kernel's SHA-256; the memory with 256 MB: reading, writing
past the caches, copying (one core), reading and writing on all cores (64 pieces of 4 MB), the latency (a ring through 1
M places 64 bytes apart in 64 MB, made by Sattolo's shuffle: nobody can guess the next step), the caches (16 KB, 128 KB,
2 MB read over and over); the disk the system runs from: 32 MB in a row, 256 reads of 4 KB here and there, and 16 MB
written - **where nothing of the system lies (2 GiB in and more, before update's last 33 MB), what stood there read
first and put back after, what was written read back and compared**. Each result is a line `  key  value unit  what is
known` (i5-7300HQ, DDR4-2400: e.g. memory at most 38.4 GB/s on two channels, AIDA64 ~30; DDR5-4800 76.8).
**Plainly, for the DDR4-as-DDR5 wish**: the memory cannot go past what its wires carry (DDR4-2400 x2 = 38.4 GB/s); what
the bare metal can win is the share of it that Windows' layers take - the numbers will say how near 38.4 we come.
*Our assembler does not know AVX/FMA/SSE stores yet*: tools/vex_bytes.py turns the lines marked ;VEX of a .src into
their bytes with NASM (as Vatman did by hand) and writes the .kasm the build assembles.
**The program Benchmarks** (apps/Benchmarks.asmo, on the desk): 1 processor, 2 memory, 3 disk, 4 the owner's bench, 5
Vatman, A all, T the text of the last word; it asks the shell for the words (shell_ask), reads every line, keeps every
run in the text object `benchmark_runs` and shows now / the average of all runs kept / how many / the unit / what is
known. *Seen in QEMU* (test/qemu/q_v3_bench.txt, q_v3_benchmarks.txt; a 3 GB disk for the write: written, read back the
same, put back) - QEMU's numbers are an emulator's (AVX emulated: 0.3 GFLOPS; an IDE disk 8 MB/s): the Y520 is to say.
**A fault of the kernel found and mended on the way (the shield, v3.0.35)**: a program the desk starts runs as a copy in
its own memory (0x2A0xxxx), and the shield looked for a table entry with that address - found none - and called every
such program unknown: asking the shell, power, the extension's services and the other guarded calls were refused to
EVERY program of the desk (Dock too, never seen working). Now when the address is found nowhere, the object of the
cabinet with the copy's identity is asked about (the identity is what the Sentinel judges either way: the same
protection). **The kernel has 8 bytes of room left**: nothing more can go into it - everything new goes into suits.
**Source back on the desk**: the new suits k_light (v3.2.04) and k_bench took places at the top of the cabinet and pushed
Source into a drawer; new suits of the wardrobe now live in the drawer `system` (found by their names anywhere), and the
page `donate` with its picture `qr_donate` gave their places at the top to programs of the desk.
**The owner's new idea (to measure in the lab, not begun)**: an animated body baked from the inside out - photons sent
from the model's centre find every texel of its surface and record how it looks from outside; the light then travels
with the skin through every animation; fire, a candle, a lamp come on top as the dynamic part. (Claude: right - it is
"the colour on the photon" for a body that moves; what depends on the direction of a light must be kept relative to the
bone and turned with it.) And: True Frame on fewer dots - yes, the meter already samples one point in 64; a spread
sieve, not one small zone. **T122 step 1 is ready** (build/work/patch_3205.py: the page of Base an object of its own,
sockets tables/show/ask) and comes next.
- [ ] **v3.2.04** **Photon's seventh switch, `7 lit`: the best of the lab (docs/ENGINE_LAB.md) in the owner's engine - light on the
photon, worked out by companies, watched by a meter that calls a True Frame.** The owner (14 October 2026): "the best
of your tests go into the Photon demo engine, and you go on with T122". *Found by reading the engine first*: Photon's
light is not a 3D light but a wave pattern on the screen (MORT: 256 sources as complex waves summed per screen cell for
32 phases; PPCI a 64 x 64 pattern) - and its points DO carry normals, used only for the eye ("headlight": a point
turned from the eye is not drawn). So `7 lit` takes nothing away and adds what the lab showed to be worth it:
- **light on the photon**: 32 coloured emitters (round the bodies, a turn in 64 seconds, half one way, half the other)
  light every point by its normal; the light is KEPT ON THE POINT (8 bytes a point: r, g, b, done) - the camera may
  move without anything worked out again; the spot's colour = the point's colour x (its light + half the eye's), the
  wave light of PPCI/MORT still over every dot as before;
- **companies**: a quarter of the points a frame (number & 3 = frame & 3), on all the cores (cores_do); a point never
  worked out is worked out at once;
- **the meter**: one point in 64 (another each frame) worked out truly and compared with what it keeps, in 8-bit
  levels; below 40 dB a **True Frame** (every point now). The bar says `7 lit NNdB`.
Where: the suit **k_light** (kernel/suits/Light.kasm, 3344 bytes) in the wardrobe's place 0x96000 beside k_chips and
k_rays; in the kernel only gates of the same length: the key (`lea rcx,[rel d_743f0]` -> photon_keys_more), the frame
(`call photon_view_set` -> photon_frame_lit, which wears the suit), a spot's colour (`mov rax,[rel d_741f8]` ->
photon_lit_spot); the bar. *Seen in QEMU* (test/qemu/q_v3_photon_lit.txt, 4 cores): with the floor as a plane the
bodies take the coloured light, the meter stands at 43 dB, 14 pictures a second against 18 without it (QEMU's floats
are slow; the Y520 is to say); with the floor as points (key 5) the floor is lit too, 37 dB, so True Frames come
often - 4 a second. With the emitters turning in 16 seconds the meter stood at 35 dB and every frame was a True Frame:
the speed of the light against the companies is the setting that matters. **Not yet in Photon** (the lab says they are
worth it; each wants a larger change of the engine, and the kernel has 216 bytes of room left - they go into k_light):
supern3 at quarter size as the last layer, the in-between frame made backward, the T axis, the fish-eye buffer for
turning in place, the live RGBATW texture, collisions in three projections. Then T122 goes on.
- [ ] **v3.2.03** **T122, the step that was missing: a page hands what was typed to a socket of an object - found, working, and written by Interfacer itself.**
*What stood open since v3.1.85*: in the trial of Base as a page (key P) the statement typed in the field did not
reach the socket `base.ask`. *The cause* was neither the cabinet nor the kernel: **the PyTon of pages (the old one,
inside NET) takes no call inside a call** - `save_object("dbask", "dbask", value("q"))` does nothing and says
nothing. With a line each (`q = value("q")`, then `save_object("dbask", "dbask", q)`) the object is kept.
**The whole round is seen in QEMU now** (q_v3_basepage.txt): the page of Base in NET, a statement typed, Keep (or
Enter), Ask - NET calls the socket `ask` of the object `base`, the socket reads the kept text, asks the database,
writes the page anew with the answer - Show: `select name, age from people order by age` -> `Ivan | 9`, `Maria |
34`, `SELECT 2`. **So the way of the paradigm works with what the system has**: an interface is a page; what a
button does is `onclick="object.socket"`; what the page hands over lies in the cabinet as a text object the socket
reads (`load_text`); what the socket answers it writes where the page shows it.
**Interfacer writes this wiring** (apps/Interfacer.asmo): what a button DOES may now be `object.socket` (a dot can be
typed there, 30 letters) - the button gets `onclick="object.socket"`; every field of such a page gets
`onenter="keep()"`, and Interfacer writes `keep()` itself: a line `v = value("FIELD")` and a line
`save_object("PAGE_FIELD", "text", v)` for each field - the socket reads the text object `PAGE_FIELD`. A plain
name is still a function of the page with its example. *Checked under Python* (the page Interfacer writes for a
field, a button `base.ask`, a text, a button `greet`); *not run in QEMU through Interfacer's own window*.
**What is still clumsy, and why** - three steps where one is wanted (Enter, Ask, Show): `onclick` holds one thing,
a function of the page cannot call a socket, and NET reads a page again only through a link. A socket that has NET
show the page (`open_with`) opens a second window of NET each time (tried, taken out). These are NET's limits, not
the paradigm's: **one click needs the new shower of pages (T123)** - a page function `call("object.socket")` that
waits for the socket, and `set_text` reachable from a socket's answer.
**Next for T122, in order**: (1) Base whole as a page - the list of tables, a table shown, the line of SQL - on the
socket `ask` and new sockets `tables`, `show`; the drawn interface stays beside it until the page does all of it;
(2) a text object as what a socket answers with (PAGE_out), read by the page - wants T123's `call`; (3) Based
folded into Base; (4) the five small programs; (5) the libraries as objects with sockets (6.3).
- [ ] **v3.2.02** **The word `format`; the whole source in one text file (the owner, 14 October 2026: "add a command format - something cannot make the update; at least, if it has to be, I format the old disk" and "the simplest: one text file that is a dump of all the files of the operating system and their code and where they would lie in the project ... in one single file").**
**`format`** (k_words entry 10; the word and the suit put on in kernel/New.kasm): alone it names the disks - number,
name, size, which one the system runs from - and says what it does. `format N GO`, in maintenance mode and never
on the disk the system runs from, writes noughts over the places a NinuxOS uses on disk N - its first 80 MB (boot
sector, kernel, cabinet, UEFI start, silent backup, database, texts), the head of a container 1 GiB in, the last
33 MB (where `update` keeps the backup of an earlier system) - and then lays the texts of the project and the whole
container of the disk the system runs from on disk N where they belong. `install N ERASE` (the word the system
always had) then writes the system itself. It writes with the kernel's own `install_write` (SATA, NVMe, IDE); an
NVMe disk not yet set to 512-byte sectors is refused with a line that says `install N ERASE` sets it. *Seen in QEMU*
(q_v3_format1.txt: the system from today's stick, a second SATA disk of 1.5 GB holding the image of v3.1.96 and
marks written at 70 MB, 1 GiB and near its end): `format` lists the two disks; `format 0 GO` - "empty", the texts
written, the container written; `install 0 ERASE` - done; that disk started alone: the Sentinel all genuine, the
map whole, the texts whole, the container whole; the marks are gone. **Not tried on a real disk** - on the Y520 it
is the owner's to try, and it erases: `format` alone first, to see which number is which disk.
**Two things mended on the way**: the boot sector's 8 bytes at 0x1AC (where the system lies on its disk: filled in
by `install`) are no part of the sum the map of the disk keeps for `boot` - else every installed disk would be
called CHANGED; and `update GO`, bringing the boot sector from the stick, leaves those 8 bytes as the disk has them.
**The one-file dump**: `python tools/dump_source.py` writes `build/source/NinuxOS_source.txt` - every text file of
the project one after another (561 files, 386516 lines, 11.6 MB), each under a bar and a line `FILE: where it lies
in the project`; at the top a list of all the files with the line of the dump each begins at. The build makes it
anew every time. It is the source in the clear: it stays on the PC (build/source/ is neither in git nor on a
stick). **The owner's report**: on the Y520 he does not see Source on the desk and `update` cannot be made - not
found yet; it wants what the first line of the start says there and what `update GO` answers. **His question**
(the kernel in "base 1" instead of base 2, to make it smaller): answered - no; one mark or none IS base 2, and
base 1 writes the number N with N marks; what can make the kernel smaller on the disk is packing it, opened by the
loader at the start.
- [ ] **v3.2.01** **Every table of the database has a sum, checked at every start (the owner: "everything that takes room will have a checksum, and at loading everything is checked").**
The place of the database was one of the two stretches of the map of the disk that change and had no sum. *Now*
the line of a table in the place's list (pyton/basedisk.ptn) is `name start room sectors sum`: the sum is reckoned
over the letters of the table as they lie - s = s * 31 + letter, kept to 32 bits - and written with the table in
the same turn of the list (all or nothing, as before). `bd_load` reckons it again when a table is read and
`bd_bad(d)` names the tables that were not what was written (the text is still handed over as it lies: nothing is
thrown away). **At every start** `base_check` (k_words entry 8, after the map) reads the list (either copy), every
table that has a sum, reckons it and says `Database: N tables whole by their sums.` or names in red the table that
is CHANGED. A line of before v3.2.01 has no sum: it is counted and said ("saved again, they get one"); a place
with no list says nothing. *Seen in QEMU* (q_v3_baseplace1.txt on a writable copy, then q_v3_source2.txt): two
tables made in Base - the start says them whole; one letter of `people` changed on the disk by hand - the start
says `people CHANGED; 1 tables whole`. pyton/test.py: basedisk, based, sql, tables examples the same by Python and
compiled. **Still with no sum**: the silent backup (sector 65536) - copies of saved objects, each of which the
Sentinel's lists know by its sum when it is brought back; a sum over the pool itself is not made.
**So what the start checks now**: the kernel's extension (the core), every system object and every object made on
this machine (the Sentinel's two lists), the boot sector, the kernel, the UEFI start and the texts of the project
(the map), every table of the database, the texts' and the whole container's own sums.
- [ ] **v3.2.00** **No source lies in the image in the clear: what was readable on a cloned stick is taken out and wiped (the owner, 13 October 2026: "everything must be closed with the administrator's passphrase, at least while I develop the system, the source code most of all ... make sure it cannot easily be taken out if someone clones it").**
*What a clone still showed after v3.1.95*: 22 source objects of the programs v2.9.59 came with (type:source - ask,
asmoncraft, bags, calc, chronos, console, copycat, device, greet, interfacer, keys, mail, nest, notepad, paint,
phone, projector, pynamp, search, widgets) and the seven papers of the project in the drawer `project` (changelog,
todo, directive, protocols, tests, opisanie, paradigm). *Now* `tools/build_disk.py` (`close_sources`) takes the
source objects out of the tables **and wipes their sectors**, drops their lines from the Sentinel's list, and no
longer puts the papers in; all of it is among the locked texts 64 MB into the image, and the program Source shows
it to the one who has the passphrase. `--sources-clear` builds an image as before. *Looked for in disk.img*: the
first lines of calc, notepad, PARADIGM.md, DIRECTIVE.md, pyton/locked.ptn - none is found in the clear. *Seen in
QEMU*: `Sentinel: 141 system objects checked - all genuine`, the map whole, the desk starts. DIRECTIVE.md says the
new way. **What follows from it**: Studio and `build NAME` no longer find the texts of those twenty programs inside
the system - they are read in Source, and changed on the PC. **What a clone still shows, said plainly**: the
compiled programs (machine code, no text), the eight pages and four styles (HTML and CSS the system itself reads at
every start), pictures, the kernel. To close those too the whole cabinet must lie hidden on the disk and be opened
by a passphrase typed at the start, before the kernel reads its first object - a change in the core of the kernel
(which cannot grow) and a decision of the owner's: every start would ask for the passphrase. Not made.
**A disk updated by `update GO` keeps its old source objects**: `update` brings and replaces, it removes nothing -
they are deleted by hand there (`maint`, `delete NAME/source`) or the disk is written anew. The silent backup of a
disk or stick used before may hold old copies too.
- [ ] **v3.1.99** **`update GO` takes the whole disk; and a fault of the kernel found on the way: small new objects were laid where the copy of the cabinet's table lies (the owner, 13 October 2026: "it will take the whole stick as it takes the RAM; updated, it takes the disk too - the whole disk").**
*What `update GO` did*: the kernel and the objects of the stick, nothing else - so a disk updated from a stick had no
texts of the project, no container, and the boot sector and UEFI start of whenever it was installed; the map of the
disk (v3.1.98) would call it CHANGED for ever. *Now*: when `update GO` has ended well ("Done. Now: restart", or "this
disk already has everything"), k_tools calls **k_words entry 9** and what on the stick is no object is brought too,
each stretch to the same sectors of the disk, 16 KB at a time, read back and compared: the boot sector with the
table of partitions (sector 0), the UEFI start (sector 32768; its own head says how long it is), the texts of the
project (131072; its header says how long), the whole container of the source (2097152, with dots). A line is said
of each: `- written`, `- NOT written`, `- not on the stick`. Two guards: a system that does not begin at the first
sector of its disk (it lives in a part of it) is told so and takes nothing; the UEFI start is not written if
objects of this disk's cabinet lie where it goes. `update` is still only for the administrator (maint) and only
from a stick signed by this system's build key. In k_tools one call changed for another of the same five bytes
(`update_end`). *Seen in QEMU* (q_v3_take1.txt, q_v3_take2.txt, then q_v3_source2.txt, on one writable image: the
disk.img of v3.1.96 made 1.5 GB long, and today's stick): run 1, the old system updates itself (40 objects, the
kernel); run 2, the new system - `update GO` again - writes the four stretches; run 3, the start: `Sentinel: 161
system objects checked - all genuine`, `Map of the disk: boot kernel uefi texts - whole`, the texts whole, the
container (268 MB) whole. **So on a disk installed before: `update GO`, restart, `update GO` again, restart** - the
first is done by the old system, which does not know of the rest.
**The fault found** - in the kernel since v3.0.24, when the table of the cabinet began to be kept twice: the copy
lies in the 4 sectors behind the table (485 .. 488), but the kernel's "where the objects begin"
(`objects_first_sector`, in the core) still answered 485. The first object of an image lies at 490, so the place
looked free: **a new object of four sectors or fewer - a small text, a small page, a note - was given sector 485,
and the next writing of the table laid the copy over it.** It stood in the table and was not there (`view`: "no
object"; the Sentinel: CHANGED). It showed now because `update` wrote the new object `diskmap` (4 sectors). It is
very likely what stood behind "the page saved an object the socket could not find" (v3.1.85) and behind small
saves that were lost. *Mended*: `objects_first_sector` jumps to `objects_first_new` (kernel/New.kasm; the same 22
bytes in the core) - the objects begin behind the copy; and `put_room` gives no room to an object that lies there
already (one a kernel of before put there), so that it is written to a new place the next time it is saved.
*Seen*: in run 2 above the new kernel wrote `diskmap` anew to a good place and the next start found everything
genuine. **Found and NOT mended - it wants the owner's word**: the kernel's search for a free place
(`disk_find_room`) knows no end but the end of the disk. The objects of an image end at sector 24887 now; the UEFI
start lies at 32768: **after about 3.9 MB of new objects the cabinet would grow into the UEFI start**, and later into
the silent backup (65536). The map of the disk will say `uefi CHANGED` when it happens, but it should not happen:
the cabinet needs a second stretch behind the texts, or the UEFI start has to move. Kernel: 536 bytes of room left.
**Not seen on the Y520**; the whole of it wants a trial there on a disk that may be written over.
- [ ] **v3.1.98** **The map of the disk: who has which stretch, each fixed stretch with its sum, checked at every start (the owner, 13 October 2026: "everything that takes room will have a checksum, and at loading the Sentinel checks that everything has the right sums").**
**The object described (PARADIGM 8.2)** - `diskmap`: type text, kind text, in the drawer `system`, not shown on the
desk; DATA one text, a line a stretch in fixed columns - the name (at 0), the first sector (at 9) and the sectors
(at 20) as ten figures each, the SHA-256 (at 31, 64 letters; dashes for a stretch that changes), what it is. No
sockets. It is made by `tools/build_disk.py` (`disk_map`) at every build and is a system object: the Sentinel's
signed list vouches for the map, and the map for the stretches. `view diskmap` shows it. **The stretches**: `boot`
0 (1 sector, sum), `kernel` 1 (480, sum), `table` 481 (8; the table of the cabinet, kept twice), `cabinet` 489 (the
objects: each by the Sentinel's lists - the build's signed one and the machine's own), `uefi` 32768 (13368, sum),
`free` up to 65536, `pool` 65536 (32768; the silent backup), `base` 98304 (32768; the database's place, its list
kept twice), `texts` 131072 (22783 now, sum), `source` 2097152 (a stick's whole container: by the sum in its own
header - it holds disk.img itself, so the image cannot carry its sum). **The check** (k_words entry 8, `map_check`,
before the two containers): every line with a sum is read from the disk, summed with the kernel's `sha256_block`
and set against the map; the start says `Map of the disk: boot kernel uefi texts - whole, 4 stretches by the signed
map.` or names in red the stretch that is CHANGED. The UEFI start and the boot sector are made after the seal;
the build makes them first on a copy for the map and stops if they came out otherwise. *Seen in QEMU*
(q_v3_source2.txt): disk.img says whole; a copy with one byte changed in the UEFI start and one in the texts says
`uefi CHANGED texts CHANGED - the disk is NOT as the build left it` and the texts' own line says CHANGED too.
**Puffus** leaves sectors 65536 .. 131072 of the stick as they are (the silent backup and the database's place:
since v3.1.97 the image reaches over them with nothing in it). **Not checked by a sum, and said so**: the stretches
that change - the silent backup and the tables of the database (their list is kept twice; a sum for each table is
the next step). **Not seen on the Y520.** An installed disk made by `install` / `update GO` of before has no texts
and an older boot sector and UEFI start: there the map will say CHANGED until the whole disk is taken (next).
- [ ] **v3.1.97** **The texts of the project lie in the build itself, and Source - on the desk - reads them as text (the owner, 13 October 2026: "I told you expressly that the files are to be there in text form, in a program, backed up in the build itself - those of the folder with the source; I see no program that can read them in text form").**
*What was wrong in v3.1.96*: the source lay only in the container 1 GiB into a stick written by Puffus - not in the
build; disk.img alone carried nothing, and the program that reads it was two menus deep. *Now*: at every build
`tools/source_container.py pack --texts` makes a second container, `build/source/NinuxOS_texts.nxc` - every file git
knows that is a text (no zero byte but at its very end: the sources recovered from the stick end with one), without
what the tools make again (build/, backup/): 556 files, 11 MB, all 59 program sources of apps/, the kernel, PyTon,
the tools, the papers - and `tools/build_disk.py` puts it **into disk.img itself, 131072 sectors (64 MB) from its
start**, behind the system, the backup pool and the database's place. Wherever the image goes - a stick, QEMU, a
copy - the texts go; disk.img is 75 MB now. Locked as the whole container is (the owner: "everything closed with
the administrator's passphrase, the source most of all"): the same passphrase, a key of its own. The whole
container (pictures, images, the conversations, the key: 265 MB) stays 1 GiB into the stick. **The kernel's door**
(`source_service`) knows the two places (`source_places`: where each begins, how many sectors): a sector as it is -
the texts; a sector + 0x40000000 - the whole container. **The check at the start** (k_words entry 8) reads and sums
both and says a line for each: `Source: the texts of the project in this build, 10 MB, checked  whole (1 s).` and
`Source: the whole container of the stick, 265 MB, checked ........ whole (N s).` (or `not on this disk`, or in red
`CHANGED`). **Source** stands **on the desk** (the word `lolz`, which has no icon, went into the drawer `system` to
give it a place at the top); it opens the texts of the build first; Tab, before a thing is open, goes over to the
whole container of the stick and back (the passphrase is asked again: each has its own key). *Seen in QEMU*
(q_v3_source0/1.txt on build/work/stick_trial.img, trial passphrase): the start says both whole; Source on the desk,
a wrong passphrase refused, the list of the texts, pyton/locked.ptn and docs/OPISANIE.md read, a sum reckoned, Tab,
the list of the whole container. *Proved under Python*: test/try/source_check.py, 22 checks. The tool:
`check / list / unpack IMAGE --texts` read the texts out of an image. **Not seen on the Y520.** The rest of the
owner's order (the map of the disk, the whole disk, the cabinet closed) follows in the next versions.
- [ ] **v3.1.96** **The source is read from the stick inside NinuxOS: the program Source; the container checked at every start (the owner, 13 October 2026: "an application in which I log in as the administrator and look at the source from the container ... the check of the container at every start").**
*The container is made anew - `NINUXSRC3`* (tools/source_container.py): not one locked zip any more but every file from a
sector of its own, each hidden by a stream of its own, and the list at the end, hidden too - so that the system can
open one file without the others. The key is PBKDF2-HMAC-SHA-256 of the passphrase (the one line of
build/key/archive.pass) with 16 bytes of salt and 20000 rounds; block B of the stream of thing F is
SHA-256(key | F | B); the list keeps for every thing its sector, its length and its SHA-256. A text under 16 MB is
never squeezed (kernel/Kernel.kasm is read as it lies); other things from 1 MB on are (deflate). The header's sum over
everything that follows is as before: `check` needs no passphrase. The containers of before (`NINUXSRC1`, `NINUXSRC2`)
are still read by the tool. **`pyton/locked.ptn`** is the same reckoning in PyTon (lk_key, lk_check, lk_open,
lk_sum_*), a library of py2asm; the tool checks itself against it before it makes anything.
**The object described (PARADIGM 8.2)** - `source`, a program (type icon, kind app, label Source) in the drawer
`system`; sockets draw and open; no DATA of its own, nothing kept: the passphrase lives in memory until the key is
made and is then forgotten, the key until the program is closed. Its interface is drawn by hand as the other programs
of before the standard are (9.1) - it becomes a page with them (T123). **What it does**: reads the header; asks for
the passphrase (shown as stars); makes the key and sets it against the 16 bytes of the header - a wrong passphrase
shows nothing; then the list of all things with their sizes, narrowed by the letters typed; Enter opens a thing 16 KB
at a time (UTF-8 shown in the system's letters: Cyrillic, dashes, quotation marks), up / down / left / right move, a
long thing keeps eight parts as lines and reads the earlier ones again when they are asked for (a program has 8 MB);
Tab reckons the SHA-256 of the whole thing and sets it against the list's: WHOLE or CHANGED. Squeezed things are
listed, not shown. **The kernel** hands sectors over and knows no passphrase: programs function 0x20
(`source_service` in kernel/New.kasm, PyTon `source_read(sector, sectors)` -> where they lie in the program's memory,
read with peek) gives only the sectors of the container the start found (`source_sectors`); with no container it
gives nothing. **The check at every start**: k_words entry 8 (kernel/suits/Words.kasm), called from `desk_first`
through `source_boot` - the header read, every sector of the container read 64 KB at a time and summed with the
kernel's own `sha256_block`, a dot every 32 MB, then `whole (N s)`, or in red `CHANGED`, or `no container on this
disk`, or `NOT checked` when the disk did not give it. *Seen in QEMU* (test/qemu/q_v3_source0/1/2.txt on
build/work/stick_trial.img, which `python test/try/source_check.py --stick` makes with a TRIAL passphrase - never
the owner's): the start says "249 MB ... whole (37 s)"; a stick with one byte changed says CHANGED; disk.img alone
says no container; Source refuses a wrong passphrase, opens the list of 1251 things with the right one, narrows it,
shows pyton/locked.ptn and docs/OPISANIE.md (Cyrillic), reckons a sum (pictures: docs/pictures/source_*.png).
*Proved under Python* (test/try/source_check.py, 17 checks): the program's own functions against the files of the
project, a changed byte found. pyton/test.py locked_example: the same by Python and compiled. The key takes 1.8 s
as a Windows program, about half a minute in QEMU. `pack --all` (with the history, 737 MB) made, checked and its
bundle taken out whole. *Found on the way*: a list of 150000 numbers and its copy do not fit into a program's 8 MB -
the list is read in parts. **Not by the standard and said so**: the door to the container is assembly in the kernel
itself, as the database's is (PARADIGM 9.4) - 16 + 40 lines; the kernel has 616 bytes of room left.
**Not seen on the Y520**: how long the check takes from a real stick (QEMU says nothing about that), and whether the
kernel's disk reading reaches 1 GiB into the stick there. **Not done, in the owner's order**: the map of the disk
(who owns which stretch), the system taking the whole internal disk on `update GO`, the cabinet closed by the
administrator's passphrase; the passphrase of Source is the line of build/key/archive.pass - whether it is to be the
same as the system's Administrator is his to say; the project is still on the PC and on GitHub (never deleted
without his yes).
- [ ] **v3.1.95** **The source on the stick is locked; the sources of the programs no longer lie in the system in the clear (the owner: "from this version on the source is kept on the stick together with the build ... make sure it cannot easily be taken out if someone clones it").**
Read first: the stick already carried the whole source (tools/source_container.py, written by Puffus 1 GiB from
its start) - **as a plain zip anyone who held or cloned the stick could open**. Since this version the container
is `NINUXSRC2`: the zip locked with OpenPGP AES-256 (the passphrase stretched 65 million times), a header with
the length and the SHA-256 of the locked part, the version and the day. The passphrase is the one line of
build/key/archive.pass (the owner's; never in git, never on the stick); without it `pack` refuses - an unlocked
container is never made. Inside, besides every file git knows: `_key/build.key` (the key the Sentinel's list is
signed with) and, with `pack --all`, the whole history as a git bundle. `check` needs no passphrase (the sum),
`unpack` does. *Tried*: packed with the history (702 MB), checked, opened again, files and the key compared
byte for byte, the bundle verified by git; none of the words looked for (`wire_service`, `def main`,
`Kernel.kasm`, the mark of a zip) is found in the container. Puffus needs no change (it writes the file as it
is). **In the image**: the 32 program sources the build put into the drawer `project` as objects are left out
(`--sources-clear` brings them back). **Still readable on a cloned stick, said plainly**: the 25 source objects
the system came with from v2.9.59, the pages and scripts (they are text by their nature - the kernel reads them
as text), the 7 papers of the drawer `project` (todo, directive, paradigm ...), and all machine code. Closing
those means the whole cabinet locked and a passphrase typed at every start - not done, the owner decides.
**Not done of what was asked, and waiting for the owner's word**: the whole stick / the whole disk taken by the
system as memory is; a sum for everything that takes room, checked at the start (the Sentinel checks the kernel,
the suits and the system objects - not the database's place, not the container, not what a person saved);
nothing was deleted from the PC or from GitHub.
- [ ] **v3.1.94** **The Relay: NinuxOS reaches the outside through a program on another machine - first step, in QEMU (the owner: "the next priority is a Windows Relay program that makes the requests to the internet; from Ninux we connect to the relay only ... no connection protocols that are known already").**
NinuxOS knows no IP, DNS, TCP or TLS. It has **one wire** and on it only parcels of ours go (docs/PROTOCOLS.md,
part 10, proto `nx.far/1`: hello / here, ask / got / no; a frame is a line `~LENGTH` and the parcel).
**The kernel**: programs function 0x1E / 0x1F, `wire_service` - a text sent on the wire, what has come taken
from it; PyTon has `wire_put`, `wire_has`, `wire_take`. **`pyton/reach.ptn`**: `reach_hello`, `reach_ask`,
`reach_step`. **`apps/Reach.asmo`** (the program Reach, on the desk): an address typed, Enter asks; the text that
came, with up / down / left / right; down at the end brings the next part; Tab keeps it as a text object.
**`relay/relay.py`** (Python alone, so the same file is the relay for Windows, Linux and macOS): fetches the
address with what that machine has and gives back the words of the page, 12000 letters at a time, in
Windows-1251 as the system keeps texts. *Tried in QEMU* (`q_v3_reach1.txt`, `q_v3_reach2.txt`,
`q_v3_reach3.txt`): a page of a trial server with Cyrillic in it; a text of 32499 letters brought in parts; an
address that is not there (404 shown); **example.com from the real internet**; a name no machine has (the relay
says no, with the reason); what came kept as the object `far_examplecom`; no wire at all - the program says so.
**The wire today is the second serial port**, which QEMU hands to the relay as a TCP port - a trial wire.
**Not done, and not to be taken as done**: on the Y520 there is no wire yet - Reach will say "this machine has no
wire". The real wire is the USB cable of `link` (written in v3.0.74, never run on a real machine); the owner has
a USB-C cable. The relay is not paired with a key, the DATA is not closed, only text is given, and one program at
a time has the wire. The relay for Android is not begun.
- [ ] **v3.1.93** **The cabinet is not "full": what overflowed was the build tool - corrected, and tried (the owner: "what is the trouble with our cabinets and drawers, something always overflows ... a dynamic table? try").**
Claude had said the top of the cabinet (63 places) was full and that a save was lost because of it. **Read and
tried, that was wrong.** The kernel has long had the dynamic part: `cabinet_line_new` gives a new object a line in
the table of the cabinet and, **when that has no room, in the first drawer that has** - and an object is found by
its name wherever it lies. *Tried in QEMU* (`q_v3_room1.txt`, `q_v3_room2.txt`, `q_v3_room3.txt`, a written copy):
with the top at its 62 places, four pages are saved from Interfacer, each with two more texts right after it -
all twelve objects land in the drawer `archive`, are there after a new start, are shown by `view` and loaded back
by Interfacer. So the cabinet is as large as its drawers together (62 + 63 for each), and a save past the top is
neither refused nor lost. **What did overflow**: tools/build_disk.py put every new object at the top only and
stopped with "no free place" - four times this session. **It does as the kernel does now**: the table of the
cabinet, then the first drawer with room (never `samples`, which new drawers are made after); tried on a copy:
five objects added past a full top go into `archive`. The table itself is also not bound to 63 lines in the
kernel (its room is reckoned from the size the table says of itself), but the loaders read four sectors and the
table lies at a set place in memory with the map after it: growing it means changing the start of the system, and
with the drawers there is no need. **Still to decide (docs/FLOW_NOTES.md, point 1, corrected)**: a person's own
things go to `archive` only because it is the first drawer with room - a drawer of the person's own, first in the
row, would be the right place; and when every drawer is full the kernel says "make a drawer" - shall it make one
itself. **Not found**: why the design `greeter_i` was missing once after a restart (three saves in a row reach the
disk; the cabinet was not full) - the design lies inside the page since v3.1.92, so nothing depends on it.
- [ ] **v3.1.92** **Interfacer updated, and a project made through Interfacer and Studio from nothing to a working page (the owner: "as easy as putting a construction set together - writing the code is to be the hardest part").**
**Copies first**: backup/v3.1.91/ - Interfacer's source and listing, the listings of Studio and NET, as they were.
**Interfacer** (apps/Interfacer.asmo, compiled by the new py2asm now; the look of the system): everything the first
one did it still does - Text, Title, Box, Button, Delete, Save, Load, colours, moving, sizing; a design `NAME_i`
it saved still loads. **New**: the parts **Field, Tick, Switch, Slider**; every part has a **NAME** (what the code
calls it) and what it **DOES** (the name of a function), typed in the panel (Tab goes from line to line);
**Show** (saves, NET shows the page) and **Code** (saves, Studio opens it). **The code that need not be written by
hand, Interfacer writes**: for every tick, switch and slider the lines that make it work; for every function a
part names, an empty `def NAME():` with an example made of this page's own names; what was written in Studio
under the line `# -- yours --` is kept at the next Save. The design lies inside the page itself (lines `#i`): one
object, not two.
**The road tried whole in QEMU** (`q_v3_flow1.txt`, then `q_v3_flow2.txt` on the same written copy; pictures:
docs/flow_interfacer.png, flow_studio.png, flow_page.png): the project "greeter" - a title, a field `who`, a
button Greet that does `greet`, a text `out`, a tick, a switch, a slider - put together with mouse and keys; Save;
Show; after a new start Load brings it back; Code opens it in Studio; two lines are typed into `greet`; F2 saves;
F5 shows it; "Maria" is typed, the button pressed - **the page says "Hello, Maria"**.
**Found by using the two, and put right**: Code and Show with an empty field wrote an empty page over the one that
was there; the design was not saved at all because the top of the cabinet was full; a button and a field stood
side by side instead of one under the other; with no look chosen the page was white on white.
**For the owner to decide - docs/FLOW_NOTES.md (in Bulgarian), eight points**: the cabinet is full (where do a
person's own things go); Studio does not know the name of what it opened (F2 asks for it again); the old PyTon of
pages does not take a function's answer inside a sum of texts; NET lays blocks from top to bottom only; a tick, a
switch and a slider are buttons with text in a page, not the theme's elements; Studio's preview is cut at the
left; is an element of a page an object of its own or a part of its page; **Studio itself is not updated - it
exists only compiled, and "update" means writing it anew (T123)**: what it must be able to do is now known from
working with it. *Not run*: on the Y520.
- [ ] **v3.1.91** **The theme in EVERY program that has a window - the compiled ones too (the owner, for the third time: "I want all programs that do not run on the whole screen to use the theme ... every one of them has an element - a button, a field to type in, a slider - that must be replaced, in what is seen, by an element of the theme").**
Most programs of the system exist only compiled: their colours are numbers in their code, their buttons and fields
rounded blocks they draw themselves. So it is done where every one of them draws - **in the kernel's own two
drawing functions and its text**: (1) **a colour a program names is drawn as the colour of its ROLE in the look
that is on** - the kernel has a table of the 93 colours the system's programs use (read out of their listings and
sorted: ground, panel, panel_hi, line, accent, on, warn, bad, text_dim, text) and the ten colours of the look,
which the desk tells it when it starts and whenever Settings changes the look (the programs function 0x1D;
PyTon `look_tell`); (2) **in a look of glass every rounded block - what a button, a field, a chip, a plate is -
is drawn as glass**: the block in the colour of its role, a shine in its upper half, a bright rim along its top;
large blocks (panels, windows) get the rim. **The windows' own frames and bars are drawn by the same functions,
so they follow too.** Nothing of any program was changed for this - Studio, NET, Interfacer, Mail, Device,
PyNamp, Tuner, Widgets, Console, Calc, Paint and the rest draw as they always did, and what reaches the screen
is the look. Until the desk has told the kernel a look, everything is drawn as before. The kernel grew by 976
bytes (1.1 KB of room left).
*Proved in QEMU* (`q_v3_lookold.txt`; docs/look_everywhere_studio.png, look_everywhere_interfacer.png): Studio,
Widgets, Mail, Device, PyNamp, Base and Interfacer opened in the look glass - frames with their rim, buttons of
glass, the acting ones in the accent, no fault. **What it is not, said plainly**: the glass in the programs is
drawn by the kernel from the look's colours - the theme's element PICTURES (`gl_button`, `gl_field` ...) are used
by Theme, the taskbar and the desk's menus; inside the other programs they come with each program's rewriting by
the standard (T122, T123). A block with square corners only changes its colour. A colour that is a program's
matter and happens to be one of the system's (a paint of Paint's) is drawn as its role too - to be seen on the
Y520 and named. docs/TEST_NOW.md is the list of what to try. *Not run*: on the Y520.
- [ ] **v3.1.90** **The version to test: every program that follows the look opened and seen, the desk's menus of glass, and one list of what to try (docs/TEST_3190.md).**
The owner: "do everything to the end - if it is not ready, what am I to test? Finish, and give me the version in
which I can test everything." **Done for it**: (1) every one of the programs turned to roles in v3.1.89 was opened
from the desk in QEMU and looked at - Bags, Socials, Files, Npad, Auth, Base, Sudoku, Chess, Solitaire, QR, Dock,
one of the planned ones: all start, draw, close; no error of PyTon, no fault (`q_v3_all_open.txt`, one sheet of
the pictures); (2) **the menus and cards of the desk are glass** in the look glass - the start menu, the menu of
the desk, the menu of an object, the notice - drawn with the theme's frame of nine pieces, in the other looks the
plain blocks (`q_v3_glassmenu.txt`); (3) **docs/TEST_3190.md** (in Bulgarian, for the owner): what to try on the
Y520, point by point, with what is to be seen at each - the look and its changing, the database, Photon's sixth
switch, the rest - and, at its end, what is NOT in this version, so that it is not looked for.
**Not in it, and not small**: the bars and frames of windows (the kernel's), the 35 objects that exist only as
assembly, the elements inside programs (drawn by hand still; only their colours are roles). These are the
rewriting by the standard (T122, T123), not a touch-up. *Not run*: on the Y520 - that is what this version is for.
- [ ] **v3.1.89** **One look for the whole system, changed in Settings, followed by itself (T124; the owner: "if I have a system theme, why is it not updated automatically everywhere ... with a few clicks in Settings everything that uses it must switch to the other by itself").**
**How it is made.** One place says what the system looks like: the style object `theme` - the one Settings has
always changed (Screen > Look). Its first lines now name the look and give its colours by ROLE (accent, on, text,
text_dim, ground, panel, panel_hi, line, warn, bad) and the prefix of its elements. **A program carries no colour
of its own**: it asks for a role, and draws an element by its kind (`pyton/look.ptn`: look_load, look_colour,
look_element, look_slider, look_frame, look_changed); the elements are the theme's objects, their pictures drawn
straight from where they lie in the object (`image_part`, mixed with what is under them by the kernel's own
picture call). A look that has no element objects (night, day, ocean) still works: the element is drawn from its
colours. **The looks: Glass, Night, Day, Ocean** - a button for Glass is added in Settings; with no look chosen
yet on a machine the system's own, glass, is taken.
**What follows the look now (27 programs with PyTon source, 290 colours turned into roles by `tools/to_look.py`):**
Desk2 (the taskbar: glass in the look glass, plain blocks in the others; menus, cards, the notice), Base, Based,
Files, Npad, Bags, Socials, Dock, Layers, Sudoku, Auth, Solitaire, Chess, QR and the thirteen planned ones.
**At once, while they run** (they have a way to draw themselves anew): Desk2, Base, Files, Npad, Sudoku, Auth,
Solitaire, Chess, QR, Theme; the others when next opened. What a game shows as its own matter - the squares of a
board, the suits of cards, the dots of a code - stays its own.
**The program Theme** (start menu > System programs; apps/Looks.asmo; "I told you to make an application that
shows it as a demo"): the name of the look that is on, its ten roles, and every element in its states - buttons
that go down, a field to type in, a tick, a switch, tabs, a slider to drag, plates, on a frame of the theme; T
opens Settings. *Proved in QEMU* (`q_v3_looks.txt`, `q_v3_lookall.txt`; docs/look_glass.png, look_night.png,
look_day.png): the system starts in glass; in Settings Night, then Day, then Glass are chosen - each time the
pages, the taskbar of the desk and the program Theme are the new look by themselves, and nobody is asked.
**What does NOT follow the look yet - said plainly:** (1) the 35 objects that exist only as assembly listings
(Studio, NET's own frame, Calc, Notepad, Paint, PyNamp, Tuner, Widgets, Mail, Console, Photon's bar ...): their
colours are numbers in their code - they follow when they are written anew (T123 for Studio and NET; the rest a
list of their own); (2) the bars and frames of windows, which the kernel draws; (3) the icons programs draw of
themselves; (4) inside the programs the elements are still drawn by hand - only their colours are roles; buttons
and fields as element objects come with each program's rewriting by the standard (T122); (5) the menus of the desk
are plain blocks in every look, not glass. *Found on the way*: a look laid into the cabinet by the build made the
kernel ask for the administrator at every change - so the build lays none, and the first choice makes it the
user's own; `pyton/look.ptn` is source compiled into each program, which the standard (6.3) does not want - it
becomes a function of the system with the shower of pages. *Not run*: on the Y520.
- [ ] **v3.1.88** **The theme glass harnessed in the system (the owner: "I like the theme, but I do not see it harnessed in the system in the last update").**
He was right: v3.1.87 only laid the theme's objects in the cabinet. Now it is at work where today's system can show
it. **The taskbar of the desk is glass**: the wallpaper shows through it, a bright rim runs along its top, the
start button is the theme's accent, the shell's button and every running program are chips of glass - the one
that has the keys in the accent - and the clock stands in a darker pill. Desk2 draws it with pictures of the
theme (`gls_bar`, `gls_start`, `gls_shell`, `gls_chip`, `gls_chip_on`, `gls_clock`: objects of type image whose
every dot says how solid it is - the kernel has mixed such pictures with what lies under them since v3.0.78);
because glass cannot be drawn twice over itself, the desk keeps what the wallpaper shows under the bar and puts it
back before every drawing. With the theme taken out of the cabinet the taskbar is as it was. **The pages NET shows
have the theme's colours**: the shared look `theme` (pages/Theme.asmo) is the theme glass now; `theme_night`,
`theme_day` and `theme_ocean` are still there, and Settings chooses among them as before. *Proved in QEMU*
(`q_v3_glassdesk.txt`; the picture is docs/theme_glass_desk.png): the desk with the glass taskbar, a program
started (its chip in the accent), closed again, the start menu opened - nothing grows more solid from being drawn
again. *Not glass yet*: the menus and cards of the desk (drawn by the desk with plain blocks of any size), the
windows' bars (the kernel draws them), the insides of programs, NET's pages beyond their colours (no round
corners, no see-through there) - the elements proper (`gl_*`) wait for the shower of pages to be written (T123).
*Not run*: on the Y520.
- [ ] **v3.1.87** **The system theme `glass`: the elements of an interface as objects, the first things written by the standard P1.**
The owner (13 October 2026): "for a start make a system theme with elements, based on iOS 26 - so we shall have
material for Interfacer, and a strictly typed theme for the operating system that looks like iOS 26 ... a new
design, like Apple's" (the theme of before the crash went with the chats that were lost). **Made**:
`tools/theme_glass.py` reckons every dot itself - clear glass over what lies behind, round shapes, a bright rim at
the top fading to the bottom, a shine across the upper third, one accent colour; no picture of Apple's is used.
**Ten elements, each a functional object** (`type:element`, `theme:glass`, `standard:P1`; DATA one raw block,
its parts named in `parts:`): `gl_button` and `gl_go` (the button that acts: up, down, off), `gl_field` (plain,
with the keys; its text 128 letters, kept on leaving), `gl_tick`, `gl_switch`, `gl_slider` (groove, groove full,
knob; its value 0 .. 1000), `gl_tab`, `gl_panel`, `gl_bar`, `gl_plate`. **The typed theme**: docs/PARADIGM.md,
rule 5.8, says for every kind of element which parts it must have and in what order - a new theme makes the same
kinds with the same parts, so what is written for one theme works with another. The theme's numbers (accent,
text, glass, rim, corners, heights) are the object `glass` (`type:theme`), and `theme_glass` is its style sheet
for the pages NET shows (colours only: NET has no round corners and no see-through). They lie in the drawer
`system` (the top of the cabinet is full). **To look at**: `docs/theme_glass.png` - the elements over a wallpaper
like the system's. *Proved*: the build puts the twelve objects in; the system starts; `view glass` in the shell
shows the object whole, META and numbers (`q_v3_glass.txt`). *Not made yet - nothing shows these elements*: NET
does not know an element object, Interfacer does not load them, Studio does not give them functions.
- [ ] **T123. Studio and NET written anew by the standard (the owner, 13 October 2026: "it seems we have to
  rewrite Studio and NET by the standard").** The shower of pages has to know element objects - their states,
  their values in their own data, their functions in sockets - and Studio has to load elements into a page as its
  children and give them functions; Interfacer to take a picture and put out an element. The ones that came with
  v2.9.59 stay beside them until the new ones do all the old ones do (PARADIGM 7.3); their listings are in
  objects/NET.asmo.kasm and objects/Studio.asmo.kasm.
- [ ] **v3.1.86** **The paradigm written down as a standard: docs/PARADIGM.md, P1 (the owner: "write the paradigm down first and go by it").**
"Strict rules how everything is written, standardised ... if something has to be done differently because it does
not suit the system or its architecture, we change the standard, go through everything and bring the functional
objects up to the new standard." **docs/PARADIGM.md** is that standard: what everything is (a functional object:
data + functions), the ASMO object and its META, **DATA as one raw block whose parts are said in one common
language (`parts:` in META: name=kind@start+length)**, values and states (an element keeps its value in its own
data; states are data; a value lives in memory and goes to the disk only as the program needs - never, on leaving,
or at once), known or hidden (the line `parts:` there or left out), the interface (a page; elements are objects
made in Interfacer, children of a page, their functions in sockets set in Studio), programs (named sockets; what
several programs need is an object, not copied source), the kernel (small; suits; nothing of the owner's
replaced), and how the standard is changed. Every rule says whose it is: **[owner]**, **[proposed]** (Claude's,
standing until the owner changes it), **[open]** (nothing is built on it). Section 9 lists what is not by the
standard yet; section 10 what the owner is to decide. DIRECTIVE.md points to it; the build puts it into the
drawer `project` with the other papers.
**Interfacer and Studio read and run as they are** (`q_v3_interfacer.txt`): Interfacer puts a page together with
the mouse out of four kinds of part it draws itself (Text, Title, Box, Button), moves, sizes and colours them, and
saves the page (HTML + CSS) and its design; Studio is the place where PyTon programs, pages and style sheets are
written, run and saved, with the objects of the cabinet listed beside. **What the owner described and is not
there yet**: Interfacer does not take a picture and does not put out an element as an object; there are no
sliders, ticks or fields among its parts; Studio does not load elements into a page or give them functions; and
NET - the shower of pages, of the transpiler that was lost - knows `img`, `button`, `input` of its own, not
objects that are elements. That last one is the question of architecture: the pages' shower has to learn element
objects, and NET itself cannot be rewritten as it is.
- [ ] **v3.1.85** **The paradigm: what Claude wrote does not follow it - the audit, and the first step of putting it right (T122).**
The owner: "I am not convinced you follow the architecture I explain at all - quite possibly none of the files you
write is written by the OP paradigm through functional objects ... inside it is a mishmash of PyTon and ASM rather
than ASMO + web interfaces + system object functions." **He is right.** Set against DIRECTIVE.md and the
architecture paper ("Data + Functions = Functional Object"; interfaces are HTML + CSS with PyTon where a web page
has JavaScript; between programs a relay; everything an object of the cabinet):
- the programs Claude wrote (Base, Based, Sudoku, Auth, Solitaire, Chess, QR) are ASMO objects only on the
  outside: two sockets (draw, open), one loop inside, their state in globals, DATA empty; **not one of them has a
  page - every interface is drawn by hand with fill and text**;
- the libraries (sql, tables, basedisk, based, basehere, parcels, parcelhere, packed, notices) are **not objects**:
  their source is compiled into every program that names them (the SQL engine lies once in Base and once in Based);
- the tables of the database are text in a region of the disk, not objects (the place was the owner's word; that
  the tables have no header and no META was Claude's shortcut);
- the relay and the database's door to the disk are assembly in the kernel, not an object, not even a suit.
- [x] **T122. Put right, one thing at a time, each to the end: an interface is a page (an object of type page:
  HTML + CSS + a PyTon script); what a button does is a named socket of a functional object
  (`onclick="object.socket"`); a thing several programs need is an object with sockets, not source copied in;
  what an object keeps is in its DATA and META or in other objects of the cabinet.** Order: Base first (a page;
  the object `base` with the sockets ask, add, ...; a table an object), then Based folded into it, then the five
  small programs, then the libraries as objects.
  **Closed, 14 October 2026 (v3.2.12)**: Base is a page of its own with sockets (v3.2.06); Based folded into Base
  as the one engine object (v3.2.07); the five small programs are not made into NET pages - the owner decided
  (14 Oct) the small games and full-screen 3D programs belong to META, not NET, so that step does not apply; the
  libraries as objects are written both ways he asked for - an object that serves (pyton/serve.ptn, Notifier,
  v3.2.11) and a library of compiled code loaded and called directly (py2asm --library, lib_load, Wordkit +
  Libtry, v3.2.12). **Next, by the owner's own word of 14 Oct: the Relay (the real USB wire, through Link).**
**The first step, made and tried (a trial, behind the key P of Base; nothing taken away):** Base writes its
interface as a page object (`basepage`: a field, buttons, the answer) and has NET show it
(`open_with("net", "show", ...)`); the button Ask is `onclick="base.ask"` - **NET calls the socket `ask` of the
object base, the socket carries the statement out and writes the page anew with the answer in it, the link Show
opens it.** In QEMU (`q_v3_basepage.txt`) that whole round is seen to work: the page, the call of the socket
(`base.ask` in the log), the page with what the socket said. **What does not work yet**: the statement typed in
the field does not reach the socket - the page keeps it with `save_object("dbask", ...)` as the owner's page
Curtain keeps its settings, and the socket finds no such object. How a page hands a text to an object is the next
thing to read (NET is of the old transpiler: its behaviour is found by trying). *Not run*: on the Y520.
*Learnt*: `onclick="base.ask"` starts the object in a task of its own; `reload()` shows the page as NET has it,
a link to the page reads the object again.
- [ ] **v3.1.84** **Photon: what is added acts on Photon's own scene - a sixth switch, "half"; the scene of v3.1.83 taken out.**
The owner: "all these things have to act on the scene - what do I want the PhotonLab demo for when I press 6 to
9." v3.1.83 had hung a scene of Claude's own behind the keys 6 .. 9 of Photon: **wrong a second time, and taken
out whole** - the kernel, the suits k_words and k_rays and the PyTon runtime are again exactly as they were in
v3.1.79 (the functions 0x1D and 0x1E, `rays_cores`, `rays_chip`, `picture_part`, the "p!" door of `chips picture`:
gone; the words `shapes` and `chips picture` are as the owner tried them). **What is added now is a switch like
the owner's five, on the same scene: `6 half`** (bit 32 of Photon's switches, off when it starts): every second
dot of every second line is coloured - the light, the floor, the move over time, all as they are - and written to
the four dots it stands for; the spots are still drawn to the dot. Photon's frame is nineteen parts in twenty the
colouring of dots (docs/PHOTON.md), so: **in QEMU on four cores 17 - 21 pictures a second with it off, 48 with it
on**, the same scene with the edges a little coarser (`q_v3_photon_half.txt`: on, with the floor as points, with
temporal off and the camera moved, off again - every other switch works beside it). Made as doors, not as
changes: the end of a dot and the end of a line in the colouring loop, the bar, each as long as what stood there,
and one more pair in Photon's own table of keys. *Not run*: on the Y520.
**The names**: Claude had written "Morton order" for MORT - a guess, and wrong. In the owner's own conversations:
PPCI = Passive Photonic Colander Interface, MORT = Mechano-optical Reactor Transmission, LEAP = Laser-Enhanced
Photoelectric Amplifier. docs/PHOTON.md says so now.
**The owner's conversations about graphics, put together** (outside the system, in `Ninux/deepseek/graphics/`,
made by `deepseek/graphics_pick.py`): 255 conversations of 1127 taken by their words (shaders, GPU, photon, 4D,
5D, tesseract, voxels, rendering ... and not mostly trading), their 11,390 pieces of code copied into one folder,
each looked at without being carried out - 2,596 read as what they say they are (Python compiled; what each
needs is said), 324 do not, the rest (JavaScript, C, shaders, texts) only counted: there is no node here.
`INDEX.md` there lists every conversation with its words and its pieces; `LEFT_OUT.md` the 267 that came near.
*Not done*: reading them one by one, and carrying any of the code out - the owner is to look first.
- [ ] **v3.1.83** **ONE Photon (the owner: "there will be no separate program - it will be one program; you will build on it").**
PhotonLab is gone. What it had is **inside Photon itself**, on Photon's own bar, beside the five switches, which
stand as they were with everything behind them:
  `1 PPCI  2 MORT  3 temporal  4 depth  5 plane  a/d w/s z/x r q` - the owner's points of light, untouched;
  **`6` rays by all the cores, `7` rays by the graphics chip (Intel, generation 9), `8` rays, a turn worked out
  once and kept, then only shown, `9` rays with a veil of light, `0` back to the points** - the spheres joined
  smoothly and drawn by rays (T97), which until now were the words `shapes` and `chips picture`.
The frames a second on the bar are of whatever is on, so every way can be set against every other; the right end
of the bar says which way is on. **How it was built on, not in place of**: four doors into Photon's own code, each
exactly as long as what stood there - the frame (`call photon_frame_timed` -> `photon_frame_way`), a key that is
none of Photon's (`photon_more_keys`), the end (`photon_leave`: the chip is let go) and the bar
(`photon_bar_more`) - all in kernel/New.kasm; the drawing itself in the suit k_words (its entry 8), the chip
through `rays_chip_call`. Nothing of Photon was taken out. The kernel grew by 432 bytes (1.5 KB of room left).
*Proved in QEMU* (`q_v3_photon_ways.txt`, four cores, started with `sgpu photon`): the points 21 - 25 pictures a
second with their switches and camera working after the rays were on and off; 6: 22 a second; 8: 100 a second once
the turn is kept; 9; 7 says "no such chip" and nothing breaks; q ends it. *Not run*: on the Y520 - there 7 is the
one that matters. *Seen, and so before this version too*: in QEMU the icon on the desk asks for Photon and
nothing is seen (`[photon] asked for by the desktop app`); the word of the shell starts it. *Still to build on the
points themselves* (docs/PHOTON.md): the three levels of colour at once, tiles of sky, a measure inside the step
that costs nineteen twentieths of a frame.
- [ ] **v3.1.82** **The owner's Photon read: docs/PHOTON.md (nothing of it changed).**
The owner: "now read it - this is the test engine; you may change the scene, but you may not take functions out:
we are after the most pictures a second with no GPU support from NVIDIA ... the functions stay, build on top with
yours as you see fit ... the things we thought out before stay, so that we see what results in optimisation and
architecture they can lead the engine to." Read: the engine in kernel/Kernel.kasm from `photon_memory` to
`photon_bar`, and run in QEMU (`q_v3_photon_read.txt`: `sgpu ptest`, `sgpu photon`, the switches, the camera).
**docs/PHOTON.md** says what it is (points of light, every body a cloud of points drawn as round spots, every
core doing a part), a picture step by step (camera, phase, points -> tiles of 64 x 64, tiles -> screen), what a
dot's colour is made of (the point's colour times the light baked per column and phase, the floor as a plane, the
move towards the new colour over time, the table at the end), the five switches (1 PPCI, 2 MORT, 3 temporal,
4 depth, 5 plane) and what each turns on, and the numbers: in QEMU on four cores a frame is 42.0 ms - points ->
tiles 2.3, **tiles -> screen 39.7** - 21 pictures a second. So the colouring of every dot of the screen is where
the time goes: about a hundred instructions a dot, one level of colour at a time.
**To build on it, in this order (not begun)**: (1) the three levels of colour at once with wide instructions, as
a new switch beside the five so both ways can be compared by a key; (2) a tile of sky drawn by rows, a tile
nothing changed in not drawn again; (3) a measure inside step 4 in `sgpu ptest`; (4) spots drawn by rows; (5)
half the dots shown double, as a switch; (6) Intel's chip for the colouring - blind without the Y520, last.
One name in the listing is wrong and noted: `photon_desk_start` is "the floor for this dot".
- [ ] **v3.1.81** **Photon is the owner's again: v3.1.80 undone where it was wrong.**
v3.1.80 wrote a new program and put it in the place of Photon - the program the owner designed (points of light
drawn by every core, the SUB-GPU, the Photon engine of the kernel that `sgpu photon` and META stand on). He had
said "implement it in the application Photon"; Claude took that for "write Photon anew", did not open the Photon
that was there to see what it is, and replaced it. **A mistake of Claude's.** Nothing of the owner's was lost:
his Photon lies in the base image the build starts from, and from this version on it is again the object `photon`
on the desk, byte for byte as it came - `[photon] asked for by the desktop app` in QEMU. What v3.1.80 wrote is
kept beside it, **as PhotonLab** (apps/PhotonLab.asmo, in the drawer `planned`; the kernel's two functions for it,
0x1D and 0x1E, stay): one scene of spheres drawn five ways with the pictures a second of each. It is not Photon
and does not stand in for it.
**To do, and not begun: the ways of drawing put INTO the owner's Photon** - which means first reading what his
Photon is and does (its engine in the kernel, its tables, how a program enters it, what it eases), and then asking
him where each way belongs in it. Photon came compiled by the transpiler that was lost: to change it, its part in
the kernel is what can be extended.
*The rule, written down*: a program of the owner's is never replaced; before anything is added to one, it is opened
and read; "put it into X" means into X as it is.
- [ ] **v3.1.80** **Photon written anew: everything we have thought up for 3D, in one program (T92, T96, T97, T101; the owner's word).**
The owner: "everything that concerns 3D acceleration - put it into the application Photon; change the scene if you
must, but let all the tricks we have thought up about 3D be inside one application that works and whose working is
easy to test." The Photon that came with v2.9.59 (compiled by the lost transpiler) is replaced by
**apps/Photon.asmo**, in PyTon. **One scene - three spheres joined smoothly, drawn by rays, no triangle (T97) -
drawn five ways; the keys 1 .. 5 choose, and the line under the picture says how many pictures a second each way
gives on this machine:**
  1 *PyTon alone* - the formula in the program itself, a dot at a time, 64 x 40 dots, seen while it is drawn;
  2 *all the cores* - the same formula in the suit k_words, 320 x 200 dots, the lines dealt out among the cores;
  3 *the chip* - the same formula as a kernel for the execution units of the graphics chip, sixteen dots at once
    in each of 4000 threads (Intel, generation 9: the Y520);
  4 *worked out before* - eight pictures of one turn reckoned once and kept, then only shown ("blocks worked out
    beforehand, loaded like video": the photon maps of META);
  5 *two layers* - the cores' picture with the level T of our colour ARGBT laid over it, a veil that moves with time.
Arrows move the first sphere (the kept pictures are then worked out anew), SPACE stops the time, a double click on
the bar makes the window whole. **What it stands on**: the programs function 0x1D (a picture of `shapes` for a
program, by the cores: the spare entry of k_words) and 0x1E (by the chip: open, one picture, close - the proven
road of `chips picture` in k_rays, entered as the word `p!`; what the word would say is not put on the screen);
PyTon: `rays_cores(picture, which 200 lines, nine thousandths)`, `rays_chip(what, picture, nine thousandths)`,
`picture_part(picture, x, y, times, first line, lines)`. The kernel grew by 320 bytes.
*Proved in QEMU* (`q_v3_photon.txt`, `q_v3_photon2.txt`, four cores): way 2 - 14.5 pictures a second; way 4 - 46;
way 5 - 14.4; way 1 draws a whole picture (far slower than one a second there); way 3 says "no such chip here
(Intel, generation 9): press 2" and nothing breaks; the sphere moved by the arrows; made whole; the words `shapes`
(22.2 a second) and `chips picture` of the shell still run. *Found on the way*: a picture of 4 MB left PyTon with
no memory - eight kept pictures, not sixteen. **Not run - and it is the part that matters: way 3, on the Y520.**
The road of `chips picture` was touched in five places to let a program in (where the centres come from, where a
finished picture goes, how it ends): the word itself must be tried again there too. *Not in it*: Vatman's circuits
as shaders (T97: not made anywhere yet); the chip's picture straight on the screen with no copy; more than three
spheres - the kernels are for three.
- [ ] **v3.1.79** **The protocols of NET as code: parcels (T55 - T60).**
`pyton/parcels.ptn`: the envelope docs/PROTOCOLS.md describes, made, written, read and checked - `parcel_new`,
`parcel_text`, `parcel_from`, `parcel_ok` (is its number still the sum of what it carries), `parcel_pieces` /
`parcel_join` (a parcel too big to go at once, as pieces, in any order; a missing or a changed piece is said). The
number of a parcel is now what the document asks - the first 16 hex letters of the **SHA-256** of its envelope and
its DATA (`sha256_hex`, in PyTon, equal to the known answers). **One function for each kind the owner named**:
a message and "seen" (T55: `msg_text`, `msg_seen`), a comment, which is always about something (T56: `cmt_text`,
nx.cmt/1), a picture (T57: `pic_image`), video - a frame, a short video, an advertisement that says of what (T58:
`video_frame`, `video_short`, `video_ad`), a sound (T59: `snd_clip`, nx.snd/1), a link - the name of a thing and
the machine that has it (T60: `link_to`, nx.link/1). **From program to program on one machine**:
`pyton/parcelhere.ptn` - `parcel_send(program, p)`, `parcel_next()` - over the relay's letter boxes; that was "the
first way" of the document's part 4, and it exists now. docs/PROTOCOLS.md has a part 9 saying so.
*Proved*: `pyton/examples/parcels_example.py` - the sums against the known answers, a message written and read,
one changed on the way found out (the data, the receiver), what is no parcel refused, every kind, a long letter in
4 pieces joined from the last to the first, a missing piece and a changed one said - the same under real Python
and compiled (10 of 10). In QEMU: Base, on R, sends itself a parcel through the relay and reads it ("a parcel
nx.msg/1: it came"). *Not made*: the signature (`sig`: a program has no call for Ed25519 yet), the closing of the
DATA to others, the carrying between machines (Meta Net), a program that uses the kinds (Socials writes its own
simpler parcels still). The tasks stay open for those. *Not run*: on the Y520.
- [ ] **v3.1.78** **Five more programs follow their window: Chess, Sudoku, Auth, Solitaire, QR (T05, T106).**
Each asks how big its window is, so it can be pulled by its corner and **made whole by a double click on its
bar**; what it draws has one size, so it stands in the middle of the window (the board, the cards, the code keep
their dots - they are not stretched), and the mouse still lands on the right square. *Proved in QEMU*
(`q_v3_whole5.txt`): all five made whole; in Chess a click on the whole screen; QR put back by another double
click. *Not run*: on the Y520. *Left of T05*: the programs v2.9.59 came with (compiled by the lost transpiler: they
cannot be changed until they are written anew), and a drawing that grows with the window instead of standing in
its middle.
- [ ] **v3.1.77** **The relay made whole: letter boxes, a row behind each name, rights, keys kept (T119; T120 and T121 written).**
`chan_service` (New.kasm): **a name is a letter box**. Texts put under one name **wait in a row** and are taken in
the order they came (v3.1.76: a new text took the old one's place). **Anyone may put; only the program of that name
takes** - the name of the box is the name of the running program that asks (large and small letters the same),
alone or followed by a dot and anything: "Based", "Base.7"; the system itself may take anything. That is the
owner's "rights through the relay, no users and no passwords": who a program is, is its name in the multiplexer.
32 places of 64 KB now; **when all are taken the oldest text gives its place**, so a box nobody empties cannot
fill the relay. PyTon: `task_mine()` - the place this program runs in. **The database over it**: a question goes
into the box "Based", the answer into the asker's own box ("Base.3"), which only the asker opens
(pyton/basehere.ptn). **Keys pressed while a program waits for an answer are kept** (`f["keys"]`) and Base acts
on them afterwards. *Proved in QEMU* (`q_v3_relay1.txt`): on switching to the relay Base puts a text into its own
box and into another's and asks for both - "my box opens: 2, another's: 0"; then the same questions as before -
3 through the relay, 1 through the cabinet, the sum right. *Not made*: the one who waits is not woken (it asks in a
loop, giving its turn away); a program that takes another's name gets its box - names are not proved (that is
T73 / the Sentinel's part). *Not run*: on the Y520.
**Written for later, as the owner said ("separate architectural decisions for later")**: T120 many channels in the
kernel - a channel for every thing that carries out code; T121 a kernel for every architecture.
- [ ] **v3.1.76** **T119 made, both roads (the owner: "both (a) and (b) - we shall see which works better, then both may stay as an option").**
**The relay of the kernel (b)**: a text left under a name in memory that is the system's own, taken by whoever asks
for that name - `chan_service` in New.kasm (the programs function 0x1B put, 0x1C take / only ask), 8 texts at a
time of 64 KB at most, the room taken once; 384 bytes of the kernel. PyTon: **`relay_put(name, text)`,
`relay_has(name)`, `relay_take(name)`**. It is not the database's alone: any two running programs can speak so.
**The engine as a program of its own: `Based`** (apps/Based.asmo): it keeps the tables it fetched in hand and
answers statements of SQL that reach it by either road - the relay, or **(a) two texts of the cabinet** (`dbask`,
`dbans`), which needs nothing of the kernel and costs two writes to the disk for every question. Its window counts
the questions by each road and says the last one. **For a program**: `f = db_far(1 or 2)`, `r = db_ask_far(f,
"select ...")` (pyton/basehere.ptn); the words of question and answer are pyton/based.ptn's (`db_request`,
`db_reply` ...: an id, the clock, the statement; the answer as JSON, a refusal as PostgreSQL's message).
**Base, R: who answers** - Base itself, Based through the relay, Based through the cabinet; R starts Based if it
does not run. **Two programs may have the database's place open**: `bd_fresh` (pyton/basedisk.ptn) reads the list
again before a save or a drop, and `db_ask` lets go of tables in hand that another has written since.
*Proved*: the words of question and answer and `bd_fresh` under real Python and compiled (9 of 9); in QEMU
(`q_v3_relay1.txt`, a writable 80 MB copy): Base starts Based, an INSERT ... RETURNING, a SELECT and a refused
statement through the relay (Based counts 3), an UPDATE through the cabinet (1), then Base itself reads what the
engine wrote - 3 rows, the sum right. *Found on the way*: two engines both answered a question left in the cabinet
(an UPDATE done twice) - Based now closes if another runs. The top of the cabinet is full (63 places): Based lies
in the drawer `planned` and is found by its name.
*Not measured*: which road is faster - on the Y520, with a clock; in QEMU both answer within the script's waits.
*Not made*: rights (who may open a channel to whom - today anyone may put and take under any name); a transaction
is the engine's, shared by all who ask; an answer over 64 KB is refused by the relay; a key pressed while a program
waits for an answer is lost; Based has no icon on the desk (it is started by Base's R, or `spawn`). *Not run*: on
the Y520.
- [ ] **v3.1.75** **The database as two calls for any program: db_open, db_ask (T108) - and what the relay still needs (T119).**
What Base did for itself - find a table in the database's place or among the texts of the cabinet, fetch it when a
statement first names it, write the tables after every statement that is not inside a transaction, free the place
of a dropped one - is the library **`pyton/based.ptn`** now: `s = db_start(io, cab)`, **`r = db_ask(s, text,
clock)`**, `db_tables`, `db_where`, `db_text`, `db_put`; and **`pyton/basehere.ptn`** joins it to the system:
**`s = db_open()`**, `db_now()`. A program of NinuxOS has the whole database with

    from based import db_ask
    from basehere import db_open, db_now
    s = db_open()
    r = db_ask(s, "select name from people where born < current_date - 6570 order by 1", db_now())

(and, for now, a name of basedisk, sql and tables among its imports: a library does not fetch another by itself).
**Base is the first program on it**: its own fetching and writing are gone, it asks db_ask. *Proved*:
`pyton/examples/based_example.py` over a disk and a cabinet played by dicts - a second "program" finds what the
first made, tables fetched as they are named, a transaction written only at COMMIT, a view and a sequence kept, a
dropped table's piece freed, a cabinet text moved to the place, a disk with no place - the same under real Python
and compiled (9 of 9); in QEMU the four scripts q_v3_baserefs1/2 and q_v3_basedates1/2 give what they gave before
Base was moved. *Not run*: on the Y520.

- [ ] **T119. The engine of the database as a program of its own, behind a relay (the owner's decision 4: "through
  the relay, no users and no passwords") - what stands in the way, found on 12 October 2026.** Read: a program
  calls another's socket (`ob_call_on`, the system's +0x80), but (1) a socket takes two numbers and gives one
  number - no text goes in or out; (2) the called object runs on the caller's stack and takes its memory from the
  caller's task, so what it keeps between calls is gone, or worse, dangling, when the caller closes; an engine
  cannot keep tables in hand that way. Two roads: (a) with what there is - the engine a running program that
  watches the cabinet's counter of changes, a statement written as a text object, the answer as another: it works
  today, but every question is two writes to the disk; (b) **a channel of the kernel between two running
  programs** - a text handed over in memory, the asked one woken, the answer handed back (a suit, not the kernel
  itself: there is little room): that is the relay the directive speaks of, and then rights are simply who may
  open a channel to whom. Claude's proposal: (b), and until then `db_ask` is the one door - when the relay is
  there only based.py changes, the programs stay as they are. To decide (the owner): (a) now or (b) first.
- [ ] **v3.1.74** **The database: dates and sequences (T108; the owner: "go on with dates and sequences").**
`pyton/sql.ptn`. **Dates**: a date is a text written 2026-10-12, a moment 2026-10-12 17:05:09 - so they compare, sort
and fit BETWEEN as they are. `now()`, `current_timestamp`, `current_date`, `current_time` (the clock is handed to
`sql(db, text, [year, month, day, hour, minute, second])` with the statement; Base hands the system's); **date +
days, date - days, date - date** (the days between); `extract(part from x)` and `date_part('part', x)` for year,
month, day, hour, minute, second, dow (Sunday 0), doy, epoch; `date_trunc('year' | 'month' | 'day', x)`;
`make_date(y, m, d)`; a column of kind `date` or `timestamp` with `DEFAULT current_date`; in a strict table such a
column takes text. A date that is none is refused (invalid input syntax for type date). **Sequences**: `CREATE
SEQUENCE name [START [WITH] n] [INCREMENT [BY] n]`, `DROP SEQUENCE`, `nextval('s')`, `currval('s')`, `setval('s',
n)`, `DEFAULT nextval('s')` for a column - a sequence is a table of one row marked "seq" (`pyton/tables.ptn`), so it
lies in the database's place and goes on after a start. *Proved*: the example, 320 statements, the same under real
Python and compiled (8 of 8); in QEMU on a writable 80 MB copy (`q_v3_basedates1.txt`, then
`q_v3_basedates2.txt`): a table whose rows take their number from a sequence and their day from the clock; **after
a new start the next row gets the next number** (100, 101 - then 102). *Not as PostgreSQL*: a ROLLBACK takes a
sequence back too (there it never goes back); there is no kind "interval" (`now() - interval '1 day'`), no time
zones, no week of the year, no to_char. *Not run*: on the Y520.
- [ ] **v3.1.73** **The database: REFERENCES - one table points at another (T108).**
`pyton/sql.ptn`: a column's **REFERENCES other [(column)] [ON DELETE RESTRICT | CASCADE | SET NULL]**. A row added
or changed that points at nothing is refused (insert or update on table "cars" violates foreign key constraint
"cars_owner_fkey"); a DELETE of a row others point at is refused (RESTRICT, as PostgreSQL does unless told
otherwise), or takes the rows that point along (CASCADE), or leaves them pointing at nothing (SET NULL); DROP TABLE
of a table others point at is refused. The table that points keeps whom it points at, the one pointed at keeps
the names of those that point (`pyton/tables.ptn`: "fk:..." and "kid:..." in the first line) - so after a start a
DELETE in a table knows there are others to ask, **and Base fetches them by itself** (the engine names the one it
misses; Base fetches it and asks again). *Proved*: the example, 287 statements, the same under real Python and
compiled (8 of 8); in QEMU on a writable 80 MB copy (`q_v3_baserefs1.txt`, then `q_v3_baserefs2.txt`): three tables
in a chain made, a row pointing at nothing refused; after a new start with only the first table opened, a DELETE
there is refused for the second, and a DELETE in the second takes the third's rows along. *Not made*: a key of
several columns, ON UPDATE, a CASCADE that goes on down more than one table, TRUNCATE and UPDATE of the column
pointed at do not ask; the rule after the list of columns (FOREIGN KEY (...)). *Not run*: on the Y520.
- [ ] **v3.1.72** **Base: a long answer is not cut; the rules of v3.1.70 - v3.1.71 seen in Base (T108).**
The line under the table cut what did not fit ("ERROR: new row for relation "goods" violates check"): what does not
fit now goes on in the next line, in place of the list of keys, until a key is pressed. *Proved in QEMU* on a
writable 80 MB copy (`q_v3_baserules1.txt`, then `q_v3_baserules2.txt`): a table with a PRIMARY KEY, a DEFAULT and a
CHECK made in Base, rows added with RETURNING, a row refused by the CHECK; **after a new start** the CHECK still
refuses, the DEFAULT (a text with a space and a colon) still fills, ON CONFLICT DO NOTHING leaves the double out,
and a SELECT with two inner SELECTs that look at the row outside them is answered. *Not run*: on the Y520.
- [ ] **v3.1.71** **The database: DEFAULT, CHECK, ON CONFLICT DO NOTHING, RETURNING (T108).**
`pyton/sql.ptn`: a column's **DEFAULT** expression (worked out when a row is added without that column) and
**CHECK (expression)** (a row added or changed that makes it false is refused: new row for relation "t" violates
check constraint "t_c_check"; the statement leaves the table as it was); **INSERT ... ON CONFLICT DO NOTHING** (a
row that would break a unique rule is left out, the others go in); **RETURNING** * | expressions after INSERT,
UPDATE and DELETE - the rows added, changed or removed come back as an answer. The defaults and the checks are
kept as text with the table (`pyton/tables.ptn`: "df:column:expression", "ck:name:expression" in its first line),
so they hold after a start. *Proved*: the example, 257 statements, the same under real Python and compiled (8 of
8); a table with a default and a check written to text and read back under real Python. *Not made*: CHECK for the
whole table (after the columns), FOREIGN KEY, ON CONFLICT DO UPDATE, DEFAULT in a VALUES list; ALTER TABLE does
not carry a default or a check to a renamed column. *Not run*: in Base, in QEMU or on the Y520.
- [ ] **v3.1.70** **The database: a SELECT that looks at the row outside it (T108).**
`pyton/sql.ptn`: the "correlated" sub-query - `where pay = (select max(pay) from staff where dept = s.dept)`,
`(select count(*) from staff where dept = depts.name)` in the list of a SELECT, `[NOT] EXISTS (select ... where
x = outer.y)`, `x [NOT] IN (select ... where ... outer.y)`, also in the WHERE of UPDATE and DELETE, and one inside
another. How: an inner SELECT is still carried out once, when read; only if it names a column it has not is it
kept as it stands and carried out anew for every row outside it, which it then sees (a name the inner tables have
is theirs first, as in PostgreSQL). *Proved*: the example, 240 statements, the same under real Python and compiled
(8 of 8). *Not made*: it is asked anew for every row, with no index of its own - slow over large tables; in UPDATE
and DELETE the outer column is named plainly, not as table.column. *Not run*: in Base, in QEMU or on the Y520.
- [ ] **v3.1.69** **Base: COPY to and from CSV, the tables named on the first screen (T108, T14).**
Base, Q: **`copy NAME to OBJECT`** writes a table or a view as CSV into a text of the cabinet (the first line: the
names of the columns); **`copy NAME from OBJECT`** adds the rows of such a text to a table (a column `id` is left
out: the rows get numbers of their own; nothing typed is NULL, a whole number a number, the rest text) - as one
INSERT, so all of them or none. The CSV is `pyton/formats.ptn`'s. **The first screen names the tables that lie in
the database's place.** **A statement may name several tables not fetched yet** (one was the limit). *Proved*: in
QEMU on a writable 80 MB copy (`q_v3_basecopy1.txt`, then `q_v3_basecopy2.txt`): a table copied to a text, the text
copied into another table (a name with an apostrophe among them), a join over both; after a new start the first
screen names both and a join over the two is answered at once. *Not run*: on the Y520. *Not made*: COPY of a
SELECT in brackets, other separators, COPY to a stick.
- [ ] **v3.1.68** **Base lays itself out by its window (T05, T106).**
Base asks how big its window is, so it can be pulled by its corner and **made whole by a double click on its bar**:
the columns take the width, the rows the height (14 rows in the window as it opens, 28 on a whole screen of 768
lines), the line of SQL as many letters as fit. *Proved*: in QEMU (`q_v3_basewhole.txt`) - made whole, a SELECT
shown over the whole screen, put back by another double click. *Not run*: on the Y520. *Left of T05*: the other
programs, one by one (Files, Npad and Base follow their size now).
- [ ] **v3.1.67** **The database: views, INSERT ... SELECT, SELECT with no FROM, ORDER BY a place (T108).**
`pyton/sql.ptn`: **CREATE VIEW** name AS SELECT ..., **DROP VIEW** - a view is kept as a table of one row, the text of
its SELECT, marked "view" (`pyton/tables.ptn` keeps the mark in the table's first line), so it lies in the
database's place like any table and is found after a start; a SELECT that names it carries its SELECT out; INSERT,
UPDATE, DELETE, TRUNCATE, ALTER, DROP TABLE and CREATE INDEX refuse it ("x" is not a table). **INSERT ... SELECT**.
**SELECT with no FROM** (select 1 + 1). **ORDER BY 2** - by a column of the answer, by its place. *Proved*: the
example, 218 statements, the same under real Python and compiled (8 of 8). In QEMU, Base on a writable 80 MB copy
(`q_v3_baseview1.txt`, then `q_v3_baseview2.txt`): a view made over a table, read with CASE and BETWEEN, and **read
again after a new start**. *Not made*: a view is worked out anew every time it is read; INSERT with no list of
columns counts the columns after `id`, so `insert into t select *` from a like table gives one value too many;
sequences, COPY, MERGE, dates, correlated sub-queries. *Not run*: on the Y520.
- [ ] **v3.1.66** **The database: CASE, BETWEEN, functions, TRUNCATE, savepoints (T108).**
`pyton/sql.ptn`: **CASE** [x] WHEN ... THEN ... [ELSE ...] END (also inside sum(), GROUP BY, WHERE); **[NOT] BETWEEN**
a AND b; **NOT LIKE**, **ILIKE**; **29 functions** - upper lower length char_length substr substring trim btrim
ltrim rtrim replace strpos left right repeat reverse concat, abs sign mod floor ceil ceiling round trunc, coalesce
nullif greatest least - with PostgreSQL's care for NULL (a NULL in gives NULL out, except coalesce, concat,
greatest, least) and its refusals (function x does not exist; negative substring length not allowed);
**TRUNCATE** [TABLE] a, b; **SAVEPOINT** name, **ROLLBACK TO** [SAVEPOINT] name, **RELEASE** [SAVEPOINT] name (the
savepoints are a list inside the transaction's copy; outside a transaction they are refused as PostgreSQL
refuses them). *Proved*: the example, 191 statements now, the same under real Python and compiled (8 of 8).
*Not made*: views, sequences, COPY, MERGE, dates, correlated sub-queries, ORDER BY 1 (a column by its place).
*Not run*: in Base on the Y520 or in QEMU - the library alone.
- [ ] **v3.1.65** **The database has a place of its own on the disk (T108, the owner's four points).**
The owner: "a special place on the disk is kept for it - nothing else can get in there; it may take more
dynamically". Made as he agreed: (1) **one region of the disk for the whole database** - 16 MB (32768 sectors),
98304 sectors from the start of the system; the cabinet lies below it, the backup pool ends where it begins;
(2) **every table has a piece that grows by steps** (8, 13, 21, 34 ... sectors): a table that outgrows its piece
moves to a larger one and the old one is free again; (3) **a list at the start of the region, kept twice**, says
which table lies where; (4) **a write is whole or not at all**: the new version goes to free room, and only then
is the list turned to it - a list that does not end with its own number was cut while being written, and the
other copy is taken. *Where it is*: the kernel only carries sectors and sees that a program stays inside the
region (`base_service` in New.kasm, the programs function 0x18 size / 0x19 read / 0x1A write; PyTon:
`base_room()`, `base_read(sector, sectors)`, `base_write(sector, text)`); everything else is the library
`pyton/basedisk.ptn` (`bd_open`, `bd_save`, `bd_load`, `bd_drop`, `bd_names`, `bd_used`, `bd_size`). **Base**
keeps its tables there now; a table that is still a text of the cabinet is read from there and goes to the place
the first time it is written; DROP TABLE frees its piece; the line under the table says where it lies.
*Why 16 MB and why there*: an installed system has 64 MB of the disk for itself (`install` takes 0x20000 sectors),
so the place had to lie inside them - **the backup pool is 16 MB now, not 32** (a pool made before, whose next
save would go past the new end, begins anew by itself; saves that lay in its upper half are gone once the
database writes there). The list has a number for its format (NXBASE1): a larger place is a later step.
*Also*: `FROM a, b` and `CROSS JOIN` in pyton/sql.ptn (they were silently not read).
*Proved*: `pyton/examples/basedisk_example.py` over a disk played by a dict - tables kept, grown, moved, dropped,
found after a start, the power cut after 0, 1, 2, 3 writes of one save (the old text or the new, never neither),
a torn list - the same under real Python and compiled (8 of 8). In QEMU on a writable copy of the image made
80 MB (`q_v3_baseplace1.txt`, then `q_v3_baseplace2.txt` on the same copy): two tables made and changed, **found
again after a new start**, a join over both, DROP; the list read from the image file at sector 98304, twice. On
the image as it is (23 MB, `q_v3_baseplace0.txt`): no place, Base keeps the table in the cabinet as before.
*Not run*: on the Y520 (its disk and its stick are not ATA disks whose size the kernel knows: there the place
is found by reading its last sector). *Not made*: the engine as a program of its own behind a relay; a table
is still written whole at every change.
- [ ] **v3.1.64** **The database: a SELECT inside a statement, UNION, ALTER TABLE (T108).**
`pyton/sql.ptn`: **a SELECT inside another statement** - `(select ...)` as one value (in SELECT, WHERE, UPDATE ... SET),
`x IN (select ...)`, `x NOT IN (select ...)`, `x [NOT] IN (a, b, c)`, `EXISTS (select ...)`; with PostgreSQL's care
for NULL (x NOT IN a list that holds a NULL is never true) and its refusals (more than one row returned by a
subquery used as an expression; subquery has too many columns). The inner SELECT is worked out once, before the
statement it stands in. **UNION** and **UNION ALL** (each UNION query must have the same number of columns).
**ALTER TABLE** name ADD [COLUMN] c [kind] | DROP [COLUMN] c | RENAME [COLUMN] a TO b | RENAME TO name - the
rows, the kinds, the rules and the indexes follow the change. To make it, the SELECT became a function of its own
(`_sq_select`) that can be called from inside an expression. *Proved*: the example, 135 statements now, the same
under real Python and compiled (7 of 7). *Not made*: an inner SELECT that looks at the row of the outer one
("correlated"); ORDER BY and LIMIT after a UNION belong to its last SELECT here, to the whole in PostgreSQL; a
table renamed or dropped leaves its old object in the cabinet (a program has no call to remove an object).
**Where the database stands against docs/BAZA.md**: of the core - data (SELECT with joins, groups, sub-queries,
unions; INSERT, UPDATE, DELETE), tables (CREATE, ALTER, DROP, indexes, rules), transactions (BEGIN, COMMIT,
ROLLBACK) - what is left is views, sequences, TRUNCATE, COPY, MERGE, savepoints, CASE, the functions of texts and
numbers, dates; and under it the two things that are not SQL: the place of its own on the disk and the relay.
- [ ] **v3.1.63** **The database: indexes, and the rules of a column (T108).**
`pyton/sql.ptn`: **`CREATE [UNIQUE] INDEX [name] ON table (column)`**, **`DROP INDEX`**; in `CREATE TABLE` a column may
say **`NOT NULL`**, **`UNIQUE`**, **`PRIMARY KEY`** (both at once; the index named as PostgreSQL names it:
table_pkey, table_column_key). An index is the column's values kept in order and found by halving - the work
PostgreSQL's B-tree does; it is put in order anew (by merging) when next asked after the table was changed. **What
it answers**: `WHERE column = value`, alone or among ANDs, for SELECT, UPDATE and DELETE; and a join's `ON a.x =
b.y` when b.y has an index - the partners of a row are looked up instead of every row being tried. **`EXPLAIN
SELECT ...`** says how each table is read: "Index Scan using NAME on TABLE" or "Seq Scan on TABLE". **The rules
hold**: a unique index refuses a second row with the same value (NULL may come many times, as in PostgreSQL), a
NOT NULL column an empty one - "duplicate key value violates unique constraint ...", "null value in column ...
violates not-null constraint" - and **the statement that tried leaves the table as it was** (an INSERT of three
rows whose third breaks a rule adds none). Indexes and rules are kept in the table's text (`pyton/tables.ptn`:
"ix:name:column:u" in the first line, "!" after the kind of a column that may not be empty), so they are there
when Base opens the table again. *Proved*: the example, 100 statements now, the same under real Python and
compiled (7 of 7). *Measured, under real Python*: two tables of 1500 rows joined on a number - 2.90 seconds
without an index, 0.008 with: some 370 times; one row found by its value among 1500 - no gain the first time
(putting the index in order costs as much as the search it saves), a gain from the second question on. *Not
made*: an index is not used for < and >, nor for ORDER BY; indexes of several columns; the index is rebuilt whole
after a change instead of being mended in place (PostgreSQL's B-tree is mended) - right, and costly for a table
that is written to between every two questions.
- [ ] **v3.1.62** **Seen by the owner on the Y520: `chips picture`, the new programs, the notices, `autotest` - "all is well there". The database: tables joined, groups, DISTINCT, ORDER BY several things, OFFSET (T108). Puffus with F1 / F2 is in place.**
**The owner**: "that is tried, everything is all right there" - of `chips picture` (v3.1.40: the two pictures against
the tearing, 30 seconds / ESC, the measures), Sudoku, Auth, Solitaire, Chess, QR, Base, the notices and
`autotest`. **SQL grown** (`pyton/sql.ptn`): **several tables in one SELECT** - `FROM a [x] JOIN b [y] ON ...`, `LEFT
JOIN` (a row with no partner still comes, the partner's columns NULL), `INNER JOIN`, any number of them; a column
said as `x.name`, or plainly where only one table has it - where two have it PostgreSQL's own refusal: column
reference "name" is ambiguous. **Groups**: `GROUP BY` one or several things, `HAVING`, and `count(*)`, `count(x)`,
`sum`, `avg`, `min`, `max` (NULL passed over; of no rows: count 0, the others NULL - as PostgreSQL). **`DISTINCT`**;
**`ORDER BY` several things**, each ASC or DESC - a column, a name given with AS, or any expression; NULL last
going up and first going down, as PostgreSQL; **`OFFSET`**. Base has it all at once (its Q line). *Proved*: the
example, 69 statements now, prints the same under real Python and compiled (`python pyton/test.py`: 7 of 7). *Said
plainly*: a join sets every row of one table against every row of the other - right, and slow for large tables;
that is what indexes are for (next); a column that is neither grouped by nor inside count / sum ... is taken from
the group's first row where PostgreSQL would refuse the statement. **Puffus.exe** with F1 = Look again, F2 = Write
is in the project folder now (the owner closed the old one).
- [ ] **v3.1.61** **Base speaks SQL (T108). Puffus: F1 and F2.**
**Base** (`apps/Base.asmo`): Q opens a line for SQL - the language of PostgreSQL as `pyton/sql.ptn` has it. What a
SELECT gives is shown in the table's place (its columns, the first 14 rows; any key goes back); every other
statement changes the tables and they are written to the cabinet at once - **except between BEGIN and COMMIT, when
nothing is written until COMMIT, and ROLLBACK leaves the cabinet as it was**: all or nothing on the disk too. A
table named in a statement and not yet in hand is fetched from the cabinet by itself. An error is said in
PostgreSQL's words on the table's line. **The table's text keeps what SQL knows of it** (`pyton/tables.ptn`): the
first line says "strict" and each column its kind ("age:integer"), so a strict table is still strict when it is
opened again; a table without kinds is written as before. *Seen in QEMU* (test/qemu/q_v3_basesql.txt): the table
`people` made; `insert into people (name, town, age) values (...), (...), (...)` - three rows; `select name, age *
2 as twice from people where age > 10 order by age desc` - Elena 102, Maria 68, "SELECT 2"; `create table pets
(name text, legs integer) strict`, then `insert into pets ... 'four'` - refused: column "legs" is of type integer
but expression is of type text; `begin`, `delete from people`, `rollback` - the three rows back. `python
pyton/test.py`: 7 of 7. *Not made*: a table dropped by DROP TABLE stays in the cabinet as an object (a program has
no call to remove an object); results longer than 14 rows are not scrolled; the place of its own on the disk, the
relay, joins, groups, indexes - as before. **Puffus** (asked by the owner): F1 = "Look again", F2 = "Write NinuxOS
to the stick"; the buttons say so. The new Puffus.exe could not be put in place while the old one was open: it is
in build/work/Puffus_new.exe until Puffus is closed and it is copied over.
- [ ] **v3.1.60** **Why the real phone's frames did not move - found by reading, not by another photograph: the controller was told a wrong size of packet for both of the phone's pipes (T21).**
The owner, rightly out of patience: "what am I to photograph when it shows nothing different - can it be that you
cannot make such a thing after so many prompts." **Found in the source**: the size of a packet for each of the
phone's two pipes (512 bytes for the A35; 64 for QEMU's phone) is kept by the kernel right after the pipes'
places, and the network's suit reads it in three places - twice when it tells the controller how the pipes are
(`net_phone_say`), once when it sends a frame. Those three instructions had been recovered from the old binary as
*bare bytes*, with the address of v2.9.59 fixed inside them (0x695B0, 0x695B8) - every other reference in the suit
goes by name and follows the kernel. The kernel's data has moved since the recovery (by 0xD0 bytes at v3.1.59: the
names say 0x69660 where v2.9.59 had 0x69590). So the three read whatever happened to lie at the old address, and
**the controller was told a wrong size of packet for both pipes**. QEMU's controller does not look at that
number: there the phone always worked. A real controller does: with a wrong size nothing is carried either way -
"frames in 0", exactly what the Y520 showed, while all the talk on the control pipe (which does not depend on it)
went well. **Mended**: the three are written by name (`d_695a8 + 8`, `+ 0x10`), the same seven bytes long; the
suit is the same size. The other suits and the kernel were searched for the same kind of fixed address in bare
bytes: none. *Seen in QEMU*: as before - address, ping. *Not seen*: on the Y520 with the A35 - that is the proof
that counts, and it has not been made. **Lesson, written for the next time**: a thing that works in QEMU and not
on the machine is first to be looked for in what QEMU does not check - and in the recovered code every bare-byte
instruction with an address in it is a place the kernel may have walked away from.
- [ ] **v3.1.59** **The A35 starts: "Network: through the phone (USB tethering)". Frames go out, none comes in. `tether` now shows the two pipes as the controller sees them (T21).**
**The owner's photograph (v3.1.58)**: `net on` - "Network: through the phone (USB tethering).", then "No DHCP
answer"; `net`: the address of the card 66:35:46:f0:b6:13 (given by the phone - so its answer to the question of
step 5 came), "frames in 0, out 10", after a second `net on` "in 0, out 20"; `ping 8.8.8.8`: "That address does not
answer (ARP)"; `tether`: "THE NETWORK GOES THROUGH THE PHONE", the phone's last answer 0x80000005 ... 0 - it took
the setting, well. **So the whole talk of starting the phone is right on the real phone** (v3.1.58's mending of
`tether` was the cause of "step 2"), and what fails is the carrying of frames: ten questions for an address were
handed to the pipe out, and nothing at all came in the pipe towards us - not even the frames a phone sends by
itself. In QEMU both pipes carry. **What cannot be seen from here**: whether the phone never got our frames (the
pipe out halted), or answers and we never take the answer (the pipe towards us halted, or its events not seen).
**So `tether` now says, for a started phone**: what the kernel noted of the pipe towards us (waiting / something
came, how the last transfer ended - well, short, stall, error - and the bytes left), how many sendings the phone
took, at which places of the controller's own table the two pipes lie, and the state the controller keeps for
each (running, halted on an error, stopped). *Seen in QEMU*: waiting, ended "13" (short - a frame shorter than
the room, as it should be), 5 sendings taken, both pipes running. *What differs on the Y520 from QEMU*: the phone
is a high-speed device (512 bytes a packet, QEMU's: 64), its pipes lie at places 2 and 3 (QEMU's: 4 and 5), and
it has a third interface with pipes of its own.
- [ ] **v3.1.58** **The A35 is an RNDIS phone and the kernel does know it. "Step 2" on the owner's photograph was `tether`'s own fault - mended (T21).**
**The owner's photograph (v3.1.57, the A35 with its tethering on)**: `tether`: "A PHONE THAT SHARES ITS NETWORK IS
SEEN on USB"; the device 04E8:6864 (Samsung): interface 0 of kind E0 01 03 = RNDIS with its one pipe, interface 1 =
the data pipes (0x81 towards us, 0x01 from us), interface 2 of kind FF 42 01 (the phone's debugging bridge). Then
`net on`: "The phone is there but did not start (step 2)". **So**: the phone speaks RNDIS, by the first of the
three names the kernel knows - no new driver is needed - and the kernel had taken it for what it is (`mnt` does
not say so on the screen; only `usb on` does: that was the missing line, not a missing detection). **Why step 2
failed - my own word did it**: when the kernel takes a device for a phone it keeps a *copy* of the device for the
network's use, and the place where the next question to the device is to be written lies in the record. v3.1.57's
`tether` asked its two questions through the first record; the copy fell behind; `net on`, typed after `tether`,
wrote its first word to the phone (step 2: "take configuration N") at a place the controller had already passed,
and no answer could come. In QEMU the order had been `net on` first, so it did not show. **Mended**: `tether` asks
through the copy itself when a phone is seen (the two stay one), and does not ask at all when the phone is
started. *Seen in QEMU, in the owner's order*: `usb on`, `tether` (the "phone" shown: RNDIS, its pipes), `net on` -
an address by DHCP -, `ping` answered, `tether`: "THE NETWORK GOES THROUGH THE PHONE", its last answer 0x80000005
... 0 (it took the setting, well). *Not known*: whether the A35 then goes all the way - the report before this
one ("no answer") came from a run without `tether`, and no photograph of it.
- [ ] **v3.1.57** **The A35's tethering can be switched on now; the kernel does not know the phone as a network card. `tether` asks the phone what it is and shows it (T21).**
**The owner, v3.1.56**: "the phone's tether succeeded in switching on" - so telling an unknown device it is in use
was what the phone wanted. Then: "`mnt` says port 4 high speed, but it does not say a phone sharing its network."
**What that says**: with its tethering on the phone comes back on the cable and the kernel finds it, but does not
take it for a network card. The kernel knows three names such an interface may carry (kinds E0 / 01 / 03, EF / 04
/ 01, 02 / 02 / FF - all RNDIS) followed by an interface of data pipes (kind 0A). The A35 either names it another
way, or speaks the newer way, CDC-NCM (02 / 0D), which newer Android phones use for the cable and for which there
is no driver here. **Which - only the phone can say, so `tether` now asks it**: the kernel builds every new device
in the first free place of its list and leaves it there when it has no use for it, with its address on the bus;
`tether` asks that device for its 18 bytes of "what I am" and its list of interfaces and pipes (two questions,
nothing set) and shows: maker and number, every interface with its three numbers and what they mean (RNDIS / NCM
/ ECM / data pipes), every pipe with its address and sort. *Seen in QEMU* with a device of a kind the kernel does
not know (a sound card on USB): maker:number 46F4:0002, its three interfaces of kind 01, a pipe. *Not known*:
what the A35 will show - that photograph decides whether the list of names gets one more line (minutes) or a
driver for NCM is to be written (a piece of work: its frames are packed several to a transfer, with a table).
- [ ] **v3.1.56** **The phone kept "USB tethering" grey: a device the system has no use for is now told it is in use, so the phone sees a computer (T21). T118 written down: NET / META without IP addresses.**
**The owner**: "I give `usb on`, `net on`, but the phone's tether does not want to switch on - USB tethering on
the phone is grey, it cannot be turned on"; and: "where should that address 8.8.8.8 come from, when the phone is
not joined to the internet?" **Why grey - found**: a phone lets USB tethering be switched on only when the machine
at the other end of the cable has not just found it but *taken it into use* (the step USB calls "set
configuration"). The kernel did that step for keyboards, mice and sticks only. A phone whose tethering is still
off is none of those: it was found, asked what it is, and left - to the phone that is a charger, so the switch
stays grey. **Mended** (`usb_plain_device` in kernel/New.kasm, in the place of one instruction of the old code):
every device that is not a hub and not something the kernel drives is told "configuration 1". The phone then sees
a computer; the switch can be turned; the phone leaves the cable and comes back as a network card, and `mnt` (or
`usb on` again) finds it as "a phone sharing its network". *Seen in QEMU*: a device of a kind the kernel does not
know (a sound card on USB) beside the network card - no stop, the network through the "phone" as before. *Not
known*: that this is all the A35 wants - it is what Android asks for, said from knowledge, not from the phone.
So the report of v3.1.55 is read anew: with tethering never on, what `net on` talked to and why it said "No DHCP
answer" is not clear - the photographs will say. **8.8.8.8** is only a machine on the internet that answers a
ping (Google's); it answers only when the phone itself has the internet (mobile data or Wi-Fi) and passes it on.
Without that, the thing to ping is the phone itself: `net` shows the gateway - that is the phone.
**T118 (the owner, new)**: NET / META with no IP addresses - written into section P.
- [ ] **v3.1.55** **The Samsung A35 on the Y520: the phone starts, but "No DHCP answer". DHCP is given fifteen seconds instead of four and a half (T21).**
**The owner, with the real phone**: "at `net on` it writes: No DHCP answer. Set one: net ip A.B.C.D ... - and then
`tether` finds the device, but that is as far as it goes." **What that says**: the phone was seen and all three
steps of starting it passed (else `net on` would have said "did not start (step N)") - so the A35 speaks RNDIS and
the driver's talk with it is right. What failed is the next thing: an address by DHCP. **What was looked at**: the
system's DHCP question already asks for the answer to be sent to everybody (the "broadcast" flag is set), so that
is not it. **The likeliest cause, mended on a guess**: a phone begins to hand out addresses only some seconds
after it is told to begin (it sets up its side of the cable and starts its DHCP service then), and the system
asked three times, a second and a half each, and gave up. Now it asks ten times - fifteen seconds; where the
answer comes at once (QEMU) nothing changes: seen again there, an address and three answers to `ping`. *Not
known*: whether this is the cause - no photograph of the screen came with the report. If it still says "No DHCP
answer", these tell which side is silent: `net` (its last line counts frames in and out), `tether` (the phone's
last answer); and an address set by hand tries the road without DHCP - `net ip 192.168.42.100 255.255.255.0
192.168.42.129`, then `ping 192.168.42.129` (the numbers Android phones have used for the cable for years; a
newer Android may use others).
- [ ] **v3.1.54** **The database: the owner's decisions, and the first two things made by them - strict or free tables, and transactions (T108).**
**The owner decided** (12 October 2026, on docs/BAZA.md): "faster we shall not be for now - they are 30 years ahead
- but easier and safer." (1) *What is in*: as proposed - data, tables, transactions as the core; then kept views,
prepared statements, types of one's own, upkeep, messages, data from elsewhere. (2) *Code in the database*: PyTon,
"of course - it is StartToEnd". (3) *Rights*: "through the relay, with no users and no passwords!" (4) *Versions of
rows*: "exactly so" - the simple way that was proposed: one writer on a copy, readers see the old object until
the new one is written. (5) *Where a table lies*: "the table has a place of its own, kept for it; it may take
more dynamically if it needs more room. A special place on the disk is kept for it - nothing else can get in
there." (6) *Kinds of columns*: "I do not know that they must be strict - it can be a feature: both make sense,
the database can be strictly typed or not." **Made now** (`pyton/sql.ptn`): **a table is strict or free** -
`CREATE TABLE name (...) STRICT` holds every column to its kind (integer, real / numeric, text, boolean; NULL
always may be), refusing in PostgreSQL's words (column "age" is of type integer but expression is of type text);
without STRICT a column takes any value. **Transactions the simple way**: BEGIN (START TRANSACTION) keeps the
tables as they are; ROLLBACK (ABORT) puts them back - rows added, changed, deleted, tables made, all undone;
COMMIT (END) lets the copy go; the warnings PostgreSQL gives for a transaction begun twice or ended without one.
*Proved*: the example, now 51 statements, prints the same under real Python and compiled (7 of 7). **Not made
yet, said plainly**: the place of its own on the disk (5) - a table is still an ordinary object of the cabinet;
it wants a kept region as the backup pool has (v3.0.25) and a way for a table to grow in it; the relay (3) - the
engine is still a library inside the program that uses it; Base does not speak SQL yet; joins, groups, indexes;
the notes on how PostgreSQL's engine makes each of these.
- [ ] **v3.1.53** **The database: everything one can be told, gathered for the owner to decide - docs/BAZA.md (T108).**
The owner: "since we cannot port it directly as our code, go through it, make yourself notes of how each thing is
made, and make it without copying - everything the database must and can do, in structure and in function. Tell
me before all else what functions a database has - absolutely all the commands that can be carried out - so that
I tell you how to make it; we make our own, which must be faster even, and easier." **Made - the list, first**:
`docs/BAZA.md` (Bulgarian). The names of the commands are read from PostgreSQL 19's own source (one file a command
in doc/src/sgml/ref) by `tools/baza_spisak.py`, which refuses to write if a command is in no group or in two:
**185 commands of SQL** in 15 groups - data; tables and what they stand in; kept views; transactions; transactions
across databases; prepared statements and cursors; code inside the database; types and operators of one's own;
people and rights; upkeep; settings; messages between programs; data from elsewhere; live copies between machines;
extensions, text search, large objects - each with what it does, all its commands, and a proposal for us (core /
later / to be decided / not this way / not now). Then what one SELECT can hold (joins, groups, sub-queries, unions,
WITH, window functions - with what we have of each), the kinds of data, the families of functions, the kinds of
index, the engine under the commands (where data lies, versions of rows, the log, the planner, connections) set
beside what this system has, the 35 helper programs, and - plainly - where ours can be easier and faster and
where it cannot. It ends with six things for the owner to decide. The groupings, words and proposals are ours;
nothing of PostgreSQL's text is copied. **Not made yet**: the walk through the engine's own source with notes of
how each part is made (its B-tree, its versions of rows, its log, its planner - src/backend has a README for
each): that is the next piece, after the owner has said what is in and what is out.
- [ ] **v3.1.52** **The database begun as the owner wants it - on PostgreSQL: its language first. `pyton/sql.ptn` (T108).**
The owner put PostgreSQL's source beside the project (Ninux/postgre: postgresql-19beta4, still packed): "so that we
make a database as it should be for the system, basing it on this one - this will be Base when we are done, and
top-notch in function; you will explain if something specific is to be decided because of our system." **What
can be taken and what cannot**: PostgreSQL itself cannot be carried over - a million and a half lines of C that
stand on processes (one for each connection), shared memory, a file system and the C library; this system has none
of them and is built not to. Its licence lets us read it and build after it (it asks only that its notice stay
with what is copied) - unlike Doom's. So: **its language and what the language means are taken exactly; its
engine is the plan our own is written by, piece by piece.** **Made now - the language** (`from sql import sql`;
`sql(db, "select ...")` -> columns, rows and PostgreSQL's own word for what was done, "SELECT 2", "INSERT 0 3"):
CREATE TABLE (kinds of columns read and kept, with their brackets), DROP TABLE, INSERT ... VALUES (several rows;
named columns), SELECT (*, expressions, AS, COUNT(*), WHERE, ORDER BY ... DESC, LIMIT), UPDATE ... SET (every new
value reckoned from the row as it was), DELETE; expressions with + - * / ||, comparisons, AND OR NOT, IS [NOT]
NULL, LIKE; **NULL as PostgreSQL has it** (a comparison with it is neither true nor false and such a row is not
chosen; NULL sorts last); whole numbers divide towards nought; a quote doubled inside a text; names not case
sensitive; the messages in PostgreSQL's words (relation "x" does not exist, column "y" does not exist, syntax
error at or near "z", division by zero). A database is a dict of tables in the form `pyton/tables.ptn` keeps, so
each table is still one object of the cabinet. *Proved*: `pyton/examples/sql_example.py`, 25 statements, prints the
same under real Python and compiled by py2asm (`python pyton/test.py`: 7 of 7). **Not yet, each a step of its
own**: Base does not speak it yet (a line for SQL in Base is next); joins; GROUP BY and the other aggregates;
indexes (PostgreSQL's B-tree); transactions and its way of many readers beside a writer (MVCC); kinds of columns
held to; many programs at one database. **To be decided by the owner, because the system is what it is**: (1)
*where a table lies* - PostgreSQL keeps tables as files of 8 KB pages; here: one object a table (simple, whole in
memory - thousands of rows) or a table as many objects of pages (millions of rows, wants T117's pager); (2) *who
runs the engine* - PostgreSQL is a server with a process for each connection; here: a library inside each
program (as now), or one program "the database" that others reach through a relay - the second is what lets many
programs share a database and fits "no way to another's things but the relay"; (3) *what must survive a power
cut* - PostgreSQL writes every change twice (its log first); here the cabinet keeps its table twice and a silent
backup, a write is one object - enough for a table that is one object, not for pages; (4) *the kinds of columns* -
held to strictly as PostgreSQL does, or free as now.
- [ ] **v3.1.51** **The network through a phone on the USB cable works - in QEMU: an address by DHCP, `ping` answered (T21, the owner's first priority). The driver was in the kernel of v2.9.59 all along; one question to the phone was mended. `tether` says how far the phone got.**
The owner: "it is time to let at least phone tethering into the system and try connectivity - that at least I can
do: I have a Samsung A35 with me. First priority!" **Found**: nothing had to be written from nothing - the
recovered kernel already knows a phone that shares its network (`usb on`: "a phone sharing its network (USB
tethering): 'net on' uses it") and the suit k_net has the whole driver, by RNDIS (what Android phones speak):
`net on` tells the phone to begin (step 4), asks its address (step 5), says which frames to hand over (step 6),
then frames go through the system's own network. Nobody had run it since the recovery. **Tried in QEMU, which can
play such a phone** (`-device usb-net`): it stopped - "The phone is there but did not start (step 5)". **Why,
found with the new word**: `tether` (k_words, entry 7) says how far the phone got (not seen / seen / started) and
shows the last 48 bytes the phone answered - they were our own question, untouched: the phone had refused the
question itself. The question for the address was sent with no room after it; QEMU's phone refuses that; Linux's
own driver sends the same question with 48 bytes of room "for devices that want it". **Mended** (three numbers in
kernel/suits/Network.kasm, the suit the same size): the question goes as Linux sends it. **Then, in QEMU**: `usb
on`, `net on` - "Network: through the phone (USB tethering).", an address by DHCP (10.0.2.15, gateway 10.0.2.2),
`ping 10.0.2.2` - three answers (test/qemu/q_v3_tether.txt). *Not tried*: a real phone. The A35 may show itself
another way than QEMU's (its interface numbers, or the newer way NCM instead of RNDIS on a new Android) - then
`usb on` will not say "a phone sharing its network", or `net on` will stop at a step: `tether` after it is the
photograph to take. *Seen and left*: `net` calls the card "e1000" also when it is the phone.
- [ ] **v3.1.50** **The guards on at the start - WP and UMIP; SMEP found to stop the desk, and why (T70). A crossed battery where there is none (T20). Base says how to try it.**
**The owner on v3.1.49**: "the guards must be turned on by default at the start ... I can confirm I raised `switches
on`, restarted, and it started"; "the battery's per cent is not there on the laptop because no battery is in it -
but it could at least show an icon that it is missing"; "is Base for databases? If so, it is not clear how it is
tried". **The guards at the start** (`switches_boot` in kernel/New.kasm, called on the way into the desk): WP and
UMIP (if the processor has it) are on before the first program runs. **SMEP is not - found here, in QEMU, on the
way**: with SMEP on at the start the system stopped at once, "Page fault", at the desk's very first instruction
(0x40591B). The desk is started by the kernel itself (`ob_run_as_command`) from memory that belongs to a
program - exactly what SMEP forbids; my test of v3.1.49 had turned the switches on *after* the desk had started
once and so did not meet it, and a restart (the owner's test) turns them off again, so that did not meet it either.
So: `switches on` now turns on WP and UMIP only (safe); `switches smep` turns SMEP on by itself, to try - the desk
must not be entered after it; SMEP at the start waits until the desk is started as programs are (in ring 3, T73's
neighbourhood). The way round the guards, should a machine ever stop at its start because of them: ESC in the
second the start waits stays in the shell with them off. *Seen in QEMU*: the system starts into the desk by
itself with WP and UMIP on, a program opens, the desk is left to the shell - no stop
(test/qemu/q_v3_guards.txt). **The battery**: where the machine has none, the bar shows a small crossed battery
left of the clock (seen in QEMU, which has none). **Base**: its first screen now says how to try it, in five
lines. **The list**: the boxes of T19, T32, T34, T35, T101, T110, T113 and T116 are ticked.
- [ ] **v3.1.49** **Protection begun (the owner: "go on with the protection"): `switches` - the processor's own guards said and turned on (T70).**
A processor has switches that close whole families of ways in, each one bit. The word `switches` (k_words, entry 6)
says which of them this processor has and which are on: SMEP (the kernel never carries out memory that belongs to
a program), SMAP (never reads or writes a program's memory by mistake), UMIP (a program cannot ask where the
kernel's tables lie), WP (the kernel itself cannot write a page marked not to be written), NX (data is not carried
out). **Found by it: all five were off - also WP, which every system turns on.** `switches on` turns on, for this
run and on the first core (where programs run unless `cores all`): SMEP, UMIP and WP - the three that ask nothing
of the rest of the system. *Seen in QEMU* (a processor with all of them; test/qemu/q_v3_switches.txt): after
`switches on` - SMEP ON, UMIP ON, WP ON - `sentinel`, `vatman` (which makes machine code and runs it), `shapes`, the
desk, a program in a window written into: all as before, no stop. **Not made, and why**: SMAP - the system's calls
read what programs hand them all the time, and each such place must first say so (that walk is T71); NX - the
switch alone does nothing until every page of data is marked (T69); the other cores; *on at every start* - the
Y520 has not run with them yet, and a system that stops at its start cannot be tried at all: when the owner has
seen `switches on` and then the desk and the programs work on the Y520, the next version turns them on at the
start. Until then this is a guard that must be put on by hand - said plainly.
- [ ] **v3.1.48** **Formats: the ground under most of them - deflate unpacked, ZIP archives and PNG pictures read, BMP written, in PyTon (T54; the first step to T53).**
Most of the formats in use are something simple squeezed by one method, "deflate": ZIP, PNG, the streams inside
PDF, .docx / .xlsx / .odt (ZIP archives of XML - and XML is read already, pyton/formats.ptn), gzip. So that method
first. `pyton/packed.ptn` (`from packed import ...`; bytes are lists of numbers): `inflate(data, at)` - all three
kinds of block (not packed, the fixed code books, books that come with the block); `zlib_unpack`; `zip_names`,
`zip_read(data, name)` (kept as they are, or deflated; found through the list at the archive's end); `png_read` ->
width, height, dots 0xAARRGGBB (8 bits a channel: grey, grey + alpha, colour, colour + alpha, palette with its
see-through entries; all five row filters; not interlaced); `bmp_write(w, h, dots)`; `bytes_text`, `text_bytes`.
What is wrong in the data is said. *Proved*: `pyton/examples/packed_example.py` carries data packed by real
Python's own zlib and zipfile (three deflate streams, an archive of two files, three pictures with every filter)
and prints the same under real Python and compiled by py2asm - `python pyton/test.py`: 6 of 6 the same. *Found*:
a library's lists at the top of the file do not reach a program (py2asm takes a library's functions) - the tables
are functions. **Not made, said plainly**: no program uses it yet (Files could show a ZIP's names, Paint and the
desk a PNG); **PDF itself (T53)** - its objects, pages and fonts are a format of their own on top of this; JPEG,
MP3 and video are other methods altogether; writing ZIP and PNG (packing) is not there, only reading.
**Protection (T69 - T90) and the network (T55 - T65): not begun in this round** - the owner asked for formats,
protection and network with what time was left; the time went to the places for the planned programs (v3.1.47)
and to this. Of the two, what can be done and proved here without a second machine: T76 (an update only signed and
never older), T71 (every address a program hands the system looked at), T87 (everything refused written down);
the protocols of T55 - T60 can be written as libraries and proved on one machine, but not seen between two.
- [ ] **v3.1.47** **The programs that are only planned have their places: thirteen of them, named, with META that says what they are, in the drawer `planned` (T28 - T31, T33, T36 - T42, T102).**
The owner (12 October 2026): "the new programs you make empty, without data - just named and there; I shall work
on them when their time comes; for now only let them be inside and have META that shows what they are." **Made**:
`tools/planned.py` writes `apps/NAME.asmo` for each of Nizon, Nether, Vedit (the video editor), Vplay (the video
player), Airxonix, Blender, Codex, Bible, Cloud, Webcam, Ftp, Vps and MarsCraft - a program with its name, its
icon, a window that says what it is to be, and META `state:planned`, `task:T..`, `about:...`; nothing else. The
build puts them into a drawer of their own, `planned` (apps/planned.txt), not on the desk - 13 more icons there
would bury it. The tool leaves alone any file whose first line no longer says "a place kept": when one of them is
begun, it is begun in its own file. *Seen in QEMU*: `ls planned` lists the thirteen; `meta nizon` says
state:planned, task:T28, about:A program for shopping.; the Sentinel: 137 system objects, all genuine. These
tasks stay open in the list: a place is not the program.
- [ ] **v3.1.46** **Notices: a program tells the person something, the desk shows it (T19). The battery in the bar (T20) was there already.**
**How**: no call of the system was added. A notice is a line "who: what" added to the text object `notices` of the
cabinet (the last twenty kept) - `pyton/notices.ptn`: `from notices import notify`, `notify("Chess", "mate - you
have won")`. The desk (Desk2) already looks whether the cabinet has changed; now it also looks whether `notices`
has grown, and shows the new line at the upper right for five seconds; `view notices` shows them all. So any
program that may write a text may give a notice, and a notice is an object like everything else. **Who gives
them now**: Base (a table made), Sudoku (solved), Solitaire (all 52 up), Chess (mate, stalemate). *Seen in QEMU*:
Base made the table `books` - "Base: the table `books` was made" stood at the upper right over the desk, beside
Base's own window, and was gone five seconds later (test/qemu/q_v3_notice.txt). The two rule checks still pass.
*Limits, said plainly*: the desk draws itself anew when a notice comes and when it goes (as it does at every change
of the cabinet); two programs giving notices in the same instant could lose one (each reads the text, adds, writes
it back); programs compiled by the old transpiler (Chronos' alarms) cannot give notices until they are compiled
anew. **T20**: the desk's bar has shown the battery - per cent, "+" while it charges, red under 15 - since v3.0.69
(`battery()` in Desk2's `_clock`); only seen in QEMU, where there is none. An icon in place of the number is
what is left of T20.
- [ ] **v3.1.45** **Base: the first program on the tables (T108). T117 written down - the owner's question on paging, and a pager for Vatman.**
`apps/Base.asmo` (PyTon; on the desk): tables kept as objects of the cabinet, looked at and changed. Type a name:
the table is opened, or - a new name - made from the names of its columns. Arrows move a mark over the cells; A a
new row (a value for each column), E or Enter change the value under the mark, D delete the row, S sort by the
mark's column (again: the other way; a number sorts as a number), O another table. Every change is written to the
cabinet at once, as one text object (`pyton/tables.ptn`). A whole number typed is kept a number, anything else a
text, nothing typed is "no value". *Seen in QEMU*: the table `people` made with three columns, three rows typed
(one with no town), sorted by age - 9, 34, 51 -, a value changed, a row deleted, the program closed, opened again:
the two rows left were there. It is also the first program compiled with a library of PyTon and with try / except
in it. **T117 (the owner, new)**: paging, and a pager for Vatman - in section P, with the answer given.
- [ ] **v3.1.44** **The list, on: tables - the system's own small database, a library of PyTon (T108, the first kind).**
`pyton/tables.ptn`: `from tables import table_new, table_add, table_find ...` - a table is a value of PyTon, its rows
dicts, and the whole table is one text, so it is kept as one object of the cabinet (`save_text(name,
table_text(t))`, `table_from(load_text(name))`): nothing installed, no server. `table_new(columns)`, `table_add`
(every row gets a number of its own, never used twice), `table_get`, `table_set`, `table_del`, `table_find(column,
value)`, `table_where(test)` (any test, a lambda), `table_sort(column, down)`, `table_count`, `table_columns`,
`table_text`, `table_from` (what is wrong is said with its line). Values keep their kind through the text: whole
numbers, fractions, texts (a tab, a new line and a backslash inside them kept), True, False, None. py2asm knows the
library beside `formats`; only the functions a program calls get into it. *Proved*: `pyton/examples/
tables_example.py` - made, changed, searched, sorted, written, read back - prints the same under real Python and
compiled by py2asm (`python pyton/test.py`: 5 of 5 the same). *What it is not*: no program uses it yet; it holds a
table in memory whole (thousands of rows, not millions); being kept safe over a power cut is the cabinet's own
(the table of the cabinet twice, the silent backup) - a write is one object written; the other kind the owner's
note left open - the databases of the world (SQLite's file, SQL) - is a port, not begun.
- [ ] **v3.1.43** **The list, on: QR - a text made into the square a phone reads (T113).**
`apps/QR.asmo` (PyTon; on the desk): type a text of up to 84 letters, Enter - the square is drawn. Sizes 1 to 5 of
the standard (21 x 21 to 37 x 37 dots), letters as bytes, the middle level of mending; the mending bytes are
Reed-Solomon's, reckoned in PyTon (the field of 256, the generator, the division); the blocks are laid in turn where
there are two; the fixed patterns (the three corners, the lines of timing, the small square of the larger sizes,
the fifteen bits of form written twice); the bytes laid in two columns at a time; of the eight ways to break up the
pattern the one with the fewest long runs and two-by-two blocks is taken (the standard's full reckoning of
"ugliness" has two more rules - not made; any of the eight is a right square). *Proved under real Python*
(`python test/try/qr_check.py`, the program's own functions): the mending bytes of the example printed in every
description of the standard (196 35 39 119 235 215 231 226 93 23); the bits of form for the middle level and
pattern 0 (101010000010010); and six texts of 7 to 84 letters made into squares and read back by a reader written
there - form, pattern off, bytes gathered, mending checked, text out: all right; 85 letters refused. *That reader
was written from the same understanding as the maker*: it proves the two agree and the mending is right; **a phone
is what proves the layout** - docs/pictures/qr_check.png is "https://github.com/luskos/NinuxOS" for the owner's
phone. *Seen in QEMU*: the same text typed in the program, the square drawn (29 x 29). Reading a square wants a
camera: not made.
- [ ] **v3.1.42** **The list, on: Solitaire (T35) and Chess against the machine (T34), both in PyTon, both with their rules proved under real Python.**
**Solitaire** (`apps/Solitaire.asmo`; Klondike): seven piles, the pack turned a card at a time, the four places of
the suits; click a card (with those on it), then where it goes; clicking the card in hand again sends it up to its
suit; N a new game. The suits' marks are drawn from plain shapes (no pictures). *Proved*: `python
test/try/solitaire_check.py` runs the program's own functions under real Python - 300 games of 600 random clicks:
never a card lost or doubled, every face-up run in order (one lower, the other colour). *Seen in QEMU*: dealt, the
pack turned, a card taken in hand, a wrong move refused. **Chess** (`apps/Chess.asmo`): the whole rules - every
piece, check, castling both ways, taking in passing, a pawn made a queen, mate and stalemate said; you play white;
the machine looks two moves ahead (its move and your best answer) and counts the pieces, a little more for the
middle: a beginner. Click a piece (the squares it may go to are marked), then one of them. The pieces are letters
on discs for now. *Proved*: `python test/try/chess_check.py` counts all games of 1 .. 4 moves from the start with
the program's own functions - 20, 400, 8902, 197281 - and of 1 .. 3 from the position chess programs are checked by
(castling, taking in passing, pawns before the last row): 48, 2039, 97862; all as they must be. *Seen in QEMU*:
1. e4 e5 2. Bc4 Nc6 played against it. *Not seen on the Y520*: both (and Sudoku, Auth). The desk now holds 34
icons in five columns - T114 (the desk put together by its user) and drawers for games begin to be wanted.
- [ ] **v3.1.41** **The list, from the easiest on (the owner: "order them from the easiest to the hardest and grind them one by one, without stopping"): Sudoku (T32) and the Authenticator (T110). The overview of the whole project, docs/OBZOR.md.**
**Sudoku** (`apps/Sudoku.asmo`, PyTon; on the desk): a new puzzle each time - a full grid shuffled (digits, rows in
a band, columns in a stack, bands, stacks), then cells taken away one by one as long as the puzzle keeps ONE answer
(a small search counts the answers and stops at two). Click or arrows choose a cell, 1 - 9 write, 0 / Backspace /
Delete empty, N a new puzzle, ESC closes; a digit that stands twice in its row, column or box is red; the line
below says how many cells are left. *Seen in QEMU*: opened from the desk, digits typed (the clashing ones red), a
new puzzle made with N, closed. **Authenticator** (`apps/Auth.asmo`, PyTon; on the desk): the six digits the world
already uses (TOTP, RFC 6238: HMAC-SHA1 of a shared secret and the time, new every 30 seconds) - so a secret given
by any service that offers "an authenticator app" works as it is. SHA-1, HMAC and the reading of a secret's letters
are written out in PyTon. The secrets lie in the text object `authkeys` (to be locked with `lock`); A adds (a name,
the secret), D deletes, [ and ] say how many hours the machine's clock is ahead of UTC. *Proved*: `python
test/try/auth_check.py` runs the program's own functions under real Python against the published examples
(SHA-1 of "abc", the digits at four moments of RFC 6238, a secret's letters, two dates) - all right. *Seen in QEMU*:
the published secret typed in; at 08:57:43 it showed 004 089, which is what Python's own hmac gives for that
half-minute; closed and opened again, the secret was kept. The owner's "a kind of our own, signed with the
machine's key" is not made. **docs/OBZOR.md** (asked by the owner): the project file by file in Bulgarian - what each
part does, how and why, what is new, what is missing, and why one should have it. *Found on the way*: `del LIST[:]`
is not compiled by py2asm yet (written as a loop of pop); an icon draws its own label; the icons of the desk move
as programs are added, so a test script's click must be looked up again (noted in the scripts). **The order from
here, easiest first**: Solitaire (T35), the battery's icon (T20), notifications (T19), a loading and a login
screen (T17, T18), QR (T113), chess (T34), databases (T108), the printer (T103), two programs in one window (T104),
the desk put together by its user (T114, after the owner's three answers) - and Wi-Fi (T21) is the hard one.
- [ ] **v3.1.40** **`chips picture`: 30 seconds or ESC, a line that counts while it runs and the measures at the end; two pictures, the finished one put on the screen only between two pictures the screen draws - against the tearing (T92).**
**The owner on v3.1.39**: "you have made it silly again - it redraws all the time while it works, how do you expect
text to be there; let it work 30 seconds or until ESC and then print its measures ... I want to know how many
pictures it reaches: in 30 s so many, we reckon and see how many a second - for so complex an object and rendering
it is cool. The thing is that it tears because of the speed; that must be mended somehow too." **Made**: (1) it
runs 30 seconds or until ESC; the first line of the screen says, once a second, how many pictures the chip has
reckoned and how many were put on the screen; at the end, in the same place: the pictures, the seconds, pictures a
second, how many were put on the screen, and of a picture's time how much is setting up, the chip, the copy. (2)
**The tearing**: a picture was copied to the screen the moment it was done, wherever the screen was just drawing -
so one saw the upper part of one picture and the lower of the next. Now there are **two pictures**: the chip
draws into one while the other, finished, waits; the processor reads the line the screen is drawing (the chip's
register 0x70000) and copies the finished picture only when that line is past the picture's last or far enough
above its first, and only once for each picture the screen draws (its counter, 0x70040). The chip does not wait:
it goes on reckoning as fast as it can, and its count is the measure; the screen gets a whole picture each time
it draws one. The spheres move by the screen's count of pictures, so their speed no longer depends on how fast
the chip is. If the counter stands still (a hundred pictures and none put on), every picture is put on as before
and the word says so. *The two registers are remembered from the maker's driver, not read again.* And they are
those of the chip's **first output**: if the monitor the owner looks at hangs on the second or third, the lines
counted are another screen's and the tearing stays - so the word also says which outputs draw (0x70008, 0x71008,
0x72008). *Tried here*: the build, both assemblers the same bytes; the system starts in QEMU and the two suits
change places. *Not tried*: all of this on the chip - QEMU has none.
- [ ] **v3.1.39** **The first acceleration, seen on the Y520: 123.2 pictures a second on the chip against the processor's 33.8. The wardrobe: suits that share a place, as the owner meant suits to be (T91). `chips picture` stops at ESC and says where its time goes.**
**The owner on v3.1.38**: "it goes well ... it spins very fast and very cool! super! `chips picture` ... 123.2
pictures a second, 616 pictures in all"; "the trouble is there is no way to stop it, and not all it shows is seen".
(`shapes` with the processor's four cores gave 33.8 a second on the same machine: the chip is some 3.6 times
faster at the same picture - and g0.6, the thread's line, holds, since the picture is whole.)
**The owner on suits**, when Claude spoke of loading the next large kernel from an object: "no such things - that
is what suits are for. If the suit is tight, say what the architectural problem with suits is ... my idea was that
the kernel, if it has something to do, puts on a suit that has that function and does it, and so changes suits,
but itself stays small, like a pilot. Why are the suits tight now? Where is the problem?" **The answer**: three
things, none of them his design. (1) A suit is assembled for one address, and all the addresses lie below 640 KB,
between the kernel's own parts (the core from 0x7E00, the extension from 0x50000): two strips, 0x30000 - 0x3F000
and 0x80000 - 0x9E000, some 180 KB for all suits together. (2) A suit, once on, was never taken off - so every
suit had to have a place of its own for good, and the places ran out. (3) The kernel's list of suits had eight
entries and no room for a ninth. So it was not "a pilot changing suits" but eight jackets worn one over another.
**Made, the owner's way - the wardrobe** (kernel/New.kasm, `suit_wear`): a place may have many suits; the one a
word wants is put on over the one that was there (found in the cabinet, its signature checked, copied in - as
suit_load does), and the other is marked off. A suit of the wardrobe keeps nothing between two words and is not
what an interrupt runs: the chip's words are so; USB, the net and sound are not and keep their places. The
wardrobe is a list of its own in New.kasm (a name, a place, how big, a byte "on"): a new suit is one line, no
table of the old kernel grows; the old list is back at seven. **First two in it, both at 0x96000**: `k_chips`
(the steps: wake, ring, kernel, memory, xor, time, circuit, sixteen, units - 20020 bytes) and **`k_rays`** (`chips
picture` - 23247 bytes; kernel/suits/Rays.kasm is two lines: Chips.kasm read with RAYS said, so the finding of the
chip and the road to its ring are one text; the earlier steps' own routines still lie in k_rays unused - to be
cut). The kernel looks at the word after `chips`: `picture` wears k_rays, all else k_chips. What is left of the
problem: the strips are still below 640 KB (a place above 1 MB wants the kernel to keep that memory from being
given out), and the suits that serve devices still stay on. **`chips picture`, the patch**: the screen is cleared
first, so what it says stands above the picture; it runs 20 seconds or until ESC; it says the pictures, the
seconds, pictures a second, and of a picture's time how much is setting up (the centres, the marks, the ring), how
much the chip, how much the copy to the screen - which says where to press next. *Seen in QEMU*: `chips`, `chips
picture`, `chips circuit`, `chips picture` - the log says k_chips, k_rays, k_chips, k_rays put on in turn; `floors`
and `vatman` after them as before. The build: 9 suits signed, both assemblers the same bytes. *Not tried*: on the
Y520 - the wardrobe there, ESC, the three times. **Next**: the chip writes straight into the screen's memory,
the whole screen, no copy by the processor.
- [ ] **v3.1.38** **Seen on the Y520: fractions, the root, comparing, choosing and a loop all right on the units. `chips picture`: the rays of `shapes` on the chip - the first work it is to do faster than the processor (T92; the owner: acceleration first).**
**The owner's photograph of v3.1.37**: `chips units` - all eleven lines "right": a number sixteen wide; 1.5 * 2.5 +
0.25; the root of 9; 1 / 4; 7 made a fraction; 3.7 made the number 3; the lesser and the greater; compare and
choose by the flag; the loop's 55; the mark after the loop. So everything eu.py learnt in v3.1.37 holds on the HD
630, the three things only remembered among them (the jump counted in bytes, math's unused source, a fraction cut
when made a number). **`pyton/eu.py shapes`** (`kernel_shapes`, 392 instructions): the processor's `shp_band` made
a kernel, instruction for instruction where that can be - a thread draws sixteen dots of a line; for each a ray
steps by the distance to the nearest of three spheres joined smoothly, at most 28 times, in a loop the dots leave
one by one (a hit, too far, or the steps done: the three are folded into one number whose sign the loop looks at);
the slope of the distance gives the light and the colour; the dark behind is reckoned from the line; one message
writes the sixteen dots. Taking away, the size without sign and the greatest are made of what is proven (times -1,
the greater of a and -a). **`pyton/eu_run.py`** - new: carries a kernel of eu.py out on this machine, instruction
by instruction, from the very numbers the chip is handed; run by itself it draws the whole picture with the kernel
and with the processor's formula: **64000 dots, none differs by more than 1 of 255** (a thread carries out at most
2579 instructions; the picture: build/work/shapes_eu.png). It proves the reckoning; the forms of the instructions
the Y520 proved. **`chips picture`** (k_chips): the kernel in two pages of ours (the descriptor: 0x6000 past where
kernels lie), the picture - 320 x 200 dots - in 63 more, a buffer to the chip; the walker starts 20 threads across
and 200 down and tells each which it is (g0.1 and g0.6 - the second *read* in Mesa, v3.1.30, never tried); 168
threads at once. For 5 seconds, picture after picture: the centres written into nine instructions of the kernel,
the first dot of every thread marked, the ring set up and the batch started, then wait until no mark is left,
the engine at rest, the picture copied to the screen as `shapes` does, counted. It says the pictures a second -
or, if a picture is not finished in a second, how many were and how many threads had not written. k_chips may be
32 KB now (to 0x9E000; 30301 bytes). *Tried here*: eu_run's proof; the build, both assemblers the same bytes; the
system starts in QEMU with the larger suit. *Not tried*: on the chip - the whole of `chips picture`'s own loop.
*What to expect*: the processor, four cores, gave 33.8 pictures a second on the Y520; the chip should give
several times that - to be measured, not promised.
- [ ] **v3.1.37** **The owner: "my priority is that the system gets acceleration" (autotest is not to be tried now). `chips units`: fractions, the root, comparing, choosing and a loop tried on the units - what work the chip can win at needs (T92).**
*Where the measure stands, and what it says.* Gates over rows of memory: the chip 2.4 times slower than one core,
and its time goes with the number of messages to the data port - that is work where memory is the whole cost, and
the processor sits on the memory. **The chip is to win where much is reckoned for each number brought or
written**: a picture made by rays (`shapes`: nothing read, a hundred and more operations a dot, one number
written), fractions, matrices - sixteen at a time on 24 units. That needs instructions eu.py did not have.
**Now in `pyton/eu.py`**: the kind F (a fraction of 32 bits) for registers and numbers (`fraction(1.5)`), `MATH`
(the root, one divided by), `SEL` and `CMP` with a way of comparing (the lesser, the greater, a flag), an
instruction done only where the flag is set (`flagged=1`), and `WHILE` - back while the flag says so: a loop.
*Read first* (Mesa): brw_eu_defines.h (the numbers of the instructions, of the ways to compare, of what math
reckons), brw_inst.h (how to compare lies where a message's service lies, bits 27:24; "only where the flag" in
19:16; where the jump lies: the last 32 bits), brw_reg_type.c (a fraction is kind 7), brw_eu_emit.c (how the
maker's driver writes WHILE, CMP, math). *Remembered, not read*: the jump is counted in bytes on this generation;
math's unused second source is the "null" register; a fraction made a number is cut, not rounded. **`chips
units`** (k_chips; the road of `chips memory`, a kernel of 76 instructions from `pyton/eu.py try`): eleven things,
each reckoned sixteen wide and written into a row of its own *at once* - a number; 1.5 * 2.5 + 0.25; the root of 9;
1 / 4; 7 made a fraction; 3.7 made a number; the lesser and the greater of 2 and 5; compare then choose by the flag;
a loop that adds 10 + 9 + ... + 1; a mark after the loop. The word says of each what stands in its row, what was
wanted, and "right" or "NOT RIGHT" - if the units stop at one, the rows before it still tell how far they came.
*Tried here*: the build (both assemblers the same bytes); eu.py still gives the kernels the Y520 ran, byte for
byte; the system starts in QEMU. *Not tried*: on the chip; the word's own loop that reads the rows. **Next, when
these hold**: the rays of `shapes` as a kernel - the first thing the chip should do faster than the processor.
- [ ] **v3.1.36** **`autotest`: the words run one after another, what they say kept as the object `report`; `tools/report.py` takes it out of the stick (T116, the owner's wish). Seen on the Y520: sixteen numbers at a time halve the chip's time. T115 written down.**
**The owner's photograph of v3.1.35**: `chips sixteen` - right, 262144 of 262144; **2521 thousand ticks where eight
at a time took 4673: 2.4 times the processor's time** (1048 thousand) instead of 4.4. So instructions and messages
sixteen wide and the walker's width hold on the HD 630, and the measure says what holds the chip: the time went
with the number of messages to the data port, almost one for one. (11.4 -> 4.8 -> 4.4 -> 2.4 in one day.)
**The owner, the same hour**: "it would be great if it could spit out a dump of all the tests - an autotest goes
through all the functions and makes a dump in one file ... on the stick somehow, so that I can easily hand it to
you; the test machine is cut off." **Made** (k_words, entry 5; the word in kernel/New.kasm): `autotest` runs a list
of words that only look and measure - info, mem, work, parts, sentinel, floors, tasks, usb, chips and its seven
steps, vatman - each as if typed (the shell's own `shell_command`, called again from inside the word); what each
says goes not to the screen but into memory, through the gate at api_put_letter that the bridge program -> shell
already had (v3.0.99); the screen shows only which word runs. At the end all of it is one object of the cabinet,
the text `report` (made as `files get` makes its objects; written by `cabinet_put`; a second run replaces it). The
word says how many words ran, how many bytes, and whether the cabinet took it (if not: the number it answered).
**On the other machine**: `python tools/report.py --disk N` (an Administrator's console; N from `Get-Disk`) reads
the stick's cabinet, nothing written, and puts the text into docs/reports/report_vX.Y.ZZ.txt; `python
tools/report.py IMAGE` does the same from an image. *Seen in QEMU* (test/qemu/q_v3_autotest.txt, on a copy of the
image with --write): 17 words run, 4211 bytes, "kept"; run twice; report.py took the text out of the copy - all
the words' lines are in it. *Not tried*: on the Y520 - whether the cabinet of the **stick** takes the object there
(the kernel says a stick's cabinet is writable; the owner's own was "usb boot on"), and report.py's `--disk` on
a real stick. A word's own output is cut at 16 KB; the whole report at 250 KB. Names from New.kasm that a suit
uses (capture_on, ask_room, ask_length) are now in Kernel.sym.inc.
- [ ] **v3.1.35** **Seen on the Y520: k_chips works there; 168 threads at once give 7 in a hundred. `chips sixteen`: the circuit with sixteen numbers at a time (T92).**
**The owner's photographs of v3.1.34** (the stick had not been written the time before - "something was open"):
`chips circuit` from the new suit k_chips, at 0x96000 - right, 262144 of 262144; **with up to 168 threads at once the
chip took 4673 thousand ticks, where with 64 it took 5002 and 5049**: 4.4 times the processor's time (1042
thousand) instead of 4.8. So the suit stands well on the Y520, the larger number is taken - and *how many threads
run at once is not what holds the chip back*. What is left to hold it: every eight numbers go to the data port and
back in a message of their own (40 messages a thread), and a thread is started for every 256 bytes. **`chips
sixteen`** goes at the first of the two: the same circuit, rows, threads and bytes a thread, but sixteen numbers at
a time - `pyton/eu.py sixteen` (`kernel_circuit(width=16)`): a value is two registers side by side, an instruction
works both, a message carries both; 87 instructions where there were 147, 20 messages a thread where there were 40.
*Read before* (brw_eu_emit.c, v3.1.29): the descriptor's mode is 1 for sixteen, 2 for eight; the lengths double.
*Remembered, not read*: the walker's "SIMD size" is 1 for sixteen (the maker's driver: width / 16). eu.py still
gives the kernel of `chips circuit` byte for byte (the patch checked it against the suit). The word is `chips
circuit` with a flag: all else is shared. *Tried here*: the build, both assemblers the same bytes; the system
starts in QEMU and the word answers where there is no such chip. *Not tried*: on the chip. New and so what may
fail: instructions and messages sixteen wide, the walker's width.
- [ ] **v3.1.34** **The chip's words in a suit of their own, k_chips (T91, T92). The owner's photograph of `chips circuit` was of v3.1.32 - the run with 168 threads is still to be seen.**
**The owner's two photographs**: (1) `chips circuit`: right again, 5049 thousand ticks against 1038 - but the lines
are those of v3.1.32 ("up to 64 threads at once"; v3.1.33 says "up to 168 at once (it was 64: ...)"): the stick was
not written anew, so the step of v3.1.33 is **not seen yet**. What it does show: the measure repeats (5002, 5049).
(2) `mem` on the Y520: memory is the machine's own from 0 to 0x9E800; the firmware keeps 0x9E800 - 0xA0000. **So
0x96000 - 0x9D000 is free there, and k_chips stands in it**: the eighth kernel suit, 28 KB allowed, 15926 bytes
now; k_words is back to 13544 of 32768. *In the kernel*: the three tables of suits each had eight bytes of padding
after the seventh entry (v3.1.17) - the eighth entry lies in them, so nothing moved; the list counts eight; the
name lies in New.kasm; `chips` puts on suit 7 and goes to its entry 0. *In the build*: k_chips in SUITS, NEW_SUITS,
SUIT_ROOM. `kernel/suits/Chips.kasm` is the chip's sections of Words.kasm taken out whole (with a copy of the small
routine that says N.N, and `floors` given a new line of its own). On another machine whose firmware keeps more
below 0xA0000 than the Y520's the suit would lie in kept memory: the list `mem` gives is the thing to look at
there. *Tried here*: the build, both assemblers the same bytes (59 sources); in QEMU `[kasm] on: k_chips`, `chips
circuit` answers, then `floors` and `vatman` from k_words work as before. *Not tried*: on the Y520.
- [ ] **v3.1.33** **Seen on the Y520: Vatman's adder, made into the chip's code from the circuit, gave what the processor gives. `chips circuit` now lets all 168 threads of the chip run at once (T92).**
**The owner's photograph of v3.1.32**: `chips circuit` - "Right: 262144 of 262144"; the chip 5002 thousand ticks, the
processor 1038 thousand: "the chip took 4.8 times the processor's time"; "THE CIRCUIT RAN ON THE EXECUTION UNITS AND
GAVE WHAT THE PROCESSOR GIVES". So `pyton/eu.py`'s road from a circuit to the chip's code is right (and, or, a mov
between registers, a buffer of 5 MB, 4096 threads), and the measure moves as was said: with five gates a number
instead of one the chip is 4.8 times slower where with one it was 11.4 - the work per number grows, the cost of
handing it over does not. **Now, the first of the steps for speed, one at a time so that each is seen by itself**:
`chips circuit` tells the chip that 168 threads may run at once (MEDIA_VFE_STATE, "maximum number of threads" less
one: 24 units of 7 threads; the maker's driver reckons the same - 56 for each of the three parts of this chip -
*remembered, not read again*), where all the words before allowed 64. Nothing else is changed, so the new time
stands beside 5002 thousand. `chips time` is left at 64. **Room - asked of the owner**: k_words has 3.4 KB left;
a suit of its own for the chip (k_chips) wants 24 KB of low memory, and the only free piece is 0x96000 - 0x9C000,
just under where a machine's firmware may keep a piece for itself. Before it is taken: the word `mem` on the Y520,
photographed - its list says what the firmware keeps below 0xA0000.
- [ ] **v3.1.32** **Seen on the Y520: a row of 1 MB worked right by 2048 threads; the chip 11.4 times slower than the processor on XOR. `chips circuit`: Vatman's adder made into the chip's code from the circuit (T92).**
**The owner's photograph of v3.1.31**: `chips time` - "Right: 262144 of 262144"; the chip 3467 thousand ticks of
the processor's clock from the go to the whole row right, the processor itself 302 thousand: "the chip took 11.4
times the processor's time"; "THE EXECUTION UNITS WORKED A ROW OF 1 MB RIGHT". So a buffer of 3 MB, 779 places of
the chip's table and 2048 threads hold - and the measure is as was said beforehand: for the lightest work the chip
loses (a little over a millisecond for the megabyte, if the clock runs at 2.8 thousand million a second; some 800 MB
a second against the processor's 3 GB and more on one core). **`pyton/eu.py circuit`** - the first kernel made *from a
circuit* and not by hand: `kernel_circuit` goes through Vatman's elements (what, link a, link b - the same numbers
Vatman uses), reads every input as a row, gives every element a register of the units (element N lives in g(20+N),
eight numbers at once) and an instruction, and writes the elements named as results into rows. Kinds made: input,
and, or, xor, not, add; sub, less, choose and latch are refused with a line. **`chips circuit`** (k_words): the
circuit is Vatman's own adder (`vat_circuit`: three inputs, xor, xor, and, and, or) - five rows of 1 MB (three
inputs, the sum, the carry: one buffer of 5 MB, 1291 places of the table), 4096 threads of 256 bytes, 147
instructions. Timed and compared as `chips time` is; the processor's turn is the same five gates written by hand,
a word at a time. *Tried here*: the build (both assemblers the same bytes); eu.py's proofs; the system starts in
QEMU and the word answers where there is no such chip. *Not tried*: the word on the chip; its loops were read, not
run. New in it: `and`, `or` (the same form as `xor`), a `mov` from register to register inside the work, 5 MB.
**Room**: k_words is 29318 of 32768 bytes - the next word for the chip wants a suit of its own (k_chips). **Next**
for speed, in the order of what each may give: more threads at once (the chip has 168, we allow 64), sixteen
numbers at once, a loop in the kernel instead of pieces written out (jumps), work that is heavy per number.
- [ ] **v3.1.31** **Seen on the Y520: 128 threads of a kernel of ours did the processor's work, 1024 of 1024. `chips time`: rows of 1 MB and the time against the processor's (T92).**
**The owner's photograph of v3.1.30**: `chips xor` - "Right: 1024 of 1024", 0x3C6EF362 XOR 0x9774A3B7 = 0xAB1A50D5,
"THE EXECUTION UNITS DID THE SAME WORK AS THE PROCESSOR". So reading through the data port, instructions with two
sources, `shl`, `add` with a number, a thread's own number in g0.1 and many threads at once all hold on the HD 630,
and `pyton/eu.py` gives right code for them. **`chips time`** (k_words): the three rows are 1 MB each, from our page
11 on - one buffer of 3 MB to the chip, 768 more places of its table (what stood there is kept in the memory taken
and put back). A thread works 512 bytes: sixteen times what `chips xor`'s kernel does, written out one after
another (`pyton/eu.py time`: 123 instructions - there are no jumps in eu.py yet), so the walker starts 2048
threads. *The time*: the processor's own clock from the go until the whole third row is right - the processor looks
on meanwhile, from where it last found a number not yet right, three seconds at most; then the processor does the
row itself, a word at a time on one core, eight times over; the word says both in thousands of ticks and how many
times the processor's time the chip took, and whether all 262144 numbers are right. *What to expect, said before it
is measured*: the chip slower, perhaps much - a thread is started for every 512 bytes, eight numbers go through
the data port at a time, at most 64 threads run at once (the chip has 24 units of 7 threads), and XOR is the
lightest work there is; the chip's turn comes with heavy work per number (fractions, the shapes' rays). *Tried
here*: eu.py also proves `chips xor`'s kernel now; the build (both assemblers the same bytes); the system starts in
QEMU and the word answers where there is no such chip. *Not tried*: the word on the chip, and its own loops (the
filling, the looking on, the processor's turn) were read, not run. New in it and so what may fail: a buffer larger
than 2 MB (its size goes into a third field), 3 MB taken in one piece, 779 places of the table.
- [ ] **v3.1.30** **Seen on the Y520: the execution units wrote into our memory. `chips xor`: the first kernel that reckons; `pyton/eu.py`, the seed of a back for the chip (T92).**
**The owner's photographs of v3.1.29 on the Y520** (HD 630, 8086:591B): `chips ring` - the command carried out, then
"THE CHIP CARRIED OUT A BATCH OF OURS" (register 0x56415421 back, mark 0x444F4E45; the write through the window
still does not appear - unexplained, and not needed); `chips kernel` - head = tail = 0x10, no error, the engine at
rest (0x200), mark 0x4B45524E: "the kernel began and ended on the execution units"; `chips memory` - `as letters:
"The units of the chip wrote this"` and "THE EXECUTION UNITS WROTE INTO OUR MEMORY". So all that was read from the
maker's code and the two things assumed (the surface's cache setting 0; g1 and g2 as the message's registers) hold
on this chip. **`pyton/eu.py`** - the instructions of the execution units said in words (mov, add, xor, shl, send;
registers, single numbers, messages to the data port) come out as their four numbers; run by itself it proves that
the two kernels the Y520 carried out come out byte for byte, and prints a kernel as lines for a .kasm. No classes.
It is where a back from PyTon / Vatman's circuits to the chip's code will grow from. **`chips xor`** (k_words; the
same road, eleven pages now): three rows of 1024 numbers one after another in one buffer; the walker starts **128
threads**; each reads its own number from g0.1 (*read*: Mesa's brw_fs.cpp, emit_cs_work_group_id_setup - g0.1, g0.6,
g0.7), takes eight numbers of the first row and eight of the second through the data port (untyped surface read:
kind 1, one register back - *read* in brw_eu_emit.c), XORs them and writes eight into the third: 18 instructions,
made by eu.py. The processor then does the same; the word says how many of the 1024 are right, shows one sum, and
the verdict: "the execution units did the same work as the processor". *Tried here*: eu.py's proof; the build (both
assemblers the same bytes); the system starts in QEMU and the word answers where there is no such chip. *Not tried*:
`chips xor` on the chip. New in it and so what may fail: reading through the data port, an instruction with two
registers as sources, `shl`, `add` with a number, many threads at once. Next: rows larger than a page and the time
against the processor's (Vatman's measure); then eu.py fed from a circuit instead of by hand.
- [ ] **v3.1.29** **`chips memory`: a kernel of ours that writes into memory (T92 - the owner's priority); T114 written down.**
The step after `chips kernel`: a kernel whose work is *seen*. *Read first* (Mesa, the maker's open code):
`src/intel/compiler/brw_eu_emit.c` (brw_untyped_surface_write and its descriptor: the second port of the data cache,
service 12, kind 9; the low four bits of the control say which channels are *left out*, the next two how many places
at once - 2 is eight; no head), `brw_eu.h` (the lengths of a message: bits 28:25 and 24:20, the head bit 19; control
13:8, kind 17:14, the surface's number 7:0), `brw_eu_defines.h` (the numbers themselves), `src/intel/isl/
isl_surface_state.c` (how a buffer's RENDER_SURFACE_STATE is filled) and `gen9.xml` (where each of its fields lies;
it also confirmed the walker's fields as `chips kernel` has them), `isl.h` (RAW = 511). **What the word does**
(k_words; `chips memory`, the same road as `chips kernel` with three things more): the kernel's descriptor names a
table of one surface; the table names a surface - a buffer of 4096 plain bytes at our eighth page; the kernel is 19
instructions: eight `mov (1)` put the places 0, 4 .. 28 into g1, eight more put "The units of the chip wrote this",
four letters each, into g2, one `send (8)` hands both to the data port ("write, surface 0, one channel, eight places
at once"), then the two instructions that end a thread. The word says all `chips kernel` says, then what stands in
the eighth page - as a number and as letters - and the verdict: **the execution units wrote into our memory**, or
not. *Not read but assumed, and so marked*: the cache setting of the surface (MOCS) left 0, as in the base addresses;
that the units' message registers may be g1 and g2 of a thread that was handed only g0. *Tried here*: the suit builds
(the system's own assembler and NASM give the same bytes), the system starts with it in QEMU and `chips memory`
answers there as `chips` does where there is no such chip (test/qemu/q_v3_chips.txt). *Not tried*: the word on the
chip - and `chips kernel`, on which it stands, was not seen on the Y520 yet either; if that one fails, this one
fails the same way and the first is to be mended first. **T114 (the owner, new)**: the desk put together by its
user from objects - written into section P, not begun.
- [ ] **v3.1.28** **`chips kernel`: the first kernel of ours for the execution units of the Intel chip (T92 - the owner's priority).**
*Read first, as promised*: the forms of the commands and of the units' instructions are the maker's own, from his
open code - Mesa's `src/intel/genxml/gen9.xml` (PIPELINE_SELECT, STATE_BASE_ADDRESS, MEDIA_VFE_STATE,
MEDIA_INTERFACE_DESCRIPTOR_LOAD, GPGPU_WALKER, MEDIA_STATE_FLUSH, INTERFACE_DESCRIPTOR_DATA; they also confirm the
three commands `chips ring` already used) and `src/intel/compiler/brw_inst.h` (where every part of a 128-bit
instruction lies). *Not read from the paper but remembered, and so marked as such*: the value for the cache's shares
(0x60000060 in register 0x7034) and the way the maker's driver ends a compute thread (a message to the thread
spawner, 0x82000010). **What the word does** (k_words; `chips kernel`): eight pages of ours into the chip's table;
the ring as before; a batch - the cache's shares, the general-purpose pipeline chosen, where descriptors, kernels and
surfaces lie, how many threads may run, the descriptor of our kernel loaded, **the walker told to start one group of
one thread**, a flush, a mark into our memory, the end. The kernel is the smallest there can be, two instructions:
`mov (8) g127:ud, g0:ud` and `send (8) null, g127` to the thread spawner with "end of thread" - it begins and ends.
The word then says where the engine stands, its errors, whether it is at rest, the mark, and a verdict: the batch ran
to its end, no error, the engine at rest - **the kernel began and ended on the execution units**; or which of the
three failed. *Tried here*: the batch's nine commands have the lengths their heads say (counted by a script); the
system starts with the larger suit. *Not tried*: the word itself - QEMU has no such chip. On the Y520 it is an
experiment like `chips ring` was: if the engine stops at a command, the word says at which address; a restart clears
it. A kernel whose work is *seen* - one that writes into memory - needs a surface and the data port's message: next.
- [ ] **v3.1.27** **Npad's reader shows a letter at a time - what the owner meant (T100); Npad stands on the desk.** The owner: "I
do not know whether you understood which function I want: when the text is marked it is not written out whole - the
command reads it from a buffer letter by letter, a letter stays some time, say 200 milliseconds, then the next - and
they are at one place of the screen. If you learn to read so you need not move your head, the letters come at one and
the same place; only unknown words like names slow it a little. It prints one letter, the next ... and so the whole
text! At one place of the screen!" It had been made a *word* at a time (he had written of both). **Now**: one letter,
eight times the size of the system's, in the middle of the window, stays 200 thousandths of a second, then the next
at the very same place; between two words nothing for a moment; the letters of everyday words stay a little less
(180), of a name or a long or unknown word a little more (250 - 270, and a name that came three times is known:
200); the gap is longer after a comma and a full stop. Up / down: 20 thousandths less or more a letter (40 to 600);
Tab: the other way (a word at a time) and back; Space, left / right, ESC as before. *Seen in QEMU*: the letter "e"
alone in the window, "word 3 of 9 - a letter stays 200 thousandths". **Npad stands on the desk itself** - the owner
looked for it there and found only Notepad (apps/places.txt no longer sends it into System programs). On a disk that
was updated, not installed, the old Notepad stays where it was: an update adds and replaces, it does not move or take
away. **Told by the owner (v3.1.25, 26)**: started from the disk the old `desktop` is entered but not Desk2 - the
Sentinel stops it (the three spoilt objects: the second update is still to be done); the mouse came back with `usb
boot on`; a double click on a program's bar did nothing (only Files and Npad follow their size yet).
- [ ] **v3.1.26** **A double click on a window's bar makes it whole (T106); the shell's screen is cleared when the desk is left; eight
new tasks of the owner.** *The double click - seen in QEMU* (test/qemu/q_v3_whole.txt): two clicks on the bar of Npad
within 0.4 seconds and the window is as big as the screen above the taskbar, its text laid out for that size; two
more put it back where and as big as it was. In the kernel (`window_bar_click`, standing for the line that takes
hold of a window to move it; the same seven bytes). Only a window whose program follows its size can - Files and Npad
today; the others have the size they drew themselves for, so each must be taught first (T05). **The shell's line
after the desk**: the owner saw it stand higher than what was written last. It could not be made to happen in QEMU
(an empty screen, a scrolled screen, a line begun, by the word and by the Windows key); what he proposed is done -
when the desk is left the shell's screen is cleared and it says "Back in the shell." at the top (`desk_left`). The
owner then: "leave that cursor." **New in the list** (section P): T107 GPS and free maps, T108 databases, T109
biometrics, T110 Authenticator, T111 NVision, T112 Fast, T113 a QR program. **The owner's priority now: T92, the
kernel for the graphics chip.** The kernel: 242024 bytes, 3736 free.
- [ ] **v3.1.25** **The update that spoilt `acpi`, `desk2` and `files` on the owner's disk: found, made to happen in QEMU, mended.**
The owner: "a system of v3.0.75 on the disk, updated from the stick: everything was updated but acpi, desk2, files -
we have a problem ... and the Sentinel". *Made to happen here*: the image of v3.0.75 (from the history) as the disk
of a QEMU machine, today's image as a USB stick, `maint`, `update GO` - the update says every object "written", and
the Sentinel then calls exactly those three CHANGED (test/qemu/q_v3_update.txt). **Why**: the system keeps for every
object a room - its sectors rounded up to a number of Fibonacci's row - and writes a replaced object where it lies as
long as it fits that room. The system itself leaves the room when it places an object. **The build did not**: it put
its objects one right after the other. `acpi` had grown by one sector, fitted its "room" and was written into the
first sector of `desk2`; `desk2` (five sectors more) into `files`; and so on down the row. Every build since v3.0.11
had this in it; it showed when three neighbours grew at once. And a second fault hid it: `update` compares the two
*lists* of sums, the stick's and the disk's - after the first update the lists are the same, so the spoilt objects
were "the same" for every later update. **Mended**: (1) the build leaves every object its room (`room()` in
tools/build_disk.py; the image is laid out so, and is no bigger); (2) the kernel, before it writes an object where it
lies, looks whether another object lies in those sectors (`put_room`), and if so finds a new place; (3) `update`
looks at the object on the disk itself - reads it and takes its sum - not only at the lists (`update_disk_same` in
k_tools). *Seen in QEMU* (q_v3_update2.txt, q_v3_after.txt): the spoilt disk updated **twice** with a restart
between - the first time the old system on the disk does the writing and only brings the new kernel and the new
k_tools; the second time the new ones find the three, write them to new places - and the Sentinel says "116 system
objects checked - all genuine". **For the owner's disk the same way: update, restart, update, restart.** The owner's
thought - the Sentinel's list should carry its version, and an update take only a higher one - is T76 (never older):
not made yet.
- [ ] **v3.1.24** **The floors are not made at the start any more (the owner, on the Y520: "only from the stick, v3.1.23 - the desk
does not want to start").** What is known: with v3.1.20 the machine went out when the desk was entered; from v3.1.21
the floors were loud - and for a *program* a loud reach is what any fault of a program is: the program is closed and
the shell stays. "The desk does not start" fits that exactly: on the Y520 Desk2 reaches into the 6 MB the floors had
taken. Why it does so there and not in QEMU is not known; the floors took the first free 8 MB, which lie among
everything the system took and gave back while starting. **Now**: (1) nothing is made at the start - the system
starts as it did before v3.1.18; (2) **`floors on`** makes the floors, and takes their 6 MB from the *top* of the
memory under 4 GB, where nothing has ever lain; (3) a reach into them is remembered - `floors` says how many times,
at which address and by which instruction - so one try on the Y520 says who it is. Seen in QEMU: not made at the
start; `floors on` (the floors at 0x7F800000 with 2 GB), the desk and a program run, the cellar looked 23 times,
nothing reached in; `floors test` gives the red screen. **A sound when a prompt is done**: the owner asked for it -
`C:/Users/Vatlot/Desktop/claude_done.py`, run by Claude as the last thing of every answer (DIRECTIVE.md). **Reported
by the owner and not looked into yet**: a system of v3.0.75 on the disk, updated from the stick of v3.1.23, took
everything but `acpi`, `desk2` and `files`, and its Sentinel is unhappy; the mouse did not move when started from the
stick (a stick written anew has `usb boot on` off - to be confirmed).
- [ ] **v3.1.23** **Npad is pulled by its corner (T05).** The second program that follows the size of its window (Files was the
first): a small square in the lower right corner; when the window has a new size Npad takes as many letters a line
and as many lines as fit, the line of state moves to the new bottom, and the reader's big word stands in the new
middle. *Seen in QEMU* (test/qemu/q_v3_npad_size.txt): the corner dragged outward - the window is larger, the text
laid out anew with longer lines. Left of T05: the other programs, one by one; an outline while the corner is held.
- [ ] **v3.1.22** **What was begun, carried on "in one breath" (the owner): Npad and `work` seen in QEMU; `shapes` by all the cores;
the maker of code knows every kind of element; a program's memory above 4 GB.** **Npad (T100)** - *seen in QEMU*
(test/qemu/q_v3_npad.txt): System programs -> Npad opens; typing works; F5 reads - the picture shows "Hermione."
four times as big in the middle of the window, its third letter red on the mark, the line of how far, "word 5 of 21 -
300 a minute - STOPPED" after Space; it ends with the cursor where the reading stopped. **`work` by program (T94)** -
*seen in QEMU*: with Npad kept while the shell has the screen, `work` ends with "Npad: 4955 million cycles". **`shapes`
(T97)**: the picture is cut in bands of eight rows and every core takes the next band (`cores_do`); what a ray keeps
while it steps lies on the stack of the core that draws it, no longer at one place for all. *Seen in QEMU on four
cores*: the picture whole, no band missing. On the Y520 it gave 33.8 pictures a second on one core; what four give is
to be seen. **Vatman's maker of code (T96)**: `vat_make` knows less, choose and the latch besides the gates and the
sums - every kind of the seed's Vatman but the rows; a latch is made after all the others (first every latch looks,
then every latch takes). `vatman` has a second circuit, one that remembers: a latch and an adder in a loop counting by
3, driven and as code, and it says whether the latch holds three times the ticks. *Tried*: `python
test/vatman/check_make.py` cuts the maker and the driver out of the suit's source and runs them on this machine's
processor - 400 circuits made at random of every kind, 1000 ticks each: all made into code, none different from
driven; the counter holds 3000; a latch that looks past the row, a link to itself and an unknown kind are refused.
And `vatman` whole in QEMU: "it counted right". **Memory above 4 GB (T101's leftover)**: `memory_ok` - the look at
every address a program hands the system - stopped at 4 GB; it goes as far as the map of free memory now.
*Left open in this*: the room for made code is 512 bytes and the maker does not yet look whether a circuit fits (the
two circuits of the word are 115 and 59 bytes).
- [ ] **v3.1.21** **The machine went out when the desk was entered (the owner, on the Y520, v3.1.20) - the floors say why from now
on, and the table of segments is no longer acted on (T95).** The owner: "3.1.20 has a bug: when it goes into the desk,
Desk2, the machine goes out; `floors test` passes." It could not be made to happen in QEMU (2 and 4 cores, `cores
all`, Doom started): it is the Y520's own. Two things could do it, and v3.1.20 could not say which, because going out
silently says nothing - also to us: (a) the cellar found the processor's table of segments changed - on a real
processor a mark in that table changes when a core first takes up work in another ring, and on the Y520 four cores do;
(b) something of the desk reaches into the 6 MB of the floors - memory it should not touch, which nobody noticed
before. **Now**: (a) the table of segments is watched and counted, not acted on (`floors` says how many times it was
found changed); only the key the system is signed with is fatal. (b) The floors are **loud** while they are being
made: a reach into them gives the ordinary red screen - its CR2 and RIP say where and who - and `floors` says between
which addresses the floors lie, to hold against it. **`floors quiet`** makes the machine go out silently instead, as
the owner wants it in the end; `floors loud` says again. Seen in QEMU: loud, `floors test` gives the red screen with
CR2 in the cellar; quiet, the machine goes out. *To be seen on the Y520*: whether the desk is entered now; what
`floors` says of the table of segments; and, if a red screen comes, its picture.
**Two ideas of the owner written down** (section P): T104, two programs joined in one window with a channel between
them; T105, Vatman on the SSD.
- [ ] **v3.1.20** **`chips ring`, the second step: a batch of commands (T92).** After the first command is carried out the word now
goes on: commands of ours lie in a page of their own, and the ring holds only "go and carry out what lies there"
(MI_BATCH_BUFFER_START). The batch puts a number into a register of the engine (its first general one, 0x2600), has
the engine write that register into our memory (MI_STORE_REGISTER_MEM), puts a mark beside it and ends. The word says
the ring's head, the errors, what came back and the verdict: "THE CHIP CARRIED OUT A BATCH OF OURS", or how far it
got. A kernel for the execution units is handed to the chip in just such a batch, so this is the last step before
one. *Written from the maker's papers as remembered; not tried - QEMU has no such chip; an experiment for the Y520.*
**The first kernel for the execution units is not written yet, and why**: it wants the exact form of about eight
commands of state and of the units' own instructions (128 bits each), and a mistake in any is a hung engine with
nothing to say what was wrong - they must be taken from the maker's published papers (or from Mesa, which is the
maker's own open code), not from memory. That reading is the next piece of T92.
- [ ] **v3.1.19** **A picture of a program's own, shown with one call (T101); Doom drawn through it at its own 320 x 200.** *Seen in
QEMU* (test/qemu/q_v3_doom.txt: the first room, two steps forward, a turn - the picture follows). The programs
function has a number 0x17: six numbers - x, y, how wide, how tall, where the dots lie in the program's memory, how
many times as big (1 to 8) - and the multiplexer's list of drawings a ninth kind (`picture_service`, `picture_note`
in kernel/New.kasm): when the list is drawn into the program's window the dots are copied out of the program's
memory, cut at the window's edges. The memory is looked at first (`memory_ok`): a program shows only what is its own.
PyTon: `picture(wide, tall)` makes one, `picture_strip(p, x, y0, y1, colour)`, `picture_dot`, `picture_fill` draw
into it in the program's own memory (no call of the system), `picture_show(p, x, y, times)` shows it. **Doom** draws
its view so: 320 columns, 200 rows, shown twice as big - about two thousand strips a view, each a few instructions,
and one call of the system instead of a thousand. One place of old code changed, as long as it was. *Known and left*:
`memory_ok` still says no to any memory above 4 GB - nothing lies there until the lower memory is used up, but a
program that got its memory there could hand the system nothing; to be mended with the rest of what assumes 4 GB.
Next for Doom: the walls with their textures - a column of a texture into a column of the picture.
- [ ] **v3.1.18** **Floors, the first step: a cellar in no table of pages, an empty floor 0 around it, a lift that only goes up -
and the machine goes out when somebody comes down (T95).** *Seen in QEMU* (test/qemu/q_v3_floors.txt, on a full
processor with 2 GB and on a plain one with 512 MB). At the start (`floor_start`) 6 MB of memory are taken: the middle
2 MB are **the cellar**, the 2 MB under and over it **floor 0**. The cellar gets tables of pages of its own - copies
of the kernel's in which it stands - and its own code, copied into it; then all 6 MB are taken out of the kernel's
tables. Every program's tables are copies of the kernel's, so no program has them either. Nothing can call the cellar:
it has no door. **The lift**: about once a second the clock's interrupt (`floor_beat`) changes to the cellar's tables,
lets the cellar's code look at what it guards, and changes back. **Coming down**: any reach into those 6 MB - by a
program, by the kernel, by a wild pointer - is a fault of the processor; the first lines of the kernel's fault
handling (`floor_fault`) see where it was and put the machine out, saying nothing on the screen; so does the lift if
the cellar finds what it guards changed. What it guards in this step: the key the build is signed with and the
processor's table of segments - a sum of each, taken when the cellar is made. That is little on purpose (only what is
known never to change); the table programs call through, the interrupts' table and the Sentinel's list come as each is
looked into. `floors` (k_words, entry 4) says how it stands and how many times the cellar has looked; **`floors
test`** reaches into the cellar: in QEMU the machine went out, the serial log's last line is "[ninux] power off".
Before that: the cellar had looked 16, then 19 times, a program (Doom) ran, the Sentinel said all genuine. Three places
of old code changed, each as long as it was; the kernel is 240712 bytes, 5048 free. *Not yet*: the true reason written
for the owner into the log that cannot be rewritten; the cellar guarding more; the other cores' own beat; floor 1 as
a floor of its own (today it is the kernel as it was). Also in the list now: **T102** the game MarsCraft, **T103** a
program Printer and the joining of printers (the owner, 12 October 2026).
- [ ] **v3.1.17** **Four faults found and mended with the whole system in QEMU (the owner: "you may test in QEMU ... find where the
trouble is").** *All of this was seen in QEMU* (test/qemu/q_v3_now.txt, q_v3_desk_now.txt, q_v3_mem.txt,
q_v3_photon_now.txt). **1. The Sentinel's "CHANGED or MISSING".** Three faults one behind the other, all from
v3.1.00, when programs were first put into drawers. (a) The build made the Sentinel's list by the *place* a line had
in a table; a line moved into a drawer left nothing at its place, and the sum of nothing was written down: every
object so moved was CHANGED. Now the build finds each object by its name, as the kernel does. (b) Many programs have a
second object of the same name, their source; the kernel's search took the first of a name, and in a drawer the source
came first - **`calc` typed in the shell meant calc's source.** Now a plain name is never the source while another
object has the name (`search_plain` in the search of the cabinet; NAME|source still means the source). (c) The kernel
reads as many lines of a table as its head counts, from the first: the moves left gaps at the top, and the object
behind the last gap - `socials` - was not there for the system at all (its icon was missing from the desk). The build
now closes the gaps. The Sentinel: **116 objects checked - all genuine.** **2. Photon stopped the machine** (the red
screen: a general protection fault). Its data must lie at addresses that divide by 16, and since v3.0.79 (`install N
FREE`) what had been put into the old code before it was not a multiple of 16 bytes long. Every such piece is padded
now; the build looks at every place of the old code at every build and stops if one is off. Photon runs. **3. 2292 MB
of 16 GB.** The map of free memory stopped at 4 GB, and on the Y520 most of the memory lies above that. With a
processor that has pages of 1 GB the kernel already maps 512 GB; now the map of free memory goes as far (64 GB taken
as the end). In QEMU with 6 GB: "6133 MB usable" (it was 3061), the desk, Doom and `vatman` run. Memory is handed out
from the bottom up, so what starts at the start lies where it lay. *Not known*: whether every driver can take memory
from above 4 GB when the lower is used up - until then nothing changes for it. **4. Doom runs on the desk** in QEMU: the
window, the first room; the multiplexer takes the thousand drawings of a view. The floors (T95) are next, now that the
whole system can be tried here.
- [ ] **v3.1.16** **Doom, the first piece: the data file read, the first map loaded, its walls drawn - in PyTon (T99).** The owner:
"we shall port Doom - you will read the original code and we shall port what our system needs. That is the way."
*Fetched, by his leave*: id Software's source (github.com/id-Software/DOOM, linuxdoom-1.10, 45090 lines of C, under the
GPL) into `Ninux/doom/src` beside the project - to read, none of it is in the project; and the shareware data file
`doom1.wad` (4196020 bytes, MD5 f0cefca49926d00903cf57551d901abe - the well-known sum of version 1.9) into
`assets/doom/`. **`apps/Doom.asmo`** (480 lines of PyTon; nothing copied from the C - what it does is written again):
the reader of the data file (a head, lumps, a directory - w_wad.c); the map into lists - vertexes, lines, sides,
rooms, walls, the tree (p_setup.c); the picture: the tree of the map walked from the side the player stands on, so
that walls come nearest first; every wall turned into the view, cut at the nearest distance, and drawn column by
column into what is still open of each column - a wall with a room behind it draws only its upper and lower steps
(r_bsp.c, r_segs.c). No textures yet: every wall, floor and ceiling has the average colour of its texture, darker in a
darker room; the sky is a colour. Arrows walk and turn; Tab shows the place from above; ESC leaves. `tools/doom_pack.py`
cuts one map out of the data file (48 KB with a lump of the average colours) and the build puts it into the cabinet as
`doom_e1m1`. PyTon got two calls for it: `data_take(name)` - an object's DATA copied into the program's memory once -
and `peek(where)`. *Tried here*: run by Python with the system's calls stood in for, the pictures were looked at -
`docs/pictures/doom_e1m1.png`: the first room of E1M1 with its pillars and the blue floor, the window with the sky,
and the map from above, which is E1M1's; and the heart of it compiled by PyTon gives fill for fill what Python gives
(five views and the map, the same sums). *Not seen*: the program in the system. Two things may go wrong there and are
not known: a view is about a thousand calls of `fill` (the picture is 160 columns of 4 dots because of that) - how
fast that is, and whether the multiplexer takes so many drawings in one turn. The cure for both is T101. Not yet:
textures, things and monsters, doors, being stopped by walls, sound, the other maps.
- [ ] **v3.1.15** **Npad: Notepad under its new name, and it reads to you a word at a time (T100).** The owner: "instead of moving
your eyes here and there you mark the text, press a button of npad, and it puts the words on the screen one at a time,
at one and the same place, of a set size and at a set pace ... I tried it on Harry Potter and the brain cannot take
unknown words that fast - we need a dictionary: the best known and short words of every day may be shot fast, and at
complicated or long or unknown things like names it should slow down." `apps/Npad.asmo` is Notepad's source (v2.9.59)
under the name Npad, compiled by the new py2asm - the first of the old programs made anew this way - with a button
**Read** (and F5). What is marked is read, or everything from the cursor on: one word at a time in the middle of the
window, four times the size of the system's letters, one letter of it red - a third of the way in, where the eye
takes a word best - and always at the same spot. How long a word stays: the pace chosen (300 words a minute at first),
shorter for the short everyday words (a list of 100 English ones), longer for every letter past the sixth, for a word
this text has not shown yet (and a little for one shown once or twice - a name is slow the first times, then known),
for a capital inside a sentence, for digits, after a comma and more after a full stop and at the end of a paragraph.
So the text itself is the dictionary of its unknown words, in any language. Space stops and goes on; up and down:
faster, slower (100 to 900); left and right: ten words back or on; ESC: the text again, the cursor where the reading
stopped. A line shows how far it is. *Tried here*: it compiles (76 functions), and the rule of the times was run by
Python on a text - "Hermione" stays 54, 41, 33 and then 24 hundredths of a second, "the" 16, "extraordinarily" 46.
*Not seen*: Npad itself - the old Notepad never ran compiled by the new py2asm before. Npad stands in the drawer
`system` (System programs); the old notepad is in `archive`. Left: lists of everyday words for other languages; the
size and the place of the word to be set; reading from any program's text (the clipboard); a text longer than
20000 letters.
- [ ] **v3.1.14** **What the Y520 showed (three photographs); `sentinel` lists only what is wrong; Doom is a task (T99).**
**Seen by the owner on the Y520** (v3.1.12 or .13): *Vatman* - 4 cores run; the circuit 46 million ticks a second
driven, 341 as machine code (7.2 times); a row of 1 MB: a word at a time 8398 MB/s, 128 bits 10660, 256 bits 10860,
**cut among the cores 36983** (3.4 times the best of one core); 16 MB: 4400, 4672, 4768, cores 6272 (the memory is
the limit, as measured before); fractions, 1 MB: one at a time 1185 million a second, 4 at once 2771, 8 at once 2850;
points by a matrix: a number at a time 102 million a second, a point at once 524, cut among the cores **1950** - 19
times; every line "right". *`chips ring`* - the table read back 0x008EA001 (our page, present); the number written
through the chip's window did NOT appear in our page (not understood yet - the window may want to be mapped another
way; the chip itself reached our pages); the ring: head 0x10, tail 0x10, control 1, no errors; in our third page
0x4E494E55 - **THE CHIP CARRIED OUT A COMMAND OF OURS.** So the Intel chip of the ninth generation takes the old ring
with the chip's own table of memory: no lists of contexts are needed for a first kernel. *`shapes`* - the bodies on
the screen as drawn here, 169 pictures in 5 seconds (33.8 a second). **`sentinel`**: the owner could not photograph
its list - 113 lines run past. Now only the CHANGED and the MISSING are listed (one place of the old code, the same
five bytes; the line of sums at the end is as it was): the ten that the start names in red can be read. *Not seen.*
- [ ] **v3.1.13** **The work of every program: the cycles of its turns (T94).** The multiplexer's `mux_turn` - where a program is
given its turn and taken back - reads the processor's clock of cycles before and after (`work_turn`, standing for
the call of `mux_switch`, the same five bytes; the plain kernel is still the 220000 of v2.9.59) and adds the
difference to the program's record (+0x1C8). `work` ends with a list: every program that runs and the million cycles
its turns have had - the desk too. This part needs no special processor, so it is said in QEMU as well, under the
line that says the energy is not counted there. *Written without QEMU; not seen* - and it sits in the path of every
turn of every program: if after v3.1.13 programs do not start or the desk stands still, this is where to look. Left
of T94: turns given on other cores (`mux_turn_elsewhere` goes the same way if it calls mux_turn - not looked into);
energy shared out among programs by their cycles; the panel in Tuner. **T91**: no more words were moved out this time
- the kernel has 6 KB free and k_words 17 KB for new words; `tasks` and `lolz P` are small and woven into the shell's
own function and the reader of disks, the keyboard on the screen and `install` are woven into old code: to be moved
when room is needed, not before. **T95, the floors: not begun in code.** It means page tables of the kernel itself
changed while it runs; written blind, a mistake there is a system that does not start, with nothing on the screen to
say why. It wants the owner's leave to try the whole system in QEMU while it is written, or to be done in small
steps each seen on the Y520 first.
- [ ] **v3.1.12** **`shapes`: bodies of round shapes, joined smoothly, drawn by rays - no triangles (T97, the first piece).** The owner:
"instead of triangles ... three spherical surfaces, the space between them averaged." The word (k_words, entry 3)
draws three spheres that move past and through one another for five seconds, 320 x 200 dots shown twice as big in the
middle of the screen, and says how many pictures a second it made. How: a shape is a formula that says how far a point
is from it (`shp_far_from`: for a sphere the distance to its centre less its radius); shapes are joined by a smooth
"least of the two", so where two come near the surface runs between them; for every dot a ray leaves the eye and steps
along itself by that distance until it is nothing (a hit) or the ray is far; at a hit the slope of the distance is the
way the surface faces - that gives the light (from the upper left) and here also the colour. *Tried here*: the routine
that makes a picture was run on this machine's processor outside the system and the pictures looked at -
`docs/pictures/shapes.png` has three moments: one body, two bodies joined by a neck, three flowing into one; 63
pictures a second here, a number at a time on one core. *Not seen*: the word in the system (the putting on the screen).
It is the plainest form on purpose: one formula for every dot. Next of T97: the same as rows (a row of dots a step),
so that Vatman's ways and the graphics chip can take it; more shapes (a box, a body of flat sides); the colour of our
own with more levels. k_words: 14508 bytes of its 32 KB.
- [ ] **v3.1.11** **`chips ring`: pages of ours in the graphics chip's table of memory, a ring, the first command (T92).** *Written from
the maker's papers as remembered; nothing of it can be tried here - it is an experiment for the Y520, and it says what
happened.* (1) Three pages of the system's memory are written into the chip's table (64 bits a page, in its registers
from 8 MB on) at 128 MB of the chip's space - far from the firmware's picture at 0; what stood there is kept and put
back at the end. (2) A number written through the chip's window of memory (0xA0000000 + 128 MB) must appear in our
page: then the table works. (3) The render part is woken; lists of contexts are switched off in the engine's mode
(0x229C), the ring is set up in the old way - start 0x2038, head 0x2034, tail 0x2030, control 0x203C, the page of
state 0x2080 - and one command is written into it: MI_STORE_DATA_IMM, "put 0x4E494E55 at our third page"; the tail is
moved past it and half a second waited. It says the ring's registers, the engine's errors, what stands in the page,
and the verdict: **the chip carried out a command of ours**, or not. This generation is meant to be driven by lists of
contexts; whether it still takes the old ring is what the word finds out - if not, that newer way is the next step.
The picture on the screen is not touched; if it freezes all the same, a restart mends it - nothing is written to a disk.
- [ ] **v3.1.10** **Vatman: rows cut among the cores; two new kinds - fractions and points (T96).** `vatman` in the shell now also:
(1) says how many cores run, and for rows of 1 MB and 16 MB works them **cut among the cores** in pieces of 64 KB - by
the kernel's own `cores_do`, which v2.9.59 had for its `cores bench`: every core takes the next piece until none is
left; (2) **rows of fractions** (32 bits each), `c = a * b + a` over a row of 1 MB: one at a time, 4 at once, 8 at once
- millions a second; (3) **points turned by a 4 x 4 matrix** - a row of 65536 points (x, y, z, w), every one made
twice as big and moved by (1, 2, 3): a number at a time, a point at once, and cut among the cores - millions of points
a second. Each says whether what came out is right. *Tried here*: every one of these routines was run on this
machine's processor outside the system - the fractions give 4.5 everywhere, 65536 random points come out right by both
ways, the pieces put together give the whole row. *Not seen*: the word in the system - above all the other cores
taking pieces (they do the 128-bit work: the 256-bit registers are turned on for the shell's core only). These kinds are
row routines yet, not elements a circuit is made into code from: that, and a matrix times a matrix, are next.
k_words: 8960 bytes.
- [ ] **v3.1.09** **The bar `|` between the name of an object and its part (T98).** The owner: "to be rid of the madness of writing paths - `/` here, `\` there, `\\` or `//` in a third place of programming - we can use `|`, the straight bar. Elementary, Watson!" In NinuxOS there is one such sign: between an object's name and a part of it (`NAME/script`, `NAME/data`). It is written **`NAME|part`** from now on. The search of the cabinet (`ob_search`, behind every finding of an object by name) takes the bar as the slash it knew; the slash is still understood, because programs made before say it and the kernel's own texts build names with it. A name itself may have neither: saving an object, `rename` and the rename on the screen refuse a bar as they refused a slash. Four places of the old code, each as long as it was (the plain kernel is the 220000 bytes of v2.9.59; pyton/asm.py and NASM give the same 239624). *Written without QEMU; not seen*: `show NAME|script` (or whatever part an object has) must do what the slash did, and the slash must still do it. Left: the texts of the system and the papers that show the slash; between machines (PROTOCOLS) nothing is changed - there a name and a machine are joined by `@`.
- [x] **v3.1.08** **(Seen by the owner on the Y520, a photograph: the circuit read through - it may run; driven element
by element 55 million ticks a second; made into machine code (115 bytes) 341 million - 6.1 times; sums 6, carries 8;
21862 million additions a second with 64 adders a tick. Rows: 16 KB - a word at a time 9499 MB/s, 128 bits 14496, 256
bits 17280; 1 MB - 8377, 10657, 10861; 16 MB - 4400, 4672, 4768; every row right. The 256-bit registers came on. The
same photograph shows at the start: "Sentinel: 113 system objects checked - 10 CHANGED or MISSING" - to be looked into:
the owner is asked for what `sentinel` lists.) `vatman` in the shell of NinuxOS itself: a circuit read through, driven, and made into machine code by the system; rows of memory (T93, T96).** The owner: "I need tests with Vatman, a command ... I want to see this Vatman at work." The word (the suit k_words, entry 2) takes the full adder of the seed's Vatman - eight elements of five words - and: reads it through (every kind known, every link to an element before it); drives it element by element for a second; **makes it into machine code** (`vat_make`: for every element three instructions - the nest of a taken, joined with the nest of b, put into its own nest - 115 bytes for this circuit) and runs that for a second; says how many million ticks a second each way, how many times faster the code is, what stands in the nests (sums 6, carries 8 for the inputs 12 and 10) and how many additions that is with 64 adders a tick. Then rows: three rows of 16 KB, of 1 MB and of 16 MB, one XORed with another into the third, a word at a time, 128 bits at once, and - on a processor that has them - 256 bits at once (the system turns those registers on for the core, they were never on); MB a second for each, and whether the row is right. *Tried here*: the maker and the code it makes were run on this machine's processor outside the system - the nests come out the same as driven (6, 6, 8, 0, 8), 1 + 1 + 1 gives sum 1 carry 1, a link forward and an unknown kind are refused. *Not seen*: the word itself in the system - the timing by the clock, the memory taken and given back, the 256-bit registers turned on. All on one core; the cores, and kinds for fractions, points and matrices, are next. The Photon demo does not go through Vatman: it will not change. The kernel 239576 bytes, k_words 7.7 KB. The same bytes by pyton/asm.py and NASM.
- [x] **v3.1.07** **(Seen by the owner on the Y520, a photograph: k_words is put on; `chips` says the picture is 1366 x 768,
pipe A 0xC0000000 (on), its plane 0x84000000 (on, 32 bits a dot), the line 0x56 (86 x 64 = 5504 bytes = 1376 dots), the
picture at 0 of the chip's table of memory; all three parts asleep. `chips wake`: "the render part is awake" - the chip
takes our write and answers within half a second - and its ring's head, tail, control and the engine's mode are all 0:
nobody has ever set the render engine up on this machine; it is ours to set up. `suits` is not the word that lists the
suits: point 16 (d) was wrong.) A seventh kernel suit, k_words; `chips` reads the chip's own registers (T92); the owner's design of the 3D engine and of Vatman's instructions written down (T97).** *Written without QEMU; the new suit has not been seen to be put on.* **The owner on the Y520 (v3.1.06)**: the system starts; `work` works ("3.869 watt-hours so far"); `chips` says 8086:591B, Intel's, registers at 0xB0000000, window at 0xA0000000, ninth generation (Kaby Lake), 32 MB kept - and no second chip (the NVIDIA one is not on the bus the kernel reads, or is switched off by the firmware). **k_words** (`kernel/suits/Words.kasm`, 4088 bytes): the suit k_tools was full, so words of the shell have a suit of their own - it stands at 0x8E000, the second half of the room the kernel kept for k_net (k_net is 24 KB and may now be 32, not 64). The kernel's list of suits has seven lines; `work` and `chips` moved there (k_tools: 28018 bytes again). **`chips`** now also reads registers of an Intel chip (reading only): the picture it shows (width x height), pipe A, its plane, the plane's line and where its picture lies, and whether the render part, the media part and the blitter are awake. **`chips wake`** writes one thing: it asks the render part to wake (0xA278), waits up to half a second, says its ring's head, tail and control and the engine's mode, and lets it sleep again. The kernel: 239512 bytes, 6248 free. The same bytes by pyton/asm.py and NASM (56 sources).
- [x] **v3.1.06** **(`work` and `chips` seen by the owner on the Y520.) `work`: the energy and the work of the processor, counted by itself (T94); what Vatman could gain, measured (T96); `chips` (T92, the first step).** *None of the three words has been seen: they read a real processor and a real bus - to be tried on the Y520.* **T94.** At the start the kernel looks whether the processor is an Intel Core of the fourth generation or newer and not a machine inside a machine (`work_start`); if so it reads the processor's own count of energy every ten seconds and keeps what was added (`work_sample`, in the system's round and in the shell's waiting - the registers are 32 bits and go round within the hour), and turns on the counter of instructions. `work` (the suit k_tools, entry 23) says: seconds since the start; the processor's joules, watt-hours and watts on average; on the sixth to ninth generation its cores and the memory apart; the cycles of the core the shell runs on and the MHz that makes on average; the instructions it carried out; the screen, the disks and the board **as an estimate** (12 W, a number written in the suit); and the sum. Not yet: per program, the other cores' cycles, a panel in Tuner. *A risk said plainly*: `work_start` reads and sets registers of the processor at every start; on a processor that refuses one of them the system would stop at the start - if the Y520 does not start with v3.1.06, that is where to look. **T96.** `python test/vatman/bench.py` (test/vatman/RESULTS.md) ran the same work each way on this machine's processor (an i5-11320H under Windows). A row XORed: as Vatman's loop is written now 9 GB a second; a plain loop 16 - 23; the wide instructions 65 while the row fits the first cache (2.8 times the plain loop, 7 times Vatman as it is) but only 18 for a row of 1 MB (1.1 times); on four threads 73 - 99 (4.2 - 4.5 times); and **for a row far larger than the caches everything gives the same 4.2 GB a second** - there the memory itself is the limit and neither wide instructions nor cores help. A circuit of gates: 87 million ticks a second driven element by element, 1117 million as straight machine code - 13 times. [Claude had said 4 - 8 times for wide instructions and 2 - 4 for cores before measuring: the first holds only against Vatman as it is and in the first cache; the second holds while the rows fit the caches.] So what is worth making, in this order: a checked circuit turned into machine code; rows cut to the size of the caches and given to the cores; wide instructions inside that. **T92.** `gpu` was a word of the kernel already (the screen of a machine inside a machine), so the new word is `chips`: every graphics chip of the PCI bus - whose, which, where its registers and its window of memory lie; for Intel's the generation of its execution units and the memory the firmware kept. It reads the bus's settings only. What it says on the Y520 decides the next step (the registers mapped and the chip woken). pyton/asm.py now refuses a name that stands at two places (it went round 200 times instead). The kernel: 239480 bytes, 6280 free; k_tools 30908 of 32768 - **the suit is nearly full: the next word wants a suit of its own.** The same bytes by pyton/asm.py and NASM.
- [ ] **v3.1.05** **Vatman, the driver of circuits in memory (T93, begun); `parts` out of the kernel (T91).** *Vatman* (`kernel/seed/Vatman.asmo`, low PyTon, compiled with the seed beside Trainman): a circuit is a bank of the conductor that holds a row of elements - `[what it does] [link a] [link b] [its nest] [what a latch takes next]` - and a link is the number of another element, as a wire would be. Nothing in a circuit is code: Vatman, the controller, does what each element does and puts the result into its nest, one walk along the row a tick. Fifteen kinds: a constant, an input, and, or, xor, not, add, sub, less, choose, **a latch** (the only one that remembers and the only one a loop may go through), and four that work **whole rows of memory where they lie** (row and, or, xor, not: the nests hold where the rows are - the part that is processing in memory proper). Before a circuit runs it is read through (`vt_check`): its mark, every kind, every link inside the row, no loop but through a latch, every row a bank of the circuit's own owner and long enough; one that does not pass is not driven. Words: `vt_new`, `vt_set`, `vt_put`, `vt_get`, `vt_check`, `vt_run`, `vt_list`. The seed (0.4) has the word `vatman`: a full adder of five gates (1 + 1 + 1: sum 1, carry 1; with words in its inputs as many adders as a word has bits), a latch and an adder counting by 3 for ten ticks (30), two rows XORed into a third (8 of 8 words right), and three circuits refused - a link past the row, a loop through no latch, a row that is another owner's bank; then the conductor finds 0 faults. *Tried*: `python test/seed/run_seed.py` - the seed with `vatman` typed says on 27 machines in QEMU, letter for letter, what the model of low PyTon says (on the two AVR boards Trainman has no memory to give, so Vatman says so and drives nothing); test/objects (25 machines take the three objects) and test/full (27) pass as before. *What it is not*: faster than the processor doing the same - the processor still does every element's work; the gain of real PIM (the data never leaves the chip) is not here. *Next, when the owner says*: the rows worked by the wide instructions of the processor and by more cores; a circuit handed in by an object that comes later; circuits in the kernel of the PC beside the seed. **`parts`** (the partitions of a SATA disk, 1.5 KB) is entry 22 of the suit k_tools; the kernel keeps the number of the disk (`lolz P` reads it) and the lines that put the suit on. The kernel is 238840 bytes: 6920 free; k_tools 28018 of 32768. The same bytes by pyton/asm.py and by NASM; the plain kernel still the 220000 of v2.9.59. *Not seen*: `parts` and `acpi devices` typed in the shell must say what they said before. **T92** (kernels for the GPU in PyTon) waits for the owner's word on which chip: nothing of it can be tried on this machine without a chip chosen.
- [ ] **v3.1.04** **Room in the kernel: the reader of AML out into the suit k_tools (T91, begun); what the owner has seen; two new tasks first.** The owner: "then move things into suits". `acpi devices` - 500 lines that go through the DSDT and the SSDTs - is a word of the shell and nothing the kernel stands on: it is entry 21 of k_tools now (kernel/suits/Tools.kasm); the kernel keeps the finding of the tables and a few lines that put the suit on and jump into it. The kernel is 240376 bytes (it was 242280): 5384 free of its 480 sectors. The plain kernel is the 220000 bytes of v2.9.59 still; pyton/asm.py and NASM give the same bytes for the kernel and the suit. *Not seen*: `acpi devices` typed in the shell must say what it said before. **The owner has seen working on v3.1.03**: System programs in the menu (T23), Alt + Tab (T07), windows that stick (T06), Files pulled by its corner (T05), the icon that goes with the mouse (T04). **New, before everything else** (section P): T92, kernels for the GPU written in PyTon (the owner's question about CUTLASS), and T93, processing in memory with virtual circuits and a Vatman beside Trainman (the owner's idea).
- [x] **v3.1.03** **JSON, CSV and XML in PyTon (T13, T14, T12).** `pyton/formats.ptn`, a library written in PyTon itself: `json_read(text)` gives a dict, a list, a text, a number, True, False or None, `json_write(value, indent)` the text again; `csv_read(text, sep)` a list of rows, `csv_write(rows, sep)` the text (quotes, a separator and a new line inside a field are kept); `xml_read(text)` an element - `{tag, attrs, children, text}` - with comments, `<?...?>`, CDATA and `&lt;`-names understood, `xml_write(element, indent)`, and `xml_element`, `xml_find`, `xml_all` to make and to look. What is wrong in a text is refused with its place (`ValueError: ... at letter N`). A program says `from formats import json_read, ...` and py2asm puts in only the functions that are called (a program that reads JSON and XML: 46 KB; one that asks for nothing gets nothing). For it py2asm learned two things: **`from NAME import ...`** for a library of PyTon (`LIBRARIES`; any other import is refused as before) and **`isinstance(x, int / float / str / bool / list / tuple / dict / set)`**, one kind or several. *Tried*: `pyton/examples/json_csv_xml.py` gives the same 79 lines compiled by PyTon as run by Python (pyton/test.py: 4 of 4 the same); under Python the library was held against Python's own: 3000 random values through `json` both ways, 20000 random tables through `csv` both ways, an element through ElementTree - none different. It compiles for NinuxOS too; **no program of the system uses it yet** - that is the next step of these tasks: an interface described in such a text and drawn from it (Interfacer, T45), which is what the owner wants the formats for. The order between letters and children inside one XML element is not kept. Not in the low PyTon of the other processors yet.
- [x] **v3.1.02** **(Seen by the owner on v3.1.03: "1 to 5 tested, everything works".) From window to window (T07), windows that stick (T06), windows pulled by a corner (T05), the icon that goes with the mouse (T04).** *Written without QEMU; none of it seen.* In the kernel (kernel/New.kasm, 976 bytes; three places of the old code changed, each as long as it was - the plain kernel is still the 220000 bytes of v2.9.59; pyton/asm.py and NASM give the same 242280 bytes). **Alt + Tab**: the window that lies lowest comes to the top and gets the keys - pressed again and again it goes round all of them; one that was put away comes back. **Sticking**: a window that is moved and comes within 12 dots of an edge of the screen, of the taskbar or of another window's side (if the two stand beside or over one another) goes right up to it. **A new size**: a program that asks how big its window is - `window_w()`, `window_h()` in PyTon, the programs function 0x15 and 0x16 - says by asking that it draws itself by the answer; such a window can be taken by its lower right corner (16 dots), and when the button is let go it has the size the mouse showed (not under 320 x 240, not past the screen); the program gets `poll() == 3` and draws itself anew. Nothing is shown while the corner is held - the new size appears when it is let go (an outline that follows the mouse: not made). **Files** is the first program that can: its list has as many rows as fit, a small square marks the corner. The other programs keep the size they asked for until each is taught (their layout is written in numbers). **The icon** (Desk2): an icon held and moved more than 8 dots is drawn under the mouse and goes with it (what was under it is kept and put back), and stands where it is let go; before, it only jumped there at the end. The kernel has 3480 bytes of room left on the disk: what comes next in it needs room first.
- [x] **v3.1.01** **(Seen by the owner on v3.1.03.) The system's own programs out of the desk, into the menu (T23); the conversations with DeepSeek catalogued.** *T23, written without QEMU; not seen*: copycat, calc, chronos, notepad and paint no longer stand at the top of the cabinet - apps/places.txt sends them into the drawer `system` (the top holds 52 of 63 now) - and the menu of the taskbar in Desk2 has a first line **System programs**, which opens that drawer on the desk as any drawer opens (its programs and pages are seen; `back` leads out). They are still found by their names everywhere (the shell, `spawn`). Zipper is no object of the cabinet yet, so it is not there (T47). **The owner has seen working**: the desk first at the start (T15), the Windows key twice from the shell (T16), Alt + E. **The conversations with DeepSeek** (the owner's export, 124 MB, 1127 conversations from 2025-01-26 to 2026-10-09) are laid out in `Ninux/deepseek/` - beside the project, not in it: `talks/` every conversation whole as a text; `code/` every piece of code of each as a file of its own (25647 pieces, 1.63 million lines); `INDEX.md` and `index.csv` all of them with date, length, code and themes; `THEMES.md` by theme; **`OVERVIEW.md` the lines of work in the order they happened**, each conversation with the way to its largest pieces of code: the operating system from "Python OS" (31 July 2026) on, 23 conversations; py2asm and PyTon, 18 (the old transpiler in its versions, up to files of 1670 lines); ASMO objects, 8; vDNA, 3; MORT / LEAP / PIM / TESS, 142; screen, GPU and shaders, 28; trading and crypto, 417. `python catalog.py --find word word` looks for words. Nothing of it is read into the project yet: it is there for the owner to make tasks from and to take his tried code back.
- [x] **v3.1.00** **Room in the cabinet; the list of protection.** *Why 63*: a table of the cabinet is four sectors - a head of 16 bytes and lines of 32 - so 63 places; that is the top of the cabinet. Every drawer is such a table again, 63 more, and an object is found by its name wherever it lies; the system itself puts a new object into the first drawer with room when the top is full. So the cabinet has no end but the top has: 63, of which 4 are the drawers themselves. The build knew only the top, and stopped when Dock made it full (v3.0.99). **Now**: `apps/places.txt` says which objects need not stand at the top and into which drawer they go, and the build moves their lines (only the line moves; nothing else changes): the demos and tests of v2.9.59 - hello, greet, probe, tasktest, coretest - are in the drawer `archive`. The top holds 57 of 63; the image is the same otherwise and its tables count right. (The drawer `samples` must stay empty: new drawers are made after it.) To take the ceiling of the top itself away - a table of more sectors - the core of the kernel would have to change (it has the 63 written in it in several places): not now; the drawers are the system's own answer, and T23 (system programs into a drawer and the menu) frees the rest. **The list of protection**: 22 tasks, T69 - T90, under "I. Protection" - each a fence and what it stops: code smuggled in as data, the kernel's switches of the processor, addresses handed to the system, overruns, a program reading others' objects, the start proved, the kernel looking at itself, signed updates, the network, a man in the middle, keys and the screen, the stick that types, ports that reach memory, the processor's leaks, hammered memory, what is left behind, one that takes everything, ransom, the log, the lock, the firmware, chance. None begun. The Dock waits to be tried until two machines are joined (the owner).
- [ ] **v3.0.99** **NET begun: the Dock, the link-icon, and the way a program reaches the network (T63, T64, T61; T55 - T60 written).** *Written without QEMU; not seen* - for the owner to try, with two machines. **The way in**: NET is made of what the shell already does between two machines (`share`, `unshare`, `look`, `get`, `send`, `serve`), and a program of the desk could ask for none of it. Now: `shell_ask(line)` hands the system a line of the shell; the system carries it out in its own round between the programs' turns; what the shell says is kept (every letter on its way to the console is taken aside while it runs) and given back by `shell_answer()`; `shell_state()` says when. The programs function, numbers 0x12 - 0x14; only a program the Sentinel knows may ask. While the line is carried out the desk stands still. **Dock** (apps/Dock.asmo, a program of the build): four lists - *Here* (what this machine gives out), *Machines* (those it knows: a name and an address, kept in the object `pins`), *There* (the Dock of the chosen machine), *Links*. S puts an object into the Dock, U takes it out, A adds a machine, Enter looks into a machine's Dock or fetches a thing, L keeps a link-icon to it, N turns the network on, V begins to give out. **The link-icon** (T61): an object of `type:link` that knows what its thing is called and where it is; Desk2 shows it as an icon and, opened, hands its name to the Dock, which fetches the thing. **The protocols** (T55 - T60): docs/PROTOCOLS.md, part 8 - rows for comments, short video, advertisement (marked as such, never hidden), sound and voice, links, and the kinds the new programs will speak: offers (`nx.offer/1`: Nizon and Nether), packages (`nx.pack/1`: the Asmodian Codex), updates (`nx.update/1`), things kept for their owner (`nx.keep/1`: the cloud). **Not done, said plainly**: (1) **Nizon, Nether, the Asmodian Codex, the cloud program** (T28, T29, T37, T39) and **updating by itself** (T62) are not written. Nizon and Nether are views over the same engine as the Dock and come next, once the Dock is seen to work - four programs on a way in that has not run once would be four times the same fault. The Codex, the cloud and updates are stopped by Meta Net itself: it carries only pages, styles, images and texts, 60 KB at most - no programs, nothing large; that is work in the suit k_net. (2) A machine is still found by its address; the pin waits for the chain of machines. (3) NET has no pages of its own making yet beyond what Interfacer makes. The kernel is 241304 bytes of 245760: 4.4 KB of room. Ninazon is renamed **Nizon** (the owner). **The cabinet is full**: it has 63 places and with Dock the build found none for the drawer of the project; the objects of the languages now go into that drawer (the kernel finds an object in a drawer as it finds one of the cabinet - `language es` is to be tried again). The next program added wants a place made: system programs moved into a drawer of their own (T23 asks for that anyway).
- [x] **v3.0.98** **(Seen by the owner: "Alt + E works too".) The way back to English, and the letters for Mandarin and Hindi fetched.** The owner: the languages work (Spanish and Russian of v3.0.97, seen); and "if somebody plays with the languages and puts Chinese in by mistake and cannot find his way - it has happened to me, everything in Arabic and you do not know what is what - something must bring the original back easily, a button and that is all". **Three ways back, none of which asks one to read anything, and none of which is ever translated** (*written without QEMU; not seen*): (1) **Alt + E** on any keyboard, anywhere - the shell, the desk, inside a program (it is taken where every key of every keyboard passes, beside Alt + *); (2) the word **`english`** in the shell (beside `language en`); (3) **"English"** in both menus of Desk2 - the one of the taskbar and the one of the right button - which a program asks through the programs function, number 0x11 (`language(0)` in PyTon). And when the system starts in another language, the first thing it says is, in English, `Alt + E: English.` The three texts stand in lang/not.tsv, so no file of a language can carry them. **The letters**: the owner allowed GNU Unifont to be fetched - assets/fonts/unifont/unifont-16.0.02.hex.gz (936544 bytes, from unifoundry.com; free to carry: SIL OFL 1.1 and GPL 2+ with the font exception): 57086 letters of 8 x 16 and 16 x 16 dots, the 20992 of Chinese and the 128 of Devanagari among them. **Not done**: the system cannot draw them yet - a letter is one byte in the kernel's drawing; that is the next piece, and it wants more than the 4.9 KB the kernel has left.
- [x] **v3.0.97** **The system speaks other languages: Spanish and Russian, the first 125 texts (T24, T25).** *Written without QEMU; not seen* - for the owner to try. **How**: no text is changed where it lies (the core cannot grow). Every text on its way to the screen passes one of three doors - `api_print` (the shell and the kernel's own lines), `api_text` and `api_text_big` (what programs and the desk draw) - and there it is looked up in the table of the chosen language (`lang_find` in kernel/New.kasm: the FNV-1a number of its bytes, searched by halving); found, the translation is shown, else the text as it is. The table is the DATA of an object `lang_XX`, made by **tools/lang.py** from lang/XX.tsv (the build runs it). In the shell: **`language es`**, **`language ru`**, `language en` (English again), `language` (which is on). At the start the object `lang` is the language if the cabinet has one: `python tools/build_disk.py --language es` puts it there. **Letters**: still one byte a letter, 256 of them. Russian and Bulgarian are in the font. The sixteen letters Spanish wants (a e i o u with the acute, n with the tilde, u with the two dots, small and large, and the turned question and exclamation marks) are put in the places of the Serbian and Macedonian letters and two empty places; they are not drawn anew - an accent is laid over the letter the font has, so they match whatever font is in use (`python tools/lang.py --show` draws them as dots). **Written so far**: 125 texts in each of the two - the lines of the start, the menus of Desk2, the buttons and names of the programs, days and months, the commonest messages. 2304 are still to be written. **What it does not do, said plainly**: (1) *Mandarin and Hindi* - not begun: they do not fit 256 letters; they want letters of more than one byte in the kernel's drawing and a font of thousands of letters (GNU Unifont has them, a file to be fetched - the owner's leave is wanted), and Hindi its letters joined as they are written; (2) a text put together from pieces (`3 objects in `) is translated piece by piece, and where a program glues a number between words the order of the words stays English; (3) a translation longer than the English may run out of its button or over its neighbour - programs measure nothing anew; (4) the long `help` of the shell is printed letter by letter past the door and stays English; (5) the language is not kept when the machine is switched off unless the build put it; (6) Serbian and Macedonian letters are gone from the font until letters of more than one byte come; (7) a text a person typed that happens to be one of the system's is translated too. The kernel is 240680 bytes of 245760: 5 KB of room.
- [x] **v3.0.96** **Languages, the first step: everything the system writes, in one file (T26).** `python tools/texts.py` takes every text the system can show out of the sources - what stands in `db` between quotes in the kernel, the suits and the compiled objects; the texts between quotes of the programs and scripts; what stands between the tags of the pages - into **lang/texts.tsv**: 2427 different texts, some 94000 letters of what is shown (786 first met in the kernel, 306 in the suits, 632 in compiled objects, 372 in programs, 15 in scripts, 316 in pages; 157 are lines of the log, 43 are single words with a capital to be looked at - they may be names of objects, which are not translated). A text is marked by the first eight letters of its SHA-1, so the same text is translated once wherever it stands, and the system can find a translation by the text itself. Beside the list a file for each of the four languages the owner named - **lang/es.tsv, ru.tsv, zh.tsv, hi.tsv** (mark, English, translation) - empty still; what is written in them is kept when the list is made anew, and a text that left the system goes to the end. lang/not.tsv lists marks never to be translated. **Not done, and to be decided with the owner before it is**: (1) *the letters* - the font object is 256 letters of 8 x 16 dots in the order of Windows-1251: Russian is there already, Spanish wants 14 letters it has not, Mandarin wants thousands (16 x 16), Hindi wants Devanagari *and* its letters joined and reordered as they are written, which a font alone does not do; (2) *where the letters come from* - GNU Unifont has every one of them as 8 x 16 and 16 x 16 dots and may be carried freely, but it is a file to be fetched, which the owner must allow; (3) *how texts are kept* - UTF-8 in the place of one byte a letter, in the kernel's two functions that put a letter on the screen and in PyTon's texts; (4) *how the system translates* - one place every text passes on its way to the screen looks the text up in the object of the chosen language, so no text is changed where it lies (the core of the kernel cannot grow); (5) *room* - the kernel has 5.7 KB left of what the boot sector reads; the letters and the languages are objects of the cabinet, but the code that reads them is not small. Then the translating itself: 2427 texts, four languages.
- [x] **v3.0.95** **(Seen by the owner.) The desk first (T15) and the Windows key from the shell (T16).** *Written without QEMU; not seen* - for the owner to try. **T15**: the system no longer stops at the shell. After its start it says `Starting the desk (ESC: the shell) ...`, waits one second, and starts the desk: **Desk2 if the cabinet has it, else the usual one** (`desktop`); with neither, the shell says there is no such object and one is in the shell, as before. ESC in that second stays in the shell. Leaving the desk leads to the shell, so who wants the shell goes there from the desk's menu. Kept from v2.9.59: if the desk did not get through its first 10 seconds the last time, the system says so and stays in the shell; and in maintenance mode it stays in the shell. (v2.9.59 started the desk only if one had been on it the last time, and waited three seconds; `desk_first` in kernel/New.kasm stands for that call.) **T16**: in the shell the Windows key pressed twice within half a second goes to the desk; what was typed on the line so far is dropped, and after the desk is left the shell asks for a line again. Pressed once it is nothing - before, it put a strange letter into the line. Only the shell's own line listens for it, not a line a program asks for. The keyboard's table gives the same number (0x9D) for the left and the right Windows key. Three places of the core changed, each for a call of the same length; nothing moved, the plain kernel is still the 220000 bytes of v2.9.59; pyton/asm.py and NASM give the same bytes. **The second fault of the desk (v3.0.94) the owner has seen mended**: windows no longer tear while moved. **To decide with the owner**: Desk2 before the old desk - is that the order wanted, or a setting; and the second should be shorter or gone. **Noted**: the kernel is 240056 bytes of the 245760 the boot sector reads - 5.7 KB of room are left; new kernel code will soon want the boot sector to read more sectors (KERNEL_SECTORS, and the place of the table of the cabinet after it) or parts moved out into suits.
- [x] **v3.0.94** **The second fault of the desk: large windows losing bands while they are moved.** *Written without QEMU, as the owner asked; not seen* - for him to try (move Studio and Interfacer about). The owner's answer settled which cause it was: horizontal bands of the window missing, only while moving, back when it is let go. `mux_paint` drew straight onto the screen from the bottom up - the desk, then each window over it - and a repainting of more than 131072 dots is cut into bands of 32 lines done by several cores at once; while a large window was dragged the screen was shown again and again with some bands still holding only the desk. Now the windows are put together in memory as large as the screen (`paint_back`, taken once when the desk starts) and each band, when it is done, goes to the screen in one copy (`paint_done`): the screen never holds a half-made band. Four places of the recovered code changed, each for a piece of the same length (three that said "the screen" say `paint_to`; the end of `mux_paint` calls `paint_done`), so nothing moved - every name of the extension lies where it lay, and the plain kernel is still the 220000 bytes of v2.9.59. The new code is at the end, in kernel/New.kasm (288 bytes). With no memory for it everything draws as before. It assembles to the same bytes with pyton/asm.py and NASM. **The first fault (v3.0.93) the owner has seen mended**: the screen split in 4 and 9 has no stripes. **New from him**: split, he sees one desk only - wanted is a function that starts a multibox of several desks (T03 in his list). **And the list itself is written anew**: one task for each thing he named, numbered T01 to T65, since he will say for each what is to be done.
- [x] **v3.0.93** **The first of the two faults of the desk: the stripes when the screen is split in 4 or 9.** *Written, not seen* - for the owner to try on the stick ("All at once: 4 / 9" in the menus of Desk2). The cause, read in kernel/New.kasm: 25 times a second `split_show` painted every part dark **on the screen itself** and then drew the program's picture over the dark; whenever the screen was shown between the two, the dark was seen - stripes and tears. Now the parts are put together in memory (`split_back`, as large as the screen, taken when the screen is split and given back when it is whole again) and the finished picture goes to the screen in one copy; with no memory for it, it draws as before. The kernel grew by 160 bytes, all in the code written after the recovery; it assembles to the same bytes with pyton/asm.py and with NASM. **The second fault - Studio and Interfacer losing parts of their window while they are moved - is read, not mended.** What was found: (1) the windows are painted straight onto the screen from the bottom up (the desk first, then every window over it: `mux_paint`), so while a large window is moved the desk shows through for a moment where the window is about to be drawn - the same kind of fault as the stripes, in the heart of the drawing of windows; (2) a repainting of more than 131072 dots is cut into bands of 32 lines handed to the other cores (`mux_repaint`, `cores_do`), and only large windows take that road - Studio and Interfacer are the large ones; (3) in the top and bottom 12 lines of a window a dot of the colour 0x010102 is not drawn (that is how the corners are rounded), so a program that paints that very colour there loses those dots. Which of the three the owner sees cannot be told by reading. **Asked of the owner**: do the lost parts come back when the window is let go, or stay lost until the program draws again? is it bands across the window, or its edges? and may Claude start the system in QEMU to see it (the mending of (1) puts a memory between the windows and the screen - in the middle of what draws everything, not to be done blind).
- **The order the owner gave for his list of 11 October 2026** (the evening): the two faults of the desk; then the desk first at the start; then languages - beginning with those most people speak: Spanish, Russian, Mandarin, Hindi (beside English and Bulgarian); then NET; then Blender.
- [x] **v3.0.92** **Trainman, begun** (the owner: "as you wrote it and as we spoke of it - we begin to write it"). **kernel/seed/Trainman.asmo** - the conductor of memory, in low PyTon, compiled with the seed (a source may now name others compiled with it: a line `# with: FILE`), so the same on every machine. At the start it takes all the memory the seed has for what comes later and fills it with one letter; from then on memory is a row of banks end to end - `[mark][length][owner][kind][ticket][seal]` ... `[length][end mark]` - and nothing gets a byte any other way. Its five words: `tm_give` (a bank: owner, bytes, kind, ticket, and the very place if one is wanted), `tm_take`, `tm_hand` (handed over, never shared), `tm_lock` (a bank of code closed), `tm_whose`; and `tm_leave` / `tm_end_call` - every bank of an owner, or those with a ticket to the end of the call, come back. What is decided stands in three numbers beside it (a reserve never given: 4096 bytes; a passenger's share: 3/4 of what is left). A bank given is cleared, a bank that comes back is filled with the letter again and joined to free neighbours. **What it finds out**: a head written over (the seal does not match), an end written over (the owner ran past his bank - it says which owner), and writing into memory nobody has (the letter is gone) - when the row is walked (`check`) and, for the last, before a bank is given. **The seed (0.3) stands on it**: `load` asks Trainman for the bank the object was made for and locks it as code; `room` says the largest bank and what the next passenger may take; new words `banks` (the whole memory, bank by bank: whose, what, until when), `check`, `drop NAME` (an object that came later leaves, its bank is nobody's again) and `trainman` - the conductor tried: three banks given, one handed over, a passenger asking for everything refused, a call ended, then two faults made on purpose (a write past the end of a bank, a write into memory nobody has) and both found and named. **Proved**: that trial and `banks` / `check` are part of what every machine must say byte for byte like the walk here - **all 27 targets** (`python test/seed/run_seed.py`; the two AVRs say Trainman has no memory to give there); and with real passengers (`python test/objects/run_objects.py`): on 25 targets the objects sent lie each in a locked bank of code with its own owner, `check` finds no fault, `drop` gives the bank back. The full PyTon still passes on all 27. **What it is not yet, said plainly**: it finds out, it does not prevent - on these machines nothing stops code from writing outside its bank, or over a head and its seal together if it knows how; preventing is the page tables of the processor (the next step, where there are any) or a language that cannot make an address. It holds the memory given for objects (256 KB; 32 KB on the Cortex-M3), not yet every byte of the machine - the seed's own memory and stack are outside it. The filling is done at the start, not in the background. A program cannot yet ask the conductor for a bank itself (objects carry their memory inside their one bank; a way from an object to the conductor is the relay, still to be thought out), so the tickets `to the end of the call` and `of the program` are tried by the trial only. The x86 kernel does not know Trainman.
- [x] **v3.0.91** **Objects that come later** (the owner's order, point 3, its second half - with it point 3 is done). An object need no longer be a function inside the seed's source: a program is compiled **by itself** into an object, **sent to a running machine through its serial line**, joins the cabinet and is called like the others. `python pyton/py2many.py prog.py --target NAME --object NAME --at PLACE [--full]`. How: the seed (0.2) has two new words - **`room`** says where an object that comes now is to lie and how much is free, **`load`** takes it (two hex letters a byte, a full stop after the last), checks its head (made for this word, this place, fits), clears the memory it asks for and puts it into the cabinet. The object (pyton/many/base.py, `pack_object`): 8 bytes `OMSA`, the word, the order of bytes, the version; 8 words - where it lies, its bytes, its bytes with its memory, its socket, its name, type, META, DATA; then code and texts. **It carries all it needs** (the owner's rule: sent, it runs): the machine's console, the whole of full_rt.py if it is full PyTon, its own heap; it uses nothing of the seed but the stack it is called on. Its DATA is its own source - `show NAME` on the machine shows what it is made of (open by presumption). It has `socket(text)` where a program has `main()`; a program of the full PyTon made an object runs anew at every call, all its memory given back, and `arg` is the text typed after its name. **Proved** (`python test/objects/run_objects.py`, test/objects/RESULTS.md): on each machine the seed is asked `room`, three objects are compiled for the places it names - hi (low PyTon), greet (full PyTon, with `arg`) and first (one of everything, up to 73 KB) - sent, listed, called twice and shown; what each says is byte for byte what its steps say walked here. **25 of the 27 targets take all three**; the Cortex-M3 takes hi only (its board has 64 KB of memory, the seed keeps 32 KB for objects and a full-PyTon object wants 60); the two AVRs take none and say so - an AVR runs code from its flash only. The seed and the full PyTon still pass on all 27. **What it is not, said plainly**: an object is made for one place - it is not moved (so it is compiled after `room` is asked; a relay that asks and compiles is how a person would not notice); nothing checks who sent it (the Sentinel of the x86 kernel has no like here yet); an object that fails stops the machine instead of coming back to the shell; the cabinet holds 16; nothing is kept when the machine is switched off (no disk in the seed); a real processor wants its cache of instructions emptied after code is written (QEMU does not); two consoles of QEMU lose or stall on much sent at once (Xtensa's, m68k's Goldfish) and SuperH's keeps 16 letters, so the test sends to them a little at a time. And this object is not yet the ASMO v4 of the x86 system: the same idea and the same four letters, a smaller head.
- [x] **v3.0.90** **The full PyTon laid over low PyTon** (the owner's order, point 3, its first half). A program with texts, lists, tuples and dicts now runs on every machine there is a back for. Two files, neither of which knows a processor: **pyton/many/full_rt.py** - what values are and what is done with them, written in low PyTon itself (some 950 lines: a value is one word - an odd word a whole number, 0 / 2 / 4 None / False / True, another even word the place of a text, a list, a tuple or a dict; memory taken from a heap piece after piece; adding, comparing, cutting, showing, and what texts, lists and dicts do); and **pyton/many/full.py** - a program of PyTon turned into low PyTon over those functions (`a + b` becomes `rt_add(a, b)`, a text is made once when the program starts, a `for` over a list becomes a `while` over its places, what stands outside functions becomes `main`). `python pyton/py2many.py prog.py --full --target NAME` (the low text is left beside the image as prog.low.py, to be read). What is read: whole numbers, texts, True False None, lists, tuples, dicts; functions with values by place and by default, recursion, global; if while for break continue; all the signs of whole numbers, comparisons and their chains, in, is, and / or / not; x[i], x[a:b], a, b = b, a; f-texts; print len str repr int ord chr abs min max sum sorted list tuple dict bool range enumerate; nineteen methods (.append .pop .insert .sort .index .join .split .upper .lower .find .startswith .endswith .strip .replace .isdigit .get .keys .values .items). **Proved** (`python test/full/run_full.py`, test/full/RESULTS.md) with pyton/examples/full/first.py, one of everything: real Python prints 826 bytes; the low text walked here with a word of 64, 32 and 16 bits prints the same; and **all 27 targets, started in QEMU, print it byte for byte** - from s390x and Alpha down to the AVR with its 8 KB of memory and words of 16 bits (3500 bytes of heap there). **What it is not yet, said plainly**: no collector - memory is not given back, a program that makes more than its heap holds (24000 bytes; a number in the back) stops with a line that says so; a whole number is the machine's word less one bit and wraps there (Python's never ends); no fractions; not read and refused with a line: a list made by a `for` in brackets, a function inside a function, arguments by name, a step in a cut, try, lambda (classes never); the value of `and` / `or` only after a plain name; a text is bytes, so a letter outside ASCII counts as several; the whole of full_rt.py is carried by every program (the image is 27 to 67 KB) - what a program does not call could be left out; errors say what, not on which line. And there are now **two PyTons of ours**: this one, and py2asm proper for x86-64 with its runtime in assembly (which has fractions and a collector) - the programs of NinuxOS still go through that one. **Next on this road**: the second half of point 3 - objects as separate ASMO files the seed loads (a program compiled by `--full` given the form of an object, with its sockets, and put into the seed's cabinet); a collector; the rest of the language; then the programs of apps/ through it.
- [x] **v3.0.89** **Seven more processors** (the owner's order, point 2: the processors QEMU has and the seed did not). Each a back of pyton/many/ that packs its own bytes, each started in QEMU and compared byte for byte like the others - **27 targets pass** `python test/seed/run_seed.py` (test/seed/RESULTS.md). **ARM's older A32 instructions** (arm.py: an ARM926 on QEMU's versatilepb - ARM9, the processor of the phones, players and cameras of the 2000s; a number that does not fit an instruction lies in the code after it); **MicroBlaze** (microblaze.py: petalogix-s3adsp1800, big-endian; every far place by a pair `imm` + instruction); **Motorola 68040** (m68k.py: QEMU's virt, its Goldfish console; instructions of one to five words of 16 bits; the way back kept in a5 so that the frame is the one of the other machines); **SuperH SH-4** (sh.py: r2d, a plain image entered at 0xAC800000, the second serial port; instructions of 16 bits, so a number of 32 bits is put together in r0 eight bits at a time); **SPARC V9** (sparc64.py over sparc.py: sun4u, the image in the place of the firmware, places of 41 bits made of two halves); **DEC Alpha** (alpha.py: clipper, the image in the place of the PALcode; no flags, a number of 64 bits from four pieces of 16); **PA-RISC** (hppa.py: an HP B160L, the image in the place of the firmware; a comparison there skips the next instruction, and the numbers inside instructions lie scattered). New in what the backs share: **division in low PyTon** (base.SOFT_DIV, by shifting and taking away) for the processors that have no instruction for it - ARM9, SuperH, Alpha, PA-RISC; PA-RISC, which has none for multiplying or for a shift by a count either, has those as routines of low PyTon too, over adding and one word the machine gives the language, `half(x)`. The test types letter by letter to a port that keeps few letters (SuperH's keeps 16 and QEMU drops the rest). **Not made, said plainly**: **TriCore** - neither of QEMU's two boards has a serial port (the test board has one register that ends the run), so the seed's shell could not be spoken to and nothing would be proved; **RX** and **Hexagon** - their instructions are of many lengths (RX) or carry their numbers in pieces with marks (Hexagon), and I do not know their encodings surely enough to write them without the makers' manuals; with those at hand each is a back like the others (RX: QEMU's gdbsim-r5f562n8 with its SCI port; Hexagon: QEMU's virt). And what no work here does: a run on real hardware.
- [ ] **Known before it runs** (the owner asked, 11 October 2026: instructions whose answer is known need not be carried out - a preprocessor?). Three places where that is done: (1) *when compiling* - what is made only of known numbers is worked out then and the program carries the answer (front.py does it for low PyTon: FOLD; py2asm proper only for a sign before a number) - to add to py2asm: whole expressions of constants, a function called with known numbers and no effects worked out at the build, tables made at the build; (2) *in the processor* - it already keeps instructions decoded, guesses jumps and runs ahead: not ours to change, but code can be written so that it guesses well; (3) *when running* - an answer once found is kept and looked up (a table by the arguments) - fits pure functions of the system and, across machines, the blocks of NET (what one machine worked out, another need not).
- [x] **v3.0.88** **An assembler of our own** (the second step of standing on its own; the owner: no dependence on tools fetched from the internet). `pyton/asm.py` reads what NASM reads and makes the bytes NASM makes - a flat image, as `nasm -f bin`. Three parts: a preprocessor (%include, %define with and without arguments, %macro with %1 and %%names, %ifdef / %ifndef / %else / %endif, names given from outside); a reader of lines (names of places with their dotted ones, equ, db dw dd dq with texts and `__utf16__`, times, align, resb, incbin, bits 16 / 32 / 64, org, default rel, sections with start, vstart, follows and align); and a table of the forms of some 480 instructions (the whole of what the kernel and py2asm use and around it: the general ones in 16, 32 and 64 bits with every way of addressing, the system ones, SSE and SSE2, the x87), tried in NASM's order over as many passes as it takes for the places to come to rest - so a jump is two bytes where NASM makes it two, a number is one byte where it fits, `mov rax, 5` is `mov eax, 5`. Three habits of NASM had to be kept to the letter, since the bytes depend on them: which of two registers in an address is the base (the first written; but by the order of their names once two numbers were added in the address), `[reg*2]` written as `[reg + reg]`, and a number taken as fitting a byte by its low 32 bits. **Proved** (`python test/asm/run_asm.py`, test/asm/RESULTS.md): **54 sources, every one the same bytes as NASM 3.02 makes** - the boot sector, the kernel both as it is built and plain (239144 and 220000 bytes), the six suits, the UEFI start, 33 objects written as source (up to 1.3 MB), three programs for Windows and the eight of apps/py2asm.txt. **The build no longer calls NASM**: tools/build_disk.py assembles everything with pyton/asm.py and takes the kernel's names from it for kernel/Kernel.sym.inc; `--nasm` is the old way. The image built both ways is the same file, byte for byte (23621632 bytes). pyton/test.py and test_dialects.py assemble with it too (`--nasm` there as well). It takes about as long as NASM (the whole proof: 12 s and 11 s). **Not run by me**: the system itself in QEMU (the image is the same bytes as NASM's, so nothing new is there to see), pyton/test.py. **What still leans on others**: (1) pyton/asm2many.py asks NASM's preprocessor to open the macros (`nasm -E`) - `asm.opened` does the same and can take its place; (2) tools/kdis (the tools that read the old kernel back) call NASM and ndisasm - they are tools of the recovery, not of the build; (3) the assembler is Python on a PC: inside NinuxOS it must be a program of NinuxOS, which waits for the full PyTon (it is written without classes of its own but one, with plain lists and tuples, so that it can be carried over); (4) QEMU stays a tool of the PC. Not read by it, because nothing of ours uses them: %if with an expression, %rep, %assign, struc, AVX and later instructions, the object formats (ELF, COFF) - each is refused with a line that says so.
- [x] **v3.0.87** **Standing on its own** (the owner, 11 October 2026: no dependence on MSYS2 and assemblers fetched from the internet; what is needed is made here and put into the system, so that the work can go on from inside it). First step: the x86 back (pyton/many/x86.py) packs the bytes of its instructions itself (`encode`, `own_bytes`), as the other backs always did; the 176 bytes that switch to long mode are kept as bytes with their source beside them. So **the seed for every one of the twenty targets is built by Python alone** - no NASM, no GNU as. The texts for NASM, YASM, FASM and GNU as are still written and each is still tried with its own assembler where that one is found (`python test/seed/run_seed.py x86`: the packed image and all five texts start and say the same, for 64 and 32 bits). **What still leans on others, to be taken one by one**: (1) the kernel proper (kernel/*.kasm, 240 KB) and py2asm proper with its runtime are assembled by NASM - an assembler of our own for the whole of what they use (61 kinds of instruction, macros, sections) is the next and the larger step; (2) the build itself is Python on a PC - to build from inside NinuxOS the compiler must be a program of NinuxOS, which is the road of the full PyTon; (3) QEMU is how everything is tried, and stays a tool of the PC.
- [x] **v3.0.86** **Three more processors** (the owner: "what is not made you will make; add every architecture; a full kernel everywhere"). **PowerPC of 32 bits** (QEMU's 40p, an IBM PReP board with a 604: the image in the place of the firmware at 0xFFF00000, code and texts in the ROM, what is written to in memory; the 16550 port at 0x800003F8) - the one left undone in v3.0.85; **SPARC V8** (LEON3: no sliding windows of registers used, the serial port APBUART of whole words); **OpenRISC 1000** (or1k-sim). Twenty targets pass `python test/seed/run_seed.py`. **Still to make, in this order**: (1) the processors QEMU has and the seed does not: m68k, Alpha, PA-RISC, MicroBlaze, SPARC64, SuperH, RX, TriCore, Hexagon; and the older A32 instructions of ARM (what ARM7 and ARM9 run - old phones - since Thumb-2 came only with ARMv7); (2) **the full kernel everywhere**, which is a road of many versions and begins with the full PyTon (strings, lists, dicts - pyton/prelude.ptn is PyTon already) laid over low PyTon, then objects as separate ASMO files the seed loads, then for each machine its screen and its drivers. **The owner's idea, 11 October 2026: old devices woken** - old phones (a Sony Ericsson Walkman W610i), a PSP, a Canon EOS 550D, the ports of their time; flash NinuxOS on them, a battery and a charger are all they need. What it takes, said plainly: the processor is not the wall (ARM9, MIPS, ARM: backs are there, ARM9 wants A32); the wall is the way in - such devices start signed firmware only, and one gets in through what somebody found for that very model (it exists for the PSP, for Canon cameras as Magic Lantern, for Sony Ericsson's A2 phones); then every device is a world of its own - screen, keys, flash and battery are chips without papers - so the seed on two or three well-studied models is real, "any device" is not; the radio (GSM) is a processor of its own with closed firmware and stays untouched. Old ports: serial is there (the seed speaks through it), USB 1.1/2.0 is in the x86 kernel; parallel, PS/2 beyond the keyboard, IrDA are not. The first to try would be the PSP: MIPS, fully opened long ago, well described, with a screen, keys and a card.
- [x] **v3.0.85** **More kinds of the processors of the list** (the owner: "fix these if you can"). Five targets more, each started in QEMU and compared byte for byte like the others: **MIPS little-endian** (mipsel), **MIPS64** big- and little-endian (a word of 64 bits: daddu, ld, sd, dmult, ddiv; the image lies where a 32-bit address reaches, as kernels of MIPS64 do, and a number given to it must fit 32 bits), **ARM of 32 bits** (ARMv7-A, a Cortex-A15 on QEMU's virt: the Thumb-2 back on another machine - the older A32 instructions are not written), and **AVR ATmega1280** (a call leaves two bytes of the way back there, three on the 2560). Seventeen targets in all pass `python test/seed/run_seed.py`. Not made: PowerPC of 32 bits (the boards QEMU has for it want their memory mapped before the serial port can be touched - a piece of work of its own); a real ESP32 (this QEMU has no such machine; Xtensa runs on Tensilica's simulated board); processors outside the list (SPARC, m68k, Alpha ... - a back each, when asked for). And what no work here can do: a run on real hardware.
- [x] **v3.0.84** **The text for FASM tried** (the owner put flat assembler 1.73.35 beside the project; only its console program FASM.EXE is unpacked, to ../FASM/win/, where the tests find it - or FASM_DIR). The seed for x86-64 and x86-32 assembled by FASM starts in QEMU and says the same as expected; `basics` and `more` made by FASM run and print what NASM's print; layers, lolz, desk2 and acpi assemble. One fault found and mended: FASM, like MASM and GNU as Intel, wants the size said on a call or jump through memory (`call qword [ExitProcess]`). So four of the five texts are proved by their own assemblers: YASM, FASM, GNU as Intel, GNU as AT&T. **MASM is the one left**: ml64.exe is not on the machine (Visual Studio Build Tools without the C++ tools).
- [x] **v3.0.83** **The x86 texts tried with their own assemblers** (the owner installed MSYS2: GNU as 2.46, ld, objcopy, YASM 1.3.0). `python test/seed/run_seed.py` now also assembles the seed's texts for YASM, GNU as Intel and GNU as AT&T with those assemblers, for x86-64 and x86-32, starts each image in QEMU and compares all it says: **all six the same as expected**. `python test/syntax/run_syntax.py` assembles what asm2many.py wrote from py2asm: the two programs for Windows (basics, more), made by YASM, by GNU as from the Intel text and by GNU as from the AT&T text, **run and print byte for byte what NASM's print**; the four objects of NinuxOS (layers, lolz, desk2, acpi) **assemble** with all three (they are not run here - that wants the object put into the cabinet, a step not made). One fault was found and mended: GNU as wants `.fill` given a number known at once, so data repeated from a place not yet seen is written with `.rept`. The bytes are not compared between assemblers: each chooses its own encoding of the same instruction (NASM shortens `mov rax, 5`, GNU as does not), so the proof is what the program does. **Still unproved**: the text for FASM (fasm.exe was not found on the disk) and for MASM (Visual Studio Build Tools are there without the C++ tools, so no ml64.exe).
- [x] **v3.0.82** **py2asm for the other assemblers of x86** (the first of the "one by one" after the bulk; the owner: both syntaxes, and MASM, GAS, FASM, YASM). `pyton/asm2many.py` takes what py2asm wrote for NASM, asks NASM's own preprocessor to open the runtime, the platform file and their macros into plain lines (`nasm -E`), reads every line into what it is - a name of a place, a number with a name, data, an instruction with its operands (61 kinds of instruction, addresses with a base, a scaled register, places and `rel`) - and writes it out for **YASM, FASM, MASM, GNU as with Intel syntax and GNU as with AT&T syntax**. `python pyton/py2asm.py prog.py --syntax all` (or one name) does it in one go; `python pyton/asm2many.py prog.asm` alone too. What each syntax wants is written as it wants it: `QWORD PTR`, `OFFSET`, `DUP`, `0FFh` for MASM; `[rip + place]`, `movabs`, `.fill` for GNU as; source first, `%rax`, `$5`, `place(%rip)`, `40(%r10,%rcx,8)` and the letter of the size (`movq`, `cmpb`, `movzbl`, `cvtsi2sdq`) for AT&T; `=`, `shl`, `mod` for FASM. NASM's sections that follow one another become one flat run in the same order; names that begin with a dot are written whole. **Proved here** (`python test/syntax/run_syntax.py`, test/syntax/RESULTS.md): for six programs - two for Windows, four objects of NinuxOS (layers, lolz, desk2, acpi; up to 117 KB) - the lines read are written back for NASM and assemble to the very bytes of the original; so nothing is lost or misread on the way in. **Not proved**: what YASM, FASM, MASM and GNU as make of their texts - none of them is on this machine. YASM's text is NASM's and should assemble as it is; the others are written by their rules as known, and in each object four operands made of several places (a difference of two places as a number) are counted as worth a look for MASM and GNU as Intel. The texts go to build/syntax/ (not kept in git: 20 MB).
- [x] **v3.0.81** **Other processors: the whole list starts.** Three more backs of py2asm for many machines: **ARM Cortex-M3** (Thumb-2; the image is the flash of an lm3s6965evb with its table of vectors), **Xtensa** (core dc232b on QEMU's sim board; numbers that do not fit an instruction lie in a pool before the code; the console through SIMCALL; a jump at the processor's reset address, since that board starts there whatever the ELF says) and **AVR** (ATmega2560: a processor of 8 bits, so a word is two registers and 16 bits, the texts are copied from the flash into memory at the start, and multiplying, dividing and shifting are small routines of its own). With them every processor the owner named is there: x86-64, x86-32, RISC-V (64 and 32), ARM64, ARM Cortex-M, MIPS, PowerPC64, AVR, Xtensa, LoongArch, s390x - **twelve targets, all pass** `python test/seed/run_seed.py` (test/seed/RESULTS.md). docs/OPISANIE.md and a new section of the LaTeX document describe the road. What this is not, said again: the seed is some 300 lines of low PyTon; the kernel proper stays x86-64. **Next, one by one** (the owner: "after the bulk, attention to each"): (1) the five x86 texts tried with their own assemblers (MASM, FASM, YASM, GNU as - none is on this machine); (2) py2asm proper writing those syntaxes too (a converter of its NASM text); (3) objects as separate ASMO files loaded by the seed, not functions linked into it; (4) the full PyTon (strings, lists, objects - pyton/prelude.ptn is PyTon already) laid over low PyTon, so that programs of NinuxOS compile for every machine; (5) a real board for each family (a Raspberry Pi, an ESP32, an Arduino Mega are the cheap ones); (6) big-endian and 16-bit care in programs that look at the bytes of a word; (7) division and shifts of negative numbers the same on every machine.
- [x] **v3.0.80** **Other processors, begun** (the owner's list: x86 32-bit, ARM64, ARM Cortex-M, RISC-V, MIPS, PowerPC/POWER, AVR, Xtensa, LoongArch, s390x; x86 in both syntaxes and for MASM, GAS, FASM, YASM). The road: `pyton/many/` - **py2asm for many machines**. `front.py` turns *low PyTon* (the part of PyTon that needs no runtime: whole numbers of the machine's word, functions, if / while / for-range, memory by address, texts as addresses) into some thirty steps that name no processor; a *back* for each processor turns the steps into its instructions - and, since no assembler but NASM is on this machine, packs the bytes of every instruction itself and writes the same instruction as text beside them. `kernel/seed/Seed.asmo` is **the seed of the kernel**: one source that starts on the bare machine, speaks through its serial line, keeps a cabinet of objects (name, type, META, DATA, a socket) and has a shell (`list`, `show`, `meta`, NAME [text], `selftest`, `off`). A machine's console is a prelude in low PyTon too (a 16550 or PL011 port is two addresses; POWER and IBM Z ask their hypervisor - `hcall`, `servc`). **Nine machines pass** (`python test/seed/run_seed.py`, test/seed/RESULTS.md): the seed is compiled, started in QEMU of that processor, typed to, and all it wrote compared byte for byte with what the same steps write when walked on this machine with a word of the same size: x86-64 and x86-32 (multiboot), RISC-V 64 and 32 (virt), ARM64 (virt, Cortex-A57), MIPS32 big-endian (malta), LoongArch64 (virt), PowerPC64 (pseries, in the place of its firmware), s390x (s390-ccw-virtio). **x86 in six ways of writing**: the x86 back keeps instructions as they are and writes them out for NASM, YASM, FASM, MASM, GNU as with Intel syntax and GNU as with AT&T syntax (build/seed/x86_64/seed.*.asm, .s). Only the NASM text is assembled here (and is what runs); the five others could not be tried - none of those assemblers is on this machine - and are to be checked where they are. Still to come of the list: ARM Cortex-M, Xtensa, AVR. And said plainly: this is the seed, not the kernel - what the x86-64 kernel has beyond it (the desktop, the Sentinel, drivers, the full PyTon with its objects and lists) is not carried over; it is to be laid on this, piece by piece. py2asm itself (the one programs of NinuxOS are compiled with) still writes NASM only; its text in the other syntaxes is a converter yet to be written.
- [x] **v3.0.79** **The system in unallocated space** (the owner's third priority): **`install N FREE`**. The system goes into the free space after the last partition (a megabyte further, 64 MB of it or 16) and no line is written in the table - no partition, no volume, nothing another system lists. The code of the disk's first sector (0x1B8 bytes) becomes a loader of ours (`free_mbr` in kernel/New.kasm, marked NXFREE); the disk's mark and its table stay byte for byte. The first sector as it was is kept in the sector before the system. On a disk that started another system the loader says so and waits three seconds: a key starts that one, no key starts NinuxOS. `install winboot`, typed in the system so started, puts the old code back. The kernel needed no change to run there: it counts every sector from where the system begins since v2.0.5 (`disk_base`) - the TODO said otherwise and was wrong. **Seen in QEMU**, five scripts on a disk with a made "other system" (q_v3_free_a..e): installed, `parts 0` still shows the one partition; started from that disk; a key - "THE OTHER SYSTEM STARTED"; `install winboot`; the other system starts by itself again. Limits: it wants a free entry in the table though it uses none (the place-finder of BESIDE is used as it is); the place must lie below 2 TB; on a GPT disk the machine must start by BIOS/CSM (or by the UEFI start of v3.0.75, which looks for the system at the beginning of the disk only - not yet in the free space); unallocated is unprotected - a partitioning tool may give the space away.
- [x] **v3.0.78** **PNG with transparency** (the owner's second priority). A picture's dot may now say how solid it is in its top byte: bit 1 of the way `api_image` draws mixes every dot with what lies under it (`image_dot` in kernel/New.kasm; 255 solid, 0 not there). A picture object says so with `alpha:yes` in its META, and PyTon's `image(x, y, name)` reads that and draws the right way - programs change nothing. PNG files become pictures in two places: at the build, every `pictures/*.png` (tools/build_disk.py), and inside the system, `import pic.png` or `files get pic.png` - the object lolz unpacks the PNG itself (deflate, the five filters; 8 bits a colour, grey / colour / palette, with or without alpha, not interlaced), all written in PyTon; hw_service 25 hands it the bytes of the file just read. The program **Layers** (apps/Layers.asmo) draws balls of light over colours and over one another. **Seen in QEMU** (q_v3_layers, q_v3_import: `import ball.png` - "96x96 dots, see-through where the PNG is") and checked dot for dot on this machine (test/lolz/test_lolz.py, two PNGs: fixed and made tables, stored blocks, all five filters). Not yet: `image_fit` (a stretched picture) does not mix; interlaced and 16-bit PNGs are refused; the memory a PNG is unpacked in is not given back (it is small, and import is rare).
- [x] **v3.0.77** **`import PATH`** (the owner's first priority). A file of another stick - or of the partition `lolz P` chose - comes in by its path from the top of the volume (`import docs/prog.py`): NAME.py as the object NAME of type:script, the kind `build NAME` compiles inside the system; any other file as `files get` brings it. It refuses to write over an object of that name that import did not make. For it the object lolz now reads FAT12 / FAT16 / FAT32 too (long names, the fixed top folder of FAT12/16) and finds the volume by itself: a volume that begins at the first sector, or the first partition of an MBR or GPT table. hw_service 24 tells the kernel where the volume begins. **Seen in QEMU** (test/qemu/q_v3_import.txt, a FAT16 stick behind a table of partitions made by test/lolz/test_lolz.py): `import my_program.py`, `import docs/tool.py`, then `build my_program` - "native, 63 bytes of machine code". What is compiled is the PyTon the kernel carries (the older, smaller dialect), and a program made so runs from the desk in a window, not from the shell (the Sentinel does not know it) - both as before. The owner decided py2asm in PyTon is not wanted now.
- [ ] **v3.0.76** **The UEFI start on the owner's PC said "what lies after the first sector is not the kernel this start knows"** - so the firmware started it and it found the disk, but what it read as the kernel did not pass its checks; in QEMU the same image passes. Two things may be: the firmware of the real machine does not give 480 sectors in one reading (the start asked for them at once) - now it reads 64 at a time, as the BIOS loader does; or the stick does not carry this build's kernel - **there are three Puffus.exe on this PC** (in the folder above, in NinuxOS_v2.9.59 and in NinuxOS_v3) and each writes the disk.img of the folder it stands in: only NinuxOS_v3/Puffus.exe writes this build. The start now also looks for the kernel's extension by its mark if it is not where the kernel's own number says, says the size of the disk it chose, and when it stops it says what it read (the first bytes, the number, which disk of how many) and waits thirty seconds. Seen in QEMU again (test/qemu/q_v3_uefi.txt).
- [x] **v3.0.75** **NinuxOS starts on a machine that has UEFI only.** The owner's PC (Lenovo 82K1) has no BIOS start, so the stick was not offered there. The system had a UEFI start once (v2.9.42); it was lost with the disk, but the kernel kept its door: the mark `NINUX-UEFI-ENT::` with a 64-bit entry, and places in the block at 0x500 only that start fills. **boot/Uefi.kasm** is that start written anew - a PE32+ image made by hand: it finds the disk whose sector 481 begins CABN, reads the kernel, the table and the objects as the BIOS loader does, takes the screen (GOP), ACPI's root and the map of memory from the firmware, leaves it, puts everything where the kernel expects it and jumps in. The build puts it as `EFI/BOOT/BOOTX64.EFI` into a FAT16 volume at sector 0x8000 (marked NINUXEFI, where the kernel's own `install` looks for it) and gives the table of partitions a second line (an EFI system partition); the letters it hands the kernel are the object `font`. **Seen in QEMU with the OVMF firmware** (test/qemu/q_v3_uefi.txt): the firmware starts it from the image, the kernel comes up at 1280 x 800, the keyboard answers, the Sentinel finds all genuine, the boot disk is writable; the BIOS start of the same image still works. **Not seen: a real machine.** For the owner: the stick must be written anew from disk.img with Puffus (a stick made by `puffer GO` has no such volume: Puffer copies the system's own sectors only - to mend); in the PC's setup **Secure Boot must be off** (the file is not signed) - and before that is changed, the BitLocker recovery key of Windows must be at hand, or BitLocker suspended, because Windows may ask for it after such a change. Not tried: a screen whose memory lies above 4 GB (written, with a window taken out of the map of memory), a stick on USB as the boot disk after a UEFI start, a machine with no PS/2 keyboard.
- [x] **v3.0.74** **`link` - the first step of two machines on one USB cable.** The owner's test machine has the debug capability (`usbc` said so). The object `link` (apps/Link.asmo, PyTon, run by the kernel in ring 0) switches that capability on - one USB 3 port then answers as a device, 'NinuxOS link', with a pipe each way - and drives it: `link on`, `link` (how far: off / on and nothing at the other end / the other machine sees it / the other machine has taken it), `link say TEXT`, `link hear`, `link off`. hw_service 23: memory at a whole page, for the rings. **Written by the specification and run nowhere real**: QEMU's controller has no such capability, so there only the refusal is seen (test/qemu/q_v3_link.txt). **For the owner:** on the test machine `usb on` if it is used, then `link on`, the cable into a USB 3 port of each machine, then `link`. If this PC's Windows shows a new device (an unknown one, 1D6B:0011) the wire works - then comes the other end: a program on Windows that opens it (it wants a driver bound to the device there), or NinuxOS on both. Not known yet: whether a USB-C to USB-C cable is enough on these ports or a USB 3 A to A cable is needed; whether the system's own USB start (`usb on`) switches the capability off again.
- [x] **v3.0.73** **The owner: can the missing device controller be made in memory?** No - what is missing is not something software inside the machine looks at, but what the chip does on the wire: the other computer hears only the real chip, and a host controller's chip speaks nothing but a host's part (its registers give software whole transfers, never the single signals). **But the chip itself has a hidden device mode: the xHCI debug capability (DbC).** With it one port of an ordinary host controller answers as a plain USB device with one pipe each way - it is how two PCs are joined for kernel debugging, over a USB 3 cable from A to A (or a USB-C cable where the ports take the roles). Intel's controllers of both machines' generations are known to have it. `usbc` now looks for it (number 10 in the controller's list of extras) and says so. **To do, if `usbc` on the test machine shows it:** a driver for the debug capability in NinuxOS (its own small set of registers, an event ring and two transfer rings - the kernel's xHCI code has the like), and on the other end either NinuxOS too, or a small program on Windows that opens that device. The cable: USB 3 A-to-A is the sure one.
- [x] **v3.0.72** **`usbc` - what could join this machine to another.** The owner wants the two machines joined by a USB-C cable, the roles swapped after every message. That swap is a real thing in USB-C, but it needs a controller that can be a *device* on at least one side; a host controller can only ask. `usbc` (the object acpi) lists the machine's USB controllers by kind (host / device / USB4), says whether the firmware manages the USB-C ports (UCSI), and names the network cards (driven or not). **This PC (Lenovo 82K1) has only a host controller (8086:A0ED) - it cannot be the answering side.** If the test machine's `usbc` says the same, a plain USB-C cable between the two can carry nothing, whatever is written; what joins them then is (a) a network cable, with a driver for the laptop's own card - most likely a Realtek RTL8111 / 8168, a modest driver - or (b) a USB cable with a chip in its middle. Seen in QEMU (test/qemu/q_v3_usbc.txt).
- [x] **v3.0.71** Papers only: what the owner asked for to make the project fly is written at the head of this list - Ask tied to an intelligence through a relay, an importer of source, what a page can hold, two computers joined by a cable, a phone that is only a screen.
- [x] **v3.0.70** **Points 5 and 3 seen.** *5, the guard's refusal in a window:* a program made as one from inside the system would be (not in the Sentinel's list, marked as the user's; apps/Stranger.asmo, put in by --unknown-program) was started from the desk in a window and asked to switch the machine off: the log says `[shield] a program the Sentinel does not know asked for power ...: refused`, the program went on, the machine stayed on (test/qemu/q_v3_guard_window.txt). With the hole of identity 0 closed in v3.0.51 the guard does what it was written for. Found on the way: such a program has **no picture and no name on the desk** - an empty place that can be clicked (the kernel calls no socket of an object it does not know, so its icon is not drawn): Desk2 should draw a plain icon and the object's name itself. And a program that says it is the build's but is not in the list is not shown at all. *3, All at once 9:* with two programs open the menu came at the first right click, the screen split in nine, a click on one part made the screen whole with that program in front (test/qemu/q_v3_split9.txt). The lost first click of v3.0.32 did not show itself anywhere; taken off the list.
- [x] **v3.0.69** **How full the battery is, on the desk's taskbar** (Desk2: `73%+` between the desktops and the clock; + = charging, red under 15%). Once a minute, between two turns of the programs, the kernel asks the object acpi `battery brief`; the answer is kept in the kernel and any program reads it with the new system function battery(). The object acpi now reads the tables and builds its tree once and keeps them (a PyTon object's state lasts between calls), so the second `battery` is quick. A machine with no battery is asked once and never again. Seen in QEMU (test/qemu/q_v3_battery_desk.txt). The old desktop does not show it.
- [x] **v3.0.68** **exFAT and ext2 / ext3 / ext4 are read; `files get *`; the three small things.** The object lolz reads exFAT (files in a row of clusters and files linked through the table) and ext (extents with holes, the older lists of blocks, names in UTF-8), on a partition of an inner disk or on a USB stick that is one volume with no table of partitions. `files get *` brings every file of the folder we stand in. No limit of 8 MB on this path (a file up to about 256 MB, if the cabinet has the room); the old FAT32 path of `files` keeps its 8 MB and has no `get *`. Seen in QEMU: test/qemu/q_v3_ext.txt (ext4 on SATA), q_v3_exfat.txt (exFAT stick), after 32 checks under Python (test/lolz/test_lolz.py). As with NTFS, the test volumes are made by hand: **a volume Linux or Windows made itself is the real test.** The small things: `kasm` lists six suits; the heading of `files` on a FAT32 partition says partition; **the first line of the screen never was wrong** - the build writes the version into the kernel's texts (5 places); the pictures said v2.9.59 because the builds for tests were made with --keep-version.
- [x] **v3.0.67** **NTFS is read: `files` works on a Windows partition.** After `parts` and `lolz P`, `files` / `files cd NAME` / `files get NAME` (#N = the N-th of the list) - the same command as for a FAT32 stick: when `files` stands on a volume that is not FAT32 it asks the object `lolz` (apps/Lolz.asmo, PyTon, run by the kernel in ring 0 as `acpi` is). Read: the table of files with its fix-ups, runs of clusters with gaps and runs that lie before the one in front, attributes spread over several records, a folder's index inside its record and outside (INDX), long names, Cyrillic names (shown rightly), resident files. Seen in QEMU on an NTFS volume written by test/lolz/test_lolz.py (14 checks under Python first; test/qemu/q_v3_ntfs.txt): folders listed, a folder entered, two files brought in as whole objects. **Not read:** files Windows keeps compressed, EFS, BitLocker; a file over about 256 MB. **Not seen: a volume Windows itself made** - the test volume and the reader are by the same hand; the owner's 1 TB disk is the real test (`parts`, `lolz N` on a Windows data partition, `files`).

## 13, the drivers a laptop wants: battery, touchpad on I2C, Wi-Fi (the owner: "do 13")

All three begin with the same thing: the machine describes them in ACPI as a program in a byte
code (AML), and nothing in NinuxOS ran that. So the order is:
- [x] **1. The reader of AML, the names (v3.0.64).** `acpi devices` goes through the DSDT and
      every SSDT - Scope, Device, Method, Name, OperationRegion, Field ... - and says each
      device by its path and the id it gives itself or answers to, marking battery, embedded
      controller, lid, HID on I2C. Seen in QEMU: its 20 devices, rightly. **For the owner to
      run on the Y520** - the paths it prints there (the battery's, the controller's) are what
      part 2 is aimed at. It runs nothing yet; what stands under an If at the top of a table
      is stepped over (devices declared there are not seen yet).
- [x] **2 - 5, v3.0.65: the fields, the running of methods, the embedded controller, the
      battery - `battery` works.** How it is made:
      - **The reader is written in PyTon** (apps/Acpi.asmo, 900 lines, the object `acpi`), not
        in assembly: PyTon is the system's back end, and the same text runs under Python on
        this PC, where it was tried first (test/acpi/test_acpi.py: 11 checks against the real
        DSDT of QEMU's machine and a table made by hand).
      - **The kernel runs that one object itself, in ring 0** (New.kasm, hw_run): only if the
        Sentinel knows it, on a stack of its own, with a table of the system's functions that
        has one place more than programs are handed - hw(what, a, b, c): the tables, ports,
        memory, a device's settings, the embedded controller (ports 0x62 / 0x66, with a
        time limit), a wait. A program in ring 3 cannot reach that place. This is a new kind
        of thing: **a part of the kernel written in PyTon**.
      - It reads all the tables into a tree of names (scopes, devices, methods, names,
        regions, fields, fields behind an index, fields of buffers, aliases) and runs methods:
        numbers, texts, buffers, packages, locals, arguments, If / Else / While / Return /
        Break, arithmetic, comparing, Store, Index, calls, _OSI, about 90 kinds of term.
      - `battery`: every battery (_STA, _BIX or _BIF, _BST) - per cent, charging or in use,
        mWh, volts, its model; the mains adapter (_PSR); the lid (_LID). Before it the
        controller's _REG(3, 1) is run, as the firmware expects.
        `acpi run PATH [N ...]`, `acpi names [PART]`, `acpi dump` (the tables into the log).
      - **Seen in QEMU** (test/qemu/q_v3_battery.txt, the machine given our table by
        -acpitable): "Battery \_SB_.BAT0 (L16M3P24): 73%, charging / 30660 of 42000 mWh /
        11.8 V now", a second battery that asks a controller the machine has not: "the
        embedded controller does not answer", "On the mains.", "The lid is open."
      - **Not seen: a real machine.** For the owner on the Y520: `battery`. If it stops with
        "a piece of code this does not know: 0x..", that number says which term to add. The
        talk with a real embedded controller is written by the book and has never met one.
      - Left out on purpose: the firmware's _INI methods are not run (they are meant to run
        once a start); whole numbers are 62 bits, not 64; no number on the desk's taskbar yet
        (the desk cannot ask the kernel - it wants a text the kernel keeps for it).
- [x] 2. (as planned) **The fields.** OperationRegion and Field kept in a list: each named field with its
      region (memory, ports, PCI settings, the embedded controller), its place and its width.
- [ ] **3. Running methods**: numbers, texts, buffers, packages; the locals and arguments;
      If / Else / While / Return; arithmetic and comparing; Store to a name or a field; calls
      of other methods. As a kernel suit of its own (k_acpi) - it reaches ports and memory.
- [ ] **4. The embedded controller** (ports 0x62 / 0x66): reading and writing a byte, the way
      fields of its region are reached.
- [ ] **5. The battery**: _STA, _BIF or _BIX (what it is), _BST (how full, charging or not);
      `battery` in the shell, a number on the taskbar of the desk; the lid.
- [ ] **6, v3.0.66 - begun, NOT a working touchpad.** In the object acpi (PyTon):
      - `acpi i2c` - every touchpad or touch screen on I2C the tables describe: is it fitted
        (_STA), its address on the bus, the speed, which controller, its interrupt (a GPIO pin
        or a number), the register where it describes itself (its _DSM is run), and the
        controller's place on PCI, its maker and where its registers are. Tried under Python
        and in QEMU against a table made by hand (an ELAN touchpad as laptops describe one).
      - `acpi touch` - talks to the first one: takes the controller out of reset, checks it is
        of DesignWare make, asks the device for the 30 bytes in which it describes itself,
        switches it on, reads one report. **Written by the book and never run against a real
        controller**: QEMU has none and the owner's Y520 has no touchpad fitted. On a machine
        that has one, its answer says whether the talking works.
      - Not written: the pointer following the reports (the object would have to be run at
        every tick and keep what it knows between runs; the reports are a HID mouse's, which
        the kernel reads already for USB), the interrupt instead of asking, more than one
        controller kind.
- [ ] **7, v3.0.66 - only the finding.** `wifi` says which card is on the PCI bus (30 known
      by name: Intel, Realtek, Qualcomm, Broadcom, MediaTek) and which firmware file its maker
      asks for. **No driver.** It is the biggest piece of all 13 and cannot be tried in QEMU
      (it has no Wi-Fi card); it wants: the firmware carried as an object and loaded into the
      card, the card's own commands (different for every maker), 802.11 frames, scanning,
      joining with WPA2 (its four messages, AES-CCMP). First the owner's card must be known:
      `wifi` on the laptop.
- [ ] 6. (as planned) **The touchpad on I2C**: where it is (_CRS: which controller, which address, which
      interrupt), a driver for the I2C controller (Intel LPSS, DesignWare), HID over I2C -
      the reports are the same as a USB mouse's, and usb_mouse_report already reads those.
- [ ] **7. Wi-Fi**: the biggest and the last. The card is on PCI; it wants the maker's
      firmware (a file NinuxOS would have to carry), the 802.11 frames, joining a network,
      WPA2. Which card: `pci` on the laptop.

## The project to git packed with a password (the owner, 11 October 2026)

"From now on put the project into git archived with a password - I do not trust them."
- [x] `tools/pack_git.py` (v3.0.54): the whole history as a git bundle, sealed by gpg (AES-256),
      pushed as the only file of the branch `sealed`. The password is one line in
      `build/key/archive.pass`, written by the owner, never in git.
- [ ] **Waits for the owner**: the password file; and the word on what GitHub already holds -
      every version up to v3.0.53 lies there unsealed (the branch and 50 tags). To take it
      away the branch and the tags have to be deleted there - not done without a clear yes.
- From v3.0.54 nothing is pushed unsealed: commits and tags stay on this PC until packed.
- The machine `acpi` was tried on: a Lenovo Y520 - battery, controller, lid, PS/2 there; a
  touchpad on I2C is named too, though that machine has none fitted.

## Asked by the owner on 11 October 2026 - for later, not begun

- [ ] **A grey mode of the display**: 256 greys, black and white - the whole screen, switched
      on and off (a setting; perhaps a key beside Alt+*). One place does it: where the picture
      goes to the screen, each dot made grey = (r*77 + g*150 + b*29) / 256.
- [ ] **Layers of the desktop**, as in a picture editor: the wallpaper behind, effects behind
      the icons, the icons, effects before them - some layers see-through. Used well it makes
      the desk a cosy place. Needs: dots with an alpha, a layer a picture of its own, the desk
      put together from them when something changes (Desk2 draws straight to the screen today).
- [x] **An icon that is dragged hangs on the mouse** - a stale duplicate of **T04**: this was written in Desk2
      and seen by the owner in v3.1.02-03 ("1 to 5 tested, everything works") - an icon held and moved more than
      8 dots is drawn under the mouse and goes with it. [checked 14 Oct 2026]

## THE FULL TEST of 11 October 2026 (v3.0.37 -> v3.0.38): what works, what does not, how to mend it

All 30 test scripts were run in QEMU against the image, one after another:
`python test/qemu/run_all.py` (results: `test/qemu/RESULTS.md`; pictures: `test/qemu/out_all/`,
`python tools/qemu/sheet.py` puts many on one sheet). The eight scripts of v2.9.59 (shell,
checks, desktop, the programs, META, Photon, Tuner, ASMONCRAFT) and the 22 written since.

**No script ended in a fault, a stop of the system, a refusal or a wrong seal.** The one
"object fault" in the log is `shield test` doing its work; the `[ata] read error` lines are the
backup pool being looked for on a disk too small for it (see 3 below).

### Seen working (in QEMU; nothing here was seen on a real machine)

- The start with the new boot sector, the kernel with everything written since, our key; the
  Sentinel; the four suits.
- The shell's commands of v2.9.59 (the whole script), maintenance mode, copy / rename / delete.
- The old desktop with all its programs: PyNamp, NET, Studio, Search, Paint, Interfacer,
  Projector, Chronos, Device, Console, Nest, Widgets, Phone, Ask, Keys, Task test, Core test;
  Photon, Tuner, ASMONCRAFT on the whole screen.
- **All 19 programs of v2.9.59 compiled by the new py2asm** (`--compare`): each starts and draws
  its window - Ask, ASMONCRAFT (the whole 3D world), Calc, Chronos, Console, Copycat, Device,
  Greet, Interfacer, Keys, Mail, Nest, Notepad, Paint, Phone, Projector, PyNamp, Search,
  Widgets. Seen small, side by side: none is blank or broken at a glance. **Not compared key by
  key with the old ones** - that is still the owner's (docs/TESTS.md, part M).
- Written since the recovery: Alt + *, programs kept across leaving the desktop, `tasks`,
  `keyboard` and the click in the corner, `cores solo` / `bench`, `backup`, the table of the
  cabinet twice and the loader taking the copy, `desk NAME`; Bags, Files, Settings, Socials;
  Desk2 with its card, menus, bag panel, curtain, desktops, the system's menu, the screen
  split in 4; memory given back; the five dialects (on Windows).

### What does not work, or was found wrong - and how to mend it

1. **[mended, v3.0.38] Support showed one line of Puffer's text.** Not a fault of the program:
   the page itself (`pages/Donate.asmo`) held that line - it was lost before the disk was.
   Written anew, with the picture `qr_donate`. Seen.
2. **[mended, v3.0.38] The Sentinel always said "1 CHANGED"** (that same page). The build now
   makes every line of the list true by the object's name when the old sum is not found.
   The build says "0 left as they were"; to be looked at on the screen: `sentinel` should end
   with nothing CHANGED.
3. **`[ata] read error` in the log** once a session, when a program saves on a disk under
   64 MB: the backup pool is looked for by reading where it would be. Harmless. To mend: ask
   the disk for its size first (the size is known per kind of disk - to be read), or keep
   quiet about a failed read in that one place.
4. **Five people at most: not tried.** The test typed `user add ana 1`; the level must be 18,
   16, 12, 7 or 0, so nobody was added. To do: the test with a right level
   (`test/qemu/q_v3_misc.txt`), then look for "Five people are known by now".
5. **The screen split in 9: not seen.** In the test the right button on the desk did nothing,
   because a program's window had the keys: **the first click on the desk after working in a
   window only brings the desk to the front** (the multiplexer takes it; the old desktop
   behaves the same). The second click works. To mend, if the owner wants it mended: let the
   multiplexer hand that click on to the desktop as well (`mux_input`).
6. **META from the old test**: the script's two pictures show the shell with two lines, not a
   screen of META. The log says `[meta] asked for by the desktop app` and nothing after. Either
   META needs something QEMU does not have here, or it is broken since v2.9.59 (it was not
   looked at then). To do: `meta` in the shell by hand, read what it says; compare with the
   stick of v2.9.59.
7. **In a split screen nobody can work**, only look and pick (written so; TODO "24").
8. **`sources`** was not looked at after Bags was written anew (it may say OUT OF DATE: how
   the sum of a source is made is not known).
9. **The right button of the mouse arrives as 4 in QEMU**, not 2. Desk2 takes both; the old
   desktop and the programs of v2.9.59 test for 2. To see on a real mouse.
10. **Bags in the old desktop** opens on a black screen (a program without `window()` gets the
    whole screen); over the desk only in Desk2.
11. **`view`** shows only the first lines of a long text: the papers in the drawer `project`
    cannot be read whole in the shell.
12. Not tried at all, because there was nothing to try them with: a program outside the
    Sentinel's list asking for power (`api_guard` refusing); a parcel carried to a second
    machine; a USB mouse or a touch screen on the keyboard of the shell; the stick in Windows
    with the new boot sector; `--source-inside`; the vault of Bags; `update`, `uproot`, the
    network, sound; anything on a real machine.
13. Tools: `tools/kdis/handwork.py` has not been run since `kernel/New.kasm` was cut out;
    `Puffus.exe` in the project folder is still the one of v2.9.60 (close it, run
    `tools\puffus\make_puffus.cmd`).

### What to do first, when there is time again

In this order: 4 and 5 (two small tests), 6 (META), 3 (the read error), then the owner's own
round on a real machine (docs/TESTS.md, parts C, K - T).

## To try now (the owner)

- [ ] **v3.0.93 - v3.0.95, asked by the owner to be reminded of** (the stick written anew with NinuxOS_v3\Puffus.exe; the start must say v3.4.86):
      230. (v3.4.86) Engine, File - Demo: hero: the floor and the boxes without a grid; far off no holes as the eye goes round.
      229. (v3.4.85) Engine, File - Demo: hero: the floor and the pillars flat, not bubbles; the hero sharper, her outline soft;
as the eye goes round her no holes open. FPS as before or better.
      228. (v3.4.84) On the stick (more than 4 GB): Engine, File - Demo: hero. The first time a short wait, then the console
says "2 things the build carried in" and "girl: from the store": the hero from the FBX stands on the stand, not the
ship. The points are round, not squares; her face, hands and clothes show. Started again: at once.
      227. (v3.4.83) On a stick of more than 4 GB: Engine, File - Demo: hero. The first time a short wait (the keeper takes the
hero into the store); the console: "2 things the build carried in" and "girl: from the store". She stands on the
stand, the eye goes round her. Started again: at once.
      226. (v3.4.82) Engine, Settings - Photon light: a second after the scene stands, the floor around the white ship and the
shadows a little lighter. Settings - Bounce light switches it; the Profiler shows "baked 32 of 32".
      225. (v3.4.81) Engine, Settings - Photon light: the ship's shadow with a soft edge, the foot of the walls darker. Settings -
Soft shadows and Ambient occlusion switch them (a hard edge, lighter corners). Move an object: the light comes back
without a long stop.
      224. (v3.4.80) Engine, Settings - Photon light: a soft glow around the light and the white ship. Move the
DirectionalLight low (Position Y about 60) and turn the view to it: the sky orange at the horizon, the sun with a
halo. Settings - Bloom and Exposure + tone switch them; the Profiler shows the exposure and the mean brightness.
      223. (v3.4.79) Nothing new to try: only the TODO (T206).
      222. (v3.4.78) The desk: watch the taskbar for a minute - it should not blink; a notice (a program's message at the upper
right) goes away after five seconds and the taskbar stays still.
      221. (v3.4.77) Nothing new to try: only the papers.
      220. (v3.4.76) Engine, Photon: the green pickup half see-through; select PlayerCharacter, Textures: Glow, Wear - the
floor seen through it; Pulse, Wear - it bubbles out, yellow patches crawl on it, it comes and goes.
      219. (v3.4.75) Engine: Hierarchy, Textures - click Glow; Inspector: Wear - PlayerCharacter pulses in patches, Glow's
photons go up; + on the Textures row: Texture6, Wear - a blue pulse; fold's - : 255 -> 245.
      218. (v3.4.74) Engine: Hierarchy, Textures (5) - a click opens it: Wet, Autumn, Glow, Burn, Rust with their photons;
click Burn - the Inspector: its ops, 150 photons, worn by Crate. File: Save, then Revert - the same 16 objects, the
same 5 textures.
      217. (v3.4.73) Engine, Photon: bright glints come and go over the wet floor; the green pickup pulses in patches, not as
one. Console: "[levels] ... sockets: 1 trigger, 1 live, 1 variant".
      216. (v3.4.72) Engine, Photon, Lighting on: the ship throws a shadow on the floor, and is not dark on itself. Select a box
(PlayerCharacter), click its Mesh: SM_ship (points) - the box becomes a ship of its sizes; again: SM_Box.
      215. (v3.4.71) Engine, Photon: a ship stands in the scene (Hierarchy: Ship; Inspector, Mesh: SM_ship (points)) - grey hull,
blue canopy, red fin, two engines with an orange glow; lit by the sun like the boxes. Console: "[models] ship: 8579
points". Rotate, Scale and Move work on it as on a box.
      214. (v3.4.70) Engine, Photon, Lighting on: the crate burns and the fire spreads, the barrel rusts, Wall_04 browns, the
pickup glows - as before; Profiler: the FPS with lighting much higher than before.
      213. (v3.4.69) deskoff: start engine, then (from any program started as a task) a call of another program's socket
answers - before it was -1. Nothing else should look different; the serial log has no "[shield] ... refused" for it.
      212. (v3.4.68) The shell (the >_ button, help): the letters smooth, as in deskoff - the same columns, nothing moved. The
serial log says "[font] the kernel draws smooth letters". Settings - the classic letters: the old ones again.
      211. (v3.4.67) Engine, Photon light: the barrel rusts - browner by the minute, then dark flakes on it (the texture Rust,
its socket trigger). The console says the textures live in Engine's memory. Component - Live: Rust on another thing.
      210. (v3.4.66) Engine, Photon light: the same picture as before - the sun, the shadows of the crate and the barrel - but
the light comes faster (50 FPS in QEMU while it is made, 20 before); the fire still creeps over the crate.
      209. (v3.4.65) Engine, Photon light: the crate catches at one place and the fire spreads in every direction - across the
face and round its edges - until the whole crate is char. Profiler: "living levels" shows the neighbours found.
      208. (v3.4.64) Engine, Photon light: walk the eye close to a wall - no gaps; the barrel and the weapon show the sky; the
crate catches fire at one place and the fire creeps over it, leaving char.
      207. (v3.4.63) Several programs at once (Npad, a game, Engine, Aparathus) - each runs; Engine, Photon light: the crate
glows hotter and turns to char; an object `engine_levels` written in Npad changes the rules at Engine's start.
      206. (v3.4.62) Engine, Settings - Photon light: drops darken the floor and dry, the far hedge turns orange and brown and
green again, the pickup pulses; Component - Live: Glow on the crate - it glows. Profiler: living levels.
      205. (v3.4.61) Engine, Settings - Photon light: in a few seconds shadows under the boxes; pull the view - it moves
smoothly; move the DirectionalLight (Position X / Y) - the shadows turn. Settings - Photon light again: the faces.
      204. (v3.4.59) Engine, Settings - Upscale: temporal 2x, then pull the view slowly: Profiler says carried frames, the
meter about 20 - 25 dB and no True Frame; an arrow key (a jump) - a True Frame. Other programs run as before.
      203. (v3.4.57) A fresh stick, desk mode: every program in turn runs; no "[shield] ... refused", no page fault in log.
      202. (v3.4.56) Aparathus from the desk: slide the screens, pin a program and send it out, answer in Messages, a wallpaper.
      201. (v3.4.55) Desk mode: Npad, Engine, Printer, Base, a game run. Deskoff: sys ownpages on, start npad - red line 'Npad'.
      200. (v3.4.54) With ownpages on: programs started and closed in turn, a while of work - nothing stops, no page fault.
      199. (v3.4.53) A fresh stick: `ownpages` says on, programs run as before; unticked in Switches and restarted - off.
      198. (v3.4.52) Libtry and Codex load their libraries and work; a store program starts; no "[shield]" or page fault in log.
      197. (v3.4.51) Two machines: serve on / get IP NAME of a shared page - kept; a name not there answers with the right words.
      196. (v3.4.50) A start as usual: the shell's lines say the map is whole, the desk comes by itself as before.
      195. (v3.4.49) On the Y520 with no autorun: the desk starts, `floors` in Deskoff says they stand; Switches shows the floors
ticked at every start. If the desk does not come or the machine goes out: untick it in Switches (or `sys floors on`
out of autorun) - and tell Claude.
      194. (v3.4.48) Deskoff: `pup` lists pup_relay beside pup_strings; `pup show relay` shows its functions.
      193. (v3.4.47) Two NinuxOS machines on one net: `mnet` between them as before; after a restart they still know each
other; the log has no "[mnet] a machine came with another key".
      192. (v3.4.46) Save a few things (Npad), `backup` lists them, `backup get N` brings one back; Base works as before; the
log has no "[disk] a write into the backup pool refused" in daily use.
      191. (v3.4.45) The network and every program as before - the log has no "[guard] a block of memory was written past
its end" and no "[net] one machine sent more than 3000 frames" in daily use.
      190. (v3.4.44) `key make`, then restart: the PIN before the desk; `key away 1` and a minute untouched: the PIN again.
      189. (v3.4.43) `switches`, `switches leaks`, `switches leaks off`; the tray's icons. Tried in QEMU by Claude: T71a, the
guards, switches.
      188. (v3.4.42) Interfacer: Save, then Forms F4 + NAME_form. Built in a copy, not run on a machine (Printer: in QEMU, T184).
      187. (v3.4.41) The N - "Side by side: 4" with 3-4 programs open: each in a quarter, sharp, worked in directly; "off" - back.
The N - "Widget: the clock". Kernel changed - built in a copy, not run.
      186. (v3.4.40) nothing new to try - a point closed.
      185. (v3.4.39) docs/QC_RUN.md from the top, the result after each arrow. In Deskoff: `put figlet_in Hi`, `call figlet
render` (answered 6), `show figlet_out`. Built in a copy, not run.
      184. (v3.4.38) In Deskoff (the console): `pup` lists pup_strings; `pup show strings` its functions; `pup needs figlet`
says pup_strings is built in and its source is here; `pup needs calc` says it stands alone. Built in a copy, not run.
      183. (v3.4.37) Figlet as in v3.4.36; and with a number: text into figlet_in_7, `ob_call("figlet", "render", 7, 0)` -
figlet_out_7 has it, figlet_out is not touched. Built in a copy, not run.
      182. (v3.4.36) Figlet: write a text into the object figlet_in (Npad), then in the shell or a program
`ob_call("figlet", "render", 0, 0)` - figlet_out holds the big letters. figlet_set may say `width 40`,
`justify center`. Built in a copy, not run.
      181. (v3.4.35) nothing to try - a page to read: docs/OOP_TO_OP.md.
      180. (v3.4.34) leave the machine idle as long as it used to hang, then type and move the mouse; look in the log for
"[ps2] a byte waited in the port with no interrupt".
      179. (v3.4.33) nothing to try - a task closed.
      178. (v3.4.32) nothing new - the papers completed.
      177. (v3.4.31) Langley - a program chosen, E; the pack opened in Npad, a line changed, kept; I in Langley, F2 - the
program speaks the new text.
      176. (v3.4.30) Deskset - the bar at the top; a window that follows its size (Files) - a double click on its bar: whole,
under the bar; again - back; pulled by its corner down to the bottom - it reaches the screen's edge.
      175. (v3.4.29) nothing to try - a task written down.
      174. (v3.4.28) split in 4 (start menu, All at once: 4) - Deskset "double": a double click on a part - type, it goes there;
the mouse works inside it; one click - the screen whole with it as before; ESC - whole with the active one in front.
Deskset "click": one click makes a part active at once.
      173. (v3.4.27) nothing to try - a task measured and closed.
      172. (v3.4.26) nothing new to see - the disk is built as before (a build tool split in parts).
      171. (v3.4.25) nothing to try - the task written down.
      170. (v3.4.24) nothing to try - a plan written.
      169. (v3.4.23) nothing to try - the task corrected.
      168. (v3.4.22) nothing to try - the task written out.
      167. (v3.4.21) nothing to try - a task written down.
      166. (v3.4.20) Files / Explorer - the wheel scrolls the list three rows a notch, both ways, stops at the ends; the mouse
moves and clicks as before (a mouse without a wheel too); on the Y520's touchpad - two fingers, if it sends a wheel.
      165. (v3.4.19) Deskset - The bar's edge: top - the bar at the top, the icons under it, the start menu opens downwards, an
icon dragged stays where let go; back to bottom - as before.
      164. (v3.4.18) rest the mouse on an icon - the card has a line near its bottom; under it "on disk ... (N sectors)" and
"size ..., ... of it DATA".
      163. (v3.4.17) drag the clock widget to the middle of the desk - it snaps to a cell, stays after a restart; Deskset grid
off - it stays where let go; a click on it without a drag still opens Chronos; a line `place clockw -300 40 132 132`
in desk_layout - the clock drawn there by its own program, a click on it opens Chronos.
      162. (v3.4.16) an icon dragged and let go between cells jumps to the nearest cell; let go on another icon - the next free
cell; Deskset, grid off - it stays where let go; the icons' places are kept after a restart (the PN fix).
      161. (v3.4.15, T114) Deskset: the widgets' row, "its own program" - the widgets look as before (the clock's second hand
moves), clicking the clock opens Chronos, the note opens Npad with `note`; off again - drawn by the desk.
      160. (v3.4.14, T114 step 1) Deskset: the tray's row, "its own program" - the tray looks as before (drawn by trayp now; the
desk's log says nothing bad), the battery and the network change as before, no bubble "trayp" on the bar; turned off
again - the desk draws it itself. Desk2 is 121 KB.
      159. (v3.4.13, T176) Deskset: the chips Clock, Calendar, Battery, Note - each puts its widget on the desk's right side or
takes it off; the calendar shows today; the battery its level (or "no battery"); Npad: write the text `note` - the
note shows it within a second.
      158. (v3.4.12, T114) the right button on the desk, "The desk's parts ...": Deskset opens; untick the icons - the desk is
empty of icons; "2 The middle" - the N, >_ and the bubbles stand in the middle of the bar, clicks on them still work
(a bubble puts away / shows, its right button closes); "3 One bar" - only the bar; "1 Desk2" - all back; after a
restart the desk is as it was left.
      157. (v3.4.11, T150) in each of Explorer, Zipper, Codex, Search, Device, PyNamp, Switches, Source, Reader, Reach, Projector:
hold the list (or the page) and pull it - it goes with the hand; pull past an end - it gives and comes back; a fast
pull let go glides, bounces at the end and settles; a click on a row still chooses (and opens) it; PyNamp still plays.
      156. (v3.4.10, T150) Files: hold the list and pull it past its end - it gives and comes back when let go; pull it fast
and let go - it glides, hits the end, bounces and settles; the same at the top.
      155. (v3.4.09, M0.9.55, T125) on the phone, OFF the cable: open the slider - play mode, no freeze; Tetris; close it - the
normal icons; open and close a few times; Settings, the phone's senses says M0.9.55.
      154. (v3.4.08, T125) on the phone: M0.9.52 starts with Power; open the slider (play mode) and close it again.
      153. (v3.4.07, T125) nothing to try on the PC: a note of the phone's bugs in play mode for the mobile line.
      152. (v3.4.06, T176) the right button on the desk, "Widget: the clock": an analog clock in the upper right, its second hand
moving every second; windows go over it; "Widget: no clock" takes it away; it stays on or off after a restart.
      151. (v3.4.05, T163) a window put away by the middle button of its bar, by the bubble, by the desk key: nothing of it nor of
its shadow stays; Deskoff in a window, `run calc` (or any program), ESC in it: Deskoff's own frame comes back whole, no
part of the program's left.
      150. (v3.4.04, T12 - T14) Forms: F1, F2, F3 - the same form each time, its title naming the format; type a name into the
field, tick the check, press OK - the bottom line says "who=... news=1"; Tab goes from field to field. A text object
with a description (Npad: write the XML of Forms' own text, keep it as `myform`), F4, `myform`, Enter - it is drawn.
      149. (v3.4.03, T09 - T11) Shift held, an empty place of the desk pressed and pulled: the desk follows; by pages, let go far to
a side - the next desktop (with two desktops: an icon pulled to the right edge makes the second); the right button on
the desk, "Slide: freely" - it stays where let go, icons can still be opened and moved; "Parallax: on" - the wallpaper
goes along slower. Without Shift a press on the desk does what it did.
      148. (v3.4.02, T08) Files: hold a row and pull up or down - the list goes with the hand; pull quickly and let go - it glides
on and slows down; a short click still chooses a row, a second click on it opens it; the arrows and PgUp / PgDn as before.
      147. (v3.4.01, T05) Console, Search, Mail, Ask, Device and Projector: each opens and works as before (they are compiled anew -
anything that behaves otherwise than in v3.3.99 is to be said), and pulled by its lower right corner or made whole by a
double click on its bar each lays itself out for the new size: more rows, wider lines, the buttons at the bottom.
      146. (v3.4.00, T03) the desk's menu, "All at once: 4"; a click on an empty part: the desk with the system's programs and the
words "A program for the empty part"; open one: the screen is split in 4 again, with it in a part. A click on a part
with a program still makes the screen whole with that one in front; ESC as before.
      145. (v3.3.99, T178) the right button on a program's bubble: a menu with Close over the taskbar; Close ends that program and
its bubble goes; with two windows of one program only the one clicked closes. The left button as in v3.3.98.
      144. (v3.3.98, T178) two programs open on the desk; a click on the bubble of the one in front puts it away, a second click
brings it back; a click on the bubble of the one behind brings it to the front (it is not put away); again and again,
always the same.
      143. (v3.3.97, T71a) the mouse and the keyboard on the desk, in the shell, in a program behind the shield (Deskoff, Npad) and
in a window: every letter and every click as with v3.3.79. If not, say where and what it does.
      142. (v3.3.96, T129) nothing to try: the answer is written at T129 in TODO.md (it is T154, the store).
      141. (v3.3.95, T128) the shell: `vatman engine` - five lines (root, 1 / root, dot of points, mix, smooth least), each with
millions a second one at a time and eight at once, and " - right" after every number; none may say THE ROW IS WRONG.
      140. (v3.3.94, T127) nothing to try in the system: the lab is `python test/zipper/zipper_lab.py [image] [build/add]`.
      139. (v3.3.93, T120) Printer open; another program (or Npad F6 through join) hands it a text - it prints and says who.
A program with relay_allow("Npad"): a text from any other is refused, the log says so.
      138. (v3.3.92, T115) a recording made with an RTL-SDR stick on any PC (`rtl_sdr -f 99.6M -s 2400000 -n 24000000 radio.cu8`),
brought into the cabinet as `radio` (files get); Radio, Enter, then Space - the station plays.
      137. (v3.3.91, T105) the shell: `vatman disk` - how many MB were read, in how many ticks, MB a second from the disk and in
memory; on the Y520 `vatman disk 1024` (a gigabyte). Nothing is written.
      136. (v3.3.90, T103) in Printer add a printer as PS (a network one on 9100, or `usb`): the test page; the name of a picture
(a Paint picture) in "Print it" - it comes out in grey. From the shell's PyTon or a program: relay_put("Printer", "hi").
      135. (v3.3.89, T108) bring a SQLite file into the cabinet (`files get`), open Base, type `import sqlite NAME` on the first
screen: a notice says how many tables and rows came in; open one of them, or Q `select * from ...`.
      134. (v3.3.88, T106) open Doom, double click its title - the view fills the screen, sharp (whole dots); again - back; pull
its corner. The same with Gpu3d (the guest running) and Unlock.
      133. (v3.3.87, T104) Alt + J two windows (Npad and Deskoff), then drag a third (Printer) by its bar with Shift held and let
go over one of them: it joins beside or below; take any of the three by its bar - all three move; pull each divider.
      132. (v3.3.86, T103) plug a USB printer into a USB 3 port, the shell: `mnt` - the log says "[usb] a printer on USB". In
Printer add one with the address `usb`, Text (or PCL for a printer that prints nothing of plain text); the test
page comes out. If nothing happens: tell Claude what the log says after `mnt`.
      131. (v3.3.85, T103) Printer: print a long text object (or the test page) to a printer on port 9100 - lines stay inside
the sheet, every sheet is numbered at its foot.
      130. (v3.3.84, T73) a program given `"keys": "text"` in its META, behind the shield: it opens texts, and asking the META
of a picture's object is refused ("[keys] ..." in the log with its name). Programs without keys: as before.
      129. (v3.3.83, T87) `net on`, then from another machine try to connect to a port of NinuxOS that is not open (e.g.
`nc NINUX-IP 80`): the log says "[net] a machine asked to connect where nothing is open - refused (T77): port 80,
from ..." with that machine's address.
      128. (v3.3.82, T90) nothing to see: keys, the network and anything that makes a key (Source, the data key, the secure
channel) work as before.
      127. (v3.3.81, T71a) open a program behind the shield (Deskoff, Npad) and another window; type into each in turn - the
letters go only to the window in front, all of them, not only the first. If the keys stop: tell Claude, it is
door_poll in kernel/New.kasm (three lines to take back).
      126. *A program started from the store (v3.3.22)*: Explorer - archive - "storetry" - F4; The store - programs - Enter on
storetry: it runs, sees an empty store top, "one step back: False"; the cabinet's Storetry then shows "@storetry/".
      125. *A program kept in the store (v3.3.21)*: Explorer - archive - type "storetry" - F4: "kept in the store as
programs/storetry (44 KB, SHA-256 ...)"; The store - programs: storetry, a program.
      124. *What the user hands a program (v3.3.20)*: on a stick of more than 4 GiB, `run storetry` in Deskoff, then Explorer -
"The store" - notes - Enter on first: Npad shows "Hello, store."; type, F2: "Kept in the store"; close, Enter on it again: the
edited text.
      123. *The handoff (v3.3.19)*: read docs/HANDOFF.md; its section 6 is the first message for the next session.
      122. *The relay network (v3.3.18)*: read docs/RELAY_NET.md - a design, nothing to run yet.
      121. *The keeper (v3.3.17)*: on a stick of more than 4 GiB, open Base and make a table, then `run storetry` in
Deskoff: "its sectors asked directly ... 0", the steps all True, and Base's drawer with ".from, people".
      120. *Base in the store (v3.3.16)*: on a stick of more than 4 GiB, open Base: its tables are where they were; Base says
"(the store, T154)" when listing them; `run storetry` in Deskoff shows Base's drawer with them and "copied N tables".
      119. *The store (v3.3.15)*: on a stick of more than 4 GiB, Deskoff `run storetry` - its lines must end with "not what was
written: 0"; run it twice: the second finds generation 4. With the data locked (`key make`), `key open` first; without
it Storetry says there is no store.
      118. *The store's form (v3.3.14)*: on the PC, `python pyton/test.py storedisk_example` - the two runs (Python and the
compiled program) must say the same; docs/STORE.md is the design to read and say yes or no to.
      117. *Zipper in the menu (v3.3.13)*: N > System programs - Zipper is there and opens; the Donate page still opens by its name.
      116. *The buttons (v3.3.12)*: any window - white, light green, orange-red, each a small bead lit from above. Say if
the colours or the volume should go further or back.
      115. *Explorer and a stick (v3.3.11)*: a stick or card in (any of FAT32, exFAT, NTFS), Explorer, the first row USB stick:
its folders and files; into a folder and back; the names in Cyrillic too.
      114. *The window buttons and the opening (v3.3.10)*: open a program - outlines grow from its middle; press the white,
green, red buttons - each darkens for a moment before it acts. Say whether it feels right or too slow.
      113. *Scripts with stars (v3.3.09)*: in the shell `echo a *version *echo b` - three in order, each said as [*N]; in Deskoff
the same, and a wrong word among them stops the rest; a text object with lines of commands run by `run NAME` in
Deskoff.
      112. *Doom (v3.3.08)*: arcades > Doom: the walls, the floor and the ceiling have their textures; walk (up, down) and turn
(left, right) - say how fast it draws on the Y520.
      111. *The taskbar, the light look, the login (v3.3.07)*: (a) the taskbar's right end: Wi-Fi, Bluetooth, sound, the battery
(its level inside; green with a bolt on the charger) and the bag - smooth. (b) Settings > Screen > Look: iOS day -
Files and the other programs light, their letters dark. (c) Windows have a soft shadow; move one - nothing left behind.
(d) With the administrator's password set (Setup), restart: the login screen - the time, your name, four tiles; Enter
asks the password in the kernel's window; a wrong one says so and asks again. Settings > Screen > Login screen:
Never turns it off.
      110. *Windows and the scale (v3.3.06)*: (a) Settings > Screen > Window buttons: Right, then Right, close outside - every
open window moves its three buttons at once, and a click on each still does what it did (white closes, green puts away,
red enlarges); Left puts them back. (b) Scale 150%, then leave the desk (the `>_` button) and type `desktop`: on the
Y520's 1920 x 1080 everything is half again as large; try Smooth and Sharp; Setup > This machine says the screen is
1280 x 720. Say which looks best, and whether the mouse lands where it should. 100% puts it back. (c) Files pulled by its
lower right corner: a blue outline follows the mouse.
      109. *The cabinet's second stretch (v3.3.05)*: a stick made anew. It must start as before (BIOS and UEFI); `sentinel` all
genuine; the map of the disk whole ("[map] whole" in the start's lines, or no complaint).
      108. *The new core (v3.3.04)*: start from the stick (BIOS, and UEFI if the Y520 starts so): the start's lines must say
"[ext] core 4752 bytes, extension ... SHA-256 ok" (or "Kernel: core 4752 bytes + extension ... (SHA-256 verified)") and
the Sentinel "all genuine"; then the desk, a program, the shell's `colors matrix` / `colors classic`, `cores`, `autotest`.
Anything that worked in v3.3.03 and does not now: say which.
      107. *The new look (v3.3.00)*: start the desk. The window frames dark grey, their buttons white, green, red; the titles and the
names under the icons in a smooth, proportional face; the text inside the programs smooth (the same places as before).
Settings > Screen: try iOS day (the frames light), then Letters: Classic and Smooth. Photograph the desk with a program
open - and say what is too small, too thin, or out of place.
      106. *apitest (v3.2.35)*: open Apitest from the desk (or type `apitest` in the shell). Each line says a function, what it
gave and ok / FAIL; the last line counts them. Photograph the window, or send the serial log's `apitest:` lines (QEMU).
Every FAIL is a place of docs/API.md that does not do what it says.
      105. *NinuxOS on the real telephone (v3.2.29)*: on the telephone - USB debugging on (Settings - Applications -
Development), USB as MSC mode, Zadig puts WinUSB on its ADB interface (the one whose USB ID ends 615D, Interface 1).
`python tools/adb.py devices` (says R800i, 2.3.4, uid 2000 shell), then `python tools/adb.py carry` - pushes NinuxOS to
/data/local/tmp/ninux and runs it; the telephone prints its screen's size and "drawn", and NINUXOS/CARRY flashes on the
screen before Android draws back. Nothing of the telephone is changed.
      104. *NinuxOS on the Xperia PLAY (v3.2.28)*: 1. The telephone off; hold the Search key (the magnifying glass) and put
the cable in - the light turns blue (fastboot). 2. Run phone/zadig-2.9.exe: Options - List All Devices; choose the
telephone ("S1Boot Fastboot" or USB ID 0FCE 0DDE), WinUSB, Install Driver. 3. `python tools/fastboot.py devices`, then
`python tools/fastboot.py boot build/carry/ninux_play.elf` (if refused: ninux_play.img). To be seen: the dark blue
screen with NINUXOS and CARRY. Nothing is written to the telephone; out of it: the battery out.
      103. *The mobile version on the Xperia PLAY (v3.2.27)*: 1. Sony's kernel of the telephone's firmware (R800i,
4.0.2.A.0.84: kernel.sin from its FTF, or a boot.img you trust): `python tools/carry.py kernel kernel.sin build/carry/play.zImage`.
2. `python tools/carry.py bootimg build/carry/play.zImage build/carry/armlinux/ninux_arm build/carry/ninux_play`.
3. The telephone off, into fastboot (the key held while the cable goes in - the light turns blue), then
`fastboot -i 0x0fce boot build/carry/ninux_play.elf` (if refused: the .img). Nothing is written to the telephone; out of
it: take the battery out. To be seen: the dark blue screen with NINUXOS and CARRY.
      102. *A strain (v3.2.26)*: on the PC `python tools/vdna.py strain OLD.img NEW.img s1.txt`; the file onto a stick; in NinuxOS
`files get s1.txt` (as the object s1), `strain s1`, restart, `strain`. The start must then say all objects genuine.
      101. Nothing in the system yet.
      100. Nothing in the system yet: `python tools/vdna.py prove OLD.img NEW.img` on the PC.
      99. *Readme and the dropdown (v3.2.23)*: a click on Readme on the desk - Npad shows it. In Npad the age at the right is a
dropdown: a click opens the list, a click chooses.
      98. Nothing to see; after the next `update` fewer objects are written - only the ones that changed.
      97. *The curtain (v3.2.21)*: at the middle of the top edge a thin grip - the mouse on it lights it; a click slides the
curtain down; the time and the date there go on while it is down.
      96. *help (v3.2.20)*: in the shell `help` - every word in columns; `help format`, `help files`. *The taskbar*: at the right,
past the clock, B opens the bags; drag a desk icon onto B (or onto the open bags): it leaves the desk and sits in a slot;
rest the mouse on it - its name and META; click - it starts; right button - back on the desk. Wi-Fi and Bluetooth icons
are bright when the Y520's cards answer on the PCI bus.
      95. Nothing new to see; Base with a big table saves and opens faster.
      94. Nothing new to see: every program must look exactly as before; change the look in Settings - the open programs follow it.
      93. *Base page (v3.2.17)*: Base > make a table > P: in Pages press Tables, type the table's name + Enter + Show the table,
type a line of SQL + Enter + Ask - each answer shows at once in the box below, line under line.
      92. On the Y520: the taskbar's `< 1/1 >` (or however many desktops) must show whole, with the battery icon right after
it. Pull the curtain down (the top edge of the screen): two more badges, Wi-Fi and Bluetooth - bright if the
Y520's own card answers on the PCI bus. Bluetooth is likely still dim even if the Y520 has it (it is probably
behind USB, not PCI) - say what you see either way.
      91. On the Y520 (which has a real battery): look at the lower right of the taskbar - a small battery icon beside the
per cent, filled about that far, green normally and red under 15%.
      90. Nothing new to try: this is the same disk.img as v3.2.12-13, checked in QEMU here, not changed.
      89. Nothing to try: no code changed, only TODO.md and docs/PARADIGM.md.
      88. *Libtry (v3.2.12)*: archive > Libtry - the first line must say "wordkit linked in N ticks: adder, count_words, shout,
total", then HELLO!, a 3 b 2 c 1, 43, 15. "no library object wordkit" means the object was not found or not linked.
      87. *Notifier (v3.2.11)*: play a game of Sudoku or Chess to its end (or make a table in Base): the notice must still come
at the upper right; then archive > Notifier lists the notices.
      86. *Interfacer > Pages (v3.2.10)*: make a page in Interfacer with a field and a button whose DOES is e.g. base.ask, Save,
Show: Pages shows it; type, press the button: the answer comes at once.
      85. *Pages with the theme (v3.2.09)*: Base > P - the buttons and fields of the page are the glass elements of the theme.
Change the look in Settings and open the page again: they follow it.
      84. *Pages (v3.2.08, not run anywhere yet)*: open Base with a table, press **P**: Pages shows the page of Base. Type a table's
name in the upper field, then click **Show the table** (or Tab to it and Enter): the rows must appear at once, with no
See. Then a line of SQL in the lower field and **Ask**. Also open **Pages** from the desk: it lists the pages of the cabinet.
Photograph whatever looks wrong.
      83. *Base is the engine (v3.2.07)*: open Base with a table (people), then the drawer **archive** > **Basetry**: press **1**
(by the relay) and **2** (by the cabinet): both show the rows; Base's bottom line says it answered another program.
      82. *Base as a page (v3.2.06)*: open Base, make or open a table, press **P**: NET shows the page. **Tables**, then **See**:
the tables. Type a table's name in the upper field, **Enter**, **Show the table**, **See**. Type a line of SQL in the
lower field, **Enter**, **Ask**, **See**. Say whether anything asks for a password (it must not).
      81. *Benchmarks (v3.2.05)*: open **Benchmarks** on the desk, press **A** (all; the disk part writes 16 MB where nothing
lies and puts back what stood there) and wait; photograph the table. Press A two or three more times: the averages.
Then **4** (your own bench) and **5** (Vatman, T shows its text). Run it from the stick and, if you can, from the
installed disk: say which is which. The same words work in the shell: `benchmark cpu`, `benchmark memory`, `benchmark disk`.
      80. *Photon `7 lit` (v3.2.04)*: start Photon (`sgpu photon` or its icon), press **7**: the bodies take coloured light
from the sides, the bar says `7 lit NNdB` - how many dB the kept light is from the truth (40 and above: no True Frame
needed). Compare the pictures a second with 7 off and on; then **5** (the floor as points: it is lit too). Say what
the bar shows and whether the light looks right.
      79. *A page and a socket (v3.2.03)*: Base, a table, key P: the page in NET; type `select * from people`, Enter, click Ask, click Show - the answer. In Interfacer: a Field, a Button whose "what it DOES" is `base.ask`; Save; Code - the script has `keep()` written.
      78. *`format` (v3.2.02)* - from the stick: `format` (which number is which disk), `maint`, `format N GO`, `install N ERASE`, switch off, start from that disk. It ERASES that disk.
      77. *The database's sums (v3.2.01)*: after a table was saved in Base, the start says `Database: N tables whole by their sums.` Tables of before say `of before v3.2.01` until they are saved again.
      76. *Closed (v3.2.00)*: `view calc/source`, `view todo` - "no object"; the same texts in Source (the desk), with the passphrase.
      75. *The whole disk (v3.1.99)* - on a disk that may be written over: start from the disk, plug the new stick, `usb on`, `maint`, `update GO`, `restart`; again `usb on`, `maint`, `update GO` - now it says `The rest of the disk` and four lines `- written`; `restart`: `Map of the disk: boot kernel uefi texts - whole`, both `Source:` lines whole. And: save a small text in Npad, restart, open it again - it must be there (the fault of sector 485).
      74. *The map of the disk (v3.1.98)*: the start says `Map of the disk: boot kernel uefi texts - whole, 4 stretches by the signed map.` In the shell: `view diskmap` - the map itself.
      73. *The source in the build (v3.1.97)*: the start says two lines `Source: ...` (the texts in the build; the whole container of the stick). On the desk: **Source** (the padlock) - the line of build/key/archive.pass, Enter: the list of every text of the project; type a name, Enter: the file as text; Tab: its sum. Tab in the list: the whole container of the stick.
      72. *The source on the stick (v3.1.96)* - write the stick anew with Puffus. (a) The start: a line `Source: the locked container of this disk, N MB, is being checked ......... whole (N s).` - how many seconds? (b) Start menu > System programs > **Source**: type the line of build/key/archive.pass, Enter (some seconds); the list; type `New.kasm`, Enter; down / right; Tab - WHOLE. A wrong passphrase must show nothing. docs/TEST_NOW.md, the last part.
      71. Interfacer: name the page, add a Title, a Field (Tab: its name), a Button (Tab, Tab: what it does), a Text; Save; Show. Code: in Studio write the lines under `def ...():`; F2, the name, Enter; F5.
      70. docs/TEST_NOW.md, part 5: open Studio, Interfacer, Mail, Device, PyNamp, Calc ... - glass buttons and fields, frames with a bright rim; change the look in Settings while one is open.
      69. docs/TEST_3190.md - the whole list.
      68. Start menu > System programs > Theme: the look that is on, every element; click and drag them. T (or the start menu > Settings) > Screen > Night: Theme, the taskbar and the pages change by themselves; Day; Glass again. Open Base or Files and change the look while they are open.
      67. Start the system: the taskbar at the bottom is glass over the wallpaper. Open a program: its chip is blue while it has the keys. Open Settings or the page guide: the theme's colours.
      66. In the shell: `view glass` - the theme's numbers; `view gl_button` - an element with its parts. On the other machine: docs/theme_glass.png.
      65. Base, open a table, press P: Base as a page in NET. (The answer does not yet take the typed statement: Ask says "nothing was kept".)
      64. Photon (or `sgpu photon`): press 6 - the same scene, the bar says `6 half on`, the fps goes up; 6 again: as it was. Every other switch works with it.
      63. Photon (or `sgpu photon`): the picture and the five switches as always. 6: rays by the cores. 7: by the chip - on the Y520 it should draw, and the fps on the bar says how fast. 8: kept. 9: veil. 0: the points again. q ends.
      62. Photon on the desk is the old one again. PhotonLab is in the drawer `planned`.
      61. Photon (the icon with three circles): 2 is what opens - note the pictures a second. Press 3: the chip (on the Y520 it should draw and say far more a second; if it says "no such chip" or the picture is wrong, a photo). 4: kept pictures. 5: layers. 1: PyTon alone, slow. Arrows move a sphere. Then, in the shell, `chips picture` once more - its road was touched.
      60. Chess (or Sudoku, Solitaire, Auth, QR): a double click on the bar makes it whole, the board in the middle; play a move; another double click puts it back.
      59. Base, R: the line says "my box opens: 2, another's: 0" - the first is a text Base took from its own box, the second one it was not let take.
      58. Base: open a table, press R (Based starts; the line says "through the relay of the kernel"), Q and a statement - the window of Based counts it. R again: through the cabinet. R again: Base itself. Say which feels faster.
      57. Base behaves as before (it now asks the library). Nothing new to see; the gain is for programs to come.
      56. Base, Q: `select now(), current_date + 30`; `create sequence tickets start 100`, `create table log (ticket integer default nextval('tickets'), day date default current_date, what text)`, `insert into log (what) values ('first') returning *`.
      55. Base, Q: `create table cars (plate text, owner integer references owners)`, `insert into cars (plate, owner) values ('X', 99)` - refused; a DELETE in owners of a row a car points at - refused.
      54. Base, Q: `create table goods (code text primary key, name text not null, price integer default 10 check (price > 0))`, `insert into goods (code, name) values ('a', 'apple') returning *`, `insert into goods (code, name, price) values ('c', 'cake', 0)` - refused, the whole message is read.
      53. Base, Q: `copy people to peoplecsv` (then look at the text peoplecsv), `create table guests (name text, town text, age integer)`, `copy guests from peoplecsv`.
      52. Base: a double click on its bar makes it whole (more rows, wider columns); another puts it back.
      51. Base, Q: `create view grown as select upper(name) as who, age from people where age between 18 and 99`, then `select * from grown order by 2`; restart and ask again.
      50. Base: open a table (or make one), change something, restart, open it again: the line under the table says "in the database's place: N of its 32768 sectors are taken". Q: `select a.x, b.y from a, b` works now.
      49. *Base, an index (v3.1.63)*: with the tables `folk` and `towns` of before, Q: explain select folk.name, towns.land from
folk join towns on folk.town = towns.name - "Seq Scan" twice; then Q: create unique index on towns (name) - and the
same explain says "Index Scan"; then try to insert a town that is there already.
      48. *Base, two tables (v3.1.62)*: make `towns` (name land) and `folk` (name town age), fill them with A or with insert,
then Q: select folk.name, towns.land from folk join towns on folk.town = towns.name - and: select town, count(*)
from folk group by town.
      47. *Base and SQL (v3.1.61)*: open Base, a table (people), then Q and a line, for example: insert into people (name, town,
age) values ('Maria', 'Sofia', 34) - then Q: select * from people where age > 30. Try begin, delete from people,
rollback.
      46. *The A35 (v3.1.60)*: start the machine anew; the cable in, `usb on`, tethering ON on the phone, a few seconds, `mnt`,
`net on`. An address should come now. Then `net`, `ping` the gateway it shows, and `ping 8.8.8.8` if the phone has
the internet.
      45. *The A35 (v3.1.59)*: as before - `usb on`, tethering ON, `mnt`, `net on` - then `tether`, and photograph its lines
"the pipe towards us ...", "sendings the phone took ...", "what the controller keeps for them ...".
      44. *The A35 (v3.1.58)*: start the machine anew. The cable in, `usb on`, tethering ON on the phone, a few seconds, `mnt`,
then `net on` (up to fifteen seconds), `net`, `ping` the gateway `net` shows, `ping 8.8.8.8` (if the phone has the
internet), `tether`. Photograph the screen at the end.
      43. *The A35 (v3.1.57)*: the cable in, `usb on`, tethering ON on the phone, wait a few seconds, `mnt`, then `tether` -
and photograph what it shows: the line "maker:number" and all the lines "interface ..." under it.
      42. *The A35 once more (v3.1.56)*: 1. the cable in, then `usb on`. 2. On the phone: is "USB tethering" no longer grey?
Switch it on (the phone needs mobile data or Wi-Fi of its own for the internet). 3. `mnt` - it should say "a phone
sharing its network". 4. `net on` - an address should come. 5. `net` (the gateway it shows is the phone), `ping`
that gateway, then `ping 8.8.8.8`. 6. `tether`. Photograph the screen at the end, whatever it says.
      41. *The A35 again (v3.1.55)*: `usb on`, `net on` (it may take up to fifteen seconds now). If an address comes: `ping
8.8.8.8`. If it says "No DHCP answer" again: `net`, then `tether`, and photograph the screen; then `net ip
192.168.42.100 255.255.255.0 192.168.42.129` and `ping 192.168.42.129`, and photograph that too.
      40. *The Samsung A35 on the Y520 (v3.1.51)*: the cable in; on the phone Settings - Connections - Mobile Hotspot and
Tethering - USB tethering ON. Then: `usb on` (does it say "a phone sharing its network"?), `net on` (does it say
"Network: through the phone" and an address?), `ping 8.8.8.8`. Whatever it says: then `tether`, and photograph the
whole screen.
      39. *v3.1.50 on the Y520*: it must start into the desk as always (WP is on now - if it stops at the start with a red
screen, photograph it, then start again and press ESC in the first second: that way starts without the guards).
In the shell `switches` says what is on. The bar: a small crossed battery left of the clock. Base: follow the five
lines on its first screen.
      38. *`switches` on the Y520 (v3.1.49)*: `switches` (photograph it: which the processor has), then `switches on`, then use
the system as usual - `vatman`, `chips picture`, the desk, a program or two. If everything works, say so: the next
version turns them on at every start. If a red screen comes: photograph it; a restart puts everything back.
      37. *A notice (v3.1.46)*: open Base, type a new name and its columns - "Base: the table ... was made" must stand at the
upper right of the desk for five seconds. On the laptop itself: is the battery's per cent in the bar, left of the
clock?
      36. *Base (v3.1.45)*: open Base, type a name, then the columns (for example: name town age), then A and a value for each
column a few times; S sorts by the column under the mark; close it and open it again - the table must be there.
      35. *QR (v3.1.43)*: open QR on the desk, type a line, Enter, and point a phone's camera at the square: it must read the
line back. (Or try the phone first on docs/pictures/qr_check.png on the other machine.)
      34. *Solitaire and Chess on the desk (v3.1.42)*: open each. Solitaire: click the pack, click a card and then a pile; N.
Chess: click a white piece, then a marked square; the machine answers in a second or two.
      33. *Sudoku and Auth on the desk (v3.1.41)*: open each from its icon. Sudoku: arrows, digits, N. Auth: A, a name, Enter, a
secret from any service that offers an authenticator app, Enter - and set [ ] to the hours your clock is ahead of
UTC (3 in Bulgaria in summer, 2 in winter); the digits must be the ones the phone shows.
      32. *`chips picture` on the Y520 (v3.1.40)*: watch whether the spheres still tear; let it run the 30 seconds (or ESC) and
photograph the lines at the top: pictures, pictures a second, how many were put on the screen, the three times and
the three lines about the outputs.
      31. *On the Y520 (v3.1.39)*: `chips circuit`, then `chips picture` (it runs 20 seconds - press ESC after a few), then `chips
circuit` again: the two suits must change places without a complaint. Photograph what `chips picture` says above
the picture: pictures a second and the three times (setting up, the chip, the copy).
      30. *`chips picture` on the Y520 (v3.1.38)*: the three spheres should move in the middle of the screen for 5 seconds, as
with `shapes`; then photograph the line it says (pictures a second). Then `shapes`, and its line too - the two side
by side are the measure. If the picture is wrong or it says a picture was not finished: photograph that.
      29. *`chips units` on the Y520 (v3.1.37)*: photograph all of it - eleven lines, each ending "right" or "NOT RIGHT". If it
stops or the last lines are missing, photograph what there is: the lines that did come say how far the units got.
      28. *`autotest` on the Y520, started from the stick (v3.1.36)*: type `autotest`, wait until it says "It is kept as the
object `report`" (about half a minute; photograph only if it says it could NOT be kept). Then the stick into the
other machine and, in an Administrator's console in NinuxOS_v3: `powershell Get-Disk` for the stick's number N,
`python tools\report.py --disk N`. From then on a report instead of photographs. (`chips sixteen`: seen, right,
2.4 times - 12 October 2026.)
      27. *`chips sixteen` on the Y520 (v3.1.35)*: photograph its last six lines. Wanted: "Right: 262144 of 262144" and a time
to set beside 4673 thousand. (`chips circuit` with 168 threads and the suit k_chips: seen, right - 12 October 2026.)
      26. *The stick written anew - the start must say v3.1.34*. Then `chips circuit`: its lines must say "up to 168 at once (it
was 64: 5002 thousand ticks then)" - photograph the last five. If the start says an older number, the stick still
carries the old build. Then `floors` and `vatman` once, to see k_words still works beside the new suit.
      25. *`chips circuit` with 168 threads at once (v3.1.33)*: photograph its last five lines. The chip's time stood at 5002
thousand with 64. *And the word `mem`*: photograph its list of memory (the lines below 0x100000 matter) - it decides
where a suit for the chip may stand. (`chips circuit`: seen, right, 4.8 times - 12 October 2026.)
      24. *`chips circuit` on the Y520 (v3.1.32)*: photograph all of it. Wanted: "Right: 262144 of 262144", the two times
and "THE CIRCUIT RAN ON THE EXECUTION UNITS AND GAVE WHAT THE PROCESSOR GIVES". (`chips time`: seen, right, 11.4
times the processor's time - 12 October 2026.)
      23. *`chips time` on the Y520 (v3.1.31)*: photograph all of it (it may take three seconds). Wanted: "Right: 262144 of
262144", the two times, "the chip took N times the processor's time" and the line in capitals. (`chips xor`: seen,
1024 of 1024 - 12 October 2026.)
      22. *`chips xor` on the Y520 (v3.1.30)*: photograph all of it. Wanted: "Right: 1024 of 1024" and the line in capitals.
(`chips ring`, `chips kernel`, `chips memory`: seen, all three right - 12 October 2026.)
      21. *`chips memory` on the Y520 (v3.1.29)*: after `chips ring` and `chips kernel` (both still to be photographed),
`chips memory`: photograph all of it. Wanted at the end: `as letters: "The units of the chip wrote this"` and the
line in capitals. If `chips kernel` did not say its line in capitals, say so and do not mind this one.
      20. *`chips kernel` on the Y520 (v3.1.28)*: first `chips ring` (it must still end with "THE CHIP CARRIED OUT A BATCH OF
OURS" - photograph it, it was never seen), then `chips kernel`: photograph all of it - the seven numbers, the mark
(wanted 0x4B45524E) and the last line.
      19. *Npad's reader by letters (v3.1.27)*: the icon Npad on the desk; a text; mark it or put the cursor at its start;
Read (F5): single big letters at one place, one after another, with a short blank between words. Up / down for the
pace. Say which pace reads well and whether the blank between words is too long or too short.
      18. *The double click (v3.1.26)*: Npad or Files - two quick clicks on the bar: the window fills the screen above the
taskbar; two more: back as it was. Other programs' windows do not answer to it yet.
      17. *The disk that the update spoilt (v3.1.25)*: write the stick anew; start from the DISK with the stick in; `usb on`,
`maint`, `update GO`; restart from the disk; again `maint`, `update GO` (now it must say acpi, desk2, files "changed -
written"); restart: the Sentinel's line at the start must say "all genuine", and the desk must start.
      16. *From the stick (v3.1.24)*: (a) the desk must start again, as before; if it does not, write down exactly what
the screen says. (b) Then, from the shell: `floors on`, start the desk (the Windows key twice), work a little, back to
the shell, `floors` - photograph it: "Reached into from above: N times; the last time at ... by the instruction at
...". (c) The mouse: if it does not move, `usb on` in the shell - say whether that brings it back.
      15. *Npad by its corner (v3.1.23)*: hold the small square in Npad's lower right corner, move, let go - longer or
shorter lines, more or fewer of them; Read still shows its word in the middle.
      14. *On the Y520 (v3.1.22)*: `shapes` - how many pictures a second now (it was 33.8 on one core); `vatman` - the new
part "A circuit that remembers" with two numbers and "it counted right".
      13. *The floors on the Y520 (v3.1.21)*: (a) is the desk entered now, and do programs run? (b) `floors` after a minute
on the desk: how many times was the table of segments found changed, and between which two addresses do the floors
lie; (c) if a red screen comes at any time: photograph it - CR2 and RIP are what is wanted; (d) `floors test` gives a
red screen now (loud); after `floors quiet` it puts the machine out.
      12. *`chips ring` on the Y520 (v3.1.20)*: as before up to "THE CHIP CARRIED OUT A COMMAND OF OURS"; then the new lines -
wanted: the register 0x56415421, the mark 0x444F4E45, and "THE CHIP CARRIED OUT A BATCH OF OURS". Photograph it.
      11. *Doom through its own picture (v3.1.19)*: the icon Doom - the first room, finer than before (320 x 200); every
arrow key redraws it. Say how fast a step is drawn now.
      10. *Floors on the Y520 (v3.1.18)*: (a) everything starts and runs as before; (b) `floors`: the text and a number of
looks that grows by about one a second; (c) **`floors test`: the machine must go out** within two seconds, with
nothing on the screen - start it again after. If instead a line "THE CELLAR WAS REACHED" comes, or a red screen, say so.
      9. *On the Y520 (v3.1.17)*: (a) the line of the Sentinel at the start: "all genuine", no red; (b) `mem`: about 16 GB
usable, not 2292 MB; (c) Photon from the desk: it runs, no red screen; (d) the icon Socials is on the desk again; (e)
`calc` typed in the shell starts the calculator; (f) the icons of the desk stand in another order than before (the
top of the cabinet was put in order): that is expected.
      8. *Doom (v3.1.16)*: the icon Doom on the desk. Wanted: a window with the first room of E1M1 - pillars, a blue floor,
a window to the sky on the right - in plain colours; the arrows walk and turn (through walls too, for now); Tab: the
map from above. Say how long a step takes to be drawn, and whether parts of the picture are missing (if the system
drops drawings when there are too many, strips will be missing).
      7. *Npad (v3.1.15)*: System programs -> Npad. It must do all Notepad did (write, mark with Shift + arrows, save,
open). Then: open or paste a text, press **Read** (or F5): the words come one by one, big, in the middle, one letter red
and always at the same place; names and long words stay longer, and a name that came a few times goes faster; Space
stops; up / down change the pace; left / right jump ten words; ESC gives the text back with the cursor where it stopped.
Say what pace feels right and whether the slowing is too much or too little.
      6. *`sentinel` (v3.1.14)*: it now lists only what is CHANGED or MISSING - about ten lines; photograph them.
      5. *`work` with programs (v3.1.13)*: start two or three programs on the desk, leave the desk for the shell (ESC), type
`work`: at the end a list - "the desk" and each program by its name with its million cycles; a program that worked
more has more. And before that: every program still starts and runs as before (the counting sits in every turn).
      4. *`shapes` on the Y520 (v3.1.12)*: five seconds of three round bodies in the middle of the screen that flow into one
another and apart, lit from the upper left, coloured blue-green-violet; then a line with the pictures a second. The
text of the shell under the picture is drawn over: that is expected.
      3. *`chips ring` on the Y520 (v3.1.11)*: photograph all it says. Wanted: "the first place reads back" a number ending
in 1; "the table works"; then the ring's four numbers, the errors, what stands in our third page, and the last line -
"THE CHIP CARRIED OUT A COMMAND OF OURS" or "not carried out". Then `chips` once more: the picture must still be 1366 x
768 and the screen as it was.
      2. *Vatman on the Y520 (v3.1.10)*: `vatman` again (now about 25 seconds). New: "(N cores run)" - N should be 4; the
rows of 1 MB and 16 MB have a fourth number, "cut among the cores"; then two lines, fractions and points, each ending
in "right". If the machine stops where the cores come in, say so (`cores` in the shell says how they are set).
      1. *The start*: `Starting the desk (ESC: the shell) ...` is said, a second passes, Desk2 comes up by itself.
      2. Started again, ESC pressed in that second: `Staying in the shell...` and the prompt.
      3. In the shell the Windows key pressed twice quickly: the desk. Pressed once: nothing, and no strange letter on the line.
      4. Leaving the desk from its menu: the shell; then `desktop` typed: the old desk still starts.
      5. "All at once: 4" and "9" in the menus of Desk2: no stripes (seen once already); ESC makes the screen whole.
      6. Studio and Interfacer moved about quickly: no bands missing (seen once already). And the rest of the desk: menus open and close cleanly, a window closed leaves no trace, the mouse leaves no trail, programs that draw all the time (Chronos, Layers) are whole.
      7. With the desk left while a program still runs, then started again: the kept windows are there and are drawn.
      8. *Languages (v3.0.97)*: in the shell `language es` - it answers `El idioma del sistema: es`. Then the desk: the menu of Desk2 says `Ajustes`, `Consola`, `Ordenar los iconos`, `Todo a la vez: 4`; Widgets says `Miércoles`, Phone `Teléfono` - **are the accented letters right** (á é í ó ú ñ ¿ ¡)? `language ru`: `Настройки`, `Консоль`, the days in Russian. `language en`: English again. Whatever is not translated stays English - that is as meant. To be told: where a longer word runs out of its button or over its neighbour, and anything that looks broken.
      9. Built with `python tools/build_disk.py --language es`: the system comes up in Spanish by itself (`Iniciando el escritorio (ESC: la consola) ...`).
      10. *The way back (v3.0.98)*: `language ru`, then **Alt + E** in the shell - `language` says `en`. `language es`, into the desk, Alt + E there: the menus are English again. `language es` again, the menu of the desk: the line **English** (it stays English whatever the language) - chosen, everything is English. In the shell the word `english` does the same. Built with `--language es`: the first line said at the start is `Alt + E: English.`
      11. *NET (v3.0.99) - on one machine first*: the icon **Dock** on the desk opens a window with four lists. N: the network on (what it says stands at the bottom). S, then the name of a page or a text of the cabinet, Enter: it appears under *Here*. U takes it out. A, then `mira 192.168.1.20`, Enter: it appears under *Machines* and is still there after the Dock is closed and opened. ESC closes. **If the desk freezes or the machine restarts when the Dock is opened, say so - the way a program asks the shell is new.**
      11a. `language es` once more: the languages now lie in the drawer `project`, not at the top of the cabinet - it must still answer `El idioma del sistema: es`.
      18. *The bar (v3.1.09)*: where a part of an object was asked for with a slash, the same with a bar gives the same (`NAME|script`); the slash still works; every program still starts and every object is still found (the search of the cabinet was touched: if anything at all is "not found" that was there before, say so at once); saving or renaming with a `|` in the new name is refused.
      17. *On the Y520 (v3.1.08)*: `vatman` in the shell (it takes about fifteen seconds; nothing moves meanwhile). Write down or photograph all of it: the two numbers of million ticks, "times faster", the sums and carries (must be 6 and 8), and the three lines of rows with MB/s - each must end in "right". If the machine stops at the rows, say at which line.
      16. *On the Y520 (v3.1.07)*: (a) `work` and `chips` still answer (they live in the new suit k_words now: if either says "Kernel suit missing" or "refused", say so); (b) `chips`: write down the new lines - the picture's size must be the screen's (1920 x 1080), and the seven numbers after it; (c) `chips wake`: "the render part is awake" and four numbers, or "did not answer"; the screen must stay as it was; (d) `suits` (the list of kernel suits) shows seven.
      15. *On the Y520 (v3.1.06)* - these read the real processor and bus, QEMU shows nothing of them: (a) the system starts (if it does not, say so: `work_start` is new at the start); (b) after a few minutes `work` in the shell: joules, Wh and watts that look like a laptop's processor (a few to some tens of watts), MHz near what the processor runs at, instructions; again a minute later: every number larger; (c) `chips`: write down all it says - the two chips, their numbers, the generation, the addresses; (d) `parts` and `acpi devices` say what they said before they were moved into the suit.
      14. *T07, T06, T05, T04 (v3.1.02)*: (a) with three windows open, **Alt + Tab** several times: each comes to the front in turn and takes the keys; a window put away (the middle button of its bar) comes back by it. (b) A window moved near the left, right or top edge, near the taskbar, or near another window's side **jumps to it** when about 12 dots away, and can be pulled off again. (c) **Files**: a small square in its lower right corner; hold it, move the mouse, let go - the window has the new size, with more or fewer rows; the arrows, a click on a row and Enter still work; smaller than 320 x 240 it does not go. Another program's corner does nothing. (d) An **icon** of the desk held and moved goes with the mouse and stays where it is let go; a short click still opens it; moving the icon over other icons leaves no marks behind.
      13. *T23 (v3.1.01)*: calc, chronos, notepad, paint and copycat are no longer on the desk; the menu of the taskbar (its left end) has **System programs** as its first line - it shows the drawer `system` with them in it; each starts from there; `back` leads to the desk. `calc` typed in the shell still starts. hello, greet, probe, tasktest and coretest are in the drawer `archive`.
      12. *With two machines on one network* (on each: Dock, N, then V): on one, S a page; on the other, A the first one's address, Tab to *Machines*, Enter: the page's name appears under *There*. Tab, Enter: it is fetched (the bottom line says `Received, checked ...`). L: a link-icon `l_NAME` appears on the desk; opened, the Dock comes up and fetches the thing again.

**The whole list, step by step, is `docs/TESTS.md`.** Nothing built since v2.9.59 has run on a
machine; part C of that list (the start) decides whether the signing is right.

1. **Does a program made on the PC get into the system?** Copy the objects of `test/try`
   (pyhello, pycalc, pychronos, pynotepad, pybags) onto a FAT32 stick. In NinuxOS: `usb on`, `mnt`, `files`,
   `files get pyhello.asmo` (try also the short name the stick shows), then `ls`, `meta pyhello`,
   `run pyhello`, `run pyhello numbers`; for pycalc: start it from the desktop.
   Write down every answer of the system - each one says what the build must do.
   Expected problems: the identity in the header is 0; the system may want another ending or
   refuse a file that is already an object.
2. **Puffus:** close the one that is open, run `tools\puffus\make_puffus.cmd`, write a stick,
   start a PC from it. Then `python tools/source_container.py check \\.\PhysicalDriveN`.
3. `python pyton/test.py` - after the last change (prelude.py got its own names) the two
   examples were only assembled, not run.

## The order of work

Sorted on 10 October 2026: what matters most, gives something that works, and is the least work
comes first, so that most gets done in one go. S = hours, M = days, L = weeks, XL = more.
"kernel" = needs a changed kernel, and that waits for step 1. The parts below hold the details.

**Step 1 - the gate (the owner, `docs/TESTS.md`)**

| # | what | size |
|---|---|---|
| 1 | Parts C-G: does v3.0.10 start, are the seals right, are `pyhello` and `pycalc` there | S |
| 2 | Part I: one `nop` in the kernel - may code be added to it | S |

**Step 2 - no kernel needed: can be written now**

| # | what | size | why here |
|---|---|---|---|
| 3 | **[written, v3.0.11]** The boot sector no longer looks like a FAT12 diskette (Windows eats the stick) | S | critical, one small file we have as source |
| 4 | **[written, v3.0.11]** The build: added objects get lines in the Sentinel's list; an object or suit of another size; `objects/*.asmo.kasm` assembled into the image | M | without it nothing new is "genuine" |
| 5 | **[written, v3.0.11]** `tools/make_font.py` again (a .ttf -> the object `font`), Exo for the shell | M | the fonts are back; needed for Greek and for other sizes |
| 6 | **[done: read]** How a page finds its PyTon script and what it may call - read it from NET | S | opens the next four |
| 7 | **[v3.0.30, in Desk2: a click at the top edge brings the curtain down (tiles, what the machine is); the page stays for the rest]** **[the page is written; the pull from the top edge waits for 22]** Settings as a curtain pulled down from the top of the screen (a page: HTML + CSS + PyTon): screen, wallpaper, themes, sound, network | M | pages are source we have |
| 8 | **[written as a program (Files); as a page after 22]** A file manager that explains itself (a page / ASMO object) | M | |
| 9 | **[v3.0.30, in Desk2: a click on a bag shows what is inside in a panel over the desk]** **[v3.0.27: the icon and the panel show the things' own pictures]** **[written anew, v3.0.11; small pictures wait for 11, the tie to a drawer for the kernel]** Bags as it was meant: folders on the desktop like on a phone - a small icon that shows what is inside, a click opens it; a home for clutter in the bottom right corner | M | Bags has a source; today it only faults |
| 10 | **[v3.0.29: "Data dump" is in the context menu of Desk2]** **[written: the key D in Files; in the context menu after 22]** `data dump` in the context menu: the DATA out of an object, kept as a thing of its own | S-M | the context menu is a page |
| 11 | **[written, v3.0.13: all 20 compile and assemble; none has run]** The last functions for py2asm: images, a sound object, the network -> Paint, Nest, PyNamp, Ask compile | M | 16 of 20 programs compile today |
| 12 | **[ready: `build_disk.py --compare` puts them in a drawer `compare` as pyNAME; the owner compares]** The 20 programs compiled by the new py2asm, each beside the old one on the screen | M | proves py2asm in the system |
| 13 | **[written, v3.0.11]** At most 5 users | S | if it is a check in a program or a page; kernel if in `user` |

**Step 3 - the kernel, once step 1 has passed**

| # | what | size |
|---|---|---|
| 14 | **[done: v3.0.16 and `tasks` in v3.0.19, seen in QEMU]** Programs live on: leaving the desktop closes nothing; `tasks`; then `kill` means something | L |
| 15 | **[v3.0.35: the loader reads the copy when the table is damaged, and every writer of the table writes the copy - both seen in QEMU; a second copy of the kernel and whole-or-nothing writes of objects are not done]** A second copy of the table of the cabinet and of the kernel; writes whole or not at all | M |
| 16 | **[written and seen in QEMU, v3.0.25: saves go to a pool of 32 MB outside the cabinet; `backup`, `backup get N`, `backup clear`]** The silent backup of the user and its pool, with a manager of the pool's space | M-L |
| 17 | **[v3.0.35: a program the Sentinel does not know is refused power, the extension's services, closing and typing into other programs; the keyboard on the screen, v3.0.23; a relay object between two programs is not written]** A desktop program is handed only what it needs; relays for the rest (the keyboard on the screen for the shell is one) | L |
| 18 | **[`cores solo` / `bench` explained and changed, v3.0.21; "all cores for programs" is `cores all`, to be tried on the real machine]** `cores solo`, `bench`, all cores for programs | M |
| 19 | **[done, v3.0.20: tried on Windows and once in QEMU]** Memory given back by PyTon programs | M |
| 20 | **[read and measured, v3.0.37 - three of the four are already outside the kernel, in the suit k_tools; nothing was cut yet: see "20, read in the kernel"]** Photon, Puffer, Tuner, META out of the kernel: programs of their own | L each |
| 21 | **[v3.0.35: 91 names, and what was written after the recovery lies in kernel/New.kasm; begun, v3.0.22: 41 names (the multiplexer, the shell, objects, keys) - `tools/kdis/renames.txt`; about 900 functions still have addresses for names]** Names for the kernel's 655 functions; the kernel cut into its parts | L |

**Step 4 - the desktop itself** (Desktop has only a machine-read source: to be rewritten first)

| # | what | size |
|---|---|---|
| 22 | **[v3.0.31: Desk2 also has the system's own menu on an object (clone, rename, hide, lock, erase, share ...) - what is left is the owner's word to let `desktop` run it; all five steps have a first form, v3.0.30 (Desk2: a bag's panel over the desk, the curtain, more desktops); what is left: the system's own actions on an object, the taskbar as a page, then Desk2 in the place of the old one; steps 1-4, v3.0.29: Desk2 also has the card, the menus (with data dump), moving icons, the start menu; steps 1 and 2, v3.0.28: the new desktop Desk2 (apps/Desk2.asmo, 230 lines of PyTon) runs beside the old one - `desk desk2`; step 1 partly, v3.0.27: pictures, clip, the kept rectangle, power, calling a socket are in py2asm; begun, v3.0.26: the object read through and named - docs/DESKTOP.md has its parts and the five steps of the rewriting; no line of the new one is written yet]** Desktop rewritten as source meant to be read (PyTon + pages) | L |
| 23 | **[v3.0.30, in Desk2: up to nine desktops - `< 1/2 >`, PgUp / PgDn, an icon let go at the edge moves over; no sliding picture, no film strip yet]** More desktops: slide for a new one as on a phone; or one endless desktop that scrolls like a film strip, a column a frame, more added when needed | M after 22 |
| 24 | **[written and seen in QEMU, v3.0.32: "All at once: 4 / 9" in the menus of Desk2 - the desk and every program that runs, each in a part of the screen, made small, live; a click picks one]** The desktop split in 4 or 9 instances at once (multiboxing) | L |

**Step 5 - machines and the world**

| # | what | size |
|---|---|---|
| 25 | Touchpads and touch screens (I2C HID) | L |
| 26 | The battery meter (needs the machine's ACPI tables read and run) | L |
| 27 | **[letters 2, 3, 4 ... times as big: `text_big`, v3.0.34; Unicode, other languages and letters drawn from a .ttf at any size are not begun]** Unicode; languages; letters of any size | L |
| 28 | Wi-Fi; Bluetooth; tether from another device | XL |
| 29 | winlolz / linlolz: read NTFS, ext4 | L each |
| 30 | **[only Alt + * (the display off and on) is written, v3.0.11]** Sleep, the lid, brightness | L |

**Step 6 - what NinuxOS is for**

| # | what | size |
|---|---|---|
| 31 | **[v3.0.36: the parcel is in code - `save_object` writes an object with the envelope as its META; Socials makes and lists them; carried by the system's own `share` / `send`; signatures, closing to others, sending from the program are not there]** The protocols: messages, pictures, video, files between two programs that only share a handle | L |
| 32 | The chain of machines: each registers when installed, cloned, copied; where the data of NET and META lie | XL |
| 33 | An instance of the system on every disk; the governor (`swap`, `sync`) | L |
| 34 | The vDNA constructor: a universal one from the demo in the repository vDNA; closed programs as chains it builds into an ASMO object; an AI checks them | XL |
| 35 | **[v3.0.36: Socials is a program - your handle, writing a message as a parcel, the list of parcels from you and for you; seen in QEMU]** Socials | L |
| 36 | **[written, v3.0.33: c2asm, c++2asm, c#2asm, java2asm, js2asm - tried on Windows: one program in the five dialects prints what the Python one prints]** The other dialects over the one back end: c2asm, c++2asm, c#2asm, java2asm, js2asm - plain code only, no OOP (part 2a) | XL |

### Seen in QEMU on 11 October 2026 (v3.0.15; the owner allowed one quick test)

`test/qemu/q_v3_quick.txt`, `q_v3_apps.txt`, `q_v3_settings.txt`; pictures in `test/qemu/out_v3`.

- [x] The system starts with the new boot sector, the changed kernel (extension 158144 bytes,
      `SHA-256 ok`), our key: `sentinel` says 103 checked, 1 CHANGED (donate, as always);
      `k_tools` is taken; the added lines (curtain, files, pycalc, pyhello, socials) are `genuine`.
- [x] `run pyhello`, `run pyhello numbers`: the new py2asm's program gives exactly the expected
      lines inside NinuxOS (lists, dicts, try/except, floats, f-strings).
- [x] **Alt + \*** : the screen goes black and comes back (QEMU's adapter).
- [x] Bags: the folder icon is drawn by its socket; it opens, a thing is put in and kept, Esc
      closes **without the old page fault**, the icon then shows a tile for the thing inside.
      A program that does not call `window()` gets the whole screen, black: the panel stands
      on black, not over the desktop. A panel over the desktop needs the desktop's help (22).
- [x] Files: the list, one type only (T), what the object says of itself, `data dump` (D)
      made `donate_data`. Socials: its icon and window.
- [x] Settings: the taskbar opens only what is on the desk ("Not on the desk: curtain"), and
      the number at 0x50 of an object's header hides it when its lowest bit is set - so the
      page is on the desk now, as "Settings", and the button opens it. The tiles change the part.
- [x] `view directive` from the drawer `project` works; `view` shows only the first lines of a
      long text, so the papers are there to be kept and opened in Notepad or Studio, not read
      whole in the shell.
- Objects are read from the disk "on first use", not all at the start: a big object
  (`--source-inside`) should not slow the start. Not tried.
- Not tried: the stick and Windows (K2), five users, the vault, the drawer `compare`, a real
  machine's display with Alt + \*.

### Where the order stands after v3.0.11 (10 October 2026)

The owner's word: 1, 2 later; 3-10, 13-28, 30, 31 to be done; 11, 12 to be explained first; 29,
32, 34 stay in the list; of Socials only the empty program.

Written in v3.0.11, **none of it has run in the system** (`docs/TESTS.md`, part K): 3, 4, 5, 7,
8 (as a program), 9, 10 (in Files), 13, Alt + * of 30, the first writing of 31, the empty Socials.

Not done, and why - said plainly, so that the list does not lie:

- **14-21 (the kernel)**: programs that live on, the second copy of the table, the silent backup,
  the smaller table of functions and relays, all cores, memory given back, Photon / Puffer /
  Tuner / META as programs, names for the kernel's functions. Each is days to weeks of work
  inside code that exists only as machine-read source, and each changes how the system starts
  and runs. Writing them blind, before one changed kernel has been seen to start (tests C and
  K), would pile untested change on untested change. Alt + * is the first, small piece of code
  in the kernel and was written so that nothing else moves; if it works, the way is open.
  What can be started without the gate: 21 (names - it changes no byte).
- **22-24 (the desktop)**: Desktop has to be written anew as readable source first (22); more
  desktops and the split screen stand on that.
- **25-28, the rest of 30**: touchpads (I2C HID), the battery and the lid (ACPI: its tables hold
  code that must be run), Unicode and letters of any size, Wi-Fi and Bluetooth (each chip its
  own driver and its own firmware file), sleep. Drivers cannot be written without the machine
  to try them on: for each the owner has to name the machine and its chips (`pci`, `machine`).
- Still asked of the owner: `data dump` - today the DATA come out as a new object of the
  cabinet (NAME_data). Should they (also) go out to a stick as a file?

### Can the kernel be moved? Tried in QEMU, v3.0.17: not yet - and why

Test I of docs/TESTS.md, done with one `nop`: **a kernel in which anything moved does not run.**
New code is therefore written only at the end of the extension and reached by a call that is
exactly as long as what it stands for (Alt + *, "programs live on" were done so, and work).

- A `nop` in the **core**: `SHA-256 MISMATCH`, then a page fault. The core's size (61968) is a
  number somewhere, and the loader copies the extension by it. The core has to stay as it is.
- A `nop` at the start of the **extension**, step by step:
  1. stopped at the first command that used a table: 23 instructions held addresses of the
     kernel as numbers (`mov [rcx*8+0x5b920],rax`). Named (`tools/kdis/numbers.py` finds them).
  2. then stopped when the desktop started: the multiplexer's table of the 18 system functions
     it takes over, and 4 pointers of the table of the kernel's small PyTon, lay as plain
     bytes. Named (`tools/kdis/pointers.py`).
  3. now the system starts, the shell works, the desktop starts - and the screen is garbage.
     What is left: **code that was never read as code** (44% of the kernel is still rows of
     bytes, and part of that is code: the functions the two tables above point at, for one).
     Its jumps and calls are bytes, so they do not follow when something moves.
- [x] v3.0.18: done for the extension. The kernel was read again by `tools/kdis/kdis.py` with
      what was learned: `tools/kdis/pointers.txt` (22 pointers to code in the data),
      `tools/kdis/seeds.txt` (77 places where code starts that nothing visible calls - the drawing
      of the graphics adapter, a driver, the stubs of the interrupts, the small PyTon's helpers),
      `tools/kdis/names.txt` (every name already in use, so nothing was renamed). 58.8% of the
      kernel is code now (was 55.6%), 33326 instructions. `tools/kdis/handwork.py` then puts the
      code written by hand back and checks that the kernel is the very same bytes.
      **Tried in QEMU: with one `nop` at the start of the extension (4117 names moved) the system
      starts, the shell works, the desktop draws, Bags, NET, Calc, Socials open and close.**
      So code may now be written anywhere in the extension, not only at its end.
- [ ] Still true: the **core** must not change size (61968 is a number the loader uses, and the
      16-bit loader is in it). And "moved runs" was seen for the start, the shell, the desktop
      and four programs - not for Photon, META, the network, sound, USB, `update`. A function
      that nothing has reached yet may still hold a jump as bytes: after a change that moves
      code, what was not tried has to be tried.
- [ ] A test that says it without a machine: every row of bytes in the extension judged by
      reading it as code (done by hand this time: 4 runs were left, now 0) - as a tool.
- All three steps left the kernel the same bytes; nothing of this changed the image.

### 14, read from the kernel (v3.0.14): how programs run side by side today

The multiplexer is one loop in the extension (`L_53d40`, where the texts `[mux] multiplexer on`
and `off` are). It is entered when the desktop starts and left when the desktop ends:

- eight places for tasks (`fn_53fdf` gives the record of place n; its first number is the state:
  0 free, 1 running, 2 to be closed); the desktop is task 0;
- the loop: the housekeeping, then for every task that runs one turn (`fn_540e7`), then - as
  long as task 0 still runs - again;
- when task 0 has ended: **every other task is marked "to be closed"**, the memory of the
  multiplexer is given back, `[mux] multiplexer off`. Starting the desktop again wipes the
  table of tasks (`fn_53f25` clears 0x1000 bytes at 0x43F60).

So "leaving the desktop closes nothing" is three changes, and each has to be seen working:

- [x] v3.0.16: the end of task 0 no longer closes the others when some still run; their
      records, memory and windows stay (they get no turns while the shell has the screen);
- [x] v3.0.16: the next start of the desktop does not wipe the table; the desktop goes under
      the kept windows and the keys go to the window that was on top. The desktop needed no
      telling: it asks the multiplexer for the tasks. Seen in QEMU (`test/qemu/q_v3_live.txt`):
      Files left open, to the shell, `mem`, `desktop` - Files is there with the same line
      chosen, takes keys, closes with Esc; leaving with nothing open ends as before.
- [x] v3.0.19: `tasks` in the shell lists the kept programs (number, name); `tasks close N`
      closes one and gives its memory back; when the last is closed the multiplexer's own memory
      goes too. Seen in QEMU (`test/qemu/q_v3_tasks.txt`). The shell's table of commands is in
      the core, which cannot grow: the shell now asks `shell_more` (in the extension) about a
      word it does not know, before it looks for an object of that name - new commands go there.
      `help` does not list `tasks` (its text is in the core too).
- [x] v3.0.21: the room for new kernel code, looked at. 0x78000 was only what the crash screen
      takes for "an address of the kernel" when it lists the calls (now 0x80000). The real
      limits: the first suit lies at 0x80000, and the boot sector reads 480 sectors of kernel.
      The kernel is 221248 bytes of 245760: **about 24 KB are left** (the build stops if the
      extension would reach 0x80000). More than that needs the boot sector to read more
      sectors and the table of the cabinet to lie further on.
- [ ] Not tried: several kept programs at once, a full-screen one (Photon), `cores all`,
      what `update`, `maint` and `shutdown` do while programs are kept.
- Later, for relays and music: turns also while the shell is in front, with drawing held back.

Not written blind: it changes what happens at every start and end of the desktop.

### 15, what is done and what is not (v3.0.24)

- [x] The table of the cabinet is written twice: a copy in the four sectors right behind it
      (485-488; the objects start at 490), the copy first, then the table - if the power goes
      during either writing, one of the two is whole. The build writes both. Seen in QEMU:
      `copy hello hello2` in maintenance mode, then both tables on the disk hold 54 objects
      and are the same. `python tools/table_copy.py check|restore DISK` looks at them and puts
      the copy back from another machine.
- [x] v3.0.35: **the loader reads the copy.** When the first sector of the table is not a
      table, it reads the one 4 sectors on, once, before saying "No cabinet found". The room
      for it in the loader was made by making two of its texts shorter (the start now says
      "NinuxOS v3.0.35 ...." without "- loading cabinet", and "Video." for "Starting
      graphics..."). Seen in QEMU: an image whose sector 481 was wiped starts with all 122
      objects; before, it came up with none.
- [x] v3.0.35: **every writer keeps the copy.** The copy is now written by the function all
      reading and writing of the disk goes through (`disk_io`), whenever it is asked to write
      a table to the table's sector - so `update`, the installer and anything else do it too,
      without having been read.
- [ ] Found on the way: why the core cannot grow - at `NINUX-EXT-LOAD::` the loader keeps
      0x17010, where the extension lies in memory before it is moved (0x7E00 + the size of the
      core), as a number. Written as a name there, the core could be let grow and be tried.
- [ ] A second copy of the kernel on the disk, and a boot sector that takes it when the first
      does not check: not begun.
- [ ] An object is still written over its old place: a cut during that loses the object. The
      whole answer is "write the new one elsewhere, then change the table" - the table being
      safe now is the first half of it.

### 16, the silent backup: what is there and what is not (v3.0.25)

- [x] Every object a program saves (api_ob_save) is written at once a second time into the
      **backup pool**: 32 MB of the disk, 32 MB from the start of the system - outside the
      cabinet, so what happens to the cabinet does not happen to it. Nothing is asked, nothing
      is said, no maintenance mode is needed. A full pool begins anew at its start (the oldest
      saves are written over). A disk under 64 MB has no pool and saving works as before.
- [x] The manager: `backup` (a line a save: number, name, size; how much of the pool is used),
      `backup get N` (that save back into the cabinet, under its name), `backup clear`.
      Seen in QEMU on a 70 MB image (`test/qemu/q_v3_backup.txt`): two saves of Bags listed,
      the first brought back; on the 23 MB image: "No backup pool here", nothing breaks.
- [ ] The pool has one fixed place and size. "A pool of changing size" and a place at the end
      of the disk need the size of the disk, which the kernel knows differently for each kind
      of disk (ATA, AHCI, NVMe, USB) - to read. Until then: the cabinet must stay under
      sector 65536 (it is at 14100; the build stops there, the system itself does not check).
- [ ] What a save shows: its name and size. The clock is kept with it (ticks since the start)
      but not shown; the date is not kept. After the pool began anew, only the saves of the
      present round are listed.
- [ ] Only saves of programs (api_ob_save). What the shell does to objects in maintenance mode
      (`copy`, `rename`, `delete`, `inject`) does not pass it.
- [ ] `backup get` puts the save over the object of that name; "as another name" is not there.
- [ ] Puffus does not know of the pool: writing a new system to the stick leaves the pool where
      it is (the image is 23 MB), which is right - but nothing tells the user it is there.

### 24, the screen split in 4 or 9: what is there and what is not (v3.0.32)

- [x] In the multiplexer (`split_service`, `split_step`, `split_show`): while the screen is split
      the multiplexer draws as always, but into memory of its own; 25 times a second every
      task's picture is drawn into its part of the real screen, made small to fit and in its
      shape (never bigger than it is). The programs go on running and are seen live. A click
      on a part makes the screen whole with that program in front; ESC makes it whole as it
      was. Asked for by the programs function, number 0x0F; `split(4)`, `split(9)`, `split(0)`
      in PyTon; "All at once: 4 / 9" in the menus of Desk2.
- [ ] One cannot *work* in a part: keys and the mouse do not reach the programs while the
      screen is split - it is for looking and picking. Working in a part needs the mouse's
      place turned back into the place in the program's own window.
- [ ] At most eight parts are ever filled (the desk and seven programs): the multiplexer has
      eight places. More instances - nine camera pictures, say - need more places.
- [ ] A part shows a program's window, not a desktop of its own: "each on its own desktop,
      full screen" (the owner's example) would be programs that take the whole screen each.
- [ ] No name under a part; the mouse is a plain square there.

### 17, what a program is handed (v3.0.35)

- [x] `api_guard`, in the one place every call of a program passes (the gate of interrupt
      0x80): a program whose code is not in the Sentinel's list is refused, with -1 and a line
      in the log - power off and restart; the services of the kernel's extension; closing
      another program, sending it keys, parking it, splitting the screen. Programs of the
      build are in the list and are handed everything, as before (seen in QEMU: the old
      desktop's programs and Desk2 work with it). The refusal itself was not seen: there is no
      program outside the list in the image to ask.
- [ ] It is the same table for all, with a few places closed to strangers - not yet "each
      program its own small table". Saving over another program's object is still judged by
      api_ob_save's own rules, which were not read.
- [ ] A relay between two programs: `ob_call` reaches a socket of another object, but a relay
      object that carries a parcel from one running program to another (docs/PROTOCOLS.md)
      is not written - it needs to be known what a called object remembers between calls.
- [ ] The keyboard on the screen: Cyrillic, Ctrl and Alt are not on it.

### 21, names and parts (v3.0.35)

- [x] 91 names now (`tools/kdis/renames.txt`): the multiplexer, the shell, objects, keys, and
      new: the disk (`disk_io`, `disk_read`, `disk_write`), the console (`console_rows`,
      `console_scroll` ...), the screen (`screen_memory`, `screen_width` ...), the loader
      (`load_table`, `load_sectors`), the functions a program is handed that were read for the
      desktop (`api_image`, `api_image_fit`, `api_ob_call`, `api_cabinet_facts`, `api_extension`).
- [x] The first cut of the kernel into parts: everything written after the recovery is in
      `kernel/New.kasm` (1557 lines, each part with what it is for), included by Kernel.kasm;
      Kernel.kasm is the kernel of v2.9.59 with the places that call into New.kasm.
- [ ] About 850 functions still have addresses for names; Kernel.kasm itself is one file of
      50000 lines - cutting it by what the code does (the loader, the console, the cabinet,
      the multiplexer, the drivers) is the next cut, when more of it has names.
- [ ] tools/kdis/handwork.py has not been tried since New.kasm was cut out and the loader's
      texts were changed; it must be before the kernel is read again by kdis.py.

### 20, read in the kernel (v3.0.37): where Photon, Puffer, Tuner and META really are

What was said before - "they are functions inside the kernel" - was wrong for three of the four.
Read now, from the objects on the desk down to the code:

- The four objects on the desk (`photon`, `puffer`, `tuner`, `metaspace`, 1024 bytes each) only
  *ask*: they call the place +0x148 of the system's table with a number. The kernel notes it
  (`desk_asks`), the desktop leaves the screen, and the shell's loop runs what was asked.
- **Puffer, Tuner and META are not in the kernel.** They are in the kernel suit `k_tools` - an
  object of the cabinet, signed, 41 KB, put on at 0x30000 when first needed (`suit_load`).
  `k_tools` has 21 entries: update, Puffer (2), files, META (2), bench, shot, tune (4: the
  command and the TUNER screen), the chain (3), uproot and root, users, login, build refresh,
  the keyboard test. So they are in an object already - but one object for 21 things, built
  for one fixed address, calling the kernel by its addresses (Kernel.sym.inc).
- **Photon is in the kernel**: its starter `photon_run` (601 bytes of its own) and the engine
  it draws with, in the SUB-GPU part of the extension (about 3.2 KB of code and 4.6 KB of data
  that nothing else uses).
- Measured with the new `tools/kdis/own.py` (what belongs to one entry only):
  Puffer 1.3 KB of code + 1.1 KB of data; the TUNER screen 2.8 KB + 1.3 KB (and it shares
  functions with the `tune` command); META 0.4 KB + 0.5 KB - it is only the starter of
  "full-screen programs", Photon among them.

What "each a program of its own, independent of everything" then asks for, in order:

- [ ] A fifth, sixth ... kernel suit: `suit_load` knows four by number, from tables in the
      extension (names, places, greatest sizes). More suits need those tables longer and
      free places in memory for them (what lies free between 0x3B000 and 0x41000, and above
      0x8C000, is to be read).
- [ ] Tuner first (it is the cleanest): its entries of k_tools cut out into `k_tuner`, built
      for its own place; the four small functions of the kernel that jump into k_tools for
      it turned to the new suit. The source of a suit has never been tried at another
      address than its own (as the kernel's had not, before v3.0.18) - that is the test.
- [ ] Then Puffer, then META; then Photon out of the extension (the engine with it).
- [ ] The further step - not a suit but an ordinary program, as Bags and Files are - is
      possible only for what needs nothing but the table programs are handed. Tuner sets the
      processor's clock, Puffer writes sticks sector by sector: they need the kernel's own
      functions, so they stay suits (kernel parts as objects, KASM) unless those functions
      are opened to programs - which the owner's rule "nothing on the desktop reaches the
      kernel" speaks against. META and Photon draw and take keys: they could be programs.
- Not done in v3.0.37: none of the cutting. It was measured, not moved.
- **Decided by the owner, 11 October 2026:** what needs the kernel's own functions (Tuner,
  Puffer) becomes a kernel suit of its own - that keeps "nothing on the desktop reaches the
  kernel"; META and Photon may become ordinary programs. Left in the list for later.

## If the disk is lost again - where everything is

- **Inside the system itself (v3.0.12):** every build puts a drawer `project` into the cabinet
  with the texts `changelog`, `todo`, `directive`, `protocols`, `tests` (`view todo`) and the
  sources of the programs written since the recovery. So the last stick always holds the last
  state, even without git.
  The whole source and the conversations (19 MB) go in as the object `nxsource` only with
  `python tools/build_disk.py --source-inside`: it is not known whether the system reads every
  object into memory when it starts - an object that big has to be tried once (does it start,
  how long does it take) before it becomes the rule. Until then the whole source is on every
  stick where Puffus writes it: 1 GiB from the start.

- GitHub, private: https://github.com/luskos/NinuxOS (every version has a tag).
- On every stick Puffus writes: the system from sector 0, and the whole source 1 GiB from the
  start of the stick. Take it out with `python tools/source_container.py unpack \\.\PhysicalDriveN`
  (Administrator). The same container is `build/source/NinuxOS_source.nxc` after every build.
- Before a NinuxOS stick goes into Windows: USB write protection on
  (`HKLM\SYSTEM\CurrentControlSet\Control\StorageDevicePolicies`, `WriteProtect` = 1, restart) -
  otherwise Windows writes over the kernel. Read a stick with `tools/dump_usb.ps1`.
- How the project was brought back the first time: `docs/chat`.

## 1. So that a changed system can be built

Solved in v3.0.04 by reading the image (docs/NinuxOS_Architecture.tex, section 3) - **not tried
on a machine yet**:

- [x] The SHA-256 of the extension: at byte 0xF058 of the kernel; the build writes it anew.
- [x] The Sentinel's list: 64 bytes Ed25519 signature, 'NXSN', 98 lines of name + SHA-256 (an
      object from byte 0x68 to its end; @kernel = the 480 sectors). The build writes it and signs
      it with its own key (build/key/build.key); the public half goes to byte 0x2D280 of the kernel.
- [x] The table of the cabinet: sector 481, 'CABN', 32 bytes an object, 63 places; drawers are the
      same table in the DATA of an object. The build adds the objects of build/add/.
- [x] The identity: an object with 0 is not compared with the table - not needed for a build.
- [x] The "580 KB between the objects": 58 of the 165 objects in the image are old copies no
      table points at. The system has 107.
- [x] The version: written into the whole kernel.

Open:

- [ ] **Try it** (the owner): does v3.0.04 start, what does `sentinel` say, do `pyhello` and
      `pycalc` appear (`ls`, `run pyhello`, the desktop). If it does not start: build with
      `--no-seal`, then with `--keep-version`, then without the files of build/add/ - the first
      one that starts says which part is wrong.
- [ ] build/key/build.key is on this PC only. Copy it somewhere safe (not into git).
- [ ] Put a new object into a drawer, not only into the cabinet (63 places, 49 taken now).
- [ ] An object the build adds is not in the Sentinel's list, so the shell may refuse to `run` it
      ("runs only as a program in a window"). The build signs the list itself: give the added
      objects lines in it (the list and the object `sentinel` grow by 48 bytes a line).
- [ ] Take the 58 dead copies out of the image and out of docs/cabinet_objects.csv; build the
      image from nothing instead of from the base image.
- [ ] How an identity is computed (for `id`; the system fills it in when it saves an object).

## 2. PyTon: py2asm (pyton/)

Done in v3.0.0: the transpiler written anew; `python pyton/test.py` runs every program of
`pyton/examples` under real Python and compiled, and compares - both examples give the same output.
No class, on purpose: a program is made of objects (ASMO), not of classes.

- [x] v3.0.01: fill, fill_round, text, window, poll, key, key_mods, mouse_x/y/buttons,
      cursor_show/hide, ticks, log, meta are connected (`pyton/platform_ninux.inc`, py2asm: SYSTEM).
      Calc and ASMONCRAFT go through the new py2asm; nothing has run in the system yet.
- [x] v3.0.02: save_text, save_page, load_text, ob_count, ob_meta, meta_of, system, logline,
      random, spawn, kill, key_send, play, sound_stop, save_rating, screen_w / screen_h, textl,
      textof (`pyton/ninux_system.inc`). ticks is +0xA0 and key_mods the second value of poll
      (v3.0.01 had them wrong). 16 of the 20 programs of `apps/` compile and assemble.
- [ ] **The last functions:** load_image / save_image (Paint, Nest: the pixels of an image object
      to and from a list; an image's DATA is width, height, then 4 bytes a pixel), sound_play
      (PyNamp: place +0x138 with 1), net_ask / net_answer / net_state (Ask: place +0x150 with
      1, 2, 0), time. Method that worked: count the calls of a name in each program's source and
      the call sites of each runtime function in its object - equal counts name the function;
      then read its few lines.
- [ ] **The old programs on the screen.** They compile, but they were written for the old PyTon.
      Run each one compiled by the new py2asm beside the old one and note what differs
      (the owner; `test/try` has the first ones). Known risk: the old PyTon kept typed text as
      lists of letter codes and had its own len() / str() behaviour.
- [ ] A way in: a new object cannot be put into the cabinet from outside yet (part 1), and its
      identity (0x4C) is left 0.
- [ ] **Pages.** HTML + CSS with PyTon scripts (type:script) go through the kernel's own small
      compiler today. They should go through py2asm too, so that a page of NET is ASMO objects +
      HTML + CSS + PyTon and never needs another language. Read first how a page finds its script
      and what the script may call (Setup: the button Done runs `done()`).
- [ ] py2asm inside the system (Studio -> py2asm -> ASMO): it is a Python program now; inside
      NinuxOS it must be either PyTon compiled by itself, or the kernel's compiler brought up to it.
- [ ] The language, next: import (not now), with, yield, **kwargs, nonlocal, s[a:b] = ...,
      *name in [ ] and on the left of =; exceptions that keep more than kind and message.
- [ ] Giving memory back (nothing is freed yet); whole numbers beyond 63 bits; fractions printed
      as Python prints them (now up to 6 digits after the point).
- [ ] A def inside a def keeps the outer names as they were when it was made (Python: as they
      are when it runs). Decide whether this stays.
- [ ] More examples in `pyton/examples` - one for every place where PyTon may differ from Python.

## 2a. New: the other dialects - c2asm, c++2asm, c#2asm, java2asm, js2asm (the owner, 11 October 2026)

An idea at first; **written in v3.0.33** - see "What is there" at the end of this part.

Back-end languages only. Each is supported the way PyTon is: **as a dialect** - the way of
writing - and not as that language's own machinery. If `2 + 2` is written in any of them the
way that language expects, the assembly underneath is the same that py2asm gives. Not the
language's runtime, not its libraries, not its way of talking to the processor.

And only the plain way of writing code: values, names, arithmetic, conditions, loops, functions,
lists and tables, texts. **No classes, no interfaces, no abstractions, no polymorphism** - none
of the machinery of OOP. This is object programming (the ASMO object: DATA + META + sockets),
not object-oriented programming. The same rule py2asm already keeps ("no `class`", DIRECTIVE.md).

What that means for the work (Claude):

- [ ] One back end for all. Today py2asm goes Python text -> Python's own tree (`ast`) -> NASM
      in one file. To be split: a front end a dialect (text -> a small common tree of
      statements and expressions), and the one back end that exists (the tree -> NASM, the
      prelude, the runtime, the Windows and NinuxOS targets). The common tree is what py2asm
      already handles: assignment, the operators, `if`, `while`, `for`, functions, calls,
      lists, dicts, texts, `try`.
- [ ] A front end is then a parser only: `c2asm`, `c++2asm`, `c#2asm`, `java2asm`, `js2asm`.
      Each needs its own parser written by hand (Python's `ast` reads only Python).
- [ ] To decide a dialect: what the types written in C, C#, Java mean (`int x = 2;`) - a note
      that is checked, or nothing (values stay as they are in PyTon: whole numbers of any use,
      floats, texts)? What `{ }` objects of JavaScript are - the dict. What a C pointer or
      array is - probably the list, and no address arithmetic.
- [ ] What is refused, with a clear message, as `class` is today: `class`, `struct` with
      methods, `interface`, `template`, `new` of a class, inheritance, `this`.
- [ ] The system functions (fill, text, window, poll ...) and META are the same names in every
      dialect; a program's sockets are its functions, as in PyTon.
- [ ] A test like pyton/test.py: the same small program written in every dialect must give
      the same assembly, or at least the same output.

### Memory that comes back (v3.0.20)

- [x] `pyton/runtime.inc`: every block has 16 bytes in front (its size, a mark); when a chunk of
      1 MB is full the runtime looks for what is still pointed at - from the stack, the
      registers, the program's own data, then from block to block - and the rest is free and
      used again first. It does not need to know what is a pointer (any 8 bytes that hold the
      address of a block count), so nothing in py2asm or the prelude had to change.
- [x] Tried: `python pyton/test.py` (the new `examples/garbage.py` makes and drops about 160 MB
      and must end having asked the system for less than 48 MB; it asks for a few), and
      `python pyton/test.py --stress` (a look before *every* block: both big examples still
      give what Python gives). In QEMU: Bags, Files, Socials with the new runtime.
- [ ] It costs time: garbage.py takes 1.6 s, 0.6 s without giving back. The free blocks are one
      list searched from its start; lists by size would be faster.
- [ ] `nasm -DRT_NO_GC` builds a program that never gives back, as before - if a program
      misbehaves, this tells whether the memory handling is the reason.
- [ ] pyhello and pycalc in build/add are still the objects compiled in v3.0.02 (old runtime).
- [ ] Known and accepted: a number that happens to equal the address of a block keeps that
      block; more than 256 chunks and nothing is given back any more.

### What is there (v3.0.33)

- [x] `pyton/clike.py` reads C, C++, C#, Java and JavaScript - one reader for the five, since
      they write statements the same way - and turns the text into PyTon, which py2asm compiles.
      So the back end is one, and `2 + 2` gives the same assembly whatever it was written in.
      `python pyton/c2asm.py prog.c`, `c++2asm.py`, `c#2asm.py`, `java2asm.py`, `js2asm.py`
      (the same options as py2asm: `--target ninux`, `--name`); `clike.py --show FILE` shows
      the PyTon a text becomes.
- [x] What may be written: names and values, arithmetic, comparisons, `&& || !`, `?:`,
      `++ -- +=`, `if / else`, `while`, `do-while`, `for`, `break`, `continue`, `return`,
      functions, arrays (lists), texts, printing in each language's own way (printf, cout <<,
      Console.WriteLine with `$"..."`, System.out.println, console.log with `` `...${x}` ``).
- [x] The decisions asked for above, as made: the types written in C, C#, Java are read and
      decide two things only - `/` between whole numbers divides whole (not in JavaScript),
      and `+` with a text joins. An array is a list; `new int[n]` is n zeros. A letter in
      quotes in C is its number. `{ }` objects of JavaScript are not read yet.
- [x] Refused, with a line that says why: `class` with things of its own, `struct`,
      `interface`, `template`, inheritance, `new` of a class, `this`, `switch`, `try`.
      In C# and Java the one class the language demands around `main` is read as a wrapper.
- [x] `python pyton/test_dialects.py`: `examples/dialects/same.c .cpp .cs .java .js` against
      `same.py` - 5 of 5 print the same; three texts that must be refused are.
- [ ] Not there: `switch`, `struct` as a plain record (a dict), JavaScript's `{ }` and
      `for ... of`, C's pointers, `++` inside an expression, `printf` widths (`%5d`, `%.2f`
      print the plain value), what a function gives back when its type is not written (JS).
- [ ] A program of NinuxOS written in one of them (a window, keys) has not been tried: the
      system's functions are called by the same names, so it should compile as it is.

### 27, letters and languages: what is there and what is not (v3.0.34)

- [x] `text_big(x, y, text, colour, times)` in PyTon: the system's letters (8 x 16 dots, the
      object `font`) drawn 2, 3, 4 ... times as big - a square of dots for every dot. Used for
      the clock of Desk2's curtain and the title of Socials. Seen in QEMU. No kernel change.
- [ ] They are the same letters made of bigger dots: at 3 times and more they look blocky.
      Smooth letters of any size need them drawn from the .ttf itself (a rasteriser in the
      system), or tools/make_font.py making a second, bigger font object (16 x 32) on the PC.
- [ ] Unicode: a letter is one byte everywhere (Windows-1251: Latin and Cyrillic). Greek,
      which the names of files want (part 6), and every other script need either more code
      pages (a font object each, a line of META saying which) or texts of two bytes a letter
      through the whole system - the second is the real answer and touches everything.
- [ ] The system's own texts are English, written into the kernel and the programs. Other
      languages need them out of the code: a text object a language, looked up by a key.

## 3. Testing

- [ ] One command that runs everything: `pyton/test.py`, the build, the QEMU scripts of
      `test/qemu` with a check of the pictures or of the serial log - and says yes or no.
- [ ] The QEMU runs compare nothing yet: `tools/qemu/qrun.py` takes pictures, a person looks.
      Add `expect TEXT` on the serial log, and a way to compare a picture with a kept one.
- [ ] Puffus.exe, `tools/build_disk.py` and the source container on a stick have not been tried
      on a real stick since they were written (v2.9.60 / v3.0.0).
- [ ] `files get NAME` from a FAT32 stick and `build`: try with a real stick and with a USB stick
      in QEMU (`-device qemu-xhci -device usb-storage`).
- [ ] The old tests that survived (`../test` beside this folder: 35 `q_*.txt`, `script*.txt`):
      bring over the ones that still make sense.

## 4. The source of what is compiled

Done - everything assembles to the same bytes as v2.9.59:

- [x] `boot/Boot.kasm` - by hand, with names and comments.
- [x] `kernel/Kernel.kasm` (v3.0.05): 122 KB of code as 30952 instructions, none left as bytes;
      the tables of addresses in the data found and followed (369 addresses, now names); the
      variables in memory named; the loader's addresses named; the size of the extension written
      as `ext_end - ext_start`. Real names from two tables: `api_*` (what a program may call) and
      `cmd_*` (the shell's commands).
- [x] `kernel/suits/*.kasm` (v3.0.05): the four kernel suits; the build assembles them, puts the
      code into their objects and signs them.
- [x] `objects/*.asmo.kasm` (v3.0.04): the 34 compiled objects - Desktop, Studio, NET, the 20
      programs, the tests.

Open:

- [ ] **The proof.** Add one `nop` at the start of a function in `kernel/Kernel.kasm`, build,
      start the system (the owner). If it starts and works, lines can be added to the kernel for
      good; if not, an address is still a plain number somewhere - then compare where it fails.
      The same once for a suit and for an object (`objects/calc.asmo.kasm` -> build/add).
- [ ] A suit or an object of another size: the build takes only the same size from
      `kernel/suits` and has no step yet that assembles `objects/*.asmo.kasm` into the image.
- [ ] 84 places where a jump lands inside what was read as another instruction - look at each:
      data read as code, or two ways into the same bytes.
- [ ] The 16 KB of "other data" in the kernel, table by table: name them, and see whether code
      hides there (constants of SHA-512 and Ed25519, Photon's tables, the keyboard maps ...).
- [ ] Names. 655 functions of the kernel are still `fn_ADDR`. Sources of names: the log lines
      (`[shield]`, `[smp]`, `[pci]`, `[room]`, `[mux]` ...), the texts each function prints, the
      order of the old files. `tools/kdis/names.txt` (ADDR NAME) is read by kdis - put them there,
      not into the generated file.
- [ ] Cut the kernel into the old parts (Loader, Core, Memory, Gates, Shield, Cart, ATA; PCI,
      AHCI, NVMe, XHCI, Crypto, Files, PyTonCompiler, Tuner, VirtioGPU, Photon ...) as `%include`s.
- [ ] Photon, Puffer, Tuner, META: the objects are 560-byte launchers; the programs are functions
      of the extension. Find where each begins (`cmd_puffer`, `cmd_tune`, `cmd_spaces` lead there).
- [ ] **Rewriting.** What exists is exact, but it is a machine's reading: no structure, few
      names, no comments. Rewriting a part by hand (same behaviour, source meant to be read) is
      possible part by part; say which part first (the shell? the cabinet? the desktop?).
      After the rewrite the bytes will differ - then only running it can say it is the same.

## 5. New: the disks of other systems - winlolz, linlolz

To read what is on a machine that already has Windows or Linux: see its disks, partitions and
volumes, walk the folders, copy files out, back them up - without starting that system.
Not decided what they are: kernel suits, shell commands, or desktop programs (or one of each:
a suit that reads, a command and a program that show).

- [ ] The partition tables: MBR and GPT (the kernel already reads disks through AHCI, NVMe, USB).
- [ ] winlolz: NTFS (read only: MFT, folders, files, compressed and sparse files; BitLocker says
      "locked"), exFAT, and FAT32 (already read by `files`).
- [ ] linlolz: ext4 (read only: extents, folders, links); later btrfs, xfs; LVM and LUKS say what
      they are.
- [ ] Never write to a foreign disk in the first versions: read, list, copy out.
- [ ] Where the copies go: into the cabinet as objects (a file = DATA + META with its old path,
      dates and size), or straight to another stick.
- [ ] This is also the tool that would have saved the old project: a lost NTFS partition read
      from NinuxOS.

## 4a. What an operating system needs and NinuxOS does not have yet

Looked at on 10 October 2026, against v2.9.59. Order = how much it hurts.

- [ ] **One copy of everything that matters on the disk.** The table of the cabinet is one
      sector run at 481; the kernel is one copy; nothing is written in two steps. One bad sector
      or a power cut in the middle of a write and the system is gone (this project was lost that
      way once). Needed: a second copy of the table and of the kernel, writes that are either
      whole or not at all, a check at every start. The owner's idea of an instance on every disk
      (below) is the big form of this.
- [ ] **The boot sector looks like a FAT12 diskette**, so Windows writes over the kernel when the
      stick is plugged in. Every user will do this once.
- [ ] **Programs do not live on.** Leaving the desktop for the shell closes every program
      ("[desktop] closed", "[mux] multiplexer off") and the desktop starts anew on the way back.
      So nothing runs in the background, and `kill NAME` has nothing to kill. Needed: programs
      that keep running whatever is on the screen, and a list of them (`tasks`).
- [ ] **Memory is never given back** by a PyTon program (old runtime and new). A program that
      runs long fills its memory and stops.
- [ ] **All cores.** By default every program takes turns on the first core ("cores all" crashed
      a real machine in v2.9.10). `bench` and `cores solo` show the same numbers on one core and
      on many (the owner, 10 Oct) - find out what `cores solo` switches and what `bench` measures.
- [ ] **A wall between programs and the system.** A program gets the whole table of the system's
      functions: it can save over any object, start and close other programs, send keys to
      another window, read every object. The shield stops it writing into the kernel, not using
      the kernel. Needed: what a program may do written in its META and checked on every call.
- [ ] **The outside world.** Read only: FAT32 sticks. No writing to a stick, no NTFS / ext4
      (winlolz / linlolz below). The network has two wired cards; no Wi-Fi. Whether there is TCP,
      DNS, TLS - a way to the internet at all - has not been read from the kernel yet.
- [ ] **Text is one byte a letter** (Latin and Cyrillic). No Unicode: no Greek (the file endings
      planned below), no other scripts, no emoji; a text from outside in UTF-8 shows wrong.
- [ ] **Laptops.** No sleep, no battery, no lid, no touchpad that is not PS/2 or USB, no screen
      brightness. ACPI is used for power-off only.
- [ ] **Programs are made outside the system.** `build` inside compiles numbers only; py2asm is a
      Python program on a PC. A system that cannot build its own programs depends on another one.
- [ ] **When something goes wrong.** A fault in a program is caught and logged; there is no way
      to look inside a running program, no saved picture of a crash, no automatic tests.
- [ ] Smaller: no clock from the network; sound out only; no printing; no Bluetooth.

## 4c. Measured against macOS, Windows, Linux, Android

**Read 4d with this: the owner answered it.** Installing programs, permissions and the web are
not goals of NinuxOS - the rows stay as a record of how the other systems do it.

What those systems have that a person meets every day. "Has" is what v2.9.59 shows or says of
itself; where it was not read from the kernel it says so. **!** = without it the system cannot
be given to someone else to use.

| area | NinuxOS has | missing |
|---|---|---|
| **Programs that run** | windows side by side, time slices, own memory and page tables per program | **!** programs that keep running when not on the screen (services, downloads, music, alarms); a list of what runs and a way to stop it; priorities; threads inside a program; a program talking to another one (today only through objects and the clipboard) |
| **Memory** | per-program memory, a kernel allocator, `mem`, `memtest` | **!** giving memory back; a limit for each program and a clean end when it is reached; loading a program's parts only when needed; anything when memory runs out |
| **Keeping data** | the cabinet, drawers, a signed list for system objects, `update back`, `scan`, `recover` | **!** a second copy of the table and the kernel; writes that are whole or not at all; **!** backup and restore of the user's own objects (Time Machine, File History); snapshots; more than 63 objects in a place; a check of user objects, not only system ones; care for SSDs (TRIM) |
| **Permissions** | users with a password and a level, age ratings, maintenance mode, locked and hidden objects, ring 3 | **!** per program: what it may read, change, start, send (Android asks; here every program may everything the table offers); each user's objects apart from the others'; asking the person before something dangerous |
| **Trust from the start** | the Sentinel, a signed kernel and suits, a machine identity | the boot sector and the loader are checked by nobody; UEFI Secure Boot; the keys kept in the machine's chip (TPM); the whole disk encrypted; one key for all builds that survives the loss of a PC (ours is in one file) |
| **Updates** | `update` from a stick, a backup of the old system | updates over the network; an update that cannot leave the machine half-done; the old systems must accept the new key (ours changed) |
| **Getting programs** | objects travel by `share`, `send`, `get`, FAT32 `files` | **!** installing and removing a program as one act; where programs come from (a store, a list); who made a program and whether to trust them (today only the build's own key); versions of a program and of the functions it needs |
| **The network** | two wired cards, DHCP, ping, Meta Net (its own pages, signed and encrypted) | **!** Wi-Fi; a way to the ordinary internet - TCP, DNS, TLS, HTTP - if not there (to be read from k_net); a firewall; the clock from the network |
| **The web** | NET shows NinuxOS pages (HTML + CSS + PyTon) | **!** the pages of the rest of the world. No other system is used without a browser. To decide: a real browser is years of work; a bridge (a relay on another machine, as Ask does) is weeks |
| **Hardware** | disks (ATA, AHCI, NVMe), USB (keyboard, mouse, stick, hub), PS/2, sound out, a framebuffer, virtio-gpu | **!** touchpads and touch screens (I2C, most laptops); graphics cards (everything is drawn by the processor); Bluetooth; cameras; microphones; printers; card readers; a second screen |
| **Power** | power off, restart, the processor's clock (Tuner) | **!** sleep and wake; the battery (how much is left, a warning); the lid; brightness; heat that slows the machine down by itself |
| **The screen** | windows, a taskbar, a start menu, themes, a wallpaper, a lock screen | letters at any size from a .ttf (now 8 by 16 dots only); screens with many dots (everything is small); notifications; drag and drop between programs; undo across the system |
| **Text and languages** | Latin and Cyrillic, EN / BG keyboards, time zones, summer time | **!** Unicode; other scripts; writing right to left; typing languages with many signs; texts of the system in other languages |
| **Media** | WAV, tones, pictures as raw dots | reading PNG and JPEG; MP3 / AAC / video; a mixer (two programs sounding at once) |
| **For everyone** | - | reading the screen aloud, a magnifier, high contrast, keys instead of the mouse everywhere |
| **When it breaks** | the shield catches a program's fault; a crash screen; a chained log; a safe start | a start that repairs (recovery) without another machine; the crash kept for later; a way back to the state as it came (factory reset) that keeps the user's objects; a watchdog for a program that hangs |
| **Hardening** | the kernel is closed to programs, only verified code on the kernel's page tables | programs always loaded at the same address (0x1400000): no randomising; no guard against a stack that overflows; data that cannot be run (to be read: is it there?) |
| **Making programs** | Studio, PyTon, `build` (numbers only), py2asm on a PC | **!** the whole of PyTon compiled inside the system; a description of every function a program may call, kept true (now it was dug out of old programs); looking into a running program; tests that run by themselves |
| **Other systems' programs** | - | nothing made for another system runs. Every new system answers this somehow: its own programs only (then it needs many), a layer for one other system, or the web as the common ground |

### What this says, in order

1. **Not losing things** - the second copy, whole writes, backup of the user's objects, the boot
   sector that Windows eats. Everything else is worthless on a system that can vanish.
2. **What a program is** - one that lives on in the background, with permissions of its own, that
   gives memory back and can be installed and removed. Socials, the keyboard on the screen, the
   governor all need this answered first; it changes the kernel, the table of functions and py2asm.
3. **The way out** - Wi-Fi, the ordinary internet, the web (bridge or browser), NTFS / ext4.
4. **Unicode and letters from a .ttf** - before more is written that assumes one byte a letter.
5. **Laptops** - sleep, battery, touchpad: without them it is a system for desktop PCs and QEMU.
6. The rest of the table.

### Claude's notes on the owner's ideas (10 October 2026)

- **An instance on every disk, a governor.** Right in direction: it is what "not losing things"
  becomes when there is more than one disk. The hard part is not copying, it is disagreement:
  two instances that each changed something while the other was not looking. Decide first what
  is the truth (the governor always wins? the newest? ask the person?), and whether user objects
  are synced or only the system. A/B systems on one disk (two copies, one known-good) give most
  of the safety on a machine with a single disk, and are the smaller first step.
- **Nothing on the desktop reaches the shell.** Not by permissions (the owner: no such thing,
  4d) but by what a program is handed: a smaller table of functions, and relays for the rest.
- **`kill`, the desktop that closes everything, `cores solo`, `bench`** are one subject: how the
  system runs programs. Read the multiplexer in the kernel source before changing any of them.
- **At most 5 users**: easy to enforce; say what should happen to their objects when a user is
  removed, and whether the 5 include the administrator.
- **Order of work.** Nothing built since v2.9.59 has run (`docs/TESTS.md`, parts C and I). Until
  a changed kernel is seen to start, every point above that touches the kernel is a plan only.

## 4d. The owner's answer to 4c, and what to build (10 October 2026)

**Decided - how NinuxOS is meant, where it is not like the other systems.** (Also in
DIRECTIVE.md. Three rows of the table in 4c were written against these and are wrong as goals:
"Getting programs", "Permissions", "The web".)

- **No installing.** A program is an ASMO object and carries everything it needs. Send it to
  someone and it runs; `erase` removes it. There is nothing to install or uninstall.
- **No permissions to ask for.** A program does its work and asks for no access. There are no
  administrator levels, no CMD / PowerShell, no pyramid: the shell is for the system's settings
  and functions, the desktop for programs, NET for the internet, META for games, 3D-accelerated
  programs and, later, intelligences. If a program needs another program or its data, the answer
  is a **relay** (a bridge program) between them, not a question to the user. Asking and being
  told "yes" guarantees nothing about what is then done with the data.
- **Open by presumption.** `view` on an object must show all of it: the whole code and all the
  data. The commercial case is the vDNA project: the data become virtual DNA-string chains that
  a constructor loads, so the code cannot be read because the object is not loaded the same way.
  Later even these chains are to be opened to ASMO code - probably by an AI, to verify a program
  before it spreads.
- **No web, no browser.** NinuxOS does not show the ordinary internet. NET is a super-cluster of
  machines that run NinuxOS. What matters is **protocols**: my messenger and your "lessenger"
  look different and speak the same protocol for messages, pictures, video, files; we know each
  other's handle. No cookies, no caches of other people's content, nobody's machine used as
  somebody's server.
- **The infrastructure of NET and META** lies in immutable blocks of space on the machines of
  the people (perhaps optional). Every NinuxOS machine registers when it is installed, cloned or
  copied - each for the next - and together they form an immutable chain that says where the
  data of NET and META are to be fetched from. Infrastructure node servers may exist; like the
  disks, they keep copies and can start from a copy. The space is set apart for the
  infrastructure only - not a mine for corporations.
- **Trust** is the build's key for now; later programs come from NET.
- **Ask** is the channel to intelligences: a relay with API keys, so that no browser is needed.

**To build:**

- [ ] **`data dump`** - a function of the context menu that was understood wrongly before and is
      not there: take the DATA out of an object and **keep it on the disk as a thing of its
      own**; the object is freed of it, the data are not deleted. Example: an interface object,
      a button, with a picture in it - `data dump` and the PNG that was inside is there by
      itself. (`dropdata` deletes; this does not.)
- [ ] **Silent backup of the user.** A backup pool, perhaps of changing size; a manager of the
      pool's space.
- [ ] **Touchpads and touch screens** - critical (agreed with 4c).
- [ ] **Languages**, as a system is expected to have them (with Unicode, 4c).
- [ ] **The battery**: a meter.
- [ ] **Settings**: the screen (wallpaper, themes), sound, the internet, Bluetooth, Wi-Fi, a
      direct tether from another device.
- [ ] **A file manager** that explains itself - an ASMO object made of HTML + CSS.
- [ ] **The desktop split** (multiboxing, as the word is used in Eve Online): one screen shared
      by 4 or 9 instances at once, each separate, all watched together as if they were 4 or 9
      machines, any one picked to work in. Example: camera feeds, each relayed through META or a
      program of one's own, full screen on its own desktop.

**What follows from the decisions (Claude):**

- "No permissions" and "nothing on the desktop reaches the shell" (4b) are met the same way: not
  by asking, but by what a program is *given*. Today every program is handed the whole table of
  the system's functions - saving over any object, starting and closing programs, sending keys.
  The table for a desktop program has to hold only what a program needs for its own work; the
  rest moves into relays. The keyboard on the screen for the shell is then a relay.
- A relay needs programs that live on (4a) - it has to be there while two others talk.
- "Programs come from NET" and "open by presumption" need `view` to show code as something a
  person or an AI can read - the same work as the source of the compiled objects (part 4).
- The chain of machines starts from what exists: `whoami` already keeps an ID, a generation, a
  parent and how many clones were made; the chained log is there.

## 4f. More from the owner, 11 October 2026

- [ ] **Two laptops joined by a USB-C cable** - a protocol of our own. The owner's design: the
      two do not play ping-pong (as `ping` does) but **check-mate**: a relay keeps count of
      which way the data go, and step by step the two change places - one sends while the
      other takes, then the other sends while the first takes (+/-, then -/+).
      What it stands on (Claude): on a plain USB cable one end must be the *host* and the other
      the *device* - that is why two ordinary laptops do nothing over it, and why Thunderbolt /
      USB4 can (there both ends are equals). USB-C itself has the swap the owner describes:
      the two ends can change who is host and who is device over the cable's own wire
      ("data role swap"). But the end that becomes the device needs a controller that *can*
      be a device, and most laptop ports are host only. So: possible where both machines have
      a port that can be either (to be read from each machine: `pci`, `usb`); not possible on
      host-only ports whatever the protocol. The half-duplex turn-taking itself - who sends
      now - is ours to design freely once a link exists; it fits docs/PROTOCOLS.md part 4
      as a fourth way for a parcel to travel.
- [ ] **A screen saver as in the film The Matrix** (the owner, 11 October 2026): the threads that
      fall from the top of the screen are the *real* processes of the kernel as they run -
      what the system is doing, written as the falling code.
      What it can be made of (Claude): the multiplexer knows which task has the turn and how
      many turns each has had (`mux_turn`, the record of a task); the log is a stream of real
      lines; the functions a program calls pass one gate (`api_guard` stands in it). A column a
      task, a letter for every call it makes, its speed the task's turns - nothing invented.
      It needs a place in the kernel that counts what passes the gate, and a program that
      draws; it comes on when no key and no mouse came for a while (Alt + * is the screen
      going dark; this would be the other choice).
- [ ] **Zipper** (the owner, 11 October 2026): everything of the system kept packed and
      ready; what is asked for is unpacked at that moment and started. If unpacking is nearly
      instant, everything that is not in use waits packed - and the whole becomes very small.
      "Dynamic zipper". Perhaps a function of the shell in the kernel.
      **Can it be done? Yes** (Claude), and the system is already half built for it:
      - Objects are not read at the start but "on first use" (the log says
        `[room] loaded on first use: NAME`). That one place - where an object is read from the
        disk when first asked for - is where it would be unpacked. Nothing else has to know.
      - Measured on the PC (v3.0.36): the 122 objects of the cabinet are 4.35 MB; packed they
        are 1.34 MB - **31%** (the wallpaper 1325 KB -> 524 KB, a picture 317 -> 39, a program
        of 128 KB -> 41). That is with zlib; the kind of packing that unpacks fastest (LZ4:
        about fifty lines of assembly, hundreds of MB a second) packs a little less, perhaps
        40%.
      - The steps: (1) the build packs each object and marks it packed in the table; (2) the
        kernel unpacks in the "first use" place - the Sentinel checks the object *after*
        unpacking, so the signed list stays as it is; (3) what the system itself saves is
        written unpacked at first, packed later; (4) "dynamic": an object not used for a
        while is dropped from memory and read again packed when asked for - this needs to
        know when an object is no longer in use, which the multiplexer knows for programs.
      - What has to be looked at: everything that reads an object's bytes straight from the
        disk without the "first use" place (`scan`, `recover`, `update`, the loader, which
        reads every object named in the table at the start - so the loader must unpack too,
        or the packed ones must be left for the kernel).
- [ ] **NET Express** - a program for making content for NET. With ready templates that do what
      the big ready systems do - a blog, a vlog, a shop - so that someone drops a whole site
      in at once. Not to be thought through yet.
- [ ] **Fast Reels** (the name is a first try) - a social network / widget of the kind of
      TikTok, in its dimensions and with its functions: everyone puts up what they want. And
      something like Instagram. Not a priority now. (With Socials and the protocols, part 5a.)

## 4e. More from the owner, 10 October 2026 (third)

- **Bags are folders, as on Android:** a small icon that shows what it holds; a click and the
  programs inside are there. That is what Bags is for: when the desktop is cluttered everything
  goes inside. A place for it in the bottom right corner.
- **More than one desktop.** Either: slide, as on a phone, and a new desktop opens. Or: a
  parallax desktop without an end, scrolled like a film strip - every column one frame of the
  strip, more added when needed.
- **Settings as the curtain of a phone**, on the PC too: pull the top of the screen, it comes
  down, pick the setting.
- **vDNA is the form for closed code.** A universal constructor will be made from the demo that
  is in git (the repository vDNA). A program or a file in this form cannot start by itself: it is
  like a strand of DNA with the materials needed to make the program object, without showing
  them to the user. The constructor makes it and starts it - and what it makes is again an ASMO
  object. Because users cannot see the code, programs and files in this form are checked by an
  AI for anything wrong.
- Open question (Claude): `data dump` - do the data come out as a new object in the cabinet, or
  as a file to the outside (a stick)? The PNG example fits both.

## 4b. From the owner, 10 October 2026 (first notes)

- [ ] **The fonts.** `assets/fonts`: Exo (the shell), JetBrains Mono, Russo One - the originals
      of v2.9.59. Write `tools/make_font.py` again (a .ttf -> the object `font`); find out where
      the other two were used.
- [ ] `kill NAME` is useless as long as leaving the desktop closes everything (4a, "programs do
      not live on"). Decide: programs stay open across shell / desktop.
- [x] `cores solo` and `bench`: the same results whatever is set. Found and changed in v3.0.21:
      `cores solo` (and `cores one`, `cores all`) were *refused* outside maintenance mode ("This
      changes the cabinet: enter maintenance mode first"), because the setting is kept in the
      table of the cabinet - so nothing was set, and `bench` measured the same thing. Now the
      setting is made for the session at once; only keeping it on the disk needs `maint`.
      In QEMU with 4 cores: shared work 130 ms against 420 ms on one core; after `cores solo`
      410 ms. The sharing itself works. On the owner's machine: run `cores` and `bench` again -
      if lines 7 and 8 are still alike there, `cores` says why (a core that did not answer).
- [ ] **At most 5 users.**
- [ ] **An instance of the system on every physical disk.** If one dies another starts. One is
      the *governor*: it leads and starts first. `governor swap` makes another one the governor;
      `governor sync` brings every instance to the governor's settings and updates. To think
      through before building: who decides when two instances both claim to lead; what is synced
      (the system only, or the users' objects too); what happens to changes made on an instance
      that was not the governor.
- [x] v3.0.23: **the keyboard on the screen of the shell** - `keyboard` puts five rows of keys on
      the bottom 11 lines (the text keeps to the lines above), a click types the key, Shift
      holds for one key; `keyboard` again takes it away. It is part of the system, switched on
      by the shell itself - not a program of the desktop that was given the way to the shell.
      Seen in QEMU with the PS/2 mouse (`test/qemu/q_v3_keyboard.txt`).
      Not there: Cyrillic on it; Ctrl and Alt keys; a USB mouse and a touch screen were not
      tried (their clicks come the same way out of api_poll, so they should work); a machine
      v3.0.24: a click in the bottom right corner of the screen (32 dots) brings it, so a
      machine with no keys at all can call it. (No mouse arrow is shown in the shell while
      the keyboard is off - with a finger that does not matter, with a mouse one aims blind.)
- [ ] **Nothing on the desktop may reach the kernel or the shell.** Today `NAME` in the shell
      starts a program of the desktop (calc ...) and a program can send keys (Keys does). The one
      exception wanted: a keyboard on the screen that can type into the shell - decide how far
      that is safe (it is a program that types commands).

## 5a. New: Socials

v3.0.11: the empty program is in the cabinet (`apps/Socials.asmo`), and the protocols it is to
speak have a first writing: `docs/PROTOCOLS.md`.

v3.0.36: **Socials is a program** (190 lines of PyTon, seen in QEMU). Your handle is
NAME@MACHINE (the name from Settings; eight letters made from the object `machine`). A message
is written as a parcel - the object `p_ID`, its DATA the text, its META the envelope of
PROTOCOLS.md (type:parcel, proto:nx.msg/1, kind:text, from, to, time, id, charset). It lists
every parcel in the cabinet that is from you or for you; Enter on one from someone else puts
its sender into "to". A parcel is carried to another machine by what the system already has
for objects (`share p_ID`, `send`, a stick) - that journey has not been tried.
- [ ] Not there: sending from the program itself (the network functions of py2asm are
      connected but not tried); `sig` (the kernel keeps Ed25519 to itself - a place in the
      table programs are handed is needed); parcels closed to others; pictures, files, video;
      groups; the list of known handles; more than the first six parcels on the screen.
- [ ] In QEMU the machine gets a new identity at every start (nothing is written to the
      image), so the handle changes there; on a real machine it stays.

The social network that comes with the system - a program of the desktop, written in PyTon.
Nothing is decided yet beyond that it must be made.

- [ ] What it is: people (the system already has users: `user add NAME LEVEL`), what they post,
      who sees it. Over Meta Net (`share`, `send`, `subscribe`, `broadcast` are there) or over
      a server of its own?
- [ ] What a post is: an object (DATA = the text or the picture, META = who, when, for whom,
      rating) - so that it is signed, rated and kept like everything else.
- [ ] Needs first: the network functions connected in py2asm (net_ask, net_answer, net_state),
      and Mail and Phone looked at - they already send things between machines.

## 6. New: the names of files - Greek letters

System formats get `.Ω` (Alt+234 on the numeric pad): a file with Ω is the system's and is not
to be touched. A proposal for the rest, to decide:

| ending | read | what it would be | today |
|---|---|---|---|
| `.Ω` | omega | a system object: only the system changes it | system `.asmo` |
| `.κ` | kappa | a part of the kernel, a kernel suit | `.kasm` |
| `.α` | alpha | a program of the user | user `.asmo` |
| `.π` | pi | PyTon source | `.py`, `X.Source.asmo` |
| `.φ` | phi | a page (HTML) | pages |
| `.θ` | theta | a theme / style (CSS) | themes |
| `.μ` | mu | media: a picture, a sound | image objects |
| `.δ` | delta | data and documents: a text, a list, settings | text / data objects |
| `.σ` | sigma | what is signed and checked: the Sentinel's list, keys | `sentinel`, `machine`, `netkey` |
| `.β` | beta | a backup or a container (the source container: `.β`) | `.nxc` |
| `.λ` | lambda | one function to plug in: a socket, a script | script objects |

- [ ] Decide the table. Inside the system an object has no file name - the ending matters where
      objects are files: in the project, on FAT32 sticks (`files`), in backups.
- [ ] The system's letters are Latin and Cyrillic: the Greek letters above must be added to the
      font, and the text encoding must have a place for them.
- [ ] Windows, git and FAT32 take these names (Unicode); check the build tools and NASM with them.

## 7. Tools

- [x] `tools/make_font.py` (v3.0.11): a .ttf -> the object `font` (8 x 16 dots, Windows-1251).
      `python tools/make_font.py Exo-Medium` writes build/font/ and a preview; `--use` puts it
      into the next build; `--back` takes it out. Exo has letters of different widths: in a
      cell of 8 dots it comes out small - look at the preview before `--use`.
      Open: does the shell draw with the object `font` or with letters inside the kernel?
- [ ] The build: the hash a source object carries (`hash:`, 12 hex letters) and its program
      (`source_hash:`) - how it is computed is not known; `sources` may call Bags OUT OF DATE.
- [ ] The build: how many lines the Sentinel's list may have (the kernel's limit is not read;
      103 now, 98 before).
- [x] The build makes kernel/Kernel.sym.inc anew from the kernel it has just assembled
      (v3.0.14), so the suits follow when code is added anywhere in the kernel. Tried on the
      PC with one `nop` under `cmd_version`: 1419 names moved, the four suits assembled against
      them. Whether such a kernel also *runs* is still test I of docs/TESTS.md - data of the
      kernel may hold addresses that are still numbers.
- [x] `tools/kdis/rename.py` + `tools/kdis/renames.txt` (v3.0.22): a line "OLD NEW ; what it
      does" and the name is changed everywhere - the kernel, Kernel.sym.inc, the suits,
      names.txt - with the comment above the function; the kernel and the suits must stay the
      same bytes or everything is put back. This is how item 21 goes on: every time a function
      is understood, one line.
- [ ] says.py takes only fn_, cmd_, api_, entry_ for the start of a function: one that got a
      real name is no longer a start for it. To change before says.py is run again.
- [x] `tools/kdis/says.py` (v3.0.14): above every function of the kernel and the suits, the
      texts it points at (299 of 940 functions have some) - a first step to names (21).

- [ ] `tools/build_disk.py`: objects of another size and new objects; build the image from nothing
      (no base image); the nasm pin of the old build (`tools/nasm.sha256`).
- [ ] `Puffus.exe`: a fresh machine identity for every stick (now every stick written from Windows
      is the same machine: ID, generation, parent).
- [ ] The source container is checked (SHA-256) but not secret. Lock it with a passphrase; and
      make it a program of the system as well: `source` in the shell that shows and unpacks it.
- [ ] Is 1 GiB from the start of the stick free for the system for good? Find where the cabinet
      grows to, and give the container a place the system knows about.
- [ ] The boot sector says "FAT12 diskette", so Windows mounts a NinuxOS stick and writes
      `System Volume Information` over sectors 19, 44, 45 of the kernel. Either a header Windows
      does not take for a file system, or keep those sectors free.

## 8. Known faults of v2.9.59 (not now)

- [x] Bags: a page fault when it is closed with Esc. v3.0.11: Bags is written anew (a folder, as
      on a phone) and compiled by the new py2asm; whether the fault is gone is to be seen.
- [x] Support (the page `donate`) showed Puffer's text: the page itself was lost. Written anew
      in v3.0.38; the Sentinel's line for it is made true by the build.

## 9. Lost, not on the stick

docs (ASMO_SPEC, GUIDELINES, MAINFRAME, SECURITY_REVIEW, V2_ASSESSMENT), lab/photon, lab/pse,
lab/py3d, Editor, the old tests' harness (test/harness.c), tools/asmo_gen.py, tools/make_font.py,
tools/relay/ninux_relay.py (Ask needs it). vDNA is safe in its own repository; the ancestors of
py2asm (up to v3.21) are in the repository PypyOS.
- [ ] **T146: Screacher, the mobile's talk by sound, made to work between real devices (2 December 2026; the owner:
"leave it for mobile todo, fix calling first").** v2 (M0.9.53) is right in simulation; between the PLAY and the
A35/laptop it is not yet heard well. Next: the self tests' results, then a tone ladder (each of the 19 tones sung
slowly, the page drawing how loud each arrived) to fit the tones to what the two devices pass; the PLAY's microphone
may carry Qualcomm's voice processing (noise suppression) that eats steady tones.
- [x] **T147: every program's colours by role, so that the light look turns them light too (v3.3.00; v3.3.07: the smooth letters follow the look too).** iOS day draws
the frames light; a program that asks for its colours by role (look_c) follows; one that still has numbers of its own
(Files: 0x1C1C2A, ...) stays dark inside a light frame. Go through apps/*.asmo: every fill/text colour a role.
- [x] **T148: the window's buttons on the right - option 2 (v3.3.00; done in v3.3.06 as a setting: Left / Right / Right, close outside).** Option 1 (now): white, green, red on the
left, where the kernel answers their clicks. Option 2: on the right (close at the far right); the frame draws them
there and the multiplexer's hit test must move with them (kernel/Kernel.kasm, mux; room: a suit).
- [ ] **T149: the scale for the Y520's 1920 x 1080 (v3.3.00; v3.3.06: the desk scaled 125/133/150%, smooth or sharp - to be seen on the Y520; later: letters drawn at the larger size for the programs that can, crisp instead of enlarged).** The desk and the programs are laid out for 1024 x 768.
Option 1: x1.25, option 2: x1.5 - as the mobile scales 390 to 480; the letters have the faces for it (a face per scale).
- [ ] **T150: windows that feel like iOS (v3.3.00; v3.3.07: the shadow; v3.3.10: the press darkening, the opening - left: the closing, the bounce).** The multiplexer already gives every window a surface of its own
and composes them: shadows that follow the window, a window that slides open and closed, a bounce at the end of a
pull, the press darkening a button (the mobile has all of them: pyton/examples/carry/phone.py, transit/fxframe).
- [ ] **T151: the page as the one unit of the mobile and the desk - the symbiosis (v3.3.00; the owner: "symbiosis
eventually is preferable").** A program's interface written once as a page (PARADIGM 5.1): a full screen on the phone,
a window on the desk; touch and the mouse one pointer, keys named actions. New programs this way first; the old ones
moved when they are touched anyway. Needs T123 (the shower of pages).
- [ ] **T152: infrastructure nodes, and the pension mode that makes a device one (the owner, 2 December 2026).**
*The owner's words, kept*: "we consider pension mode for infrastructure nodes, so there's an option to make it an
infrastructure node ... for example a digital phone relay - in Bulgaria those occupied a whole room in the building
where the village's mayoralty works; now obsolete, because analogue, but the same infrastructure model can be used.
Locally the network of the village can be the areal infrastructure node 5917, as the postal area codes - my number
could be 5917-361-362. My Wi-Fi could be any router, free or private; with Ninux Mobile it roots to the node 5917, so
when I call a friend from the same node, whenever he is near an access point or online through his SIM, I see he is
online, or on a call - or whatever his privacy says: Ghost Mode, not exactly blocked. Whenever a phone has a net
connection it registers to the nearest node, by asking the Wi-Fi router which is the local node, and registers
wherever that is held - in the mayor's house - and we call normally, cheaply or free over Wi-Fi. The relay can be
just a tablet, enough for the traffic: it ping-pongs devices to see whether they are awake and reachable. If need
be, 5917 relays to 1000 for a call to Sofia, and 1000 serves the local network of Sofia - 1000-1 for Zone B, 1000-2
Reduta, as the relays need: localizing the whole capital is hard, not impossible with the right planning. So the
analogue way becomes the same thing, but digital, within Ninux."
*What it is, in the system's own terms (Claude's reading, to be confirmed by the owner)*:
- **Pension mode**: a setting of a device (an old phone, a tablet, a PC) that retires it from personal use into
  serving: it runs no desk for a person, only the node - screen off, on the mains, up all the time. Option 1: chosen
  at Setup; option 2: a mode switched on later (Settings > Power).
- **A node** is a relay (PARADIGM 6.5: between two programs stands a relay - here between two people's devices)
  with a number: the postal code of its area (5917), a sub-zone after a dash where one code is too much for one node
  (1000-1 Zone B, 1000-2 Reduta). It keeps who is registered with it now and how they can be reached, answers
  "is 5917-361-362 awake?", carries a call's sound between the two (or only introduces them and lets them talk
  directly when they can), and relays up to another node for a number outside its area (5917 -> 1000).
- **A number** is the node's code and the device's own (5917-361-362). It is not an account (DIRECTIVE: no accounts):
  it is bound to the device's key (T130, Auth sealed by the machine's key), so a node knows the device, not a person
  with a password.
- **Registering**: a device with a connection asks the network it is on "which is the local node?" - option 1: the
  node announces itself on the local network (a broadcast every few seconds; any router carries it, free or private);
  option 2: the router itself is told the node's address (a name a router's settings can hold). Over a SIM's data,
  where no local announcement reaches, the device asks the node of its home code (5917) on the internet.
- **Presence**: online, on a call, away - or **Ghost Mode**: reachable for calls from those it allows, seen as
  offline by the rest; not blocked. The device says which; the node only repeats it.
- **The call**: sound over the network (Wi-Fi, a SIM's data) between NinuxOS devices - no modem needed, so it is
  also the way NinuxOS Mobile calls while its modem stays closed (T125).
*Questions for the owner before it is built*: who gives out the numbers under a code (the node itself, first come;
or its keeper); how a node finds the node of another code (a list kept by each, or asking up a chain 5917 -> 1000 ->
...); whether a call is carried by the node or only introduced; the sound's packing for slow links; what a node
must never keep (who called whom - privacy by default: nothing written to its disk).
*Not in scope, said plainly*: calls to ordinary telephone numbers and emergency numbers need the telephone network
(its operators); this is NinuxOS to NinuxOS.
- [ ] **T153: the room of the cabinet (the owner asked, 2 December 2026, what makes the drawers' size a problem).**
Three things of the disk's design (v2.9.59) meet: (1) every table - the cabinet's top and every drawer - has 63
places, a fixed 2 KB, and the kernel reads drawers only one deep (a drawer inside a drawer is not read), so the
count is 63 + 63 for every drawer in the top; (2) every object lies in one run of sectors between sector 490 and the
UEFI start at sector 32768 (0x8000, where the build puts the FAT volume the firmware starts from) - 15.7 MB in all,
while the stick has gigabytes (the locked source lies 64 MB in); (3) an object that grows is moved behind the last
one and its old room is not used again by the build, and the kernel's disk_find_room knows no end: it would write
past 0x8000 into the UEFI start. As of v3.3.01 the cabinet ends 28 sectors before it. Option 1: move the UEFI start
much further out (e.g. 1 GB, after the source) - the kernel and the build name it in one place each; option 2: the
cabinet goes on after the UEFI volume (a second region the tables may point into) - nothing moves, but disk_find_room
must learn the hole; option 3 (with either): drawers inside drawers read by the kernel, and room freed by a moved
object used again.
- [ ] **T154: past the limits of 2.9.59 - the cabinet for the system, the store for everything else (the owner, 2
December 2026: "why do we inherit 2.9.59 limitations still ... we're up for limitless drawers but secure for the OS,
and a database or database-like structure for the HDD or SSD ... functional objects and other simple formats - png,
avi, mp3 or any - stored in database manner, as this is actually very fast and does not require a specific system
with overheads; we even have such a facet in the system").** It takes T129 (decided 14 October: the drawers for the
system only, everything of the user in the database) and T153 into one plan.
*Why the limits are still there*: the core of the kernel is v2.9.59's, disassembled - it cannot move, has a few
bytes free, and the cabinet's format is written into its code (63 places a table, drawers one deep, an object one
run of sectors). v3 chose not to rewrite the core (PARADIGM 7.3) and built around it: suits for new kernel code, and
regions of their own for new things - the backup pool, the database's place, the guest, the texts. So the cabinet kept
its old shape, and the disk was cut into fixed stretches (docs: the object `diskmap`): cabinet 489 - 32767 (16 MB),
the UEFI volume from 32768, the guest 47104 - 65535, the pool 65536 - 98303 (16 MB), the database 98304 - 131071 (16
MB), the texts 64 MB in, the source 1 GB in.
*The plan - each part does what it is best at*:
1. **The cabinet stays the system's, and is given room**: locked, signed (the Sentinel), only the build and the
   Administrator write it; 63 places a drawer are enough for what ships with NinuxOS. Its end moves out: the UEFI volume
   and the guest go behind the texts (the kernel names the UEFI start in one place, the build in one), so the cabinet
   has 489 - 65535 (32 MB). Option 2: up to the database (48 MB) with the pool moved too.
2. **The store - the database's place made the home of everything of the user**: it already is a database on the
   disk (pyton/basedisk.ptn: a list kept twice, pieces that grow by steps and move, a write all or nothing, a sum for
   each, checked at every start). What it needs to hold everything: (a) **its size the rest of the disk** - on a stick
   what is left behind the source, on the machine's disk (T140) all of it, instead of 16 MB; (b) **a list with no
   end** - now a text in 16 sectors (a few hundred names): the two fixed copies only point to the list, which is a
   piece itself and grows like any table; (c) **big things in runs** - a film of 2 GB in many pieces, so nothing needs
   one stretch of the disk; (d) **every entry an object or a plain file as it is** - a PNG, an MP3, an AVI kept as their
   bytes with a small head (name, type, size, sum); no conversion, no file system: names and types, no paths;
   (e) **drawers with no limit** - a drawer in the store is an entry that lists others, so drawers in drawers, as deep
   and as wide as wanted.
3. **Programs from the store**: a program that does not ship with NinuxOS lives there; the desk shows the store beside
   the cabinet; starting one copies it into memory and hands it to the multiplexer (a function in a suit); it runs as a
   user's program (no system rights), its sum checked first; the Sentinel keeps judging the cabinet alone.
4. **Locked by the key (T140)**: the store on the machine's disk encrypted with the data key; the cabinet on the stick.
*Not changed*: no file system (PARADIGM 1.2), objects whole (1.3), the database's own place (its owner's exception) -
it only grows to be the place.
*Order*: 1 first (it unblocks the system now: 28 sectors are left), then 2 (a, b, d), then 3, then 2 (c, e), then 4.
- [ ] **T155: the relay network - reach a person by number, over Wi-Fi relays (the owner, 3 December 2026: "you
don't patch the ship, you make the water dry instead so we don't get wet all of us").** A Ninux number per user
(`00359-5917-361-362`: country, region, a personal part generated from the details asked at registration), registered
at a home relay (the user's router with relay firmware); on a compatible guest relay the device tells its home relay
where it is, so a call to the number is forwarded there. Calls, texts, images, GIFs, files and functional objects go
the same way. Relays negotiate the protocol at every handshake from a family of variants and keep a cache of their
states; a breach starts a signed patch wave relay to relay (sessions on the broken protocol paused or dropped) until no
link is exposed - the network is patched, not every device. A tree of master relays: country, county, city,
neighbourhood, building. Written up in docs/RELAY_NET.md (with what is to be decided: who signs patches, home relays
behind home connections, abuse, emergency calls, law). Joins T118. Not begun: the owner decides when.

## 10. The second list (the owner, 4 December 2026) - begun when the first is done

- [ ] **T171. Every kind of assembly** - "is support for all variations of assembly added?" [Claude: today one: x86-64
  in NASM's Intel syntax (the kernel, the suits, what py2asm writes; PyTon's targets ninux and win64). To add: the
  other spellings of x86 (GAS / AT&T, MASM, FASM) read and turned into NASM; then other processors (ARM64, RISC-V) -
  with T121 (a kernel for every architecture).] [The owner: later - there is nothing for them to run on yet; when
  there is, they are tested. PyTon's win64 target builds a PyTon program as a Windows program (to try PyTon on the
  owner's PC); it does not run Windows programs on NinuxOS.]
- [ ] **T172. The world's languages turned into ours: CyTon, SharpTon, JasTon, JayTon ...** - "on languages like C,
  C#, Ruby, JavaScript, Java, the most spread back-ends, add transpilers - CyTon, SharpTon, JasTon, JayTon". [Claude:
  each a transpiler into PyTon (or straight into ASMO), as PyTon is into asm: CyTon (C), SharpTon (C#), JasTon
  (JavaScript), JayTon (Java), and one for Ruby (a name from the owner). The most spread back-ends first - the owner
  to say which. With T160 (the programs of the world ported) and T165.]
- [ ] **T173. Tricks of speed for the CPU, the GPU, memory and the disk** - the owner, the same day. [Claude: to be
  listed with measures - e.g. the CPU: SIMD in PyTon's hot loops, the cores (`cores all`); the GPU: T142, T92; memory:
  big pages, the zipper (T127); the disk: reading ahead, the cabinet's objects in order.]
- [ ] **T174. The foundation start: the computer keeps only a foundation, the system comes with the stick** - "only a
  pushing foundation is written into the computer, and the whole system loads when the stick is put in the port; we
  will talk it through". [Claude: to talk through with the owner first. Joins T74 (the start proved), T140 (the data
  locked to the stick), T88.]
- [ ] **T175. TrashStation - a console of old iron (the owner, v3.3.75; to talk through, it has a side of hardware)** -
  a version of NinuxOS for old machines: an old laptop out of its case (as the Y520) goes into a printed TrashStation
  box, starts from a signed stick, takes controllers, runs emulators and games. Crossbreed: also installed beside a
  working system. The **trashmeter**: a benchmark says what the machine can play, the market offers that. A
  **trashjam** fills the market - every game with its sources, kept, and its maker paid. Only the system sold; the
  rest made by users (boxes for the printer, stands); a kit: the stick, a Wi-Fi adapter, a controller, a stand, the
  box. Needs of the system: network drivers, controllers (USB HID game pads), sound, the screen; no more.
  [Claude: emulators with open sources exist - for SNES bsnes/higan and Mesen (GPL 3: may be sold, its sources then
  open with it), snes9x (its licence forbids selling - not for a sold system). Porting one needs C (T172 CyTon or a
  C compiler on NinuxOS) and a frame clock, sound and pad of ours. Games: only those whose rights the maker gives
  (trashjam, homebrew) - old games' ROMs belong to their makers. Joins T171, T172, T173 (speed), T174 (the stick
  start), T50 (the store), the Bench suit (trashmeter).]
- [ ] **T176. Widgets - small things that live on the screen, not programs (the owner, v3.3.79)** - no buttons, no
  bar, no close: rounded rectangles (as on iOS), little sub-applications one puts on an empty place of the screen to
  watch all the time. Which are seen is chosen in the system's settings (Switches or Looks), not by opening them.
  The first, to try the way: an analog clock. [Claude: the desk draws them under the windows, on the desk's own
  layer; each a small object (META `kind: widget`, its place and size kept), drawn by the desk at its own pace
  (a clock once a second) - no task of its own, no window frame.] [v3.4.06: the first - the clock (clockw), drawn by Desk2 once a second, turned on in the desk's menu. Left: more widgets, a place of the user's choosing, the choice in Looks.] [v3.4.13: three more - the calendar
  (calendw), the battery (batteryw), a note (notew, the text object `note`); all four chosen in Deskset (the desk's
  parts), kept in widgets_on; the new ones lie in the drawer archive, found by name. Left: a place of the user's
  choosing (dragged), a widget of the network (the weather).]
- [ ] **T177. Sharing peer to peer - the NinuxOS network's own way to give apps, games and files (the owner,
  v3.3.80)** - an app shared in the NinuxOS network is in the official list, and the machines nearest seed it, so it
  comes fastest. Not seen as a torrent program of its own: the store is its face. The owner's central computer has
  everything from the start and seeds for all at first; the default way of verified sharing is P2P. [Claude: a
  blockchain is not needed for it - what proves a piece is the build's signature over the list (an app's name,
  version, SHA-256 of each piece), as the Sentinel's list and `strain` already do; peers only carry signed bytes, so a
  bad peer can waste time, never change an app. Joins T50 (the store), T76 (signed, never older), T78 (machines by
  their key), T77 (a ceiling for one stranger), the Network suit.]
