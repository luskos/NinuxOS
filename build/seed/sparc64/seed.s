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
f_puts:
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
        be %xcc, L7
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
L7:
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
        be %xcc, L9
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
L9:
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
L11:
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
        be %xcc, L13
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
L13:
        cmp %o0, 0
        be %xcc, L12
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
        ba %xcc, L11
        nop
L12:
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
L14:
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
        be %xcc, L15
        nop
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + -8]
        ba %xcc, L14
        nop
L15:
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
L16:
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
        be %xcc, L18
        nop
        mov 32, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f___putc
        nop
        add %g3, 8, %g3
L17:
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + -8]
        ba %xcc, L16
        nop
L18:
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
        be %xcc, L19
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L19:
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
L21:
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
        be %xcc, L23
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
        be %xcc, L24
        nop
        ldx [%g4 + -16], %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L24:
L22:
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + -8]
        ba %xcc, L21
        nop
L23:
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
        be %xcc, L26
        nop
        ldx [%g4 + 24], %o0
        ldx [%o0 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 8, %g3
        sethi %hh(s_1), %o0
        or %o0, %hm(s_1), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_1), %g5
        or %g5, %lo(s_1), %g5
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
L26:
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
        sethi %hh(s_2), %o0
        or %o0, %hm(s_2), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_2), %g5
        or %g5, %lo(s_2), %g5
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
        sethi %hh(s_3), %o0
        or %o0, %hm(s_3), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_3), %g5
        or %g5, %lo(s_3), %g5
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
        sethi %hh(s_4), %o0
        or %o0, %hm(s_4), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_4), %g5
        or %g5, %lo(s_4), %g5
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
L28:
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
        be %xcc, L30
        nop
        mov 2, %o0
        stx %o0, [%g4 + -16]
        mov 1, %o0
        stx %o0, [%g4 + -24]
L31:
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
        be %xcc, L32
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
        be %xcc, L33
        nop
        mov 0, %o0
        stx %o0, [%g4 + -24]
        ba %xcc, L32
        nop
L33:
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + -16]
        ba %xcc, L31
        nop
L32:
        ldx [%g4 + -24], %o0
        cmp %o0, 0
        be %xcc, L35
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
L35:
L29:
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + -8]
        ba %xcc, L28
        nop
L30:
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
        sethi %hh(s_5), %o0
        or %o0, %hm(s_5), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_5), %g5
        or %g5, %lo(s_5), %g5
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
L37:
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
        be %xcc, L39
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
L38:
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + -24]
        ba %xcc, L37
        nop
L39:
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
L40:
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
        be %xcc, L42
        nop
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -16], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + -8]
L41:
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + -16]
        ba %xcc, L40
        nop
L42:
        sethi %hh(s_6), %o0
        or %o0, %hm(s_6), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_6), %g5
        or %g5, %lo(s_6), %g5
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
        be %xcc, L43
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L43:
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
        sethi %hh(s_7), %o0
        or %o0, %hm(s_7), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_7), %g5
        or %g5, %lo(s_7), %g5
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
        sethi %hh(s_8), %o0
        or %o0, %hm(s_8), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_8), %g5
        or %g5, %lo(s_8), %g5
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
        be %xcc, L45
        nop
        sethi %hh(s_9), %o0
        or %o0, %hm(s_9), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_9), %g5
        or %g5, %lo(s_9), %g5
        or %o0, %g5, %o0
        stx %o0, [%g4 + 16]
L45:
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
        be %xcc, L47
        nop
        mov 31, %o0
        stx %o0, [%g4 + -8]
L47:
        mov 0, %o0
        stx %o0, [%g4 + -16]
        ldx [%g4 + -8], %o0
        stx %o0, [%g4 + -40]
L49:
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
        be %xcc, L51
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
L50:
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + -16]
        ba %xcc, L49
        nop
L51:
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
L52:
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
        be %xcc, L54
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
L55:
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
        be %xcc, L57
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
        be %xcc, L58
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
L58:
L56:
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + -24]
        ba %xcc, L55
        nop
L57:
L53:
        ldx [%g4 + -16], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + -16]
        ba %xcc, L52
        nop
