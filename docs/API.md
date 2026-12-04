# NinuxOS - the system API: the one line between programs and the kernel

Written 30 November 2026 at v3.2.34 (A1 of docs/MODULES.md). Read from the kernel (`api_table` in
kernel/Kernel.kasm, `api_guard` and `split_service` in kernel/New.kasm), the runtime (pyton/platform_ninux.inc,
pyton/ninux_system.inc) and the compiler's list (`SYSTEM` in pyton/py2asm.py). Tested by `apps/Apitest.asmo`.

Everything a program does to the machine goes through this table. If it is kept, the kernel behind it can change,
be split into suits, or be written again for another CPU, and no program has to change.

## How a call goes

1. The kernel calls a socket of a program with `rdi` = the object itself and **`rsi` = the table**: 44 places of
   8 bytes, `+0x00` to `+0x158`. The runtime keeps it (`ninux_api`, `NINUX_SOCKET_ENTER`).
2. A system function of PyTon (`fill`, `text`, ...) is a small routine `sys_NAME` of the runtime that puts the
   values into `rdi, rsi, rdx, rcx, r8, r9` and jumps to its place: `NINUX_API 0x18` = `jmp [table + 0x18]`.
   The result comes back in `rax`. `rbx, rbp, r12 - r15` are kept.
