# The seed of the kernel on every machine (version 3.0.91)

Made by `python test/seed/run_seed.py`: compiled, started in QEMU, typed to, and what it wrote compared
with what the same steps write when walked on this machine.

- **x86_64** (x86-64, a word of 64 bits): ok - 11906 bytes of image, 2364 bytes said, the same as expected
  - the text for nasm: ok - assembled by its own assembler, started, said the same
  - the text for yasm: ok - assembled by its own assembler, started, said the same
  - the text for fasm: ok - assembled by its own assembler, started, said the same
  - the text for gas-intel: ok - assembled by its own assembler, started, said the same
  - the text for gas-att: ok - assembled by its own assembler, started, said the same
- **x86_32** (x86-32, a word of 32 bits): ok - 9393 bytes of image, 2364 bytes said, the same as expected
  - the text for nasm: ok - assembled by its own assembler, started, said the same
  - the text for yasm: ok - assembled by its own assembler, started, said the same
  - the text for fasm: ok - assembled by its own assembler, started, said the same
  - the text for gas-intel: ok - assembled by its own assembler, started, said the same
  - the text for gas-att: ok - assembled by its own assembler, started, said the same
- **riscv64** (RISC-V 64, a word of 64 bits): ok - 16816 bytes of image, 2370 bytes said, the same as expected
- **riscv32** (RISC-V 32, a word of 32 bits): ok - 16780 bytes of image, 2370 bytes said, the same as expected
- **arm64** (ARM64, a word of 64 bits): ok - 15960 bytes of image, 2362 bytes said, the same as expected
- **mips** (MIPS32, a word of 32 bits): ok - 17860 bytes of image, 2364 bytes said, the same as expected
- **loongarch64** (LoongArch64, a word of 64 bits): ok - 16480 bytes of image, 2374 bytes said, the same as expected
- **ppc64** (PowerPC64 (POWER), a word of 64 bits): ok - 18504 bytes of image, 2386 bytes said, the same as expected
- **s390x** (s390x (IBM Z), a word of 64 bits): ok - 22376 bytes of image, 2378 bytes said, the same as expected
- **cortex_m** (ARM Cortex-M3, a word of 32 bits): ok - 16640 bytes of image, 2378 bytes said, the same as expected
- **xtensa** (Xtensa, a word of 32 bits): ok - 14602 bytes of image, 2364 bytes said, the same as expected
- **avr** (AVR (ATmega2560), a word of 16 bits): ok - 13259 bytes of image, 2384 bytes said, the same as expected
- **mipsel** (MIPS32 (little-endian), a word of 32 bits): ok - 17876 bytes of image, 2396 bytes said, the same as expected
- **mips64** (MIPS64, a word of 64 bits): ok - 17944 bytes of image, 2364 bytes said, the same as expected
- **mips64el** (MIPS64 (little-endian), a word of 64 bits): ok - 17960 bytes of image, 2396 bytes said, the same as expected
- **arm32** (ARM 32-bit (Cortex-A15, Thumb-2), a word of 32 bits): ok - 16692 bytes of image, 2416 bytes said, the same as expected
- **avr_mega1280** (AVR (ATmega1280), a word of 16 bits): ok - 13259 bytes of image, 2384 bytes said, the same as expected
- **ppc32** (PowerPC 32-bit, a word of 32 bits): ok - 18056 bytes of image, 2380 bytes said, the same as expected
- **sparc** (SPARC V8 (LEON3), a word of 32 bits): ok - 19332 bytes of image, 2384 bytes said, the same as expected
- **or1k** (OpenRISC 1000, a word of 32 bits): ok - 19252 bytes of image, 2378 bytes said, the same as expected
- **arm9** (ARM 32-bit (ARM926, the older A32 instructions), a word of 32 bits): ok - 18628 bytes of image, 2446 bytes said, the same as expected
- **microblaze** (MicroBlaze, a word of 32 bits): ok - 19236 bytes of image, 2372 bytes said, the same as expected
- **m68k** (Motorola 68040, a word of 32 bits): ok - 16644 bytes of image, 2380 bytes said, the same as expected
- **sh4** (SuperH SH-4, a word of 32 bits): ok - 17440 bytes of image, 2374 bytes said, the same as expected
- **sparc64** (SPARC V9 (UltraSPARC, sun4u), a word of 64 bits): ok - 21736 bytes of image, 2408 bytes said, the same as expected
- **alpha** (DEC Alpha (EV67), a word of 64 bits): ok - 20160 bytes of image, 2384 bytes said, the same as expected
- **hppa** (PA-RISC (HP 9000 B160L), a word of 32 bits): ok - 20484 bytes of image, 2398 bytes said, the same as expected
