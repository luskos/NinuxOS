# The assembler of NinuxOS against NASM (version 3.1.41)

Made by `python test/asm/run_asm.py`: every source assembled by pyton/asm.py and by NASM, the images compared
byte for byte.

**62 sources the same as NASM's, 0 different or refused, 1 NASM does not take either.** pyton/asm.py took 15.3 s for all of them, NASM 13.1 s.

- the boot sector, `boot/Boot.kasm`: the same 512 bytes
- the kernel, `kernel/Kernel.kasm`: the same 242472 bytes
- the kernel, plain, `kernel/Kernel.kasm`: the same 220000 bytes
- a suit, `kernel/suits/Chips.kasm`: the same 20084 bytes
- a suit, `kernel/suits/Network.kasm`: the same 24544 bytes
- a suit, `kernel/suits/Puffer.kasm`: the same 2733 bytes
- a suit, `kernel/suits/Rays.kasm`: the same 24427 bytes
- a suit, `kernel/suits/Sound.kasm`: the same 3840 bytes
- a suit, `kernel/suits/Tools.kasm`: the same 28267 bytes
- a suit, `kernel/suits/Tuner.kasm`: the same 15510 bytes
- a suit, `kernel/suits/USB12.kasm`: the same 8624 bytes
- a suit, `kernel/suits/Words.kasm`: the same 14994 bytes
- the UEFI start, `boot/Uefi.kasm`: the same 50176 bytes
- an object, `objects/Asmoncraft.asmo.kasm`: the same 98464 bytes
- an object, `objects/Calc.asmo.kasm`: the same 37928 bytes
- an object, `objects/Console.asmo.kasm`: the same 44560 bytes
- an object, `objects/CoreTest.asmo.kasm`: the same 1248 bytes
- an object, `objects/Desktop.asmo.kasm`: the same 1325232 bytes
- an object, `objects/Device.asmo.kasm`: the same 47816 bytes
- an object, `objects/GuardTest.asmo.kasm`: the same 688 bytes
- an object, `objects/Hello.asmo.kasm`: the same 624 bytes
- an object, `objects/Interfacer.asmo.kasm`: the same 71944 bytes
- an object, `objects/Mail.asmo.kasm`: the same 59744 bytes
- an object, `objects/NET.asmo.kasm`: the same 85688 bytes
- an object, `objects/Notepad.asmo.kasm`: the same 60720 bytes
- an object, `objects/Phone.asmo.kasm`: the same 48408 bytes
- an object, `objects/Picture.asmo.kasm`: the same 316992 bytes
- an object, `objects/Probe.asmo.kasm`: the same 1184 bytes
- an object, `objects/PyNamp.asmo.kasm`: the same 53456 bytes
- an object, `objects/Readme.asmo.kasm`: the same 10496 bytes
- an object, `objects/Sound.asmo.kasm`: NASM refuses it too (C:\Users\Vatlot\Desktop\Claude\Ninux\NinuxOS_v3\objects/Sound.asmo.kasm:7: error: unable to open include file `../Kernel.sym.inc': No such file or directory) - not compared
- an object, `objects/Studio.asmo.kasm`: the same 58536 bytes
- an object, `objects/Tuner.asmo.kasm`: the same 560 bytes
- an object, `objects/Widgets.asmo.kasm`: the same 36832 bytes
- an object, `objects/ask.asmo.kasm`: the same 63056 bytes
- an object, `objects/chronos.asmo.kasm`: the same 128520 bytes
- an object, `objects/copycat.asmo.kasm`: the same 38552 bytes
- an object, `objects/greet.asmo.kasm`: the same 22232 bytes
- an object, `objects/keys.asmo.kasm`: the same 38648 bytes
- an object, `objects/metaspace.asmo.kasm`: the same 560 bytes
- an object, `objects/nest.asmo.kasm`: the same 43128 bytes
- an object, `objects/paint.asmo.kasm`: the same 63072 bytes
- an object, `objects/photon.asmo.kasm`: the same 560 bytes
- an object, `objects/projector.asmo.kasm`: the same 49688 bytes
- an object, `objects/puffer.asmo.kasm`: the same 560 bytes
- an object, `objects/search.asmo.kasm`: the same 48344 bytes
- an object, `objects/tasktest.asmo.kasm`: the same 1696 bytes
- a program for Windows (pyton/examples/basics.py), `build/asm/basics.asm`: the same 61440 bytes
- a program for Windows (pyton/examples/more.py), `build/asm/more.asm`: the same 49152 bytes
- a program for Windows (pyton/examples/garbage.py), `build/asm/garbage.asm`: the same 36864 bytes
- a program for NinuxOS (apps/Bags.asmo), `build/asm/bags.asm`: the same 44800 bytes
- a program for NinuxOS (apps/Files.asmo), `build/asm/files.asm`: the same 40072 bytes
- a program for NinuxOS (apps/Socials.asmo), `build/asm/socials.asm`: the same 46040 bytes
- a program for NinuxOS (apps/Desk2.asmo), `build/asm/desk2.asm`: the same 65728 bytes
- a program for NinuxOS (apps/Acpi.asmo), `build/asm/acpi.asm`: the same 117968 bytes
- a program for NinuxOS (apps/Lolz.asmo), `build/asm/lolz.asm`: the same 95480 bytes
- a program for NinuxOS (apps/Link.asmo), `build/asm/link.asm`: the same 44640 bytes
- a program for NinuxOS (apps/Layers.asmo), `build/asm/layers.asm`: the same 31504 bytes
- a program for NinuxOS (apps/Dock.asmo), `build/asm/dock.asm`: the same 46952 bytes
- a program for NinuxOS (apps/Npad.asmo), `build/asm/npad.asm`: the same 60424 bytes
- a program for NinuxOS (apps/Doom.asmo), `build/asm/doom.asm`: the same 55120 bytes
- a program for NinuxOS (apps/Sudoku.asmo), `build/asm/sudoku.asm`: the same 40736 bytes
- a program for NinuxOS (apps/Auth.asmo), `build/asm/auth.asm`: the same 46184 bytes
