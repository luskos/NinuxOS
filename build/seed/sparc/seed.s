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
f_puts:
        add %g3, -8, %g3
        mov %o7, %g1
        st %g1, [%g3 + 4]
        st %g4, [%g3 + 0]
        mov %g3, %g4
L139:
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
        be L140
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
        ba L139
        nop
L140:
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
        be L141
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
L141:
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
        be L143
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
L143:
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
L145:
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
        be L147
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
L147:
        cmp %o0, 0
        be L146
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
        ba L145
        nop
L146:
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
L148:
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
        be L149
        nop
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -4]
        ba L148
        nop
L149:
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
L150:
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
        be L152
        nop
        mov 32, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f___putc
        nop
        add %g3, 4, %g3
L151:
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -4]
        ba L150
        nop
L152:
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
        be L153
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L153:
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
L155:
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
        be L157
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
        be L158
        nop
        ld [%g4 + -8], %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L158:
L156:
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -4]
        ba L155
        nop
L157:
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
        be L160
        nop
        ld [%g4 + 12], %o0
        ld [%o0 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 4, %g3
        sethi %hi(s_24), %o0
        or %o0, %lo(s_24), %o0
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
L160:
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
        sethi %hi(s_25), %o0
        or %o0, %lo(s_25), %o0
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
        sethi %hi(s_26), %o0
        or %o0, %lo(s_26), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 4, %g3
        mov 2, %o0
        st %o0, [%g4 + -4]
        mov 100, %o0
        st %o0, [%g4 + -16]
L162:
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
        be L164
        nop
        mov 2, %o0
        st %o0, [%g4 + -8]
        mov 1, %o0
        st %o0, [%g4 + -12]
L165:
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
        be L166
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
        be L167
        nop
        mov 0, %o0
        st %o0, [%g4 + -12]
        ba L166
        nop
L167:
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -8]
        ba L165
        nop
L166:
        ld [%g4 + -12], %o0
        cmp %o0, 0
        be L169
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
L169:
L163:
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -4]
        ba L162
        nop
L164:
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
        sethi %hi(s_27), %o0
        or %o0, %lo(s_27), %o0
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
L171:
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
        be L173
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
L172:
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -12]
        ba L171
        nop
L173:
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
L174:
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
        be L176
        nop
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -8], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -4]
L175:
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -8]
        ba L174
        nop
L176:
        sethi %hi(s_28), %o0
        or %o0, %lo(s_28), %o0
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
        be L177
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L177:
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
        sethi %hi(s_29), %o0
        or %o0, %lo(s_29), %o0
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
        sethi %hi(s_30), %o0
        or %o0, %lo(s_30), %o0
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
        be L179
        nop
        sethi %hi(s_31), %o0
        or %o0, %lo(s_31), %o0
        st %o0, [%g4 + 8]
L179:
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
        be L181
        nop
        mov 31, %o0
        st %o0, [%g4 + -4]
L181:
        mov 0, %o0
        st %o0, [%g4 + -8]
        ld [%g4 + -4], %o0
        st %o0, [%g4 + -20]
L183:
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
        be L185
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
L184:
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -8]
        ba L183
        nop
L185:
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
L186:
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
        be L188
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
L189:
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
        be L191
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
        be L192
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
L192:
L190:
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -12]
        ba L189
        nop
L191:
L187:
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -8]
        ba L186
        nop
