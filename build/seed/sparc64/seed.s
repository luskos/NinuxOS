# Seed.asmo for SPARC V9 (UltraSPARC, sun4u)
# written by py2asm for many machines (pyton/py2many.py), in the syntax of GNU as.
# The bytes of the image were packed by the same back that wrote this text.

        .text
boot:
        sethi %hh(boot_stack_top), %g3
        or %g3, %hm(boot_stack_top), %g3
        sllx %g3, 32, %g3
        sethi %lm(boot_stack_top), %g5
        or %g5, %lo(boot_stack_top), %g5
        or %g3, %g5, %g3
        call f___start
        nop
halted:
        ba %xcc, halted
        nop
f___start:
        add %g3, -16, %g3
        mov %o7, %g1
        stx %g1, [%g3 + 8]
        stx %g4, [%g3 + 0]
        mov %g3, %g4
        mov 2, %o0
        sethi %hh(g_OWNER), %g1
        or %g1, %hm(g_OWNER), %g1
        sllx %g1, 32, %g1
        sethi %lm(g_OWNER), %g5
        or %g5, %lo(g_OWNER), %g5
        or %g1, %g5, %g1
        stx %o0, [%g1 + 0]
        call f_main
        nop
        ba %xcc, halted
        nop
f___putc:
        add %g3, -16, %g3
        mov %o7, %g1
        stx %g1, [%g3 + 8]
        stx %g4, [%g3 + 0]
        mov %g3, %g4
L1:
        mov 510, %o0
        sllx %o0, 32, %o0
        sethi %hi(0x20003fd), %g5
        or %g5, 0x3fd, %g5
        or %o0, %g5, %o0
        ldub [%o0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 32, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        and %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L2
        nop
        ba %xcc, L1
        nop
L2:
        mov 510, %o0
        sllx %o0, 32, %o0
        sethi %hi(0x20003f8), %g5
        or %g5, 0x3f8, %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + 16], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        stb %o0, [%o1]
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
f___getc:
        add %g3, -16, %g3
        mov %o7, %g1
        stx %g1, [%g3 + 8]
        stx %g4, [%g3 + 0]
        mov %g3, %g4
        mov 510, %o0
        sllx %o0, 32, %o0
        sethi %hi(0x20003fd), %g5
        or %g5, 0x3fd, %g5
        or %o0, %g5, %o0
        ldub [%o0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        and %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L3
        nop
        mov -1, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L3:
        mov 510, %o0
        sllx %o0, 32, %o0
        sethi %hi(0x20003f8), %g5
        or %g5, 0x3f8, %g5
        or %o0, %g5, %o0
        ldub [%o0], %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
f_tm_puts:
        add %g3, -16, %g3
        mov %o7, %g1
        stx %g1, [%g3 + 8]
        stx %g4, [%g3 + 0]
        mov %g3, %g4
L5:
        ldx [%g4 + 16], %o0
        ldub [%o0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L6
        nop
        ldx [%g4 + 16], %o0
        ldub [%o0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f___putc
        nop
        add %g3, 8, %g3
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + 16]
        ba %xcc, L5
        nop
L6:
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
f_tm_putn:
        add %g3, -16, %g3
        mov %o7, %g1
        stx %g1, [%g3 + 8]
        stx %g4, [%g3 + 0]
        mov %g3, %g4
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 10, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bge %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L7
        nop
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 10, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        sdivx %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_putn
        nop
        add %g3, 8, %g3
L7:
        mov 48, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 10, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        sdivx %o1, %o0, %g2
        mulx %g2, %o0, %g2
        sub %o1, %g2, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f___putc
        nop
        add %g3, 8, %g3
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
f_tm_nl:
        add %g3, -16, %g3
        mov %o7, %g1
        stx %g1, [%g3 + 8]
        stx %g4, [%g3 + 0]
        mov %g3, %g4
        mov 13, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f___putc
        nop
        add %g3, 8, %g3
        mov 10, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f___putc
        nop
        add %g3, 8, %g3
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
f_tm_head:
        add %g3, -16, %g3
        mov %o7, %g1
        stx %g1, [%g3 + 8]
        stx %g4, [%g3 + 0]
        mov %g3, %g4
        mov 48, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
f_tm_seal:
        add %g3, -16, %g3
        mov %o7, %g1
        stx %g1, [%g3 + 8]
        stx %g4, [%g3 + 0]
        mov %g3, %g4
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 8, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 16, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        xor %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 24, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        xor %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 32, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        xor %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hi(0x5b4e), %o0
        or %o0, 0x34e, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        xor %o1, %o0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
f_tm_write:
        add %g3, -16, %g3
        mov %o7, %g1
        stx %g1, [%g3 + 8]
        stx %g4, [%g3 + 0]
        mov %g3, %g4
        ldx [%g4 + 48], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hi(0x5b4e), %o0
        or %o0, 0x34e, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        stx %o0, [%o1 + 0]
        ldx [%g4 + 48], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 8, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + 40], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        stx %o0, [%o1 + 0]
        ldx [%g4 + 48], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 16, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + 32], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        stx %o0, [%o1 + 0]
        ldx [%g4 + 48], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 24, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + 24], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        stx %o0, [%o1 + 0]
        ldx [%g4 + 48], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 32, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + 16], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        stx %o0, [%o1 + 0]
        ldx [%g4 + 48], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 40, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + 48], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_seal
        nop
        add %g3, 8, %g3
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        stx %o0, [%o1 + 0]
        ldx [%g4 + 48], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + 40], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 16, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        sub %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + 40], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        stx %o0, [%o1 + 0]
        ldx [%g4 + 48], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + 40], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 8, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        sub %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hi(0x5d4e), %o0
        or %o0, 0x14e, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        stx %o0, [%o1 + 0]
        ldx [%g4 + 48], %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
f_tm_fill:
        add %g3, -16, %g3
        mov %o7, %g1
        stx %g1, [%g3 + 8]
        stx %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -16, %g3
        mov 0, %o0
        stx %o0, [%g4 + -8]
        ldx [%g4 + 24], %o0
        stx %o0, [%g4 + -16]
L9:
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -16], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L11
        nop
        ldx [%g4 + 32], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -8], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + 16], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        stb %o0, [%o1]
L10:
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + -8]
        ba %xcc, L9
        nop
L11:
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
f_tm_start:
        add %g3, -16, %g3
        mov %o7, %g1
        stx %g1, [%g3 + 8]
        stx %g4, [%g3 + 0]
        mov %g3, %g4
        ldx [%g4 + 24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 15, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov -16, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        and %o1, %o0, %o0
        sethi %hh(g_TM_FROM), %g1
        or %g1, %hm(g_TM_FROM), %g1
        sllx %g1, 32, %g1
        sethi %lm(g_TM_FROM), %g5
        or %g5, %lo(g_TM_FROM), %g5
        or %g1, %g5, %g1
        stx %o0, [%g1 + 0]
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 16, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        sub %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov -16, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        and %o1, %o0, %o0
        sethi %hh(g_TM_BYTES), %g1
        or %g1, %hm(g_TM_BYTES), %g1
        sllx %g1, 32, %g1
        sethi %lm(g_TM_BYTES), %g5
        or %g5, %lo(g_TM_BYTES), %g5
        or %g1, %g5, %g1
        stx %o0, [%g1 + 0]
        mov 0, %o0
        sethi %hh(g_TM_FAULTS), %g1
        or %g1, %hm(g_TM_FAULTS), %g1
        sllx %g1, 32, %g1
        sethi %lm(g_TM_FAULTS), %g5
        or %g5, %lo(g_TM_FAULTS), %g5
        or %g1, %g5, %g1
        stx %o0, [%g1 + 0]
        sethi %hh(g_TM_BYTES), %g1
        or %g1, %hm(g_TM_BYTES), %g1
        sllx %g1, 32, %g1
        sethi %lm(g_TM_BYTES), %g5
        or %g5, %lo(g_TM_BYTES), %g5
        or %g1, %g5, %g1
        ldx [%g1 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 256, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L12
        nop
        mov 0, %o0
        sethi %hh(g_TM_BYTES), %g1
        or %g1, %hm(g_TM_BYTES), %g1
        sllx %g1, 32, %g1
        sethi %lm(g_TM_BYTES), %g5
        or %g5, %lo(g_TM_BYTES), %g5
        or %g1, %g5, %g1
        stx %o0, [%g1 + 0]
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L12:
        sethi %hh(g_TM_FROM), %g1
        or %g1, %hm(g_TM_FROM), %g1
        sllx %g1, 32, %g1
        sethi %lm(g_TM_FROM), %g5
        or %g5, %lo(g_TM_FROM), %g5
        or %g1, %g5, %g1
        ldx [%g1 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(g_TM_BYTES), %g1
        or %g1, %hm(g_TM_BYTES), %g1
        sllx %g1, 32, %g1
        sethi %lm(g_TM_BYTES), %g5
        or %g5, %lo(g_TM_BYTES), %g5
        or %g1, %g5, %g1
        ldx [%g1 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 229, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_fill
        nop
        add %g3, 24, %g3
        sethi %hh(g_TM_FROM), %g1
        or %g1, %hm(g_TM_FROM), %g1
        sllx %g1, 32, %g1
        sethi %lm(g_TM_FROM), %g5
        or %g5, %lo(g_TM_FROM), %g5
        or %g1, %g5, %g1
        ldx [%g1 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(g_TM_BYTES), %g1
        or %g1, %hm(g_TM_BYTES), %g1
        sllx %g1, 32, %g1
        sethi %lm(g_TM_BYTES), %g5
        or %g5, %lo(g_TM_BYTES), %g5
        or %g1, %g5, %g1
        ldx [%g1 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_write
        nop
        add %g3, 40, %g3
        sethi %hh(g_TM_BYTES), %g1
        or %g1, %hm(g_TM_BYTES), %g1
        sllx %g1, 32, %g1
        sethi %lm(g_TM_BYTES), %g5
        or %g5, %lo(g_TM_BYTES), %g5
        or %g1, %g5, %g1
        ldx [%g1 + 0], %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
f_tm_inside:
        add %g3, -16, %g3
        mov %o7, %g1
        stx %g1, [%g3 + 8]
        stx %g4, [%g3 + 0]
        mov %g3, %g4
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_head
        nop
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
f_tm_holds:
        add %g3, -16, %g3
        mov %o7, %g1
        stx %g1, [%g3 + 8]
        stx %g4, [%g3 + 0]
        mov %g3, %g4
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 8, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_head
        nop
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        sub %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 16, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        sub %o1, %o0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
f_tm_sound:
        add %g3, -16, %g3
        mov %o7, %g1
        stx %g1, [%g3 + 8]
        stx %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -8, %g3
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 8, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        stx %o0, [%g4 + -8]
        ldx [%g4 + 16], %o0
        ldx [%o0 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hi(0x5b4e), %o0
        or %o0, 0x34e, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        bne %xcc, L16
        nop
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 40, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_seal
        nop
        add %g3, 8, %g3
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne %xcc, . + 12
        nop
        mov 0, %o0
L16:
        cmp %o0, 0
        be %xcc, L14
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L14:
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_head
        nop
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 16, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        bne %xcc, L19
        nop
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(g_TM_BYTES), %g1
        or %g1, %hm(g_TM_BYTES), %g1
        sllx %g1, 32, %g1
        sethi %lm(g_TM_BYTES), %g5
        or %g5, %lo(g_TM_BYTES), %g5
        or %g1, %g5, %g1
        ldx [%g1 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(g_TM_FROM), %g1
        or %g1, %hm(g_TM_FROM), %g1
        sllx %g1, 32, %g1
        sethi %lm(g_TM_FROM), %g5
        or %g5, %lo(g_TM_FROM), %g5
        or %g1, %g5, %g1
        ldx [%g1 + 0], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        sub %o1, %o0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        sub %o1, %o0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bg %xcc, . + 12
        nop
        mov 0, %o0
L19:
        cmp %o0, 0
        be %xcc, L17
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L17:
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -8], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 16, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        sub %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -8], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L20
        nop
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -8], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 8, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        sub %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hi(0x5d4e), %o0
        or %o0, 0x14e, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
L20:
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
f_tm_next:
        add %g3, -16, %g3
        mov %o7, %g1
        stx %g1, [%g3 + 8]
        stx %g4, [%g3 + 0]
        mov %g3, %g4
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_sound
        nop
        add %g3, 8, %g3
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L23
        nop
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 40, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_seal
        nop
        add %g3, 8, %g3
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne %xcc, . + 12
        nop
        mov 0, %o0
L23:
        cmp %o0, 0
        be %xcc, L21
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L21:
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 8, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + 16]
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(g_TM_FROM), %g1
        or %g1, %hm(g_TM_FROM), %g1
        sllx %g1, 32, %g1
        sethi %lm(g_TM_FROM), %g5
        or %g5, %lo(g_TM_FROM), %g5
        or %g1, %g5, %g1
        ldx [%g1 + 0], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        sub %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(g_TM_BYTES), %g1
        or %g1, %hm(g_TM_BYTES), %g1
        sllx %g1, 32, %g1
        sethi %lm(g_TM_BYTES), %g5
        or %g5, %lo(g_TM_BYTES), %g5
        or %g1, %g5, %g1
        ldx [%g1 + 0], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bge %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L24
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L24:
        ldx [%g4 + 16], %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
f_tm_find:
        add %g3, -16, %g3
        mov %o7, %g1
        stx %g1, [%g3 + 8]
        stx %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -8, %g3
        sethi %hh(g_TM_BYTES), %g1
        or %g1, %hm(g_TM_BYTES), %g1
        sllx %g1, 32, %g1
        sethi %lm(g_TM_BYTES), %g5
        or %g5, %lo(g_TM_BYTES), %g5
        or %g1, %g5, %g1
        ldx [%g1 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L26
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L26:
        sethi %hh(g_TM_FROM), %g1
        or %g1, %hm(g_TM_FROM), %g1
        sllx %g1, 32, %g1
        sethi %lm(g_TM_FROM), %g5
        or %g5, %lo(g_TM_FROM), %g5
        or %g1, %g5, %g1
        ldx [%g1 + 0], %o0
        stx %o0, [%g4 + -8]
L28:
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L29
        nop
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -8], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        sub %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bge %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L32
        nop
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -8], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        sub %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 8, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl %xcc, . + 12
        nop
        mov 0, %o0
L32:
        cmp %o0, 0
        be %xcc, L30
        nop
        ldx [%g4 + -8], %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L30:
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_next
        nop
        add %g3, 8, %g3
        stx %o0, [%g4 + -8]
        ba %xcc, L28
        nop
L29:
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
f_tm_free:
        add %g3, -16, %g3
        mov %o7, %g1
        stx %g1, [%g3 + 8]
        stx %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -16, %g3
        mov 0, %o0
        stx %o0, [%g4 + -8]
        sethi %hh(g_TM_FROM), %g1
        or %g1, %hm(g_TM_FROM), %g1
        sllx %g1, 32, %g1
        sethi %lm(g_TM_FROM), %g5
        or %g5, %lo(g_TM_FROM), %g5
        or %g1, %g5, %g1
        ldx [%g1 + 0], %o0
        stx %o0, [%g4 + -16]
L33:
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L35
        nop
        sethi %hh(g_TM_BYTES), %g1
        or %g1, %hm(g_TM_BYTES), %g1
        sllx %g1, 32, %g1
        sethi %lm(g_TM_BYTES), %g5
        or %g5, %lo(g_TM_BYTES), %g5
        or %g1, %g5, %g1
        ldx [%g1 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne %xcc, . + 12
        nop
        mov 0, %o0
L35:
        cmp %o0, 0
        be %xcc, L34
        nop
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 16, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L36
        nop
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_holds
        nop
        add %g3, 8, %g3
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + -8]
L36:
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_next
        nop
        add %g3, 8, %g3
        stx %o0, [%g4 + -16]
        ba %xcc, L33
        nop
L34:
        ldx [%g4 + -8], %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
f_tm_largest:
        add %g3, -16, %g3
        mov %o7, %g1
        stx %g1, [%g3 + 8]
        stx %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -16, %g3
        mov 0, %o0
        stx %o0, [%g4 + -8]
        sethi %hh(g_TM_FROM), %g1
        or %g1, %hm(g_TM_FROM), %g1
        sllx %g1, 32, %g1
        sethi %lm(g_TM_FROM), %g5
        or %g5, %lo(g_TM_FROM), %g5
        or %g1, %g5, %g1
        ldx [%g1 + 0], %o0
        stx %o0, [%g4 + -16]
L38:
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L40
        nop
        sethi %hh(g_TM_BYTES), %g1
        or %g1, %hm(g_TM_BYTES), %g1
        sllx %g1, 32, %g1
        sethi %lm(g_TM_BYTES), %g5
        or %g5, %lo(g_TM_BYTES), %g5
        or %g1, %g5, %g1
        ldx [%g1 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne %xcc, . + 12
        nop
        mov 0, %o0
L40:
        cmp %o0, 0
        be %xcc, L39
        nop
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 16, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L43
        nop
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        bne %xcc, L44
        nop
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_holds
        nop
        add %g3, 8, %g3
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_holds
        nop
        add %g3, 8, %g3
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bg %xcc, . + 12
        nop
        mov 0, %o0
L44:
L43:
        cmp %o0, 0
        be %xcc, L41
        nop
        ldx [%g4 + -16], %o0
        stx %o0, [%g4 + -8]
L41:
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_next
        nop
        add %g3, 8, %g3
        stx %o0, [%g4 + -16]
        ba %xcc, L38
        nop
L39:
        ldx [%g4 + -8], %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
f_tm_may:
        add %g3, -16, %g3
        mov %o7, %g1
        stx %g1, [%g3 + 8]
        stx %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -8, %g3
        call f_tm_free
        nop
        stx %o0, [%g4 + -8]
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L45
        nop
        ldx [%g4 + -8], %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L45:
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hi(0x1000), %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        sub %o1, %o0, %o0
        stx %o0, [%g4 + -8]
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L47
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L47:
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 4, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        sdivx %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 3, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        mulx %o1, %o0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
f_tm_give:
        add %g3, -16, %g3
        mov %o7, %g1
        stx %g1, [%g3 + 8]
        stx %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -64, %g3
        sethi %hh(g_TM_BYTES), %g1
        or %g1, %hm(g_TM_BYTES), %g1
        sllx %g1, 32, %g1
        sethi %lm(g_TM_BYTES), %g5
        or %g5, %lo(g_TM_BYTES), %g5
        or %g1, %g5, %g1
        ldx [%g1 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        bne %xcc, L51
        nop
        ldx [%g4 + 40], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        bne %xcc, L51
        nop
        ldx [%g4 + 48], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        bne %xcc, L51
        nop
        ldx [%g4 + 40], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + 48], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_may
        nop
        add %g3, 8, %g3
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bg %xcc, . + 12
        nop
        mov 0, %o0
L51:
        cmp %o0, 0
        be %xcc, L49
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L49:
        call f_tm_head
        nop
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + 40], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 16, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 15, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov -16, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        and %o1, %o0, %o0
        stx %o0, [%g4 + -8]
        sethi %hh(g_TM_FROM), %g1
        or %g1, %hm(g_TM_FROM), %g1
        sllx %g1, 32, %g1
        sethi %lm(g_TM_FROM), %g5
        or %g5, %lo(g_TM_FROM), %g5
        or %g1, %g5, %g1
        ldx [%g1 + 0], %o0
        stx %o0, [%g4 + -16]
L52:
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L53
        nop
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 16, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L56
        nop
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 8, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -8], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bge %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L56
        nop
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        bne %xcc, L57
        nop
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_inside
        nop
        add %g3, 8, %g3
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + 16], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
L57:
L56:
        cmp %o0, 0
        be %xcc, L54
        nop
        ba %xcc, L53
        nop
L54:
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_next
        nop
        add %g3, 8, %g3
        stx %o0, [%g4 + -16]
        ba %xcc, L52
        nop
L53:
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L58
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L58:
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 8, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        stx %o0, [%g4 + -24]
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -8], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        sub %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_head
        nop
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 16, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 16, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L60
        nop
        ldx [%g4 + -24], %o0
        stx %o0, [%g4 + -8]
