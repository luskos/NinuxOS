# Seed.asmo for SPARC V8 (LEON3)
# written by py2asm for many machines (pyton/py2many.py), in the syntax of GNU as.
# The bytes of the image were packed by the same back that wrote this text.

        .text
boot:
        sethi %hi(boot_stack_top), %g3
        or %g3, %lo(boot_stack_top), %g3
        call f___start
        nop
halted:
        ba halted
        nop
f___start:
        add %g3, -8, %g3
        mov %o7, %g1
        st %g1, [%g3 + 4]
        st %g4, [%g3 + 0]
        mov %g3, %g4
        mov 2, %o0
        sethi %hi(g_OWNER), %g1
        or %g1, %lo(g_OWNER), %g1
        st %o0, [%g1 + 0]
        call f_main
        nop
        ba halted
        nop
f___putc:
        add %g3, -8, %g3
        mov %o7, %g1
        st %g1, [%g3 + 4]
        st %g4, [%g3 + 0]
        mov %g3, %g4
        sethi %hi(0x80000108), %o0
        or %o0, 0x108, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 3, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        st %o0, [%o1 + 0]
        sethi %hi(0x80000100), %o0
        or %o0, 0x100, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + 8], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        st %o0, [%o1 + 0]
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
f___getc:
        add %g3, -8, %g3
        mov %o7, %g1
        st %g1, [%g3 + 4]
        st %g4, [%g3 + 0]
        mov %g3, %g4
        sethi %hi(0x80000108), %o0
        or %o0, 0x108, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 3, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        st %o0, [%o1 + 0]
        sethi %hi(0x80000104), %o0
        or %o0, 0x104, %o0
        ld [%o0 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        and %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L1
        nop
        mov -1, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L1:
        sethi %hi(0x80000100), %o0
        or %o0, 0x100, %o0
        ld [%o0 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 255, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        and %o1, %o0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
f_tm_puts:
        add %g3, -8, %g3
        mov %o7, %g1
        st %g1, [%g3 + 4]
        st %g4, [%g3 + 0]
        mov %g3, %g4
L3:
        ld [%g4 + 8], %o0
        ldub [%o0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L4
        nop
        ld [%g4 + 8], %o0
        ldub [%o0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f___putc
        nop
        add %g3, 4, %g3
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + 8]
        ba L3
        nop
L4:
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
f_tm_putn:
        add %g3, -8, %g3
        mov %o7, %g1
        st %g1, [%g3 + 4]
        st %g4, [%g3 + 0]
        mov %g3, %g4
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 10, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bge . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L5
        nop
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 10, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        wr %g0, %g0, %y
        nop
        nop
        nop
        sdiv %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_putn
        nop
        add %g3, 4, %g3
L5:
        mov 48, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 10, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        wr %g0, %g0, %y
        nop
        nop
        nop
        sdiv %o1, %o0, %g2
        smul %g2, %o0, %g2
        sub %o1, %g2, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f___putc
        nop
        add %g3, 4, %g3
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
f_tm_nl:
        add %g3, -8, %g3
        mov %o7, %g1
        st %g1, [%g3 + 4]
        st %g4, [%g3 + 0]
        mov %g3, %g4
        mov 13, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f___putc
        nop
        add %g3, 4, %g3
        mov 10, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f___putc
        nop
        add %g3, 4, %g3
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
f_tm_head:
        add %g3, -8, %g3
        mov %o7, %g1
        st %g1, [%g3 + 4]
        st %g4, [%g3 + 0]
        mov %g3, %g4
        mov 32, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
f_tm_seal:
        add %g3, -8, %g3
        mov %o7, %g1
        st %g1, [%g3 + 4]
        st %g4, [%g3 + 0]
        mov %g3, %g4
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 4, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 8, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        xor %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 12, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        xor %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 16, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        xor %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(0x5b4e), %o0
        or %o0, 0x34e, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        xor %o1, %o0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
f_tm_write:
        add %g3, -8, %g3
        mov %o7, %g1
        st %g1, [%g3 + 4]
        st %g4, [%g3 + 0]
        mov %g3, %g4
        ld [%g4 + 24], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(0x5b4e), %o0
        or %o0, 0x34e, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        st %o0, [%o1 + 0]
        ld [%g4 + 24], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 4, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + 20], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        st %o0, [%o1 + 0]
        ld [%g4 + 24], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 8, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + 16], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        st %o0, [%o1 + 0]
        ld [%g4 + 24], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 12, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + 12], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        st %o0, [%o1 + 0]
        ld [%g4 + 24], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 16, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + 8], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        st %o0, [%o1 + 0]
        ld [%g4 + 24], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 20, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + 24], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_seal
        nop
        add %g3, 4, %g3
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        st %o0, [%o1 + 0]
        ld [%g4 + 24], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + 20], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 8, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        sub %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + 20], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        st %o0, [%o1 + 0]
        ld [%g4 + 24], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + 20], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 4, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        sub %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(0x5d4e), %o0
        or %o0, 0x14e, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        st %o0, [%o1 + 0]
        ld [%g4 + 24], %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
f_tm_fill:
        add %g3, -8, %g3
        mov %o7, %g1
        st %g1, [%g3 + 4]
        st %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -8, %g3
        mov 0, %o0
        st %o0, [%g4 + -4]
        ld [%g4 + 12], %o0
        st %o0, [%g4 + -8]
L7:
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -8], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L9
        nop
        ld [%g4 + 16], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -4], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + 8], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        stb %o0, [%o1]
L8:
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -4]
        ba L7
        nop
L9:
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
f_tm_start:
        add %g3, -8, %g3
        mov %o7, %g1
        st %g1, [%g3 + 4]
        st %g4, [%g3 + 0]
        mov %g3, %g4
        ld [%g4 + 12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 15, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov -16, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        and %o1, %o0, %o0
        sethi %hi(g_TM_FROM), %g1
        or %g1, %lo(g_TM_FROM), %g1
        st %o0, [%g1 + 0]
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 16, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        sub %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov -16, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        and %o1, %o0, %o0
        sethi %hi(g_TM_BYTES), %g1
        or %g1, %lo(g_TM_BYTES), %g1
        st %o0, [%g1 + 0]
        mov 0, %o0
        sethi %hi(g_TM_FAULTS), %g1
        or %g1, %lo(g_TM_FAULTS), %g1
        st %o0, [%g1 + 0]
        sethi %hi(g_TM_BYTES), %g1
        or %g1, %lo(g_TM_BYTES), %g1
        ld [%g1 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 256, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L10
        nop
        mov 0, %o0
        sethi %hi(g_TM_BYTES), %g1
        or %g1, %lo(g_TM_BYTES), %g1
        st %o0, [%g1 + 0]
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L10:
        sethi %hi(g_TM_FROM), %g1
        or %g1, %lo(g_TM_FROM), %g1
        ld [%g1 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(g_TM_BYTES), %g1
        or %g1, %lo(g_TM_BYTES), %g1
        ld [%g1 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 229, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_fill
        nop
        add %g3, 12, %g3
        sethi %hi(g_TM_FROM), %g1
        or %g1, %lo(g_TM_FROM), %g1
        ld [%g1 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(g_TM_BYTES), %g1
        or %g1, %lo(g_TM_BYTES), %g1
        ld [%g1 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_write
        nop
        add %g3, 20, %g3
        sethi %hi(g_TM_BYTES), %g1
        or %g1, %lo(g_TM_BYTES), %g1
        ld [%g1 + 0], %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
f_tm_inside:
        add %g3, -8, %g3
        mov %o7, %g1
        st %g1, [%g3 + 4]
        st %g4, [%g3 + 0]
        mov %g3, %g4
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_head
        nop
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
f_tm_holds:
        add %g3, -8, %g3
        mov %o7, %g1
        st %g1, [%g3 + 4]
        st %g4, [%g3 + 0]
        mov %g3, %g4
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 4, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_head
        nop
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        sub %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 8, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        sub %o1, %o0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
f_tm_sound:
        add %g3, -8, %g3
        mov %o7, %g1
        st %g1, [%g3 + 4]
        st %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -4, %g3
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 4, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        st %o0, [%g4 + -4]
        ld [%g4 + 8], %o0
        ld [%o0 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(0x5b4e), %o0
        or %o0, 0x34e, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        bne L14
        nop
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 20, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_seal
        nop
        add %g3, 4, %g3
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne . + 12
        nop
        mov 0, %o0
L14:
        cmp %o0, 0
        be L12
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L12:
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_head
        nop
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 8, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        bne L17
        nop
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(g_TM_BYTES), %g1
        or %g1, %lo(g_TM_BYTES), %g1
        ld [%g1 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(g_TM_FROM), %g1
        or %g1, %lo(g_TM_FROM), %g1
        ld [%g1 + 0], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        sub %o1, %o0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        sub %o1, %o0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bg . + 12
        nop
        mov 0, %o0
L17:
        cmp %o0, 0
        be L15
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L15:
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -4], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 8, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        sub %o1, %o0, %o0
        ld [%o0 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -4], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L18
        nop
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -4], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 4, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        sub %o1, %o0, %o0
        ld [%o0 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(0x5d4e), %o0
        or %o0, 0x14e, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
L18:
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
f_tm_next:
        add %g3, -8, %g3
        mov %o7, %g1
        st %g1, [%g3 + 4]
        st %g4, [%g3 + 0]
        mov %g3, %g4
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_sound
        nop
        add %g3, 4, %g3
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L21
        nop
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 20, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_seal
        nop
        add %g3, 4, %g3
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne . + 12
        nop
        mov 0, %o0
L21:
        cmp %o0, 0
        be L19
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L19:
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 4, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + 8]
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(g_TM_FROM), %g1
        or %g1, %lo(g_TM_FROM), %g1
        ld [%g1 + 0], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        sub %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(g_TM_BYTES), %g1
        or %g1, %lo(g_TM_BYTES), %g1
        ld [%g1 + 0], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bge . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L22
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L22:
        ld [%g4 + 8], %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
f_tm_find:
        add %g3, -8, %g3
        mov %o7, %g1
        st %g1, [%g3 + 4]
        st %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -4, %g3
        sethi %hi(g_TM_BYTES), %g1
        or %g1, %lo(g_TM_BYTES), %g1
        ld [%g1 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L24
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L24:
        sethi %hi(g_TM_FROM), %g1
        or %g1, %lo(g_TM_FROM), %g1
        ld [%g1 + 0], %o0
        st %o0, [%g4 + -4]
L26:
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L27
        nop
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -4], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        sub %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bge . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L30
        nop
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -4], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        sub %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 4, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl . + 12
        nop
        mov 0, %o0
L30:
        cmp %o0, 0
        be L28
        nop
        ld [%g4 + -4], %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L28:
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_next
        nop
        add %g3, 4, %g3
        st %o0, [%g4 + -4]
        ba L26
        nop
L27:
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
f_tm_free:
        add %g3, -8, %g3
        mov %o7, %g1
        st %g1, [%g3 + 4]
        st %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -8, %g3
        mov 0, %o0
        st %o0, [%g4 + -4]
        sethi %hi(g_TM_FROM), %g1
        or %g1, %lo(g_TM_FROM), %g1
        ld [%g1 + 0], %o0
        st %o0, [%g4 + -8]
L31:
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L33
        nop
        sethi %hi(g_TM_BYTES), %g1
        or %g1, %lo(g_TM_BYTES), %g1
        ld [%g1 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne . + 12
        nop
        mov 0, %o0
L33:
        cmp %o0, 0
        be L32
        nop
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 8, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L34
        nop
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_holds
        nop
        add %g3, 4, %g3
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -4]
L34:
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_next
        nop
        add %g3, 4, %g3
        st %o0, [%g4 + -8]
        ba L31
        nop
L32:
        ld [%g4 + -4], %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
f_tm_largest:
        add %g3, -8, %g3
        mov %o7, %g1
        st %g1, [%g3 + 4]
        st %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -8, %g3
        mov 0, %o0
        st %o0, [%g4 + -4]
        sethi %hi(g_TM_FROM), %g1
        or %g1, %lo(g_TM_FROM), %g1
        ld [%g1 + 0], %o0
        st %o0, [%g4 + -8]
L36:
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L38
        nop
        sethi %hi(g_TM_BYTES), %g1
        or %g1, %lo(g_TM_BYTES), %g1
        ld [%g1 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne . + 12
        nop
        mov 0, %o0
L38:
        cmp %o0, 0
        be L37
        nop
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 8, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L41
        nop
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        bne L42
        nop
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_holds
        nop
        add %g3, 4, %g3
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_holds
        nop
        add %g3, 4, %g3
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bg . + 12
        nop
        mov 0, %o0
L42:
L41:
        cmp %o0, 0
        be L39
        nop
        ld [%g4 + -8], %o0
        st %o0, [%g4 + -4]
L39:
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_next
        nop
        add %g3, 4, %g3
        st %o0, [%g4 + -8]
        ba L36
        nop
L37:
        ld [%g4 + -4], %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
f_tm_may:
        add %g3, -8, %g3
        mov %o7, %g1
        st %g1, [%g3 + 4]
        st %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -4, %g3
        call f_tm_free
        nop
        st %o0, [%g4 + -4]
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L43
        nop
        ld [%g4 + -4], %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L43:
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(0x1000), %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        sub %o1, %o0, %o0
        st %o0, [%g4 + -4]
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L45
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L45:
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 4, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        wr %g0, %g0, %y
        nop
        nop
        nop
        sdiv %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 3, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        smul %o1, %o0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
f_tm_give:
        add %g3, -8, %g3
        mov %o7, %g1
        st %g1, [%g3 + 4]
        st %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -32, %g3
        sethi %hi(g_TM_BYTES), %g1
        or %g1, %lo(g_TM_BYTES), %g1
        ld [%g1 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        bne L49
        nop
        ld [%g4 + 20], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        bne L49
        nop
        ld [%g4 + 24], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        bne L49
        nop
        ld [%g4 + 20], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + 24], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_may
        nop
        add %g3, 4, %g3
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bg . + 12
        nop
        mov 0, %o0
L49:
        cmp %o0, 0
        be L47
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L47:
        call f_tm_head
        nop
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + 20], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 8, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 15, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov -16, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        and %o1, %o0, %o0
        st %o0, [%g4 + -4]
        sethi %hi(g_TM_FROM), %g1
        or %g1, %lo(g_TM_FROM), %g1
        ld [%g1 + 0], %o0
        st %o0, [%g4 + -8]
L50:
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L51
        nop
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 8, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L54
        nop
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 4, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -4], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bge . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L54
        nop
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        bne L55
        nop
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_inside
        nop
        add %g3, 4, %g3
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + 8], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
L55:
L54:
        cmp %o0, 0
        be L52
        nop
        ba L51
        nop
L52:
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_next
        nop
        add %g3, 4, %g3
        st %o0, [%g4 + -8]
        ba L50
        nop
L51:
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L56
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L56:
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 4, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        st %o0, [%g4 + -12]
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -4], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        sub %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_head
        nop
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 8, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 16, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L58
        nop
        ld [%g4 + -12], %o0
        st %o0, [%g4 + -4]
L58:
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_inside
        nop
        add %g3, 4, %g3
        st %o0, [%g4 + -16]
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_head
        nop
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        sub %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 8, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        sub %o1, %o0, %o0
        st %o0, [%g4 + -20]
        mov 0, %o0
        st %o0, [%g4 + -24]
        mov 0, %o0
        st %o0, [%g4 + -28]
        ld [%g4 + -20], %o0
        st %o0, [%g4 + -32]
L60:
        ld [%g4 + -28], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -32], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L62
        nop
        ld [%g4 + -16], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -28], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ldub [%o0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 229, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L63
        nop
        mov 1, %o0
        st %o0, [%g4 + -24]
L63:
L61:
        ld [%g4 + -28], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -28]
        ba L60
        nop
