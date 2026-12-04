# NinuxOS - the facets (modules) of the system, one at a time

Written 30 November 2026, at v3.2.34 (+ the two T125 work-in-progress commits). The owner: "if not entirely
modular and self-dependent it should be, so when we do updates or patches we only focus on one facet at a time,
testing one facet/module/object at a time."

Every facet below is a unit that is changed and tested alone. For each: the files, what it depends on, the line it
talks to the rest through (its **contract**), how it is tested by itself, and how self-standing it is today:

- **OWN**: it stands alone; a change here cannot break another facet if its contract is kept.
- **TIED**: its own files, but bound to another facet's insides (fixed addresses, shared sizes, copied code).
- **MONO**: part of one large piece; a change anywhere in it can break anything in it.

## The layers

```
  apps, pages, desktop (PyTon .asmo)        P1 P2 P3            - OWN, talk only through the API
          |  compiled by                    T1 T2 T3 + L1 libs
  the system API (table of slots)           A1                  - the seam; not yet written down whole
          |
  kernel core + extension + New.kasm        K1 K2               - MONO (recovered disassembly)
  kernel suits (KASM, fixed addresses)      K3                  - TIED
  boot (BIOS / UEFI)                        B1 B2
          |  laid out on the disk by        D1 (build_disk.py), released by R1 (release.py)

  the phone (ARM Linux, Sony kernel)        M1                  - OWN, a separate line entirely
```

## The facets

| ID | Facet | Files | Depends on | Contract | Tested alone by | State |
|---|---|---|---|---|---|---|
| B1 | BIOS boot sector | `boot/Boot.kasm` (220 lines) | D1's disk layout | loads the loader at 0x7E00 | QEMU: reaches the loader | OWN |
| B2 | UEFI start | `boot/Uefi.kasm` (790) | D1 (FAT volume in the image) | `\EFI\BOOT\BOOTX64.EFI` hands over to the kernel | QEMU with OVMF | OWN |
| K1 | Kernel core + extension | `kernel/Kernel.kasm` (51 698 lines; the current kernel - the same one the Y520 runs) | everything below the API | the API table (A1) | NASM: same bytes; QEMU: shell + desktop start | **MONO** |
| K2 | Kernel additions | `kernel/New.kasm` (6 298) | K1's internal labels | appended at the end of the extension | as K1 | TIED to K1 |
| K3 | Kernel suits | `kernel/suits/*.kasm`: Tools (0x30000), Sound (0x80000), USB12 (0x82000), Network (0x86000), Words (0x8E000), Chips/Rays (0x96000), Puffer, Tuner, Bench, Light | K1's functions, by address | each suit at its fixed address and size | NASM same bytes; the suit's shell word in QEMU | TIED |
| K4 | Kernel seeds | `kernel/seed/` Seed, Trainman, Vatman | K1 | - | - | to be described |
| A1 | **The system API** | `pyton/platform_ninux.inc` (223), `pyton/ninux_system.inc` (1 428); written down in **docs/API.md** | K1 | 44 places of one table, `+0x00 ... +0x158`, and the numbers of the multi-places | `apps/Apitest.asmo` | written down (v3.2.35), **proven on the Y520 by Apitest test v5 (v3.2.37)**; open points listed there |
| T1 | PyTon compiler (x86-64) | `pyton/py2asm.py` (1 486), `prelude.py` (1 657), `runtime.inc` (1 176), `asm.py` | A1 (through the .inc) | PyTon in, ASMO v4 object out | `pyton/test.py`, the examples | OWN |
| T2 | Other CPUs | `pyton/py2many.py`, `pyton/many/` (arm, arm64, avr, hppa, alpha ...), `asm2many.py` | T1's front | PyTon in, program for that CPU out | `pyton/many/RESULTS.md` | OWN |
| T3 | Dialects | `pyton/clike.py` (716) + 5-line `c2asm`, `c++2asm`, `c#2asm`, `java2asm`, `js2asm` | T1 | a dialect in, PyTon out | `pyton/test_dialects.py` | OWN |
| L1 | PyTon libraries | `pyton/look.ptn` (34 programs use it), `notices`, `formats`, `sql` (2 198), `tables`, `based*`, `parcels`, `reach`, `serve`, `locked`, `packed`, `vdna`, `libload` | T1, A1 | functions a program imports | `pyton/examples/*_example.py` | TIED: compiled **into** every program that imports them, so a change to `look.py` changes 34 objects |
| P1 | Desktop | `apps/Desk2.asmo` (1 292), `pages/Curtain`, `Taskbar`, `Deskmenu`, `Context` | A1, L1 look | a program like the others, run first | QEMU: desk starts, icons, taskbar | OWN |
| P2 | Pages (HTML + CSS) | `apps/Pages.asmo` (949), `apps/Interfacer.asmo` (801), `pages/*.asmo` (HTML) | A1, L1 look | a page object shown by Pages | `pages/Sample01-25` | OWN |
| P3 | Programs | 60 in `apps/`; 13 of them are 59-line placeholders (Airxonix, Bible, Blender, Cloud, Codex, Ftp, MarsCraft, Nether, Nizon, Vedit, Vplay, Vps, Webcam) | A1, L1 | sockets `draw`, `open` (+ named) | each run alone in QEMU | **OWN** - the most modular facet already |
| S1 | Protection | Sentinel (`build/objects/sentinel.asmo`, words in Words/Tools), `apps/Auth.asmo`, `tools/source_container.py`, `pyton/locked.ptn`, the build's signing | K1, D1 | what may run; what is locked | `apps/Stranger.asmo`, `test/tamper.py` | TIED to D1 and K1 |
| U1 | Updates (vDNA) | `tools/vdna.py`, `pyton/vdna.ptn`, `apps/Construct.asmo`, the `strain` word | D1, S1 | a signed strain holding only the changed objects | `strain NAME` in QEMU (seen v3.2.26) | OWN |
| D1 | The disk image | `tools/build_disk.py` (1 306) | every facet above | one `disk.img` with the cabinet | `test/check_disk.py` | the one place all facets meet |
| R1 | Release | `tools/release.py`, `tools/pack_git.py` | D1, git | notes in, a tagged, pushed version out | one release | OWN; plain push since v3.2.35, `--sealed` for the archive |
| M1 | The phone (Xperia PLAY) | `pyton/examples/carry/*` (screen, loader, shell, probes), `tools/carry.py`, `fastboot.py`, `adb.py`, `pipe_send.py`, `docs/XPERIA_PLAY.md` | T2 (armlinux), Sony's 2.6.32 kernel | an ARM Linux init; constructs fed over USB | `fastboot boot`, then `pipe_send` | OWN; the dual boot and `flash` are written, **not tried** |
| X1 | Engine lab | Photon (`Light`, `Rays` suits, `docs/PHOTON.md`, `ENGINE_LAB.md`), `pyton/eu.py` (Intel GPU), `apps/Doom.asmo`, Asmoncraft | K3, A1 | - | its own demo | experiments |
| X2 | Languages of the interface | `lang/*.tsv` (es, hi, ru, zh), `tools/lang.py`, `tools/texts.py` | D1 | text id -> text | - | OWN |