L60:
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_inside
        nop
        add %g3, 8, %g3
        stx %o0, [%g4 + -32]
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_head
        nop
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        sub %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 16, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        sub %o1, %o0, %o0
        stx %o0, [%g4 + -40]
        mov 0, %o0
        stx %o0, [%g4 + -48]
        mov 0, %o0
        stx %o0, [%g4 + -56]
        ldx [%g4 + -40], %o0
        stx %o0, [%g4 + -64]
L62:
        ldx [%g4 + -56], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -64], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L64
        nop
        ldx [%g4 + -32], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -56], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldub [%o0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 229, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L65
        nop
        mov 1, %o0
        stx %o0, [%g4 + -48]
L65:
L63:
        ldx [%g4 + -56], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + -56]
        ba %xcc, L62
        nop
L64:
        ldx [%g4 + -48], %o0
        cmp %o0, 0
        be %xcc, L67
        nop
        sethi %hh(g_TM_FAULTS), %g1
        or %g1, %hm(g_TM_FAULTS), %g1
        sllx %g1, 32, %g1
        sethi %lm(g_TM_FAULTS), %g5
        or %g5, %lo(g_TM_FAULTS), %g5
        or %g1, %g5, %g1
        ldx [%g1 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        sethi %hh(g_TM_FAULTS), %g1
        or %g1, %hm(g_TM_FAULTS), %g1
        sllx %g1, 32, %g1
        sethi %lm(g_TM_FAULTS), %g5
        or %g5, %lo(g_TM_FAULTS), %g5
        or %g1, %g5, %g1
        stx %o0, [%g1 + 0]
        sethi %hh(s_1), %o0
        or %o0, %hm(s_1), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_1), %g5
        or %g5, %lo(s_1), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_puts
        nop
        add %g3, 8, %g3
        call f_tm_nl
        nop
L67:
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -24], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L69
        nop
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -8], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -8], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        sub %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_write
        nop
        add %g3, 40, %g3
L69:
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + 48], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + 32], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + 24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_write
        nop
        add %g3, 40, %g3
        ldx [%g4 + -32], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_head
        nop
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        sub %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 16, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        sub %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_fill
        nop
        add %g3, 24, %g3
        ldx [%g4 + -32], %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
f_tm_take:
        add %g3, -16, %g3
        mov %o7, %g1
        stx %g1, [%g3 + 8]
        stx %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -40, %g3
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_find
        nop
        add %g3, 8, %g3
        stx %o0, [%g4 + -8]
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        bne %xcc, L73
        nop
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_inside
        nop
        add %g3, 8, %g3
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + 16], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        bne %xcc, L73
        nop
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 16, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
L73:
        cmp %o0, 0
        be %xcc, L71
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L71:
        ldx [%g4 + -8], %o0
        stx %o0, [%g4 + -16]
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 8, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        stx %o0, [%g4 + -24]
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -24], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + -32]
        ldx [%g4 + -32], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(g_TM_FROM), %g1
        or %g1, %hm(g_TM_FROM), %g1
        sllx %g1, 32, %g1
        sethi %lm(g_TM_FROM), %g5
        or %g5, %lo(g_TM_FROM), %g5
        or %g1, %g5, %g1
        ldx [%g1 + 0], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        sub %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(g_TM_BYTES), %g1
        or %g1, %hm(g_TM_BYTES), %g1
        sllx %g1, 32, %g1
        sethi %lm(g_TM_BYTES), %g5
        or %g5, %lo(g_TM_BYTES), %g5
        or %g1, %g5, %g1
        ldx [%g1 + 0], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L76
        nop
        ldx [%g4 + -32], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 16, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L76
        nop
        ldx [%g4 + -32], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_sound
        nop
        add %g3, 8, %g3
L76:
        cmp %o0, 0
        be %xcc, L74
        nop
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -32], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 8, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + -24]
L74:
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(g_TM_FROM), %g1
        or %g1, %hm(g_TM_FROM), %g1
        sllx %g1, 32, %g1
        sethi %lm(g_TM_FROM), %g5
        or %g5, %lo(g_TM_FROM), %g5
        or %g1, %g5, %g1
        ldx [%g1 + 0], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L79
        nop
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 8, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        sub %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hi(0x5d4e), %o0
        or %o0, 0x14e, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
L79:
        cmp %o0, 0
        be %xcc, L77
        nop
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 16, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        sub %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        sub %o1, %o0, %o0
        stx %o0, [%g4 + -40]
        ldx [%g4 + -40], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(g_TM_FROM), %g1
        or %g1, %hm(g_TM_FROM), %g1
        sllx %g1, 32, %g1
        sethi %lm(g_TM_FROM), %g5
        or %g5, %lo(g_TM_FROM), %g5
        or %g1, %g5, %g1
        ldx [%g1 + 0], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        sub %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bge %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L82
        nop
        ldx [%g4 + -40], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_sound
        nop
        add %g3, 8, %g3
        cmp %o0, 0
        be %xcc, L82
        nop
        ldx [%g4 + -40], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 16, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
L82:
        cmp %o0, 0
        be %xcc, L80
        nop
        ldx [%g4 + -40], %o0
        stx %o0, [%g4 + -16]
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -40], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 8, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + -24]
L80:
L77:
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 229, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_fill
        nop
        add %g3, 24, %g3
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_write
        nop
        add %g3, 40, %g3
        mov 1, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
f_tm_hand:
        add %g3, -16, %g3
        mov %o7, %g1
        stx %g1, [%g3 + 8]
        stx %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -8, %g3
        ldx [%g4 + 24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_find
        nop
        add %g3, 8, %g3
        stx %o0, [%g4 + -8]
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        bne %xcc, L85
        nop
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_inside
        nop
        add %g3, 8, %g3
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + 24], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        bne %xcc, L85
        nop
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 16, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        bne %xcc, L85
        nop
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl %xcc, . + 12
        nop
        mov 0, %o0
L85:
        cmp %o0, 0
        be %xcc, L83
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L83:
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 16, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + 16], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        stx %o0, [%o1 + 0]
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 40, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_seal
        nop
        add %g3, 8, %g3
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        stx %o0, [%o1 + 0]
        mov 1, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
f_tm_lock:
        add %g3, -16, %g3
        mov %o7, %g1
        stx %g1, [%g3 + 8]
        stx %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -8, %g3
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_find
        nop
        add %g3, 8, %g3
        stx %o0, [%g4 + -8]
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        bne %xcc, L88
        nop
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_inside
        nop
        add %g3, 8, %g3
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + 16], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        bne %xcc, L88
        nop
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 24, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne %xcc, . + 12
        nop
        mov 0, %o0
L88:
        cmp %o0, 0
        be %xcc, L86
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L86:
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 24, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 3, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        stx %o0, [%o1 + 0]
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 40, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_seal
        nop
        add %g3, 8, %g3
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        stx %o0, [%o1 + 0]
        mov 1, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
f_tm_whose:
        add %g3, -16, %g3
        mov %o7, %g1
        stx %g1, [%g3 + 8]
        stx %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -8, %g3
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_find
        nop
        add %g3, 8, %g3
        stx %o0, [%g4 + -8]
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L89
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L89:
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 16, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
f_tm_off:
        add %g3, -16, %g3
        mov %o7, %g1
        stx %g1, [%g3 + 8]
        stx %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -24, %g3
        mov 0, %o0
        stx %o0, [%g4 + -8]
        mov 1, %o0
        stx %o0, [%g4 + -16]
L91:
        ldx [%g4 + -16], %o0
        cmp %o0, 0
        be %xcc, L93
        nop
        sethi %hh(g_TM_BYTES), %g1
        or %g1, %hm(g_TM_BYTES), %g1
        sllx %g1, 32, %g1
        sethi %lm(g_TM_BYTES), %g5
        or %g5, %lo(g_TM_BYTES), %g5
        or %g1, %g5, %g1
        ldx [%g1 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne %xcc, . + 12
        nop
        mov 0, %o0
L93:
        cmp %o0, 0
        be %xcc, L92
        nop
        mov 0, %o0
        stx %o0, [%g4 + -16]
        sethi %hh(g_TM_FROM), %g1
        or %g1, %hm(g_TM_FROM), %g1
        sllx %g1, 32, %g1
        sethi %lm(g_TM_FROM), %g5
        or %g5, %lo(g_TM_FROM), %g5
        or %g1, %g5, %g1
        ldx [%g1 + 0], %o0
        stx %o0, [%g4 + -24]
L94:
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L95
        nop
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 16, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + 24], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L98
        nop
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        bne %xcc, L99
        nop
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 32, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + 16], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
L99:
L98:
        cmp %o0, 0
        be %xcc, L96
        nop
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_inside
        nop
        add %g3, 8, %g3
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_take
        nop
        add %g3, 8, %g3
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + -8]
        mov 1, %o0
        stx %o0, [%g4 + -16]
        ba %xcc, L95
        nop
L96:
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_next
        nop
        add %g3, 8, %g3
        stx %o0, [%g4 + -24]
        ba %xcc, L94
        nop
L95:
        ba %xcc, L91
        nop
L92:
        ldx [%g4 + -8], %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
f_tm_leave:
        add %g3, -16, %g3
        mov %o7, %g1
        stx %g1, [%g3 + 8]
        stx %g4, [%g3 + 0]
        mov %g3, %g4
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 2, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L100
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L100:
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_off
        nop
        add %g3, 16, %g3
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
f_tm_end_call:
        add %g3, -16, %g3
        mov %o7, %g1
        stx %g1, [%g3 + 8]
        stx %g4, [%g3 + 0]
        mov %g3, %g4
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 2, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L102
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L102:
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_off
        nop
        add %g3, 16, %g3
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
f_tm_list:
        add %g3, -16, %g3
        mov %o7, %g1
        stx %g1, [%g3 + 8]
        stx %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -16, %g3
        sethi %hh(g_TM_BYTES), %g1
        or %g1, %hm(g_TM_BYTES), %g1
        sllx %g1, 32, %g1
        sethi %lm(g_TM_BYTES), %g5
        or %g5, %lo(g_TM_BYTES), %g5
        or %g1, %g5, %g1
        ldx [%g1 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L104
        nop
        sethi %hh(s_2), %o0
        or %o0, %hm(s_2), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_2), %g5
        or %g5, %lo(s_2), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_puts
        nop
        add %g3, 8, %g3
        call f_tm_nl
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L104:
        sethi %hh(g_TM_FROM), %g1
        or %g1, %hm(g_TM_FROM), %g1
        sllx %g1, 32, %g1
        sethi %lm(g_TM_FROM), %g5
        or %g5, %lo(g_TM_FROM), %g5
        or %g1, %g5, %g1
        ldx [%g1 + 0], %o0
        stx %o0, [%g4 + -8]
L106:
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L107
        nop
        sethi %hh(s_3), %o0
        or %o0, %hm(s_3), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_3), %g5
        or %g5, %lo(s_3), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_puts
        nop
        add %g3, 8, %g3
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(g_TM_FROM), %g1
        or %g1, %hm(g_TM_FROM), %g1
        sllx %g1, 32, %g1
        sethi %lm(g_TM_FROM), %g5
        or %g5, %lo(g_TM_FROM), %g5
        or %g1, %g5, %g1
        ldx [%g1 + 0], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        sub %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_putn
        nop
        add %g3, 8, %g3
        sethi %hh(s_4), %o0
        or %o0, %hm(s_4), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_4), %g5
        or %g5, %lo(s_4), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_puts
        nop
        add %g3, 8, %g3
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 8, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_putn
        nop
        add %g3, 8, %g3
        sethi %hh(s_5), %o0
        or %o0, %hm(s_5), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_5), %g5
        or %g5, %lo(s_5), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_puts
        nop
        add %g3, 8, %g3
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 16, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L108
        nop
        sethi %hh(s_6), %o0
        or %o0, %hm(s_6), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_6), %g5
        or %g5, %lo(s_6), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_puts
        nop
        add %g3, 8, %g3
        ba %xcc, L109
        nop
L108:
        sethi %hh(s_7), %o0
        or %o0, %hm(s_7), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_7), %g5
        or %g5, %lo(s_7), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_puts
        nop
        add %g3, 8, %g3
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 16, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_putn
        nop
        add %g3, 8, %g3
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 24, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        stx %o0, [%g4 + -16]
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L110
        nop
        sethi %hh(s_8), %o0
        or %o0, %hm(s_8), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_8), %g5
        or %g5, %lo(s_8), %g5
        or %o0, %g5, %o0
        ba %xcc, L111
        nop
L110:
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 2, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L112
        nop
        sethi %hh(s_9), %o0
        or %o0, %hm(s_9), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_9), %g5
        or %g5, %lo(s_9), %g5
        or %o0, %g5, %o0
        ba %xcc, L113
        nop
L112:
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 3, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L114
        nop
        sethi %hh(s_10), %o0
        or %o0, %hm(s_10), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_10), %g5
        or %g5, %lo(s_10), %g5
        or %o0, %g5, %o0
        ba %xcc, L115
        nop
L114:
        sethi %hh(s_11), %o0
        or %o0, %hm(s_11), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_11), %g5
        or %g5, %lo(s_11), %g5
        or %o0, %g5, %o0
L115:
L113:
L111:
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_puts
        nop
        add %g3, 8, %g3
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 32, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        stx %o0, [%g4 + -16]
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L116
        nop
        sethi %hh(s_12), %o0
        or %o0, %hm(s_12), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_12), %g5
        or %g5, %lo(s_12), %g5
        or %o0, %g5, %o0
        ba %xcc, L117
        nop
L116:
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 2, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L118
        nop
        sethi %hh(s_13), %o0
        or %o0, %hm(s_13), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_13), %g5
        or %g5, %lo(s_13), %g5
        or %o0, %g5, %o0
        ba %xcc, L119
        nop
L118:
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 3, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L120
        nop
        sethi %hh(s_14), %o0
        or %o0, %hm(s_14), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_14), %g5
        or %g5, %lo(s_14), %g5
        or %o0, %g5, %o0
        ba %xcc, L121
        nop
L120:
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 4, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L122
        nop
        sethi %hh(s_15), %o0
        or %o0, %hm(s_15), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_15), %g5
        or %g5, %lo(s_15), %g5
        or %o0, %g5, %o0
        ba %xcc, L123
        nop
L122:
        sethi %hh(s_16), %o0
        or %o0, %hm(s_16), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_16), %g5
        or %g5, %lo(s_16), %g5
        or %o0, %g5, %o0
L123:
L121:
L119:
L117:
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_puts
        nop
        add %g3, 8, %g3
L109:
        call f_tm_nl
        nop
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_next
        nop
        add %g3, 8, %g3
        stx %o0, [%g4 + -8]
        ba %xcc, L106
        nop
L107:
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
f_tm_check:
        add %g3, -16, %g3
        mov %o7, %g1
        stx %g1, [%g3 + 8]
        stx %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -64, %g3
        mov 0, %o0
        stx %o0, [%g4 + -8]
        mov 0, %o0
        stx %o0, [%g4 + -16]
        sethi %hh(g_TM_FROM), %g1
        or %g1, %hm(g_TM_FROM), %g1
        sllx %g1, 32, %g1
        sethi %lm(g_TM_FROM), %g5
        or %g5, %lo(g_TM_FROM), %g5
        or %g1, %g5, %g1
        ldx [%g1 + 0], %o0
        stx %o0, [%g4 + -24]
L124:
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L126
        nop
        sethi %hh(g_TM_BYTES), %g1
        or %g1, %hm(g_TM_BYTES), %g1
        sllx %g1, 32, %g1
        sethi %lm(g_TM_BYTES), %g5
        or %g5, %lo(g_TM_BYTES), %g5
        or %g1, %g5, %g1
        ldx [%g1 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne %xcc, . + 12
        nop
        mov 0, %o0
L126:
        cmp %o0, 0
        be %xcc, L125
        nop
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 8, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        stx %o0, [%g4 + -32]
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_sound
        nop
        add %g3, 8, %g3
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L127
        nop
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + -8]
        sethi %hh(s_17), %o0
        or %o0, %hm(s_17), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_17), %g5
        or %g5, %lo(s_17), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_puts
        nop
        add %g3, 8, %g3
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(g_TM_FROM), %g1
        or %g1, %hm(g_TM_FROM), %g1
        sllx %g1, 32, %g1
        sethi %lm(g_TM_FROM), %g5
        or %g5, %lo(g_TM_FROM), %g5
        or %g1, %g5, %g1
        ldx [%g1 + 0], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        sub %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_putn
        nop
        add %g3, 8, %g3
        ldx [%g4 + -24], %o0
        ldx [%o0 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hi(0x5b4e), %o0
        or %o0, 0x34e, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        bne %xcc, L131
        nop
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 40, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_seal
        nop
        add %g3, 8, %g3
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne %xcc, . + 12
        nop
        mov 0, %o0
L131:
        cmp %o0, 0
        be %xcc, L129
        nop
        sethi %hh(s_18), %o0
        or %o0, %hm(s_18), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_18), %g5
        or %g5, %lo(s_18), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_puts
        nop
        add %g3, 8, %g3
        call f_tm_nl
        nop
        ldx [%g4 + -8], %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L129:
        sethi %hh(s_19), %o0
        or %o0, %hm(s_19), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_19), %g5
        or %g5, %lo(s_19), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_puts
        nop
        add %g3, 8, %g3
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 16, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_putn
        nop
        add %g3, 8, %g3
        sethi %hh(s_20), %o0
        or %o0, %hm(s_20), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_20), %g5
        or %g5, %lo(s_20), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_puts
        nop
        add %g3, 8, %g3
        call f_tm_nl
        nop
        ba %xcc, L128
        nop