L62:
        ld [%g4 + -24], %o0
        cmp %o0, 0
        be L65
        nop
        sethi %hi(g_TM_FAULTS), %g1
        or %g1, %lo(g_TM_FAULTS), %g1
        ld [%g1 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        sethi %hi(g_TM_FAULTS), %g1
        or %g1, %lo(g_TM_FAULTS), %g1
        st %o0, [%g1 + 0]
        sethi %hi(s_1), %o0
        or %o0, %lo(s_1), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_puts
        nop
        add %g3, 4, %g3
        call f_tm_nl
        nop
L65:
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -12], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L67
        nop
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -4], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -4], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        sub %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_write
        nop
        add %g3, 20, %g3
L67:
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + 24], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + 16], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + 12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_write
        nop
        add %g3, 20, %g3
        ld [%g4 + -16], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_head
        nop
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        sub %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 8, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        sub %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_fill
        nop
        add %g3, 12, %g3
        ld [%g4 + -16], %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
f_tm_take:
        add %g3, -8, %g3
        mov %o7, %g1
        st %g1, [%g3 + 4]
        st %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -20, %g3
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_find
        nop
        add %g3, 4, %g3
        st %o0, [%g4 + -4]
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        bne L71
        nop
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_inside
        nop
        add %g3, 4, %g3
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + 8], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        bne L71
        nop
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 8, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
L71:
        cmp %o0, 0
        be L69
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L69:
        ld [%g4 + -4], %o0
        st %o0, [%g4 + -8]
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 4, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        st %o0, [%g4 + -12]
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -12], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -16]
        ld [%g4 + -16], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(g_TM_FROM), %g1
        or %g1, %lo(g_TM_FROM), %g1
        ld [%g1 + 0], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        sub %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(g_TM_BYTES), %g1
        or %g1, %lo(g_TM_BYTES), %g1
        ld [%g1 + 0], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L74
        nop
        ld [%g4 + -16], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 8, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L74
        nop
        ld [%g4 + -16], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_sound
        nop
        add %g3, 4, %g3
L74:
        cmp %o0, 0
        be L72
        nop
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -16], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 4, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -12]
L72:
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(g_TM_FROM), %g1
        or %g1, %lo(g_TM_FROM), %g1
        ld [%g1 + 0], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L77
        nop
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 4, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        sub %o1, %o0, %o0
        ld [%o0 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(0x5d4e), %o0
        or %o0, 0x14e, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
L77:
        cmp %o0, 0
        be L75
        nop
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 8, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        sub %o1, %o0, %o0
        ld [%o0 + 0], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        sub %o1, %o0, %o0
        st %o0, [%g4 + -20]
        ld [%g4 + -20], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(g_TM_FROM), %g1
        or %g1, %lo(g_TM_FROM), %g1
        ld [%g1 + 0], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        sub %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bge . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L80
        nop
        ld [%g4 + -20], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_sound
        nop
        add %g3, 4, %g3
        cmp %o0, 0
        be L80
        nop
        ld [%g4 + -20], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 8, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
L80:
        cmp %o0, 0
        be L78
        nop
        ld [%g4 + -20], %o0
        st %o0, [%g4 + -8]
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -20], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 4, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -12]
L78:
L75:
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 229, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_fill
        nop
        add %g3, 12, %g3
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_write
        nop
        add %g3, 20, %g3
        mov 1, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
f_tm_hand:
        add %g3, -8, %g3
        mov %o7, %g1
        st %g1, [%g3 + 4]
        st %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -4, %g3
        ld [%g4 + 12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_find
        nop
        add %g3, 4, %g3
        st %o0, [%g4 + -4]
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        bne L83
        nop
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_inside
        nop
        add %g3, 4, %g3
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + 12], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        bne L83
        nop
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 8, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        bne L83
        nop
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl . + 12
        nop
        mov 0, %o0
L83:
        cmp %o0, 0
        be L81
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L81:
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 8, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + 8], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        st %o0, [%o1 + 0]
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 20, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_seal
        nop
        add %g3, 4, %g3
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        st %o0, [%o1 + 0]
        mov 1, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
f_tm_lock:
        add %g3, -8, %g3
        mov %o7, %g1
        st %g1, [%g3 + 4]
        st %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -4, %g3
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_find
        nop
        add %g3, 4, %g3
        st %o0, [%g4 + -4]
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        bne L86
        nop
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_inside
        nop
        add %g3, 4, %g3
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + 8], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        bne L86
        nop
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 12, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne . + 12
        nop
        mov 0, %o0
L86:
        cmp %o0, 0
        be L84
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L84:
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 12, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 3, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        st %o0, [%o1 + 0]
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 20, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_seal
        nop
        add %g3, 4, %g3
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        st %o0, [%o1 + 0]
        mov 1, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
f_tm_whose:
        add %g3, -8, %g3
        mov %o7, %g1
        st %g1, [%g3 + 4]
        st %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -4, %g3
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_find
        nop
        add %g3, 4, %g3
        st %o0, [%g4 + -4]
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L87
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L87:
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 8, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
f_tm_off:
        add %g3, -8, %g3
        mov %o7, %g1
        st %g1, [%g3 + 4]
        st %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -12, %g3
        mov 0, %o0
        st %o0, [%g4 + -4]
        mov 1, %o0
        st %o0, [%g4 + -8]
L89:
        ld [%g4 + -8], %o0
        cmp %o0, 0
        be L91
        nop
        sethi %hi(g_TM_BYTES), %g1
        or %g1, %lo(g_TM_BYTES), %g1
        ld [%g1 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne . + 12
        nop
        mov 0, %o0
L91:
        cmp %o0, 0
        be L90
        nop
        mov 0, %o0
        st %o0, [%g4 + -8]
        sethi %hi(g_TM_FROM), %g1
        or %g1, %lo(g_TM_FROM), %g1
        ld [%g1 + 0], %o0
        st %o0, [%g4 + -12]
L92:
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L93
        nop
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 8, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + 12], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L96
        nop
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        bne L97
        nop
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 16, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + 8], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
L97:
L96:
        cmp %o0, 0
        be L94
        nop
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_inside
        nop
        add %g3, 4, %g3
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_take
        nop
        add %g3, 4, %g3
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -4]
        mov 1, %o0
        st %o0, [%g4 + -8]
        ba L93
        nop
L94:
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_next
        nop
        add %g3, 4, %g3
        st %o0, [%g4 + -12]
        ba L92
        nop
L93:
        ba L89
        nop
L90:
        ld [%g4 + -4], %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