L54:
        sethi %hh(s_10), %o0
        or %o0, %hm(s_10), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_10), %g5
        or %g5, %lo(s_10), %g5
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
        sethi %hh(s_11), %o0
        or %o0, %hm(s_11), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_11), %g5
        or %g5, %lo(s_11), %g5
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
        sethi %hh(s_12), %o0
        or %o0, %hm(s_12), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_12), %g5
        or %g5, %lo(s_12), %g5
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
        sethi %hh(s_13), %o0
        or %o0, %hm(s_13), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_13), %g5
        or %g5, %lo(s_13), %g5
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
        sethi %hh(s_14), %o0
        or %o0, %hm(s_14), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_14), %g5
        or %g5, %lo(s_14), %g5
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
        sethi %hh(s_15), %o0
        or %o0, %hm(s_15), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_15), %g5
        or %g5, %lo(s_15), %g5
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
        sethi %hh(s_16), %o0
        or %o0, %hm(s_16), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_16), %g5
        or %g5, %lo(s_16), %g5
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
        sethi %hh(s_17), %o0
        or %o0, %hm(s_17), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_17), %g5
        or %g5, %lo(s_17), %g5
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
        sethi %hh(s_18), %o0
        or %o0, %hm(s_18), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_18), %g5
        or %g5, %lo(s_18), %g5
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
        sethi %hh(s_19), %o0
        or %o0, %hm(s_19), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_19), %g5
        or %g5, %lo(s_19), %g5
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
        sethi %hh(s_3), %o0
        or %o0, %hm(s_3), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_3), %g5
        or %g5, %lo(s_3), %g5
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
f_free_place:
        add %g3, -16, %g3
        mov %o7, %g1
        stx %g1, [%g3 + 8]
        stx %g4, [%g3 + 0]
        mov %g3, %g4
        sethi %hh(b_SLOTS), %o0
        or %o0, %hm(b_SLOTS), %o0
        sllx %o0, 32, %o0
        sethi %lm(b_SLOTS), %g5
        or %g5, %lo(b_SLOTS), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(g_USED), %g1
        or %g1, %hm(g_USED), %g1
        sllx %g1, 32, %g1
        sethi %lm(g_USED), %g5
        or %g5, %lo(g_USED), %g5
        or %g1, %g5, %g1
        ldx [%g1 + 0], %o0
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
        sethi %hi(0x40000), %o0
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
        be %xcc, L60
        nop
        sethi %hh(s_20), %o0
        or %o0, %hm(s_20), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_20), %g5
        or %g5, %lo(s_20), %g5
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
L60:
        sethi %hh(s_21), %o0
        or %o0, %hm(s_21), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_21), %g5
        or %g5, %lo(s_21), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 8, %g3
        call f_free_place
        nop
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
        call f_puts
        nop
        add %g3, 8, %g3
        sethi %hh(b_SLOTS), %o0
        or %o0, %hm(b_SLOTS), %o0
        sllx %o0, 32, %o0
        sethi %lm(b_SLOTS), %g5
        or %g5, %lo(b_SLOTS), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hi(0x40000), %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_free_place
        nop
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        sub %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_putn
        nop
        add %g3, 8, %g3
        sethi %hh(s_23), %o0
        or %o0, %hm(s_23), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_23), %g5
        or %g5, %lo(s_23), %g5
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
L62:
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
        be %xcc, L63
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
        be %xcc, L64
        nop
        ba %xcc, L62
        nop
L64:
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
        be %xcc, L68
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
L68:
        cmp %o0, 0
        be %xcc, L66
        nop
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 48, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        sub %o1, %o0, %o0
        stx %o0, [%g4 + -32]
        ba %xcc, L67
        nop
L66:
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
        be %xcc, L71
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
L71:
        cmp %o0, 0
        be %xcc, L69
        nop
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 87, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        sub %o1, %o0, %o0
        stx %o0, [%g4 + -32]
        ba %xcc, L70
        nop
L69:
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
        be %xcc, L74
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
L74:
        cmp %o0, 0
        be %xcc, L72
        nop
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 55, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        sub %o1, %o0, %o0
        stx %o0, [%g4 + -32]
        ba %xcc, L73
        nop
L72:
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
        be %xcc, L75
        nop
        mov -1, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L75:
L73:
L70:
L67:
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
        be %xcc, L77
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
L77:
        ba %xcc, L62
        nop
L63:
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
        add %g3, -56, %g3
        sethi %hi(0x40000), %o0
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
        be %xcc, L79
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
L79:
        call f_free_place
        nop
        stx %o0, [%g4 + -8]
        mov 72, %o0
        stx %o0, [%g4 + -16]
        sethi %hh(s_24), %o0
        or %o0, %hm(s_24), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_24), %g5
        or %g5, %lo(s_24), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 8, %g3
        mov 0, %o0
        stx %o0, [%g4 + -24]
L81:
        ldx [%g4 + -24], %o0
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
        be %xcc, L82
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
        be %xcc, L83
        nop
        sethi %hh(s_25), %o0
        or %o0, %hm(s_25), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_25), %g5
        or %g5, %lo(s_25), %g5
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
L83:
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -24], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -56], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        stb %o0, [%o1]
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + -24]
        ba %xcc, L81
        nop
L82:
        ldx [%g4 + -8], %o0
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
        stx %o0, [%g4 + -32]
        ldx [%g4 + -8], %o0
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
        stx %o0, [%g4 + -40]
        ldx [%g4 + -8], %o0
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
        be %xcc, L85
        nop
        ldx [%g4 + -8], %o0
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
        be %xcc, L85
        nop
        ldx [%g4 + -8], %o0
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
        be %xcc, L85
        nop
        ldx [%g4 + -8], %o0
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
        cmp %o0, 0
        be %xcc, L85
        nop
        ldx [%g4 + -8], %o0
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
L85:
        stx %o0, [%g4 + -48]
        ldx [%g4 + -48], %o0
        cmp %o0, 0
        be %xcc, L86
        nop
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
        ldx [%g4 + -8], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        be %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L86
        nop
        ldx [%g4 + -32], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -16], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bge %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L86
        nop
        ldx [%g4 + -40], %o0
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
        be %xcc, L86
        nop
        ldx [%g4 + -40], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(b_SLOTS), %o0
        or %o0, %hm(b_SLOTS), %o0
        sllx %o0, 32, %o0
        sethi %lm(b_SLOTS), %g5
        or %g5, %lo(b_SLOTS), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hi(0x40000), %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -8], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        sub %o1, %o0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        ble %xcc, . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be %xcc, L86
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
L86:
        stx %o0, [%g4 + -48]
L87:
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
        be %xcc, L89
        nop
        ba %xcc, L88
        nop
L89:
        ldx [%g4 + -48], %o0
        cmp %o0, 0
        be %xcc, L93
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
L93:
        cmp %o0, 0
        be %xcc, L91
        nop
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -24], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -56], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        stb %o0, [%o1]
L91:
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + -24]
        ba %xcc, L87
        nop
L88:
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
        bne %xcc, L96
        nop
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -32], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne %xcc, . + 12
        nop
        mov 0, %o0
L96:
        cmp %o0, 0
        be %xcc, L94
        nop
        sethi %hh(s_26), %o0
        or %o0, %hm(s_26), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_26), %g5
        or %g5, %lo(s_26), %g5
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
L94:
L97:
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
        be %xcc, L98
        nop
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -24], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        stb %o0, [%o1]
        ldx [%g4 + -24], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + -24]
        ba %xcc, L97
        nop