L127:
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 16, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L132
        nop
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_inside
        nop
        add %g3, 8, %g3
        stx %o0, [%g4 + -40]
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_holds
        nop
        add %g3, 8, %g3
        stx %o0, [%g4 + -48]
        mov 0, %o0
        stx %o0, [%g4 + -56]
        ldx [%g4 + -48], %o0
        stx %o0, [%g4 + -64]
L134:
        ldx [%g4 + -56], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -64], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L136
        nop
        ldx [%g4 + -40], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -56], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldub [%o0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 229, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L137
        nop
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + -8]
        sethi %hh(s_21), %o0
        or %o0, %hm(s_21), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_21), %g5
        or %g5, %lo(s_21), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_puts
        nop
        add %g3, 8, %g3
        ldx [%g4 + -40], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -56], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(g_TM_FROM), %g1
        or %g1, %hm(g_TM_FROM), %g1
        sllx %g1, 32, %g1
        sethi %lm(g_TM_FROM), %g5
        or %g5, %lo(g_TM_FROM), %g5
        or %g1, %g5, %g1
        ldx [%g1 + 0], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        sub %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_putn
        nop
        add %g3, 8, %g3
        sethi %hh(s_22), %o0
        or %o0, %hm(s_22), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_22), %g5
        or %g5, %lo(s_22), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_puts
        nop
        add %g3, 8, %g3
        call f_tm_nl
        nop
        ba %xcc, L136
        nop
L137:
L135:
        ldx [%g4 + -56], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + -56]
        ba %xcc, L134
        nop
L136:
L132:
L128:
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -32], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + -16]
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_next
        nop
        add %g3, 8, %g3
        stx %o0, [%g4 + -24]
        ba %xcc, L124
        nop
L125:
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(g_TM_BYTES), %g1
        or %g1, %hm(g_TM_BYTES), %g1
        sllx %g1, 32, %g1
        sethi %lm(g_TM_BYTES), %g5
        or %g5, %lo(g_TM_BYTES), %g5
        or %g1, %g5, %g1
        ldx [%g1 + 0], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L139
        nop
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + -8]
        sethi %hh(s_23), %o0
        or %o0, %hm(s_23), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_23), %g5
        or %g5, %lo(s_23), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_puts
        nop
        add %g3, 8, %g3
        call f_tm_nl
        nop
L139:
        ldx [%g4 + -8], %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
f_vt_at:
        add %g3, -16, %g3
        mov %o7, %g1
        stx %g1, [%g3 + 8]
        stx %g4, [%g3 + 0]
        mov %g3, %g4
        ldx [%g4 + 24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 3, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 5, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        mulx %o1, %o0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 8, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        mulx %o1, %o0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
f_vt_new:
        add %g3, -16, %g3
        mov %o7, %g1
        stx %g1, [%g3 + 8]
        stx %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -8, %g3
        ldx [%g4 + 24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 3, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 5, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        mulx %o1, %o0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 8, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        mulx %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 2, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 3, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_give
        nop
        add %g3, 40, %g3
        stx %o0, [%g4 + -8]
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L141
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L141:
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hi(0x7b56), %o0
        or %o0, 0x356, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        stx %o0, [%o1 + 0]
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 8, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + 16], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        stx %o0, [%o1 + 0]
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 16, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        stx %o0, [%o1 + 0]
        ldx [%g4 + -8], %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
f_vt_set:
        add %g3, -16, %g3
        mov %o7, %g1
        stx %g1, [%g3 + 8]
        stx %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -8, %g3
        ldx [%g4 + 48], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + 40], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_vt_at
        nop
        add %g3, 16, %g3
        stx %o0, [%g4 + -8]
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + 32], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        stx %o0, [%o1 + 0]
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 8, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + 24], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        stx %o0, [%o1 + 0]
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 16, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + 16], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        stx %o0, [%o1 + 0]
        ldx [%g4 + 40], %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
f_vt_put:
        add %g3, -16, %g3
        mov %o7, %g1
        stx %g1, [%g3 + 8]
        stx %g4, [%g3 + 0]
        mov %g3, %g4
        ldx [%g4 + 32], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + 24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_vt_at
        nop
        add %g3, 16, %g3
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 24, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + 16], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        stx %o0, [%o1 + 0]
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
f_vt_get:
        add %g3, -16, %g3
        mov %o7, %g1
        stx %g1, [%g3 + 8]
        stx %g4, [%g3 + 0]
        mov %g3, %g4
        ldx [%g4 + 24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_vt_at
        nop
        add %g3, 16, %g3
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 24, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
f_vt_row:
        add %g3, -16, %g3
        mov %o7, %g1
        stx %g1, [%g3 + 8]
        stx %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -16, %g3
        ldx [%g4 + 32], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + 24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_vt_get
        nop
        add %g3, 16, %g3
        stx %o0, [%g4 + -8]
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        bne %xcc, L145
        nop
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_whose
        nop
        add %g3, 8, %g3
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + 16], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne %xcc, . + 12
        nop
        mov 0, %o0
L145:
        cmp %o0, 0
        be %xcc, L143
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L143:
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_find
        nop
        add %g3, 8, %g3
        stx %o0, [%g4 + -16]
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        bne %xcc, L148
        nop
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_inside
        nop
        add %g3, 8, %g3
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -8], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne %xcc, . + 12
        nop
        mov 0, %o0
L148:
        cmp %o0, 0
        be %xcc, L146
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L146:
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_holds
        nop
        add %g3, 8, %g3
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 8, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        sdivx %o1, %o0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
f_vt_check:
        add %g3, -16, %g3
        mov %o7, %g1
        stx %g1, [%g3 + 8]
        stx %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -80, %g3
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_whose
        nop
        add %g3, 8, %g3
        stx %o0, [%g4 + -8]
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_find
        nop
        add %g3, 8, %g3
        stx %o0, [%g4 + -16]
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        bne %xcc, L151
        nop
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        bne %xcc, L151
        nop
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_inside
        nop
        add %g3, 8, %g3
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + 16], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        bne %xcc, L151
        nop
        ldx [%g4 + 16], %o0
        ldx [%o0 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hi(0x7b56), %o0
        or %o0, 0x356, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne %xcc, . + 12
        nop
        mov 0, %o0
L151:
        cmp %o0, 0
        be %xcc, L149
        nop
        mov -1, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L149:
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 8, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        stx %o0, [%g4 + -24]
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        bne %xcc, L154
        nop
        mov 3, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 5, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        mulx %o1, %o0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 8, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        mulx %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_holds
        nop
        add %g3, 8, %g3
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bg %xcc, . + 12
        nop
        mov 0, %o0
L154:
        cmp %o0, 0
        be %xcc, L152
        nop
        mov -1, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L152:
        mov 0, %o0
        stx %o0, [%g4 + -32]
        ldx [%g4 + -24], %o0
        stx %o0, [%g4 + -80]
L155:
        ldx [%g4 + -32], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -80], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L157
        nop
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -32], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_vt_at
        nop
        add %g3, 16, %g3
        stx %o0, [%g4 + -40]
        ldx [%g4 + -40], %o0
        ldx [%o0 + 0], %o0
        stx %o0, [%g4 + -48]
        ldx [%g4 + -40], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 8, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        stx %o0, [%g4 + -56]
        ldx [%g4 + -40], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 16, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        stx %o0, [%g4 + -64]
        ldx [%g4 + -48], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        bne %xcc, L160
        nop
        ldx [%g4 + -48], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 15, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bge %xcc, . + 12
        nop
        mov 0, %o0
L160:
        cmp %o0, 0
        be %xcc, L158
        nop
        ldx [%g4 + -32], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L158:
        ldx [%g4 + -48], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 2, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bge %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L161
        nop
        ldx [%g4 + -56], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        bne %xcc, L165
        nop
        ldx [%g4 + -56], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -24], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bge %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        bne %xcc, L165
        nop
        ldx [%g4 + -64], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        bne %xcc, L165
        nop
        ldx [%g4 + -64], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -24], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bge %xcc, . + 12
        nop
        mov 0, %o0
L165:
        cmp %o0, 0
        be %xcc, L163
        nop
        ldx [%g4 + -32], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L163:
        ldx [%g4 + -48], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 10, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L168
        nop
        ldx [%g4 + -56], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -32], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bge %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        bne %xcc, L169
        nop
        ldx [%g4 + -64], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -32], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bge %xcc, . + 12
        nop
        mov 0, %o0
L169:
L168:
        cmp %o0, 0
        be %xcc, L166
        nop
        ldx [%g4 + -32], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L166:
L161:
        ldx [%g4 + -48], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 11, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bge %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L170
        nop
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -32], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_vt_row
        nop
        add %g3, 24, %g3
        stx %o0, [%g4 + -72]
        ldx [%g4 + -72], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        bne %xcc, L174
        nop
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -56], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_vt_row
        nop
        add %g3, 24, %g3
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -72], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl %xcc, . + 12
        nop
        mov 0, %o0
L174:
        cmp %o0, 0
        be %xcc, L172
        nop
        ldx [%g4 + -32], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L172:
        ldx [%g4 + -48], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 14, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L177
        nop
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -64], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_vt_row
        nop
        add %g3, 24, %g3
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -72], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl %xcc, . + 12
        nop
        mov 0, %o0
L177:
        cmp %o0, 0
        be %xcc, L175
        nop
        ldx [%g4 + -32], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L175:
L170:
L156:
        ldx [%g4 + -32], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + -32]
        ba %xcc, L155
        nop
L157:
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
f_vt_work:
        add %g3, -16, %g3
        mov %o7, %g1
        stx %g1, [%g3 + 8]
        stx %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -80, %g3
        ldx [%g4 + 32], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + 24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_vt_at
        nop
        add %g3, 16, %g3
        stx %o0, [%g4 + -8]
        ldx [%g4 + -8], %o0
        ldx [%o0 + 0], %o0
        stx %o0, [%g4 + -16]
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 2, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L178
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L178:
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 10, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L180
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L180:
        ldx [%g4 + 32], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 8, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_vt_get
        nop
        add %g3, 16, %g3
        stx %o0, [%g4 + -24]
        ldx [%g4 + 32], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 16, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_vt_get
        nop
        add %g3, 16, %g3
        stx %o0, [%g4 + -32]
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 11, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bge %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L182
        nop
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 24, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        stx %o0, [%g4 + -48]
        mov 0, %o0
        stx %o0, [%g4 + -56]
        ldx [%g4 + 32], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + 24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_vt_row
        nop
        add %g3, 24, %g3
        stx %o0, [%g4 + -80]
L184:
        ldx [%g4 + -56], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -80], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L186
        nop
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -56], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 8, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        mulx %o1, %o0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        stx %o0, [%g4 + -64]
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 14, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L187
        nop
        ldx [%g4 + -64], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov -1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        xor %o1, %o0, %o0
        stx %o0, [%g4 + -64]
        ba %xcc, L188
        nop
L187:
        ldx [%g4 + -32], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -56], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 8, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        mulx %o1, %o0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        stx %o0, [%g4 + -72]
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 11, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L189
        nop
        ldx [%g4 + -64], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -72], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        and %o1, %o0, %o0
        stx %o0, [%g4 + -64]
        ba %xcc, L190
        nop
L189:
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 12, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L191
        nop
        ldx [%g4 + -64], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -72], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        or %o1, %o0, %o0
        stx %o0, [%g4 + -64]
        ba %xcc, L192
        nop
L191:
        ldx [%g4 + -64], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -72], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        xor %o1, %o0, %o0
        stx %o0, [%g4 + -64]
L192:
L190:
L188:
        ldx [%g4 + -48], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -56], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 8, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        mulx %o1, %o0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -64], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        stx %o0, [%o1 + 0]
L185:
        ldx [%g4 + -56], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + -56]
        ba %xcc, L184
        nop
L186:
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L182:
        mov 0, %o0
        stx %o0, [%g4 + -40]
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 2, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L193
        nop
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -32], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        and %o1, %o0, %o0
        stx %o0, [%g4 + -40]
        ba %xcc, L194
        nop
L193:
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 3, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L195
        nop
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -32], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        or %o1, %o0, %o0
        stx %o0, [%g4 + -40]
        ba %xcc, L196
        nop
L195:
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 4, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L197
        nop
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -32], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        xor %o1, %o0, %o0
        stx %o0, [%g4 + -40]
        ba %xcc, L198
        nop
L197:
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 5, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L199
        nop
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov -1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        xor %o1, %o0, %o0
        stx %o0, [%g4 + -40]
        ba %xcc, L200
        nop
L199:
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 6, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L201
        nop
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -32], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + -40]
        ba %xcc, L202
        nop
L201:
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 7, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L203
        nop
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -32], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        sub %o1, %o0, %o0
        stx %o0, [%g4 + -40]
        ba %xcc, L204
        nop
L203:
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 8, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L205
        nop
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -32], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L207
        nop
        mov 1, %o0
        stx %o0, [%g4 + -40]
L207:
        ba %xcc, L206
        nop
L205:
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 24, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        stx %o0, [%g4 + -40]
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L209
        nop
        ldx [%g4 + -32], %o0
        stx %o0, [%g4 + -40]
L209:
L206:
L204:
L202:
L200:
L198:
L196:
L194:
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 24, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -40], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        stx %o0, [%o1 + 0]
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
f_vt_run:
        add %g3, -16, %g3
        mov %o7, %g1
        stx %g1, [%g3 + 8]
        stx %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -72, %g3
        ldx [%g4 + 24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_vt_check
        nop
        add %g3, 8, %g3
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L211
        nop
        sethi %hh(g_VT_REFUSED), %g1
        or %g1, %hm(g_VT_REFUSED), %g1
        sllx %g1, 32, %g1
        sethi %lm(g_VT_REFUSED), %g5
        or %g5, %lo(g_VT_REFUSED), %g5
        or %g1, %g5, %g1
        ldx [%g1 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        sethi %hh(g_VT_REFUSED), %g1
        or %g1, %hm(g_VT_REFUSED), %g1
        sllx %g1, 32, %g1
        sethi %lm(g_VT_REFUSED), %g5
        or %g5, %lo(g_VT_REFUSED), %g5
        or %g1, %g5, %g1
        stx %o0, [%g1 + 0]
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L211:
        ldx [%g4 + 24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_whose
        nop
        add %g3, 8, %g3
        stx %o0, [%g4 + -8]
        ldx [%g4 + 24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 8, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        stx %o0, [%g4 + -16]
        mov 0, %o0
        stx %o0, [%g4 + -24]
        ldx [%g4 + 16], %o0
        stx %o0, [%g4 + -48]
L213:
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -48], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L215
        nop
        mov 0, %o0
        stx %o0, [%g4 + -32]
        ldx [%g4 + -16], %o0
        stx %o0, [%g4 + -56]
L216:
        ldx [%g4 + -32], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -56], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L218
        nop
        ldx [%g4 + 24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -32], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_vt_work
        nop
        add %g3, 24, %g3
L217:
        ldx [%g4 + -32], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + -32]
        ba %xcc, L216
        nop
L218:
        mov 0, %o0
        stx %o0, [%g4 + -32]
        ldx [%g4 + -16], %o0
        stx %o0, [%g4 + -64]
L219:
        ldx [%g4 + -32], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -64], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L221
        nop
        ldx [%g4 + 24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -32], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_vt_at
        nop
        add %g3, 16, %g3
        stx %o0, [%g4 + -40]
        ldx [%g4 + -40], %o0
        ldx [%o0 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 10, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L222
        nop
        ldx [%g4 + -40], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 32, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + 24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -40], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 8, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_vt_get
        nop
        add %g3, 16, %g3
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        stx %o0, [%o1 + 0]
L222:
L220:
        ldx [%g4 + -32], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + -32]
        ba %xcc, L219
        nop
L221:
        mov 0, %o0
        stx %o0, [%g4 + -32]
        ldx [%g4 + -16], %o0
        stx %o0, [%g4 + -72]
L224:
        ldx [%g4 + -32], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -72], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L226
        nop
        ldx [%g4 + 24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -32], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_vt_at
        nop
        add %g3, 16, %g3
        stx %o0, [%g4 + -40]
        ldx [%g4 + -40], %o0
        ldx [%o0 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 10, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L227
        nop
        ldx [%g4 + -40], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 24, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -40], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 32, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        stx %o0, [%o1 + 0]
L227:
L225:
        ldx [%g4 + -32], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + -32]
        ba %xcc, L224
        nop
L226:
        ldx [%g4 + 24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 16, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + 24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 16, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        stx %o0, [%o1 + 0]
L214:
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + -24]
        ba %xcc, L213
        nop
L215:
        mov 1, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