f_tm_leave:
        add %g3, -8, %g3
        mov %o7, %g1
        st %g1, [%g3 + 4]
        st %g4, [%g3 + 0]
        mov %g3, %g4
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 2, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L98
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L98:
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_off
        nop
        add %g3, 8, %g3
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
f_tm_end_call:
        add %g3, -8, %g3
        mov %o7, %g1
        st %g1, [%g3 + 4]
        st %g4, [%g3 + 0]
        mov %g3, %g4
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 2, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L100
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L100:
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_off
        nop
        add %g3, 8, %g3
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
f_tm_list:
        add %g3, -8, %g3
        mov %o7, %g1
        st %g1, [%g3 + 4]
        st %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -8, %g3
        sethi %hi(g_TM_BYTES), %g1
        or %g1, %lo(g_TM_BYTES), %g1
        ld [%g1 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L102
        nop
        sethi %hi(s_2), %o0
        or %o0, %lo(s_2), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_puts
        nop
        add %g3, 4, %g3
        call f_tm_nl
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L102:
        sethi %hi(g_TM_FROM), %g1
        or %g1, %lo(g_TM_FROM), %g1
        ld [%g1 + 0], %o0
        st %o0, [%g4 + -4]
L104:
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L105
        nop
        sethi %hi(s_3), %o0
        or %o0, %lo(s_3), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_puts
        nop
        add %g3, 4, %g3
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(g_TM_FROM), %g1
        or %g1, %lo(g_TM_FROM), %g1
        ld [%g1 + 0], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        sub %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_putn
        nop
        add %g3, 4, %g3
        sethi %hi(s_4), %o0
        or %o0, %lo(s_4), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_puts
        nop
        add %g3, 4, %g3
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 4, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_putn
        nop
        add %g3, 4, %g3
        sethi %hi(s_5), %o0
        or %o0, %lo(s_5), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_puts
        nop
        add %g3, 4, %g3
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 8, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L106
        nop
        sethi %hi(s_6), %o0
        or %o0, %lo(s_6), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_puts
        nop
        add %g3, 4, %g3
        ba L107
        nop
L106:
        sethi %hi(s_7), %o0
        or %o0, %lo(s_7), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_puts
        nop
        add %g3, 4, %g3
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 8, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_putn
        nop
        add %g3, 4, %g3
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 12, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        st %o0, [%g4 + -8]
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L108
        nop
        sethi %hi(s_8), %o0
        or %o0, %lo(s_8), %o0
        ba L109
        nop
L108:
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 2, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L110
        nop
        sethi %hi(s_9), %o0
        or %o0, %lo(s_9), %o0
        ba L111
        nop
L110:
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 3, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L112
        nop
        sethi %hi(s_10), %o0
        or %o0, %lo(s_10), %o0
        ba L113
        nop
L112:
        sethi %hi(s_11), %o0
        or %o0, %lo(s_11), %o0
L113:
L111:
L109:
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_puts
        nop
        add %g3, 4, %g3
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 16, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        st %o0, [%g4 + -8]
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L114
        nop
        sethi %hi(s_12), %o0
        or %o0, %lo(s_12), %o0
        ba L115
        nop
L114:
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 2, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L116
        nop
        sethi %hi(s_13), %o0
        or %o0, %lo(s_13), %o0
        ba L117
        nop
L116:
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 3, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L118
        nop
        sethi %hi(s_14), %o0
        or %o0, %lo(s_14), %o0
        ba L119
        nop
L118:
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 4, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L120
        nop
        sethi %hi(s_15), %o0
        or %o0, %lo(s_15), %o0
        ba L121
        nop
L120:
        sethi %hi(s_16), %o0
        or %o0, %lo(s_16), %o0
L121:
L119:
L117:
L115:
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_puts
        nop
        add %g3, 4, %g3
L107:
        call f_tm_nl
        nop
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_next
        nop
        add %g3, 4, %g3
        st %o0, [%g4 + -4]
        ba L104
        nop
L105:
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
f_tm_check:
        add %g3, -8, %g3
        mov %o7, %g1
        st %g1, [%g3 + 4]
        st %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -32, %g3
        mov 0, %o0
        st %o0, [%g4 + -4]
        mov 0, %o0
        st %o0, [%g4 + -8]
        sethi %hi(g_TM_FROM), %g1
        or %g1, %lo(g_TM_FROM), %g1
        ld [%g1 + 0], %o0
        st %o0, [%g4 + -12]
L122:
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L124
        nop
        sethi %hi(g_TM_BYTES), %g1
        or %g1, %lo(g_TM_BYTES), %g1
        ld [%g1 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne . + 12
        nop
        mov 0, %o0
L124:
        cmp %o0, 0
        be L123
        nop
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 4, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        st %o0, [%g4 + -16]
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_sound
        nop
        add %g3, 4, %g3
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L125
        nop
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -4]
        sethi %hi(s_17), %o0
        or %o0, %lo(s_17), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_puts
        nop
        add %g3, 4, %g3
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(g_TM_FROM), %g1
        or %g1, %lo(g_TM_FROM), %g1
        ld [%g1 + 0], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        sub %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_putn
        nop
        add %g3, 4, %g3
        ld [%g4 + -12], %o0
        ld [%o0 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(0x5b4e), %o0
        or %o0, 0x34e, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        bne L129
        nop
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 20, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_seal
        nop
        add %g3, 4, %g3
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne . + 12
        nop
        mov 0, %o0
L129:
        cmp %o0, 0
        be L127
        nop
        sethi %hi(s_18), %o0
        or %o0, %lo(s_18), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_puts
        nop
        add %g3, 4, %g3
        call f_tm_nl
        nop
        ld [%g4 + -4], %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L127:
        sethi %hi(s_19), %o0
        or %o0, %lo(s_19), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_puts
        nop
        add %g3, 4, %g3
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 8, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_putn
        nop
        add %g3, 4, %g3
        sethi %hi(s_20), %o0
        or %o0, %lo(s_20), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_puts
        nop
        add %g3, 4, %g3
        call f_tm_nl
        nop
        ba L126
        nop
L125:
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 8, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L130
        nop
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_inside
        nop
        add %g3, 4, %g3
        st %o0, [%g4 + -20]
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_holds
        nop
        add %g3, 4, %g3
        st %o0, [%g4 + -24]
        mov 0, %o0
        st %o0, [%g4 + -28]
        ld [%g4 + -24], %o0
        st %o0, [%g4 + -32]
L132:
        ld [%g4 + -28], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -32], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L134
        nop
        ld [%g4 + -20], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -28], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ldub [%o0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 229, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L135
        nop
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -4]
        sethi %hi(s_21), %o0
        or %o0, %lo(s_21), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_puts
        nop
        add %g3, 4, %g3
        ld [%g4 + -20], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -28], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(g_TM_FROM), %g1
        or %g1, %lo(g_TM_FROM), %g1
        ld [%g1 + 0], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        sub %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_putn
        nop
        add %g3, 4, %g3
        sethi %hi(s_22), %o0
        or %o0, %lo(s_22), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_puts
        nop
        add %g3, 4, %g3
        call f_tm_nl
        nop
        ba L134
        nop
L135:
L133:
        ld [%g4 + -28], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -28]
        ba L132
        nop
L134:
L130:
L126:
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -16], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -8]
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_next
        nop
        add %g3, 4, %g3
        st %o0, [%g4 + -12]
        ba L122
        nop
L123:
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(g_TM_BYTES), %g1
        or %g1, %lo(g_TM_BYTES), %g1
        ld [%g1 + 0], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L137
        nop
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -4]
        sethi %hi(s_23), %o0
        or %o0, %lo(s_23), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_puts
        nop
        add %g3, 4, %g3
        call f_tm_nl
        nop
L137:
        ld [%g4 + -4], %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
f_vt_at:
        add %g3, -8, %g3
        mov %o7, %g1
        st %g1, [%g3 + 4]
        st %g4, [%g3 + 0]
        mov %g3, %g4
        ld [%g4 + 12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 3, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 5, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        smul %o1, %o0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 4, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        smul %o1, %o0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
f_vt_new:
        add %g3, -8, %g3
        mov %o7, %g1
        st %g1, [%g3 + 4]
        st %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -4, %g3
        ld [%g4 + 12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 3, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 5, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        smul %o1, %o0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 4, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        smul %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 2, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 3, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_give
        nop
        add %g3, 20, %g3
        st %o0, [%g4 + -4]
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L139
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L139:
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(0x7b56), %o0
        or %o0, 0x356, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        st %o0, [%o1 + 0]
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 4, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + 8], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        st %o0, [%o1 + 0]
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 8, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        st %o0, [%o1 + 0]
        ld [%g4 + -4], %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
f_vt_set:
        add %g3, -8, %g3
        mov %o7, %g1
        st %g1, [%g3 + 4]
        st %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -4, %g3
        ld [%g4 + 24], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + 20], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_vt_at
        nop
        add %g3, 8, %g3
        st %o0, [%g4 + -4]
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + 16], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        st %o0, [%o1 + 0]
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 4, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + 12], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        st %o0, [%o1 + 0]
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 8, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + 8], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        st %o0, [%o1 + 0]
        ld [%g4 + 20], %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
f_vt_put:
        add %g3, -8, %g3
        mov %o7, %g1
        st %g1, [%g3 + 4]
        st %g4, [%g3 + 0]
        mov %g3, %g4
        ld [%g4 + 16], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + 12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_vt_at
        nop
        add %g3, 8, %g3
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 12, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + 8], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        st %o0, [%o1 + 0]
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
f_vt_get:
        add %g3, -8, %g3
        mov %o7, %g1
        st %g1, [%g3 + 4]
        st %g4, [%g3 + 0]
        mov %g3, %g4
        ld [%g4 + 12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_vt_at
        nop
        add %g3, 8, %g3
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 12, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
f_vt_row:
        add %g3, -8, %g3
        mov %o7, %g1
        st %g1, [%g3 + 4]
        st %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -8, %g3
        ld [%g4 + 16], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + 12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_vt_get
        nop
        add %g3, 8, %g3
        st %o0, [%g4 + -4]
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        bne L143
        nop
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_whose
        nop
        add %g3, 4, %g3
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + 8], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne . + 12
        nop
        mov 0, %o0
L143:
        cmp %o0, 0
        be L141
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L141:
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_find
        nop
        add %g3, 4, %g3
        st %o0, [%g4 + -8]
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        bne L146
        nop
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_inside
        nop
        add %g3, 4, %g3
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -4], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne . + 12
        nop
        mov 0, %o0
L146:
        cmp %o0, 0
        be L144
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L144:
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_holds
        nop
        add %g3, 4, %g3
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 4, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        wr %g0, %g0, %y
        nop
        nop
        nop
        sdiv %o1, %o0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
f_vt_check:
        add %g3, -8, %g3
        mov %o7, %g1
        st %g1, [%g3 + 4]
        st %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -40, %g3
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_whose
        nop
        add %g3, 4, %g3
        st %o0, [%g4 + -4]
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_find
        nop
        add %g3, 4, %g3
        st %o0, [%g4 + -8]
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        bne L149
        nop
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        bne L149
        nop
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_inside
        nop
        add %g3, 4, %g3
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + 8], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        bne L149
        nop
        ld [%g4 + 8], %o0
        ld [%o0 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(0x7b56), %o0
        or %o0, 0x356, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne . + 12
        nop
        mov 0, %o0
L149:
        cmp %o0, 0
        be L147
        nop
        mov -1, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L147:
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 4, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        st %o0, [%g4 + -12]
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        bne L152
        nop
        mov 3, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 5, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        smul %o1, %o0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 4, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        smul %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_holds
        nop
        add %g3, 4, %g3
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bg . + 12
        nop
        mov 0, %o0
L152:
        cmp %o0, 0
        be L150
        nop
        mov -1, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L150:
        mov 0, %o0
        st %o0, [%g4 + -16]
        ld [%g4 + -12], %o0
        st %o0, [%g4 + -40]
L153:
        ld [%g4 + -16], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -40], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L155
        nop
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -16], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_vt_at
        nop
        add %g3, 8, %g3
        st %o0, [%g4 + -20]
        ld [%g4 + -20], %o0
        ld [%o0 + 0], %o0
        st %o0, [%g4 + -24]
        ld [%g4 + -20], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 4, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        st %o0, [%g4 + -28]
        ld [%g4 + -20], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 8, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        st %o0, [%g4 + -32]
        ld [%g4 + -24], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        bne L158
        nop
        ld [%g4 + -24], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 15, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bge . + 12
        nop
        mov 0, %o0
L158:
        cmp %o0, 0
        be L156
        nop
        ld [%g4 + -16], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L156:
        ld [%g4 + -24], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 2, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bge . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L159
        nop
        ld [%g4 + -28], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        bne L163
        nop
        ld [%g4 + -28], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -12], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bge . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        bne L163
        nop
        ld [%g4 + -32], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        bne L163
        nop
        ld [%g4 + -32], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -12], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bge . + 12
        nop
        mov 0, %o0
L163:
        cmp %o0, 0
        be L161
        nop
        ld [%g4 + -16], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L161:
        ld [%g4 + -24], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 10, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L166
        nop
        ld [%g4 + -28], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -16], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bge . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        bne L167
        nop
        ld [%g4 + -32], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -16], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bge . + 12
        nop
        mov 0, %o0
L167:
L166:
        cmp %o0, 0
        be L164
        nop
        ld [%g4 + -16], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L164:
L159:
        ld [%g4 + -24], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 11, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bge . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L168
        nop
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -16], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_vt_row
        nop
        add %g3, 12, %g3
        st %o0, [%g4 + -36]
        ld [%g4 + -36], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        bne L172
        nop
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -28], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_vt_row
        nop
        add %g3, 12, %g3
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -36], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl . + 12
        nop
        mov 0, %o0
L172:
        cmp %o0, 0
        be L170
        nop
        ld [%g4 + -16], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L170:
        ld [%g4 + -24], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 14, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L175
        nop
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -32], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_vt_row
        nop
        add %g3, 12, %g3
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -36], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl . + 12
        nop
        mov 0, %o0
L175:
        cmp %o0, 0
        be L173
        nop
        ld [%g4 + -16], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L173:
L168:
L154:
        ld [%g4 + -16], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -16]
        ba L153
        nop
L155:
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
f_vt_work:
        add %g3, -8, %g3
        mov %o7, %g1
        st %g1, [%g3 + 4]
        st %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -40, %g3
        ld [%g4 + 16], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + 12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_vt_at
        nop
        add %g3, 8, %g3
        st %o0, [%g4 + -4]
        ld [%g4 + -4], %o0
        ld [%o0 + 0], %o0
        st %o0, [%g4 + -8]
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 2, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L176
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L176:
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 10, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L178
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L178:
        ld [%g4 + 16], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 4, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_vt_get
        nop
        add %g3, 8, %g3
        st %o0, [%g4 + -12]
        ld [%g4 + 16], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 8, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_vt_get
        nop
        add %g3, 8, %g3
        st %o0, [%g4 + -16]
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 11, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bge . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L180
        nop
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 12, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        st %o0, [%g4 + -24]
        mov 0, %o0
        st %o0, [%g4 + -28]
        ld [%g4 + 16], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + 12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_vt_row
        nop
        add %g3, 12, %g3
        st %o0, [%g4 + -40]
L182:
        ld [%g4 + -28], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -40], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L184
        nop
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -28], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 4, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        smul %o1, %o0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        st %o0, [%g4 + -32]
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 14, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L185
        nop
        ld [%g4 + -32], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov -1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        xor %o1, %o0, %o0
        st %o0, [%g4 + -32]
        ba L186
        nop
L185:
        ld [%g4 + -16], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -28], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 4, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        smul %o1, %o0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        st %o0, [%g4 + -36]
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 11, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L187
        nop
        ld [%g4 + -32], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -36], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        and %o1, %o0, %o0
        st %o0, [%g4 + -32]
        ba L188
        nop
