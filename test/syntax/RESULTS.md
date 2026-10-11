# py2asm written for the other assemblers (version 3.0.82)

Made by `python test/syntax/run_syntax.py`. Each text is assembled by its own assembler where that one is on
this machine; a program for Windows so made is run and must print what NASM's prints. MASM is not tried.

- **basics** (pyton/examples/basics.py, win64): ok - read and written back for NASM: 61440 bytes, the same as from the original; yasm: runs and prints the same 781 bytes; fasm: not on this machine; masm: not on this machine; gas-intel: runs and prints the same 781 bytes; gas-att: runs and prints the same 781 bytes
- **more** (pyton/examples/more.py, win64): ok - read and written back for NASM: 49152 bytes, the same as from the original; yasm: runs and prints the same 723 bytes; fasm: not on this machine; masm: not on this machine; gas-intel: runs and prints the same 723 bytes; gas-att: runs and prints the same 723 bytes
- **layers** (apps/Layers.asmo, ninux): ok - read and written back for NASM: 31024 bytes, the same as from the original; yasm: assembles; fasm: not on this machine; masm: not on this machine; gas-intel: assembles; gas-att: assembles
- **lolz** (apps/Lolz.asmo, ninux): ok - read and written back for NASM: 95000 bytes, the same as from the original; yasm: assembles; fasm: not on this machine; masm: not on this machine; gas-intel: assembles; gas-att: assembles
- **desk2** (apps/Desk2.asmo, ninux): ok - read and written back for NASM: 63080 bytes, the same as from the original; yasm: assembles; fasm: not on this machine; masm: not on this machine; gas-intel: assembles; gas-att: assembles
- **acpi** (apps/Acpi.asmo, ninux): ok - read and written back for NASM: 117488 bytes, the same as from the original; yasm: assembles; fasm: not on this machine; masm: not on this machine; gas-intel: assembles; gas-att: assembles