f_vt_name:
        add %g3, -16, %g3
        mov %o7, %g1
        stx %g1, [%g3 + 8]
        stx %g4, [%g3 + 0]
        mov %g3, %g4
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L229
        nop
        sethi %hh(s_24), %o0
        or %o0, %hm(s_24), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_24), %g5
        or %g5, %lo(s_24), %g5
        or %o0, %g5, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L229:
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L231
        nop
        sethi %hh(s_25), %o0
        or %o0, %hm(s_25), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_25), %g5
        or %g5, %lo(s_25), %g5
        or %o0, %g5, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L231:
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 2, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L233
        nop
        sethi %hh(s_26), %o0
        or %o0, %hm(s_26), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_26), %g5
        or %g5, %lo(s_26), %g5
        or %o0, %g5, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L233:
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 3, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L235
        nop
        sethi %hh(s_27), %o0
        or %o0, %hm(s_27), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_27), %g5
        or %g5, %lo(s_27), %g5
        or %o0, %g5, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L235:
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 4, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L237
        nop
        sethi %hh(s_28), %o0
        or %o0, %hm(s_28), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_28), %g5
        or %g5, %lo(s_28), %g5
        or %o0, %g5, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L237:
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 5, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L239
        nop
        sethi %hh(s_29), %o0
        or %o0, %hm(s_29), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_29), %g5
        or %g5, %lo(s_29), %g5
        or %o0, %g5, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L239:
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 6, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L241
        nop
        sethi %hh(s_30), %o0
        or %o0, %hm(s_30), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_30), %g5
        or %g5, %lo(s_30), %g5
        or %o0, %g5, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L241:
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 7, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L243
        nop
        sethi %hh(s_31), %o0
        or %o0, %hm(s_31), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_31), %g5
        or %g5, %lo(s_31), %g5
        or %o0, %g5, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L243:
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 8, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L245
        nop
        sethi %hh(s_32), %o0
        or %o0, %hm(s_32), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_32), %g5
        or %g5, %lo(s_32), %g5
        or %o0, %g5, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L245:
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 9, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L247
        nop
        sethi %hh(s_33), %o0
        or %o0, %hm(s_33), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_33), %g5
        or %g5, %lo(s_33), %g5
        or %o0, %g5, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L247:
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 10, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L249
        nop
        sethi %hh(s_34), %o0
        or %o0, %hm(s_34), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_34), %g5
        or %g5, %lo(s_34), %g5
        or %o0, %g5, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L249:
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 11, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L251
        nop
        sethi %hh(s_35), %o0
        or %o0, %hm(s_35), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_35), %g5
        or %g5, %lo(s_35), %g5
        or %o0, %g5, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L251:
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 12, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L253
        nop
        sethi %hh(s_36), %o0
        or %o0, %hm(s_36), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_36), %g5
        or %g5, %lo(s_36), %g5
        or %o0, %g5, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L253:
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 13, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L255
        nop
        sethi %hh(s_37), %o0
        or %o0, %hm(s_37), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_37), %g5
        or %g5, %lo(s_37), %g5
        or %o0, %g5, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L255:
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 14, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L257
        nop
        sethi %hh(s_38), %o0
        or %o0, %hm(s_38), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_38), %g5
        or %g5, %lo(s_38), %g5
        or %o0, %g5, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L257:
        sethi %hh(s_39), %o0
        or %o0, %hm(s_39), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_39), %g5
        or %g5, %lo(s_39), %g5
        or %o0, %g5, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
f_vt_list:
        add %g3, -16, %g3
        mov %o7, %g1
        stx %g1, [%g3 + 8]
        stx %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -40, %g3
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 8, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        stx %o0, [%g4 + -8]
        mov 0, %o0
        stx %o0, [%g4 + -16]
        ldx [%g4 + -8], %o0
        stx %o0, [%g4 + -40]
L259:
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -40], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L261
        nop
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_vt_at
        nop
        add %g3, 16, %g3
        stx %o0, [%g4 + -24]
        ldx [%g4 + -24], %o0
        ldx [%o0 + 0], %o0
        stx %o0, [%g4 + -32]
        sethi %hh(s_40), %o0
        or %o0, %hm(s_40), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_40), %g5
        or %g5, %lo(s_40), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_puts
        nop
        add %g3, 8, %g3
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_putn
        nop
        add %g3, 8, %g3
        sethi %hh(s_4), %o0
        or %o0, %hm(s_4), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_4), %g5
        or %g5, %lo(s_4), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_puts
        nop
        add %g3, 8, %g3
        ldx [%g4 + -32], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_vt_name
        nop
        add %g3, 8, %g3
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_puts
        nop
        add %g3, 8, %g3
        ldx [%g4 + -32], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 2, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bge %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L262
        nop
        sethi %hh(s_41), %o0
        or %o0, %hm(s_41), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_41), %g5
        or %g5, %lo(s_41), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_puts
        nop
        add %g3, 8, %g3
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 8, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_putn
        nop
        add %g3, 8, %g3
        ldx [%g4 + -32], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 5, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L266
        nop
        ldx [%g4 + -32], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 10, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L266
        nop
        ldx [%g4 + -32], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 14, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne %xcc, . + 12
        nop
        mov 0, %o0
L266:
        cmp %o0, 0
        be %xcc, L264
        nop
        sethi %hh(s_42), %o0
        or %o0, %hm(s_42), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_42), %g5
        or %g5, %lo(s_42), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_puts
        nop
        add %g3, 8, %g3
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 16, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_putn
        nop
        add %g3, 8, %g3
L264:
L262:
        ldx [%g4 + -32], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 11, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L267
        nop
        sethi %hh(s_43), %o0
        or %o0, %hm(s_43), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_43), %g5
        or %g5, %lo(s_43), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_puts
        nop
        add %g3, 8, %g3
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 24, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_putn
        nop
        add %g3, 8, %g3
L267:
        call f_tm_nl
        nop
L260:
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + -16]
        ba %xcc, L259
        nop
L261:
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
f_puts:
        add %g3, -16, %g3
        mov %o7, %g1
        stx %g1, [%g3 + 8]
        stx %g4, [%g3 + 0]
        mov %g3, %g4
L269:
        ldx [%g4 + 16], %o0
        ldub [%o0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L270
        nop
        ldx [%g4 + 16], %o0
        ldub [%o0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f___putc
        nop
        add %g3, 8, %g3
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + 16]
        ba %xcc, L269
        nop
L270:
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
f_nl:
        add %g3, -16, %g3
        mov %o7, %g1
        stx %g1, [%g3 + 8]
        stx %g4, [%g3 + 0]
        mov %g3, %g4
        mov 13, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f___putc
        nop
        add %g3, 8, %g3
        mov 10, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f___putc
        nop
        add %g3, 8, %g3
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
f_say:
        add %g3, -16, %g3
        mov %o7, %g1
        stx %g1, [%g3 + 8]
        stx %g4, [%g3 + 0]
        mov %g3, %g4
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 8, %g3
        call f_nl
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
f_putn:
        add %g3, -16, %g3
        mov %o7, %g1
        stx %g1, [%g3 + 8]
        stx %g4, [%g3 + 0]
        mov %g3, %g4
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L271
        nop
        mov 45, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f___putc
        nop
        add %g3, 8, %g3
        ldx [%g4 + 16], %o0
        neg %o0
        stx %o0, [%g4 + 16]
L271:
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 10, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bge %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L273
        nop
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 10, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        sdivx %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_putn
        nop
        add %g3, 8, %g3
L273:
        mov 48, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 10, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        sdivx %o1, %o0, %g2
        mulx %g2, %o0, %g2
        sub %o1, %g2, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f___putc
        nop
        add %g3, 8, %g3
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
f_same:
        add %g3, -16, %g3
        mov %o7, %g1
        stx %g1, [%g3 + 8]
        stx %g4, [%g3 + 0]
        mov %g3, %g4
L275:
        ldx [%g4 + 24], %o0
        ldub [%o0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L277
        nop
        ldx [%g4 + 24], %o0
        ldub [%o0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + 16], %o0
        ldub [%o0], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
L277:
        cmp %o0, 0
        be %xcc, L276
        nop
        ldx [%g4 + 24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + 24]
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + 16]
        ba %xcc, L275
        nop
L276:
        ldx [%g4 + 24], %o0
        ldub [%o0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + 16], %o0
        ldub [%o0], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
f_length:
        add %g3, -16, %g3
        mov %o7, %g1
        stx %g1, [%g3 + 8]
        stx %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -8, %g3
        mov 0, %o0
        stx %o0, [%g4 + -8]
L278:
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -8], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldub [%o0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L279
        nop
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + -8]
        ba %xcc, L278
        nop
L279:
        ldx [%g4 + -8], %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
f_pad:
        add %g3, -16, %g3
        mov %o7, %g1
        stx %g1, [%g3 + 8]
        stx %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -16, %g3
        ldx [%g4 + 24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 8, %g3
        ldx [%g4 + 24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_length
        nop
        add %g3, 8, %g3
        stx %o0, [%g4 + -8]
        ldx [%g4 + 16], %o0
        stx %o0, [%g4 + -16]
L280:
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -16], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L282
        nop
        mov 32, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f___putc
        nop
        add %g3, 8, %g3
L281:
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + -8]
        ba %xcc, L280
        nop
L282:
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
f_put:
        add %g3, -16, %g3
        mov %o7, %g1
        stx %g1, [%g3 + 8]
        stx %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -8, %g3
        sethi %hh(g_COUNT), %g1
        or %g1, %hm(g_COUNT), %g1
        sllx %g1, 32, %g1
        sethi %lm(g_COUNT), %g5
        or %g5, %lo(g_COUNT), %g5
        or %g1, %g5, %g1
        ldx [%g1 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 16, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bge %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L283
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L283:
        sethi %hh(b_CAB), %o0
        or %o0, %hm(b_CAB), %o0
        sllx %o0, 32, %o0
        sethi %lm(b_CAB), %g5
        or %g5, %lo(b_CAB), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(g_COUNT), %g1
        or %g1, %hm(g_COUNT), %g1
        sllx %g1, 32, %g1
        sethi %lm(g_COUNT), %g5
        or %g5, %lo(g_COUNT), %g5
        or %g1, %g5, %g1
        ldx [%g1 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 5, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        mulx %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 8, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        mulx %o1, %o0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + -8]
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + 48], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        stx %o0, [%o1 + 0]
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 8, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + 40], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        stx %o0, [%o1 + 0]
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 16, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + 32], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        stx %o0, [%o1 + 0]
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 24, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + 24], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        stx %o0, [%o1 + 0]
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 32, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + 16], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        stx %o0, [%o1 + 0]
        sethi %hh(g_COUNT), %g1
        or %g1, %hm(g_COUNT), %g1
        sllx %g1, 32, %g1
        sethi %lm(g_COUNT), %g5
        or %g5, %lo(g_COUNT), %g5
        or %g1, %g5, %g1
        ldx [%g1 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        sethi %hh(g_COUNT), %g1
        or %g1, %hm(g_COUNT), %g1
        sllx %g1, 32, %g1
        sethi %lm(g_COUNT), %g5
        or %g5, %lo(g_COUNT), %g5
        or %g1, %g5, %g1
        stx %o0, [%g1 + 0]
        mov 1, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
f_find:
        add %g3, -16, %g3
        mov %o7, %g1
        stx %g1, [%g3 + 8]
        stx %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -24, %g3
        mov 0, %o0
        stx %o0, [%g4 + -8]
        sethi %hh(g_COUNT), %g1
        or %g1, %hm(g_COUNT), %g1
        sllx %g1, 32, %g1
        sethi %lm(g_COUNT), %g5
        or %g5, %lo(g_COUNT), %g5
        or %g1, %g5, %g1
        ldx [%g1 + 0], %o0
        stx %o0, [%g4 + -24]
L285:
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -24], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L287
        nop
        sethi %hh(b_CAB), %o0
        or %o0, %hm(b_CAB), %o0
        sllx %o0, 32, %o0
        sethi %lm(b_CAB), %g5
        or %g5, %lo(b_CAB), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 5, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        mulx %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 8, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        mulx %o1, %o0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + -16]
        ldx [%g4 + -16], %o0
        ldx [%o0 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_same
        nop
        add %g3, 16, %g3
        cmp %o0, 0
        be %xcc, L288
        nop
        ldx [%g4 + -16], %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L288:
L286:
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + -8]
        ba %xcc, L285
        nop
L287:
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
f_run:
        add %g3, -16, %g3
        mov %o7, %g1
        stx %g1, [%g3 + 8]
        stx %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -8, %g3
        ldx [%g4 + 24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 32, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        stx %o0, [%g4 + -8]
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L290
        nop
        ldx [%g4 + 24], %o0
        ldx [%o0 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 8, %g3
        sethi %hh(s_44), %o0
        or %o0, %hm(s_44), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_44), %g5
        or %g5, %lo(s_44), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 8, %g3
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L290:
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -8], %o0
        call %o0
        nop
        add %g3, 8, %g3
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
f_hello:
        add %g3, -16, %g3
        mov %o7, %g1
        stx %g1, [%g3 + 8]
        stx %g4, [%g3 + 0]
        mov %g3, %g4
        sethi %hh(s_45), %o0
        or %o0, %hm(s_45), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_45), %g5
        or %g5, %lo(s_45), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 8, %g3
        sethi %hh(s_0), %o0
        or %o0, %hm(s_0), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_0), %g5
        or %g5, %lo(s_0), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 8, %g3
        sethi %hh(s_22), %o0
        or %o0, %hm(s_22), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_22), %g5
        or %g5, %lo(s_22), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 8, %g3
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
f_primes:
        add %g3, -16, %g3
        mov %o7, %g1
        stx %g1, [%g3 + 8]
        stx %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -32, %g3
        sethi %hh(s_46), %o0
        or %o0, %hm(s_46), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_46), %g5
        or %g5, %lo(s_46), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 8, %g3
        mov 2, %o0
        stx %o0, [%g4 + -8]
        mov 100, %o0
        stx %o0, [%g4 + -32]
L292:
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -32], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L294
        nop
        mov 2, %o0
        stx %o0, [%g4 + -16]
        mov 1, %o0
        stx %o0, [%g4 + -24]
L295:
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -16], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        mulx %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -8], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        ble %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L296
        nop
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -16], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        sdivx %o1, %o0, %g2
        mulx %g2, %o0, %g2
        sub %o1, %g2, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L297
        nop
        mov 0, %o0
        stx %o0, [%g4 + -24]
        ba %xcc, L296
        nop
L297:
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + -16]
        ba %xcc, L295
        nop
L296:
        ldx [%g4 + -24], %o0
        cmp %o0, 0
        be %xcc, L299
        nop
        mov 32, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f___putc
        nop
        add %g3, 8, %g3
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_putn
        nop
        add %g3, 8, %g3
L299:
L293:
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + -8]
        ba %xcc, L292
        nop
L294:
        call f_nl
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
f_fib:
        add %g3, -16, %g3
        mov %o7, %g1
        stx %g1, [%g3 + 8]
        stx %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -40, %g3
        sethi %hh(s_47), %o0
        or %o0, %hm(s_47), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_47), %g5
        or %g5, %lo(s_47), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 8, %g3
        mov 0, %o0
        stx %o0, [%g4 + -8]
        mov 1, %o0
        stx %o0, [%g4 + -16]
        mov 0, %o0
        stx %o0, [%g4 + -24]
        mov 23, %o0
        stx %o0, [%g4 + -40]
L301:
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -40], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L303
        nop
        mov 32, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f___putc
        nop
        add %g3, 8, %g3
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_putn
        nop
        add %g3, 8, %g3
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -16], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + -32]
        ldx [%g4 + -16], %o0
        stx %o0, [%g4 + -8]
        ldx [%g4 + -32], %o0
        stx %o0, [%g4 + -16]
L302:
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + -24]
        ba %xcc, L301
        nop
L303:
        call f_nl
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
f_total:
        add %g3, -16, %g3
        mov %o7, %g1
        stx %g1, [%g3 + 8]
        stx %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -24, %g3
        mov 0, %o0
        stx %o0, [%g4 + -8]
        mov 1, %o0
        stx %o0, [%g4 + -16]
        mov 101, %o0
        stx %o0, [%g4 + -24]
L304:
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -24], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L306
        nop
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -16], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + -8]
L305:
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + -16]
        ba %xcc, L304
        nop
L306:
        sethi %hh(s_48), %o0
        or %o0, %hm(s_48), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_48), %g5
        or %g5, %lo(s_48), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 8, %g3
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_putn
        nop
        add %g3, 8, %g3
        call f_nl
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
f_move:
        add %g3, -16, %g3
        mov %o7, %g1
        stx %g1, [%g3 + 8]
        stx %g4, [%g3 + 0]
        mov %g3, %g4
        ldx [%g4 + 40], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L307
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L307:
        ldx [%g4 + 40], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        sub %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + 32], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + 24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_move
        nop
        add %g3, 32, %g3
        sethi %hh(g_MOVES), %g1
        or %g1, %hm(g_MOVES), %g1
        sllx %g1, 32, %g1
        sethi %lm(g_MOVES), %g5
        or %g5, %lo(g_MOVES), %g5
        or %g1, %g5, %g1
        ldx [%g1 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        sethi %hh(g_MOVES), %g1
        or %g1, %hm(g_MOVES), %g1
        sllx %g1, 32, %g1
        sethi %lm(g_MOVES), %g5
        or %g5, %lo(g_MOVES), %g5
        or %g1, %g5, %g1
        stx %o0, [%g1 + 0]
        ldx [%g4 + 40], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        sub %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + 24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + 32], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_move
        nop
        add %g3, 32, %g3
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
f_hanoi:
        add %g3, -16, %g3
        mov %o7, %g1
        stx %g1, [%g3 + 8]
        stx %g4, [%g3 + 0]
        mov %g3, %g4
        mov 0, %o0
        sethi %hh(g_MOVES), %g1
        or %g1, %hm(g_MOVES), %g1
        sllx %g1, 32, %g1
        sethi %lm(g_MOVES), %g5
        or %g5, %lo(g_MOVES), %g5
        or %g1, %g5, %g1
        stx %o0, [%g1 + 0]
        mov 10, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 3, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 2, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_move
        nop
        add %g3, 32, %g3
        sethi %hh(s_49), %o0
        or %o0, %hm(s_49), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_49), %g5
        or %g5, %lo(s_49), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 8, %g3
        sethi %hh(g_MOVES), %g1
        or %g1, %hm(g_MOVES), %g1
        sllx %g1, 32, %g1
        sethi %lm(g_MOVES), %g5
        or %g5, %lo(g_MOVES), %g5
        or %g1, %g5, %g1
        ldx [%g1 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_putn
        nop
        add %g3, 8, %g3
        sethi %hh(s_50), %o0
        or %o0, %hm(s_50), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_50), %g5
        or %g5, %lo(s_50), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 8, %g3
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
f_sort:
        add %g3, -16, %g3
        mov %o7, %g1
        stx %g1, [%g3 + 8]
        stx %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -56, %g3
        ldx [%g4 + 16], %o0
        ldub [%o0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L309
        nop
        sethi %hh(s_51), %o0
        or %o0, %hm(s_51), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_51), %g5
        or %g5, %lo(s_51), %g5
        or %o0, %g5, %o0
        stx %o0, [%g4 + 16]
L309:
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_length
        nop
        add %g3, 8, %g3
        stx %o0, [%g4 + -8]
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 31, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bg %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L311
        nop
        mov 31, %o0
        stx %o0, [%g4 + -8]
L311:
        mov 0, %o0
        stx %o0, [%g4 + -16]
        ldx [%g4 + -8], %o0
        stx %o0, [%g4 + -40]
L313:
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -40], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L315
        nop
        sethi %hh(b_WORK), %o0
        or %o0, %hm(b_WORK), %o0
        sllx %o0, 32, %o0
        sethi %lm(b_WORK), %g5
        or %g5, %lo(b_WORK), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -16], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -16], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldub [%o0], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        stb %o0, [%o1]
L314:
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + -16]
        ba %xcc, L313
        nop
L315:
        sethi %hh(b_WORK), %o0
        or %o0, %hm(b_WORK), %o0
        sllx %o0, 32, %o0
        sethi %lm(b_WORK), %g5
        or %g5, %lo(b_WORK), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -8], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        stb %o0, [%o1]
        mov 0, %o0
        stx %o0, [%g4 + -16]
        ldx [%g4 + -8], %o0
        stx %o0, [%g4 + -48]