L187:
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 12, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L189
        nop
        ld [%g4 + -32], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -36], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        or %o1, %o0, %o0
        st %o0, [%g4 + -32]
        ba L190
        nop
L189:
        ld [%g4 + -32], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -36], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        xor %o1, %o0, %o0
        st %o0, [%g4 + -32]
L190:
L188:
L186:
        ld [%g4 + -24], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -28], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 4, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        smul %o1, %o0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -32], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        st %o0, [%o1 + 0]
L183:
        ld [%g4 + -28], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -28]
        ba L182
        nop
L184:
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L180:
        mov 0, %o0
        st %o0, [%g4 + -20]
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 2, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L191
        nop
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -16], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        and %o1, %o0, %o0
        st %o0, [%g4 + -20]
        ba L192
        nop
L191:
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 3, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L193
        nop
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -16], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        or %o1, %o0, %o0
        st %o0, [%g4 + -20]
        ba L194
        nop
L193:
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 4, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L195
        nop
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -16], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        xor %o1, %o0, %o0
        st %o0, [%g4 + -20]
        ba L196
        nop
L195:
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 5, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L197
        nop
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov -1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        xor %o1, %o0, %o0
        st %o0, [%g4 + -20]
        ba L198
        nop
L197:
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 6, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L199
        nop
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -16], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -20]
        ba L200
        nop
L199:
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 7, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L201
        nop
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -16], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        sub %o1, %o0, %o0
        st %o0, [%g4 + -20]
        ba L202
        nop
L201:
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 8, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L203
        nop
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -16], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L205
        nop
        mov 1, %o0
        st %o0, [%g4 + -20]
L205:
        ba L204
        nop
L203:
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 12, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        st %o0, [%g4 + -20]
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L207
        nop
        ld [%g4 + -16], %o0
        st %o0, [%g4 + -20]
L207:
L204:
L202:
L200:
L198:
L196:
L194:
L192:
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 12, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -20], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        st %o0, [%o1 + 0]
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
f_vt_run:
        add %g3, -8, %g3
        mov %o7, %g1
        st %g1, [%g3 + 4]
        st %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -36, %g3
        ld [%g4 + 12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_vt_check
        nop
        add %g3, 4, %g3
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L209
        nop
        sethi %hi(g_VT_REFUSED), %g1
        or %g1, %lo(g_VT_REFUSED), %g1
        ld [%g1 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        sethi %hi(g_VT_REFUSED), %g1
        or %g1, %lo(g_VT_REFUSED), %g1
        st %o0, [%g1 + 0]
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L209:
        ld [%g4 + 12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_whose
        nop
        add %g3, 4, %g3
        st %o0, [%g4 + -4]
        ld [%g4 + 12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 4, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        st %o0, [%g4 + -8]
        mov 0, %o0
        st %o0, [%g4 + -12]
        ld [%g4 + 8], %o0
        st %o0, [%g4 + -24]
L211:
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -24], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L213
        nop
        mov 0, %o0
        st %o0, [%g4 + -16]
        ld [%g4 + -8], %o0
        st %o0, [%g4 + -28]
L214:
        ld [%g4 + -16], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -28], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L216
        nop
        ld [%g4 + 12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -16], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_vt_work
        nop
        add %g3, 12, %g3
L215:
        ld [%g4 + -16], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -16]
        ba L214
        nop
L216:
        mov 0, %o0
        st %o0, [%g4 + -16]
        ld [%g4 + -8], %o0
        st %o0, [%g4 + -32]
L217:
        ld [%g4 + -16], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -32], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L219
        nop
        ld [%g4 + 12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -16], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_vt_at
        nop
        add %g3, 8, %g3
        st %o0, [%g4 + -20]
        ld [%g4 + -20], %o0
        ld [%o0 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 10, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L220
        nop
        ld [%g4 + -20], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 16, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + 12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -20], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 4, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_vt_get
        nop
        add %g3, 8, %g3
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        st %o0, [%o1 + 0]
L220:
L218:
        ld [%g4 + -16], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -16]
        ba L217
        nop
L219:
        mov 0, %o0
        st %o0, [%g4 + -16]
        ld [%g4 + -8], %o0
        st %o0, [%g4 + -36]
L222:
        ld [%g4 + -16], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -36], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L224
        nop
        ld [%g4 + 12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -16], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_vt_at
        nop
        add %g3, 8, %g3
        st %o0, [%g4 + -20]
        ld [%g4 + -20], %o0
        ld [%o0 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 10, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L225
        nop
        ld [%g4 + -20], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 12, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -20], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 16, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        st %o0, [%o1 + 0]
L225:
L223:
        ld [%g4 + -16], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -16]
        ba L222
        nop
L224:
        ld [%g4 + 12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 8, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + 12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 8, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        st %o0, [%o1 + 0]
L212:
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -12]
        ba L211
        nop
L213:
        mov 1, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
f_vt_name:
        add %g3, -8, %g3
        mov %o7, %g1
        st %g1, [%g3 + 4]
        st %g4, [%g3 + 0]
        mov %g3, %g4
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L227
        nop
        sethi %hi(s_24), %o0
        or %o0, %lo(s_24), %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L227:
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L229
        nop
        sethi %hi(s_25), %o0
        or %o0, %lo(s_25), %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L229:
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 2, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L231
        nop
        sethi %hi(s_26), %o0
        or %o0, %lo(s_26), %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L231:
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 3, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L233
        nop
        sethi %hi(s_27), %o0
        or %o0, %lo(s_27), %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L233:
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 4, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L235
        nop
        sethi %hi(s_28), %o0
        or %o0, %lo(s_28), %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L235:
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 5, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L237
        nop
        sethi %hi(s_29), %o0
        or %o0, %lo(s_29), %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L237:
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 6, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L239
        nop
        sethi %hi(s_30), %o0
        or %o0, %lo(s_30), %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L239:
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 7, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L241
        nop
        sethi %hi(s_31), %o0
        or %o0, %lo(s_31), %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L241:
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 8, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L243
        nop
        sethi %hi(s_32), %o0
        or %o0, %lo(s_32), %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L243:
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 9, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L245
        nop
        sethi %hi(s_33), %o0
        or %o0, %lo(s_33), %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L245:
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 10, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L247
        nop
        sethi %hi(s_34), %o0
        or %o0, %lo(s_34), %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L247:
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 11, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L249
        nop
        sethi %hi(s_35), %o0
        or %o0, %lo(s_35), %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L249:
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 12, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L251
        nop
        sethi %hi(s_36), %o0
        or %o0, %lo(s_36), %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L251:
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 13, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L253
        nop
        sethi %hi(s_37), %o0
        or %o0, %lo(s_37), %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L253:
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 14, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L255
        nop
        sethi %hi(s_38), %o0
        or %o0, %lo(s_38), %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L255:
        sethi %hi(s_39), %o0
        or %o0, %lo(s_39), %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
f_vt_list:
        add %g3, -8, %g3
        mov %o7, %g1
        st %g1, [%g3 + 4]
        st %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -20, %g3
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 4, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        st %o0, [%g4 + -4]
        mov 0, %o0
        st %o0, [%g4 + -8]
        ld [%g4 + -4], %o0
        st %o0, [%g4 + -20]
L257:
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -20], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L259
        nop
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_vt_at
        nop
        add %g3, 8, %g3
        st %o0, [%g4 + -12]
        ld [%g4 + -12], %o0
        ld [%o0 + 0], %o0
        st %o0, [%g4 + -16]
        sethi %hi(s_40), %o0
        or %o0, %lo(s_40), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_puts
        nop
        add %g3, 4, %g3
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_putn
        nop
        add %g3, 4, %g3
        sethi %hi(s_4), %o0
        or %o0, %lo(s_4), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_puts
        nop
        add %g3, 4, %g3
        ld [%g4 + -16], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_vt_name
        nop
        add %g3, 4, %g3
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_puts
        nop
        add %g3, 4, %g3
        ld [%g4 + -16], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 2, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bge . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L260
        nop
        sethi %hi(s_41), %o0
        or %o0, %lo(s_41), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_puts
        nop
        add %g3, 4, %g3
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 4, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_putn
        nop
        add %g3, 4, %g3
        ld [%g4 + -16], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 5, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L264
        nop
        ld [%g4 + -16], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 10, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L264
        nop
        ld [%g4 + -16], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 14, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne . + 12
        nop
        mov 0, %o0
L264:
        cmp %o0, 0
        be L262
        nop
        sethi %hi(s_42), %o0
        or %o0, %lo(s_42), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_puts
        nop
        add %g3, 4, %g3
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 8, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_putn
        nop
        add %g3, 4, %g3
L262:
L260:
        ld [%g4 + -16], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 11, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L265
        nop
        sethi %hi(s_43), %o0
        or %o0, %lo(s_43), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_puts
        nop
        add %g3, 4, %g3
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 12, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_putn
        nop
        add %g3, 4, %g3
L265:
        call f_tm_nl
        nop
L258:
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -8]
        ba L257
        nop
L259:
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
f_puts:
        add %g3, -8, %g3
        mov %o7, %g1
        st %g1, [%g3 + 4]
        st %g4, [%g3 + 0]
        mov %g3, %g4
L267:
        ld [%g4 + 8], %o0
        ldub [%o0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L268
        nop
        ld [%g4 + 8], %o0
        ldub [%o0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f___putc
        nop
        add %g3, 4, %g3
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + 8]
        ba L267
        nop
L268:
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
f_nl:
        add %g3, -8, %g3
        mov %o7, %g1
        st %g1, [%g3 + 4]
        st %g4, [%g3 + 0]
        mov %g3, %g4
        mov 13, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f___putc
        nop
        add %g3, 4, %g3
        mov 10, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f___putc
        nop
        add %g3, 4, %g3
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
f_say:
        add %g3, -8, %g3
        mov %o7, %g1
        st %g1, [%g3 + 4]
        st %g4, [%g3 + 0]
        mov %g3, %g4
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 4, %g3
        call f_nl
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
f_putn:
        add %g3, -8, %g3
        mov %o7, %g1
        st %g1, [%g3 + 4]
        st %g4, [%g3 + 0]
        mov %g3, %g4
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L269
        nop
        mov 45, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f___putc
        nop
        add %g3, 4, %g3
        ld [%g4 + 8], %o0
        neg %o0
        st %o0, [%g4 + 8]
L269:
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 10, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bge . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L271
        nop
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 10, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        wr %g0, %g0, %y
        nop
        nop
        nop
        sdiv %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_putn
        nop
        add %g3, 4, %g3
L271:
        mov 48, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 10, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        wr %g0, %g0, %y
        nop
        nop
        nop
        sdiv %o1, %o0, %g2
        smul %g2, %o0, %g2
        sub %o1, %g2, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f___putc
        nop
        add %g3, 4, %g3
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
f_same:
        add %g3, -8, %g3
        mov %o7, %g1
        st %g1, [%g3 + 4]
        st %g4, [%g3 + 0]
        mov %g3, %g4
L273:
        ld [%g4 + 12], %o0
        ldub [%o0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L275
        nop
        ld [%g4 + 12], %o0
        ldub [%o0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + 8], %o0
        ldub [%o0], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
L275:
        cmp %o0, 0
        be L274
        nop
        ld [%g4 + 12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + 12]
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + 8]
        ba L273
        nop
L274:
        ld [%g4 + 12], %o0
        ldub [%o0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + 8], %o0
        ldub [%o0], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
f_length:
        add %g3, -8, %g3
        mov %o7, %g1
        st %g1, [%g3 + 4]
        st %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -4, %g3
        mov 0, %o0
        st %o0, [%g4 + -4]
L276:
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -4], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ldub [%o0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L277
        nop
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -4]
        ba L276
        nop
L277:
        ld [%g4 + -4], %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
f_pad:
        add %g3, -8, %g3
        mov %o7, %g1
        st %g1, [%g3 + 4]
        st %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -8, %g3
        ld [%g4 + 12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 4, %g3
        ld [%g4 + 12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_length
        nop
        add %g3, 4, %g3
        st %o0, [%g4 + -4]
        ld [%g4 + 8], %o0
        st %o0, [%g4 + -8]
L278:
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -8], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L280
        nop
        mov 32, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f___putc
        nop
        add %g3, 4, %g3
L279:
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -4]
        ba L278
        nop
