# The full PyTon on every machine (version 3.0.91)

Made by `python test/full/run_full.py`: each program run by real Python, walked here as low PyTon, and
started in QEMU on every target; what each printed is compared.

## first.py

Python prints 826 bytes. The steps walked on this machine: a word of 16 bits, 3500 bytes of heap: the same as Python; a word of 32 bits, 24000 bytes of heap: the same as Python; a word of 64 bits, 24000 bytes of heap: the same as Python.

- **x86_64** (x86-64, a word of 64 bits): ok - 34602 bytes of image, 845 bytes said, the same as walked
- **x86_32** (x86-32, a word of 32 bits): ok - 26741 bytes of image, 845 bytes said, the same as walked
- **riscv64** (RISC-V 64, a word of 64 bits): ok - 52208 bytes of image, 845 bytes said, the same as walked
- **riscv32** (RISC-V 32, a word of 32 bits): ok - 52172 bytes of image, 845 bytes said, the same as walked
- **arm64** (ARM64, a word of 64 bits): ok - 49848 bytes of image, 845 bytes said, the same as walked
- **mips** (MIPS32, a word of 32 bits): ok - 56636 bytes of image, 845 bytes said, the same as walked
- **loongarch64** (LoongArch64, a word of 64 bits): ok - 51280 bytes of image, 845 bytes said, the same as walked
- **ppc64** (PowerPC64 (POWER), a word of 64 bits): ok - 55800 bytes of image, 845 bytes said, the same as walked
- **s390x** (s390x (IBM Z), a word of 64 bits): ok - 66536 bytes of image, 845 bytes said, the same as walked
- **cortex_m** (ARM Cortex-M3, a word of 32 bits): ok - 51448 bytes of image, 845 bytes said, the same as walked
- **xtensa** (Xtensa, a word of 32 bits): ok - 42970 bytes of image, 845 bytes said, the same as walked
- **avr** (AVR (ATmega2560), a word of 16 bits): ok - 40178 bytes of image, 845 bytes said, the same as walked
- **mipsel** (MIPS32 (little-endian), a word of 32 bits): ok - 56652 bytes of image, 845 bytes said, the same as walked
- **mips64** (MIPS64, a word of 64 bits): ok - 56728 bytes of image, 845 bytes said, the same as walked
- **mips64el** (MIPS64 (little-endian), a word of 64 bits): ok - 56744 bytes of image, 845 bytes said, the same as walked
- **arm32** (ARM 32-bit (Cortex-A15, Thumb-2), a word of 32 bits): ok - 51484 bytes of image, 845 bytes said, the same as walked
- **avr_mega1280** (AVR (ATmega1280), a word of 16 bits): ok - 40178 bytes of image, 845 bytes said, the same as walked
- **ppc32** (PowerPC 32-bit, a word of 32 bits): ok - 55352 bytes of image, 845 bytes said, the same as walked
- **sparc** (SPARC V8 (LEON3), a word of 32 bits): ok - 60540 bytes of image, 845 bytes said, the same as walked
- **or1k** (OpenRISC 1000, a word of 32 bits): ok - 60492 bytes of image, 845 bytes said, the same as walked
- **arm9** (ARM 32-bit (ARM926, the older A32 instructions), a word of 32 bits): ok - 55924 bytes of image, 845 bytes said, the same as walked
- **microblaze** (MicroBlaze, a word of 32 bits): ok - 61820 bytes of image, 845 bytes said, the same as walked
- **m68k** (Motorola 68040, a word of 32 bits): ok - 53084 bytes of image, 845 bytes said, the same as walked
- **sh4** (SuperH SH-4, a word of 32 bits): ok - 53048 bytes of image, 845 bytes said, the same as walked
- **sparc64** (SPARC V9 (UltraSPARC, sun4u), a word of 64 bits): ok - 67544 bytes of image, 845 bytes said, the same as walked
- **alpha** (DEC Alpha (EV67), a word of 64 bits): ok - 60400 bytes of image, 845 bytes said, the same as walked
- **hppa** (PA-RISC (HP 9000 B160L), a word of 32 bits): ok - 60716 bytes of image, 845 bytes said, the same as walked