L188:
        sethi %hi(s_32), %o0
        or %o0, %lo(s_32), %o0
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
        sethi %hi(s_33), %o0
        or %o0, %lo(s_33), %o0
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
        sethi %hi(s_34), %o0
        or %o0, %lo(s_34), %o0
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
        sethi %hi(s_35), %o0
        or %o0, %lo(s_35), %o0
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
        sethi %hi(s_36), %o0
        or %o0, %lo(s_36), %o0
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
        sethi %hi(s_37), %o0
        or %o0, %lo(s_37), %o0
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
        sethi %hi(s_38), %o0
        or %o0, %lo(s_38), %o0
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
        sethi %hi(s_39), %o0
        or %o0, %lo(s_39), %o0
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
        sethi %hi(s_40), %o0
        or %o0, %lo(s_40), %o0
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
        sethi %hi(s_41), %o0
        or %o0, %lo(s_41), %o0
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
        be L194
        nop
        sethi %hi(s_42), %o0
        or %o0, %lo(s_42), %o0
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
L194:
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
        be L196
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
        be L198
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
L198:
L196:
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
        be L200
        nop
        sethi %hi(s_43), %o0
        or %o0, %lo(s_43), %o0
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
L200:
        sethi %hi(s_44), %o0
        or %o0, %lo(s_44), %o0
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
        sethi %hi(s_45), %o0
        or %o0, %lo(s_45), %o0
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
        sethi %hi(s_46), %o0
        or %o0, %lo(s_46), %o0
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
L202:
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
        be L203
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
        be L204
        nop
        ba L202
        nop
L204:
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
        be L208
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
L208:
        cmp %o0, 0
        be L206
        nop
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 48, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        sub %o1, %o0, %o0
        st %o0, [%g4 + -16]
        ba L207
        nop
L206:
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
        be L211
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
L211:
        cmp %o0, 0
        be L209
        nop
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 87, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        sub %o1, %o0, %o0
        st %o0, [%g4 + -16]
        ba L210
        nop
L209:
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
        be L214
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
L214:
        cmp %o0, 0
        be L212
        nop
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 55, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        sub %o1, %o0, %o0
        st %o0, [%g4 + -16]
        ba L213
        nop
L212:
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
        be L215
        nop
        mov -1, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L215:
L213:
L210:
L207:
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
        be L217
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
L217:
        ba L202
        nop
L203:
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
        be L219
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
L219:
        mov 40, %o0
        st %o0, [%g4 + -4]
        sethi %hi(s_47), %o0
        or %o0, %lo(s_47), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        mov 0, %o0
        st %o0, [%g4 + -8]
L221:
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
        be L222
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
        be L223
        nop
        sethi %hi(s_48), %o0
        or %o0, %lo(s_48), %o0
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
L223:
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
        ba L221
        nop
L222:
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
        be L225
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
        be L225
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
        be L225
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
L225:
        st %o0, [%g4 + -20]
        ld [%g4 + -20], %o0
        cmp %o0, 0
        be L226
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
        be L226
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
        be L226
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
        be L226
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
L226:
        st %o0, [%g4 + -20]
        mov 0, %o0
        st %o0, [%g4 + -24]
        ld [%g4 + -20], %o0
        cmp %o0, 0
        be L227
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
L227:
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
        be L229
        nop
        mov 0, %o0
        st %o0, [%g4 + -32]
        ld [%g4 + -4], %o0
        st %o0, [%g4 + -36]
L231:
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
        be L233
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
L232:
        ld [%g4 + -32], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -32]
        ba L231
        nop
L233:
L229:
L234:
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
        be L236
        nop
        ba L235
        nop
L236:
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
        be L240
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
L240:
        cmp %o0, 0
        be L238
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
L238:
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -8]
        ba L234
        nop
L235:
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
        bne L243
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
L243:
        cmp %o0, 0
        be L241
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
        be L244
        nop
        ld [%g4 + -24], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_tm_take
        nop
        add %g3, 4, %g3
L244:
        sethi %hi(s_49), %o0
        or %o0, %lo(s_49), %o0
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
L241:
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
        sethi %hi(s_50), %o0
        or %o0, %lo(s_50), %o0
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
        sethi %hi(s_51), %o0
        or %o0, %lo(s_51), %o0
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
        sethi %hi(s_52), %o0
        or %o0, %lo(s_52), %o0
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
        be L246
        nop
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
L246:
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
        be L248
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
L248:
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
        be L250
        nop
        sethi %hi(s_54), %o0
        or %o0, %lo(s_54), %o0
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
L250:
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
L252:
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
        be L253
        nop
        mov 0, %o0
        st %o0, [%g4 + -16]
        mov 5, %o0
        st %o0, [%g4 + -20]