L280:
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
f_put:
        add %g3, -8, %g3
        mov %o7, %g1
        st %g1, [%g3 + 4]
        st %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -4, %g3
        sethi %hi(g_COUNT), %g1
        or %g1, %lo(g_COUNT), %g1
        ld [%g1 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 16, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bge . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L281
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L281:
        sethi %hi(b_CAB), %o0
        or %o0, %lo(b_CAB), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(g_COUNT), %g1
        or %g1, %lo(g_COUNT), %g1
        ld [%g1 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 5, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        smul %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 4, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        smul %o1, %o0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -4]
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + 24], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        st %o0, [%o1 + 0]
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 4, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + 20], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        st %o0, [%o1 + 0]
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 8, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + 16], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        st %o0, [%o1 + 0]
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 12, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + 12], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        st %o0, [%o1 + 0]
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 16, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + 8], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        st %o0, [%o1 + 0]
        sethi %hi(g_COUNT), %g1
        or %g1, %lo(g_COUNT), %g1
        ld [%g1 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        sethi %hi(g_COUNT), %g1
        or %g1, %lo(g_COUNT), %g1
        st %o0, [%g1 + 0]
        mov 1, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
f_find:
        add %g3, -8, %g3
        mov %o7, %g1
        st %g1, [%g3 + 4]
        st %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -12, %g3
        mov 0, %o0
        st %o0, [%g4 + -4]
        sethi %hi(g_COUNT), %g1
        or %g1, %lo(g_COUNT), %g1
        ld [%g1 + 0], %o0
        st %o0, [%g4 + -12]
L283:
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -12], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L285
        nop
        sethi %hi(b_CAB), %o0
        or %o0, %lo(b_CAB), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 5, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        smul %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 4, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        smul %o1, %o0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -8]
        ld [%g4 + -8], %o0
        ld [%o0 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_same
        nop
        add %g3, 8, %g3
        cmp %o0, 0
        be L286
        nop
        ld [%g4 + -8], %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L286:
L284:
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -4]
        ba L283
        nop
L285:
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
f_run:
        add %g3, -8, %g3
        mov %o7, %g1
        st %g1, [%g3 + 4]
        st %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -4, %g3
        ld [%g4 + 12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 16, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        st %o0, [%g4 + -4]
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L288
        nop
        ld [%g4 + 12], %o0
        ld [%o0 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 4, %g3
        sethi %hi(s_44), %o0
        or %o0, %lo(s_44), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L288:
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -4], %o0
        call %o0
        nop
        add %g3, 4, %g3
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
f_hello:
        add %g3, -8, %g3
        mov %o7, %g1
        st %g1, [%g3 + 4]
        st %g4, [%g3 + 0]
        mov %g3, %g4
        sethi %hi(s_45), %o0
        or %o0, %lo(s_45), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 4, %g3
        sethi %hi(s_0), %o0
        or %o0, %lo(s_0), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 4, %g3
        sethi %hi(s_22), %o0
        or %o0, %lo(s_22), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
f_primes:
        add %g3, -8, %g3
        mov %o7, %g1
        st %g1, [%g3 + 4]
        st %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -16, %g3
        sethi %hi(s_46), %o0
        or %o0, %lo(s_46), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 4, %g3
        mov 2, %o0
        st %o0, [%g4 + -4]
        mov 100, %o0
        st %o0, [%g4 + -16]
L290:
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -16], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L292
        nop
        mov 2, %o0
        st %o0, [%g4 + -8]
        mov 1, %o0
        st %o0, [%g4 + -12]
L293:
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -8], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        smul %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -4], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        ble . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L294
        nop
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -8], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        wr %g0, %g0, %y
        nop
        nop
        nop
        sdiv %o1, %o0, %g2
        smul %g2, %o0, %g2
        sub %o1, %g2, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L295
        nop
        mov 0, %o0
        st %o0, [%g4 + -12]
        ba L294
        nop
L295:
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -8]
        ba L293
        nop
L294:
        ld [%g4 + -12], %o0
        cmp %o0, 0
        be L297
        nop
        mov 32, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f___putc
        nop
        add %g3, 4, %g3
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_putn
        nop
        add %g3, 4, %g3
L297:
L291:
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -4]
        ba L290
        nop
L292:
        call f_nl
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
f_fib:
        add %g3, -8, %g3
        mov %o7, %g1
        st %g1, [%g3 + 4]
        st %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -20, %g3
        sethi %hi(s_47), %o0
        or %o0, %lo(s_47), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 4, %g3
        mov 0, %o0
        st %o0, [%g4 + -4]
        mov 1, %o0
        st %o0, [%g4 + -8]
        mov 0, %o0
        st %o0, [%g4 + -12]
        mov 23, %o0
        st %o0, [%g4 + -20]
L299:
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -20], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L301
        nop
        mov 32, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f___putc
        nop
        add %g3, 4, %g3
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_putn
        nop
        add %g3, 4, %g3
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -8], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -16]
        ld [%g4 + -8], %o0
        st %o0, [%g4 + -4]
        ld [%g4 + -16], %o0
        st %o0, [%g4 + -8]
L300:
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -12]
        ba L299
        nop
L301:
        call f_nl
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
f_total:
        add %g3, -8, %g3
        mov %o7, %g1
        st %g1, [%g3 + 4]
        st %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -12, %g3
        mov 0, %o0
        st %o0, [%g4 + -4]
        mov 1, %o0
        st %o0, [%g4 + -8]
        mov 101, %o0
        st %o0, [%g4 + -12]
L302:
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -12], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L304
        nop
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -8], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -4]
L303:
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -8]
        ba L302
        nop
L304:
        sethi %hi(s_48), %o0
        or %o0, %lo(s_48), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 4, %g3
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_putn
        nop
        add %g3, 4, %g3
        call f_nl
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
f_move:
        add %g3, -8, %g3
        mov %o7, %g1
        st %g1, [%g3 + 4]
        st %g4, [%g3 + 0]
        mov %g3, %g4
        ld [%g4 + 20], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L305
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L305:
        ld [%g4 + 20], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        sub %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + 16], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + 12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_move
        nop
        add %g3, 16, %g3
        sethi %hi(g_MOVES), %g1
        or %g1, %lo(g_MOVES), %g1
        ld [%g1 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        sethi %hi(g_MOVES), %g1
        or %g1, %lo(g_MOVES), %g1
        st %o0, [%g1 + 0]
        ld [%g4 + 20], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        sub %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + 12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + 16], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_move
        nop
        add %g3, 16, %g3
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
f_hanoi:
        add %g3, -8, %g3
        mov %o7, %g1
        st %g1, [%g3 + 4]
        st %g4, [%g3 + 0]
        mov %g3, %g4
        mov 0, %o0
        sethi %hi(g_MOVES), %g1
        or %g1, %lo(g_MOVES), %g1
        st %o0, [%g1 + 0]
        mov 10, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 3, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 2, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_move
        nop
        add %g3, 16, %g3
        sethi %hi(s_49), %o0
        or %o0, %lo(s_49), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 4, %g3
        sethi %hi(g_MOVES), %g1
        or %g1, %lo(g_MOVES), %g1
        ld [%g1 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_putn
        nop
        add %g3, 4, %g3
        sethi %hi(s_50), %o0
        or %o0, %lo(s_50), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
f_sort:
        add %g3, -8, %g3
        mov %o7, %g1
        st %g1, [%g3 + 4]
        st %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -28, %g3
        ld [%g4 + 8], %o0
        ldub [%o0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L307
        nop
        sethi %hi(s_51), %o0
        or %o0, %lo(s_51), %o0
        st %o0, [%g4 + 8]
L307:
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_length
        nop
        add %g3, 4, %g3
        st %o0, [%g4 + -4]
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 31, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bg . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L309
        nop
        mov 31, %o0
        st %o0, [%g4 + -4]
L309:
        mov 0, %o0
        st %o0, [%g4 + -8]
        ld [%g4 + -4], %o0
        st %o0, [%g4 + -20]
L311:
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -20], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L313
        nop
        sethi %hi(b_WORK), %o0
        or %o0, %lo(b_WORK), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -8], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -8], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ldub [%o0], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        stb %o0, [%o1]
L312:
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -8]
        ba L311
        nop
L313:
        sethi %hi(b_WORK), %o0
        or %o0, %lo(b_WORK), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -4], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        stb %o0, [%o1]
        mov 0, %o0
        st %o0, [%g4 + -8]
        ld [%g4 + -4], %o0
        st %o0, [%g4 + -24]
L314:
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -24], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L316
        nop
        mov 0, %o0
        st %o0, [%g4 + -12]
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        sub %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -8], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        sub %o1, %o0, %o0
        st %o0, [%g4 + -28]
L317:
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -28], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L319
        nop
        sethi %hi(b_WORK), %o0
        or %o0, %lo(b_WORK), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -12], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ldub [%o0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(b_WORK), %o0
        or %o0, %lo(b_WORK), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -12], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ldub [%o0], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bg . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L320
        nop
        sethi %hi(b_WORK), %o0
        or %o0, %lo(b_WORK), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -12], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ldub [%o0], %o0
        st %o0, [%g4 + -16]
        sethi %hi(b_WORK), %o0
        or %o0, %lo(b_WORK), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -12], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(b_WORK), %o0
        or %o0, %lo(b_WORK), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -12], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ldub [%o0], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        stb %o0, [%o1]
        sethi %hi(b_WORK), %o0
        or %o0, %lo(b_WORK), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -12], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -16], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        stb %o0, [%o1]
L320:
L318:
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -12]
        ba L317
        nop
L319:
L315:
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -8]
        ba L314
        nop
L316:
        sethi %hi(s_52), %o0
        or %o0, %lo(s_52), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 4, %g3
        sethi %hi(b_WORK), %o0
        or %o0, %lo(b_WORK), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 4, %g3
        sethi %hi(s_53), %o0
        or %o0, %lo(s_53), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
f_bits:
        add %g3, -8, %g3
        mov %o7, %g1
        st %g1, [%g3 + 4]
        st %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -16, %g3
        mov 7, %o0
        st %o0, [%g4 + -4]
        mov -6, %o0
        st %o0, [%g4 + -8]
        mov 12, %o0
        st %o0, [%g4 + -12]
        sethi %hi(0x7530), %o0
        or %o0, 0x130, %o0
        st %o0, [%g4 + -16]
        sethi %hi(s_54), %o0
        or %o0, %lo(s_54), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 4, %g3
        mov 32, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_putn
        nop
        add %g3, 4, %g3
        sethi %hi(s_55), %o0
        or %o0, %lo(s_55), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 4, %g3
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -8], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        smul %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_putn
        nop
        add %g3, 4, %g3
        sethi %hi(s_56), %o0
        or %o0, %lo(s_56), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 4, %g3
        mov 1, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -12], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        sll %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_putn
        nop
        add %g3, 4, %g3
        sethi %hi(s_57), %o0
        or %o0, %lo(s_57), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 4, %g3
        ld [%g4 + -16], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 9, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        sub %o1, %o0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        sra %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_putn
        nop
        add %g3, 4, %g3
        sethi %hi(s_58), %o0
        or %o0, %lo(s_58), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 4, %g3
        ld [%g4 + -16], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -4], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        wr %g0, %g0, %y
        nop
        nop
        nop
        sdiv %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_putn
        nop
        add %g3, 4, %g3
        sethi %hi(s_59), %o0
        or %o0, %lo(s_59), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 4, %g3
        ld [%g4 + -16], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -4], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        wr %g0, %g0, %y
        nop
        nop
        nop
        sdiv %o1, %o0, %g2
        smul %g2, %o0, %g2
        sub %o1, %g2, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_putn
        nop
        add %g3, 4, %g3
        sethi %hi(s_60), %o0
        or %o0, %lo(s_60), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 4, %g3
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -4], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        xor %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_putn
        nop
        add %g3, 4, %g3
        sethi %hi(s_61), %o0
        or %o0, %lo(s_61), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 4, %g3
        ld [%g4 + -12], %o0
        not %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_putn
        nop
        add %g3, 4, %g3
        sethi %hi(s_22), %o0
        or %o0, %lo(s_22), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
