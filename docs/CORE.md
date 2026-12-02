# The core of the kernel: what v2.9.59 left, what was done, what is left (v3.3.04)

The owner (2 December 2026): *"imperative for core replacement with new core that can do everything the same but is not
stagnant to v2.9.59 constraints, take notes what is done how, and we need new core we can work with and update without
thinking such limits ... test everything is consistent and up and running the same as latest."*

## 1. Where it stood

`kernel/Kernel.kasm` is the kernel of v2.9.59 recovered from its bytes (tools/kdis/kdis.py): names by address
(`fn_ADDR`, `L_ADDR`, `d_ADDR`, `v_ADDR`), data the disassembler could not read as `db`. It has two parts:

| part | where it runs | what it held | why it could not grow |
|---|---|---|---|
| the core | 0x7E00 - 0x15100 | the loader (16 and 32 bits), the switch to 64 bits, the UEFI door - **and the whole body of the kernel**: its main loop, the shell, the cabinet, the drivers, the API | the page tables lie at 0x18000; the 16-bit loader must lie in the first 64 KB; some places were numbers, not names |
| the extension | 1 MB (since v3.2.40; packed on the disk since v3.2.42) | what was added after v2.9.59 | could grow to 1 MB, but its packed form waited at 0x50000, under the stack: 192 KB at most |

So everything new went into the extension, into suits, or into fixed stretches of the disk, and the body of the
kernel - where the cabinet's format, the shell and the drivers are - stayed frozen.

## 2. What was done

**K2 (v3.3.04): the body of the core moved to 1 MB.** Everything of the core that is not needed before 64 bits begin
(lines from `start_code_copy` to just before `ext_ok`: about 49 KB of code and data, 7 666 names) is now inside the
extension's section, right after its head. Not one instruction of it changed - the same lines, at a new place. What
stays low is only what must: the 16-bit loader, the 32-bit switch, the first 64-bit steps, the UEFI door, `ext_up` (which
unpacks the rest), and the extension's SHA-256 with its flag. The core went from 53 904 bytes to 4 752.

What had to be put right for it (each found by reading or by the build's own checks):
- `d_08506` - code of the UEFI path the disassembler kept as bytes - held a jump to `L_08754` as a number (E9 and a
  distance). It is written as `jmp near go_up` now: the same five bytes, by name. `L_08754` became `go_up` and stays low.
- `d_08b60` - the table of the `colors` command - held the places of its four names ("classic", "matrix", "amber",
  "paper") as numbers (0x8BD4 ...). They are `dq d_08bd0 + 4` and so on now: they move with the body.
- **The places modulo 16.** The old code has data the processor wants on 16 bytes (Photon's, for one); the build stops
  if any old name is not where it was modulo 16. So the body begins at a place padded to keep it so, the five bytes
  where `go_up` was are kept as five nops, the core's tail is padded, and the extension's own part starts on 16.
- **The extension's SHA-256.** The kernel checks the extension at the start; the body now lies in the extension, and the
  start writes the body's data before the check - so the check (`ext_log`) and the build both hash only the extension's
  own part, from `ext_tail` to its end. The extension's head says where that is: `NXEXTT` and the distance, right after
  `NXEXT1` and its length.
- Searched for and not found: any other number in the body that points into the body (every operand and every `db` run
  was scanned for values in the old range); code kept as bytes in the body; checks of "is this address in the core"
  that would refuse the body at 1 MB (the crash report counts the whole extension room as kernel code since v3.0.21).

**K3 (v3.3.04): the packed extension waits at 16 MB.** The loader copied it to 0x50000 (192 KB before the stack);
with the body in it, it was 163 KB of 192. Now `loader_ext_stage` (16 bits, low) copies it to `EXT_STAGE` = 16 MB by
the BIOS's move (int 15h, 87h - the loader already moves the objects so), 32 KB at a time; the UEFI start puts it
there too (boot/Uefi.kasm; its own buffers above 17 MB now). It may be 1 MB packed. The old `loader_ext_place` is a jump
to the new one and a nop, so that nothing before the UEFI door moves (the door's address, 0x8423, is still a number
in its mark).

## 3. How it was tested

Two images built here from the same sources, with a passphrase and a key made for the test only (and deleted): one
with the old core, one with the new. The same QEMU scripts on both; `tools/qemu/compare_runs.py` sets the runs side by
side (the serial log line by line, every number of three digits or more taken as equal; the pictures dot by dot).

| script | what it does | the serial log | the pictures |
|---|---|---|---|
| test/qemu/q_v3_core.txt (BIOS) | the start, `version`, `sentinel`, `colors`, `cores`, `room`, `ls`, `autotest`, `help`, `desktop`, a menu | 169 lines, the same | 5 the same; 3 differ only in a speed measured, an object's address in memory, one digit of a report's size |
| a UEFI start (OVMF) | the start, `version`, `sentinel` | `[ext] ... SHA-256 ok`, `167 system objects checked - all genuine` | the shell as before |
| q_v3_photon.txt (4 cores) | Photon, five ways | the same | the scenes the same; the lines of the start further on (the machines ran side by side, the new one was ahead) |
| q_v3_cores.txt, q_v3_base.txt | cores and bench; Base | the same | the same but for how far the start had come |
| a window (Desk2 > Files) | the new look of v3.3.00 | - | the frame with the white, green, red buttons; the title and the names in Inter; the text smooth |

Not tried here: a real machine (the Y520), USB, the network, `update` and `puffer` (they copy the kernel's sectors as
they are - the sectors are still 480, so they should not care).

## 4. What is still of v2.9.59, and the way past it

| limit | now | the way |
|---|---|---|
| the body of the kernel | free: it lies at 1 MB with the extension and can grow as the extension can | - |
| the extension's room in memory | 1 MB at 1 MB (the objects begin at 2 MB) | move `OBJ_BASE` up (the loader, the UEFI start, `memory_ok`) |
| the packed extension | 1 MB at 16 MB | - |
| the kernel on the disk | 480 sectors (240 KB) before the cabinet's table at 481; 168 KB used | the loader reads more from elsewhere (the table stays at 481) |
| the suits | fixed slots under 1 MB (`SUIT_ROOM`: 0x30000 ...) | suits above 1 MB, as K1 step 2 planned |
| low memory | the page tables at 0x18000, the buffers at 0x41000, the stack at 0x80000 - fixed places | they do not limit the code any more; left as they are |
| the cabinet's format | 63 places a table, drawers one deep, 16 MB of the disk | **its code is in the body now and can be changed**: T154 |
| the names | most are still the disassembler's (`fn_ADDR`, `d_ADDR`) | named as they are read; a name changes nothing |
| the old data's alignment | every old name keeps its place modulo 16 (the build checks it) | stays until each such datum has an `align 16` of its own |

## 5. How to work in the core now

- New kernel code: anywhere in the body or the extension. Code put *into* old code must be a multiple of 16 bytes
  long (pad with nops) - the build says which name moved if not.
- Code that must run before 64 bits, or before `ext_up`: only in the low part (it must stay under 64 KB and under the
  page tables at 0x18000 - 4.7 KB of the 64 KB are used).
- Never a number for a place in the kernel: a name. The two numbers left are low and fixed: the UEFI door's
  0x8423 (it never moves: nothing before it changes) and the GDT's base in `d_08538` / `d_08568`.
- To prove a change of the core: build twice (old and new) with `--out`, run `test/qemu/q_v3_core.txt` on both, and
  `python tools/qemu/compare_runs.py OLD NEW`.