L98:
        ldx [%g4 + -8], %o0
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
        ldx [%g4 + -8], %o0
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
        ldx [%g4 + -8], %o0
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
        ldx [%g4 + -8], %o0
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
        ldx [%g4 + -8], %o0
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
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        ldx [%g4 + -40], %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(b_SLOTS), %o0
        or %o0, %hm(b_SLOTS), %o0
        sllx %o0, 32, %o0
        sethi %lm(b_SLOTS), %g5
        or %g5, %lo(b_SLOTS), %g5
        or %o0, %g5, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        sub %o1, %o0, %o0
        sethi %hh(g_USED), %g1
        or %g1, %hm(g_USED), %g1
        sllx %g1, 32, %g1
        sethi %lm(g_USED), %g5
        or %g5, %lo(g_USED), %g5
        or %g1, %g5, %g1
        stx %o0, [%g1 + 0]
        sethi %hh(s_27), %o0
        or %o0, %hm(s_27), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_27), %g5
        or %g5, %lo(s_27), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 8, %g3
        ldx [%g4 + -8], %o0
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
        sethi %hh(s_28), %o0
        or %o0, %hm(s_28), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_28), %g5
        or %g5, %lo(s_28), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 8, %g3
        ldx [%g4 + -32], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_putn
        nop
        add %g3, 8, %g3
        sethi %hh(s_29), %o0
        or %o0, %hm(s_29), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_29), %g5
        or %g5, %lo(s_29), %g5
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
L99:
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
        be %xcc, L101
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
        sethi %hh(s_30), %o0
        or %o0, %hm(s_30), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_30), %g5
        or %g5, %lo(s_30), %g5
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
L100:
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + -8]
        ba %xcc, L99
        nop
L101:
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
        sethi %hh(s_31), %o0
        or %o0, %hm(s_31), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_31), %g5
        or %g5, %lo(s_31), %g5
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
L102:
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
        be %xcc, L104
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
        be %xcc, L107
        nop
        ldx [%g4 + -16], %o0
        ldx [%o0 + 0], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(s_32), %o0
        or %o0, %hm(s_32), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_32), %g5
        or %g5, %lo(s_32), %g5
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
L107:
        cmp %o0, 0
        be %xcc, L105
        nop
        sethi %hh(s_30), %o0
        or %o0, %hm(s_30), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_30), %g5
        or %g5, %lo(s_30), %g5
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
        sethi %hh(s_33), %o0
        or %o0, %hm(s_33), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_33), %g5
        or %g5, %lo(s_33), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_run
        nop
        add %g3, 16, %g3
L105:
L103:
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + -8]
        ba %xcc, L102
        nop
L104:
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
L108:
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
        be %xcc, L110
        nop
        ba %xcc, L108
        nop
L110:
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
        be %xcc, L112
        nop
        ba %xcc, L109
        nop
L112:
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
        bne %xcc, L116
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
L116:
        cmp %o0, 0
        be %xcc, L114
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
        be %xcc, L117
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
L117:
        ba %xcc, L108
        nop
L114:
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
        be %xcc, L121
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
L121:
        cmp %o0, 0
        be %xcc, L119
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
L119:
        ba %xcc, L108
        nop
L109:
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
L122:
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
        be %xcc, L124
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
L124:
        cmp %o0, 0
        be %xcc, L123
        nop
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + -8]
        ba %xcc, L122
        nop
L123:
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
        be %xcc, L125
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
L127:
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
        be %xcc, L128
        nop
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + -8]
        ba %xcc, L127
        nop