f_echo:
        add %g3, -8, %g3
        mov %o7, %g1
        st %g1, [%g3 + 4]
        st %g4, [%g3 + 0]
        mov %g3, %g4
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
f_room:
        add %g3, -8, %g3
        mov %o7, %g1
        st %g1, [%g3 + 4]
        st %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -8, %g3
        sethi %hi(g_TM_BYTES), %g1
        or %g1, %lo(g_TM_BYTES), %g1
        ld [%g1 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L322
        nop
        sethi %hi(s_62), %o0
        or %o0, %lo(s_62), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L322:
        call f_tm_largest
        nop
        st %o0, [%g4 + -4]
        mov 0, %o0
        st %o0, [%g4 + -8]
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L324
        nop
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_holds
        nop
        add %g3, 4, %g3
        st %o0, [%g4 + -8]
        sethi %hi(g_OWNER), %g1
        or %g1, %lo(g_OWNER), %g1
        ld [%g1 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_may
        nop
        add %g3, 4, %g3
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -8], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L326
        nop
        sethi %hi(g_OWNER), %g1
        or %g1, %lo(g_OWNER), %g1
        ld [%g1 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_may
        nop
        add %g3, 4, %g3
        st %o0, [%g4 + -8]
L326:
L324:
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 64, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L328
        nop
        sethi %hi(s_63), %o0
        or %o0, %lo(s_63), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L328:
        sethi %hi(s_64), %o0
        or %o0, %lo(s_64), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 4, %g3
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_inside
        nop
        add %g3, 4, %g3
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_putn
        nop
        add %g3, 4, %g3
        sethi %hi(s_65), %o0
        or %o0, %lo(s_65), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 4, %g3
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_putn
        nop
        add %g3, 4, %g3
        sethi %hi(s_66), %o0
        or %o0, %lo(s_66), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
f_hexin:
        add %g3, -8, %g3
        mov %o7, %g1
        st %g1, [%g3 + 4]
        st %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -16, %g3
        mov 0, %o0
        st %o0, [%g4 + -4]
        mov 0, %o0
        st %o0, [%g4 + -8]
L330:
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 2, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L331
        nop
        call f___getc
        nop
        st %o0, [%g4 + -12]
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L332
        nop
        ba L330
        nop
L332:
        mov -1, %o0
        st %o0, [%g4 + -16]
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 48, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bge . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L336
        nop
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 57, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        ble . + 12
        nop
        mov 0, %o0
L336:
        cmp %o0, 0
        be L334
        nop
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 48, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        sub %o1, %o0, %o0
        st %o0, [%g4 + -16]
        ba L335
        nop
L334:
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 97, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bge . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L339
        nop
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 102, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        ble . + 12
        nop
        mov 0, %o0
L339:
        cmp %o0, 0
        be L337
        nop
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 87, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        sub %o1, %o0, %o0
        st %o0, [%g4 + -16]
        ba L338
        nop
L337:
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 65, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bge . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L342
        nop
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 70, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        ble . + 12
        nop
        mov 0, %o0
L342:
        cmp %o0, 0
        be L340
        nop
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 55, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        sub %o1, %o0, %o0
        st %o0, [%g4 + -16]
        ba L341
        nop
L340:
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 46, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L343
        nop
        mov -1, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L343:
L341:
L338:
L335:
        ld [%g4 + -16], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bge . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L345
        nop
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 16, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        smul %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -16], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -4]
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -8]
L345:
        ba L330
        nop
L331:
        ld [%g4 + -4], %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
f_load:
        add %g3, -8, %g3
        mov %o7, %g1
        st %g1, [%g3 + 4]
        st %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -36, %g3
        sethi %hi(g_TM_BYTES), %g1
        or %g1, %lo(g_TM_BYTES), %g1
        ld [%g1 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L347
        nop
        call f_room
        nop
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L347:
        mov 40, %o0
        st %o0, [%g4 + -4]
        sethi %hi(s_67), %o0
        or %o0, %lo(s_67), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        mov 0, %o0
        st %o0, [%g4 + -8]
L349:
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -4], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L350
        nop
        call f_hexin
        nop
        st %o0, [%g4 + -28]
        ld [%g4 + -28], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L351
        nop
        sethi %hi(s_68), %o0
        or %o0, %lo(s_68), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L351:
        sethi %hi(b_HEADBUF), %o0
        or %o0, %lo(b_HEADBUF), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -8], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -28], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        stb %o0, [%o1]
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -8]
        ba L349
        nop
L350:
        sethi %hi(b_HEADBUF), %o0
        or %o0, %lo(b_HEADBUF), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 8, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 4, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        st %o0, [%g4 + -12]
        sethi %hi(b_HEADBUF), %o0
        or %o0, %lo(b_HEADBUF), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 8, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 8, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        st %o0, [%g4 + -16]
        sethi %hi(b_HEADBUF), %o0
        or %o0, %lo(b_HEADBUF), %o0
        ldub [%o0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 79, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L353
        nop
        sethi %hi(b_HEADBUF), %o0
        or %o0, %lo(b_HEADBUF), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ldub [%o0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 77, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L353
        nop
        sethi %hi(b_HEADBUF), %o0
        or %o0, %lo(b_HEADBUF), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 2, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ldub [%o0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 83, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L353
        nop
        sethi %hi(b_HEADBUF), %o0
        or %o0, %lo(b_HEADBUF), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 3, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ldub [%o0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 65, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
L353:
        st %o0, [%g4 + -20]
        ld [%g4 + -20], %o0
        cmp %o0, 0
        be L354
        nop
        sethi %hi(b_HEADBUF), %o0
        or %o0, %lo(b_HEADBUF), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 4, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ldub [%o0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 4, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L354
        nop
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -4], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bge . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L354
        nop
        ld [%g4 + -16], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -12], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bge . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L354
        nop
        sethi %hi(g_COUNT), %g1
        or %g1, %lo(g_COUNT), %g1
        ld [%g1 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 16, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl . + 12
        nop
        mov 0, %o0
L354:
        st %o0, [%g4 + -20]
        mov 0, %o0
        st %o0, [%g4 + -24]
        ld [%g4 + -20], %o0
        cmp %o0, 0
        be L355
        nop
        sethi %hi(g_OWNER), %g1
        or %g1, %lo(g_OWNER), %g1
        ld [%g1 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -16], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 4, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(b_HEADBUF), %o0
        or %o0, %lo(b_HEADBUF), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 8, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_give
        nop
        add %g3, 20, %g3
        st %o0, [%g4 + -24]
L355:
        ld [%g4 + -24], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L357
        nop
        mov 0, %o0
        st %o0, [%g4 + -32]
        ld [%g4 + -4], %o0
        st %o0, [%g4 + -36]
L359:
        ld [%g4 + -32], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -36], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L361
        nop
        ld [%g4 + -24], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -32], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(b_HEADBUF), %o0
        or %o0, %lo(b_HEADBUF), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -32], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ldub [%o0], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        stb %o0, [%o1]
L360:
        ld [%g4 + -32], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -32]
        ba L359
        nop
L361:
L357:
L362:
        call f_hexin
        nop
        st %o0, [%g4 + -28]
        ld [%g4 + -28], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L364
        nop
        ba L363
        nop
L364:
        ld [%g4 + -24], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L368
        nop
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -12], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl . + 12
        nop
        mov 0, %o0
L368:
        cmp %o0, 0
        be L366
        nop
        ld [%g4 + -24], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -8], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -28], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        stb %o0, [%o1]
L366:
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -8]
        ba L362
        nop
L363:
        ld [%g4 + -24], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        bne L371
        nop
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -12], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne . + 12
        nop
        mov 0, %o0
L371:
        cmp %o0, 0
        be L369
        nop
        ld [%g4 + -24], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L372
        nop
        ld [%g4 + -24], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_take
        nop
        add %g3, 4, %g3
L372:
        sethi %hi(s_69), %o0
        or %o0, %lo(s_69), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L369:
        ld [%g4 + -24], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_lock
        nop
        add %g3, 4, %g3
        ld [%g4 + -24], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 8, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 16, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -24], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 8, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 20, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -24], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 8, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 24, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -24], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 8, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 28, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -24], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 8, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 12, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_put
        nop
        add %g3, 20, %g3
        sethi %hi(g_OWNER), %g1
        or %g1, %lo(g_OWNER), %g1
        ld [%g1 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        sethi %hi(g_OWNER), %g1
        or %g1, %lo(g_OWNER), %g1
        st %o0, [%g1 + 0]
        sethi %hi(s_70), %o0
        or %o0, %lo(s_70), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 4, %g3
        ld [%g4 + -24], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 8, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 16, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 4, %g3
        sethi %hi(s_71), %o0
        or %o0, %lo(s_71), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 4, %g3
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_putn
        nop
        add %g3, 4, %g3
        sethi %hi(s_72), %o0
        or %o0, %lo(s_72), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
f_drop:
        add %g3, -8, %g3
        mov %o7, %g1
        st %g1, [%g3 + 4]
        st %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -20, %g3
        ld [%g4 + 8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_find
        nop
        add %g3, 4, %g3
        st %o0, [%g4 + -4]
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L374
        nop
        sethi %hi(s_73), %o0
        or %o0, %lo(s_73), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L374:
        mov 0, %o0
        st %o0, [%g4 + -8]
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 16, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L376
        nop
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 16, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_whose
        nop
        add %g3, 4, %g3
        st %o0, [%g4 + -8]
L376:
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 2, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L378
        nop
        sethi %hi(s_74), %o0
        or %o0, %lo(s_74), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L378:
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_leave
        nop
        add %g3, 4, %g3
        sethi %hi(b_CAB), %o0
        or %o0, %lo(b_CAB), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(g_COUNT), %g1
        or %g1, %lo(g_COUNT), %g1
        ld [%g1 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        sub %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 5, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        smul %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 4, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        smul %o1, %o0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -12]
L380:
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -12], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L381
        nop
        mov 0, %o0
        st %o0, [%g4 + -16]
        mov 5, %o0
        st %o0, [%g4 + -20]
L382:
        ld [%g4 + -16], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -20], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L384
        nop
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -16], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 4, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        smul %o1, %o0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 5, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -16], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 4, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        smul %o1, %o0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        st %o0, [%o1 + 0]
L383:
        ld [%g4 + -16], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -16]
        ba L382
        nop
L384:
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 20, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -4]
        ba L380
        nop