L254:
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
        be L256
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
L255:
        ld [%g4 + -16], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -16]
        ba L254
        nop
L256:
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 20, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -4]
        ba L252
        nop
L253:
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
        sethi %hi(s_55), %o0
        or %o0, %lo(s_55), %o0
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
        be L257
        nop
        sethi %hi(s_56), %o0
        or %o0, %lo(s_56), %o0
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
L257:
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
        sethi %hi(s_57), %o0
        or %o0, %lo(s_57), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        call f_tm_list
        nop
        sethi %hi(s_58), %o0
        or %o0, %lo(s_58), %o0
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
        sethi %hi(s_59), %o0
        or %o0, %lo(s_59), %o0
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
        sethi %hi(s_60), %o0
        or %o0, %lo(s_60), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        sethi %hi(s_61), %o0
        or %o0, %lo(s_61), %o0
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
        be L259
        nop
        sethi %hi(s_62), %o0
        or %o0, %lo(s_62), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        ba L260
        nop
L259:
        sethi %hi(s_63), %o0
        or %o0, %lo(s_63), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
L260:
        sethi %hi(s_64), %o0
        or %o0, %lo(s_64), %o0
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
        sethi %hi(s_65), %o0
        or %o0, %lo(s_65), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        sethi %hi(s_66), %o0
        or %o0, %lo(s_66), %o0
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
        sethi %hi(s_67), %o0
        or %o0, %lo(s_67), %o0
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
        sethi %hi(s_68), %o0
        or %o0, %lo(s_68), %o0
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
        sethi %hi(s_69), %o0
        or %o0, %lo(s_69), %o0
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
L261:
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
        be L263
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
        sethi %hi(s_70), %o0
        or %o0, %lo(s_70), %o0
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
L262:
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -4]
        ba L261
        nop
L263:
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
        sethi %hi(s_71), %o0
        or %o0, %lo(s_71), %o0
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
L264:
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
        be L266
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
        be L269
        nop
        ld [%g4 + -8], %o0
        ld [%o0 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_72), %o0
        or %o0, %lo(s_72), %o0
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
L269:
        cmp %o0, 0
        be L267
        nop
        sethi %hi(s_70), %o0
        or %o0, %lo(s_70), %o0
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
        sethi %hi(s_73), %o0
        or %o0, %lo(s_73), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_run
        nop
        add %g3, 8, %g3
L267:
L265:
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -4]
        ba L264
        nop
L266:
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
L270:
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
        be L272
        nop
        ba L270
        nop
L272:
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
        be L274
        nop
        ba L271
        nop
L274:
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
        bne L278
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
L278:
        cmp %o0, 0
        be L276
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
        be L279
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
L279:
        ba L270
        nop
L276:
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
        be L283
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
L283:
        cmp %o0, 0
        be L281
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
L281:
        ba L270
        nop
L271:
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
L284:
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
        be L286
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
L286:
        cmp %o0, 0
        be L285
        nop
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -4]
        ba L284
        nop
L285:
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
        be L287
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
L289:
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
        be L290
        nop
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -4]
        ba L289
        nop
