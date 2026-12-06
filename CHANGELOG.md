# NinuxOS - what each version brought

Newest first. v2.9.60 and later are written by hand; everything from v2.9.50 down is the text the v2.9.59
kernel carries in itself.

- **v3.4.86** (6 December 2026)
  - Photons scattered in their cells (no grid); far off every other / every fourth point drawn, bigger.
- **v3.4.85** (6 December 2026)
  - Photons drawn as discs lying on their surface (ellipses by the normal), soft edges, a model's back not drawn.
- **v3.4.84** (6 December 2026)
  - The store opens for the keeper (its question from its own memory, not its stack); the carry-in written out in hex by the kernel (hw 43); the hero from the FBX in Demo: hero; round, finer points.
- **v3.4.83** (6 December 2026)
  - The carry-in: the user's things from the build into the store (not the cabinet), checked by SHA-256; the stylized hero; Engine's Demo: hero.
- **v3.4.82** (5 December 2026)
  - T206 (d): the light bounced once, baked into the photons (picture_bake, asm), kept till the scene changes.
- **v3.4.81** (5 December 2026)
  - T206 (c): soft shadow edges (five rays to the sun) and ambient occlusion (short rays around) in picture_light.
- **v3.4.80** (5 December 2026)
  - T206 (a): the sky by the sun (a sunset when it is low, the sun on the sky), exposure, a tone curve and bloom after the picture (asm).
- **v3.4.79** (5 December 2026)
  - T206 written: the light and physics techniques of Unreal and Unity, set against Photon, with an order to choose from.
- **v3.4.78** (5 December 2026)
  - T201: the taskbar's flicker - the tray drawn only when it changed, a notice's place put back (the desk not drawn anew).
- **v3.4.77** (5 December 2026)
  - T126: X (out along the normal) and H (free) kept as the owner decided - written in the papers.
- **v3.4.76** (5 December 2026)
  - T126 Photon: more levels - X (out along the normal), H (free), A (alpha, drawn mixed); the op level L.
- **v3.4.75** (5 December 2026)
  - T126 Photon: a texture made and changed in the Inspector (ops, sockets, Wear); tasks T201-T205 written.
- **v3.4.74** (5 December 2026)
  - T126 Photon: the textures in the Hierarchy (a folder, the Inspector shows one) and kept with the scene.
- **v3.4.73** (5 December 2026)
  - T126 Photon: the texture sockets live (ops on W every step, in asm) and variant (W at the start: count, scale, patch).
- **v3.4.72** (5 December 2026)
  - T126 Photon: a model throws its shadow (its shadow boxes, not on itself) and is chosen in the Inspector (Mesh: click).
- **v3.4.71** (5 December 2026)
  - T126 Photon: models as clouds of points - an .obj becomes model_NAME at the build (tools/obj_points.py); Engine sows its points; a sample ship.
- **v3.4.70** (5 December 2026)
  - T126 Photon: the levels in asm - picture_live runs a company of the living photons (their ops and colour) in one call.
- **v3.4.69** (5 December 2026)
  - T200 done: a started program calls another's socket with ownpages on (the handle kept at the door, the copy road).
- **v3.4.68** (5 December 2026)
  - The kernel draws smooth letters (face 0 of `letters`, as deskoff); T200 written (ob_call from a started program).
- **v3.4.67** (5 December 2026)
  - T126 Photon: the rules as textures in Engine's memory, with a socket trigger (op ask) - Rust on the barrel.
- **v3.4.66** (5 December 2026)
  - T126 Photon: the light companies in asm (picture_light) - 20 to 50 FPS while the light is made.
- **v3.4.65** (5 December 2026)
  - T126 Photon: true neighbours - spread reaches the photons within 1.5 spacings (a grid of cells).
- **v3.4.64** (5 December 2026)
  - T126 Photon: no gaps near the eye, metal on the photons, spread and heat - a fire that creeps.
- **v3.4.63** (5 December 2026)
  - A program's own memory 32 MB (was 8); the colour's levels as small programs in `engine_levels`, T a trigger; T199 GICON written.
- **v3.4.62** (5 December 2026)
  - T126: the colour's own levels on the photons - light, T, W and a rule (Wet, Autumn, Glow); T192 - T198 written.
- **v3.4.61** (5 December 2026)
  - T126: Photon draws the Engine's view - photons on every face, lit by the sun with shadows, a quarter a frame, a moving eye only draws them.
- **v3.4.60** (5 December 2026)
  - T189 an instance on every disk, T190 a browser and an office suite with the system, T191 terms agreed to at the first start - written, not begun.
- **v3.4.59** (5 December 2026)
  - T126: the meter calls a True Frame (Settings: 40 / 20 dB / off); depth along a column, the sky carried, holes from the far side; the runtime keeps every picture a program holds.
- **v3.4.58** (5 December 2026)
  - T188 written: the kernel written anew from a description - NinuxOS 4 (imperative, not begun).
- **v3.4.57** (5 December 2026)
  - T70: the runtime reads the cabinet through copies (0x36 - 0x38), the doors take cabinet objects as handles; ownpages on by default again; old programs as before.
- **v3.4.56** (5 December 2026)
  - T187 Aparathus: a phone on the desktop - the concept written, the prototype made (made-up contents).
- **v3.4.55** (5 December 2026)
  - ownpages off by default again (every program stopped: the runtime reads the letters in place); the red line of a stopped program names it.
- **v3.4.54** (5 December 2026)
  - T70: an ended program's 8 MB no longer opened in the tables of programs running with ownpages (own_guard).
- **v3.4.53** (5 December 2026)
  - T70: ownpages on by default for a machine with no autorun yet; T186 moved to the open tasks.
- **v3.4.52** (5 December 2026)
  - T69: the code of store programs and of libload's libraries closed to writing once in place; the kernel and the desk go on under T70.
- **v3.4.51** (5 December 2026)
  - T76: the network suit's tables of the kinds that may travel and of the answers' words by name (stale since v3.3.76); nothing comes by the net to be run.
- **v3.4.50** (5 December 2026)
  - T74: a start whose boot sector, kernel or UEFI start differ from the signed map stays in the shell; T186 written (trust by key).
