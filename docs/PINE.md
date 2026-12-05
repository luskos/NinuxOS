# Pine - Windows games on NinuxOS (T179)

The owner, 5 December 2026: "can we get Linux's Wine running, or, since it is open source, make our own version so we
can run Windows games? the port will be called Pine." Then: "write in detail how it can be done, we will think about
it when we get there." This is that plan. Nothing of it is built yet; it is to be thought through again when taken up.

## 1. The choice: the hybrid

Pine runs on NinuxOS itself. The Linux guest does only the 3D.

- **Pine** is a NinuxOS program. It loads the game's .exe, does the Windows calls the game makes, and shows the game
  in its own window. Its keys, mouse (the wheel too, v3.4.20), sound, files and network are NinuxOS's own.
- **The guest** (`guest vbios`, `guest start`, kernel/GuestLinux.kasm, kernel/GuestCore.kasm) already has the GTX
  1050 Ti and draws for NinuxOS's programs. This is the GPU path of T142 (docs/GPU_PATH.md, pyton/gpu.ptn,
  tools/guest/nxgl/nxgpu.c). Pine sends it the game's 3D, and the frame comes back into Pine's window.

Why not Wine whole in the guest: the guest would need its own screen, keys, disk, network and sound (T179, the
guest's steps a - f), and NinuxOS would only be a window onto Linux. With the hybrid, all of that is NinuxOS's, and the
guest stays a renderer, as it is now.

Wine's licence (LGPL 2.1) allows this. Pine may take Wine's source. What is changed in Wine's own files is published
with Pine, and Pine's own code may stay as the owner wants.

## 2. Pine's parts

```
 game.exe + its .dlls
        |
 [1] the loader (PE)             - maps the .exe and the .dlls, fixes their addresses, links their imports
        |
 [2] the Windows calls           - kernel32, user32, gdi32, winmm, dsound, dinput, ddraw ... (Pine's own DLLs)
        |                                    \
 [3] NinuxOS's calls                         [4] the 3D: d3d8 / d3d9 / d3d11 -> the ring -> the guest
     window, picture, keys, mouse,                                                   |
     sound, files, clock, threads                                      nxgpu / wined3d / DXVK on the GTX 1050
                                                                                     |
                                                              the frame back -> Pine's window
```

### [1] The loader

- It reads the PE format: the headers, the sections (.text, .data, .rdata, .rsrc), the relocations, the import and
  export tables, TLS, and the resources (icons, dialogs, strings).
- It maps the sections into a space of Pine's own at their preferred address, or elsewhere with the relocations
  applied.
- For every imported DLL it links a Pine DLL by the same name. If the game brings a DLL of its own, that one is loaded
  as a PE too.
- It sets up what a Windows program expects to find:
  - the TEB / PEB (through the GS register in 64 bits, FS in 32 bits);
  - the stack;
  - the command line;
  - the environment;
  - the module list.
- **32 bits:** most old games are 32-bit (i386). NinuxOS runs in 64 bits, so Pine needs a 32-bit part, as Wine's WoW64
  has. That means code segments in compatibility mode, given by the kernel, and calls thunked across from 32 to 64
  bits. This is the one piece the kernel must give: a 32-bit code segment for a task, plus a way back
  (kernel/New.kasm, a new service).
- **Calling conventions:** Windows' own calls are used (stdcall / cdecl in 32 bits, the Microsoft x64 one in 64
  bits), not System V. Pine's DLLs are written with them.