L316:
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -48], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L318
        nop
        mov 0, %o0
        stx %o0, [%g4 + -24]
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        sub %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -16], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        sub %o1, %o0, %o0
        stx %o0, [%g4 + -56]
L319:
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -56], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L321
        nop
        sethi %hh(b_WORK), %o0
        or %o0, %hm(b_WORK), %o0
        sllx %o0, 32, %o0
        sethi %lm(b_WORK), %g5
        or %g5, %lo(b_WORK), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -24], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldub [%o0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(b_WORK), %o0
        or %o0, %hm(b_WORK), %o0
        sllx %o0, 32, %o0
        sethi %lm(b_WORK), %g5
        or %g5, %lo(b_WORK), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -24], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldub [%o0], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bg %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L322
        nop
        sethi %hh(b_WORK), %o0
        or %o0, %hm(b_WORK), %o0
        sllx %o0, 32, %o0
        sethi %lm(b_WORK), %g5
        or %g5, %lo(b_WORK), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -24], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldub [%o0], %o0
        stx %o0, [%g4 + -32]
        sethi %hh(b_WORK), %o0
        or %o0, %hm(b_WORK), %o0
        sllx %o0, 32, %o0
        sethi %lm(b_WORK), %g5
        or %g5, %lo(b_WORK), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -24], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(b_WORK), %o0
        or %o0, %hm(b_WORK), %o0
        sllx %o0, 32, %o0
        sethi %lm(b_WORK), %g5
        or %g5, %lo(b_WORK), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -24], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldub [%o0], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        stb %o0, [%o1]
        sethi %hh(b_WORK), %o0
        or %o0, %hm(b_WORK), %o0
        sllx %o0, 32, %o0
        sethi %lm(b_WORK), %g5
        or %g5, %lo(b_WORK), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -24], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -32], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        stb %o0, [%o1]
L322:
L320:
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + -24]
        ba %xcc, L319
        nop
L321:
L317:
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + -16]
        ba %xcc, L316
        nop
L318:
        sethi %hh(s_52), %o0
        or %o0, %hm(s_52), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_52), %g5
        or %g5, %lo(s_52), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 8, %g3
        sethi %hh(b_WORK), %o0
        or %o0, %hm(b_WORK), %o0
        sllx %o0, 32, %o0
        sethi %lm(b_WORK), %g5
        or %g5, %lo(b_WORK), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 8, %g3
        sethi %hh(s_53), %o0
        or %o0, %hm(s_53), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_53), %g5
        or %g5, %lo(s_53), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 8, %g3
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
f_bits:
        add %g3, -16, %g3
        mov %o7, %g1
        stx %g1, [%g3 + 8]
        stx %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -32, %g3
        mov 7, %o0
        stx %o0, [%g4 + -8]
        mov -6, %o0
        stx %o0, [%g4 + -16]
        mov 12, %o0
        stx %o0, [%g4 + -24]
        sethi %hi(0x7530), %o0
        or %o0, 0x130, %o0
        stx %o0, [%g4 + -32]
        sethi %hh(s_54), %o0
        or %o0, %hm(s_54), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_54), %g5
        or %g5, %lo(s_54), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 8, %g3
        mov 64, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_putn
        nop
        add %g3, 8, %g3
        sethi %hh(s_55), %o0
        or %o0, %hm(s_55), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_55), %g5
        or %g5, %lo(s_55), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 8, %g3
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -16], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        mulx %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_putn
        nop
        add %g3, 8, %g3
        sethi %hh(s_56), %o0
        or %o0, %hm(s_56), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_56), %g5
        or %g5, %lo(s_56), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 8, %g3
        mov 1, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -24], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        sllx %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_putn
        nop
        add %g3, 8, %g3
        sethi %hh(s_57), %o0
        or %o0, %hm(s_57), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_57), %g5
        or %g5, %lo(s_57), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 8, %g3
        ldx [%g4 + -32], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 9, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        sub %o1, %o0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        srax %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_putn
        nop
        add %g3, 8, %g3
        sethi %hh(s_58), %o0
        or %o0, %hm(s_58), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_58), %g5
        or %g5, %lo(s_58), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 8, %g3
        ldx [%g4 + -32], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -8], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        sdivx %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_putn
        nop
        add %g3, 8, %g3
        sethi %hh(s_59), %o0
        or %o0, %hm(s_59), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_59), %g5
        or %g5, %lo(s_59), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 8, %g3
        ldx [%g4 + -32], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -8], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        sdivx %o1, %o0, %g2
        mulx %g2, %o0, %g2
        sub %o1, %g2, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_putn
        nop
        add %g3, 8, %g3
        sethi %hh(s_60), %o0
        or %o0, %hm(s_60), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_60), %g5
        or %g5, %lo(s_60), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 8, %g3
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -8], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        xor %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_putn
        nop
        add %g3, 8, %g3
        sethi %hh(s_61), %o0
        or %o0, %hm(s_61), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_61), %g5
        or %g5, %lo(s_61), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 8, %g3
        ldx [%g4 + -24], %o0
        not %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_putn
        nop
        add %g3, 8, %g3
        sethi %hh(s_22), %o0
        or %o0, %hm(s_22), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_22), %g5
        or %g5, %lo(s_22), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 8, %g3
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
f_echo:
        add %g3, -16, %g3
        mov %o7, %g1
        stx %g1, [%g3 + 8]
        stx %g4, [%g3 + 0]
        mov %g3, %g4
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 8, %g3
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
f_room:
        add %g3, -16, %g3
        mov %o7, %g1
        stx %g1, [%g3 + 8]
        stx %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -16, %g3
        sethi %hh(g_TM_BYTES), %g1
        or %g1, %hm(g_TM_BYTES), %g1
        sllx %g1, 32, %g1
        sethi %lm(g_TM_BYTES), %g5
        or %g5, %lo(g_TM_BYTES), %g5
        or %g1, %g5, %g1
        ldx [%g1 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L324
        nop
        sethi %hh(s_62), %o0
        or %o0, %hm(s_62), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_62), %g5
        or %g5, %lo(s_62), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 8, %g3
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L324:
        call f_tm_largest
        nop
        stx %o0, [%g4 + -8]
        mov 0, %o0
        stx %o0, [%g4 + -16]
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L326
        nop
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_holds
        nop
        add %g3, 8, %g3
        stx %o0, [%g4 + -16]
        sethi %hh(g_OWNER), %g1
        or %g1, %hm(g_OWNER), %g1
        sllx %g1, 32, %g1
        sethi %lm(g_OWNER), %g5
        or %g5, %lo(g_OWNER), %g5
        or %g1, %g5, %g1
        ldx [%g1 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_may
        nop
        add %g3, 8, %g3
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -16], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L328
        nop
        sethi %hh(g_OWNER), %g1
        or %g1, %hm(g_OWNER), %g1
        sllx %g1, 32, %g1
        sethi %lm(g_OWNER), %g5
        or %g5, %lo(g_OWNER), %g5
        or %g1, %g5, %g1
        ldx [%g1 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_may
        nop
        add %g3, 8, %g3
        stx %o0, [%g4 + -16]
L328:
L326:
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 64, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L330
        nop
        sethi %hh(s_63), %o0
        or %o0, %hm(s_63), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_63), %g5
        or %g5, %lo(s_63), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 8, %g3
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L330:
        sethi %hh(s_64), %o0
        or %o0, %hm(s_64), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_64), %g5
        or %g5, %lo(s_64), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 8, %g3
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_inside
        nop
        add %g3, 8, %g3
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_putn
        nop
        add %g3, 8, %g3
        sethi %hh(s_65), %o0
        or %o0, %hm(s_65), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_65), %g5
        or %g5, %lo(s_65), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 8, %g3
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_putn
        nop
        add %g3, 8, %g3
        sethi %hh(s_66), %o0
        or %o0, %hm(s_66), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_66), %g5
        or %g5, %lo(s_66), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 8, %g3
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
f_hexin:
        add %g3, -16, %g3
        mov %o7, %g1
        stx %g1, [%g3 + 8]
        stx %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -32, %g3
        mov 0, %o0
        stx %o0, [%g4 + -8]
        mov 0, %o0
        stx %o0, [%g4 + -16]
L332:
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 2, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L333
        nop
        call f___getc
        nop
        stx %o0, [%g4 + -24]
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L334
        nop
        ba %xcc, L332
        nop
L334:
        mov -1, %o0
        stx %o0, [%g4 + -32]
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 48, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bge %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L338
        nop
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 57, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        ble %xcc, . + 12
        nop
        mov 0, %o0
L338:
        cmp %o0, 0
        be %xcc, L336
        nop
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 48, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        sub %o1, %o0, %o0
        stx %o0, [%g4 + -32]
        ba %xcc, L337
        nop
L336:
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 97, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bge %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L341
        nop
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 102, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        ble %xcc, . + 12
        nop
        mov 0, %o0
L341:
        cmp %o0, 0
        be %xcc, L339
        nop
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 87, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        sub %o1, %o0, %o0
        stx %o0, [%g4 + -32]
        ba %xcc, L340
        nop
L339:
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 65, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bge %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L344
        nop
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 70, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        ble %xcc, . + 12
        nop
        mov 0, %o0
L344:
        cmp %o0, 0
        be %xcc, L342
        nop
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 55, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        sub %o1, %o0, %o0
        stx %o0, [%g4 + -32]
        ba %xcc, L343
        nop
L342:
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 46, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L345
        nop
        mov -1, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L345:
L343:
L340:
L337:
        ldx [%g4 + -32], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bge %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L347
        nop
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 16, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        mulx %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -32], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + -8]
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + -16]
L347:
        ba %xcc, L332
        nop
L333:
        ldx [%g4 + -8], %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
f_load:
        add %g3, -16, %g3
        mov %o7, %g1
        stx %g1, [%g3 + 8]
        stx %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -72, %g3
        sethi %hh(g_TM_BYTES), %g1
        or %g1, %hm(g_TM_BYTES), %g1
        sllx %g1, 32, %g1
        sethi %lm(g_TM_BYTES), %g5
        or %g5, %lo(g_TM_BYTES), %g5
        or %g1, %g5, %g1
        ldx [%g1 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L349
        nop
        call f_room
        nop
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L349:
        mov 72, %o0
        stx %o0, [%g4 + -8]
        sethi %hh(s_67), %o0
        or %o0, %hm(s_67), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_67), %g5
        or %g5, %lo(s_67), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 8, %g3
        mov 0, %o0
        stx %o0, [%g4 + -16]
L351:
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -8], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L352
        nop
        call f_hexin
        nop
        stx %o0, [%g4 + -56]
        ldx [%g4 + -56], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L353
        nop
        sethi %hh(s_68), %o0
        or %o0, %hm(s_68), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_68), %g5
        or %g5, %lo(s_68), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 8, %g3
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L353:
        sethi %hh(b_HEADBUF), %o0
        or %o0, %hm(b_HEADBUF), %o0
        sllx %o0, 32, %o0
        sethi %lm(b_HEADBUF), %g5
        or %g5, %lo(b_HEADBUF), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -16], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -56], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        stb %o0, [%o1]
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + -16]
        ba %xcc, L351
        nop
L352:
        sethi %hh(b_HEADBUF), %o0
        or %o0, %hm(b_HEADBUF), %o0
        sllx %o0, 32, %o0
        sethi %lm(b_HEADBUF), %g5
        or %g5, %lo(b_HEADBUF), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 8, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 8, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        stx %o0, [%g4 + -24]
        sethi %hh(b_HEADBUF), %o0
        or %o0, %hm(b_HEADBUF), %o0
        sllx %o0, 32, %o0
        sethi %lm(b_HEADBUF), %g5
        or %g5, %lo(b_HEADBUF), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 8, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 16, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        stx %o0, [%g4 + -32]
        sethi %hh(b_HEADBUF), %o0
        or %o0, %hm(b_HEADBUF), %o0
        sllx %o0, 32, %o0
        sethi %lm(b_HEADBUF), %g5
        or %g5, %lo(b_HEADBUF), %g5
        or %o0, %g5, %o0
        ldub [%o0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 79, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L355
        nop
        sethi %hh(b_HEADBUF), %o0
        or %o0, %hm(b_HEADBUF), %o0
        sllx %o0, 32, %o0
        sethi %lm(b_HEADBUF), %g5
        or %g5, %lo(b_HEADBUF), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldub [%o0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 77, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L355
        nop
        sethi %hh(b_HEADBUF), %o0
        or %o0, %hm(b_HEADBUF), %o0
        sllx %o0, 32, %o0
        sethi %lm(b_HEADBUF), %g5
        or %g5, %lo(b_HEADBUF), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 2, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldub [%o0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 83, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L355
        nop
        sethi %hh(b_HEADBUF), %o0
        or %o0, %hm(b_HEADBUF), %o0
        sllx %o0, 32, %o0
        sethi %lm(b_HEADBUF), %g5
        or %g5, %lo(b_HEADBUF), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 3, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldub [%o0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 65, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
L355:
        stx %o0, [%g4 + -40]
        ldx [%g4 + -40], %o0
        cmp %o0, 0
        be %xcc, L356
        nop
        sethi %hh(b_HEADBUF), %o0
        or %o0, %hm(b_HEADBUF), %o0
        sllx %o0, 32, %o0
        sethi %lm(b_HEADBUF), %g5
        or %g5, %lo(b_HEADBUF), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 4, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldub [%o0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 8, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L356
        nop
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -8], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bge %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L356
        nop
        ldx [%g4 + -32], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -24], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bge %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L356
        nop
        sethi %hh(g_COUNT), %g1
        or %g1, %hm(g_COUNT), %g1
        sllx %g1, 32, %g1
        sethi %lm(g_COUNT), %g5
        or %g5, %lo(g_COUNT), %g5
        or %g1, %g5, %g1
        ldx [%g1 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 16, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl %xcc, . + 12
        nop
        mov 0, %o0
L356:
        stx %o0, [%g4 + -40]
        mov 0, %o0
        stx %o0, [%g4 + -48]
        ldx [%g4 + -40], %o0
        cmp %o0, 0
        be %xcc, L357
        nop
        sethi %hh(g_OWNER), %g1
        or %g1, %hm(g_OWNER), %g1
        sllx %g1, 32, %g1
        sethi %lm(g_OWNER), %g5
        or %g5, %lo(g_OWNER), %g5
        or %g1, %g5, %g1
        ldx [%g1 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -32], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 4, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(b_HEADBUF), %o0
        or %o0, %hm(b_HEADBUF), %o0
        sllx %o0, 32, %o0
        sethi %lm(b_HEADBUF), %g5
        or %g5, %lo(b_HEADBUF), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 8, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_give
        nop
        add %g3, 40, %g3
        stx %o0, [%g4 + -48]
L357:
        ldx [%g4 + -48], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L359
        nop
        mov 0, %o0
        stx %o0, [%g4 + -64]
        ldx [%g4 + -8], %o0
        stx %o0, [%g4 + -72]
L361:
        ldx [%g4 + -64], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -72], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L363
        nop
        ldx [%g4 + -48], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -64], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(b_HEADBUF), %o0
        or %o0, %hm(b_HEADBUF), %o0
        sllx %o0, 32, %o0
        sethi %lm(b_HEADBUF), %g5
        or %g5, %lo(b_HEADBUF), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -64], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldub [%o0], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        stb %o0, [%o1]
L362:
        ldx [%g4 + -64], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + -64]
        ba %xcc, L361
        nop
L363:
L359:
L364:
        call f_hexin
        nop
        stx %o0, [%g4 + -56]
        ldx [%g4 + -56], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L366
        nop
        ba %xcc, L365
        nop
L366:
        ldx [%g4 + -48], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L370
        nop
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -24], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl %xcc, . + 12
        nop
        mov 0, %o0
L370:
        cmp %o0, 0
        be %xcc, L368
        nop
        ldx [%g4 + -48], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -16], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -56], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        stb %o0, [%o1]
L368:
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + -16]
        ba %xcc, L364
        nop
L365:
        ldx [%g4 + -48], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        bne %xcc, L373
        nop
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -24], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne %xcc, . + 12
        nop
        mov 0, %o0
L373:
        cmp %o0, 0
        be %xcc, L371
        nop
        ldx [%g4 + -48], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L374
        nop
        ldx [%g4 + -48], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_take
        nop
        add %g3, 8, %g3
L374:
        sethi %hh(s_69), %o0
        or %o0, %hm(s_69), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_69), %g5
        or %g5, %lo(s_69), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 8, %g3
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L371:
        ldx [%g4 + -48], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_lock
        nop
        add %g3, 8, %g3
        ldx [%g4 + -48], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 8, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 32, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -48], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 8, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 40, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -48], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 8, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 48, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -48], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 8, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 56, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -48], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 8, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 24, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_put
        nop
        add %g3, 40, %g3
        sethi %hh(g_OWNER), %g1
        or %g1, %hm(g_OWNER), %g1
        sllx %g1, 32, %g1
        sethi %lm(g_OWNER), %g5
        or %g5, %lo(g_OWNER), %g5
        or %g1, %g5, %g1
        ldx [%g1 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        sethi %hh(g_OWNER), %g1
        or %g1, %hm(g_OWNER), %g1
        sllx %g1, 32, %g1
        sethi %lm(g_OWNER), %g5
        or %g5, %lo(g_OWNER), %g5
        or %g1, %g5, %g1
        stx %o0, [%g1 + 0]
        sethi %hh(s_70), %o0
        or %o0, %hm(s_70), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_70), %g5
        or %g5, %lo(s_70), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 8, %g3
        ldx [%g4 + -48], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 8, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 32, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 8, %g3
        sethi %hh(s_71), %o0
        or %o0, %hm(s_71), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_71), %g5
        or %g5, %lo(s_71), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 8, %g3
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_putn
        nop
        add %g3, 8, %g3
        sethi %hh(s_72), %o0
        or %o0, %hm(s_72), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_72), %g5
        or %g5, %lo(s_72), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 8, %g3
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
f_drop:
        add %g3, -16, %g3
        mov %o7, %g1
        stx %g1, [%g3 + 8]
        stx %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -40, %g3
        ldx [%g4 + 16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_find
        nop
        add %g3, 8, %g3
        stx %o0, [%g4 + -8]
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L376
        nop
        sethi %hh(s_73), %o0
        or %o0, %hm(s_73), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_73), %g5
        or %g5, %lo(s_73), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 8, %g3
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L376:
        mov 0, %o0
        stx %o0, [%g4 + -16]
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 32, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L378
        nop
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 32, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_whose
        nop
        add %g3, 8, %g3
        stx %o0, [%g4 + -16]
