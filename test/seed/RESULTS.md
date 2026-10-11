# The seed of the kernel on every machine (version 3.0.92)

Made by `python test/seed/run_seed.py`: compiled, started in QEMU, typed to, and what it wrote compared
with what the same steps write when walked on this machine.

- **x86_64** (x86-64, a word of 64 bits): ok - 23361 bytes of image, 3619 bytes said, the same as expected
  - the text for nasm: ok - assembled by its own assembler, started, said the same
  - the text for yasm: ok - assembled by its own assembler, started, said the same
  - the text for fasm: ok - assembled by its own assembler, started, said the same
  - the text for gas-intel: ok - assembled by its own assembler, started, said the same
  - the text for gas-att: ok - assembled by its own assembler, started, said the same
- **x86_32** (x86-32, a word of 32 bits): ok - 18537 bytes of image, 3619 bytes said, the same as expected
  - the text for nasm: ok - assembled by its own assembler, started, said the same
  - the text for yasm: ok - assembled by its own assembler, started, said the same
  - the text for fasm: ok - assembled by its own assembler, started, said the same
  - the text for gas-intel: ok - assembled by its own assembler, started, said the same
  - the text for gas-att: ok - assembled by its own assembler, started, said the same
- **riscv64** (RISC-V 64, a word of 64 bits): ok - 33408 bytes of image, 3625 bytes said, the same as expected
- **riscv32** (RISC-V 32, a word of 32 bits): ok - 33372 bytes of image, 3625 bytes said, the same as expected
- **arm64** (ARM64, a word of 64 bits): ok - 31736 bytes of image, 3617 bytes said, the same as expected
- **mips** (MIPS32, a word of 32 bits): ok - 35468 bytes of image, 3619 bytes said, the same as expected
- **loongarch64** (LoongArch64, a word of 64 bits): ok - 32656 bytes of image, 3629 bytes said, the same as expected
- **ppc64** (PowerPC64 (POWER), a word of 64 bits): ok - 36320 bytes of image, 3641 bytes said, the same as expected
- **s390x** (s390x (IBM Z), a word of 64 bits): ok - 42768 bytes of image, 3633 bytes said, the same as expected
- **cortex_m** (ARM Cortex-M3, a word of 32 bits): ok - 33072 bytes of image, 3629 bytes said, the same as expected
- **xtensa** (Xtensa, a word of 32 bits): ok - 28770 bytes of image, 3619 bytes said, the same as expected
- **avr** (AVR (ATmega2560), a word of 16 bits): ok - 26333 bytes of image, 2885 bytes said, the same as expected
- **mipsel** (MIPS32 (little-endian), a word of 32 bits): ok - 35484 bytes of image, 3651 bytes said, the same as expected
- **mips64** (MIPS64, a word of 64 bits): ok - 35568 bytes of image, 3619 bytes said, the same as expected
- **mips64el** (MIPS64 (little-endian), a word of 64 bits): ok - 35584 bytes of image, 3651 bytes said, the same as expected
- **arm32** (ARM 32-bit (Cortex-A15, Thumb-2), a word of 32 bits): ok - 33124 bytes of image, 3671 bytes said, the same as expected
- **avr_mega1280** (AVR (ATmega1280), a word of 16 bits): ok - 26333 bytes of image, 2885 bytes said, the same as expected
- **ppc32** (PowerPC 32-bit, a word of 32 bits): ok - 35864 bytes of image, 3635 bytes said, the same as expected
- **sparc** (SPARC V8 (LEON3), a word of 32 bits): ok - 38644 bytes of image, 3639 bytes said, the same as expected
- **or1k** (OpenRISC 1000, a word of 32 bits): ok - 38476 bytes of image, 3633 bytes said, the same as expected
- **arm9** (ARM 32-bit (ARM926, the older A32 instructions), a word of 32 bits): ok - 36204 bytes of image, 3701 bytes said, the same as expected
- **microblaze** (MicroBlaze, a word of 32 bits): ok - 38276 bytes of image, 3627 bytes said, the same as expected
- **m68k** (Motorola 68040, a word of 32 bits): ok - 33036 bytes of image, 3635 bytes said, the same as expected
- **sh4** (SuperH SH-4, a word of 32 bits): ok - 33624 bytes of image, 3629 bytes said, the same as expected
- **sparc64** (SPARC V9 (UltraSPARC, sun4u), a word of 64 bits): ok - 42800 bytes of image, 3663 bytes said, the same as expected
- **alpha** (DEC Alpha (EV67), a word of 64 bits): ok - 38432 bytes of image, 3639 bytes said, the same as expected
- **hppa** (PA-RISC (HP 9000 B160L), a word of 32 bits): ok - 39140 bytes of image, 3653 bytes said, the same as expected