## Where it is not modular yet (most important first)

1. **The kernel (K1) is one piece.** It is the current kernel - 58 commits and some 46 700 lines of work since
   October are in it - but its file began as a reading-back of the compiled v2.9.59 when the source was lost, and
   that shows in its form: many names are still addresses (`fn_ADDR`, `L_ADDR`) and about 41% of it is rows of bytes. Nothing in it may move
   (TODO.md, "Can the kernel be moved?"): the core is checked by SHA-256 and its size is a number in the loader,
   and new code only goes at the end (K2) through calls exactly as long as what they replace. Every kernel
   change is a change to the whole kernel.
2. **The suits (K3) sit at fixed addresses with fixed room.** They call the kernel by address and live in low
   memory (Chips may reach only 0x9D000). A suit is its own file, but it is tied to one exact build of K1.
3. **The API (A1) is the real seam but is not written down as a contract.** Programs reach the system only
   through the slot table, which is good. But the meaning of some slots was guessed from old programs, two
   slots carry many functions by a number in `edi`, and nothing says which version of the table a program
   needs.
4. **The libraries (L1) are copied into every program.** A change to `look.py` means 34 objects change.
   `serve.py` and `libload` (v3.2.11-12) are the start of shared libraries; neither was run in QEMU.
5. **Stale doubles.** `apps/*.other@0x....asmo` (Asmoncraft, Interfacer), `pages/Deskmenu@0x442200.asmo`,
   Notepad beside Npad, the old Calc and Chronos, and compiled outputs kept in git (`objects/*.asmo.kasm`,
   `build/objects`, `build/add`: 427 files, about 15 MB). They make "which file is the real one" unclear.
6. ~~**The release (R1)** followed the 14 October decision (sealed archive only, chat in git).~~ Done 30 November
   2026: plain pushes to GitHub again, the chat stays off git.

## The way a patch goes (one facet at a time)

1. One facet is picked; its row above says its files and its test.
2. Claude writes the change in that facet only, and says the one test to run.
3. The owner runs that test (QEMU or the Y520, or the phone for M1) and reports what is seen.
4. Claude fixes what failed, in the same facet. When it passes: a release, a push.

A facet that changes its **contract** (the API, a suit's address, a socket's name) is the only kind of change
that needs the facets on the other side tested too.

## The order proposed

1. ~~**R1**: `release.py` pushes plainly to GitHub, no chat zip, no sealed archive by default.~~ Written; tested by
   the next release.
2. ~~**A1**: the API written down whole (`docs/API.md`)~~ Written, with `apps/Apitest.asmo`; to be run by the owner.
3. **P4 clean-up**: the stale doubles out of the repo, compiled outputs out of git (the build makes them again).
4. Then the owner's choice of direction:
   - **K1 made movable** (chosen 30 November 2026; v3.2.38 step 1 of 3, see TODO.md): the kernel had 8 bytes left on
     the disk and 12.8 KB in memory. Done by v3.2.42: the extension runs at 1 MB (room 1 MB), packed on the disk -
     87 KB free in the kernel's sectors. Next: new kernel work as suits. This is the road to "any bare metal": with the kernel behind a
     written API, a kernel for another CPU only has to give the same slots.
   - **M1 the phone**: try the dual boot (written, not tried), then the microSD loader.