L128:
L125:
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
        be %xcc, L129
        nop
        mov 1, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L129:
        sethi %hh(b_LINE), %o0
        or %o0, %hm(b_LINE), %o0
        sllx %o0, 32, %o0
        sethi %lm(b_LINE), %g5
        or %g5, %lo(b_LINE), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(s_34), %o0
        or %o0, %hm(s_34), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_34), %g5
        or %g5, %lo(s_34), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_same
        nop
        add %g3, 16, %g3
        cmp %o0, 0
        be %xcc, L131
        nop
        sethi %hh(s_35), %o0
        or %o0, %hm(s_35), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_35), %g5
        or %g5, %lo(s_35), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 8, %g3
        sethi %hh(s_36), %o0
        or %o0, %hm(s_36), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_36), %g5
        or %g5, %lo(s_36), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 8, %g3
        sethi %hh(s_37), %o0
        or %o0, %hm(s_37), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_37), %g5
        or %g5, %lo(s_37), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 8, %g3
        sethi %hh(s_38), %o0
        or %o0, %hm(s_38), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_38), %g5
        or %g5, %lo(s_38), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 8, %g3
        sethi %hh(s_39), %o0
        or %o0, %hm(s_39), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_39), %g5
        or %g5, %lo(s_39), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 8, %g3
        sethi %hh(s_40), %o0
        or %o0, %hm(s_40), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_40), %g5
        or %g5, %lo(s_40), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 8, %g3
        sethi %hh(s_41), %o0
        or %o0, %hm(s_41), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_41), %g5
        or %g5, %lo(s_41), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 8, %g3
        sethi %hh(s_42), %o0
        or %o0, %hm(s_42), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_42), %g5
        or %g5, %lo(s_42), %g5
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
L131:
        sethi %hh(b_LINE), %o0
        or %o0, %hm(b_LINE), %o0
        sllx %o0, 32, %o0
        sethi %lm(b_LINE), %g5
        or %g5, %lo(b_LINE), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(s_43), %o0
        or %o0, %hm(s_43), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_43), %g5
        or %g5, %lo(s_43), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_same
        nop
        add %g3, 16, %g3
        cmp %o0, 0
        be %xcc, L133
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
L133:
        sethi %hh(b_LINE), %o0
        or %o0, %hm(b_LINE), %o0
        sllx %o0, 32, %o0
        sethi %lm(b_LINE), %g5
        or %g5, %lo(b_LINE), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(s_44), %o0
        or %o0, %hm(s_44), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_44), %g5
        or %g5, %lo(s_44), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_same
        nop
        add %g3, 16, %g3
        cmp %o0, 0
        be %xcc, L135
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
L135:
        sethi %hh(b_LINE), %o0
        or %o0, %hm(b_LINE), %o0
        sllx %o0, 32, %o0
        sethi %lm(b_LINE), %g5
        or %g5, %lo(b_LINE), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(s_45), %o0
        or %o0, %hm(s_45), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_45), %g5
        or %g5, %lo(s_45), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_same
        nop
        add %g3, 16, %g3
        cmp %o0, 0
        be %xcc, L137
        nop
        mov 0, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L137:
        sethi %hh(b_LINE), %o0
        or %o0, %hm(b_LINE), %o0
        sllx %o0, 32, %o0
        sethi %lm(b_LINE), %g5
        or %g5, %lo(b_LINE), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(s_46), %o0
        or %o0, %hm(s_46), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_46), %g5
        or %g5, %lo(s_46), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_same
        nop
        add %g3, 16, %g3
        cmp %o0, 0
        be %xcc, L139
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
L139:
        sethi %hh(b_LINE), %o0
        or %o0, %hm(b_LINE), %o0
        sllx %o0, 32, %o0
        sethi %lm(b_LINE), %g5
        or %g5, %lo(b_LINE), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(s_47), %o0
        or %o0, %hm(s_47), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_47), %g5
        or %g5, %lo(s_47), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_same
        nop
        add %g3, 16, %g3
        cmp %o0, 0
        be %xcc, L141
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
L141:
        sethi %hh(b_LINE), %o0
        or %o0, %hm(b_LINE), %o0
        sllx %o0, 32, %o0
        sethi %lm(b_LINE), %g5
        or %g5, %lo(b_LINE), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(s_48), %o0
        or %o0, %hm(s_48), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_48), %g5
        or %g5, %lo(s_48), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_same
        nop
        add %g3, 16, %g3
        cmp %o0, 0
        bne %xcc, L145
        nop
        sethi %hh(b_LINE), %o0
        or %o0, %hm(b_LINE), %o0
        sllx %o0, 32, %o0
        sethi %lm(b_LINE), %g5
        or %g5, %lo(b_LINE), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(s_49), %o0
        or %o0, %hm(s_49), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_49), %g5
        or %g5, %lo(s_49), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_same
        nop
        add %g3, 16, %g3
L145:
        cmp %o0, 0
        be %xcc, L143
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
        be %xcc, L146
        nop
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
        ba %xcc, L147
        nop
L146:
        sethi %hh(b_LINE), %o0
        or %o0, %hm(b_LINE), %o0
        sllx %o0, 32, %o0
        sethi %lm(b_LINE), %g5
        or %g5, %lo(b_LINE), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(s_49), %o0
        or %o0, %hm(s_49), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_49), %g5
        or %g5, %lo(s_49), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_same
        nop
        add %g3, 16, %g3
        cmp %o0, 0
        be %xcc, L148
        nop
        sethi %hh(s_51), %o0
        or %o0, %hm(s_51), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_51), %g5
        or %g5, %lo(s_51), %g5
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
        sethi %hh(s_53), %o0
        or %o0, %hm(s_53), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_53), %g5
        or %g5, %lo(s_53), %g5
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
        ba %xcc, L149
        nop
