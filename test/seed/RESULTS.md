# The seed of the kernel on every machine (version 3.1.04)

Made by `python test/seed/run_seed.py`: compiled, started in QEMU, typed to, and what it wrote compared
with what the same steps write when walked on this machine.

- **x86_64** (x86-64, a word of 64 bits): ok - 32148 bytes of image, 4506 bytes said, the same as expected
  - the text for nasm: ok - assembled by its own assembler, started, said the same
  - the text for yasm: ok - assembled by its own assembler, started, said the same
  - the text for fasm: ok - assembled by its own assembler, started, said the same
  - the text for gas-intel: ok - assembled by its own assembler, started, said the same
  - the text for gas-att: ok - assembled by its own assembler, started, said the same
- **x86_32** (x86-32, a word of 32 bits): ok - 25581 bytes of image, 4506 bytes said, the same as expected
  - the text for nasm: ok - assembled by its own assembler, started, said the same
  - the text for yasm: ok - assembled by its own assembler, started, said the same
  - the text for fasm: ok - assembled by its own assembler, started, said the same
  - the text for gas-intel: ok - assembled by its own assembler, started, said the same
  - the text for gas-att: ok - assembled by its own assembler, started, said the same
- **riscv64** (RISC-V 64, a word of 64 bits): ok - 46352 bytes of image, 4512 bytes said, the same as expected
- **riscv32** (RISC-V 32, a word of 32 bits): ok - 46316 bytes of image, 4512 bytes said, the same as expected
- **arm64** (ARM64, a word of 64 bits): ok - 44224 bytes of image, 4504 bytes said, the same as expected
- **mips** (MIPS32, a word of 32 bits): ok - 49204 bytes of image, 4506 bytes said, the same as expected
- **loongarch64** (LoongArch64, a word of 64 bits): ok - 45288 bytes of image, 4516 bytes said, the same as expected
- **ppc64** (PowerPC64 (POWER), a word of 64 bits): ok - 50280 bytes of image, 4528 bytes said, the same as expected
- **s390x** (s390x (IBM Z), a word of 64 bits): ok - 58952 bytes of image, 4520 bytes said, the same as expected
- **cortex_m** (ARM Cortex-M3, a word of 32 bits): ok - 46040 bytes of image, 4516 bytes said, the same as expected
- **xtensa** (Xtensa, a word of 32 bits): ok - 40090 bytes of image, 4506 bytes said, the same as expected
- **avr** (AVR (ATmega2560), a word of 16 bits): ok - 36866 bytes of image, 3007 bytes said, the same as expected
- **mipsel** (MIPS32 (little-endian), a word of 32 bits): ok - 49220 bytes of image, 4538 bytes said, the same as expected
- **mips64** (MIPS64, a word of 64 bits): ok - 49368 bytes of image, 4506 bytes said, the same as expected
- **mips64el** (MIPS64 (little-endian), a word of 64 bits): ok - 49384 bytes of image, 4538 bytes said, the same as expected
- **arm32** (ARM 32-bit (Cortex-A15, Thumb-2), a word of 32 bits): ok - 46092 bytes of image, 4558 bytes said, the same as expected
- **avr_mega1280** (AVR (ATmega1280), a word of 16 bits): ok - 36866 bytes of image, 3007 bytes said, the same as expected
- **ppc32** (PowerPC 32-bit, a word of 32 bits): ok - 49824 bytes of image, 4522 bytes said, the same as expected
- **sparc** (SPARC V8 (LEON3), a word of 32 bits): ok - 53740 bytes of image, 4526 bytes said, the same as expected
- **or1k** (OpenRISC 1000, a word of 32 bits): ok - 53548 bytes of image, 4520 bytes said, the same as expected
- **arm9** (ARM 32-bit (ARM926, the older A32 instructions), a word of 32 bits): ok - 49788 bytes of image, 4588 bytes said, the same as expected
- **microblaze** (MicroBlaze, a word of 32 bits): ok - 53204 bytes of image, 4514 bytes said, the same as expected
- **m68k** (Motorola 68040, a word of 32 bits): ok - 45916 bytes of image, 4522 bytes said, the same as expected
- **sh4** (SuperH SH-4, a word of 32 bits): ok - 45712 bytes of image, 4516 bytes said, the same as expected
- **sparc64** (SPARC V9 (UltraSPARC, sun4u), a word of 64 bits): ok - 58728 bytes of image, 4550 bytes said, the same as expected
- **alpha** (DEC Alpha (EV67), a word of 64 bits): ok - 51944 bytes of image, 4526 bytes said, the same as expected
- **hppa** (PA-RISC (HP 9000 B160L), a word of 32 bits): ok - 53916 bytes of image, 4540 bytes said, the same as expected