L378:
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 2, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L380
        nop
        sethi %hh(s_74), %o0
        or %o0, %hm(s_74), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_74), %g5
        or %g5, %lo(s_74), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 8, %g3
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L380:
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_leave
        nop
        add %g3, 8, %g3
        sethi %hh(b_CAB), %o0
        or %o0, %hm(b_CAB), %o0
        sllx %o0, 32, %o0
        sethi %lm(b_CAB), %g5
        or %g5, %lo(b_CAB), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(g_COUNT), %g1
        or %g1, %hm(g_COUNT), %g1
        sllx %g1, 32, %g1
        sethi %lm(g_COUNT), %g5
        or %g5, %lo(g_COUNT), %g5
        or %g1, %g5, %g1
        ldx [%g1 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        sub %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 5, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        mulx %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 8, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        mulx %o1, %o0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + -24]
L382:
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -24], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L383
        nop
        mov 0, %o0
        stx %o0, [%g4 + -32]
        mov 5, %o0
        stx %o0, [%g4 + -40]
L384:
        ldx [%g4 + -32], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -40], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L386
        nop
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -32], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 8, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        mulx %o1, %o0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -32], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 8, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        mulx %o1, %o0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        stx %o0, [%o1 + 0]
L385:
        ldx [%g4 + -32], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + -32]
        ba %xcc, L384
        nop
L386:
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 40, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + -8]
        ba %xcc, L382
        nop
L383:
        sethi %hh(g_COUNT), %g1
        or %g1, %hm(g_COUNT), %g1
        sllx %g1, 32, %g1
        sethi %lm(g_COUNT), %g5
        or %g5, %lo(g_COUNT), %g5
        or %g1, %g5, %g1
        ldx [%g1 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        sub %o1, %o0, %o0
        sethi %hh(g_COUNT), %g1
        or %g1, %hm(g_COUNT), %g1
        sllx %g1, 32, %g1
        sethi %lm(g_COUNT), %g5
        or %g5, %lo(g_COUNT), %g5
        or %g1, %g5, %g1
        stx %o0, [%g1 + 0]
        sethi %hh(s_75), %o0
        or %o0, %hm(s_75), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_75), %g5
        or %g5, %lo(s_75), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 8, %g3
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
f_trial:
        add %g3, -16, %g3
        mov %o7, %g1
        stx %g1, [%g3 + 8]
        stx %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -48, %g3
        sethi %hh(g_TM_BYTES), %g1
        or %g1, %hm(g_TM_BYTES), %g1
        sllx %g1, 32, %g1
        sethi %lm(g_TM_BYTES), %g5
        or %g5, %lo(g_TM_BYTES), %g5
        or %g1, %g5, %g1
        ldx [%g1 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L387
        nop
        sethi %hh(s_76), %o0
        or %o0, %hm(s_76), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_76), %g5
        or %g5, %lo(s_76), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 8, %g3
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L387:
        mov 7, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 100, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 2, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_give
        nop
        add %g3, 40, %g3
        stx %o0, [%g4 + -8]
        mov 7, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1000, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 2, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 2, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_give
        nop
        add %g3, 40, %g3
        stx %o0, [%g4 + -16]
        mov 8, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 64, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 2, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 3, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_give
        nop
        add %g3, 40, %g3
        stx %o0, [%g4 + -24]
        sethi %hh(s_77), %o0
        or %o0, %hm(s_77), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_77), %g5
        or %g5, %lo(s_77), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 8, %g3
        call f_tm_list
        nop
        sethi %hh(s_78), %o0
        or %o0, %hm(s_78), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_78), %g5
        or %g5, %lo(s_78), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 8, %g3
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 10, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_whose
        nop
        add %g3, 8, %g3
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_putn
        nop
        add %g3, 8, %g3
        sethi %hh(s_79), %o0
        or %o0, %hm(s_79), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_79), %g5
        or %g5, %lo(s_79), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 8, %g3
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 9, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_hand
        nop
        add %g3, 16, %g3
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_whose
        nop
        add %g3, 8, %g3
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_putn
        nop
        add %g3, 8, %g3
        sethi %hh(s_80), %o0
        or %o0, %hm(s_80), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_80), %g5
        or %g5, %lo(s_80), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 8, %g3
        sethi %hh(s_81), %o0
        or %o0, %hm(s_81), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_81), %g5
        or %g5, %lo(s_81), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 8, %g3
        mov 7, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_free
        nop
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 2, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 3, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_give
        nop
        add %g3, 40, %g3
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L389
        nop
        sethi %hh(s_82), %o0
        or %o0, %hm(s_82), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_82), %g5
        or %g5, %lo(s_82), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 8, %g3
        ba %xcc, L390
        nop
L389:
        sethi %hh(s_83), %o0
        or %o0, %hm(s_83), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_83), %g5
        or %g5, %lo(s_83), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 8, %g3
L390:
        sethi %hh(s_84), %o0
        or %o0, %hm(s_84), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_84), %g5
        or %g5, %lo(s_84), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 8, %g3
        mov 7, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_end_call
        nop
        add %g3, 8, %g3
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_putn
        nop
        add %g3, 8, %g3
        sethi %hh(s_85), %o0
        or %o0, %hm(s_85), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_85), %g5
        or %g5, %lo(s_85), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 8, %g3
        sethi %hh(s_86), %o0
        or %o0, %hm(s_86), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_86), %g5
        or %g5, %lo(s_86), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 8, %g3
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_find
        nop
        add %g3, 8, %g3
        stx %o0, [%g4 + -32]
        ldx [%g4 + -32], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -32], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 8, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 8, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        sub %o1, %o0, %o0
        stx %o0, [%g4 + -40]
        call f_tm_largest
        nop
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_inside
        nop
        add %g3, 8, %g3
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 40, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + -48]
        ldx [%g4 + -40], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        stx %o0, [%o1 + 0]
        ldx [%g4 + -48], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        stb %o0, [%o1]
        call f_tm_check
        nop
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_putn
        nop
        add %g3, 8, %g3
        sethi %hh(s_87), %o0
        or %o0, %hm(s_87), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_87), %g5
        or %g5, %lo(s_87), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 8, %g3
        ldx [%g4 + -40], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hi(0x5d4e), %o0
        or %o0, 0x14e, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        stx %o0, [%o1 + 0]
        ldx [%g4 + -48], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 229, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        stb %o0, [%o1]
        mov 7, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_leave
        nop
        add %g3, 8, %g3
        mov 9, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_leave
        nop
        add %g3, 8, %g3
        sethi %hh(s_88), %o0
        or %o0, %hm(s_88), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_88), %g5
        or %g5, %lo(s_88), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 8, %g3
        call f_tm_check
        nop
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_putn
        nop
        add %g3, 8, %g3
        sethi %hh(s_89), %o0
        or %o0, %hm(s_89), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_89), %g5
        or %g5, %lo(s_89), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 8, %g3
        call f_tm_list
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
f_circuits:
        add %g3, -16, %g3
        mov %o7, %g1
        stx %g1, [%g3 + 8]
        stx %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -88, %g3
        sethi %hh(g_TM_BYTES), %g1
        or %g1, %hm(g_TM_BYTES), %g1
        sllx %g1, 32, %g1
        sethi %lm(g_TM_BYTES), %g5
        or %g5, %lo(g_TM_BYTES), %g5
        or %g1, %g5, %g1
        ldx [%g1 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L391
        nop
        sethi %hh(s_90), %o0
        or %o0, %hm(s_90), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_90), %g5
        or %g5, %lo(s_90), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 8, %g3
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L391:
        sethi %hh(s_91), %o0
        or %o0, %hm(s_91), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_91), %g5
        or %g5, %lo(s_91), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 8, %g3
        mov 7, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 8, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_vt_new
        nop
        add %g3, 16, %g3
        stx %o0, [%g4 + -8]
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_vt_set
        nop
        add %g3, 40, %g3
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_vt_set
        nop
        add %g3, 40, %g3
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 2, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_vt_set
        nop
        add %g3, 40, %g3
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 3, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 4, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_vt_set
        nop
        add %g3, 40, %g3
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 4, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 4, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 3, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 2, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_vt_set
        nop
        add %g3, 40, %g3
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 2, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_vt_set
        nop
        add %g3, 40, %g3
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 6, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 2, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 3, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 2, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_vt_set
        nop
        add %g3, 40, %g3
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 7, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 3, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 6, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_vt_set
        nop
        add %g3, 40, %g3
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_vt_put
        nop
        add %g3, 24, %g3
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_vt_put
        nop
        add %g3, 24, %g3
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 2, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_vt_put
        nop
        add %g3, 24, %g3
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_vt_run
        nop
        add %g3, 16, %g3
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_vt_list
        nop
        add %g3, 8, %g3
        sethi %hh(s_92), %o0
        or %o0, %hm(s_92), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_92), %g5
        or %g5, %lo(s_92), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 8, %g3
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 4, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_vt_get
        nop
        add %g3, 16, %g3
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_putn
        nop
        add %g3, 8, %g3
        sethi %hh(s_93), %o0
        or %o0, %hm(s_93), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_93), %g5
        or %g5, %lo(s_93), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 8, %g3
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 7, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_vt_get
        nop
        add %g3, 16, %g3
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_putn
        nop
        add %g3, 8, %g3
        sethi %hh(s_22), %o0
        or %o0, %hm(s_22), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_22), %g5
        or %g5, %lo(s_22), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 8, %g3
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 12, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_vt_put
        nop
        add %g3, 24, %g3
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 10, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_vt_put
        nop
        add %g3, 24, %g3
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 2, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_vt_put
        nop
        add %g3, 24, %g3
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_vt_run
        nop
        add %g3, 16, %g3
        sethi %hh(s_94), %o0
        or %o0, %hm(s_94), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_94), %g5
        or %g5, %lo(s_94), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 8, %g3
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 4, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_vt_get
        nop
        add %g3, 16, %g3
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_putn
        nop
        add %g3, 8, %g3
        sethi %hh(s_95), %o0
        or %o0, %hm(s_95), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_95), %g5
        or %g5, %lo(s_95), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 8, %g3
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 7, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_vt_get
        nop
        add %g3, 16, %g3
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_putn
        nop
        add %g3, 8, %g3
        sethi %hh(s_22), %o0
        or %o0, %hm(s_22), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_22), %g5
        or %g5, %lo(s_22), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 8, %g3
        mov 7, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 3, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_vt_new
        nop
        add %g3, 16, %g3
        stx %o0, [%g4 + -16]
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 3, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_vt_put
        nop
        add %g3, 24, %g3
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 10, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 2, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_vt_set
        nop
        add %g3, 40, %g3
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 2, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 6, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_vt_set
        nop
        add %g3, 40, %g3
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 10, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_vt_run
        nop
        add %g3, 16, %g3
        sethi %hh(s_96), %o0
        or %o0, %hm(s_96), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_96), %g5
        or %g5, %lo(s_96), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 8, %g3
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_vt_get
        nop
        add %g3, 16, %g3
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_putn
        nop
        add %g3, 8, %g3
        sethi %hh(s_22), %o0
        or %o0, %hm(s_22), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_22), %g5
        or %g5, %lo(s_22), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 8, %g3
        mov 7, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 64, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 2, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 3, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_give
        nop
        add %g3, 40, %g3
        stx %o0, [%g4 + -24]
        mov 7, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 64, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 2, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 3, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_give
        nop
        add %g3, 40, %g3
        stx %o0, [%g4 + -32]
        mov 7, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 64, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 2, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 3, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_give
        nop
        add %g3, 40, %g3
        stx %o0, [%g4 + -40]
        mov 0, %o0
        stx %o0, [%g4 + -48]
        mov 8, %o0
        stx %o0, [%g4 + -80]
L393:
        ldx [%g4 + -48], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -80], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L395
        nop
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -48], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 8, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        mulx %o1, %o0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -48], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 5, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        mulx %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        stx %o0, [%o1 + 0]
        ldx [%g4 + -32], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -48], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 8, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        mulx %o1, %o0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 255, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -48], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        sub %o1, %o0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        stx %o0, [%o1 + 0]
L394:
        ldx [%g4 + -48], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + -48]
        ba %xcc, L393
        nop
L395:
        mov 7, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 3, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_vt_new
        nop
        add %g3, 16, %g3
        stx %o0, [%g4 + -56]
        ldx [%g4 + -56], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_vt_put
        nop
        add %g3, 24, %g3
        ldx [%g4 + -56], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -32], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_vt_put
        nop
        add %g3, 24, %g3
        ldx [%g4 + -56], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 2, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 13, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_vt_set
        nop
        add %g3, 40, %g3
        ldx [%g4 + -56], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 2, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -40], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_vt_put
        nop
        add %g3, 24, %g3
        ldx [%g4 + -56], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_vt_run
        nop
        add %g3, 16, %g3
        mov 0, %o0
        stx %o0, [%g4 + -64]
        mov 0, %o0
        stx %o0, [%g4 + -48]
        mov 8, %o0
        stx %o0, [%g4 + -88]
L396:
        ldx [%g4 + -48], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -88], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L398
        nop
        ldx [%g4 + -40], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -48], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 8, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        mulx %o1, %o0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -48], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 8, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        mulx %o1, %o0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -32], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -48], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 8, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        mulx %o1, %o0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        xor %o1, %o0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L399
        nop
        ldx [%g4 + -64], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + -64]
L399:
L397:
        ldx [%g4 + -48], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + -48]
        ba %xcc, L396
        nop
L398:
        sethi %hh(s_97), %o0
        or %o0, %hm(s_97), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_97), %g5
        or %g5, %lo(s_97), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 8, %g3
        ldx [%g4 + -64], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_putn
        nop
        add %g3, 8, %g3
        sethi %hh(s_98), %o0
        or %o0, %hm(s_98), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_98), %g5
        or %g5, %lo(s_98), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 8, %g3
        ldx [%g4 + -40], %o0
        ldx [%o0 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_putn
        nop
        add %g3, 8, %g3
        sethi %hh(s_99), %o0
        or %o0, %hm(s_99), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_99), %g5
        or %g5, %lo(s_99), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 8, %g3
        ldx [%g4 + -40], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 56, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_putn
        nop
        add %g3, 8, %g3
        sethi %hh(s_22), %o0
        or %o0, %hm(s_22), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_22), %g5
        or %g5, %lo(s_22), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 8, %g3
        sethi %hh(s_100), %o0
        or %o0, %hm(s_100), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_100), %g5
        or %g5, %lo(s_100), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 8, %g3
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 3, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 4, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 9, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_vt_set
        nop
        add %g3, 40, %g3
        sethi %hh(s_101), %o0
        or %o0, %hm(s_101), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_101), %g5
        or %g5, %lo(s_101), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 8, %g3
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_vt_run
        nop
        add %g3, 16, %g3
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L401
        nop
        sethi %hh(s_102), %o0
        or %o0, %hm(s_102), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_102), %g5
        or %g5, %lo(s_102), %g5
        or %o0, %g5, %o0
        ba %xcc, L402
        nop
L401:
        sethi %hh(s_103), %o0
        or %o0, %hm(s_103), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_103), %g5
        or %g5, %lo(s_103), %g5
        or %o0, %g5, %o0
L402:
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 8, %g3
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 3, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 4, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 6, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_vt_set
        nop
        add %g3, 40, %g3
        sethi %hh(s_104), %o0
        or %o0, %hm(s_104), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_104), %g5
        or %g5, %lo(s_104), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 8, %g3
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_vt_run
        nop
        add %g3, 16, %g3
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L403
        nop
        sethi %hh(s_102), %o0
        or %o0, %hm(s_102), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_102), %g5
        or %g5, %lo(s_102), %g5
        or %o0, %g5, %o0
        ba %xcc, L404
        nop
L403:
        sethi %hh(s_103), %o0
        or %o0, %hm(s_103), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_103), %g5
        or %g5, %lo(s_103), %g5
        or %o0, %g5, %o0
L404:
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 8, %g3
        mov 8, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 64, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 2, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 3, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_give
        nop
        add %g3, 40, %g3
        stx %o0, [%g4 + -72]
        ldx [%g4 + -56], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -72], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_vt_put
        nop
        add %g3, 24, %g3
        sethi %hh(s_105), %o0
        or %o0, %hm(s_105), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_105), %g5
        or %g5, %lo(s_105), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 8, %g3
        ldx [%g4 + -56], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_vt_run
        nop
        add %g3, 16, %g3
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L405
        nop
        sethi %hh(s_102), %o0
        or %o0, %hm(s_102), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_102), %g5
        or %g5, %lo(s_102), %g5
        or %o0, %g5, %o0
        ba %xcc, L406
        nop
L405:
        sethi %hh(s_103), %o0
        or %o0, %hm(s_103), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_103), %g5
        or %g5, %lo(s_103), %g5
        or %o0, %g5, %o0
L406:
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 8, %g3
        mov 7, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_leave
        nop
        add %g3, 8, %g3
        mov 8, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_leave
        nop
        add %g3, 8, %g3
        sethi %hh(s_106), %o0
        or %o0, %hm(s_106), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_106), %g5
        or %g5, %lo(s_106), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 8, %g3
        call f_tm_check
        nop
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_putn
        nop
        add %g3, 8, %g3
        sethi %hh(s_107), %o0
        or %o0, %hm(s_107), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_107), %g5
        or %g5, %lo(s_107), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 8, %g3
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
f_listing:
        add %g3, -16, %g3
        mov %o7, %g1
        stx %g1, [%g3 + 8]
        stx %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -24, %g3
        mov 0, %o0
        stx %o0, [%g4 + -8]
        sethi %hh(g_COUNT), %g1
        or %g1, %hm(g_COUNT), %g1
        sllx %g1, 32, %g1
        sethi %lm(g_COUNT), %g5
        or %g5, %lo(g_COUNT), %g5
        or %g1, %g5, %g1
        ldx [%g1 + 0], %o0
        stx %o0, [%g4 + -24]
L407:
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -24], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L409
        nop
        sethi %hh(b_CAB), %o0
        or %o0, %hm(b_CAB), %o0
        sllx %o0, 32, %o0
        sethi %lm(b_CAB), %g5
        or %g5, %lo(b_CAB), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 5, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        mulx %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 8, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        mulx %o1, %o0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + -16]
        sethi %hh(s_40), %o0
        or %o0, %hm(s_40), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_40), %g5
        or %g5, %lo(s_40), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 8, %g3
        ldx [%g4 + -16], %o0
        ldx [%o0 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 10, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_pad
        nop
        add %g3, 16, %g3
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 8, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 6, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_pad
        nop
        add %g3, 16, %g3
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 16, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 8, %g3
L408:
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + -8]
        ba %xcc, L407
        nop