- **The nest:** the game runs in a nest of its own (T165's word), with its own drawer for its files. It sees only
  them: "C:\" is the nest's drawer and the registry is a text object of the nest. It cannot reach NinuxOS's objects;
  the floors stay as they are (T95).

### [2] The Windows calls

Wine has them all, written against POSIX. Pine takes Wine's logic and its tables: the messages, the error codes, the
structures, the registry's form, the font metrics. Where Wine calls Linux, Pine calls NinuxOS. The order follows what
old games use:

1. **kernel32 / ntdll**:
   - memory (VirtualAlloc, HeapAlloc);
   - files (CreateFile, ReadFile, FindFirstFile - onto the nest's drawer);
   - time (GetTickCount, QueryPerformanceCounter - onto ticks / rdtsc);
   - threads and their locks (CreateThread, critical sections, events) - onto NinuxOS's tasks and the relay, or
     Pine's own threads inside its task, if the kernel's tasks do not fit;
   - modules (LoadLibrary, GetProcAddress).
2. **user32**:
   - one window - the game's - inside Pine's window;
   - the message loop (PeekMessage, GetMessage, DispatchMessage, WndProc) fed by NinuxOS's keys and mouse;
   - the cursor;
   - the screen's size (ChangeDisplaySettings - a game wanting full screen gets Pine's window made whole).
3. **gdi32**:
   - pictures (BitBlt, StretchBlt, DIB sections);
   - text (TextOut - NinuxOS's letters);
   - the palette (8-bit games).
4. **ddraw** (DirectDraw):
   - surfaces as pictures of NinuxOS;
   - Blt / Flip onto Pine's window;
   - 8-bit palettes turned to colour when shown.

   Most games of 1995 - 2002 draw this way. This is the biggest gain for the least work.
5. **dsound / winmm** (DirectSound, waveOut): buffers mixed and played by NinuxOS's sound.
6. **dinput / xinput**: the keyboard, the mouse, and a controller (T167's console mode wants it too).
7. **advapi32**: the registry (onto the nest's text object), and what the installers ask.
8. **msvcrt / ucrt**: the C library the games are built with. Wine has its own; Pine takes it nearly whole, since it
   sits on kernel32.

### [3] Onto NinuxOS

Every Windows call ends in something NinuxOS already has: window / window_w / window_h, picture / picture_show,
poll and the keys, mouse_x / mouse_y / mouse_buttons / mouse_wheel, the sound, the drawers (files), ticks, the relay.
Pine is written like NinuxOS's other big programs. The question for later is the language: PyTon through py2asm, or
Wine's C compiled for NinuxOS. Wine's C is the less work; a C compiler that emits NinuxOS's ASMO form (or a C back
for py2asm) is then needed - see 5.

### [4] The 3D

The guest already draws for NinuxOS: a program writes commands into the guest's memory, nxgpu draws them on the GTX
1050 Ti, and the frame comes back. Today that is nouveau with Mesa, EGL on GBM, OpenGL ES 2 into a framebuffer object
(tools/guest/nxgl/nxgpu.c; the kernel carries it in kernel/GuestCore.kasm, gpu_service 0x21). Pine's 3D uses the
same way. Three depths, which can be built one after another:

- **(a) Direct3D onto nxgpu's commands.** Pine turns the game's Direct3D 8 / 9 calls into nxgpu's list: triangles,
  the camera, turns and moves, models kept on the card.
  - Enough for the simplest 3D only.
  - nxgpu would need textures (T142 1), alpha blending, the depth test's modes, and shaders - games of Direct3D 9 bring
    their own.
  - The furthest from what games need. Good only to see the path work end to end.
- **(b) wined3d in the guest, on Mesa's OpenGL.** Wine's own wined3d already turns Direct3D 1 - 11 into OpenGL,
  shaders too.
  - A new servant in the guest, beside nxgpu: "nxpine". It runs wined3d (built for the guest's Linux, without the rest
    of Wine) and plays the Direct3D calls Pine sends it.
  - Pine's d3d8 / d3d9 / d3d11 DLLs do not draw. They write each call, with its arguments and data (vertex buffers,
    textures, shaders), into a ring in the shared memory; nxpine reads the ring and calls wined3d.
  - The frame comes back as nxgpu's does.
  - Mesa also has **Gallium Nine**, Direct3D 9 done natively, faster than wined3d for Direct3D 9 games.
  - **The proposed first real step.** It uses the GPU and the drivers that already work in the guest, and Wine's most
    tested Direct3D.
- **(c) NVIDIA's own driver and DXVK / vkd3d-proton.** For Direct3D 9 - 12 at full speed.
  - DXVK turns Direct3D 9 / 10 / 11 into Vulkan and vkd3d-proton turns Direct3D 12 into Vulkan.
  - **The GPU's speed.** nouveau cannot raise the clocks of a Pascal card (the GTX 1050 Ti): it runs at its boot
    clocks, a fraction of its speed. For real games NVIDIA's own driver is needed in the guest. Branch 580 is the last
    for Pascal (T142 "later still": the owner downloads the .run; it needs room on the stick).
  - nouveau's Vulkan (NVK) on Pascal is not ready, so DXVK wants NVIDIA's driver too.
  - Then nxpine runs DXVK over NVIDIA's Vulkan, with the same ring from Pine.

**The ring** (for b and c):
- A region of the guest's memory, as nxgpu's is (GL_FRAME, 16 MB now; Pine wants more: 64 - 256 MB, for textures and
  vertex buffers sent once and kept).
- **The calls go across**, not drawings: Pine writes, the guest reads, and nothing is copied twice.
- **Big data is sent once, by handle.** A texture or buffer the game makes is sent with its handle, and later calls
  name the handle.
- **The frame:** the guest writes it to a frame region. The kernel copies it into Pine's window's picture (as
  gpu_service does), or without the copy (T142 2, the program's pages lent to the guest).
- **The cost:** one copy of a frame (8 MB at 1080p, about 2 - 4 ms). Present / Flip waits for the guest's done. For 60
  frames a second there are 16 ms in all, so it fits.
- **Who runs where:** the guest has a core of its own (`guest start`). The game runs on NinuxOS's cores, and the
  guest renders in parallel.

## 3. The steps, in order

Each step can be seen working on its own.

1. **The loader, 64 bits, a console program.** A tiny .exe built for the test (hello world, MinGW) loaded and run:
   its imports linked to a Pine kernel32 that writes through NinuxOS. This shows PE, relocations and imports.
2. **32 bits.**
   - The kernel gives a 32-bit code segment.
   - The same hello world, built as i386, runs.
3. **A window and GDI.** A small Windows program (a test one, then an old shareware game of the owner's choice that
   draws with GDI) shows in Pine's window, with keys and mouse.
4. **DirectDraw and DirectSound.** The 2D games of 1995 - 2002 play, with sound. *Here Pine is already worth having,
   with no guest at all.*
5. **The installer.** An old game's setup.exe runs in the nest. The registry and the files it writes are kept in the
   nest.
6. **The ring, and nxpine in the guest, with wined3d (or Gallium Nine).** A Direct3D 9 test (a turning cube with a
   texture), then an old 3D game.
   - First with Mesa's software rendering (llvmpipe) in the guest: slow, but it shows the ring.
   - Then on nouveau and the GTX 1050.
7. **NVIDIA's driver in the guest (580), DXVK.**
   - Direct3D 11 games at the card's real speed.
   - vkd3d-proton later, for Direct3D 12.
8. **What makes it a product:**
   - a game shown on the desk with its icon from the .exe;
   - the games' saves kept;
   - the console mode (T167) with a controller;
   - the market: what this machine can run, known per game.

## 4. What will not run

- **Anti-cheat that looks into the kernel** (EasyAntiCheat, BattlEye, Vanguard) will not run, and neither will DRM
  that does the same (some Denuvo games). The same is true on Linux's Wine and Proton.
- Games that need a Windows driver of their own (some copy protections of 2000 - 2010: SecuROM, StarForce) will not
  run either.
- 16-bit Windows (Windows 3.1) and DOS games are another thing - DOSBox's way, not Pine's.

## 5. The big questions, for when it is taken up

- **C in NinuxOS.** Wine is about 4 million lines of C. Taking its source means NinuxOS must compile C for itself:
  a C front for py2asm, or a small C compiler emitting ASMO, or clang targeting NinuxOS's object form. Without it,
  Pine is written anew in PyTon with Wine read as the reference (slower to make, but ours throughout).
- **Threads.** Games use many threads and locks. NinuxOS's tasks and the relay must carry them, or Pine schedules its
  threads itself inside its task. The Windows behaviour (WaitForMultipleObjects, events, mutexes) is exacting.
- **Memory.** A game wants 2 - 4 GB of its own space. The guest wants its share too (512 MB now; the 3D ring and
  NVIDIA's driver want more).
- **The guest at boot.** For Pine's 3D the guest must be up without the shell (T142 3: `guest start` by itself after
  the desk, `guest vbios` once and kept).
- **Fonts and text.** Windows games ask for Arial, Tahoma and the like by name. Pine maps them to NinuxOS's letters,
  or ships free fonts with the same metrics (Liberation, as Wine does).

## 6. Where each piece connects

| Piece | Where it lives or will |
|---|---|
| the GPU in the guest, the frame back | T142, docs/GPU_PATH.md, kernel/GuestCore.kasm, tools/guest/nxgl/nxgpu.c, pyton/gpu.ptn |
| the guest's Linux | kernel/GuestLinux.kasm, tools/guest/build.sh (Linux 6.12, busybox) |
| a game's nest | T165 (a game brought in, sealed), T95 (floors) |
| the console mode, a controller | T167 |
| a game carried to another screen | T166 RelayPlay |
| Pine's tasks and messages | T179 in TODO.md |