L381:
        sethi %hi(g_COUNT), %g1
        or %g1, %lo(g_COUNT), %g1
        ld [%g1 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        sub %o1, %o0, %o0
        sethi %hi(g_COUNT), %g1
        or %g1, %lo(g_COUNT), %g1
        st %o0, [%g1 + 0]
        sethi %hi(s_75), %o0
        or %o0, %lo(s_75), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
f_trial:
        add %g3, -8, %g3
        mov %o7, %g1
        st %g1, [%g3 + 4]
        st %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -24, %g3
        sethi %hi(g_TM_BYTES), %g1
        or %g1, %lo(g_TM_BYTES), %g1
        ld [%g1 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L385
        nop
        sethi %hi(s_76), %o0
        or %o0, %lo(s_76), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L385:
        mov 7, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 100, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 2, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_give
        nop
        add %g3, 20, %g3
        st %o0, [%g4 + -4]
        mov 7, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1000, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 2, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 2, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_give
        nop
        add %g3, 20, %g3
        st %o0, [%g4 + -8]
        mov 8, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 64, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 2, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 3, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_give
        nop
        add %g3, 20, %g3
        st %o0, [%g4 + -12]
        sethi %hi(s_77), %o0
        or %o0, %lo(s_77), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        call f_tm_list
        nop
        sethi %hi(s_78), %o0
        or %o0, %lo(s_78), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 4, %g3
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 10, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_whose
        nop
        add %g3, 4, %g3
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_putn
        nop
        add %g3, 4, %g3
        sethi %hi(s_79), %o0
        or %o0, %lo(s_79), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 4, %g3
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 9, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_hand
        nop
        add %g3, 8, %g3
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_whose
        nop
        add %g3, 4, %g3
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_putn
        nop
        add %g3, 4, %g3
        sethi %hi(s_80), %o0
        or %o0, %lo(s_80), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        sethi %hi(s_81), %o0
        or %o0, %lo(s_81), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 4, %g3
        mov 7, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_free
        nop
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 2, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 3, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_give
        nop
        add %g3, 20, %g3
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L387
        nop
        sethi %hi(s_82), %o0
        or %o0, %lo(s_82), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        ba L388
        nop
L387:
        sethi %hi(s_83), %o0
        or %o0, %lo(s_83), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
L388:
        sethi %hi(s_84), %o0
        or %o0, %lo(s_84), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 4, %g3
        mov 7, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_end_call
        nop
        add %g3, 4, %g3
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_putn
        nop
        add %g3, 4, %g3
        sethi %hi(s_85), %o0
        or %o0, %lo(s_85), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        sethi %hi(s_86), %o0
        or %o0, %lo(s_86), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_find
        nop
        add %g3, 4, %g3
        st %o0, [%g4 + -16]
        ld [%g4 + -16], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -16], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 4, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 4, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        sub %o1, %o0, %o0
        st %o0, [%g4 + -20]
        call f_tm_largest
        nop
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_inside
        nop
        add %g3, 4, %g3
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 40, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -24]
        ld [%g4 + -20], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        st %o0, [%o1 + 0]
        ld [%g4 + -24], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        stb %o0, [%o1]
        call f_tm_check
        nop
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_putn
        nop
        add %g3, 4, %g3
        sethi %hi(s_87), %o0
        or %o0, %lo(s_87), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        ld [%g4 + -20], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(0x5d4e), %o0
        or %o0, 0x14e, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        st %o0, [%o1 + 0]
        ld [%g4 + -24], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 229, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        stb %o0, [%o1]
        mov 7, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_leave
        nop
        add %g3, 4, %g3
        mov 9, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_leave
        nop
        add %g3, 4, %g3
        sethi %hi(s_88), %o0
        or %o0, %lo(s_88), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 4, %g3
        call f_tm_check
        nop
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_putn
        nop
        add %g3, 4, %g3
        sethi %hi(s_89), %o0
        or %o0, %lo(s_89), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        call f_tm_list
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
f_circuits:
        add %g3, -8, %g3
        mov %o7, %g1
        st %g1, [%g3 + 4]
        st %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -44, %g3
        sethi %hi(g_TM_BYTES), %g1
        or %g1, %lo(g_TM_BYTES), %g1
        ld [%g1 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L389
        nop
        sethi %hi(s_90), %o0
        or %o0, %lo(s_90), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L389:
        sethi %hi(s_91), %o0
        or %o0, %lo(s_91), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        mov 7, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 8, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_vt_new
        nop
        add %g3, 8, %g3
        st %o0, [%g4 + -4]
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_vt_set
        nop
        add %g3, 20, %g3
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_vt_set
        nop
        add %g3, 20, %g3
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 2, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_vt_set
        nop
        add %g3, 20, %g3
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 3, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 4, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_vt_set
        nop
        add %g3, 20, %g3
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 4, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 4, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 3, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 2, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_vt_set
        nop
        add %g3, 20, %g3
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 5, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 2, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_vt_set
        nop
        add %g3, 20, %g3
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 6, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 2, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 3, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 2, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_vt_set
        nop
        add %g3, 20, %g3
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 7, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 3, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 5, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 6, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_vt_set
        nop
        add %g3, 20, %g3
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_vt_put
        nop
        add %g3, 12, %g3
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_vt_put
        nop
        add %g3, 12, %g3
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 2, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_vt_put
        nop
        add %g3, 12, %g3
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_vt_run
        nop
        add %g3, 8, %g3
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_vt_list
        nop
        add %g3, 4, %g3
        sethi %hi(s_92), %o0
        or %o0, %lo(s_92), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 4, %g3
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 4, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_vt_get
        nop
        add %g3, 8, %g3
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_putn
        nop
        add %g3, 4, %g3
        sethi %hi(s_93), %o0
        or %o0, %lo(s_93), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 4, %g3
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 7, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_vt_get
        nop
        add %g3, 8, %g3
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_putn
        nop
        add %g3, 4, %g3
        sethi %hi(s_22), %o0
        or %o0, %lo(s_22), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 12, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_vt_put
        nop
        add %g3, 12, %g3
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 10, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_vt_put
        nop
        add %g3, 12, %g3
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 2, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_vt_put
        nop
        add %g3, 12, %g3
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_vt_run
        nop
        add %g3, 8, %g3
        sethi %hi(s_94), %o0
        or %o0, %lo(s_94), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 4, %g3
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 4, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_vt_get
        nop
        add %g3, 8, %g3
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_putn
        nop
        add %g3, 4, %g3
        sethi %hi(s_95), %o0
        or %o0, %lo(s_95), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 4, %g3
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 7, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_vt_get
        nop
        add %g3, 8, %g3
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_putn
        nop
        add %g3, 4, %g3
        sethi %hi(s_22), %o0
        or %o0, %lo(s_22), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        mov 7, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 3, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_vt_new
        nop
        add %g3, 8, %g3
        st %o0, [%g4 + -8]
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 3, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_vt_put
        nop
        add %g3, 12, %g3
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 10, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 2, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_vt_set
        nop
        add %g3, 20, %g3
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 2, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 6, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_vt_set
        nop
        add %g3, 20, %g3
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 10, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_vt_run
        nop
        add %g3, 8, %g3
        sethi %hi(s_96), %o0
        or %o0, %lo(s_96), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 4, %g3
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_vt_get
        nop
        add %g3, 8, %g3
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_putn
        nop
        add %g3, 4, %g3
        sethi %hi(s_22), %o0
        or %o0, %lo(s_22), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        mov 7, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 32, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 2, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 3, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_give
        nop
        add %g3, 20, %g3
        st %o0, [%g4 + -12]
        mov 7, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 32, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 2, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 3, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_give
        nop
        add %g3, 20, %g3
        st %o0, [%g4 + -16]
        mov 7, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 32, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 2, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 3, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_give
        nop
        add %g3, 20, %g3
        st %o0, [%g4 + -20]
        mov 0, %o0
        st %o0, [%g4 + -24]
        mov 8, %o0
        st %o0, [%g4 + -40]
L391:
        ld [%g4 + -24], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -40], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L393
        nop
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -24], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 4, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        smul %o1, %o0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -24], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 5, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        smul %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        st %o0, [%o1 + 0]
        ld [%g4 + -16], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -24], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 4, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        smul %o1, %o0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 255, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -24], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        sub %o1, %o0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        st %o0, [%o1 + 0]
L392:
        ld [%g4 + -24], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -24]
        ba L391
        nop
L393:
        mov 7, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 3, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_vt_new
        nop
        add %g3, 8, %g3
        st %o0, [%g4 + -28]
        ld [%g4 + -28], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_vt_put
        nop
        add %g3, 12, %g3
        ld [%g4 + -28], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -16], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_vt_put
        nop
        add %g3, 12, %g3
        ld [%g4 + -28], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 2, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 13, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_vt_set
        nop
        add %g3, 20, %g3
        ld [%g4 + -28], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 2, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -20], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_vt_put
        nop
        add %g3, 12, %g3
        ld [%g4 + -28], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_vt_run
        nop
        add %g3, 8, %g3
        mov 0, %o0
        st %o0, [%g4 + -32]
        mov 0, %o0
        st %o0, [%g4 + -24]
        mov 8, %o0
        st %o0, [%g4 + -44]
L394:
        ld [%g4 + -24], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -44], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L396
        nop
        ld [%g4 + -20], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -24], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 4, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        smul %o1, %o0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -24], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 4, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        smul %o1, %o0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -16], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -24], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 4, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        smul %o1, %o0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        xor %o1, %o0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L397
        nop
        ld [%g4 + -32], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -32]
L397:
L395:
        ld [%g4 + -24], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -24]
        ba L394
        nop
L396:
        sethi %hi(s_97), %o0
        or %o0, %lo(s_97), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 4, %g3
        ld [%g4 + -32], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_putn
        nop
        add %g3, 4, %g3
        sethi %hi(s_98), %o0
        or %o0, %lo(s_98), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 4, %g3
        ld [%g4 + -20], %o0
        ld [%o0 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_putn
        nop
        add %g3, 4, %g3
        sethi %hi(s_99), %o0
        or %o0, %lo(s_99), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 4, %g3
        ld [%g4 + -20], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 28, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_putn
        nop
        add %g3, 4, %g3
        sethi %hi(s_22), %o0
        or %o0, %lo(s_22), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        sethi %hi(s_100), %o0
        or %o0, %lo(s_100), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 3, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 4, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 9, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_vt_set
        nop
        add %g3, 20, %g3
        sethi %hi(s_101), %o0
        or %o0, %lo(s_101), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 4, %g3
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_vt_run
        nop
        add %g3, 8, %g3
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L399
        nop
        sethi %hi(s_102), %o0
        or %o0, %lo(s_102), %o0
        ba L400
        nop
L399:
        sethi %hi(s_103), %o0
        or %o0, %lo(s_103), %o0
L400:
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 3, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 4, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 6, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_vt_set
        nop
        add %g3, 20, %g3
        sethi %hi(s_104), %o0
        or %o0, %lo(s_104), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 4, %g3
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_vt_run
        nop
        add %g3, 8, %g3
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L401
        nop
        sethi %hi(s_102), %o0
        or %o0, %lo(s_102), %o0
        ba L402
        nop
L401:
        sethi %hi(s_103), %o0
        or %o0, %lo(s_103), %o0
L402:
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        mov 8, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 32, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 2, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 3, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_give
        nop
        add %g3, 20, %g3
        st %o0, [%g4 + -36]
        ld [%g4 + -28], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -36], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_vt_put
        nop
        add %g3, 12, %g3
        sethi %hi(s_105), %o0
        or %o0, %lo(s_105), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 4, %g3
        ld [%g4 + -28], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_vt_run
        nop
        add %g3, 8, %g3
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L403
        nop
        sethi %hi(s_102), %o0
        or %o0, %lo(s_102), %o0
        ba L404
        nop
L403:
        sethi %hi(s_103), %o0
        or %o0, %lo(s_103), %o0
L404:
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        mov 7, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_leave
        nop
        add %g3, 4, %g3
        mov 8, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_leave
        nop
        add %g3, 4, %g3
        sethi %hi(s_106), %o0
        or %o0, %lo(s_106), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 4, %g3
        call f_tm_check
        nop
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_putn
        nop
        add %g3, 4, %g3
        sethi %hi(s_107), %o0
        or %o0, %lo(s_107), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
f_listing:
        add %g3, -8, %g3
        mov %o7, %g1
        st %g1, [%g3 + 4]
        st %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -12, %g3
        mov 0, %o0
        st %o0, [%g4 + -4]
        sethi %hi(g_COUNT), %g1
        or %g1, %lo(g_COUNT), %g1
        ld [%g1 + 0], %o0
        st %o0, [%g4 + -12]
L405:
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -12], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L407
        nop
        sethi %hi(b_CAB), %o0
        or %o0, %lo(b_CAB), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 5, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        smul %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 4, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        smul %o1, %o0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -8]
        sethi %hi(s_40), %o0
        or %o0, %lo(s_40), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 4, %g3
        ld [%g4 + -8], %o0
        ld [%o0 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 10, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_pad
        nop
        add %g3, 8, %g3
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 4, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 6, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_pad
        nop
        add %g3, 8, %g3
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 8, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
L406:
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -4]
        ba L405
        nop
L407:
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
f_selftest:
        add %g3, -8, %g3
        mov %o7, %g1
        st %g1, [%g3 + 4]
        st %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -12, %g3
        sethi %hi(s_108), %o0
        or %o0, %lo(s_108), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        mov 0, %o0
        st %o0, [%g4 + -4]
        sethi %hi(g_COUNT), %g1
        or %g1, %lo(g_COUNT), %g1
        ld [%g1 + 0], %o0
        st %o0, [%g4 + -12]
L408:
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -12], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L410
        nop
        sethi %hi(b_CAB), %o0
        or %o0, %lo(b_CAB), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 5, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        smul %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 4, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        smul %o1, %o0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -8]
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 16, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L413
        nop
        ld [%g4 + -8], %o0
        ld [%o0 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_109), %o0
        or %o0, %lo(s_109), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_same
        nop
        add %g3, 8, %g3
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
L413:
        cmp %o0, 0
        be L411
        nop
        sethi %hi(s_40), %o0
        or %o0, %lo(s_40), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 4, %g3
        ld [%g4 + -8], %o0
        ld [%o0 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 8, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_pad
        nop
        add %g3, 8, %g3
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_110), %o0
        or %o0, %lo(s_110), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_run
        nop
        add %g3, 8, %g3
L411:
L409:
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -4]
        ba L408
        nop
L410:
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
f_readline:
        add %g3, -8, %g3
        mov %o7, %g1
        st %g1, [%g3 + 4]
        st %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -8, %g3
        mov 0, %o0
        st %o0, [%g4 + -4]
L414:
        call f___getc
        nop
        st %o0, [%g4 + -8]
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L416
        nop
        ba L414
        nop
L416:
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 13, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L418
        nop
        ba L415
        nop
L418:
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 8, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        bne L422
        nop
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 127, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
L422:
        cmp %o0, 0
        be L420
        nop
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bg . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L423
        nop
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        sub %o1, %o0, %o0
        st %o0, [%g4 + -4]
        mov 8, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f___putc
        nop
        add %g3, 4, %g3
        mov 32, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f___putc
        nop
        add %g3, 4, %g3
        mov 8, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f___putc
        nop
        add %g3, 4, %g3
L423:
        ba L414
        nop
L420:
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 32, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bge . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L427
        nop
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 78, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bl . + 12
        nop
        mov 0, %o0
L427:
        cmp %o0, 0
        be L425
        nop
        sethi %hi(b_LINE), %o0
        or %o0, %lo(b_LINE), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -4], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -8], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        stb %o0, [%o1]
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -4]
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f___putc
        nop
        add %g3, 4, %g3
L425:
        ba L414
        nop
L415:
        sethi %hi(b_LINE), %o0
        or %o0, %lo(b_LINE), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -4], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        stb %o0, [%o1]
        call f_nl
        nop
        ld [%g4 + -4], %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
f_command:
        add %g3, -8, %g3
        mov %o7, %g1
        st %g1, [%g3 + 4]
        st %g4, [%g3 + 0]
        mov %g3, %g4
        add %g3, -12, %g3
        sethi %hi(b_LINE), %o0
        or %o0, %lo(b_LINE), %o0
        st %o0, [%g4 + -4]
