# NinuxOS - handoff (4 December 2026, v3.3.43)

For whoever picks the work up next - another assistant, another session, or the owner himself. Read this first,
then the top of `TODO.md`, then the documents it names for the task at hand.

## 1. Where we are

- **Version 3.3.39**, branch `main` of `github.com/luskos/NinuxOS`; the owner's copy is
  `C:\Users\Vatlot\Desktop\Ninux\NinuxOS_v3`. Every release is a commit; `CHANGELOG.md` has one line a release,
  `TODO.md` the long note of each (newest at the top of the release list) and the open tasks (`- [ ] **Tnnn`).
- **115 tasks open, 34 closed.** The full list with the owner's own words is in `TODO.md`.
- **Last done** (this week, v3.3.06 - v3.3.22):
  - windows: buttons left / right / mirrored (T148), the desk scaled for 1920 x 1080 (T149), the resize outline (T05),
    shadows, the press and open effects, 3D buttons in Japanese colours white / midori / beni-hi (T150, part)
  - the login screen (`apps/Login.asmo`), icons and clock in their own letter faces
  - Doom with real textures and flats (T99, part)
  - star scripts in Deskoff (T143)
  - Explorer browses USB sticks: FAT and exFAT, reading only (T145, part)
  - **the store (T154), steps 2 - 5** - see `docs/STORE.md`: a sealed, hidden, power-cut-safe store from 4 GiB to the
    end of the stick; Base keeps its tables in it; programs reach it only through **the keeper**
    (`apps/Keeper.asmo`, `pyton/storehere.ptn`), each in a drawer of its own name, who asks told by the kernel
  - **T155, the relay network** - the owner's design written up in `docs/RELAY_NET.md` and the README. Design only.
  - **v3.3.20, T154 step 5b (first half)** - Explorer shows the store and hands a text to Npad (`docs/STORE.md`, 8);
    programs started by `spawn` are now known to the keeper (they were not answered at all before).
  - **v3.3.21** - F4 in Explorer keeps a program of the cabinet in the store with its SHA-256 (`docs/STORE.md`, 9).
  - **v3.3.22** - a program of the store started from it with a user's rights (`docs/STORE.md`, 10). T154 step 5b done.
  - **v3.3.23 - v3.3.25, security** (the owner: "go with security, then QC in QEMU"): the Sentinel fails closed; refusals
    say who; secrets compared in even time; the Ask relay checks memory (T71); the keeper holds a program that writes
    more than 200 things a minute (T86); keys forgotten at power-off and restart (T84). QC batch run - `docs/QC.md`.
  - **v3.3.26 - v3.3.27, interface**: more windows follow their size (T05/T106; tools/planned.py's template), a window
    closes into its middle (T150); QC batch run.
  - **v3.3.28 - v3.3.29, formats** (T54 done): Reader reads .xlsx, .pptx, .epub, .html, .rtf, .gz, .ods, .odp
    (pyton/packed.ptn), and UTF-8 is shown in the system's letters (Windows-1251) - Bulgarian as written. QC run.
    T12 - T14 wait for Interfacer (a locked text).
  - **v3.3.30, languages** (T156 - T159): the languages in the drawer `locales` at the top (the kernel sees only the
    top's drawers); the programs' own texts translated (they ask the kernel: programs function 0x11 with 1);
    235 texts each in Spanish and Russian; a language TREE per language and Langs (drawer system) to change it -
    "like a subtitle file"; PyTon's libraries are .ptn (pyton/ptn.py runs them under Python). Every release that
    adds screen texts runs tools/texts.py and writes the new ones (T159). Left of T156: a program's section out as a
    pack of its own and in again.
  - **v3.3.31, kernel batch 1** (T75, T76): the cellar watches api_table and the IDT (a line out of the kernel stops
    the machine; only after `floors on`); the build signs its version into the Sentinel's list and `update` refuses an
    older system. QC run. New from the owner, written only: T160 (open programs of the world ported), T161 (naked
    files of every format), T162 (the suit of the system - facets worn in slots, WoW's character window).
  - **v3.3.32, kernel batch 2** (T70): SMEP on for every program's turn; off for the ring-0 desk and around hw_call.
    QC run. New, written only: T163 (shadows left after a window closes - seen in QC too), T164 (Bags' icons).
  - **v3.3.43**: the join code keeps up to 4 pairs (join_pa/_pb/_ps, loaded into join_a/_b/_side by join_load,
    put back by join_save; join_bar and join_service keep the pair worked on); join_drop at L_55704 (Kernel.kasm).
  - **v3.3.42**: work_turn turns SMEP on for the desk while it runs in ring 3 (d_16250); join_bar (called from
    scale_repaint_show) paints the divider; Deskoff and Interfacer follow their size.
  - **v3.3.41**: join_* in New.kasm (T104: Alt + J, the divider through window_corner / window_sizing, the
    other half following through window_snap -> join_follow; programs function 0x2B; pyton/join.ptn); Engine Studio
    laid out as the owner's picture (T126). **The owner tests himself now: no QEMU runs, only builds that compile.**
  - **v3.3.40**: programs, no kernel change: apps/Engine.asmo (T126, the studio of the 3D engine - the owner asked
    for it with a picture; next: Photon draws its view), apps/Printer.asmo (T103, port 9100), Npad (T100), Layers (T106).
    The owner's order for the P list: T91, T95, T99, T100, T103, T104, T106, T108, T114, (T125 on hold), T126.
  - **v3.3.39**: doors_move (New.kasm, from kpool_reclose after shield_map): the shield's doors in a read-only
    page of kpool (its 2 MB in 4 KB pages); Network suit's rings from kpool. T167 console mode written. The owner's
    concept: nothing reaches down the floors (memory floors-concept).
  - **v3.3.38**: kpool is a closed heap (16 MB, map in its first 5 pages, mem_free hooked, closed again after
    shield_map); 15 allocation sites moved (keys, Sentinel, hw_stack, keeper, window list, AHCI/USB/GPU rings).
  - **v3.3.37**: kpool (New.kasm) - 4 MB closed to ring 3 for program page tables, kernel stacks, +0xB0; the
    kernel heap over 2 MB is still open to ring 3 (shield_map). SMEP on the desk's turn triple-faults (left off).
  - **v3.3.36** (T69, T72): py2asm puts values apart (sections .text/.data/.tail, code ends at 0xFF0, 'CODE' tag
    before the end); nx_object closes code pages, mux_program_stack fences the stack; nx_mark modes 0-3.
  - **v3.3.35** (T69): NX on a program's own 8 MB - 4 KB pages (tables at +0x6000 of its own), all data but
    where code is copied (mux_program_code, nx_alloc 0xB0 bit 62 for libload); `switches` counts. T165 on hold.
  - **v3.3.34** (T164): Bags show the programs' own desk icons, fitted; taskbar bag places 58 dots.
  - **v3.3.33** (T163): a closed window leaves no ghost (whole-screen repaint). The owner's aim is at the top of the
    open tasks in TODO - weigh every task by it. New, written only: T165 (a Python game as a sealed vDNA program),
    T166 (RelayPlay over Wi-Fi).
    **Next**: what is left of the kernel needs a new layout of memory (T69 NX: code apart from data in a program's
    8 MB; T72 fences; SMAP; the desk as a ring-3 task) - then programs,
    then low priority; on hold stays on hold. QC goes in batches: add to `docs/QC.md`, run it at the end of a group.
- **Nothing is half-done in the sources**: v3.3.43 is committed and pushed, its sources in the owner's folder; his signed build (Puffus) is still to be made.

## 2. The owner's standing rules (keep them)

1. **The version goes up with every change**; each change is a release (`VERSION`, `CHANGELOG.md`, `TODO.md`).
2. **The standard is `docs/PARADIGM.md`**, and `DIRECTIVE.md` says how the work goes. No `class` in PyTon; programs
   are ASMO objects; PyTon is the whole back end; no file system - cabinet, drawers, the store.
   *Changed since DIRECTIVE.md was written*: the owner asks for testing in QEMU before a release.
3. **Security first, privacy first** ("most than anything"). Nothing of the user's goes to the log.
4. **The owner's signing key and passphrase (`build/key/`) exist only on his PC.** The passphrase is his and is never
   read, asked for or printed. Test builds elsewhere use a throwaway key that is deleted afterwards (section 4).
5. **A NinuxOS stick must not be put back into Windows**: Windows takes it for a FAT12 diskette and writes its own
   folder over the kernel.
6. **Don't touch MarsCraft** (T102) until the owner says so. T152 stays in TODO only. Mobile work (T125, T146,
   `VERSION_MOBILE`) is on hold.
7. When there is a choice, the owner usually wants **"option 1, then option 2"** - both, the safe one first.
8. Work uninterrupted; ask only when a decision cannot be undone.
9. Commits end with the attribution line of the tool that made them.

## 3. The layout, in short

| where | what |
|---|---|
| `kernel/Kernel.kasm` | the disassembled body of the kernel. Hooks in it are wrapped in `%ifdef PLAIN_KERNEL` and keep the same byte length; new code goes to `New.kasm` |
| `kernel/New.kasm` | the extensions: the programs function (api 0x118 → `split_service`, dispatched by `rdi`), `store_service` 0x26 - 0x29, `keeper_service` 0x2A, `hw_service` (hw 0 - 34) |
| `apps/*.asmo` | the programs, in PyTon. `apps/py2asm.txt` lists what is compiled; `apps/places.txt` where each goes (system drawer / archive) |
| `pyton/py2asm.py` | the PyTon compiler: the SYSTEM table (system calls) and LIBRARIES |
| `pyton/ninux_system.inc` | the system calls' assembly side |
| `pyton/*.py` | the libraries (storedisk, storehere, based, basehere ...) - tested under CPython by `pyton/examples/*` |
| `tools/build_disk.py` | builds the disk image |
| `tools/release.py NOTES.py` | makes a release from a notes file (`build/work/notes_33xx.py`, fields NEW, TODO, CHANGE, TRY, COMMIT) |
| `tools/qemu/qrun.py` | runs an image in QEMU from a script; `test/qemu/*.txt` are scripts |
| `Puffus.exe` / `build.bat` | the owner's build on his PC, with his key |

PyTon traps worth knowing before the first line:
- Strings end with a NUL byte.
- A library may have no module-level constants or state.
- A program must name in its own imports the names its libraries use.
- The first function of an object without `_` in its name is the socket the kernel calls - name helpers `_like_this`.
- Some files are CRLF (`pyton/basehere.ptn`) - keep their line endings.
- Short jumps out of range: make them `near`.

## 4. How to build and test (on a Linux box)

```
mkdir -p build/key && echo dry-run-only > build/key/archive.pass   # throwaway key - never the owner's
python3 tools/build_disk.py --out /tmp/t.img
cp --sparse=always /tmp/t.img /tmp/big.img && truncate -s 4700M /tmp/big.img   # the store needs > 4 GiB
python3 tools/qemu/qrun.py test/qemu/store_base.txt --img /tmp/big.img --out /tmp/out --write
grep -a "\[storetry\]\|\[base\]" /tmp/out/serial.log                              # and look at /tmp/out/*.png
rm -rf build/key                                                                   # always, afterwards
```

`test/qemu/store_keeper.txt` and `store_base.txt` are the last tests run (Storetry through the keeper; Base, then
Storetry). Expected: "its sectors asked directly ... 0", every step True, Base's drawer ".from, people".

Release: write `build/work/notes_33xx.py`, run `python3 tools/release.py build/work/notes_33xx.py` (without the
owner's key it records the papers and stops at the signed build - that part is the owner's), commit, push. The
owner then builds with Puffus on his PC.

## 5. What next - in the order it was going

1. **T154 step 5b** - done (v3.3.20 - v3.3.22). The owner (4 Dec): no QEMU run per step any more - finish the tasks,
   then one QC batch that tests everything. (The first half - what the user hands a program - is v3.3.20; Paint is still v2.9.59's object and takes
   nothing handed.)
2. **T154 step 6**: close the roll-back (an older sealed root copied back) with a counter outside the store - in the
   cabinet's sealed head or the TPM; then the store on the machine's own disk.
3. **T150, the rest**: the closing effect and the bounce.
4. **T145, writing to sticks** (reading works since v3.3.11).
5. **Doom (T99)**: the sky, things, doors.
6. **T05 / T106** in the older programs (resize, double-click to fill).
7. **T135** (update without a reinstall), **T140** (the key, step 2), **T142** (the GPU path / a demo in Photon).
8. **Security T69 - T90**: T73 is done for the store; the rest open.
9. Then the interface tasks, the programs, the protocols (T55 - T60, joins T155) and the languages.

## 6. A first message for the next session (paste it)

> We continue NinuxOS (github.com/luskos/NinuxOS, my copy at C:\Users\Vatlot\Desktop\Ninux\NinuxOS_v3). Read
> docs/HANDOFF.md first, then DIRECTIVE.md and docs/PARADIGM.md, then the top of TODO.md. We are at v3.3.43. Keep my
> rules in HANDOFF section 2 - above all: the version goes up with every change, test in QEMU with a throwaway key
> (never my key), don't touch MarsCraft. Go on with section 5 from item 1 (T154 step 6), release each step, and keep
> going down the list without asking unless something cannot be undone.
