# py2asm written for the other assemblers (version 3.0.81)

Made by `python test/syntax/run_syntax.py`. "ok" means: read from NASM's text and written back for NASM, the
program assembles to the same bytes. The texts for YASM, FASM, MASM and GNU as are in build/syntax/ and are
not proved here: none of those assemblers is on this machine.

- **basics** (pyton/examples/basics.py, win64): ok - 61440 bytes, the same as from the original; written for yasm, fasm, masm, gas-intel, gas-att
- **more** (pyton/examples/more.py, win64): ok - 49152 bytes, the same as from the original; written for yasm, fasm, masm, gas-intel, gas-att
- **layers** (apps/Layers.asmo, ninux): ok - 31024 bytes, the same as from the original; written for yasm, fasm, masm, gas-intel, gas-att; 4 operand(s) made of several places to look at (MASM, GNU as Intel)
- **lolz** (apps/Lolz.asmo, ninux): ok - 95000 bytes, the same as from the original; written for yasm, fasm, masm, gas-intel, gas-att; 4 operand(s) made of several places to look at (MASM, GNU as Intel)
- **desk2** (apps/Desk2.asmo, ninux): ok - 63080 bytes, the same as from the original; written for yasm, fasm, masm, gas-intel, gas-att; 4 operand(s) made of several places to look at (MASM, GNU as Intel)
- **acpi** (apps/Acpi.asmo, ninux): ok - 117488 bytes, the same as from the original; written for yasm, fasm, masm, gas-intel, gas-att; 4 operand(s) made of several places to look at (MASM, GNU as Intel)