L290:
L287:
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
        be L291
        nop
        mov 1, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L291:
        sethi %hi(b_LINE), %o0
        or %o0, %lo(b_LINE), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_74), %o0
        or %o0, %lo(s_74), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_same
        nop
        add %g3, 8, %g3
        cmp %o0, 0
        be L293
        nop
        sethi %hi(s_75), %o0
        or %o0, %lo(s_75), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        sethi %hi(s_76), %o0
        or %o0, %lo(s_76), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        sethi %hi(s_77), %o0
        or %o0, %lo(s_77), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        sethi %hi(s_78), %o0
        or %o0, %lo(s_78), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        sethi %hi(s_79), %o0
        or %o0, %lo(s_79), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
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
        call f_say
        nop
        add %g3, 4, %g3
        sethi %hi(s_82), %o0
        or %o0, %lo(s_82), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        sethi %hi(s_83), %o0
        or %o0, %lo(s_83), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        sethi %hi(s_84), %o0
        or %o0, %lo(s_84), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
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
        mov 1, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L293:
        sethi %hi(b_LINE), %o0
        or %o0, %lo(b_LINE), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_87), %o0
        or %o0, %lo(s_87), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_same
        nop
        add %g3, 8, %g3
        cmp %o0, 0
        be L295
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
L295:
        sethi %hi(b_LINE), %o0
        or %o0, %lo(b_LINE), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_88), %o0
        or %o0, %lo(s_88), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_same
        nop
        add %g3, 8, %g3
        cmp %o0, 0
        be L297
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
L297:
        sethi %hi(b_LINE), %o0
        or %o0, %lo(b_LINE), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_89), %o0
        or %o0, %lo(s_89), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_same
        nop
        add %g3, 8, %g3
        cmp %o0, 0
        be L299
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L299:
        sethi %hi(b_LINE), %o0
        or %o0, %lo(b_LINE), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_90), %o0
        or %o0, %lo(s_90), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_same
        nop
        add %g3, 8, %g3
        cmp %o0, 0
        be L301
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
L301:
        sethi %hi(b_LINE), %o0
        or %o0, %lo(b_LINE), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_91), %o0
        or %o0, %lo(s_91), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_same
        nop
        add %g3, 8, %g3
        cmp %o0, 0
        be L303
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
L303:
        sethi %hi(b_LINE), %o0
        or %o0, %lo(b_LINE), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_92), %o0
        or %o0, %lo(s_92), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_same
        nop
        add %g3, 8, %g3
        cmp %o0, 0
        be L305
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
L305:
        sethi %hi(b_LINE), %o0
        or %o0, %lo(b_LINE), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_93), %o0
        or %o0, %lo(s_93), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_same
        nop
        add %g3, 8, %g3
        cmp %o0, 0
        be L307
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
L307:
        sethi %hi(b_LINE), %o0
        or %o0, %lo(b_LINE), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_94), %o0
        or %o0, %lo(s_94), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_same
        nop
        add %g3, 8, %g3
        cmp %o0, 0
        be L309
        nop
        call f_tm_check
        nop
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_putn
        nop
        add %g3, 4, %g3
        sethi %hi(s_95), %o0
        or %o0, %lo(s_95), %o0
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
L309:
        sethi %hi(b_LINE), %o0
        or %o0, %lo(b_LINE), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_96), %o0
        or %o0, %lo(s_96), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_same
        nop
        add %g3, 8, %g3
        cmp %o0, 0
        be L311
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
L311:
        sethi %hi(b_LINE), %o0
        or %o0, %lo(b_LINE), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_97), %o0
        or %o0, %lo(s_97), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_same
        nop
        add %g3, 8, %g3
        cmp %o0, 0
        bne L315
        nop
        sethi %hi(b_LINE), %o0
        or %o0, %lo(b_LINE), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_98), %o0
        or %o0, %lo(s_98), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_same
        nop
        add %g3, 8, %g3
L315:
        cmp %o0, 0
        be L313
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
        be L316
        nop
        sethi %hi(s_53), %o0
        or %o0, %lo(s_53), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        ba L317
        nop
L316:
        sethi %hi(b_LINE), %o0
        or %o0, %lo(b_LINE), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_98), %o0
        or %o0, %lo(s_98), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_same
        nop
        add %g3, 8, %g3
        cmp %o0, 0
        be L318
        nop
        sethi %hi(s_99), %o0
        or %o0, %lo(s_99), %o0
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
        sethi %hi(s_100), %o0
        or %o0, %lo(s_100), %o0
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
        sethi %hi(s_101), %o0
        or %o0, %lo(s_101), %o0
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
        ba L319
        nop