L148:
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
        be %xcc, L150
        nop
        sethi %hh(s_54), %o0
        or %o0, %hm(s_54), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_54), %g5
        or %g5, %lo(s_54), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 8, %g3
        ba %xcc, L151
        nop
L150:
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
L151:
L149:
L147:
        mov 1, %o0
        mov %g4, %g3
        ldx [%g3 + 0], %g4
        ldx [%g3 + 8], %g1
        mov %g1, %o7
        add %g3, 16, %g3
        retl
        nop
L143:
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
        sethi %hh(s_55), %o0
        or %o0, %hm(s_55), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_55), %g5
        or %g5, %lo(s_55), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_same
        nop
        add %g3, 16, %g3
        cmp %o0, 0
        be %xcc, L152
        nop
        ldx [%g4 + -8], %o0
        stx %o0, [%g4 + -16]
L154:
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
        be %xcc, L156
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
L156:
        cmp %o0, 0
        be %xcc, L155
        nop
        ldx [%g4 + -8], %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 1, %o0
        ldx [%g3 + 0], %o1
        add %g3, 8, %g3
        add %o1, %o0, %o0
        stx %o0, [%g4 + -8]
        ba %xcc, L154
        nop
L155:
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
        be %xcc, L157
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
L157:
L152:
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
        be %xcc, L159
        nop
        sethi %hh(s_56), %o0
        or %o0, %hm(s_56), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_56), %g5
        or %g5, %lo(s_56), %g5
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
L159:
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
        sethi %hh(s_57), %o0
        or %o0, %hm(s_57), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_57), %g5
        or %g5, %lo(s_57), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(s_58), %o0
        or %o0, %hm(s_58), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_58), %g5
        or %g5, %lo(s_58), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(s_59), %o0
        or %o0, %hm(s_59), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_59), %g5
        or %g5, %lo(s_59), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(s_60), %o0
        or %o0, %hm(s_60), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_60), %g5
        or %g5, %lo(s_60), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_put
        nop
        add %g3, 40, %g3
        sethi %hh(s_61), %o0
        or %o0, %hm(s_61), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_61), %g5
        or %g5, %lo(s_61), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(s_58), %o0
        or %o0, %hm(s_58), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_58), %g5
        or %g5, %lo(s_58), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(s_62), %o0
        or %o0, %hm(s_62), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_62), %g5
        or %g5, %lo(s_62), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(s_63), %o0
        or %o0, %hm(s_63), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_63), %g5
        or %g5, %lo(s_63), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        call f_put
        nop
        add %g3, 40, %g3
        sethi %hh(s_64), %o0
        or %o0, %hm(s_64), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_64), %g5
        or %g5, %lo(s_64), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(s_65), %o0
        or %o0, %hm(s_65), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_65), %g5
        or %g5, %lo(s_65), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(s_66), %o0
        or %o0, %hm(s_66), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_66), %g5
        or %g5, %lo(s_66), %g5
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
        sethi %hh(s_67), %o0
        or %o0, %hm(s_67), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_67), %g5
        or %g5, %lo(s_67), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(s_65), %o0
        or %o0, %hm(s_65), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_65), %g5
        or %g5, %lo(s_65), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(s_68), %o0
        or %o0, %hm(s_68), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_68), %g5
        or %g5, %lo(s_68), %g5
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
        sethi %hh(s_69), %o0
        or %o0, %hm(s_69), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_69), %g5
        or %g5, %lo(s_69), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(s_65), %o0
        or %o0, %hm(s_65), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_65), %g5
        or %g5, %lo(s_65), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(s_70), %o0
        or %o0, %hm(s_70), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_70), %g5
        or %g5, %lo(s_70), %g5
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
        sethi %hh(s_71), %o0
        or %o0, %hm(s_71), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_71), %g5
        or %g5, %lo(s_71), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(s_65), %o0
        or %o0, %hm(s_65), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_65), %g5
        or %g5, %lo(s_65), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(s_72), %o0
        or %o0, %hm(s_72), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_72), %g5
        or %g5, %lo(s_72), %g5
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
        sethi %hh(s_73), %o0
        or %o0, %hm(s_73), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_73), %g5
        or %g5, %lo(s_73), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(s_65), %o0
        or %o0, %hm(s_65), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_65), %g5
        or %g5, %lo(s_65), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(s_74), %o0
        or %o0, %hm(s_74), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_74), %g5
        or %g5, %lo(s_74), %g5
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
        sethi %hh(s_75), %o0
        or %o0, %hm(s_75), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_75), %g5
        or %g5, %lo(s_75), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(s_65), %o0
        or %o0, %hm(s_65), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_65), %g5
        or %g5, %lo(s_65), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(s_76), %o0
        or %o0, %hm(s_76), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_76), %g5
        or %g5, %lo(s_76), %g5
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
        sethi %hh(s_77), %o0
        or %o0, %hm(s_77), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_77), %g5
        or %g5, %lo(s_77), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(s_65), %o0
        or %o0, %hm(s_65), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_65), %g5
        or %g5, %lo(s_65), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(s_78), %o0
        or %o0, %hm(s_78), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_78), %g5
        or %g5, %lo(s_78), %g5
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
        sethi %hh(s_32), %o0
        or %o0, %hm(s_32), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_32), %g5
        or %g5, %lo(s_32), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(s_65), %o0
        or %o0, %hm(s_65), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_65), %g5
        or %g5, %lo(s_65), %g5
        or %o0, %g5, %o0
        add %g3, -8, %g3
        stx %o0, [%g3 + 0]
        sethi %hh(s_79), %o0
        or %o0, %hm(s_79), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_79), %g5
        or %g5, %lo(s_79), %g5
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
        sethi %hh(s_80), %o0
        or %o0, %hm(s_80), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_80), %g5
        or %g5, %lo(s_80), %g5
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
        call f_selftest
        nop
