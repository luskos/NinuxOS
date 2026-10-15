# py2asm for many machines: front.py (low PyTon -> steps that name no processor) and a back for each processor.

def targets():
    """every machine there is a back for: its name -> the back"""
    from . import x86, riscv, arm64, mips, loong, ppc, s390, thumb, xtensa, avr, sparc, or1k, arm, microblaze, m68k, sh, sparc64, alpha, hppa
    found = {}
    for t in (x86.X86(64), x86.X86(32), riscv.RiscV(64), riscv.RiscV(32), arm64.Arm64(), mips.Mips(), loong.Loong(), ppc.Ppc64(), s390.S390(), thumb.Thumb(), xtensa.Xtensa(), avr.Avr(),
              mips.Mips(32, False), mips.Mips(64, True), mips.Mips(64, False), thumb.ArmA(), avr.Avr('mega1280'),
              ppc.Ppc32(), sparc.Sparc(), or1k.Or1k(), arm.Arm(), arm.ArmLinux(), microblaze.MicroBlaze(), m68k.M68k(), sh.Sh4(), sparc64.Sparc64(), alpha.Alpha(), hppa.Hppa()):
        found[t.folder] = t
    return found