L318:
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
        be L320
        nop
        sethi %hi(s_102), %o0
        or %o0, %lo(s_102), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        ba L321
        nop
L320:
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
L321:
L319:
L317:
        mov 1, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L313:
        sethi %hi(b_LINE), %o0
        or %o0, %lo(b_LINE), %o0
        st %o0, [%g4 + -8]
        sethi %hi(b_LINE), %o0
        or %o0, %lo(b_LINE), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_103), %o0
        or %o0, %lo(s_103), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_same
        nop
        add %g3, 8, %g3
        cmp %o0, 0
        be L322
        nop
        ld [%g4 + -4], %o0
        st %o0, [%g4 + -8]
L324:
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
        be L326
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
L326:
        cmp %o0, 0
        be L325
        nop
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -4]
        ba L324
        nop
L325:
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
        be L327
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
L327:
L322:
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
        be L329
        nop
        sethi %hi(s_104), %o0
        or %o0, %lo(s_104), %o0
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
L329:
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
        sethi %hi(s_105), %o0
        or %o0, %lo(s_105), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_106), %o0
        or %o0, %lo(s_106), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_107), %o0
        or %o0, %lo(s_107), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_108), %o0
        or %o0, %lo(s_108), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_put
        nop
        add %g3, 20, %g3
        sethi %hi(s_109), %o0
        or %o0, %lo(s_109), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_106), %o0
        or %o0, %lo(s_106), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_110), %o0
        or %o0, %lo(s_110), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_111), %o0
        or %o0, %lo(s_111), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_put
        nop
        add %g3, 20, %g3
        sethi %hi(s_112), %o0
        or %o0, %lo(s_112), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_113), %o0
        or %o0, %lo(s_113), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_114), %o0
        or %o0, %lo(s_114), %o0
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
        sethi %hi(s_115), %o0
        or %o0, %lo(s_115), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_113), %o0
        or %o0, %lo(s_113), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_116), %o0
        or %o0, %lo(s_116), %o0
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
        sethi %hi(s_117), %o0
        or %o0, %lo(s_117), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_113), %o0
        or %o0, %lo(s_113), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_118), %o0
        or %o0, %lo(s_118), %o0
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
        sethi %hi(s_119), %o0
        or %o0, %lo(s_119), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_113), %o0
        or %o0, %lo(s_113), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_120), %o0
        or %o0, %lo(s_120), %o0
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
        sethi %hi(s_121), %o0
        or %o0, %lo(s_121), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_113), %o0
        or %o0, %lo(s_113), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_122), %o0
        or %o0, %lo(s_122), %o0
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
        sethi %hi(s_123), %o0
        or %o0, %lo(s_123), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_113), %o0
        or %o0, %lo(s_113), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_124), %o0
        or %o0, %lo(s_124), %o0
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
        sethi %hi(s_125), %o0
        or %o0, %lo(s_125), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_113), %o0
        or %o0, %lo(s_113), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_126), %o0
        or %o0, %lo(s_126), %o0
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
        sethi %hi(s_72), %o0
        or %o0, %lo(s_72), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_113), %o0
        or %o0, %lo(s_113), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_127), %o0
        or %o0, %lo(s_127), %o0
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
        sethi %hi(s_128), %o0
        or %o0, %lo(s_128), %o0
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
        sethi %hi(s_129), %o0
        or %o0, %lo(s_129), %o0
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
        sethi %hi(s_130), %o0
        or %o0, %lo(s_130), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        sethi %hi(s_131), %o0
        or %o0, %lo(s_131), %o0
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
        sethi %hi(s_132), %o0
        or %o0, %lo(s_132), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        call f_selftest
        nop
L331:
        sethi %hi(s_133), %o0
        or %o0, %lo(s_133), %o0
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
        be L333
        nop
        ba L332
        nop
L333:
        ba L331
        nop
L332:
        sethi %hi(s_134), %o0
        or %o0, %lo(s_134), %o0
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
        .ascii ": an object with no socket (show it, or read its meta)."; .byte 0