L428:
        ld [%g4 + -4], %o0
        ldub [%o0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L430
        nop
        ld [%g4 + -4], %o0
        ldub [%o0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 32, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne . + 12
        nop
        mov 0, %o0
L430:
        cmp %o0, 0
        be L429
        nop
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -4]
        ba L428
        nop
L429:
        ld [%g4 + -4], %o0
        ldub [%o0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 32, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L431
        nop
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        stb %o0, [%o1]
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -4]
L433:
        ld [%g4 + -4], %o0
        ldub [%o0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 32, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L434
        nop
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -4]
        ba L433
        nop
L434:
L431:
        sethi %hi(b_LINE), %o0
        or %o0, %lo(b_LINE), %o0
        ldub [%o0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L435
        nop
        mov 1, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L435:
        sethi %hi(b_LINE), %o0
        or %o0, %lo(b_LINE), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_111), %o0
        or %o0, %lo(s_111), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_same
        nop
        add %g3, 8, %g3
        cmp %o0, 0
        be L437
        nop
        sethi %hi(s_112), %o0
        or %o0, %lo(s_112), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        sethi %hi(s_113), %o0
        or %o0, %lo(s_113), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        sethi %hi(s_114), %o0
        or %o0, %lo(s_114), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        sethi %hi(s_115), %o0
        or %o0, %lo(s_115), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        sethi %hi(s_116), %o0
        or %o0, %lo(s_116), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        sethi %hi(s_117), %o0
        or %o0, %lo(s_117), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        sethi %hi(s_118), %o0
        or %o0, %lo(s_118), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        sethi %hi(s_119), %o0
        or %o0, %lo(s_119), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        sethi %hi(s_120), %o0
        or %o0, %lo(s_120), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        sethi %hi(s_121), %o0
        or %o0, %lo(s_121), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        sethi %hi(s_122), %o0
        or %o0, %lo(s_122), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        sethi %hi(s_123), %o0
        or %o0, %lo(s_123), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        sethi %hi(s_124), %o0
        or %o0, %lo(s_124), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        mov 1, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L437:
        sethi %hi(b_LINE), %o0
        or %o0, %lo(b_LINE), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_125), %o0
        or %o0, %lo(s_125), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_same
        nop
        add %g3, 8, %g3
        cmp %o0, 0
        be L439
        nop
        call f_listing
        nop
        mov 1, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L439:
        sethi %hi(b_LINE), %o0
        or %o0, %lo(b_LINE), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_126), %o0
        or %o0, %lo(s_126), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_same
        nop
        add %g3, 8, %g3
        cmp %o0, 0
        be L441
        nop
        call f_selftest
        nop
        mov 1, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L441:
        sethi %hi(b_LINE), %o0
        or %o0, %lo(b_LINE), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_127), %o0
        or %o0, %lo(s_127), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_same
        nop
        add %g3, 8, %g3
        cmp %o0, 0
        be L443
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L443:
        sethi %hi(b_LINE), %o0
        or %o0, %lo(b_LINE), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_128), %o0
        or %o0, %lo(s_128), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_same
        nop
        add %g3, 8, %g3
        cmp %o0, 0
        be L445
        nop
        call f_room
        nop
        mov 1, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L445:
        sethi %hi(b_LINE), %o0
        or %o0, %lo(b_LINE), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_129), %o0
        or %o0, %lo(s_129), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_same
        nop
        add %g3, 8, %g3
        cmp %o0, 0
        be L447
        nop
        call f_load
        nop
        mov 1, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L447:
        sethi %hi(b_LINE), %o0
        or %o0, %lo(b_LINE), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_130), %o0
        or %o0, %lo(s_130), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_same
        nop
        add %g3, 8, %g3
        cmp %o0, 0
        be L449
        nop
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_drop
        nop
        add %g3, 4, %g3
        mov 1, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L449:
        sethi %hi(b_LINE), %o0
        or %o0, %lo(b_LINE), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_131), %o0
        or %o0, %lo(s_131), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_same
        nop
        add %g3, 8, %g3
        cmp %o0, 0
        be L451
        nop
        call f_tm_list
        nop
        mov 1, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L451:
        sethi %hi(b_LINE), %o0
        or %o0, %lo(b_LINE), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_132), %o0
        or %o0, %lo(s_132), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_same
        nop
        add %g3, 8, %g3
        cmp %o0, 0
        be L453
        nop
        call f_tm_check
        nop
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_putn
        nop
        add %g3, 4, %g3
        sethi %hi(s_107), %o0
        or %o0, %lo(s_107), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        mov 1, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L453:
        sethi %hi(b_LINE), %o0
        or %o0, %lo(b_LINE), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_133), %o0
        or %o0, %lo(s_133), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_same
        nop
        add %g3, 8, %g3
        cmp %o0, 0
        be L455
        nop
        call f_trial
        nop
        mov 1, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L455:
        sethi %hi(b_LINE), %o0
        or %o0, %lo(b_LINE), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_134), %o0
        or %o0, %lo(s_134), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_same
        nop
        add %g3, 8, %g3
        cmp %o0, 0
        be L457
        nop
        call f_circuits
        nop
        mov 1, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L457:
        sethi %hi(b_LINE), %o0
        or %o0, %lo(b_LINE), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_135), %o0
        or %o0, %lo(s_135), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_same
        nop
        add %g3, 8, %g3
        cmp %o0, 0
        bne L461
        nop
        sethi %hi(b_LINE), %o0
        or %o0, %lo(b_LINE), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_136), %o0
        or %o0, %lo(s_136), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_same
        nop
        add %g3, 8, %g3
L461:
        cmp %o0, 0
        be L459
        nop
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_find
        nop
        add %g3, 4, %g3
        st %o0, [%g4 + -12]
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L462
        nop
        sethi %hi(s_73), %o0
        or %o0, %lo(s_73), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        ba L463
        nop
L462:
        sethi %hi(b_LINE), %o0
        or %o0, %lo(b_LINE), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_136), %o0
        or %o0, %lo(s_136), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_same
        nop
        add %g3, 8, %g3
        cmp %o0, 0
        be L464
        nop
        sethi %hi(s_137), %o0
        or %o0, %lo(s_137), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 4, %g3
        ld [%g4 + -12], %o0
        ld [%o0 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 4, %g3
        sethi %hi(s_138), %o0
        or %o0, %lo(s_138), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 4, %g3
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 4, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 4, %g3
        sethi %hi(s_139), %o0
        or %o0, %lo(s_139), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 4, %g3
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 8, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        ba L465
        nop
L464:
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 12, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L466
        nop
        sethi %hi(s_140), %o0
        or %o0, %lo(s_140), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        ba L467
        nop
L466:
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 12, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        ld [%o0 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
L467:
L465:
L463:
        mov 1, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L459:
        sethi %hi(b_LINE), %o0
        or %o0, %lo(b_LINE), %o0
        st %o0, [%g4 + -8]
        sethi %hi(b_LINE), %o0
        or %o0, %lo(b_LINE), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_141), %o0
        or %o0, %lo(s_141), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_same
        nop
        add %g3, 8, %g3
        cmp %o0, 0
        be L468
        nop
        ld [%g4 + -4], %o0
        st %o0, [%g4 + -8]
L470:
        ld [%g4 + -4], %o0
        ldub [%o0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L472
        nop
        ld [%g4 + -4], %o0
        ldub [%o0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 32, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        bne . + 12
        nop
        mov 0, %o0
L472:
        cmp %o0, 0
        be L471
        nop
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -4]
        ba L470
        nop
L471:
        ld [%g4 + -4], %o0
        ldub [%o0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 32, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L473
        nop
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        stb %o0, [%o1]
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -4]
L473:
L468:
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_find
        nop
        add %g3, 4, %g3
        st %o0, [%g4 + -12]
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L475
        nop
        sethi %hi(s_142), %o0
        or %o0, %lo(s_142), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        mov 1, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L475:
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_run
        nop
        add %g3, 8, %g3
        mov 1, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
f_main:
        add %g3, -8, %g3
        mov %o7, %g1
        st %g1, [%g3 + 4]
        st %g4, [%g3 + 0]
        mov %g3, %g4
        sethi %hi(s_143), %o0
        or %o0, %lo(s_143), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_144), %o0
        or %o0, %lo(s_144), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_145), %o0
        or %o0, %lo(s_145), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_146), %o0
        or %o0, %lo(s_146), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_put
        nop
        add %g3, 20, %g3
        sethi %hi(s_147), %o0
        or %o0, %lo(s_147), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_144), %o0
        or %o0, %lo(s_144), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_148), %o0
        or %o0, %lo(s_148), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_149), %o0
        or %o0, %lo(s_149), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_put
        nop
        add %g3, 20, %g3
        sethi %hi(s_150), %o0
        or %o0, %lo(s_150), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_151), %o0
        or %o0, %lo(s_151), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_152), %o0
        or %o0, %lo(s_152), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(f_hello), %o0
        or %o0, %lo(f_hello), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_put
        nop
        add %g3, 20, %g3
        sethi %hi(s_153), %o0
        or %o0, %lo(s_153), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_151), %o0
        or %o0, %lo(s_151), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_154), %o0
        or %o0, %lo(s_154), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(f_primes), %o0
        or %o0, %lo(f_primes), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_put
        nop
        add %g3, 20, %g3
        sethi %hi(s_155), %o0
        or %o0, %lo(s_155), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_151), %o0
        or %o0, %lo(s_151), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_156), %o0
        or %o0, %lo(s_156), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(f_fib), %o0
        or %o0, %lo(f_fib), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_put
        nop
        add %g3, 20, %g3
        sethi %hi(s_157), %o0
        or %o0, %lo(s_157), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_151), %o0
        or %o0, %lo(s_151), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_158), %o0
        or %o0, %lo(s_158), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(f_total), %o0
        or %o0, %lo(f_total), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_put
        nop
        add %g3, 20, %g3
        sethi %hi(s_159), %o0
        or %o0, %lo(s_159), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_151), %o0
        or %o0, %lo(s_151), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_160), %o0
        or %o0, %lo(s_160), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(f_hanoi), %o0
        or %o0, %lo(f_hanoi), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_put
        nop
        add %g3, 20, %g3
        sethi %hi(s_161), %o0
        or %o0, %lo(s_161), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_151), %o0
        or %o0, %lo(s_151), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_162), %o0
        or %o0, %lo(s_162), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(f_sort), %o0
        or %o0, %lo(f_sort), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_put
        nop
        add %g3, 20, %g3
        sethi %hi(s_163), %o0
        or %o0, %lo(s_163), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_151), %o0
        or %o0, %lo(s_151), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_164), %o0
        or %o0, %lo(s_164), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(f_bits), %o0
        or %o0, %lo(f_bits), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_put
        nop
        add %g3, 20, %g3
        sethi %hi(s_109), %o0
        or %o0, %lo(s_109), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_151), %o0
        or %o0, %lo(s_151), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_165), %o0
        or %o0, %lo(s_165), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(f_echo), %o0
        or %o0, %lo(f_echo), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_put
        nop
        add %g3, 20, %g3
        call f_nl
        nop
        sethi %hi(b_SLOTS), %o0
        or %o0, %lo(b_SLOTS), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(0x40000), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_start
        nop
        add %g3, 8, %g3
        sethi %hi(s_166), %o0
        or %o0, %lo(s_166), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 4, %g3
        sethi %hi(s_0), %o0
        or %o0, %lo(s_0), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        sethi %hi(s_167), %o0
        or %o0, %lo(s_167), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 4, %g3
        sethi %hi(g_COUNT), %g1
        or %g1, %lo(g_COUNT), %g1
        ld [%g1 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_putn
        nop
        add %g3, 4, %g3
        sethi %hi(s_168), %o0
        or %o0, %lo(s_168), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        sethi %hi(s_169), %o0
        or %o0, %lo(s_169), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 4, %g3
        sethi %hi(g_TM_BYTES), %g1
        or %g1, %lo(g_TM_BYTES), %g1
        ld [%g1 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_putn
        nop
        add %g3, 4, %g3
        sethi %hi(s_170), %o0
        or %o0, %lo(s_170), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        call f_selftest
        nop
L477:
        sethi %hi(s_171), %o0
        or %o0, %lo(s_171), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 4, %g3
        call f_readline
        nop
        call f_command
        nop
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        cmp %o1, %o0
        mov 1, %o0
        be . + 12
        nop
        mov 0, %o0
        cmp %o0, 0
        be L479
        nop
        ba L478
        nop
L479:
        ba L477
        nop
L478:
        sethi %hi(s_172), %o0
        or %o0, %lo(s_172), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        ba halted
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
        .balign 8
s_0:
        .ascii "SPARC V8 (LEON3)"; .byte 0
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
b_CAB: .skip 320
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