- **v3.4.49** (5 December 2026)
  - T75: the floors made at every start after the desk is up (Switches' default autorun); `floors off` no longer makes them.
- **v3.4.48** (5 December 2026)
  - T73: pup_relay - another's data asked through the relay, the part handed back, answers only to the asker.
- **v3.4.47** (5 December 2026)
  - T78: mnet knows a machine by its key (netpins kept in the cabinet, an address with another key refused and logged); Network.kasm's bare buffer addresses made names.
- **v3.4.46** (5 December 2026)
  - T86: the backup pool refused to every write but the backup's own (one gate in disk_write); the base's sectors taken into the kernel before use.
- **v3.4.45** (5 December 2026)
  - T77: a ceiling for one stranger (3000 frames a second); T72: a fence number at the end of every block of memory.
- **v3.4.44** (5 December 2026)
  - T88: the login before the desk and after a time away (the PIN of the data), `key away N`, the mouse counted.
- **v3.4.43** (5 December 2026)
  - T71a closed (seen in QEMU); `switches leaks` (T82); a program burning the processor logged (T85); T69 - T90 gone through; the tray's icons from the mobile.
- **v3.4.42** (5 December 2026)
  - T12: Interfacer saves and loads forms (uiform); R3 done (nxkernel, nxsuits, nxseal, nxmap); T140 weighed; T103 tried in QEMU - T184 found.
- **v3.4.41** (5 December 2026)
  - T03 side by side: windows tiled at their own size (kernel 0x35); widgets in the start menu; T180, T08, T114 closed by the owner.
- **v3.4.40** (5 December 2026)
  - T163 closed by the owner: no traces left after a window closes, is put away, or a program ends in Deskoff.
- **v3.4.39** (5 December 2026)
  - T183: docs/QC_RUN.md - the open QC points by program in one pass; Deskoff put / show / call.
- **v3.4.38** (5 December 2026)
  - T182: pup - PyTon packages (pup/NAME.ptn) built into programs by py2asm, META imports, the pup command in Deskoff; pup_strings from Figlet.
- **v3.4.37** (5 December 2026)
  - Figlet: a slot per caller (figlet_in_N -> figlet_out_N); TODO T182 pup / the socket imports, T183 the overhaul.
- **v3.4.36** (5 December 2026)
  - T181: the first port - pyfiglet (MIT) as the object figlet (apps/Figlet.asmo), the font font_standard; same products as the original (722 cases).
- **v3.4.35** (5 December 2026)
  - T181: docs/OOP_TO_OP.md - how OOP code is rewritten into NinuxOS objects (source, socket, product).
- **v3.4.34** (5 December 2026)
  - T180: a PS/2 watchdog - a byte left in the port with no interrupt is taken twice a second; keys and mouse kept awake.
- **v3.4.33** (5 December 2026)
  - T91 closed: the screen keyboard and the split screen stay in the kernel (the owner).
- **v3.4.32** (5 December 2026)
  - Papers: T156 marked done, QC entries for v3.4.30 and v3.4.31.
- **v3.4.31** (5 December 2026)
  - T156 done: Langley puts a program's texts out as a pack (E) and takes a pack in (I).
- **v3.4.30** (5 December 2026)
  - T114: windows made whole stay off the bar when it is at the top (bar_edge in the kernel); R3 step 2: nxasm, nxuefi.
- **v3.4.29** (4 December 2026)
  - T180: the keyboard / mouse stops after an idle while - written down with where to look.
- **v3.4.28** (4 December 2026)
  - T03: an active part of the split screen - keys and mouse go to it; chosen by a click or a double click (Deskset); TODO: partial tasks.
- **v3.4.27** (4 December 2026)
  - R4 closed: the programs' _resized / _frame / _status differ per program - nothing real to share.
- **v3.4.26** (4 December 2026)
  - R3 step 1: build_disk.py split - tools/nxsign.py, tools/nxcabinet.py; T05 closed.
- **v3.4.25** (4 December 2026)
  - T126: four speed tricks for the 3D engine - lazy memory, lazy evaluation, probabilistic structures, randomised algorithms.
- **v3.4.24** (4 December 2026)
  - docs/PINE.md: how Pine (Windows games) can be made - the loader, the calls, the 3D through the guest, the steps.
- **v3.4.23** (4 December 2026)
  - T179 Pine: the guest's GPU path (T142) is the 3D renderer - Direct3D onto the gpu library, or DXVK later.
- **v3.4.22** (4 December 2026)
  - T179 Pine: the guest's seven steps and the hybrid way (Pine on NinuxOS, the guest renders 3D only).
- **v3.4.21** (4 December 2026)
  - T179 Pine: Windows games - the task and its three ways written down.
- **v3.4.20** (4 December 2026)
  - T08: the PS/2 mouse's wheel - the kernel reads it (mouse_wheel), every sliding list scrolls by it.
- **v3.4.19** (4 December 2026)
  - T114: the bar at the top or at the bottom (desk_layout `bar top`, Deskset: The bar's edge).
- **v3.4.18** (4 December 2026)
  - The icon's META card: a line, and under it live values from the system - the size on the disk first.
- **v3.4.17** (4 December 2026)
  - Widgets are dragged and kept (widgets_pos, on the grid); desk_layout `place NAME X Y W H` puts the owner's own parts.
- **v3.4.16** (4 December 2026)
  - The desk is a grid: icons go to the nearest free cell (Deskset: grid off for free); fixed the PN name clash.
- **v3.4.15** (4 December 2026)
  - T114: widgets as programs of their own, clicks to widgets; the build no longer puts an object on the UEFI volume.
- **v3.4.14** (4 December 2026)
  - T114 step 1: desk parts as programs of their own (deskpart.ptn); the tray first (trayp), falling back safely.
- **v3.4.13** (4 December 2026)
  - T176: the calendar, battery and note widgets; all chosen in Deskset.
- **v3.4.12** (4 December 2026)
  - T114, first step: the desk's parts in desk_layout, Desk2 follows it, Deskset ticks them (three ready looks).
- **v3.4.11** (4 December 2026)
  - T150 in every list: slide_mouse / slide_idle - eleven programs' lists and pages slide by the hand and bounce.
- **v3.4.10** (4 December 2026)
  - The bounce at the end of a pull: lists give past their end and spring back (T150; slide_spring, Files).
- **v3.4.09** (4 December 2026)
  - NinuxOS Mobile M0.9.55: awake off the cable (play mode froze), only the slide's switch turns play mode (T125).
- **v3.4.08** (4 December 2026)
  - T125: the play-mode freeze with the card constructor written down; the phone back on M0.9.52.
- **v3.4.07** (4 December 2026)
  - T125: the phone's play-mode bugs written down (artifacts, no refresh, play mode swapped with the slider).
- **v3.4.06** (4 December 2026)
  - Widgets: an analog clock that lives on the desk, turned on in the desk's menu (T176).
- **v3.4.05** (4 December 2026)
  - No shadow left after a window is put away, nor after a program run inside Deskoff (T163).
- **v3.4.04** (4 December 2026)
  - A window drawn from a description in XML, JSON or CSV - pyton/uiform.ptn, and the program Forms (T12, T13, T14).
- **v3.4.03** (4 December 2026)
  - The desk slides: Shift held and the desk pulled - by pages or freely, the wallpaper with parallax (T09, T10, T11).
- **v3.4.02** (4 December 2026)
  - A list slides by the hand and glides on when let go - Files first (pyton/slide.ptn, T08).
- **v3.4.01** (4 December 2026)
  - Console, Search, Mail, Ask, Device and Projector compiled by the new py2asm: they follow their window's size (T05).
- **v3.4.00** (4 December 2026)
  - A click on an empty part of the split screen asks for a program; it starts and the screen is split again (T03).
- **v3.3.99** (4 December 2026)
  - The taskbar's bubble has its own menu on the right button: Close ends that program (T178).
- **v3.3.98** (4 December 2026)
  - The taskbar's bubble: a click puts the window in front away, and brings one put away or behind to the front (T178).
- **v3.3.97** (4 December 2026)
  - The mouse and the keyboard as in v3.3.79: v3.3.81's route of poll through the desk's queue taken out again (T71a).
- **v3.3.96** (4 December 2026)
  - T129 talked through: the drawers for the system and the user's things in a database is the store (T154), already made.
- **v3.3.95** (4 December 2026)
  - Vatman's own instructions for the engine: root, 1/root, dot, mix and smooth least over whole rows, eight at once (T128).
- **v3.3.94** (4 December 2026)
  - The memory zipper measured on real contents: BDI shrinks the screen 1.9x, a disk 2.3x, code and text hardly (T127).
- **v3.3.93** (4 December 2026)
  - The relay: a text knows who put it (relay_from), and a program may say who may put into its boxes (relay_allow) (T120).
- **v3.3.92** (4 December 2026)
  - Radio: FM undone out of an RTL-SDR recording and played (pyton/fmradio.ptn, save_sound) - the stick's driver next (T115).
- **v3.3.91** (4 December 2026)
  - `vatman disk [MB]`: Vatman works a row that lies on the disk, a piece at a time, and says the disk's speed (T105).
- **v3.3.90** (4 December 2026)
  - Printer speaks PostScript, prints pictures (PS) and prints what any program hands the box Printer (T103).
- **v3.3.89** (4 December 2026)
  - Base reads a file of SQLite: `import sqlite OBJECT` takes its tables in, the rowid as id (T108).
- **v3.3.88** (4 December 2026)
  - Doom, Gpu3d and Unlock follow their window's size: a double click makes them whole (T106).
- **v3.3.87** (4 December 2026)
  - Three (or more) programs in one window: a window in a pair takes one more on a free side; all move as one (T104).
- **v3.3.86** (4 December 2026)
  - A printer on USB: the kernel keeps a class-7 printer xHCI finds, Printer prints to the address usb (T103).
- **v3.3.85** (4 December 2026)
  - Printer lays a text out in numbered sheets: a margin, long lines broken at a space (T103).
- **v3.3.84** (4 December 2026)
  - Another's META, its lines and saving over it only with keys that fit (T73).
- **v3.3.83** (4 December 2026)
  - Refusals of the Sentinel, of the memory and of the network say who asked or knocked (T87).
- **v3.3.82** (4 December 2026)
  - Chance mixed with the moments of keys and of the network's frames (T90); the phone's slide-mode refresh bug noted (T125).
- **v3.3.81** (4 December 2026)
  - A program behind the shield takes its keys from its own queue, not the keyboard (T71a); the Xperia PLAY's constructor finds NinuxOS Mobile on the card, in memory, in the image or from the PC (T125).
- **v3.3.80** (4 December 2026)
  - T71a keys fix tried in QEMU and taken back (notes); T177 P2P sharing in the second list.
- **v3.3.79** (4 December 2026)
  - QC run of v3.3.70-v3.3.78; maintenance mode opens the first sectors (update from the desk); T176 widgets.
- **v3.3.78** (4 December 2026)
  - T71a walked: one door call at a time (kernel_lock), turns as the bouncer; door 8 behind the shield to be tried.
- **v3.3.77** (4 December 2026)
  - the data key forgotten after 15 minutes without a key typed (T88); T81, T83, T89 noted.
- **v3.3.76** (4 December 2026)
  - IP length against the frame, frame against the buffer, DHCP options against the message (T77); ARP pinned, own network only, gateway kept (T78).
- **v3.3.75** (4 December 2026)
  - ob_save held past 30 in 10 seconds for a program behind the shield (T86); T85 noted; T175 TrashStation.
- **v3.3.74** (4 December 2026)
  - a block given back to the memory is cleared at once (T84).
- **v3.3.73** (4 December 2026)
  - IBPB when a program's turn begins and ends, where CPUID offers it (T82).
- **v3.3.72** (4 December 2026)
  - the cellar watches CR0.WP, EFER.NXE (not off) and EFER.SCE (not on) (T75); T71a the bouncer written.
- **v3.3.71** (4 December 2026)
  - disk_write refuses the loader and kernel sectors except for a line typed in the shell or a signed kernel (T74).
- **v3.3.70** (4 December 2026)
  - rect_save only for programs the Sentinel knows (T79); a USB keyboard new while the desk runs is said and held 3 seconds (T80).
- **v3.3.69** (4 December 2026)
  - A fence page under every task's kernel stack, with `ownpages on` (T72).
- **v3.3.68** (4 December 2026)
  - Switches: K shows every program's keys and drawers (T73).
- **v3.3.67** (4 December 2026)
  - Keys (T73): `drawers` in a program's META - it finds only objects in those drawers.
- **v3.3.66** (4 December 2026)
  - Keys (T73): a program whose META says `keys` finds only its own object and objects of those types; the log says what was refused.
- **v3.3.65** (4 December 2026)
  - Objects handed to ob_meta, ob_call, api_ob_call, meta_lines checked whole at the door - T71's doors done.
- **v3.3.64** (4 December 2026)
  - Pictures handed to api_image / api_image_fit checked whole at the door (T71); T73: the owner's keys to kinds of data.
- **v3.3.63** (4 December 2026)
  - mem_free through the door only for a block in the program's own 8 MB (T71).
- **v3.3.62** (4 December 2026)
  - The doors walk a program's texts to their 0 page by page before the call (T71); the second list in TODO: T171 - T174.
- **v3.3.61** (4 December 2026)
  - T71: the system's functions walked - 0x10 - 0x2B check; the 43 doors check the first byte only - the length table is next.
- **v3.3.60** (4 December 2026)
  - memory_ok's refusals are said in the log with who asked, the first 16 a start (T87).
- **v3.3.59** (4 December 2026)
  - memory_ok asks about every page of a block, not only its first and last byte - a block over the kernel's pool is refused (T71).
- **v3.3.58** (4 December 2026)
  - The network's MAC compared in even time; random_bytes mixes RDRAND with the clock (T90).
- **v3.3.57** (4 December 2026)
  - Engine: the frame between two - a moving camera carries the last picture by each dot's depth, a quarter drawn anew (T126); picture_reproject, picture_holes in PyTon.
- **v3.3.56** (4 December 2026)
  - T126: the frame made between two needs each dot's depth (the camera goes round a point) - its road written.
- **v3.3.55** (4 December 2026)
  - Engine: Temporal 2x - moving at a quarter of the dots, still made sharp in two turns and then shown for nothing (T126).
- **v3.3.54** (4 December 2026)
  - T70: SMAP's steps 2b - 5 written out - the desk's own tables and the kernel's closed come before the bit.
- **v3.3.53** (4 December 2026)
  - `ownpages on`: programs started after it see only their own memory and the doors (T70, SMAP step 2); off by default; a row in Switches.
- **v3.3.52** (4 December 2026)
  - The Sentinel's read of the kernel and the USB 1/2, GPU and sound DMA rings moved to the closed pool (T70, SMAP step 1).
- **v3.3.51** (4 December 2026)
  - Install's copy buffer (the machine's keys pass through it) and the FAT reader's memory moved to the closed pool (T70, SMAP step 1).
- **v3.3.50** (4 December 2026)
  - The relay's boxes and the shell's captured words moved to the kernel's closed pool - no program reads another's messages (T70, SMAP step 1).
- **v3.3.49** (4 December 2026)
  - T70: why SMAP cannot be turned on yet (the kernel's heap is ring-3 memory to the processor), and its road in five steps.
- **v3.3.48** (4 December 2026)
  - Langs renamed Langley; the texts list gathered anew (4123 texts); T170's text sweep done.
- **v3.3.47** (4 December 2026)
  - Langs and Switches now take any non-zero answer of save_text as a failure (T170).
- **v3.3.46** (4 December 2026)
  - Network called X25519 at a stale fixed kernel address, like Tuner did - fixed; T170: every fixed bug is looked for everywhere.
- **v3.3.45** (4 December 2026)
  - Tuner's governor no longer jumps to a stale kernel address (T168); Switches, a page of ticks: now and at every start, written into the autorun (T169).
- **v3.3.44** (4 December 2026)
  - TODO: Tuner crashes since the Linux drivers (T168); a page of switches with ticks that writes the autorun (T169).
- **v3.3.43** (4 December 2026)
  - Several joined pairs, a window dropped with Shift onto another is joined (T104); the shield's buffers decided, SMAP planned (T70); T108 and T114 brought up to date.
- **v3.3.42** (4 December 2026)
  - SMEP for the desk's ring-3 turns; the divider of joined windows drawn, Deskoff as a joined half (T104); Deskoff and Interfacer follow their size (T106).
- **v3.3.41** (4 December 2026)
  - Two programs joined in one window - Alt + J, the divider, the channel (T104); Engine Studio laid out as the owner's picture, menus, panels, Upscale (T126).
- **v3.3.40** (4 December 2026)
  - Engine - the studio of the 3D engine (T126); Printer - printers on the network, port 9100 (T103); Npad's reader in Bulgarian, Russian, Spanish and its pace kept (T100); Layers follows its size (T106).
- **v3.3.39** (4 December 2026)
  - The shield's doors read-only to programs, the network card's rings out of their reach; T167 console mode in TODO.
- **v3.3.38** (4 December 2026)
  - A closed kernel heap: keys, the Sentinel's lists, ring-0 stacks and device rings moved out of ring 3's reach.
- **v3.3.37** (4 December 2026)
  - Page tables and kernel stacks moved to 4 MB of kernel-only pages, out of the reach of programs and the desk.
- **v3.3.36** (4 December 2026)
  - A PyTon program's code pages are closed to writing and its values never run; a fence page under every program stack (T69, T72).
- **v3.3.35** (4 December 2026)
  - NX: a program's heap and stack are never run - only the pages its code was copied into (T69); `switches` shows it.
- **v3.3.34** (4 December 2026)
  - Bags show each program with the icon it has on the desk, fitted to the slot (T164).
- **v3.3.33** (4 December 2026)
  - A closed window leaves no shadow or ghost on the desk: the screen is composed again whole (T163).
- **v3.3.32** (4 December 2026)
  - SMEP on while programs run: the kernel can carry out nothing of a program's memory during its turn (T70).
- **v3.3.31** (4 December 2026)
  - The cellar watches the call and interrupt tables (a line leading out of the kernel stops the machine), and `update` refuses a system older than the one running (T75, T76).
- **v3.3.30** (4 December 2026)
  - The languages reach the programs' own texts (the drawer locales; the kernel translates for a program); Langs edits a language tree and speaks it at once; PyTon's libraries are .ptn (T68, T156 - T159).
- **v3.3.29** (4 December 2026)
  - Documents in UTF-8 (Word, OpenDocument, Excel, PowerPoint, EPUB, HTML, texts) shown in the system's letters - Bulgarian reads as written (T54).
- **v3.3.28** (4 December 2026)
  - Reader reads .xlsx, .pptx, .epub, .html, .rtf and .gz (and .ods / .odp) - pyton/packed.py (T54); samples of each in the drawer example.
- **v3.3.27** (4 December 2026)
  - A window closes into its middle as it opened (T150); the Interface QC batch (docs/QC.md).
- **v3.3.26** (4 December 2026)
  - More windows follow their size (T05/T106): the ten planned programs, Notifier, Storetry; tools/planned.py's template brought up to date.
- **v3.3.25** (4 December 2026)
  - Security QC batch run in QEMU (docs/QC.md: what passed, what was not run); the keeper's refusals now reach the log (a wrong length since v3.3.23).
- **v3.3.24** (4 December 2026)
  - Security: the Ask relay refuses pointers outside a program's memory (T71); the keeper holds a program that writes or drops more than 200 things a minute (T86); the keys are forgotten before power-off and restart (T84).
- **v3.3.23** (4 December 2026)
  - Security: the Sentinel no longer trusts everything when it has no disk or no list; refusals say who asked; secrets are compared in even time. docs/QC.md: what the QC batch tests.
- **v3.3.22** (4 December 2026)
  - A program kept in the store starts from it (Enter in Explorer): its SHA-256 checked, a user's rights only, its own drawer only.
- **v3.3.21** (4 December 2026)
  - F4 in Explorer keeps a program of the cabinet in the store, as it lies on the disk, with its SHA-256; letters typed quickly add up when jumping to a name.
- **v3.3.20** (4 December 2026)
  - The store in Explorer: a text of yours opened there is handed to Npad, which may read it and keep it back - and nothing else of yours.
- **v3.3.19** (4 December 2026)
  - docs/HANDOFF.md: where the work stands and how to go on, for the next session.
- **v3.3.18** (3 December 2026)
  - The relay network (T155) written up: docs/RELAY_NET.md and a section of the README.
- **v3.3.17** (3 December 2026)
  - Programs reach the store only through the keeper, each in a drawer of its own name; the system says who asks.
- **v3.3.16** (3 December 2026)
  - Base keeps its tables in the store: copied there once from its old place, each checked; the old place is left as it was.
- **v3.3.15** (3 December 2026)
  - The store is there on sticks larger than 4 GiB: programs keep things in it through the system - hidden by the key, every piece sealed.
- **v3.3.14** (3 December 2026)
  - The store's form (T154 step 2): deep drawers, sealed pieces, wiping, one step back, safe against a power cut - designed and tested.
- **v3.3.13** (2 December 2026)
  - Zipper is among the system programs of the menu.
- **v3.3.12** (2 December 2026)
  - The window buttons in lighter green and orange-leaning red, drawn with volume - lit from above.
- **v3.3.11** (2 December 2026)
  - Explorer walks USB sticks and cards (FAT, exFAT, NTFS, ext) as it walks the drawers.
- **v3.3.10** (2 December 2026)
  - A pressed window button darkens for a moment; a new window opens growing from its middle.
- **v3.3.09** (2 December 2026)
  - A star cuts a line into commands that run one after another, in the shell and in Deskoff (a failed step stops the rest there); a text can be run as such a script.
- **v3.3.08** (2 December 2026)
  - Doom draws its walls, floors and ceilings with their textures, in the game's own lightings.
- **v3.3.07** (2 December 2026)
  - Smooth flat icons on the taskbar as the mobile has them; the light look turns the smooth letters dark; windows cast a soft shadow; a login screen with the time, the person and what is new.
- **v3.3.06** (2 December 2026)
  - Window buttons left, right or mirrored (a setting); the desk scaled 125/133/150% for large screens, smooth or sharp; an outline while a window is pulled by its corner; every desk icon named in Inter.
- **v3.3.05** (2 December 2026)
  - T154 step 1: the cabinet gets a second stretch of the disk (6 MB behind a UEFI volume cut to its size); the kernel never again places an object across the UEFI start.
- **v3.3.04** (2 December 2026)
  - K2, K3: the body of the kernel's core moved to 1 MB (free to grow), the packed extension staged at 16 MB - the same kernel, tested side by side in QEMU (BIOS and UEFI); docs/CORE.md.
- **v3.3.03** (2 December 2026)
  - Written down: T154 - the cabinet for the system, the store (the database grown) for everything else, with no limits.
- **v3.3.02** (2 December 2026)
  - Written down: T152 infrastructure nodes and the pension mode (the owner's village exchange, made digital), T153 the room of the cabinet.
- **v3.3.01** (2 December 2026)
  - The build stopped on a full drawer system: the smooth letters and the iOS looks in a drawer of their own (visuals); Setup puts on iOS at the first start.
- **v3.3.00** (2 December 2026)
  - The look of NinuxOS Mobile on the desk: smooth letters (Inter, JetBrains Mono) for every program, the iOS looks (dark by default, light), the window's buttons white, green, red - the flag of Bulgaria; options: classic letters, a light frame.
- **v3.2.74** (1 December 2026)
  - docs/XPERIA_PLAY.md: NinuxOS Mobile onto the phone step by step, and what to do when the blue light only blinks once.
- **v3.2.73** (1 December 2026)
  - T125: NinuxOS Mobile on the Xperia PLAY - the owner's mockup as the phone's own interface (lock, home, control centre, notifications, Settings, Clock, Calculator), calibrated touch; build/carry/ninux_phone.img. TODO: T143 (`*` scripts), T144 (the key test map).
- **v3.2.72** (1 December 2026)
  - `key place N ERASE`: a NinuxOS system on the machine's disk wiped off it (so the machine starts only from the key), the data kept or placed; `key disks` shows which disk holds a system.
- **v3.2.71** (1 December 2026)
  - T140 step 2: `key disks`, `key place N GO` - the locked data on the machine's own disk; the stick keeps only the key; this stick + PIN: master mode, any other stick: guest mode.
- **v3.2.70** (1 December 2026)
  - Deskoff: the console as a desktop of its own in ring 3 (run NAME / NAME.ptn, start NAME beside, tasks, sys LINE, keep, autorun); the kernel only chooses it at the start (`deskoff on`).
- **v3.2.69** (1 December 2026)
  - T137: `deskoff` - the console mode; at the start the lines of the text deskoff run instead of the desk, `keep LINE` restarts a program whenever it ends.
- **v3.2.68** (1 December 2026)
  - T140 step 1: `key make / open / close / recover` - the data (the database's place) locked to this stick and a PIN, with a recovery code for a new stick.
- **v3.2.67** (1 December 2026)
  - T130 / T138: Auth kept by the system, sealed by the machine's key; right button "Auth ..." on an object, its verification socket called at once; Unlock, a demo a serial for this machine unlocks. guest_log is really kept now.
- **v3.2.66** (1 December 2026)
  - Models kept on the GPU (g3_model / g3_show), a first-person eye and fog; MarsCraft begun: a block world of Mars drawn by the GPU, walk, dig and build.
- **v3.2.65** (1 December 2026)
  - The `gpu` library: PyTon programs draw on the GPU of the guest (pyton/gpu.py, nxgpu in the guest, +0x118 0x21); Gpu3d shows it. `picture_show` works from the shell too.
- **v3.2.64** (1 December 2026)
  - `guest start / status / stop`: the Linux guest (and the GPU) on a CPU core of its own; the shell stays free.
- **v3.2.63** (1 December 2026)
  - The card reset between runs (a secondary bus reset by its PCI Express port, its config put back), so `guest linux` works again without a restart.
- **v3.2.62** (30 November 2026)
  - The 3D test's frames reach NinuxOS's screen: the guest's kernel lets nxgl use the I/O port (iopl). The GTX 1050 Ti drew 168 frames a second under v3.2.61.
- **v3.2.61** (30 November 2026)
  - The 3D test: Mesa (nouveau) and nxgl in a guest area of the stick; nxgl draws a turning cube on the GTX 1050 Ti and NinuxOS shows every frame on its screen.
- **v3.2.60** (30 November 2026)
  - The card's firmware (nvidia/gp107) inside the guest, so nouveau can turn its graphics engine on; the guest says at the end what nouveau said.
- **v3.2.59** (30 November 2026)
  - At the guest's end: an MSI the card sent at the last moment is taken by our handler before it goes (it came to an empty gate: a fault, vector 0xEB).
- **v3.2.58** (30 November 2026)
  - The guest's Linux built SMP, so its timer goes on before its first worker thread (it waited a tick with no timer); the tasks' walk numbers made with each build.
- **v3.2.57** (30 November 2026)
  - `guest linux`: at the end, the guest's tasks read out of its memory - each one's name, state and the code it waits in.
- **v3.2.56** (30 November 2026)
  - The guest's time goes: an MP table and ARAT given to it, so Linux takes the x2APIC's TSC deadline, not the PIT this machine has not.
- **v3.2.55** (30 November 2026)
  - `guest linux`: at the end, what the guest was doing - its last lines, its exits by reason, its timer, where it stood.
- **v3.2.54** (30 November 2026)
  - The guest's Oops mended (x2APIC with no MP table: a patch to the guest's Linux); its interrupts in a list of 256, its self-IPIs kept; ESC looked for ten times a second, not a thousand (the guest ran slowly).
- **v3.2.53** (30 November 2026)
  - `guest linux`: only the lines that matter on the screen, the guest's whole log kept as the object guest_log.
- **v3.2.52** (30 November 2026)
  - The GTX 1050 Ti handed to the Linux guest: VT-d keeps its DMA in the guest's 256 MB, its BARs and MSI given over, nouveau in the guest with the VBIOS from gpu_initrd.
- **v3.2.51** (30 November 2026)
  - `guest vbios`: the NVIDIA card's VBIOS read from the laptop's ACPI (_ROM) and kept as the object gpu_vbios, for the guest's driver.
- **v3.2.50** (30 November 2026)
  - `guest linux`: Linux 6.12 started as NinuxOS's guest - 128 MB, a serial port printed in the shell, an x2APIC timer; ESC stops it.
- **v3.2.49** (30 November 2026)
  - `guest test`: VT-x on and the first guest - a real-mode program under EPT whose every OUT and CPUID NinuxOS answers; VT-x off again.
- **v3.2.48** (30 November 2026)
  - `guest` looks for the NVIDIA card when none answers: DEVEN, bus 0, and the ACPI device of the port 0.1.0 (only read).
- **v3.2.47** (30 November 2026)
  - The GPU path begins (docs/GPU_PATH.md): `guest` says whether this machine can lend its GPU to a guest - VT-x, EPT, the IOMMU, the graphics cards; kept in gpu_check.
- **v3.2.46** (30 November 2026)
  - Npad nearer to Notepad++ (T49): line numbers, code colours, find, replace, go to line, undo, Ln/Col. Explorer (T50): the cabinet as folders, back and forward; opens programs, documents (Reader) and texts (Npad).
- **v3.2.45** (30 November 2026)
  - Zipper (T46): ZIP archives unpacked into objects, objects packed into archives. Reader (T53, T54): the text of PDF, Word, OpenDocument and plain documents. Samples in the drawer `example`. save_object keeps every byte.
- **v3.2.44** (30 November 2026)
  - Seven more programs can be pulled by a corner and made whole by a double click: Dock, Socials, Reach, Basetry, Pages, Codex, Airxonix (T05, T106).
- **v3.2.43** (30 November 2026)
  - Airxonix, the game (T33); Codex, part one: the code of the cabinet (T37); the games in a drawer of their own on the desk, `arcades`.
- **v3.2.42** (30 November 2026)
  - The kernel's extension is packed on the disk (57%) and unpacked at the start: the kernel takes 159 KB of its 240, 87 KB free. Seen starting by BIOS and by UEFI in QEMU.
- **v3.2.41** (30 November 2026)
  - v3.2.40 did not start: the extension must begin on 16 for the 16-bit loader (mended); its move code now has a page of its own (in QEMU the start had become ten times slower). Seen starting whole in QEMU: desk, shell, suits, Apitest.
- **v3.2.40** (30 November 2026)
  - The kernel's extension runs at 1 MB (was 0x50000), moved there at the start of 64 bits; the cabinet's objects from 2 MB; the first 2 MB closed to programs. The 12.8 KB ceiling in low memory is gone (the extension may be 1 MB).
- **v3.2.39** (30 November 2026)
  - The kernel has room again: 9 176 bytes free in its 480 sectors (was 8). The old help list and the v2.x history left the kernel (`help` is an object since v3.2.20; `version` points to the changelog); every old name keeps its place modulo 16.
- **v3.2.38** (30 November 2026)
  - The kernel given room, step 1: where the extension lies after the core is worked out by the assembler (`dd core_end`), not the number 0x17010 - the core may grow at its end. The same bytes. Measured: 8 bytes left on the disk, 12.8 KB in memory; steps 2 and 3 (suits above 1 MB) in TODO.md.
- **v3.2.37** (30 November 2026)
  - Apitest test v5: DATA read from `font`; the relay asked under the box of the task that runs it. Findings and the one open fault (relay_take in shell mode) written into docs/API.md.
- **v3.2.36** (30 November 2026)
  - Apitest test v4: numbered lines, the relay in four checks, DATA read from `about` (a program has none, by design), "desktop only" lines in shell mode, the versions in its title.
- **v3.2.35** (30 November 2026)
  - The project on GitHub again (plain pushes from release.py); docs/MODULES.md (the facets) and docs/API.md (the system API) written; apitest calls every safe system function once.
- **v3.2.34** (15 October 2026)
  - T125: the first NinuxOS shell on the Xperia PLAY - an on-screen keyboard (touch or D-pad) and a console with HELP VER BAT MEM UP LS CLEAR RECAL EXIT, sent to the constructor over the cable; the constructor can carry a first program inside its boot image.
- **v3.2.33** (15 October 2026)
  - T125/T136: the constructor on the Xperia PLAY - loaded once by fastboot, then fed armlinux programs over the USB cable (the adb gadget as a raw pipe, /dev/android_adb), each run with fork+execve; tools/pipe_send.py sends them. No more fastboot per change.
- **v3.2.32** (15 October 2026)
  - T125: a full packed font (every capital + digit, stored as hex, unpacked into a 252-byte table at start) and a line of text on the Xperia PLAY carry, kept under the ~24 KB the phone boots; serial debug dropped for room; pyton/examples/carry/screen.py. Sets up the owner's next turn: a small loader that reads constructs from the microSD.
- **v3.2.31** (15 October 2026)
  - T125: a calibrated touch pointer on the Xperia PLAY - the touchscreen's multi-touch axes move a cursor (tap two opposite corners twice each to calibrate, Select re-runs it); plain ABS_X/Y left for a future tilt control; pyton/examples/carry/screen.py. Keep the carry init lean: a ~25 KB build would not boot on the phone though it ran in QEMU.
- **v3.2.30** (15 October 2026)
  - T125: NinuxOS boots standalone on the real Xperia PLAY R800i - bootloader unlocked, Sony's 2.6.32 kernel with NinuxOS as init via `fastboot boot ninux_play.img` (Android .img, not the Sony .elf), the screen ours with no Android; tools/fastboot.py `oem unlock`; the carry's screen.py reads the gamepad over /dev/input (D-pad moves a cursor, game buttons colour it), tools/carry.py adds the event nodes to the initramfs; docs/XPERIA_PLAY.md + a recovery pack in Ninux/phone/R800i (off git).
- **v3.2.29** (15 October 2026)
  - T125 the carry: NinuxOS runs on the real Xperia PLAY over Android (tools/adb.py over WinUSB, no root/unlock); it draws on the phone screen (NINUXOS/CARRY seen), but Android redraws over it - root is the next step.
- **v3.2.28** (15 October 2026)
  - T125: the boot image for the Xperia PLAY made with Sony's own kernel (2.6.32.9-perf); the backlight; tools/fastboot.py over WinUSB (boot only).
- **v3.2.27** (15 October 2026)
  - T125 the carry: armlinux runs as Linux's first program (QEMU, Debian ARM kernel); it draws on the screen through /dev/fb0; tools/carry.py makes the boot image for the Xperia PLAY.
- **v3.2.26** (14 October 2026)
  - vDNA step 3: `strain NAME` applies a signed strain inside NinuxOS in two phases (the kernel and the Sentinel list, restart, the rest) - seen in QEMU end to end.
- **v3.2.25** (14 October 2026)
  - vDNA step 2: the strain with its own signature line and the places of the pieces the machine has; the constructor in PyTon (pyton/vdna.py); py2asm follows a library's own imports.
- **v3.2.24** (14 October 2026)
  - vDNA step 1 in Python (tools/vdna.py): genes, the bakery, signed strains - the update v3.2.22 -> v3.2.23 is 134 KB and holds only the 5 objects that changed.
- **v3.2.23** (14 October 2026)
  - A dropdown in look.py (look_dropdown, look_list); Npad's age is a dropdown; Readme opens in Npad from Desk2. T137, T138 written down.
- **v3.2.22** (14 October 2026)
  - py2asm writes the compiler's fingerprint, not the system's version, into every object: programs no longer change with every version (T135).
- **v3.2.21** (14 October 2026)
  - The curtain: always a little shown at the top, slides down, its clock and date tick; the clock off the bar. The chat history kept off git. T135, T136 (docs/VDNA.md) written down.
- **v3.2.20** (14 October 2026)
  - help: all 111 shell words in columns, help WORD says what it does and what for (the object help); kernel words in a table (256 bytes freed); taskbar: flat icons (Wi-Fi, Bluetooth, sound, battery) and the bags (B) as a WoW-like panel - drag programs in.
- **v3.2.19** (14 October 2026)
  - Refactoring R2: join, replace, repr, bytes_text and the table text in linear time (12x faster at 40 000 pieces); TODO tasks listed by kind.
- **v3.2.18** (14 October 2026)
  - Refactoring R1: the look helpers copied into 34 programs are look_c / look_renew in pyton/look.py. No change on screen.
- **v3.2.17** (14 October 2026)
  - Pages: a bordered box with no background is see-through (answers were invisible); white-space: pre keeps its lines. v3.2.08 - v3.2.16 checked in QEMU.
- **v3.2.16** (14 October 2026)
  - T20 put right (the switcher's `>` is no longer clipped - icon alone, as asked); T21 and T22 finished: Wi-Fi and Bluetooth badges in the curtain, found on the PCI bus or not.
- **v3.2.15** (14 October 2026)
  - T20 finished: Desk2 draws a small battery icon on the taskbar, filled to the per cent, beside the number.
- **v3.2.14** (14 October 2026)
  - TODO.md: the QEMU check of v3.2.11-12 (libtry, notifier) recorded; a stale duplicate TODO item (T04) closed. test/qemu/q_v3_3212_libs.txt added.
- **v3.2.13** (13 October 2026)
  - T122 closed (docs only): TODO.md and docs/PARADIGM.md record it done/settled; the order now is the Relay.
- **v3.2.12** (13 October 2026)
  - Libraries as objects, way 2: py2asm --library makes an object of compiled code; lib_load links it into a program and its functions are called directly (Wordkit, Libtry). Proved natively on Windows, not run in QEMU.
- **v3.2.11** (13 October 2026)
  - Libraries as objects, way 1: pyton/serve.py (ask an object by the relay and start its socket); Notifier, the notices as an object that serves every program. Not run in QEMU.
- **v3.2.10** (13 October 2026)
  - Interfacer's Show opens the page in Pages; Pages takes keep() as keeping the fields. Not run in QEMU.
- **v3.2.09** (13 October 2026)
  - Pages draws every button and field as the element object of the system's theme (or the one a page names with src); falls back to CSS. Not run in QEMU.
- **v3.2.08** (13 October 2026)
  - Pages: the new shower of pages (T123) - a button or field that names object.socket keeps the fields, starts the socket and shows its answer at once (one click instead of three); Base P opens its page there. Not run in QEMU.
- **v3.2.07** (13 October 2026)
  - T122: Based is folded into Base - while Base runs it answers other programs' SQL by the relay and by the cabinet; Basetry (in archive) shows it. The key R and the program Based are gone.
- **v3.2.06** (13 October 2026)
  - T122: the page of Base is an object of its own (basepage); its buttons are the sockets tables, show and ask of the object base, which answer into a copy of the page. Base holds no page in its code.
- **v3.2.05** (13 October 2026)
  - Benchmarks: the word `benchmark` (k_bench) measures the processor (clock, cores, whole numbers, AVX2 + FMA, SHA-256), the memory (read/write/copy, all cores, latency, caches) and the disk (in a row, 4 KB, a write that puts back what stood there), beside known Windows/Linux values; the program Benchmarks on the desk keeps every run and its averages. The shield no longer refuses every program of the desk. Source is on the desk again.
- **v3.2.04** (13 October 2026)
  - Photon's seventh switch, `7 lit`: 32 coloured emitters light every point by its normal; the light is kept on the point, worked out a quarter of the points a frame on all cores, and a meter (one point in 64) calls a True Frame below 40 dB. In the suit k_light.
- **v3.2.03** (13 October 2026)
  - T122: a page hands typed text to a socket of an object (the PyTon of pages takes no call inside a call - that was why it never arrived); Base's page round works; Interfacer wires a button to `object.socket` and writes `keep()` for the fields.
- **v3.2.02** (13 October 2026)
  - The word `format` (a disk made empty for a new NinuxOS, the texts and the container laid on it; then `install N ERASE`); `tools/dump_source.py`: the whole source in one text file, build/source/NinuxOS_source.txt.
- **v3.2.01** (13 October 2026)
  - Every table of the database carries a sum in the list of its place; `base_check` (k_words entry 8) reckons them at every start, `bd_load` when a table is read (`bd_bad`).
- **v3.2.00** (13 October 2026)
  - No source in the clear in the image: the 22 source objects of v2.9.59 taken out and their sectors wiped, the project's papers no longer put into the drawer `project`; all of it only among the locked texts (Source).
- **v3.1.99** (13 October 2026)
  - `update GO` takes the whole disk (boot sector, UEFI start, texts, the whole container brought from the stick: k_words entry 9); kernel fault mended: small new objects were placed where the copy of the cabinet's table lies and were overwritten.
- **v3.1.98** (13 October 2026)
  - The map of the disk: the system object `diskmap` (who has which stretch; SHA-256 of boot, kernel, UEFI start, texts), checked at every start by k_words entry 8; Puffus leaves the stick's backup pool and database place untouched.
- **v3.1.97** (13 October 2026)
  - The texts of the project (556 files, 11 MB) locked inside disk.img itself, 64 MB in; Source stands on the desk and opens them as text (Tab: the whole container of the stick); the start checks both.
- **v3.1.96** (13 October 2026)
  - The source read inside NinuxOS: container `NINUXSRC3` (every file hidden by itself, PBKDF2 + SHA-256 stream), `pyton/locked.py`, the program Source (System programs: passphrase, list, a file shown, its sum), kernel function 0x20 `source_read`, and the container checked at every start (k_words entry 8).
- **v3.1.95** (13 October 2026)
  - The source that travels on the stick is locked with a passphrase (it was a plain zip before). The sources of the programs are no longer put into the system as readable objects.
- **v3.1.94** (13 October 2026)
  - New: Reach - NinuxOS asks a relay program on another machine (relay/relay.py, for Windows, Linux, macOS) for an address and shows the text that came. Works in QEMU, with the real internet; on a real machine the cable is not harnessed yet.
- **v3.1.93** (13 October 2026)
  - The cabinet does not overflow: when its top is full the kernel puts a new object into the first drawer with room (tried: 12 objects saved past the top, all there after a restart). The build tool now does the same instead of stopping.
- **v3.1.92** (13 October 2026)
  - Interfacer updated: fields, ticks, switches, sliders, a NAME and a function for every part, Show and Code, and it writes the code that need not be written by hand. A project made whole through Interfacer and Studio in QEMU - "Hello, Maria". docs/FLOW_NOTES.md: what is to be decided.
- **v3.1.91** (13 October 2026)
  - The theme in every program with a window: the kernel draws each named colour as its role in the look that is on, and in the look glass every rounded block - a button, a field, a chip - as glass; windows' frames and bars follow too. No program was changed.
- **v3.1.90** (13 October 2026)
  - The version to test: all converted programs opened and checked in QEMU; the desk's menus and cards are glass; docs/TEST_3190.md lists what to try on the Y520 and what is not in yet.
- **v3.1.89** (13 October 2026)
  - One look for the system: Settings > Screen > Look (Glass, Night, Day, Ocean) and the pages, the desk and 27 programs follow by themselves - they ask for colours by role and for elements by kind. The program Theme (System programs) shows the look that is on.
- **v3.1.88** (13 October 2026)
  - The theme glass at work: the taskbar of the desk is glass (see-through, bright rim, accent start button, chips for running programs, the clock in a pill); the pages NET shows take the theme's colours.
- **v3.1.87** (13 October 2026)
  - The system theme `glass` - ten elements of an interface as functional objects (button, field, tick, switch, slider, tab, panel, bar, plate), its numbers and its style sheet; the kinds of element typed in the standard. docs/theme_glass.png shows them.
- **v3.1.86** (12 October 2026)
  - docs/PARADIGM.md: the paradigm as a written standard (P1) - functional objects, DATA as one raw block with `parts:`, values in memory, interfaces as pages of element objects. Interfacer and Studio read and run: what is there, what is not.
- **v3.1.85** (12 October 2026)
  - The audit of the paradigm written down (T122): what was written as plain programs and copied libraries, not as functional objects with pages and sockets. A first trial of the right way: Base as a page of NET whose button calls the socket `ask` of the object base (key P in Base).
- **v3.1.84** (12 October 2026)
  - Photon: a sixth switch on its own scene, `6 half` - a quarter of the dots coloured, each written to four: 17-21 -> 48 pictures a second in QEMU. The separate scene of v3.1.83 is taken out. PPCI, MORT, LEAP named as the owner names them.
- **v3.1.83** (12 October 2026)
  - One Photon: the owner's points of light with their five switches, and on the same bar 6 - 9: the spheres by rays (cores, chip, kept, veil), 0 back. PhotonLab is gone.
- **v3.1.82** (12 October 2026)
  - docs/PHOTON.md: the owner's Photon engine read and described - how a picture is made, the five switches, where the time goes (tiles -> screen: 39.7 of 42 ms in QEMU). Nothing of it changed.
- **v3.1.81** (12 October 2026)
  - Photon is again the one that came with the system: the program v3.1.80 put in its place is kept beside it as PhotonLab (in the drawer `planned`).
- **v3.1.80** (12 October 2026)
  - Photon written anew in PyTon: one scene of spheres drawn by rays, five ways - PyTon alone, all the cores, the graphics chip, worked out beforehand, two layers - with the pictures a second of each. Keys 1 .. 5.
- **v3.1.79** (12 October 2026)
  - The protocols of NET as code (pyton/parcels.py): a parcel for a message, a comment, a picture, a sound, a link, video; its number a SHA-256; pieces for what is too big; from program to program through the relay.
- **v3.1.78** (12 October 2026)
  - Chess, Sudoku, Auth, Solitaire and QR follow their window: pulled by the corner, made whole by a double click; what they draw stands in the middle.
- **v3.1.77** (12 October 2026)
  - The relay: a letter box for every program - texts wait in a row, anyone puts, only the program of that name takes; the oldest text gives way when it is full. The database speaks over it. Keys pressed while waiting are kept.
- **v3.1.76** (12 October 2026)
  - The relay between two running programs (relay_put / relay_has / relay_take, in the kernel) and the engine of the database as a program of its own, Based - asked through the relay or through texts of the cabinet. Base: R chooses who answers.
- **v3.1.75** (12 October 2026)
  - The database for any program in two calls: `db_open()` and `db_ask(s, text, clock)` (pyton/based.py, pyton/basehere.py). Base runs on them. T119 written: what a relay between programs still needs.
- **v3.1.74** (12 October 2026)
  - SQL: dates (now(), current_date, date + days, date - date, extract / date_part, date_trunc, make_date) and sequences (CREATE SEQUENCE, nextval, currval, setval). Seen in Base across a restart in QEMU.
- **v3.1.73** (12 October 2026)
  - SQL: REFERENCES with ON DELETE RESTRICT / CASCADE / SET NULL; kept with the tables, and Base fetches the tables a rule needs by itself. Seen across a restart in QEMU.
- **v3.1.72** (12 October 2026)
  - Base: an answer or an error too long for its line goes on in the next. DEFAULT, CHECK, RETURNING, ON CONFLICT and correlated sub-queries seen working in Base across a restart (QEMU).
- **v3.1.71** (12 October 2026)
  - SQL: DEFAULT and CHECK for a column (kept with the table), INSERT ... ON CONFLICT DO NOTHING, RETURNING after INSERT, UPDATE and DELETE. The same under real Python and compiled.
- **v3.1.70** (12 October 2026)
  - SQL: a SELECT inside a statement may look at the row outside it (correlated sub-queries: scalar, EXISTS, IN; in SELECT, UPDATE, DELETE). The same under real Python and compiled.
- **v3.1.69** (12 October 2026)
  - Base: `copy NAME to OBJECT` / `copy NAME from OBJECT` (CSV in a text of the cabinet); the first screen names the tables of the database; a statement may name several tables not fetched yet.
- **v3.1.68** (12 October 2026)
  - Base follows the size of its window: pulled by its corner, made whole by a double click on its bar.
- **v3.1.67** (12 October 2026)
  - SQL: CREATE VIEW / DROP VIEW (kept on the disk like a table), INSERT ... SELECT, SELECT with no FROM, ORDER BY 2. The same under real Python and compiled; a view read again after a restart in QEMU.
- **v3.1.66** (12 October 2026)
  - SQL: CASE, BETWEEN, NOT LIKE, ILIKE, 29 functions of texts and numbers, TRUNCATE, SAVEPOINT / ROLLBACK TO / RELEASE. The same under real Python and compiled.
- **v3.1.65** (12 October 2026)
  - The database has a place of its own on the disk: 16 MB kept for it alone, a list kept twice, a piece for every table that grows, a write whole or not at all. Base keeps its tables there. The backup pool is 16 MB now. SQL: FROM a, b and CROSS JOIN.
- **v3.1.64** (12 October 2026)
  - SQL: a SELECT inside a statement ((select ...), IN, NOT IN, EXISTS), UNION and UNION ALL, ALTER TABLE (add, drop and rename a column, rename the table). The same under real Python and compiled.
- **v3.1.63** (12 October 2026)
  - SQL: CREATE [UNIQUE] INDEX, DROP INDEX, NOT NULL / UNIQUE / PRIMARY KEY columns, EXPLAIN; an index answers WHERE column = value and a join on a.x = b.y. Two tables of 1500 rows join some 370 times faster with one (measured under Python).
- **v3.1.62** (12 October 2026)
  - SQL: JOIN and LEFT JOIN with table.column names, GROUP BY / HAVING with count, sum, avg, min, max, DISTINCT, ORDER BY several things, OFFSET - in pyton/sql.py and so in Base. Puffus.exe with F1 / F2 in place. The owner saw chips picture, the new programs, notices and autotest work on the Y520.
- **v3.1.61** (12 October 2026)
  - Base: Q opens a line of SQL - select, insert, update, delete, create table [strict], begin / commit / rollback; results shown in place; tables written to the cabinet at once, or only at COMMIT inside a transaction. Puffus: F1 looks again, F2 writes.
- **v3.1.60** (12 October 2026)
  - The phone over USB: the network suit read the pipes' packet size from where the kernel's data lay in v2.9.59 (three instructions kept as bare bytes); the data has moved, so a real controller was told a wrong size and carried nothing. They go by name now. QEMU never checked that number.
- **v3.1.59** (12 October 2026)
  - The owner's A35 starts over USB ("Network: through the phone") but no frame comes in. `tether` now shows, for a started phone, the state of its two pipes as the controller keeps it - to see which side is silent.
- **v3.1.58** (12 October 2026)
  - `tether` no longer spoils `net on`: it asked the phone through one record while the network keeps a copy - after it `net on` stopped at "step 2" (the owner's A35). The A35 is RNDIS and the kernel knows it. In QEMU: tether, then net on, then ping - all well.
- **v3.1.57** (12 October 2026)
  - `tether` now asks the USB device the kernel found last and does not drive what it is - its maker, its interfaces and pipes - and names the network kinds (RNDIS, NCM, ECM). For the owner's A35: tethering switches on now, but the kernel does not take it for a network card.
- **v3.1.56** (12 October 2026)
  - A USB device the kernel does not drive is now told it is in use ("set configuration") - so a phone sees a computer on the cable and lets "USB tethering" be switched on (it stayed grey on the owner's A35). T118 written down: the system's own network without IP addresses.
- **v3.1.55** (12 October 2026)
  - DHCP asks ten times (fifteen seconds) instead of three: the owner's Samsung A35 started over USB but gave no address in the first four and a half seconds. Still works in QEMU.
- **v3.1.54** (12 October 2026)
  - The database by the owner's decisions: tables strict or free (`CREATE TABLE ... STRICT`) and transactions (BEGIN, COMMIT, ROLLBACK - one writer on a copy) in pyton/sql.py; the same under real Python and compiled.
- **v3.1.53** (12 October 2026)
  - docs/BAZA.md: everything a database can be told - the 185 commands of PostgreSQL 19 (read from its source by tools/baza_spisak.py) in 15 groups, each with what it does and a proposal for our own; what a SELECT can hold, kinds of data and index, the engine; six things for the owner to decide.
- **v3.1.52** (12 October 2026)
  - `pyton/sql.py`: the language of PostgreSQL for PyTon programs - CREATE / DROP TABLE, INSERT, SELECT (WHERE, ORDER BY, LIMIT, COUNT(*)), UPDATE, DELETE, with NULL, LIKE and the messages as PostgreSQL has them. The same under real Python and compiled. The first step of the database based on PostgreSQL.
- **v3.1.51** (12 October 2026)
  - A phone's network over the USB cable: the driver of v2.9.59 (RNDIS) tried for the first time - in QEMU it gets an address by DHCP and `ping` is answered, after one question to the phone was sent as Linux sends it. New word `tether`: how far the phone got and what it last answered.
- **v3.1.50** (12 October 2026)
  - WP and UMIP are turned on when the desk starts. SMEP is not yet: with it the system stops at the desk's first instruction - the kernel starts the desk from a program's memory (found in QEMU). A crossed battery in the bar where there is no battery. Base's first screen says how to try it.
- **v3.1.49** (12 October 2026)
  - `switches`: says which of the processor's guards (SMEP, SMAP, UMIP, WP, NX) it has and which are on - all were off; `switches on` turns SMEP, UMIP and WP on for this run. Seen in QEMU with the desk and programs running after it.
- **v3.1.48** (12 October 2026)
  - `pyton/packed.py`: deflate unpacked, ZIP archives and PNG pictures read, BMP written - in PyTon, the same under real Python and compiled. The ground for PDF, office documents and most other formats.
- **v3.1.47** (12 October 2026)
  - Thirteen planned programs have their places - Nizon, Nether, Vedit, Vplay, Airxonix, Blender, Codex, Bible, Cloud, Webcam, Ftp, Vps, MarsCraft: named, with an icon and META that says what each is to be, in the drawer `planned`. tools/planned.py makes them.
- **v3.1.46** (12 October 2026)
  - Notices: `from notices import notify` - a program adds a line to the object `notices`, and the desk shows it at the upper right for five seconds. Base, Sudoku, Solitaire and Chess give them.
- **v3.1.45** (12 October 2026)
  - Base on the desk: tables kept as objects of the cabinet - made, filled, changed, sorted, deleted from; the first program on pyton/tables.py. T117 (paging; a pager for Vatman) written down.
- **v3.1.44** (12 October 2026)
  - `pyton/tables.py`: tables for PyTon programs - add, get, set, delete, find, where, sort, and the whole table as one text kept as an object of the cabinet. Runs the same under real Python and compiled (pyton/test.py).
- **v3.1.43** (12 October 2026)
  - QR on the desk (PyTon): a text of up to 84 letters made into the square a phone reads - Reed-Solomon, the patterns and the laying-in reckoned in the program, proved under real Python by test/try/qr_check.py.
- **v3.1.42** (12 October 2026)
  - Two more programs on the desk, in PyTon: Solitaire (Klondike) and Chess against the machine (all the rules; it looks two moves ahead). Their rules are proved under real Python by test/try/solitaire_check.py and chess_check.py.
- **v3.1.41** (12 October 2026)
  - Two new programs on the desk, in PyTon: Sudoku (a new one-answer puzzle each time) and the Authenticator (the six digits of TOTP, proved against RFC 6238). docs/OBZOR.md: the whole project file by file, in Bulgarian.
- **v3.1.40** (12 October 2026)
  - `chips picture`: runs 30 seconds or until ESC; a line counts while it runs, the measures stand at the end; two pictures - the chip draws one while the other is copied to the screen only between two pictures the screen draws (its line counter), so that none is torn.
- **v3.1.39** (12 October 2026)
  - The wardrobe: kernel suits that share a place - the kernel puts on the one a word wants over the one that was there (`suit_wear`); k_chips and the new k_rays (`chips picture`) both at 0x96000. `chips picture`: ESC stops it, the screen is cleared first, it says where a picture's time goes. Seen on the Y520: 123.2 pictures a second on the chip (the processor: 33.8).
- **v3.1.38** (12 October 2026)
  - `chips picture`: the picture of `shapes` - three spheres joined smoothly, drawn by rays - reckoned on the chip's execution units, 4000 threads a picture, for 5 seconds, with the pictures a second said. `pyton/eu.py shapes` makes the kernel (392 instructions); `pyton/eu_run.py` carries it out on the PC and proves it against the processor's formula. Seen on the Y520: `chips units`, all eleven right.
- **v3.1.37** (12 October 2026)
  - `chips units`: eleven small things tried on the chip's units one by one - fractions, the root, 1/x, conversions, the lesser and the greater, compare and choose, a loop. `pyton/eu.py` has the instructions for them (F, MATH, SEL, CMP, WHILE). For the Y520; the step before `shapes` on the chip.
- **v3.1.36** (12 October 2026)
  - `autotest`: runs the looking and measuring words one after another and keeps all they say as the object `report`; `tools/report.py` takes it out of a stick or an image. Seen on the Y520: `chips sixteen` right, 2.4 times a core (it was 4.4). T115 (television and radio from the air) written down.
- **v3.1.35** (12 October 2026)
  - Seen on the Y520: k_chips works; `chips circuit` with 168 threads at once 4673 thousand ticks against 5002 with 64 (4.4 times a core). New: `chips sixteen` - the same circuit with sixteen numbers at a time (`pyton/eu.py sixteen`, 87 instructions). For the Y520.
- **v3.1.34** (12 October 2026)
  - The words of the graphics chip moved into an eighth kernel suit, k_chips, at 0x96000 (the Y520's `mem` shows that memory free); k_words has room again. `chips circuit` with 168 threads (v3.1.33) is still to be seen: the photograph sent was of v3.1.32.
- **v3.1.33** (12 October 2026)
  - Seen on the Y520: `chips circuit` right - a circuit of Vatman's compiled for the chip; 4.8 times slower than one core. Now `chips circuit` allows 168 threads at once instead of 64. For the Y520.
- **v3.1.32** (11 October 2026)
  - Seen on the Y520: `chips time` right, the chip 11.4 times slower than one core on XOR of 1 MB. New: `pyton/eu.py circuit` makes a kernel from a circuit of Vatman's, and `chips circuit` runs Vatman's adder so on five rows of 1 MB (4096 threads), timed against the processor. For the Y520.
- **v3.1.31** (11 October 2026)
  - Seen on the Y520: `chips xor` right, 1024 of 1024. New: `chips time` - rows of 1 MB XORed by 2048 threads of a kernel of ours (123 instructions from `pyton/eu.py time`), timed against the processor. For the Y520.
- **v3.1.30** (11 October 2026)
  - Seen on the Y520: `chips ring` (batch), `chips kernel`, `chips memory` all say yes - the execution units wrote into our memory. New: `pyton/eu.py` (the execution units' instructions from words; proves the two kernels the Y520 ran) and `chips xor` - 128 threads XOR two rows into a third, compared with the processor. For the Y520.
- **v3.1.29** (11 October 2026)
  - `chips memory`: a kernel of 19 instructions for the Intel chip's execution units that writes 32 letters into a buffer of ours through the data port; the word shows them. For the Y520. T114 (a desk put together from objects) written down.
- **v3.1.28** (11 October 2026)
  - `chips kernel`: a batch that starts a kernel of ours - two instructions - on the Intel chip's execution units and says whether it ran. For the Y520.
- **v3.1.27** (11 October 2026)
  - Npad reads a text a letter at a time at one place (Tab: a word at a time). Npad stands on the desk.
- **v3.1.26** (11 October 2026)
  - A double click on the bar of a window that follows its size (Files, Npad) makes it as big as the screen; another puts it back. The shell's screen is cleared when the desk is left.
- **v3.1.25** (11 October 2026)
  - An update no longer writes a grown object into its neighbour: the build leaves every object its room, the kernel looks before it writes in place, and `update` checks the object on the disk itself. A disk spoilt so is mended by updating twice.
- **v3.1.24** (11 October 2026)
  - The floors are made by `floors on`, not at the start (the desk did not start with them on the owner's machine); they lie at the top of the memory under 4 GB and remember what reached into them.
- **v3.1.23** (11 October 2026)
  - Npad follows the size of its window: it can be pulled by its lower right corner.
- **v3.1.22** (11 October 2026)
  - `shapes` is drawn by all the cores. Vatman's maker of code knows less, choose and the latch; a circuit that remembers is timed (test/vatman/check_make.py: 400 random circuits right). A program's memory may lie above 4 GB. Npad's reader and `work` by program seen in QEMU.
- **v3.1.21** (11 October 2026)
  - The floors are loud until told `floors quiet`: a reach into them gives the red screen, which says where. The table of segments is counted, not fatal (the Y520 went out when the desk was entered).
- **v3.1.20** (11 October 2026)
  - `chips ring` goes on to a batch of commands in a page of its own: a register written and read back by the chip.
- **v3.1.19** (11 October 2026)
  - A program can make a picture of its own and show it with one call (programs function 0x17; PyTon: picture, picture_strip, picture_dot, picture_fill, picture_show). Doom draws its view through it at 320 x 200.
- **v3.1.18** (11 October 2026)
  - Floors, the first step: a cellar outside every table of pages with an empty floor around it; a reach into either, or a change of what the cellar guards, puts the machine out. `floors`, `floors test`. Seen in QEMU.
- **v3.1.17** (11 October 2026)
  - Mended: the Sentinel calls every object genuine again (three faults of the drawers: the list made by place, a plain name finding the source, gaps in the top table); Photon no longer stops the machine (data off the 16-byte line since v3.0.79); memory above 4 GB is used (16 GB machines said 2292 MB). All seen in QEMU.
- **v3.1.16** (11 October 2026)
  - Doom, the first piece (apps/Doom.asmo, PyTon): the data file read, the map E1M1 loaded, its walls drawn from where the player stands; the map from above. PyTon: data_take, peek.
- **v3.1.15** (11 October 2026)
  - Npad (apps/Npad.asmo): Notepad under its new name, with a reader that shows a text one word at a time at one place, each word as long as it needs.
- **v3.1.14** (11 October 2026)
  - `sentinel` lists only the objects that are CHANGED or MISSING. Seen on the Y520: Vatman with 4 cores, `shapes`, and the graphics chip carrying out a command of ours.
- **v3.1.13** (11 October 2026)
  - `work` lists every program that runs with the cycles of its turns (the multiplexer counts them at every turn).
- **v3.1.12** (11 October 2026)
  - `shapes`: three spheres joined smoothly and drawn by rays, moving for five seconds - the first piece of the engine without triangles.
- **v3.1.11** (11 October 2026)
  - `chips ring`: three pages of ours in the Intel chip's table of memory, a render ring set up, one command handed to it - an experiment that says whether the chip carried it out.
- **v3.1.10** (11 October 2026)
  - `vatman`: rows cut among the cores (cores_do); rows of fractions; points turned by a matrix - each timed and checked.
- **v3.1.09** (11 October 2026)
  - `NAME|part`: the bar stands between the name of an object and its part; the slash is still understood. A name may have neither.
- **v3.1.08** (11 October 2026)
  - `vatman` in the shell: a circuit read through, driven element by element and made into machine code by the system, with the times of each; rows of memory XORed a word, 128 and 256 bits at a time.
- **v3.1.07** (11 October 2026)
  - A seventh kernel suit, k_words, for words of the shell (`work`, `chips`). `chips` reads the Intel chip's registers; `chips wake` wakes its render part and reads its ring. T97: the 3D engine and Vatman's own instructions, as the owner described them.
- **v3.1.06** (11 October 2026)
  - `work`: the processor's own count of its energy (joules, watt-hours, watts) and of its work (cycles, instructions) since the start. `chips`: the graphics chips of the machine. test/vatman/bench.py: what rows and circuits cost each way, measured. Not seen on a real machine yet.
- **v3.1.05** (11 October 2026)
  - `kernel/seed/Vatman.asmo`: circuits written into banks of memory and driven by a controller - gates, a latch, whole rows worked where they lie; checked before they run. The seed's word `vatman`. `parts` moved from the kernel into the suit k_tools (6920 bytes of room in the kernel).
- **v3.1.04** (11 October 2026)
  - The reader of AML (`acpi devices`) moved from the kernel into the suit k_tools: the kernel has 5384 bytes of room again. Tasks T91 - T93 stand first in TODO.
- **v3.1.03** (11 October 2026)
  - `pyton/formats.py`: JSON, CSV and XML read and written, in PyTon; `from formats import ...` and `isinstance()` in py2asm. The same output by PyTon and by Python; held against Python's json, csv and ElementTree.
- **v3.1.02** (11 October 2026)
  - Alt + Tab goes from window to window. A window that is moved sticks to the edges of the screen and to other windows. A window whose program asks for its size (`window_w()`, `window_h()`) can be pulled by its lower right corner; Files can. An icon of the desk that is held goes with the mouse. Not seen yet.
- **v3.1.01** (11 October 2026)
  - The system's own programs (copycat, calc, chronos, notepad, paint) stand in the drawer `system`; "System programs" in the taskbar's menu of Desk2 opens it. Not seen yet. Seen working: the desk first, the Windows key twice, Alt + E. The owner's conversations with DeepSeek catalogued beside the project (Ninux/deepseek).
- **v3.1.00** (11 October 2026)
  - `apps/places.txt`: the build puts what need not stand at the top of the cabinet into a drawer - the top has 63 places and was full; 57 now. A list of 22 tasks of protection in TODO (T69 - T90).
- **v3.0.99** (11 October 2026)
  - NET begun: a program can ask the shell for a line and take what it said (`shell_ask`, `shell_state`, `shell_answer`); **Dock** shows what this machine gives out, the machines it knows and their Docks, and fetches; the link-icon (`type:link`) stands on the desk and fetches its thing; docs/PROTOCOLS.md has the rows for comments, video, sound, links, offers, packages, updates. Not seen yet. Ninazon is now Nizon.
- **v3.0.98** (11 October 2026)
  - The way back to English from a language one cannot read: Alt + E anywhere, the word `english` in the shell, "English" in the menus of Desk2 - never translated. GNU Unifont fetched into assets/fonts/unifont for Mandarin and Hindi (not drawn yet). Spanish and Russian seen working. The owner's idea of the gearbox written down.
- **v3.0.97** (11 October 2026)
  - The system speaks Spanish and Russian: every text passes a door where it is looked up in the object of the chosen language (`language es | ru | en`; `build_disk.py --language XX` for the start). `tools/lang.py` makes the objects from lang/XX.tsv and lays the Spanish accents over the font's own letters. 125 texts written in each. Not seen yet. Mandarin and Hindi wait for letters of more than one byte.
- **v3.0.96** (11 October 2026)
  - `tools/texts.py`: everything the system writes on the screen gathered into `lang/texts.tsv` (2427 texts), with a file for Spanish, Russian, Mandarin and Hindi beside it, to be filled. The system does not show them yet.
- **v3.0.95** (11 October 2026)
  - The system starts into the desk (Desk2, else the usual one; ESC within a second: the shell); from the shell the Windows key pressed twice goes to the desk. Not seen yet. The tearing of moved windows is seen mended.
- **v3.0.94** (11 October 2026)
  - Windows are put together in memory and shown band by band whole: large windows (Studio, Interfacer) no longer show bands of the desk through them while moved - written without QEMU, to be seen. The split screen's stripes are seen gone. The owner's list in TODO is one numbered task for each thing (T01 - T65).
- **v3.0.93** (11 October 2026)
  - The screen split in 4 or 9: the parts are put together in memory and shown in one copy - no more painting dark on the screen under every picture 25 times a second (the stripes the owner saw). Not seen yet. The fault of large windows losing parts while moved is read (three possible causes, in TODO), not mended.
- **v3.0.92** (11 October 2026)
  - Trainman begun: `kernel/seed/Trainman.asmo`, the conductor of memory in low PyTon - all the memory for what comes later taken at the start, a row of banks with head, seal and end, five words (give, take, hand, lock, whose), tickets, a share and a reserve; it finds a head or an end written over and writing into memory nobody has. The seed (0.3) loads objects into its banks; new words `banks`, `check`, `drop`, `trainman`. The same on all 27 targets.
- **v3.0.91** (11 October 2026)
  - Objects that come later: `py2many.py --object NAME --at PLACE [--full]` compiles a program by itself into an object; the seed (0.2) says where it is to lie (`room`) and takes it through the serial line (`load`). 25 of 27 targets take three objects - low PyTon, full PyTon with `arg`, and one of everything - and say what was walked (test/objects/run_objects.py); a Cortex-M3 takes the small one, an AVR none.
- **v3.0.90** (11 October 2026)
  - The full PyTon over low PyTon: `pyton/many/full_rt.py` (values, texts, lists, tuples, dicts - in low PyTon) and `pyton/many/full.py` (PyTon -> low PyTon); `py2many.py --full`. One program of everything prints the same under real Python, walked here, and on all 27 targets in QEMU (test/full/run_full.py). No collector yet, no fractions.
- **v3.0.89** (11 October 2026)
  - Seven more backs of py2asm for many machines: ARM9 (the older A32 instructions), MicroBlaze, Motorola 68040, SuperH SH-4, SPARC V9, DEC Alpha, PA-RISC - the seed starts on 27 targets in QEMU, each compared byte for byte. Division (and for PA-RISC multiplying and shifting) in low PyTon for the processors without such instructions. Not made: TriCore (no console in QEMU), RX and Hexagon (their manuals are wanted).
- **v3.0.88** (11 October 2026)
  - `pyton/asm.py`: the assembler of NinuxOS for x86 - NASM's syntax in, a flat image out, the bytes NASM makes (preprocessor, sections, some 480 instructions in 16 / 32 / 64 bits, SSE2, x87). 54 sources - boot sector, kernel, suits, UEFI start, objects, py2asm's programs - come out the same as from NASM 3.02 (test/asm/run_asm.py). tools/build_disk.py builds with it (`--nasm` is the old way); the image is the same file either way.
- **v3.0.87** (11 October 2026)
  - The x86 back packs its own bytes: the seed for all twenty targets is built without any assembler. NASM's text is now tried like the other texts.
- **v3.0.86** (11 October 2026)
  - Backs for PowerPC 32-bit (40p), SPARC V8 (LEON3) and OpenRISC: twenty targets pass in QEMU. The idea of waking old phones and devices recorded in TODO with what it takes.
- **v3.0.85** (11 October 2026)
  - The seed on MIPS little-endian, MIPS64 (both ends), ARM 32-bit (Cortex-A15, Thumb-2) and AVR ATmega1280: seventeen targets pass in QEMU.
- **v3.0.84** (11 October 2026)
  - The text for FASM assembled by flat assembler 1.73.35: the x86 seed starts, two Windows programs print the same, four objects assemble. A size on calls and jumps through memory for FASM. Only MASM's text is still unproved.
- **v3.0.83** (11 October 2026)
  - The texts for YASM, GNU as Intel and GNU as AT&T assembled by those assemblers: the x86 seed (64 and 32 bits) starts from each and says the same; two Windows programs run and print the same; four NinuxOS objects assemble. `.fill` -> `.rept` where GNU as needs it. FASM and MASM not yet on the machine.
- **v3.0.82** (11 October 2026)
  - `pyton/asm2many.py` and `py2asm --syntax`: a compiled program written for YASM, FASM, MASM, GNU as Intel and GNU as AT&T. Six programs read and written back for NASM give the same bytes (test/syntax/run_syntax.py). The other assemblers are not on this machine: their texts are unproved.
- **v3.0.81** (11 October 2026)
  - Backs for ARM Cortex-M3 (Thumb-2), Xtensa and AVR: the seed of the kernel now starts on all ten processors of the list (twelve targets), each compared byte for byte in QEMU. A section of the LaTeX document and of OPISANIE.md on the road to other processors.
- **v3.0.80** (11 October 2026)
  - `pyton/many/` - py2asm for many machines (low PyTon -> steps -> a back per processor, bytes packed by the backs themselves) and `kernel/seed/Seed.asmo`, the seed of the kernel: nine machines started in QEMU and compared byte for byte (x86-64, x86-32, RISC-V 64/32, ARM64, MIPS, LoongArch, PowerPC64, s390x). x86 text for NASM, YASM, FASM, MASM, GNU as Intel and AT&T.
- **v3.0.79** (11 October 2026)
  - `install N FREE`: NinuxOS in the unallocated space after the partitions, no line in the table; the first sector's code becomes a loader (a key in three seconds starts the other system); `install winboot` puts the old sector back.
- **v3.0.78** (11 October 2026)
  - Pictures with see-through dots (alpha): `image_dot` in the kernel, `alpha:yes` in META, PyTon `image` picks it. PNG -> picture at the build (`pictures/*.png`) and in the system (`import pic.png`, inflate written in PyTon in lolz; hw_service 25). The program Layers.
- **v3.0.77** (11 October 2026)
  - `import PATH`: a source from another stick as a type:script object for `build`. The object lolz reads FAT12/16/32 and finds the volume itself (MBR, GPT, or none). hw_service 24.
- **v3.0.76** (11 October 2026)
  - boot/Uefi.kasm: 64 sectors a reading; the extension found by its mark as well; on a stop it says what it read; thirty seconds to read it.
- **v3.0.75** (11 October 2026)
  - The start by UEFI: boot/Uefi.kasm (BOOTX64.EFI, a PE32+ image by hand), put by the build into a FAT16 volume at sector 0x8000 with its line in the table of partitions. Seen in QEMU with OVMF; the BIOS start is unchanged.
- **v3.0.74** (11 October 2026)
  - `link`: the xHCI debug capability switched on and driven as a device with two pipes (apps/Link.asmo, PyTon in ring 0); hw_service 23, memory for its rings. Run nowhere real yet.
- **v3.0.73** (11 October 2026)
  - `usbc` looks for the xHCI debug capability - the host controller's own way to be a device to another host.
- **v3.0.72** (11 October 2026)
  - `usbc`: the USB controllers by kind, UCSI, the network cards - what could join this machine to another.
- **v3.0.71** (11 October 2026)
  - TODO: Ask through a relay, an importer, formats for pages, two computers by a cable, a phone as a screen - written down with what is there and what each needs.
- **v3.0.70** (11 October 2026)
  - Seen in QEMU: the guard refuses a program the Sentinel does not know that asks for power from a window; All at once 9 with a click on a part. No code changed but the test program and the build's flag for it.
- **v3.0.69** (11 October 2026)
  - The battery's per cent on Desk2's taskbar: battery() for programs, the kernel asks the object acpi once a minute; the object keeps its tables between calls.
- **v3.0.68** (11 October 2026)
  - The object lolz reads exFAT and ext2/3/4 too; `files get *`; `kasm` lists six suits; the heading of `files` on a partition.
- **v3.0.67** (11 October 2026)
  - `files` reads NTFS: the object lolz (apps/Lolz.asmo, PyTon in ring 0), asked by `files` on any volume that is not FAT32; kernel services for it (sectors of the volume, a file put together and kept as an object, the folder we stand in). test/lolz/test_lolz.py makes an NTFS volume and tries the reader under Python.
- **v3.0.66** (11 October 2026) - the object acpi; seen in QEMU as far as QEMU can show
  - `acpi i2c`: the touchpads on I2C the tables describe - address, controller, interrupt,
    where each describes itself. `acpi touch`: the first one asked through its DesignWare
    controller (never run against a real one). `wifi`: which Wi-Fi card, which firmware it
    wants - no driver.
- **v3.0.65** (11 October 2026) - a part of the kernel written in PyTon; seen in QEMU
  - **`battery`**: how full, charging or not, mAh / mWh, volts, the mains, the lid - by running
    the machine's own ACPI methods. The reader of ACPI's byte code is the object `acpi`
    (apps/Acpi.asmo, PyTon): a tree of names, fields in memory / ports / PCI settings / the
    embedded controller, about 90 kinds of term. `acpi run PATH`, `acpi names`, `acpi dump`.
  - The kernel runs that object itself in ring 0 and hands it hw() - the machine (New.kasm:
    hw_run, hw_service). py2asm: the system function hw.
  - test/acpi/test_acpi.py: the reader tried under Python against QEMU's DSDT and a made table.
- **v3.0.64** (11 October 2026) - the kernel (New.kasm); seen in QEMU
  - `acpi devices`: the first part of a reader of ACPI's byte code - it walks the DSDT and the
    SSDTs and says every device by its path and its id. The ground under battery, touchpad on
    I2C and the rest of 13 (laid out in TODO.md in seven parts).
- **v3.0.63** (11 October 2026) - two new kernel suits; seen in QEMU
  - **k_tuner** and **k_puffer**: Tuner and Puffer cut out of k_tools into suits of their own
    (kernel/suits/Tuner.kasm, Puffer.kasm), in the upper part of the room k_tools had. The
    kernel's loader of suits knows six; the gates go to the new ones; the build makes and
    signs their objects. `puffer GO` wrote a stick that starts.
- **v3.0.62** (11 October 2026) - Tuner (suits/Tools.kasm)
  - `tune volt N`: the cores N millivolts under their voltage (undervolting). In QEMU only
    its refusal is seen; the real thing is to be tried on the laptop.
  - Mended: 21 bare addresses in the suit k_tools written as names - the words of `tune` and
    the texts of `keyboard test` aimed at the wrong bytes since code was put in before them
    in v3.0.49.
- **v3.0.61** (11 October 2026) - names only; the same bytes. NOT pushed unsealed.
  - every function of the kernel and of the four suits has a name for what it does - the last 62 named from their bodies (Photon's tables, Tuner, the network's ARP, IP, TCP and DHCP, HD Audio, update's check of an image). Where a comment in renames.txt begins with 'by its use' or 'by its text' the body was not read to its end. 0 functions are still only placed.
- **v3.0.60** (11 October 2026) - names only; the same bytes. NOT pushed unsealed.
  - the larger functions named from their beginning, what they call and who calls them (74): the loader, the multiplexer's windows, the old PyTon's statements, the network (ARP, IP, TCP, DHCP, Meta Net), update, sound, USB transfers. The project now goes to GitHub sealed (branch sealed). 62 functions are still only placed.
- **v3.0.59** (11 October 2026) - names only; the same bytes. NOT pushed unsealed.
  - the suits' small functions and the extension's mid-size ones read and named (about 115): files and Tuner, the network, xHCI and USB sticks, HID, the old PyTon's expressions, Ed25519's points, the GPU's queues. 139 functions are still only placed.
- **v3.0.58** (11 October 2026) - names only; the same bytes. NOT pushed unsealed.
  - the small functions of the extension read and named (160): the multiplexer, the old PyTon's code writer, Ed25519 and SHA-512, USB, install, the GPU, Photon. 255 functions are still only placed.
- **v3.0.57** (11 October 2026) - names only; the same bytes. NOT pushed unsealed.
  - The core of the kernel read to the end: 60 functions, the 26 gates of the core, the 15
    gates into the suits - each named for what it does. 412 functions of the extension and
    the suits are still only placed.
- **v3.0.56** (11 October 2026) - names only; the same bytes. NOT pushed unsealed.
  - No `fn_` is left in the kernel and the suits: about 90 more functions named by what they
    do (the console, serial port, PS/2, ATA, SHA-256, Ed25519, the cabinet's put and remove,
    passwords and locks, cores, PCI, AHCI, NVMe, install), the rest placed by the part of the
    kernel they lie in. tools/kdis/digest.py: what each function calls, touches and is called by.
- **v3.0.55** (11 October 2026) - names only; the same bytes. NOT pushed unsealed.
  - 259 functions that are not read yet carry the part of the system they lie in and their
    address instead of `fn_` (usb_, mux_, ahci_, nvme_, pt_, gpu_, tools_, net_ ...).
  - api_procket, api_meta_lines, api_desk_asks: three more places of the table programs are handed.
- **v3.0.54** (11 October 2026) - a tool and names; the same bytes. NOT pushed unsealed.
  - `tools/pack_git.py`: the project to GitHub as one sealed file (git bundle + gpg AES-256,
    the branch `sealed`); the password in build/key/archive.pass, on this PC only.
  - 15 more names: the multiplexer's input (mux_event, mux_task_at, mux_drag, mux_park ...).
- **v3.0.53** (11 October 2026) - names only; the same bytes
  - 57 more names: functions and data of the suits (update, files and its FAT32, Tuner, Meta
    Net, HD Audio, EHCI / UHCI / OHCI), the Sentinel's check and its list of genuine
    identities, ACPI's table finder. tools/kdis/rename.py now names what lives only in a suit.
- **v3.0.52** (11 October 2026) - the kernel (New.kasm), names, TODO
  - `acpi`: which devices the machine's DSDT names - battery, embedded controller, lid,
    touchpad on I2C, PS/2 mouse, PS/2 keyboard. The first step to their drivers. Seen in QEMU.
  - 51 more names: the gates of the core and what stands behind them (the same bytes).
  - TODO: a grey mode of the display, layers of the desktop, a dragged icon on the mouse.
- **v3.0.51** (11 October 2026) - a hole closed (the build, New.kasm); seen in QEMU
  - A program the Sentinel did not know could switch the machine off. Objects the build added
    all carried identity 0, and 0 passed for genuine: each has its own identity now, and the
    shell again refuses to run code the Sentinel has not verified.
  - api_guard asks its question under the kernel's page tables (under a program's the answer
    was always "known").
  - `build_disk.py --unknown-program`, apps/Stranger.asmo, test/qemu/q_v3_guard.txt, q_v3_click.txt.
- **v3.0.50** (11 October 2026) - names only; the kernel's bytes are the same
  - 92 functions and data of the kernel named (tools/kdis/renames.txt), among them the disk
    readers used by `parts` and `lolz`: ahci_command, ahci_io, usb_disk_io, ahci_ports.
- **v3.0.49** (11 October 2026) - the kernel (New.kasm, suits/Tools.kasm); seen in QEMU
  - `lolz P`: `files` (list, cd, get - FAT32) reads partition P of a SATA disk instead of the
    USB stick; `parts` numbers the partitions; `lolz off` goes back. Reading only.
  - Kernel.sym.inc: two new names (lolz_io, lolz_first) - a suit calls code of New.kasm.
- **v3.0.48** (11 October 2026) - the kernel (New.kasm); seen in QEMU
  - `parts [N]`: the partitions of a SATA disk - MBR or GPT, the kind, the name, where each
    begins and how big it is. Reading only. The first step of winlolz / linlolz.
- **v3.0.47** (11 October 2026) - the build
  - The image begins with nobody: the person that came with the stick (`petya`, in the object
    `accounts`) is taken out by tools/build_disk.py. Seen in QEMU.
  - TODO.md set right: AHCI and NVMe drivers are in the kernel already.
- **v3.0.46** (11 October 2026) - the kernel (New.kasm); seen in QEMU
  - A word that begins with `desk` is run as a desk: `desk2` alone now does what `desk desk2`
    does (programs in windows, the taskbar).
  - The backup pool is not looked for on an ATA disk too small for it: no `[ata] read error`.
  - Five people tried with right levels: the limit holds; the image carries one already
    (`petya`). Scripts: test/qemu/q_v3_v46.txt, q_v3_people.txt.
- **v3.0.45** (11 October 2026) - papers only
  - TODO.md: the system in unallocated space (what is possible on a disk of its own, beside
    MBR, beside GPT; what must change in the kernel); winlolz and linlolz cut into parts
    with an order; a desk typed by its name must run as a desk (the owner's Desk2 "did not
    work" because it was typed `desk2`, not `desk desk2`).
- **v3.0.44** (11 October 2026) - papers only
  - The fair trade: information for processor time, verified as a blockchain does it; why -
    everyone paid for what they give. `docs/OPISANIE.md` part 3a, TODO.md.
- **v3.0.43** (11 October 2026) - papers only
  - The owner on the supercluster: the pair pow-spc (power for space) as the measure of what
    each gives; content kept alive by caches, seeds and a threshold. With Claude's notes.
    `docs/OPISANIE.md` part 3a, TODO.md.
- **v3.0.42** (11 October 2026) - papers only
  - The supercluster: every machine a node that gives processor and disk to a common pool;
    how the shared disk, the shared computing and the finding may be made, what fits and what
    does not, the sum of the power without hype. `docs/OPISANIE.md` part 3a, TODO.md, the
    architecture document.
- **v3.0.41** (11 October 2026) - papers only
  - META as the owner made it clear: local or global with servers and gates; games streamed as
    objects, not installed; objects in META work as programs of the desktop do. In
    `docs/OPISANIE.md` (part 3), TODO.md and the architecture document.
- **v3.0.40** (11 October 2026) - papers only
  - `docs/OPISANIE.md`: the description of the system the owner asked for - what it is for,
    how it works and why it is built so, how it differs, strengths and weaknesses, what is
    new, the open questions. TODO.md points to it first and takes in Dock and pin, the health
    of the cabinet, META's photon maps, every architecture.
- **v3.0.39** (11 October 2026) - papers only; the image is the same but for the version
  - `docs/NinuxOS_Architecture.tex`: a new section, "The decisions" - what the conversations
    settled: what the system is, how the work is done, how the recovered system may be
    changed, the decisions of design made on the way, what was asked for and not begun.
  - The owner's decision on Photon, Puffer, Tuner, META: suits for what needs the kernel,
    programs for what only draws - in TODO.md, for later.
- **v3.0.38** (11 October 2026) - the full test
  - **Everything was run**: `python test/qemu/run_all.py` drives all 30 test scripts through
    QEMU and writes `test/qemu/RESULTS.md`; `tools/qemu/sheet.py` puts many pictures of the
    screen on one sheet. No script ended in a fault or a stop. All 19 programs of v2.9.59
    compiled by the new py2asm start and draw. TODO.md begins with the account: what works,
    the 13 things that do not or were not tried, and how to mend each.
  - **Support works again**: the page was lost before the disk was (it held a line of Puffer's
    text); written anew with the QR picture.
  - **The Sentinel no longer says "1 CHANGED"**: the build makes every line true by name.
  - New test scripts: `q_v3_compare`, `q_v3_misc`, `q_v3_support`.
- **v3.0.37** (11 October 2026) - the image is the same but for the version
  - **Where Photon, Puffer, Tuner and META really are** - read from the desk down to the code:
    Puffer, Tuner and META are not in the kernel but in the kernel suit `k_tools` (an object of
    the cabinet with 21 entries); Photon is in the kernel's extension. `tools/kdis/own.py`
    measures what belongs to one entry only. TODO.md has the account and the order in which
    they can become objects of their own. Nothing was cut yet.
  - TODO.md: a screen saver as in The Matrix, the falling threads being the real processes.
  - Three more names in the kernel: `suit_load`, `photon_run`, `desk_asks`.
- **v3.0.36** (11 October 2026) - seen in QEMU
  - **Socials is a program**: it knows your handle (NAME@MACHINE), writes a message as a
    **parcel** - an object whose META is the envelope of docs/PROTOCOLS.md - and lists the
    parcels from you and for you. The first code of the protocols.
  - py2asm: `save_object(name, data, meta)`, `data_len`, `data_code`.
  - TODO.md: Zipper (everything kept packed, unpacked when asked for) - it can be done, the
    objects of the cabinet pack to 31%; the plan is there.
- **v3.0.35** (11 October 2026) - seen in QEMU
  - **A damaged table of the cabinet no longer stops the system**: the loader reads the copy.
    An image with the table's sector wiped starts with all its objects (it started with none).
    And every writer of the table now keeps the copy, not only `cabinet_save`.
    The start says "NinuxOS v3.0.35 ...." and "Video." - two texts of the loader were made
    shorter to make room for this in the part of the kernel that cannot grow.
  - **A program the Sentinel does not know is not handed everything**: power, the services of
    the extension, closing and typing into other programs are refused to it.
  - **Names**: 45 more in the kernel (91 now) - the disk, the console, the screen, the loader.
    What was written after the recovery lies in a file of its own, `kernel/New.kasm`.
- **v3.0.34** (11 October 2026) - seen in QEMU
  - **Letters of other sizes**: `text_big(x, y, text, colour, times)` draws the system's letters
    2, 3, 4 ... times as big (py2asm; no kernel change). The clock of Desk2's curtain and the
    title of Socials use it.
  - TODO.md, part 4f, from the owner: two laptops joined by a USB-C cable with a protocol that
    takes turns ("check-mate") and what the hardware allows; NET Express (making content for
    NET from templates: blog, vlog, shop); Fast Reels.
- **v3.0.33** (11 October 2026) - tried on Windows
  - **The other dialects: c2asm, c++2asm, c#2asm, java2asm, js2asm.** One reader for the five
    (`pyton/clike.py`) turns the text into PyTon and py2asm compiles it - one back end, the
    same assembly. Plain code only: no classes, structs, interfaces, inheritance.
    `pyton/test_dialects.py`: one program written six ways prints the same six times.
- **v3.0.32** (11 October 2026) - seen in QEMU
  - **The screen split in 4 or 9**: the desk and every program that runs, each in its part of
    the screen, made small, all live at once. A click on one makes the screen whole again with
    that one in front; ESC brings the screen back as it was. In the multiplexer of the kernel;
    "All at once: 4 / 9" in the menus of Desk2; `split(n)` in PyTon.
- **v3.0.31** (11 October 2026) - seen in QEMU
  - **Desk2 has the system's own menu on an object**: clone, rename, hide, inject, lock, park,
    drop, clean, erase, share, transfer, broadcast, subscribe - the same page the old desktop
    shows, through NET. With it Desk2 does all the old desktop does, save three small things.
  - py2asm: `ob_call_on` (call a socket with an object itself), `ob_text` (a socket's text).
- **v3.0.30** (11 October 2026) - seen in QEMU
  - **Desk2: what the old desktop could not do.** A bag opens as a panel *over the desk*, with
    the things' own pictures - a click starts one. A click on the top edge of the screen
    brings the **curtain** down (settings, files, shell, power, what the machine is). **More
    desktops**: `< 1/2 >` and PgUp / PgDn; an icon let go at the edge of the screen moves to
    the desktop on that side.
- **v3.0.29** (11 October 2026) - seen in QEMU
  - **Desk2 does what a desktop is expected to do**: the card of an object when the mouse rests
    on its icon; the right button's menu (Open, View, Edit, **Data dump**, About it - and on the
    desk itself Settings, Files, Tidy the icons, The shell); the start menu (N) with Restart and
    Shut down; icons can be moved and stay where they are put. 470 lines of PyTon.
- **v3.0.28** (11 October 2026) - seen in QEMU
  - **Desk2: the desktop written anew, in PyTon** (`apps/Desk2.asmo`, 230 lines - the source is
    there to be read and changed). `desk desk2` in the shell runs it; `desktop` still runs the
    old one. It has the wallpaper, the icons, drawers, programs in windows, pages, a taskbar
    with the running programs and the clock. Not yet: the start menu, the card, the context
    menu, dragging.
  - The kernel: `desk NAME` runs any object as the desktop (under the multiplexer).
  - py2asm: `cabinet_top`, `drawer_first`, `drawer_count`, `ob_flags`, `ob_state`, `open_with`,
    `task_name`, `task_focus`, `tasks_changes`, `task_focused`.
- **v3.0.27** (11 October 2026) - seen in QEMU
  - **py2asm: pictures and more of what the desktop stands on** - `image`, `image_fit`, `clip`,
    `clip_off`, `rect_save`, `rect_restore`, `cabinet_changes`, `power`, `ob_call` - each read
    whole in the kernel first.
  - **Bags shows the things' own pictures**: 48 x 48 in the panel, made small on its icon (nine
    of them, as on a phone). A thing without a picture of its own keeps the coloured tile.
  - `tools/kdis/show.py`: read one function compactly, or how a system function is called.
- **v3.0.26** (11 October 2026) - the image is the same but for the version
  - **The desktop read through** (the first step of writing it anew): it is 47 functions, 2510
    instructions - the 1.3 MB are the wallpaper. 36 of its functions have names now
    (`desk_run`, `desk_draw`, `object_open`, `card_draw`, `context_menu`, `taskbar_page`,
    `action_do` ...). `docs/DESKTOP.md`: its parts, the system functions it stands on, and the
    order in which it is to be written in PyTon.
  - `tools/kdis/outline.py`: a line a function for any recovered source. `rename.py` now also
    works on one object with its own list. Five more functions of the kernel named.
- **v3.0.25** (11 October 2026) - seen in QEMU
  - **The silent backup.** Every object a program saves is at once written a second time into
    a backup pool of 32 MB outside the cabinet - nothing asked, nothing said, no maintenance
    mode. `backup` lists what is kept, `backup get N` brings a save back into the cabinet,
    `backup clear` empties the pool. A disk under 64 MB has no pool; saving works as before.
- **v3.0.24** (11 October 2026) - seen in QEMU
  - **The table of the cabinet is written twice.** A copy lies right behind it and is written
    first; a cut of the power during a writing leaves one of the two whole.
    `tools/table_copy.py check|restore` looks at both and puts the copy back.
  - **A click in the bottom right corner of the screen brings the keyboard** in the shell: a
    machine without keys can call it.
  - `tools/qemu/qrun.py --write`: what the system writes reaches the image (for a copy).
- **v3.0.23** (11 October 2026) - seen in QEMU
  - **`keyboard`: a keyboard on the screen of the shell.** Five rows of keys on the bottom of
    the screen, typed with the mouse (or a finger, where the screen is a mouse to the system);
    the text keeps to the lines above; Shift holds for one key; `keyboard` again takes it away.
    In the kernel: a mouse event of api_poll passes `kb_mouse`, which turns a click on a key
    into that key - so everything that reads keys in the shell takes it.
- **v3.0.22** (11 October 2026) - the image is the same but for the version
  - **The first real names in the kernel**: 41 functions and variables of the multiplexer
    (`mux_run`, `mux_task`, `mux_turn`, `mux_free_task`, `mux_focus` ...), the shell
    (`shell_command`, `shell_commands`), objects and memory (`ob_find`, `ob_call`, `mem_free`,
    `cabinet_save`, `maint_check`), the keys (`key_next`, `key_alt` ...), each with a line
    that says what it does. `tools/kdis/rename.py` applies `tools/kdis/renames.txt` to the
    kernel, its symbols and the suits and checks that no byte changed.
- **v3.0.21** (11 October 2026) - seen in QEMU (4 cores)
  - **`cores solo`, `cores one`, `cores all` work outside maintenance mode**, for the session;
    only keeping the setting on the disk needs `maint`. They used to be refused, so `bench`
    gave the same numbers whatever was typed - that was the whole of "bench always the same".
    With 4 cores: shared work 130 ms, one core 420 ms; after `cores solo` 410 ms.
  - The room for new kernel code is about 24 KB, not 4.6: 0x78000 was only the crash screen's
    idea of where kernel code ends (now 0x80000). The build stops if the extension would reach
    the suits.
- **v3.0.20** (11 October 2026) - tried on Windows; the programs once in QEMU
  - **PyTon programs give memory back.** The runtime looks for the blocks nothing points at any
    more and uses them again (`rt_collect` in `pyton/runtime.inc`): a program that makes and
    drops 160 MB now asks the system for a few. `memory()` says how much was asked.
    `pyton/test.py --stress` checks it the hard way; `examples/garbage.py` is the new test.
  - Files: a line of the description came out as ", written in pyton".
- **v3.0.19** (11 October 2026) - seen in QEMU
  - **`tasks`** in the shell: the programs kept while the shell has the screen, a line each;
    **`tasks close N`** closes one (its memory comes back). The first command written since the
    recovery: the shell asks new code in the extension about a word its own table does not have.
- **v3.0.18** (11 October 2026) - the image is the same but for the version
  - **The extension of the kernel can be moved.** The compiled kernel was read again with the
    22 pointers and 77 code starts found since (the graphics drawing, a driver, the interrupt
    stubs had stayed rows of bytes): 58.8% of it is code now, was 55.6%. The source gives the
    same bytes. With one `nop` put at the start of the extension the system starts and runs
    the shell, the desktop and programs (QEMU, one run) - before, it drew garbage.
    New kernel code is no longer tied to the end of the extension. The core still is fixed.
  - `tools/kdis/kdis.py` takes `pointers.txt` and `names.txt`; `tools/kdis/handwork.py` carries
    the code written by hand (Alt + *, programs live on) into a freshly read source and checks
    the bytes; `seeds.txt`, `pointers.txt`, `names.txt` hold what was learned.
- **v3.0.17** (11 October 2026) - the image is the same but for the version
  - Tried in QEMU whether the kernel can be moved (one `nop`): not yet. Found and named on the
    way, the kernel staying the same bytes: 23 instructions that used addresses of the kernel
    as numbers, the multiplexer's table of 18 functions and 4 more pointers that lay as plain
    bytes. What is left is code never read as code. TODO.md has the whole account.
  - `tools/kdis/numbers.py` (numbers that are addresses), `tools/kdis/pointers.py` (pointers in
    rows of bytes get names).
  - The rule until then: new kernel code at the end of the extension only.
- **v3.0.16** (11 October 2026) - seen in QEMU
  - **Programs live on.** Leaving the desktop no longer closes the programs that run: they are
    kept as they are and the next `desktop` shows them again where they were, the keys going
    to the window that was on top. With nothing open the desktop ends as before. In the kernel:
    three places of the multiplexer call new code at the end of the extension (`mux_leave`,
    `mux_begin`, `mux_order`), each call exactly as long as what it stands for;
    `--plain-kernel` builds without it.
- **v3.0.15** (11 October 2026) - **the first version since v2.9.59 seen running** (QEMU)
  - Tried in QEMU with the owner's leave: the system starts with the new boot sector, the
    changed kernel and our key; the Sentinel takes all 103 lines but donate; pyhello, Alt + *,
    Bags (no page fault any more), Files with data dump, Socials work. TODO.md has the list.
  - Settings: the page is on the desk now (the taskbar opens only what is there; an object
    whose header has the lowest bit at 0x50 set is hidden from the desk), so the button works.
  - Bags: a shorter first line of help (it ran over the panel).
  - test/qemu/q_v3_quick.txt, q_v3_apps.txt, q_v3_settings.txt.
- **v3.0.14** (11 October 2026) - nothing in the image changed but the version
  - The build makes `kernel/Kernel.sym.inc` anew from the kernel it has just assembled: the
    suits follow when code is added anywhere in the kernel, not only at the end of the extension.
  - `tools/kdis/says.py`: comment lines above the functions of the kernel and the suits with the
    texts each points at (`; says: '...'`). The same bytes come out.
  - TODO.md: how the multiplexer runs programs, read from the kernel, and the three changes
    "programs live on" needs.
- **v3.0.13** (11 October 2026) - not run in the system
  - **py2asm: the last functions the programs of v2.9.59 call** - load_image, save_image
    (Paint, Nest), sound_play (PyNamp), net_ask, net_state, net_answer (Ask) - written after
    the runtime found in those four programs. All 20 programs of `apps/` now compile and
    assemble with the new py2asm (they were 16).
  - `python tools/build_disk.py --compare`: a drawer `compare` with those programs compiled by
    the new py2asm as `pyNAME`, to be tried beside the old ones. The old ones are not touched.
  - Read on the way: a picture object is width, height, then 4 bytes a dot; a sound object may
    be a WAV (its part `data` is played, at most 0xBB800 bytes a call).
- **v3.0.12** (11 October 2026) - not run in the system
  - **The project inside the system.** Every build makes a drawer `project` in the cabinet:
    the texts `changelog`, `todo`, `directive`, `protocols`, `tests` (read with `view`), and
    the sources of Files and Socials as source objects (Bags' source was there already). The
    last build carries the last state even if git is out of reach. `--source-inside` also puts
    the whole source with the conversations in as the object `nxsource` (19 MB; to be tried
    once before it is the rule); `--nothing-inside` builds without the drawer.
  - TODO.md, part 2a: the other dialects - c2asm, c++2asm, c#2asm, java2asm, js2asm - over the
    one back end of py2asm; plain code only, no classes, no OOP. An idea for now.
- **v3.0.11** (10 October 2026) - written to the owner's order; none of it has run in the system
  - **The boot sector** no longer looks like a FAT12 diskette: it says "no FAT" and carries a
    partition table with one partition of a kind no other system opens (0x7F). Windows should
    no longer write over the kernel. `--old-boot` builds with the old sector.
  - **The kernel: Alt + \*** (the star of the number keys, or Alt + Shift + 8) turns the display
    off and on, in the shell, on the desktop, in every program - the first code written into the
    kernel since the recovery (112 bytes at the end of the extension, nothing else moved).
    By the VGA registers of the display adapter. `--plain-kernel` builds without it.
  - **At most five people** (`user add`): was six. In k_tools.
  - **Bags, written anew**: a folder on the desktop as on a phone. The icon shows the first nine
    things inside; a click opens a panel without a frame; a click starts a thing, the right
    button takes it out; three pages; L makes it a vault that asks for a password. A clone with
    another name is another folder. The old Bags (and its page fault on Esc) is gone.
  - **Files**: the file manager - every object with its type and size, and what it says about
    itself; Enter opens; **D = data dump**: the DATA of an object out as an object of its own.
  - **Settings**: the page `curtain` (Screen, Sound, Network, People, Machine, Power), opened by
    "Settings" on the taskbar. **Socials**: the empty program.
  - **py2asm**: ob_size, ob_data, data_dump, own_len, own_code, text_meta. The build compiles
    the programs of `apps/py2asm.txt` itself.
  - **The build** (`tools/build_disk.py`): the sources are what counts now - a changed page,
    script or program text, a changed `objects/*.asmo.kasm`, a suit of another size are put in;
    an object that grew is moved behind the last one; a new file in `pages/` becomes a page;
    everything the build adds gets a line in the Sentinel's list (98 -> 103); an object put in
    the place of another keeps its identity.
  - **tools/make_font.py**: a .ttf -> the object `font`. **docs/PROTOCOLS.md**: the first
    writing of the protocols (messages, pictures, video, files between handles).
  - Found on the way: the system's table +0x80 calls a named socket of another object; the
    desktop draws the image named by `icon` in META, and asks the socket `draw` only if there is
    none; the kernel takes 0x50000-0x78000 for its extension.
- **v3.0.10** (10 October 2026)
  - TODO.md begins with "The order of work": 35 things in six steps - the gate (the owner's
    tests), what needs no kernel, the kernel, the desktop, machines, what NinuxOS is for - each
    with its size. Part 4e: Bags as folders, more desktops (slide or film strip), settings as a
    curtain, vDNA as the form for closed code with a universal constructor.
- **v3.0.09** (10 October 2026)
  - TODO.md, part 4d, and DIRECTIVE.md: the owner's design, where NinuxOS is not like the other
    systems - no installing (a program is a whole object), no permissions (relays instead), open
    by presumption (vDNA for the closed case), no web and no browser (NET of NinuxOS machines,
    protocols), the chain of machines that carries NET and META. To build: `data dump`, the silent
    backup and its pool, touchpads and touch, languages, the battery, settings, a file manager,
    the split desktop (multiboxing).
- **v3.0.08** (10 October 2026)
  - TODO.md, part 4c: NinuxOS measured against macOS, Windows, Linux and Android, area by area -
    what it has, what is missing, what must be there before anyone else can use it; the order
    that follows from it; Claude's notes on the owner's ideas (the governor, the wall between the
    desktop and the shell, 5 users).
- **v3.0.07** (10 October 2026)
  - `assets/fonts`: the three font families v2.9.59 was made with (Exo for the shell, JetBrains
    Mono, Russo One), from the owner.
  - TODO.md, part 4a: what an operating system needs and NinuxOS does not have yet - twelve
    points, the worst first. Part 4b: the owner's notes of today - kill and the desktop that
    closes everything, cores solo and bench, at most 5 users, an instance of the system on every
    disk with a governor, the wall between the desktop and the shell.
- **v3.0.06** (10 October 2026)
  - `docs/TESTS.md`: the full list of system tests for the owner, in the order they depend on each
    other, with what must be seen and what it means if it is not: the build, Puffus and the stick,
    the start, the seals, the cabinet, the programs of the new py2asm, everything old, the source
    container, and the proof that code can be added to the kernel.
- **v3.0.05** (10 October 2026) - a source for everything that is compiled
  - The kernel: the tables of addresses in its data found and followed (the shell's commands, the
    functions for programs, 369 addresses in all) - 55.6% of the kernel is code, the rest is
    texts, zeros and tables; no instruction is left as bytes; the variables in memory, the
    loader's addresses and the size of the extension are names. `cmd_*` and `api_*` are real
    names. Written so that lines can be added; not proven by running a changed kernel.
  - The four kernel suits as source (`kernel/suits/*.kasm`); the build assembles them and signs
    them. Their format: 64 bytes of signature, the slot, the size, the code.
  - Corrected: v3.0.04 changed the key but left the suits signed with the old one - the system
    would have refused k_tools. The build signs the suits now.
  - The build finds the places it fills in (the key, the hash) by what the source holds there,
    not by a fixed address.
  - Still the same bytes as v2.9.59 everywhere except the version, the key and the signatures.
- **v3.0.04** (10 October 2026) - the build can change the system
  - Read from the image and written into `tools/build_disk.py`: the SHA-256 the core keeps of the
    extension; the Sentinel's list (98 lines of name + SHA-256, signed with Ed25519) and the place
    of its public key in the kernel; the table of the cabinet at sector 481 and the drawers.
    The build now writes the version into the whole kernel, adds the objects of `build/add/` to
    the cabinet, seals the extension, writes the Sentinel's list anew and signs it with a key of
    its own (`build/key/build.key`, made at the first build, not in git).
  - `disk.img` v3.0.04 has two programs made by the new py2asm in its cabinet: pyhello, pycalc.
  - `tools/kdis/odis.py`: all 34 compiled objects as NASM source in `objects/` - Desktop, Studio,
    NET, the twenty programs - each assembling to the same bytes, with names for the header, the
    sockets and every relocation.
  - kdis corrected (`retq` ends a function); `kernel/Kernel.kasm` made anew: 41% recognised code.
  - The system has 107 objects, not 165: 58 in the image are old copies.
  - Nothing of this ran on a machine: the owner tests (TODO.md, part 1).
- **v3.0.03** (10 October 2026)
  - The system shows the version of the project: the build writes `VERSION` over `v2.9.59` in the
    texts of the kernel's core (the line of the loader, the top of the shell, `info`, the log) -
    four places, the same length, nothing moves. The extension is left as it is (its SHA-256 check),
    so `machine` and Setup still say v2.9.59. `--keep-version` builds without it. Not tried:
    the Sentinel will probably list @kernel as CHANGED.
  - `Puffus.exe` in the folder is still the one of v2.9.60 (it was open and could not be replaced):
    close it and run `tools\puffus\make_puffus.cmd`. It builds before it writes, so the stick gets
    the new number either way; only the source container on the stick needs the new Puffus.
  - DIRECTIVE.md: VERSION goes up with every update. TODO.md: Socials, the social network of the system.
- **v3.0.02** (10 October 2026)
  - py2asm: the rest of the system's functions found in the old runtime and connected
    (`pyton/ninux_system.inc`): save_text, save_page, load_text, ob_count, ob_meta, meta_of,
    system, logline, random, spawn, kill, key_send, play, sound_stop, save_rating, screen_w,
    screen_h; textl and textof in prelude.py. 16 of the 20 programs of v2.9.59 compile and
    assemble; Paint, Nest (images), PyNamp (a sound object) and Ask (the network) wait.
  - Corrected from v3.0.01: ticks is place +0xA0 (not +0x10, which is the size of the screen);
    key_mods is the second value poll gives.
  - Learned on the way: a program that saves a text builds the whole object itself and leaves
    the identity 0 - the system fills it in when it saves.
  - `test/try`: pyhello, pycalc, pychronos, pynotepad, pybags as objects. Nothing was run.
- **v3.0.01** (10 October 2026)
  - The project moved to the folder `NinuxOS_v3`; `DIRECTIVE.md` says how the work goes.
  - py2asm reaches NinuxOS: fill, fill_round, text, window, poll, key, the mouse, the cursor, ticks,
    log and meta are connected - their places in the system's table were read from the runtime of
    the old programs. Calc and ASMONCRAFT compile with the new py2asm; the other 18 programs wait
    for save_text, load_text, ob_meta, system and the rest (TODO.md).
  - prelude.py has names of its own now: a program may have a `_helper` with the same name.
    `char`, `code`, `field`, `textof` of the v2.9 PyTon are there for the old programs.
  - `test/try`: pyhello and pycalc as objects, to find out whether `files get` takes them.
  - The architecture document: the shell and all its commands (the help text taken out of the
    kernel), PyTon and py2asm in full, the formats (kernel on the disk, the source container, the
    QEMU scripts), versions.
  - Nothing of this was run: by the directive the owner tests.
- **v3.0.0** (10 October 2026) - versions are v3.x.xx from here. The system on the disk is still the
  v2.9.59 kernel (TODO.md, part 1).
  - PyTon: `pyton/py2asm.py` written anew. The program is read with Python's own parser and compiled
    to assembly: for, break, continue, +=, dicts, tuples, sets, fractions, slices, f-strings,
    comprehensions, default values, *args, def inside def, lambda, functions as values,
    try / except / finally / raise, the methods of texts, lists, dicts and sets. No class, on purpose.
    Most of the language is written in PyTon itself (`pyton/prelude.py`) on a small assembly core
    (`pyton/runtime.inc`). `python pyton/test.py` runs the examples under real Python and compiled
    (a Windows .exe made by nasm alone) and compares: the same output.
  - For NinuxOS py2asm writes an ASMO v4 object, but only print and input reach the system yet:
    13 of the system's functions are not found (`pyton/platform_ninux.inc`).
  - The source container: `tools/source_container.py` packs every file of the project;
    the build makes it, Puffus writes it onto the stick 1 GiB from its start.
  - TODO.md: where everything is if the disk is lost again; winlolz / linlolz (the disks of
    Windows and Linux); file names with Greek letters (.Ω for the system).
- **v2.9.60** (10 October 2026) - the project is back after the disk was lost. The system itself is
  still the v2.9.59 that came off the stick (its kernel says v2.9.59: other bytes in the kernel would
  fail its SHA-256 check, and nothing signs a new one yet - TODO.md). New in the project:
  - the whole system taken from a bootable stick: `disk.img`, the 165 objects of the cabinet,
    the PyTon sources of 20 programs, the pages, themes and scripts
  - `boot/Boot.kasm` and `kernel/Kernel.kasm`: the boot sector and the kernel as NASM source again,
    made from the compiled kernel by `tools/kdis/kdis.py`; they assemble to the same bytes
  - `tools/build_disk.py`: the build - assembles the boot sector and the kernel, puts them and the
    objects into the base image, writes `disk.img`
  - `Puffus.exe` (`tools/puffus`): builds, writes `disk.img` onto a USB stick, reads it back, ejects it
  - `tools/qemu/qrun.py` and `test/qemu/q_v2959_*.txt`: the system in QEMU, driven by scripts
  - `docs/NinuxOS_Architecture.tex`: the system and the files of the project, described anew
  - `TODO.md`, and `docs/chat`: the conversation in which all this was done
- **v2.9.51 - v2.9.59** - the kernel carries no line about these. What is known: Keys is
  "NinuxOS v2.9.59", Ask is "v2.9.56" (the dates in their sources).

NinuxOS v2.9.59 with ASMO v4 objects

- **v2.9.50** - Studio's panel and tabs, a program as wallpaper, people
- **v2.9.49** - NET on the whole screen, login, Phone
- **v2.9.48** - install for UEFI, the screen above 4 GB, level strict
- **v2.9.47** - move mode (Alt+M); an uprooted system is sealed, uproot BURN
- **v2.9.45** - Copycat, games on the whole screen
- **v2.9.44** - the Realtek network card, ratings
- **v2.9.43** - colors; the UEFI start takes the biggest screen
- **v2.9.42** - the UEFI start
- **v2.9.41** - tune asks every core
- **v2.9.40** - mnt tries harder, games swap with the desktop, Shift marks text
- **v2.9.39** - Alt + the Ngage key swaps a program and the desktop; a new look for Studio
- **v2.9.38** - the chained record, uproot / root
- **v2.9.37** - fastback - letters drawn from ready answers
- **v2.9.36** - tune steers through Speed Shift, says who holds the processor back
- **v2.9.34** - tune - the processor's clock: turbo, charts, the EMA governor
- **v2.9.33** - PrtSc, Ctrl+Alt+L, Ctrl keys, alarms, PyNamp / Search / Projector / Bags / Widgets
- **v2.9.32** - mnt - a USB stick put in after the start
- **v2.9.31** - security - maint asks the password, only verified code runs on the kernel's page tables
- **v2.9.30** - the tools are a kernel suit (k_tools) - the extension has room again
- **v2.9.29** - bench - one performance test
- **v2.9.28** - Mail (name@ninux), search in Device
- **v2.9.27** - every core gets its own stack at the start, Nest, Device
- **v2.9.26** - update keeps a backup - update back returns to it
- **v2.9.25** - every start tries all cores again, cores says who does the shared work
- **v2.9.24** - ASMONCRAFT, the first META game
- **v2.9.23** - Interfacer - build a NET page with the mouse
- **v2.9.22** - Paint - brush sizes and Undo
- **v2.9.21** - META the launcher, a late core parks itself, labels centred
- **v2.9.20** - menus over every window, Cyrillic in Notepad, a line a core in cores
- **v2.9.19** - the letters are in every build now, EN / BG in the dock, the Windows key closes the menu
- **v2.9.18** - files from FAT32 pen drives, WAV in play
- **v2.9.17** - its own letters with Cyrillic, BG keyboard (Alt+Shift), the Windows key
- **v2.9.16** - Puffer makes bootable USB sticks
- **v2.9.15** - the mouse no longer lags behind the hand
- **v2.9.14** - the build signs the kernel as it is on the disk - update can replace it
- **v2.9.13** - shared work can't hang (solo after 5 s), update writes the kernel first and checks it
- **v2.9.12** - the other cores get their caches on, help in pages, cores solo
- **v2.9.11** - update from a USB stick, restart fixed, one core by default
- **v2.9.10** - the safe start, 'cores one / all / beat'
- **v2.9.9** - Photon from the desktop, the floor as a plane
- **v2.9.8** - the Photon engine in the SUB-GPU
- **v2.9.7** - the log ring
- **v2.9.6** - Notepad, Console, summer time
- **v2.9.5** - machine keys, the Sentinel checks the kernel
- **v2.9.4** - Paint
- **v2.9.3** - programs on every CPU core at once
- **v2.9.2** - the Sentinel refuses changed objects, machine identity
- **v2.9** - window buttons per app, minimise, DesktopStone, kill, NET, Chronos, the PC clock) (every program an .asmo, the kernel in .kasm parts, a system cabinet only the system reads, the stencil look: rounded see-through glass), a storage room of cabinets and drawers, RGBA identities, a split kernel, the Multiplexer (programs side by side in windows), system sockets, locked objects, PyTon (text, lists, dicts, floats, functions; compiled to native code inside NinuxOS), every CPU core, USB keyboards and mice (every xHCI controller, report-protocol mice; UHCI and OHCI too, v2.2), USB sticks on xHCI and EHCI, sound (HD Audio, AC97) and screen modes (v2.3), the network and Meta Net with signed, encrypted pages (v2.4) with share / transfer / broadcast / subscribe (v2.5); kernel suits (KASM objects) put on when needed (v2.6), SATA (AHCI) and NVMe disks and an installer onto them, ACPI power-off, a virtio-gpu driver and the GPU lab, a taskbar and Studio drawn as pages, memory and page tables per program with time slices (v2.1), apps, Studio, HTML + CSS pages with PyTon scripts, shield