s_25:
        .ascii "Hello from an object of NinuxOS on "; .byte 0
s_26:
        .ascii "Primes below 100:"; .byte 0
s_27:
        .ascii "Fibonacci:"; .byte 0
s_28:
        .ascii "1 + 2 + ... + 100 = "; .byte 0
s_29:
        .ascii "Ten discs of Hanoi moved in "; .byte 0
s_30:
        .ascii " moves."; .byte 0
s_31:
        .ascii "functional objects"; .byte 0
s_32:
        .ascii "Its letters in order: ["; .byte 0
s_33:
        .ascii "]"; .byte 0
s_34:
        .ascii "A word of this machine: "; .byte 0
s_35:
        .ascii " bits. 7 * -6 = "; .byte 0
s_36:
        .ascii ", 1 << 12 = "; .byte 0
s_37:
        .ascii ", 30000 >> 3 = "; .byte 0
s_38:
        .ascii ", 30000 // 7 = "; .byte 0
s_39:
        .ascii ", 30000 % 7 = "; .byte 0
s_40:
        .ascii ", 12 ^ 7 = "; .byte 0
s_41:
        .ascii ", ~12 = "; .byte 0
s_42:
        .ascii "This machine runs code only from where nothing can be written: no object can come later."; .byte 0
s_43:
        .ascii "Trainman has no bank to give now."; .byte 0
s_44:
        .ascii "An object that comes now is to lie at "; .byte 0
s_45:
        .ascii "; "; .byte 0
s_46:
        .ascii " bytes are free."; .byte 0
s_47:
        .ascii "Send the object: two hex letters a byte, a full stop after the last."; .byte 0
s_48:
        .ascii "That was too short to be an object."; .byte 0
s_49:
        .ascii "Not taken: not an object made for this machine and the bank Trainman has for it (ask `room`), or the cabinet is full."; .byte 0
s_50:
        .ascii "Taken into the cabinet: "; .byte 0
s_51:
        .ascii ", "; .byte 0
s_52:
        .ascii " bytes."; .byte 0
s_53:
        .ascii "No such object in the cabinet."; .byte 0
s_54:
        .ascii "That object is part of the seed itself: it does not leave."; .byte 0
s_55:
        .ascii "Gone from the cabinet; its bank is nobody's again."; .byte 0
s_56:
        .ascii "Trainman has no memory to give on this machine."; .byte 0
s_57:
        .ascii "Three banks given: two to owner 7, one to owner 8."; .byte 0
s_58:
        .ascii "An address inside the second is owner "; .byte 0
s_59:
        .ascii "'s. The third is handed over: now owner "; .byte 0
s_60:
        .ascii "'s."; .byte 0
s_61:
        .ascii "Owner 7 asks for all there is: "; .byte 0
s_62:
        .ascii "refused - a passenger gets a share of what is left, not all."; .byte 0
s_63:
        .ascii "GIVEN - that is wrong."; .byte 0
s_64:
        .ascii "The call of owner 7 ends: "; .byte 0
s_65:
        .ascii " bank comes back."; .byte 0
s_66:
        .ascii "Now owner 7 writes past the end of his bank, and somebody writes into memory nobody has:"; .byte 0
s_67:
        .ascii " faults found."; .byte 0
s_68:
        .ascii "Set right, and owners 7 and 9 leave: "; .byte 0
s_69:
        .ascii " faults. The row now:"; .byte 0
s_70:
        .ascii "  "; .byte 0
s_71:
        .ascii "Self-test: every program of the cabinet is called."; .byte 0
s_72:
        .ascii "echo"; .byte 0
s_73:
        .byte 0
s_74:
        .ascii "help"; .byte 0
s_75:
        .ascii "list            the objects of the cabinet"; .byte 0
s_76:
        .ascii "show NAME       the DATA of an object, if it is a text"; .byte 0
s_77:
        .ascii "meta NAME       its META"; .byte 0
s_78:
        .ascii "NAME [text]     the object called through its socket (also: run NAME)"; .byte 0