L409:
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
f_selftest:
        add %g3, -16, %g3
        mov %o7, %g1
        stx %g1, [%g3 + 8]
        stx %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -24, %g3
        sethi %hh(s_108), %o0
        or %o0, %hm(s_108), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_108), %g5
        or %g5, %lo(s_108), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 8, %g3
        mov 0, %o0
        stx %o0, [%g4 + -8]
        sethi %hh(g_COUNT), %g1
        or %g1, %hm(g_COUNT), %g1
        sllx %g1, 32, %g1
        sethi %lm(g_COUNT), %g5
        or %g5, %lo(g_COUNT), %g5
        or %g1, %g5, %g1
        ldx [%g1 + 0], %o0
        stx %o0, [%g4 + -24]
L410:
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -24], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L412
        nop
        sethi %hh(b_CAB), %o0
        or %o0, %hm(b_CAB), %o0
        sllx %o0, 32, %o0
        sethi %lm(b_CAB), %g5
        or %g5, %lo(b_CAB), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 5, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        mulx %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 8, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        mulx %o1, %o0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + -16]
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 32, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L415
        nop
        ldx [%g4 + -16], %o0
        ldx [%o0 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(s_109), %o0
        or %o0, %hm(s_109), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_109), %g5
        or %g5, %lo(s_109), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_same
        nop
        add %g3, 16, %g3
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
L415:
        cmp %o0, 0
        be %xcc, L413
        nop
        sethi %hh(s_40), %o0
        or %o0, %hm(s_40), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_40), %g5
        or %g5, %lo(s_40), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 8, %g3
        ldx [%g4 + -16], %o0
        ldx [%o0 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 8, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_pad
        nop
        add %g3, 16, %g3
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(s_110), %o0
        or %o0, %hm(s_110), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_110), %g5
        or %g5, %lo(s_110), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_run
        nop
        add %g3, 16, %g3
L413:
L411:
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + -8]
        ba %xcc, L410
        nop
L412:
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
f_readline:
        add %g3, -16, %g3
        mov %o7, %g1
        stx %g1, [%g3 + 8]
        stx %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -16, %g3
        mov 0, %o0
        stx %o0, [%g4 + -8]
L416:
        call f___getc
        nop
        stx %o0, [%g4 + -16]
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L418
        nop
        ba %xcc, L416
        nop
L418:
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 13, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L420
        nop
        ba %xcc, L417
        nop
L420:
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 8, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        bne %xcc, L424
        nop
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 127, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
L424:
        cmp %o0, 0
        be %xcc, L422
        nop
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bg %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L425
        nop
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        sub %o1, %o0, %o0
        stx %o0, [%g4 + -8]
        mov 8, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f___putc
        nop
        add %g3, 8, %g3
        mov 32, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f___putc
        nop
        add %g3, 8, %g3
        mov 8, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f___putc
        nop
        add %g3, 8, %g3
L425:
        ba %xcc, L416
        nop
L422:
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 32, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bge %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L429
        nop
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 78, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl %xcc, . + 12
        nop
        mov 0, %o0
L429:
        cmp %o0, 0
        be %xcc, L427
        nop
        sethi %hh(b_LINE), %o0
        or %o0, %hm(b_LINE), %o0
        sllx %o0, 32, %o0
        sethi %lm(b_LINE), %g5
        or %g5, %lo(b_LINE), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -8], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -16], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        stb %o0, [%o1]
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + -8]
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f___putc
        nop
        add %g3, 8, %g3
L427:
        ba %xcc, L416
        nop
L417:
        sethi %hh(b_LINE), %o0
        or %o0, %hm(b_LINE), %o0
        sllx %o0, 32, %o0
        sethi %lm(b_LINE), %g5
        or %g5, %lo(b_LINE), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -8], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        stb %o0, [%o1]
        call f_nl
        nop
        ldx [%g4 + -8], %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
f_command:
        add %g3, -16, %g3
        mov %o7, %g1
        stx %g1, [%g3 + 8]
        stx %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -24, %g3
        sethi %hh(b_LINE), %o0
        or %o0, %hm(b_LINE), %o0
        sllx %o0, 32, %o0
        sethi %lm(b_LINE), %g5
        or %g5, %lo(b_LINE), %g5
        or %o0, %g5, %o0
        stx %o0, [%g4 + -8]
L430:
        ldx [%g4 + -8], %o0
        ldub [%o0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L432
        nop
        ldx [%g4 + -8], %o0
        ldub [%o0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 32, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne %xcc, . + 12
        nop
        mov 0, %o0
L432:
        cmp %o0, 0
        be %xcc, L431
        nop
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + -8]
        ba %xcc, L430
        nop
L431:
        ldx [%g4 + -8], %o0
        ldub [%o0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 32, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L433
        nop
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        stb %o0, [%o1]
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + -8]
L435:
        ldx [%g4 + -8], %o0
        ldub [%o0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 32, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L436
        nop
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + -8]
        ba %xcc, L435
        nop
L436:
L433:
        sethi %hh(b_LINE), %o0
        or %o0, %hm(b_LINE), %o0
        sllx %o0, 32, %o0
        sethi %lm(b_LINE), %g5
        or %g5, %lo(b_LINE), %g5
        or %o0, %g5, %o0
        ldub [%o0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L437
        nop
        mov 1, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L437:
        sethi %hh(b_LINE), %o0
        or %o0, %hm(b_LINE), %o0
        sllx %o0, 32, %o0
        sethi %lm(b_LINE), %g5
        or %g5, %lo(b_LINE), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(s_111), %o0
        or %o0, %hm(s_111), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_111), %g5
        or %g5, %lo(s_111), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_same
        nop
        add %g3, 16, %g3
        cmp %o0, 0
        be %xcc, L439
        nop
        sethi %hh(s_112), %o0
        or %o0, %hm(s_112), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_112), %g5
        or %g5, %lo(s_112), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 8, %g3
        sethi %hh(s_113), %o0
        or %o0, %hm(s_113), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_113), %g5
        or %g5, %lo(s_113), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 8, %g3
        sethi %hh(s_114), %o0
        or %o0, %hm(s_114), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_114), %g5
        or %g5, %lo(s_114), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 8, %g3
        sethi %hh(s_115), %o0
        or %o0, %hm(s_115), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_115), %g5
        or %g5, %lo(s_115), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 8, %g3
        sethi %hh(s_116), %o0
        or %o0, %hm(s_116), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_116), %g5
        or %g5, %lo(s_116), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 8, %g3
        sethi %hh(s_117), %o0
        or %o0, %hm(s_117), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_117), %g5
        or %g5, %lo(s_117), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 8, %g3
        sethi %hh(s_118), %o0
        or %o0, %hm(s_118), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_118), %g5
        or %g5, %lo(s_118), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 8, %g3
        sethi %hh(s_119), %o0
        or %o0, %hm(s_119), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_119), %g5
        or %g5, %lo(s_119), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 8, %g3
        sethi %hh(s_120), %o0
        or %o0, %hm(s_120), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_120), %g5
        or %g5, %lo(s_120), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 8, %g3
        sethi %hh(s_121), %o0
        or %o0, %hm(s_121), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_121), %g5
        or %g5, %lo(s_121), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 8, %g3
        sethi %hh(s_122), %o0
        or %o0, %hm(s_122), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_122), %g5
        or %g5, %lo(s_122), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 8, %g3
        sethi %hh(s_123), %o0
        or %o0, %hm(s_123), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_123), %g5
        or %g5, %lo(s_123), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 8, %g3
        sethi %hh(s_124), %o0
        or %o0, %hm(s_124), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_124), %g5
        or %g5, %lo(s_124), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 8, %g3
        mov 1, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L439:
        sethi %hh(b_LINE), %o0
        or %o0, %hm(b_LINE), %o0
        sllx %o0, 32, %o0
        sethi %lm(b_LINE), %g5
        or %g5, %lo(b_LINE), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(s_125), %o0
        or %o0, %hm(s_125), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_125), %g5
        or %g5, %lo(s_125), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_same
        nop
        add %g3, 16, %g3
        cmp %o0, 0
        be %xcc, L441
        nop
        call f_listing
        nop
        mov 1, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L441:
        sethi %hh(b_LINE), %o0
        or %o0, %hm(b_LINE), %o0
        sllx %o0, 32, %o0
        sethi %lm(b_LINE), %g5
        or %g5, %lo(b_LINE), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(s_126), %o0
        or %o0, %hm(s_126), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_126), %g5
        or %g5, %lo(s_126), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_same
        nop
        add %g3, 16, %g3
        cmp %o0, 0
        be %xcc, L443
        nop
        call f_selftest
        nop
        mov 1, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L443:
        sethi %hh(b_LINE), %o0
        or %o0, %hm(b_LINE), %o0
        sllx %o0, 32, %o0
        sethi %lm(b_LINE), %g5
        or %g5, %lo(b_LINE), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(s_127), %o0
        or %o0, %hm(s_127), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_127), %g5
        or %g5, %lo(s_127), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_same
        nop
        add %g3, 16, %g3
        cmp %o0, 0
        be %xcc, L445
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L445:
        sethi %hh(b_LINE), %o0
        or %o0, %hm(b_LINE), %o0
        sllx %o0, 32, %o0
        sethi %lm(b_LINE), %g5
        or %g5, %lo(b_LINE), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(s_128), %o0
        or %o0, %hm(s_128), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_128), %g5
        or %g5, %lo(s_128), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_same
        nop
        add %g3, 16, %g3
        cmp %o0, 0
        be %xcc, L447
        nop
        call f_room
        nop
        mov 1, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L447:
        sethi %hh(b_LINE), %o0
        or %o0, %hm(b_LINE), %o0
        sllx %o0, 32, %o0
        sethi %lm(b_LINE), %g5
        or %g5, %lo(b_LINE), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(s_129), %o0
        or %o0, %hm(s_129), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_129), %g5
        or %g5, %lo(s_129), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_same
        nop
        add %g3, 16, %g3
        cmp %o0, 0
        be %xcc, L449
        nop
        call f_load
        nop
        mov 1, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L449:
        sethi %hh(b_LINE), %o0
        or %o0, %hm(b_LINE), %o0
        sllx %o0, 32, %o0
        sethi %lm(b_LINE), %g5
        or %g5, %lo(b_LINE), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(s_130), %o0
        or %o0, %hm(s_130), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_130), %g5
        or %g5, %lo(s_130), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_same
        nop
        add %g3, 16, %g3
        cmp %o0, 0
        be %xcc, L451
        nop
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_drop
        nop
        add %g3, 8, %g3
        mov 1, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L451:
        sethi %hh(b_LINE), %o0
        or %o0, %hm(b_LINE), %o0
        sllx %o0, 32, %o0
        sethi %lm(b_LINE), %g5
        or %g5, %lo(b_LINE), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(s_131), %o0
        or %o0, %hm(s_131), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_131), %g5
        or %g5, %lo(s_131), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_same
        nop
        add %g3, 16, %g3
        cmp %o0, 0
        be %xcc, L453
        nop
        call f_tm_list
        nop
        mov 1, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L453:
        sethi %hh(b_LINE), %o0
        or %o0, %hm(b_LINE), %o0
        sllx %o0, 32, %o0
        sethi %lm(b_LINE), %g5
        or %g5, %lo(b_LINE), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(s_132), %o0
        or %o0, %hm(s_132), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_132), %g5
        or %g5, %lo(s_132), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_same
        nop
        add %g3, 16, %g3
        cmp %o0, 0
        be %xcc, L455
        nop
        call f_tm_check
        nop
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_putn
        nop
        add %g3, 8, %g3
        sethi %hh(s_107), %o0
        or %o0, %hm(s_107), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_107), %g5
        or %g5, %lo(s_107), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 8, %g3
        mov 1, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L455:
        sethi %hh(b_LINE), %o0
        or %o0, %hm(b_LINE), %o0
        sllx %o0, 32, %o0
        sethi %lm(b_LINE), %g5
        or %g5, %lo(b_LINE), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(s_133), %o0
        or %o0, %hm(s_133), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_133), %g5
        or %g5, %lo(s_133), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_same
        nop
        add %g3, 16, %g3
        cmp %o0, 0
        be %xcc, L457
        nop
        call f_trial
        nop
        mov 1, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L457:
        sethi %hh(b_LINE), %o0
        or %o0, %hm(b_LINE), %o0
        sllx %o0, 32, %o0
        sethi %lm(b_LINE), %g5
        or %g5, %lo(b_LINE), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(s_134), %o0
        or %o0, %hm(s_134), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_134), %g5
        or %g5, %lo(s_134), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_same
        nop
        add %g3, 16, %g3
        cmp %o0, 0
        be %xcc, L459
        nop
        call f_circuits
        nop
        mov 1, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L459:
        sethi %hh(b_LINE), %o0
        or %o0, %hm(b_LINE), %o0
        sllx %o0, 32, %o0
        sethi %lm(b_LINE), %g5
        or %g5, %lo(b_LINE), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(s_135), %o0
        or %o0, %hm(s_135), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_135), %g5
        or %g5, %lo(s_135), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_same
        nop
        add %g3, 16, %g3
        cmp %o0, 0
        bne %xcc, L463
        nop
        sethi %hh(b_LINE), %o0
        or %o0, %hm(b_LINE), %o0
        sllx %o0, 32, %o0
        sethi %lm(b_LINE), %g5
        or %g5, %lo(b_LINE), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(s_136), %o0
        or %o0, %hm(s_136), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_136), %g5
        or %g5, %lo(s_136), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_same
        nop
        add %g3, 16, %g3
L463:
        cmp %o0, 0
        be %xcc, L461
        nop
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_find
        nop
        add %g3, 8, %g3
        stx %o0, [%g4 + -24]
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L464
        nop
        sethi %hh(s_73), %o0
        or %o0, %hm(s_73), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_73), %g5
        or %g5, %lo(s_73), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 8, %g3
        ba %xcc, L465
        nop
L464:
        sethi %hh(b_LINE), %o0
        or %o0, %hm(b_LINE), %o0
        sllx %o0, 32, %o0
        sethi %lm(b_LINE), %g5
        or %g5, %lo(b_LINE), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(s_136), %o0
        or %o0, %hm(s_136), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_136), %g5
        or %g5, %lo(s_136), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_same
        nop
        add %g3, 16, %g3
        cmp %o0, 0
        be %xcc, L466
        nop
        sethi %hh(s_137), %o0
        or %o0, %hm(s_137), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_137), %g5
        or %g5, %lo(s_137), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 8, %g3
        ldx [%g4 + -24], %o0
        ldx [%o0 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 8, %g3
        sethi %hh(s_138), %o0
        or %o0, %hm(s_138), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_138), %g5
        or %g5, %lo(s_138), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 8, %g3
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 8, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 8, %g3
        sethi %hh(s_139), %o0
        or %o0, %hm(s_139), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_139), %g5
        or %g5, %lo(s_139), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 8, %g3
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 16, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 8, %g3
        ba %xcc, L467
        nop
L466:
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 24, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L468
        nop
        sethi %hh(s_140), %o0
        or %o0, %hm(s_140), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_140), %g5
        or %g5, %lo(s_140), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 8, %g3
        ba %xcc, L469
        nop
L468:
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 24, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        ldx [%o0 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 8, %g3
L469:
L467:
L465:
        mov 1, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L461:
        sethi %hh(b_LINE), %o0
        or %o0, %hm(b_LINE), %o0
        sllx %o0, 32, %o0
        sethi %lm(b_LINE), %g5
        or %g5, %lo(b_LINE), %g5
        or %o0, %g5, %o0
        stx %o0, [%g4 + -16]
        sethi %hh(b_LINE), %o0
        or %o0, %hm(b_LINE), %o0
        sllx %o0, 32, %o0
        sethi %lm(b_LINE), %g5
        or %g5, %lo(b_LINE), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(s_141), %o0
        or %o0, %hm(s_141), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_141), %g5
        or %g5, %lo(s_141), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_same
        nop
        add %g3, 16, %g3
        cmp %o0, 0
        be %xcc, L470
        nop
        ldx [%g4 + -8], %o0
        stx %o0, [%g4 + -16]
L472:
        ldx [%g4 + -8], %o0
        ldub [%o0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L474
        nop
        ldx [%g4 + -8], %o0
        ldub [%o0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 32, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne %xcc, . + 12
        nop
        mov 0, %o0
L474:
        cmp %o0, 0
        be %xcc, L473
        nop
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + -8]
        ba %xcc, L472
        nop
L473:
        ldx [%g4 + -8], %o0
        ldub [%o0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 32, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L475
        nop
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        stb %o0, [%o1]
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + -8]
L475:
L470:
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_find
        nop
        add %g3, 8, %g3
        stx %o0, [%g4 + -24]
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L477
        nop
        sethi %hh(s_142), %o0
        or %o0, %hm(s_142), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_142), %g5
        or %g5, %lo(s_142), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 8, %g3
        mov 1, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L477:
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_run
        nop
        add %g3, 16, %g3
        mov 1, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