3. A program runs in ring 3: its call enters the kernel through the gate of interrupt 0x80 with the place's number
   in `r11`. **`api_guard`** (the Sentinel's fence, v3.0.35) refuses some places to a program whose code is not in
   the build's signed list - it gets -1 (see "guarded" below). Everything else goes to the handler.
4. Some places do many things by a number: `+0x118` (programs), `+0x110` (the cabinet), `+0x138` (sound),
   `+0x150` (the network), `+0x128` (texts of the system). The number goes in `rdi`.

## The rules of the contract (from now on)

- A place keeps its meaning for ever. A function is never moved to another place, and a number of `+0x118` etc.
  is never given a second meaning.
- Something new is a **new number** of a multi-place (as `+0x118` has grown to 0x20), or a **new place at the
  end** of the table (`+0x160` onwards) - never a place in the middle.
- A function that changes the machine or another program is listed under "guarded".
- Not yet in the contract, to be decided: a version of the table that a program can ask for (today a program
  cannot tell an old kernel from a new one; a missing number of `+0x118` answers -1).

## The table

`P` = the PyTon functions that stand on the place. `G` = guarded: refused (-1) to a program the Sentinel does
not know.

| Place | Kernel handler | What | PyTon (`P`) |
|---|---|---|---|
| +0x00 | `api_print` | a zero-ended text to the shell's screen; `rdi` = text | (text-mode objects; not in `SYSTEM`) |
| +0x08 | `api_put_letter` | one letter to the shell's screen; `edi` | (text-mode objects) |
| +0x10 | `api_screen_size` | `rax` = width, `rdx` = height | `screen_w`, `screen_h` |
| +0x18 | `api_fill` | `fill(x, y, w, h, colour)` | `fill` |
| +0x20 | `api_image` | a picture: `rdi, rsi` = x, y; `rdx` = picture (width, height, dots); `ecx` bit 0: 0xFF00FF see-through | `image`, `image_part` |
| +0x28 | `api_image_fit` | a picture made to fit: x, y, width, height, `r8` = picture | `image_fit` |
| +0x30 | `api_text` | `text(x, y, text, colour, background)`; `r8` = -1: no background | `text` |
| +0x38 | `api_window` | `window(x, y, w, h, title)` | `window` |
| +0x40 | `api_poll` | `rax` = 0 nothing, 1 a key, 2 the mouse; a key in `rdx`; the mouse: `rdx, rcx` = x, y, `r8` = buttons | `poll` (then `key`, `key_mods`, `mouse_x`, `mouse_y`, `mouse_buttons` read what it kept) |
| +0x48 | `api_cursor_show` | the mouse pointer at x, y | `cursor_show` |
| +0x50 | `api_cursor_hide` | | `cursor_hide` |
| +0x58 | `api_ob_count` | how many objects the cabinet has | `ob_count` |
| +0x60 | `api_ob_by_number` | object number `rdi` -> its address (0: none) | `ob_meta`, `ob_size`, `ob_data`, `ob_flags`, `ob_state` |
| +0x68 | `api_ob_by_name` | object named `rdi` -> its address; its DATA at address + [address+0x10] | `meta_of`, `load_text`, `spawn`, `data_len`, `data_code`, `data_take`, `load_image`, `sound_play`, `ob_call` ... |
| +0x70 | `api_ob_meta` | object `rdi`, key `rsi` -> the META value (text) or 0 | `meta`, `ob_meta`, `meta_of`, `own_len`, `own_code`, `text_meta` |
| +0x78 | `ob_call` | the kernel's own call of a socket (`rsi` = 0: the first) | - (inside) |
| +0x80 | `api_ob_call` | object `rdi`, socket name `rsi`, two values `rdx, rcx` -> what it gave; -1: no such socket | `ob_call`, `ob_call_on`, `ob_text` |
| +0x88 | `api_procket` | a procket of an object | - (not used by PyTon yet) |
| +0x90 | `api_random` | `random(n)` -> 0 .. n-1 | `random` |
| +0x98 | `shell_same_word` | two words: `eax` = 1 if the same | - |
| +0xA0 | `api_ticks` | 100 a second | `ticks` |
| +0xA8 | `api_wait` | wait `rdi` ticks | - (not in `SYSTEM` yet) |
| +0xB0 | `api_memory` | `rdi` bytes -> `rax` = a block | the runtime's memory (`plat_alloc`) |
| +0xB8 | `mem_free` | give a block back (0: nothing) | - **the runtime never gives memory back** |
| +0xC0 | `api_log` | a line in the serial log | `log` |
| +0xC8 | `api_meta_lines` | the lines of an object's META | - |
| +0xD0 | `api_rect_save` | keep what the screen shows in x, y, w, h -> a number | `rect_save` |
| +0xD8 | `api_rect_restore` | put it back, once | `rect_restore` |
| +0xE0 | `api_ob_save` | save an object: `rdi` = name, `rsi` = address, `rdx` = size | `save_text`, `save_page`, `save_object`, `save_image`, `data_dump` |
| +0xE8 | `api_power` | 0 power off, else restart | `power` **G** |
| +0xF0 | `api_cabinet_changes` | a number that grows with every change of the cabinet | `cabinet_changes` |
| +0xF8 | `api_text_big` | x, y, text, colour, `r8` = size 1 - 4 (bit 8 bold, bit 9 fixed width) | `text_big` |
| +0x100 | `api_clip` | draw only inside x, y, w, h; `clip_off` uses the same place for the whole screen | `clip`, `clip_off` |
| +0x108 | `api_extension` | the services of the kernel's extension, a number in `rsi`; 0 if the extension is not trusted | - **G** |
| +0x110 | `api_cabinet_facts` | by `rdi`, below | `cabinet_top`, `drawer_first`, `drawer_count`, `save_rating` |
| +0x118 | `api_programs` | by `rdi`, below | many, below |
| +0x120 | `p_11099` | says the line about the processor's cores (if the extension is trusted) | - |
| +0x128 | `api_system_text` | a text into a 64-byte buffer: `edi` = a `system()` name's number, or 1000 + n: log line n | `system`, `logline` |
| +0x130 | `p_098a0` | not read yet (takes an address, a length, a size 1 - 4) | - |
| +0x138 | `api_sound` | `edi` = 2 a tone (`rsi` hertz, `rdx` ms), 3 stop, 1 a sound object (not connected) | `play`, `sound_stop`, `sound_play` |
| +0x140 | `api_fill_round` | `fill_round(x, y, w, h, colour, radius)` | `fill_round` |
| +0x148 | `api_desk_asks` | what the desk asks of the kernel: 1 Photon, 3 Puffer, 4 META, 5 Tuner | (the desktop only) |
| +0x150 | `api_network` | `edi` = 0 state, 1 ask (address, port, what), 2 the answer into a buffer | `net_ask`, `net_state`, `net_answer` |
| +0x158 | `hw_service` | **only in the table the kernel hands to the objects it runs itself in ring 0** (`acpi`, `lolz`): ports, memory, PCI, the embedded controller, ACPI tables, sectors (`rdi` = 0 - 14, New.kasm) | `hw`, `hw_text`, `battery` (through `acpi`) |

### +0x118 - programs (the number in `rdi`)

| No. | What | PyTon | |
|---|---|---|---|
| 0x00 | open a program as a task (`rsi` object, `rdx` socket, `rcx`, `r8` = the screen) | `spawn`, `open_with` | |
| 0x01 | how many places the multiplexer has (8) | - | |
| 0x02 | the name of the task in place `rsi` (48 bytes at `rdx`) | `task_name` | |
| 0x03 | focus: the keys go to place `rsi`, its window comes up | `task_focus` | |
| 0x04 | a number that grows when a task starts, ends or comes up | `tasks_changes` | |
| 0x05 | the focused place (0: the desktop) | `task_focused` | |
| 0x06 | whose turn it is / my own place | `task_mine` | |
| 0x07 - 0x09, 0x0B, 0x0D | in the kernel, not read yet | - | |
| 0x0A | close a program by name | `kill` | **G** |
| 0x0C | park a program | - | **G** |
| 0x0E | a key for the window underneath | `key_send` | **G** |
| 0x0F | split the screen: 0, 4 or 9 | `split` | **G** |
| 0x10 | the battery: per cent, state << 8; -1 none | `battery` | |
| 0x11 | the language (0: English again) | `language` | |
| 0x12 / 0x13 / 0x14 | a line for the shell / its state (0, 1, 2) / its answer | `shell_ask` (**G**), `shell_state`, `shell_answer` | |
| 0x15 / 0x16 | my window's width / height now | `window_w`, `window_h` | |
| 0x17 | show a picture of the program's own | `picture_show` | |
| 0x18 / 0x19 / 0x1A | the database's place on the disk: its size / read / write | `base_room`, `base_read`, `base_write` | |
| 0x1B / 0x1C | the relay: a text left for another running program / taken | `relay_put`, `relay_has`, `relay_take` | |
| 0x1D | the look that is on, told to the kernel | `look_tell` | |
| 0x1E / 0x1F | the wire to another machine's relay: send / has, take | `wire_put`, `wire_has`, `wire_take` | |
| 0x20 | sectors of the locked source container of the stick | `source_read` | |
| 0x21 | v3.2.65: the GPU of the guest (`rsi` = 4 values: 0 state, 1 commands in, 2 the picture out, 3 the renderer's name, 4 the servant's start number - v3.2.66) | `gpu_state`, `gpu_send`, `gpu_frame`, `gpu_name` (pyton/gpu.ptn) | |
| 0x22 | v3.2.67 (T130): Auth - the vault (kernel/Vault.kasm; `rsi` = 6 values: 0 my own field, 1 set one (system programs, the administrator's password), 2 an object's field names, 3 the machine's identity, 4 an Ed25519 signature checked, 5 all of an object's fields gone) | `auth_get`, `auth_set`, `auth_fields`, `auth_machine`, `auth_verify`, `auth_clear` | 1, 2, 5: the kernel checks the Sentinel's list itself |
| other | -1 (`split_service`: "no such number") | | |

### +0x110 - the cabinet (the number in `rdi`)

0 the cabinet's own count (`cabinet_top`), 1 all objects, 2 (`rsi` = a drawer) its first object and how many
(`drawer_first`, `drawer_count`), 4 an object's rating, 7 ... (not read).

## Found by Apitest on the Y520 (30 November 2026)

**Test v5 (v3.2.37) passed whole on the Y520, in both modes (the owner, 30 November 2026).** The table holds.

- A program compiled by py2asm has **no DATA**: its object's DATA and META start at the same place
  (`obj_data:` `obj_meta:` in py2asm's `ninux_object`), so `data_len(program)` is 0 by design. Objects that
  carry DATA are pages, pictures, texts, sounds.
- `data_len("about")` gave 0 in both modes: the lookup by name (+0x68) goes through `ob_allowed` (the rating
  against the level at the screen) and the protection bit 0x4 of +0x50 - the page was refused there, not lost.
  `font` is read by the same road (text_big draws) - test v5 reads it. Open: why `about` is refused.
- The relay box belongs to the **task** that asks (`mux_this_task`, its name at +0x120 of the task). A program
  opened from the desk runs inside the desk's task, so its box is the desk's name, not its own - test v5 asks
  `task_name(task_mine())`. Open: whether a program opened from the desk should get a box of its own name.
- **Open, a fault**: `relay_take` gave not 'hi' in shell mode while `relay_has` gave 3 (v3.2.36, the Y520). The
  kernel's take (New.kasm `chan_take`) copies and ends the text; the difference to `has` is only the program's
  buffer (`rt_alloc` in `sys_relay_take`), which `memory_ok` checks - the first suspect.

## PyTon functions that do not reach the kernel

`key`, `key_mods`, `mouse_x`, `mouse_y`, `mouse_buttons` (what the last `poll` kept), `picture`, `picture_strip`,
`picture_dot`, `picture_fill` (the program's own memory), `peek` (a byte of the program's own memory).

## Open (to be found, then written here)

1. `+0x130` (`p_098a0`) and `+0x120` (`p_11099`): what they are for programs, if anything.
2. `+0x118` numbers 0x07 - 0x09, 0x0B, 0x0D; `+0x110` number 7 and above; the services of `+0x108`.
3. ~~The byte table `d_11220`~~ Read (v3.2.40): one byte per place, which of its values are **addresses** the gate checks
   (bit 0 `rdi`, then `rsi`, `rdx`, `rcx`, `r8`): such an address must lie at OBJ_BASE (2 MB) or above and under 4 GB.
4. Memory: `+0xB8` (`mem_free`) exists, but the runtime never calls it - a long-running program only grows.
5. The 18 places the desktop's multiplexer takes over when it runs programs (TODO.md, "Can the kernel be
   moved?"): which ones, written as a list.
6. A version of the table (see the rules above).

## The test

`apps/Apitest.asmo` (the object `apitest`): calls every function above that is safe to call - drawing, the
cabinet's facts, META, the system's texts, memory of the screen, clipping, the tasks, the relay round trip, the
shell's state, the database's room, the wire - and prints each with what it gave and `ok` or `FAIL`. The same
lines go to the serial log as `apitest: ...`. Left out on purpose: `power`, `kill`, `key_send`, `split`,
`shell_ask`, `language`, `net_ask`, the `save_*` functions, `base_write`, `wire_put`, `hw`.