s_79:
        .ascii "selftest        every program called"; .byte 0
s_80:
        .ascii "room            where an object that comes later is to lie"; .byte 0
s_81:
        .ascii "load            an object taken from the serial line into the cabinet"; .byte 0
s_82:
        .ascii "drop NAME       an object that came later leaves; its bank is given back"; .byte 0
s_83:
        .ascii "banks           the whole memory, bank by bank: whose, what, until when"; .byte 0
s_84:
        .ascii "check           every bank looked at: heads, ends, and what nobody has"; .byte 0
s_85:
        .ascii "trainman        the conductor tried"; .byte 0
s_86:
        .ascii "off             the machine stops"; .byte 0
s_87:
        .ascii "list"; .byte 0
s_88:
        .ascii "selftest"; .byte 0
s_89:
        .ascii "off"; .byte 0
s_90:
        .ascii "room"; .byte 0
s_91:
        .ascii "load"; .byte 0
s_92:
        .ascii "drop"; .byte 0
s_93:
        .ascii "banks"; .byte 0
s_94:
        .ascii "check"; .byte 0
s_95:
        .ascii " faults in the row of banks."; .byte 0
s_96:
        .ascii "trainman"; .byte 0
s_97:
        .ascii "show"; .byte 0
s_98:
        .ascii "meta"; .byte 0
s_99:
        .ascii "name:"; .byte 0
s_100:
        .ascii "  type:"; .byte 0
s_101:
        .ascii "  what:"; .byte 0
s_102:
        .ascii "That object has no text as DATA (it is a program: type its name)."; .byte 0
s_103:
        .ascii "run"; .byte 0
s_104:
        .ascii "Not a word of the shell and not an object of the cabinet ('help' lists the words)."; .byte 0
s_105:
        .ascii "readme"; .byte 0
s_106:
        .ascii "text"; .byte 0
s_107:
        .ascii "what this is"; .byte 0
s_108:
        .ascii "The seed of NinuxOS: a cabinet of objects and a shell, from one source, on this machine."; .byte 0
s_109:
        .ascii "rules"; .byte 0
s_110:
        .ascii "the rules of the system"; .byte 0
s_111:
        .ascii "Objects, not files. Open by presumption. Nothing between the user and what the machine can do."; .byte 0
s_112:
        .ascii "hello"; .byte 0
s_113:
        .ascii "app"; .byte 0
s_114:
        .ascii "a greeting"; .byte 0
s_115:
        .ascii "primes"; .byte 0
s_116:
        .ascii "the primes below 100"; .byte 0
s_117:
        .ascii "fib"; .byte 0
s_118:
        .ascii "23 numbers of Fibonacci"; .byte 0
s_119:
        .ascii "total"; .byte 0
s_120:
        .ascii "1 + 2 + ... + 100"; .byte 0
s_121:
        .ascii "hanoi"; .byte 0
s_122:
        .ascii "ten discs moved, the moves counted"; .byte 0
s_123:
        .ascii "sort"; .byte 0
s_124:
        .ascii "the letters of a text put in order"; .byte 0
s_125:
        .ascii "bits"; .byte 0
s_126:
        .ascii "the word of this machine and its arithmetic"; .byte 0
s_127:
        .ascii "what was typed, said back"; .byte 0
s_128:
        .ascii "NinuxOS seed 0.3 - Functional Objects (DATA + META + SOCKETS) on "; .byte 0
s_129:
        .ascii "Cabinet: "; .byte 0
s_130:
        .ascii " objects. Type 'help'."; .byte 0
s_131:
        .ascii "Trainman holds "; .byte 0
s_132:
        .ascii " bytes of memory: every one of them lies in a bank."; .byte 0
s_133:
        .ascii "ninux> "; .byte 0
s_134:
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
g_COUNT: .skip 8
g_MOVES: .skip 8
g_OWNER: .skip 8
boot_stack: .skip 65536
boot_stack_top: .skip 0