L161:
        sethi %hh(s_83), %o0
        or %o0, %hm(s_83), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_83), %g5
        or %g5, %lo(s_83), %g5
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
        be %xcc, L163
        nop
        ba %xcc, L162
        nop
L163:
        ba %xcc, L161
        nop
L162:
        sethi %hh(s_84), %o0
        or %o0, %hm(s_84), %o0
        sllx %o0, 32, %o0
        sethi %lm(s_84), %g5
        or %g5, %lo(s_84), %g5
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
        .ascii ": an object with no socket (show it, or read its meta)."; .byte 0
s_2:
        .ascii "Hello from an object of NinuxOS on "; .byte 0
s_3:
        .ascii "."; .byte 0
s_4:
        .ascii "Primes below 100:"; .byte 0
s_5:
        .ascii "Fibonacci:"; .byte 0
s_6:
        .ascii "1 + 2 + ... + 100 = "; .byte 0
s_7:
        .ascii "Ten discs of Hanoi moved in "; .byte 0
s_8:
        .ascii " moves."; .byte 0
s_9:
        .ascii "functional objects"; .byte 0
s_10:
        .ascii "Its letters in order: ["; .byte 0
s_11:
        .ascii "]"; .byte 0
s_12:
        .ascii "A word of this machine: "; .byte 0
s_13:
        .ascii " bits. 7 * -6 = "; .byte 0
s_14:
        .ascii ", 1 << 12 = "; .byte 0
s_15:
        .ascii ", 30000 >> 3 = "; .byte 0
s_16:
        .ascii ", 30000 // 7 = "; .byte 0
s_17:
        .ascii ", 30000 % 7 = "; .byte 0
s_18:
        .ascii ", 12 ^ 7 = "; .byte 0
s_19:
        .ascii ", ~12 = "; .byte 0
s_20:
        .ascii "This machine runs code only from where nothing can be written: no object can come later."; .byte 0
s_21:
        .ascii "An object that comes now is to lie at "; .byte 0
s_22:
        .ascii "; "; .byte 0
s_23:
        .ascii " bytes are free."; .byte 0
s_24:
        .ascii "Send the object: two hex letters a byte, a full stop after the last."; .byte 0
s_25:
        .ascii "That was too short to be an object."; .byte 0
s_26:
        .ascii "Not taken: not an object made for this machine and this place (ask `room`), or the cabinet is full."; .byte 0