f_main:
        add %g3, -16, %g3
        mov %o7, %g1
        stx %g1, [%g3 + 8]
        stx %g4, [%g3 + 0]
        mov %g3, %g4
        sethi %hh(s_143), %o0
        or %o0, %hm(s_143), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_143), %g5
        or %g5, %lo(s_143), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(s_144), %o0
        or %o0, %hm(s_144), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_144), %g5
        or %g5, %lo(s_144), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(s_145), %o0
        or %o0, %hm(s_145), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_145), %g5
        or %g5, %lo(s_145), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(s_146), %o0
        or %o0, %hm(s_146), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_146), %g5
        or %g5, %lo(s_146), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_put
        nop
        add %g3, 40, %g3
        sethi %hh(s_147), %o0
        or %o0, %hm(s_147), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_147), %g5
        or %g5, %lo(s_147), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(s_144), %o0
        or %o0, %hm(s_144), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_144), %g5
        or %g5, %lo(s_144), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(s_148), %o0
        or %o0, %hm(s_148), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_148), %g5
        or %g5, %lo(s_148), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(s_149), %o0
        or %o0, %hm(s_149), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_149), %g5
        or %g5, %lo(s_149), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_put
        nop
        add %g3, 40, %g3
        sethi %hh(s_150), %o0
        or %o0, %hm(s_150), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_150), %g5
        or %g5, %lo(s_150), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(s_151), %o0
        or %o0, %hm(s_151), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_151), %g5
        or %g5, %lo(s_151), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(s_152), %o0
        or %o0, %hm(s_152), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_152), %g5
        or %g5, %lo(s_152), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(f_hello), %o0
        or %o0, %hm(f_hello), %o0
        sllx %o0, 32, %o0
        sethi %lm(f_hello), %g5
        or %g5, %lo(f_hello), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_put
        nop
        add %g3, 40, %g3
        sethi %hh(s_153), %o0
        or %o0, %hm(s_153), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_153), %g5
        or %g5, %lo(s_153), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(s_151), %o0
        or %o0, %hm(s_151), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_151), %g5
        or %g5, %lo(s_151), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(s_154), %o0
        or %o0, %hm(s_154), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_154), %g5
        or %g5, %lo(s_154), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(f_primes), %o0
        or %o0, %hm(f_primes), %o0
        sllx %o0, 32, %o0
        sethi %lm(f_primes), %g5
        or %g5, %lo(f_primes), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_put
        nop
        add %g3, 40, %g3
        sethi %hh(s_155), %o0
        or %o0, %hm(s_155), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_155), %g5
        or %g5, %lo(s_155), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(s_151), %o0
        or %o0, %hm(s_151), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_151), %g5
        or %g5, %lo(s_151), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(s_156), %o0
        or %o0, %hm(s_156), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_156), %g5
        or %g5, %lo(s_156), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(f_fib), %o0
        or %o0, %hm(f_fib), %o0
        sllx %o0, 32, %o0
        sethi %lm(f_fib), %g5
        or %g5, %lo(f_fib), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_put
        nop
        add %g3, 40, %g3
        sethi %hh(s_157), %o0
        or %o0, %hm(s_157), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_157), %g5
        or %g5, %lo(s_157), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(s_151), %o0
        or %o0, %hm(s_151), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_151), %g5
        or %g5, %lo(s_151), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(s_158), %o0
        or %o0, %hm(s_158), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_158), %g5
        or %g5, %lo(s_158), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(f_total), %o0
        or %o0, %hm(f_total), %o0
        sllx %o0, 32, %o0
        sethi %lm(f_total), %g5
        or %g5, %lo(f_total), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_put
        nop
        add %g3, 40, %g3
        sethi %hh(s_159), %o0
        or %o0, %hm(s_159), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_159), %g5
        or %g5, %lo(s_159), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(s_151), %o0
        or %o0, %hm(s_151), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_151), %g5
        or %g5, %lo(s_151), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(s_160), %o0
        or %o0, %hm(s_160), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_160), %g5
        or %g5, %lo(s_160), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(f_hanoi), %o0
        or %o0, %hm(f_hanoi), %o0
        sllx %o0, 32, %o0
        sethi %lm(f_hanoi), %g5
        or %g5, %lo(f_hanoi), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_put
        nop
        add %g3, 40, %g3
        sethi %hh(s_161), %o0
        or %o0, %hm(s_161), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_161), %g5
        or %g5, %lo(s_161), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(s_151), %o0
        or %o0, %hm(s_151), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_151), %g5
        or %g5, %lo(s_151), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(s_162), %o0
        or %o0, %hm(s_162), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_162), %g5
        or %g5, %lo(s_162), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(f_sort), %o0
        or %o0, %hm(f_sort), %o0
        sllx %o0, 32, %o0
        sethi %lm(f_sort), %g5
        or %g5, %lo(f_sort), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_put
        nop
        add %g3, 40, %g3
        sethi %hh(s_163), %o0
        or %o0, %hm(s_163), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_163), %g5
        or %g5, %lo(s_163), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(s_151), %o0
        or %o0, %hm(s_151), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_151), %g5
        or %g5, %lo(s_151), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(s_164), %o0
        or %o0, %hm(s_164), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_164), %g5
        or %g5, %lo(s_164), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(f_bits), %o0
        or %o0, %hm(f_bits), %o0
        sllx %o0, 32, %o0
        sethi %lm(f_bits), %g5
        or %g5, %lo(f_bits), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_put
        nop
        add %g3, 40, %g3
        sethi %hh(s_109), %o0
        or %o0, %hm(s_109), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_109), %g5
        or %g5, %lo(s_109), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(s_151), %o0
        or %o0, %hm(s_151), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_151), %g5
        or %g5, %lo(s_151), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(s_165), %o0
        or %o0, %hm(s_165), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_165), %g5
        or %g5, %lo(s_165), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(f_echo), %o0
        or %o0, %hm(f_echo), %o0
        sllx %o0, 32, %o0
        sethi %lm(f_echo), %g5
        or %g5, %lo(f_echo), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_put
        nop
        add %g3, 40, %g3
        call f_nl
        nop
        sethi %hh(b_SLOTS), %o0
        or %o0, %hm(b_SLOTS), %o0
        sllx %o0, 32, %o0
        sethi %lm(b_SLOTS), %g5
        or %g5, %lo(b_SLOTS), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hi(0x40000), %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_tm_start
        nop
        add %g3, 16, %g3
        sethi %hh(s_166), %o0
        or %o0, %hm(s_166), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_166), %g5
        or %g5, %lo(s_166), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 8, %g3
        sethi %hh(s_0), %o0
        or %o0, %hm(s_0), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_0), %g5
        or %g5, %lo(s_0), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 8, %g3
        sethi %hh(s_167), %o0
        or %o0, %hm(s_167), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_167), %g5
        or %g5, %lo(s_167), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 8, %g3
        sethi %hh(g_COUNT), %g1
        or %g1, %hm(g_COUNT), %g1
        sllx %g1, 32, %g1
        sethi %lm(g_COUNT), %g5
        or %g5, %lo(g_COUNT), %g5
        or %g1, %g5, %g1
        ldx [%g1 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_putn
        nop
        add %g3, 8, %g3
        sethi %hh(s_168), %o0
        or %o0, %hm(s_168), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_168), %g5
        or %g5, %lo(s_168), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 8, %g3
        sethi %hh(s_169), %o0
        or %o0, %hm(s_169), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_169), %g5
        or %g5, %lo(s_169), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 8, %g3
        sethi %hh(g_TM_BYTES), %g1
        or %g1, %hm(g_TM_BYTES), %g1
        sllx %g1, 32, %g1
        sethi %lm(g_TM_BYTES), %g5
        or %g5, %lo(g_TM_BYTES), %g5
        or %g1, %g5, %g1
        ldx [%g1 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_putn
        nop
        add %g3, 8, %g3
        sethi %hh(s_170), %o0
        or %o0, %hm(s_170), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_170), %g5
        or %g5, %lo(s_170), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 8, %g3
        call f_selftest
        nop
L479:
        sethi %hh(s_171), %o0
        or %o0, %hm(s_171), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_171), %g5
        or %g5, %lo(s_171), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 8, %g3
        call f_readline
        nop
        call f_command
        nop
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L481
        nop
        ba %xcc, L480
        nop
L481:
        ba %xcc, L479
        nop
L480:
        sethi %hh(s_172), %o0
        or %o0, %hm(s_172), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_172), %g5
        or %g5, %lo(s_172), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 8, %g3
        ba %xcc, halted
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
        .balign 8
s_0:
        .ascii "SPARC V9 (UltraSPARC, sun4u)"; .byte 0
s_1:
        .ascii "Trainman: memory nobody had was written to; the bank is cleared and given."; .byte 0
s_2:
        .ascii "  Trainman has no memory to give on this machine."; .byte 0
s_3:
        .ascii "  at "; .byte 0
s_4:
        .ascii ": "; .byte 0
s_5:
        .ascii " bytes, "; .byte 0
s_6:
        .ascii "nobody's"; .byte 0
s_7:
        .ascii "owner "; .byte 0
s_8:
        .ascii ", code"; .byte 0
s_9:
        .ascii ", data"; .byte 0
s_10:
        .ascii ", code locked"; .byte 0
s_11:
        .ascii ", ?"; .byte 0
s_12:
        .ascii ", to the end of the call"; .byte 0
s_13:
        .ascii ", to the end of the program"; .byte 0
s_14:
        .ascii ", until given back"; .byte 0
s_15:
        .ascii ", for good"; .byte 0
s_16:
        .ascii ", no ticket"; .byte 0
s_17:
        .ascii "  the bank at "; .byte 0
s_18:
        .ascii ": its head was written over - the row cannot be walked past it."; .byte 0
s_19:
        .ascii ": its end was written over (owner "; .byte 0
s_20:
        .ascii " ran past what he was given)."; .byte 0
s_21:
        .ascii "  memory nobody has was written to, at "; .byte 0
s_22:
        .ascii "."; .byte 0
s_23:
        .ascii "  the banks do not add up to the memory taken."; .byte 0
s_24:
        .ascii "constant"; .byte 0
s_25:
        .ascii "input"; .byte 0
s_26:
        .ascii "and"; .byte 0
s_27:
        .ascii "or"; .byte 0
s_28:
        .ascii "xor"; .byte 0
s_29:
        .ascii "not"; .byte 0
s_30:
        .ascii "add"; .byte 0
s_31:
        .ascii "sub"; .byte 0
s_32:
        .ascii "less"; .byte 0
s_33:
        .ascii "choose"; .byte 0
s_34:
        .ascii "latch"; .byte 0
s_35:
        .ascii "row and"; .byte 0
s_36:
        .ascii "row or"; .byte 0
s_37:
        .ascii "row xor"; .byte 0
s_38:
        .ascii "row not"; .byte 0
s_39:
        .ascii "?"; .byte 0
s_40:
        .ascii "  "; .byte 0
s_41:
        .ascii " of "; .byte 0
s_42:
        .ascii " and "; .byte 0
s_43:
        .ascii " = "; .byte 0
s_44:
        .ascii ": an object with no socket (show it, or read its meta)."; .byte 0
s_45:
        .ascii "Hello from an object of NinuxOS on "; .byte 0
s_46:
        .ascii "Primes below 100:"; .byte 0
s_47:
        .ascii "Fibonacci:"; .byte 0
s_48:
        .ascii "1 + 2 + ... + 100 = "; .byte 0
s_49:
        .ascii "Ten discs of Hanoi moved in "; .byte 0
s_50:
        .ascii " moves."; .byte 0
s_51:
        .ascii "functional objects"; .byte 0
s_52:
        .ascii "Its letters in order: ["; .byte 0
s_53:
        .ascii "]"; .byte 0
s_54:
        .ascii "A word of this machine: "; .byte 0
s_55:
        .ascii " bits. 7 * -6 = "; .byte 0
s_56:
        .ascii ", 1 << 12 = "; .byte 0
s_57:
        .ascii ", 30000 >> 3 = "; .byte 0
s_58:
        .ascii ", 30000 // 7 = "; .byte 0
s_59:
        .ascii ", 30000 % 7 = "; .byte 0
s_60:
        .ascii ", 12 ^ 7 = "; .byte 0
s_61:
        .ascii ", ~12 = "; .byte 0
s_62:
        .ascii "This machine runs code only from where nothing can be written: no object can come later."; .byte 0
s_63:
        .ascii "Trainman has no bank to give now."; .byte 0
s_64:
        .ascii "An object that comes now is to lie at "; .byte 0
s_65:
        .ascii "; "; .byte 0
s_66:
        .ascii " bytes are free."; .byte 0
s_67:
        .ascii "Send the object: two hex letters a byte, a full stop after the last."; .byte 0
s_68:
        .ascii "That was too short to be an object."; .byte 0
s_69:
        .ascii "Not taken: not an object made for this machine and the bank Trainman has for it (ask `room`), or the cabinet is full."; .byte 0
s_70:
        .ascii "Taken into the cabinet: "; .byte 0
s_71:
        .ascii ", "; .byte 0
s_72:
        .ascii " bytes."; .byte 0
s_73:
        .ascii "No such object in the cabinet."; .byte 0
s_74:
        .ascii "That object is part of the seed itself: it does not leave."; .byte 0
s_75:
        .ascii "Gone from the cabinet; its bank is nobody's again."; .byte 0
s_76:
        .ascii "Trainman has no memory to give on this machine."; .byte 0
s_77:
        .ascii "Three banks given: two to owner 7, one to owner 8."; .byte 0
s_78:
        .ascii "An address inside the second is owner "; .byte 0
s_79:
        .ascii "'s. The third is handed over: now owner "; .byte 0
s_80:
        .ascii "'s."; .byte 0
s_81:
        .ascii "Owner 7 asks for all there is: "; .byte 0
s_82:
        .ascii "refused - a passenger gets a share of what is left, not all."; .byte 0
s_83:
        .ascii "GIVEN - that is wrong."; .byte 0
s_84:
        .ascii "The call of owner 7 ends: "; .byte 0
s_85:
        .ascii " bank comes back."; .byte 0
s_86:
        .ascii "Now owner 7 writes past the end of his bank, and somebody writes into memory nobody has:"; .byte 0
s_87:
        .ascii " faults found."; .byte 0
s_88:
        .ascii "Set right, and owners 7 and 9 leave: "; .byte 0
s_89:
        .ascii " faults. The row now:"; .byte 0
s_90:
        .ascii "Vatman has no memory to drive in on this machine."; .byte 0
s_91:
        .ascii "A full adder written as a circuit - three inputs, five gates:"; .byte 0
s_92:
        .ascii "1 + 1 + 1: sum "; .byte 0
s_93:
        .ascii ", carry "; .byte 0
s_94:
        .ascii "The same circuit with words in its inputs is as many adders as a word has bits: 12 and 10 give sums "; .byte 0
s_95:
        .ascii ", carries "; .byte 0
s_96:
        .ascii "A latch and an adder in a loop, driven ten ticks, count by 3: "; .byte 0
s_97:
        .ascii "Two rows of memory XORed into a third where they lie, by one element: "; .byte 0
s_98:
        .ascii " of 8 words right; the first is "; .byte 0
s_99:
        .ascii ", the last "; .byte 0
s_100:
        .ascii "Three circuits that must not run:"; .byte 0
s_101:
        .ascii "  a link that points past the row: "; .byte 0
s_102:
        .ascii "refused."; .byte 0
s_103:
        .ascii "DRIVEN - that is wrong."; .byte 0
s_104:
        .ascii "  a loop that goes through no latch: "; .byte 0
s_105:
        .ascii "  a row that is another owner's bank: "; .byte 0
s_106:
        .ascii "Owners 7 and 8 leave; the conductor finds "; .byte 0
s_107:
        .ascii " faults in the row of banks."; .byte 0
s_108:
        .ascii "Self-test: every program of the cabinet is called."; .byte 0
s_109:
        .ascii "echo"; .byte 0
s_110:
        .byte 0
s_111:
        .ascii "help"; .byte 0
s_112:
        .ascii "list            the objects of the cabinet"; .byte 0
s_113:
        .ascii "show NAME       the DATA of an object, if it is a text"; .byte 0
s_114:
        .ascii "meta NAME       its META"; .byte 0
s_115:
        .ascii "NAME [text]     the object called through its socket (also: run NAME)"; .byte 0
s_116:
        .ascii "selftest        every program called"; .byte 0
s_117:
        .ascii "room            where an object that comes later is to lie"; .byte 0
s_118:
        .ascii "load            an object taken from the serial line into the cabinet"; .byte 0
s_119:
        .ascii "drop NAME       an object that came later leaves; its bank is given back"; .byte 0
s_120:
        .ascii "banks           the whole memory, bank by bank: whose, what, until when"; .byte 0
s_121:
        .ascii "check           every bank looked at: heads, ends, and what nobody has"; .byte 0
s_122:
        .ascii "trainman        the conductor tried"; .byte 0
s_123:
        .ascii "vatman          the driver of circuits in memory tried"; .byte 0
s_124:
        .ascii "off             the machine stops"; .byte 0
s_125:
        .ascii "list"; .byte 0
s_126:
        .ascii "selftest"; .byte 0
s_127:
        .ascii "off"; .byte 0
s_128:
        .ascii "room"; .byte 0
s_129:
        .ascii "load"; .byte 0
s_130:
        .ascii "drop"; .byte 0
s_131:
        .ascii "banks"; .byte 0
s_132:
        .ascii "check"; .byte 0
s_133:
        .ascii "trainman"; .byte 0
s_134:
        .ascii "vatman"; .byte 0
s_135:
        .ascii "show"; .byte 0
s_136:
        .ascii "meta"; .byte 0
s_137:
        .ascii "name:"; .byte 0
s_138:
        .ascii "  type:"; .byte 0
s_139:
        .ascii "  what:"; .byte 0
s_140:
        .ascii "That object has no text as DATA (it is a program: type its name)."; .byte 0
s_141:
        .ascii "run"; .byte 0
s_142:
        .ascii "Not a word of the shell and not an object of the cabinet ('help' lists the words)."; .byte 0
s_143:
        .ascii "readme"; .byte 0
s_144:
        .ascii "text"; .byte 0
s_145:
        .ascii "what this is"; .byte 0
s_146:
        .ascii "The seed of NinuxOS: a cabinet of objects and a shell, from one source, on this machine."; .byte 0
s_147:
        .ascii "rules"; .byte 0
s_148:
        .ascii "the rules of the system"; .byte 0
s_149:
        .ascii "Objects, not files. Open by presumption. Nothing between the user and what the machine can do."; .byte 0
s_150:
        .ascii "hello"; .byte 0
s_151:
        .ascii "app"; .byte 0
s_152:
        .ascii "a greeting"; .byte 0
s_153:
        .ascii "primes"; .byte 0
s_154:
        .ascii "the primes below 100"; .byte 0
s_155:
        .ascii "fib"; .byte 0
s_156:
        .ascii "23 numbers of Fibonacci"; .byte 0
s_157:
        .ascii "total"; .byte 0
s_158:
        .ascii "1 + 2 + ... + 100"; .byte 0
s_159:
        .ascii "hanoi"; .byte 0
s_160:
        .ascii "ten discs moved, the moves counted"; .byte 0
s_161:
        .ascii "sort"; .byte 0
s_162:
        .ascii "the letters of a text put in order"; .byte 0
s_163:
        .ascii "bits"; .byte 0
s_164:
        .ascii "the word of this machine and its arithmetic"; .byte 0
s_165:
        .ascii "what was typed, said back"; .byte 0
s_166:
        .ascii "NinuxOS seed 0.4 - Functional Objects (DATA + META + SOCKETS) on "; .byte 0
s_167:
        .ascii "Cabinet: "; .byte 0
s_168:
        .ascii " objects. Type 'help'."; .byte 0
s_169:
        .ascii "Trainman holds "; .byte 0
s_170:
        .ascii " bytes of memory: every one of them lies in a bank."; .byte 0
s_171:
        .ascii "ninux> "; .byte 0
s_172:
        .ascii "The machine stops."; .byte 0
        .balign 8
load_end:

        .bss
b_CAB: .skip 640
b_LINE: .skip 80
b_WORK: .skip 32
b_SLOTS: .skip 262144
b_HEADBUF: .skip 80
g_TM_FROM: .skip 8
g_TM_BYTES: .skip 8
g_TM_FAULTS: .skip 8
g_VT_REFUSED: .skip 8
g_COUNT: .skip 8
g_MOVES: .skip 8
g_OWNER: .skip 8
boot_stack: .skip 65536
boot_stack_top: .skip 0