s_27:
        .ascii "Taken into the cabinet: "; .byte 0
s_28:
        .ascii ", "; .byte 0
s_29:
        .ascii " bytes."; .byte 0
s_30:
        .ascii "  "; .byte 0
s_31:
        .ascii "Self-test: every program of the cabinet is called."; .byte 0
s_32:
        .ascii "echo"; .byte 0
s_33:
        .byte 0
s_34:
        .ascii "help"; .byte 0
s_35:
        .ascii "list            the objects of the cabinet"; .byte 0
s_36:
        .ascii "show NAME       the DATA of an object, if it is a text"; .byte 0
s_37:
        .ascii "meta NAME       its META"; .byte 0
s_38:
        .ascii "NAME [text]     the object called through its socket (also: run NAME)"; .byte 0
s_39:
        .ascii "selftest        every program called"; .byte 0
s_40:
        .ascii "room            where an object that comes later is to lie"; .byte 0
s_41:
        .ascii "load            an object taken from the serial line into the cabinet"; .byte 0
s_42:
        .ascii "off             the machine stops"; .byte 0
s_43:
        .ascii "list"; .byte 0
s_44:
        .ascii "selftest"; .byte 0
s_45:
        .ascii "off"; .byte 0
s_46:
        .ascii "room"; .byte 0
s_47:
        .ascii "load"; .byte 0
s_48:
        .ascii "show"; .byte 0
s_49:
        .ascii "meta"; .byte 0
s_50:
        .ascii "No such object in the cabinet."; .byte 0
s_51:
        .ascii "name:"; .byte 0
s_52:
        .ascii "  type:"; .byte 0
s_53:
        .ascii "  what:"; .byte 0
s_54:
        .ascii "That object has no text as DATA (it is a program: type its name)."; .byte 0
s_55:
        .ascii "run"; .byte 0
s_56:
        .ascii "Not a word of the shell and not an object of the cabinet ('help' lists the words)."; .byte 0
s_57:
        .ascii "readme"; .byte 0
s_58:
        .ascii "text"; .byte 0
s_59:
        .ascii "what this is"; .byte 0
s_60:
        .ascii "The seed of NinuxOS: a cabinet of objects and a shell, from one source, on this machine."; .byte 0
s_61:
        .ascii "rules"; .byte 0
s_62:
        .ascii "the rules of the system"; .byte 0
s_63:
        .ascii "Objects, not files. Open by presumption. Nothing between the user and what the machine can do."; .byte 0
s_64:
        .ascii "hello"; .byte 0
s_65:
        .ascii "app"; .byte 0
s_66:
        .ascii "a greeting"; .byte 0
s_67:
        .ascii "primes"; .byte 0
s_68:
        .ascii "the primes below 100"; .byte 0
s_69:
        .ascii "fib"; .byte 0
s_70:
        .ascii "23 numbers of Fibonacci"; .byte 0
s_71:
        .ascii "total"; .byte 0
s_72:
        .ascii "1 + 2 + ... + 100"; .byte 0
s_73:
        .ascii "hanoi"; .byte 0
s_74:
        .ascii "ten discs moved, the moves counted"; .byte 0
s_75:
        .ascii "sort"; .byte 0
s_76:
        .ascii "the letters of a text put in order"; .byte 0
s_77:
        .ascii "bits"; .byte 0
s_78:
        .ascii "the word of this machine and its arithmetic"; .byte 0
s_79:
        .ascii "what was typed, said back"; .byte 0
s_80:
        .ascii "NinuxOS seed 0.2 - Functional Objects (DATA + META + SOCKETS) on "; .byte 0
s_81:
        .ascii "Cabinet: "; .byte 0
s_82:
        .ascii " objects. Type 'help'."; .byte 0
s_83:
        .ascii "ninux> "; .byte 0
s_84:
        .ascii "The machine stops."; .byte 0
        .balign 8
load_end:

        .bss
b_CAB: .skip 640
b_LINE: .skip 80
b_WORK: .skip 32
b_SLOTS: .skip 262144
g_COUNT: .skip 8
g_MOVES: .skip 8
g_USED: .skip 8
boot_stack: .skip 65536
boot_stack_top: .skip 0
