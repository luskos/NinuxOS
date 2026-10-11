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
f_puts:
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
        be L5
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
L5:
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
        be L7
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
L7:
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
L9:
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
        be L11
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
L11:
        cmp %o0, 0
        be L10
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
        ba L9
        nop
L10:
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
L12:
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
        be L13
        nop
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -4]
        ba L12
        nop
L13:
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
L14:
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
        be L16
        nop
        mov 32, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f___putc
        nop
        add %g3, 4, %g3
L15:
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -4]
        ba L14
        nop
L16:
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
        be L17
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L17:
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
L19:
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
        be L21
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
        be L22
        nop
        ld [%g4 + -8], %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L22:
L20:
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -4]
        ba L19
        nop
L21:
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
        be L24
        nop
        ld [%g4 + 12], %o0
        ld [%o0 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 4, %g3
        sethi %hi(s_1), %o0
        or %o0, %lo(s_1), %o0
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
L24:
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
        sethi %hi(s_2), %o0
        or %o0, %lo(s_2), %o0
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
        sethi %hi(s_3), %o0
        or %o0, %lo(s_3), %o0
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
        sethi %hi(s_4), %o0
        or %o0, %lo(s_4), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_puts
        nop
        add %g3, 4, %g3
        mov 2, %o0
        st %o0, [%g4 + -4]
        mov 100, %o0
        st %o0, [%g4 + -16]
L26:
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
        be L28
        nop
        mov 2, %o0
        st %o0, [%g4 + -8]
        mov 1, %o0
        st %o0, [%g4 + -12]
L29:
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
        be L30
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
        be L31
        nop
        mov 0, %o0
        st %o0, [%g4 + -12]
        ba L30
        nop
L31:
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -8]
        ba L29
        nop
L30:
        ld [%g4 + -12], %o0
        cmp %o0, 0
        be L33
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
L33:
L27:
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -4]
        ba L26
        nop
L28:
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
        sethi %hi(s_5), %o0
        or %o0, %lo(s_5), %o0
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
L35:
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
        be L37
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
L36:
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -12]
        ba L35
        nop
L37:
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
L38:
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
        be L40
        nop
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        ld [%g4 + -8], %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -4]
L39:
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -8]
        ba L38
        nop
L40:
        sethi %hi(s_6), %o0
        or %o0, %lo(s_6), %o0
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
        be L41
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L41:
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
        sethi %hi(s_7), %o0
        or %o0, %lo(s_7), %o0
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
        sethi %hi(s_8), %o0
        or %o0, %lo(s_8), %o0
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
        be L43
        nop
        sethi %hi(s_9), %o0
        or %o0, %lo(s_9), %o0
        st %o0, [%g4 + 8]
L43:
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
        be L45
        nop
        mov 31, %o0
        st %o0, [%g4 + -4]
L45:
        mov 0, %o0
        st %o0, [%g4 + -8]
        ld [%g4 + -4], %o0
        st %o0, [%g4 + -20]
L47:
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
        be L49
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
L48:
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -8]
        ba L47
        nop
L49:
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
L50:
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
        be L52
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
L53:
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
        be L55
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
        be L56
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
L56:
L54:
        ld [%g4 + -12], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -12]
        ba L53
        nop
L55:
L51:
        ld [%g4 + -8], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -8]
        ba L50
        nop
L52:
        sethi %hi(s_10), %o0
        or %o0, %lo(s_10), %o0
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
        sethi %hi(s_11), %o0
        or %o0, %lo(s_11), %o0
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
        sethi %hi(s_12), %o0
        or %o0, %lo(s_12), %o0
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
        sethi %hi(s_13), %o0
        or %o0, %lo(s_13), %o0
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
        sethi %hi(s_14), %o0
        or %o0, %lo(s_14), %o0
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
        sethi %hi(s_15), %o0
        or %o0, %lo(s_15), %o0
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
        sethi %hi(s_16), %o0
        or %o0, %lo(s_16), %o0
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
        sethi %hi(s_17), %o0
        or %o0, %lo(s_17), %o0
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
        sethi %hi(s_18), %o0
        or %o0, %lo(s_18), %o0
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
        sethi %hi(s_19), %o0
        or %o0, %lo(s_19), %o0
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
        sethi %hi(s_3), %o0
        or %o0, %lo(s_3), %o0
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
L58:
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
        be L60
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
        sethi %hi(s_20), %o0
        or %o0, %lo(s_20), %o0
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
L59:
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -4]
        ba L58
        nop
L60:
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
        sethi %hi(s_21), %o0
        or %o0, %lo(s_21), %o0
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
L61:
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
        be L63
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
        be L66
        nop
        ld [%g4 + -8], %o0
        ld [%o0 + 0], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_22), %o0
        or %o0, %lo(s_22), %o0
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
L66:
        cmp %o0, 0
        be L64
        nop
        sethi %hi(s_20), %o0
        or %o0, %lo(s_20), %o0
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
        sethi %hi(s_23), %o0
        or %o0, %lo(s_23), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_run
        nop
        add %g3, 8, %g3
L64:
L62:
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -4]
        ba L61
        nop
L63:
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
L67:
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
        be L69
        nop
        ba L67
        nop
L69:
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
        be L71
        nop
        ba L68
        nop
L71:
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
        bne L75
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
L75:
        cmp %o0, 0
        be L73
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
        be L76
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
L76:
        ba L67
        nop
L73:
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
        be L80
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
L80:
        cmp %o0, 0
        be L78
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
L78:
        ba L67
        nop
L68:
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
L81:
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
        be L83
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
L83:
        cmp %o0, 0
        be L82
        nop
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -4]
        ba L81
        nop
L82:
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
        be L84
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
L86:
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
        be L87
        nop
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -4]
        ba L86
        nop
L87:
L84:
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
        be L88
        nop
        mov 1, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L88:
        sethi %hi(b_LINE), %o0
        or %o0, %lo(b_LINE), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_24), %o0
        or %o0, %lo(s_24), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_same
        nop
        add %g3, 8, %g3
        cmp %o0, 0
        be L90
        nop
        sethi %hi(s_25), %o0
        or %o0, %lo(s_25), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        sethi %hi(s_26), %o0
        or %o0, %lo(s_26), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        sethi %hi(s_27), %o0
        or %o0, %lo(s_27), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        sethi %hi(s_28), %o0
        or %o0, %lo(s_28), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        sethi %hi(s_29), %o0
        or %o0, %lo(s_29), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        sethi %hi(s_30), %o0
        or %o0, %lo(s_30), %o0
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
L90:
        sethi %hi(b_LINE), %o0
        or %o0, %lo(b_LINE), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_31), %o0
        or %o0, %lo(s_31), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_same
        nop
        add %g3, 8, %g3
        cmp %o0, 0
        be L92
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
L92:
        sethi %hi(b_LINE), %o0
        or %o0, %lo(b_LINE), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_32), %o0
        or %o0, %lo(s_32), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_same
        nop
        add %g3, 8, %g3
        cmp %o0, 0
        be L94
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
L94:
        sethi %hi(b_LINE), %o0
        or %o0, %lo(b_LINE), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_33), %o0
        or %o0, %lo(s_33), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_same
        nop
        add %g3, 8, %g3
        cmp %o0, 0
        be L96
        nop
        mov 0, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L96:
        sethi %hi(b_LINE), %o0
        or %o0, %lo(b_LINE), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_34), %o0
        or %o0, %lo(s_34), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_same
        nop
        add %g3, 8, %g3
        cmp %o0, 0
        bne L100
        nop
        sethi %hi(b_LINE), %o0
        or %o0, %lo(b_LINE), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_35), %o0
        or %o0, %lo(s_35), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_same
        nop
        add %g3, 8, %g3
L100:
        cmp %o0, 0
        be L98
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
        be L101
        nop
        sethi %hi(s_36), %o0
        or %o0, %lo(s_36), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        ba L102
        nop
L101:
        sethi %hi(b_LINE), %o0
        or %o0, %lo(b_LINE), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_35), %o0
        or %o0, %lo(s_35), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_same
        nop
        add %g3, 8, %g3
        cmp %o0, 0
        be L103
        nop
        sethi %hi(s_37), %o0
        or %o0, %lo(s_37), %o0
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
        sethi %hi(s_38), %o0
        or %o0, %lo(s_38), %o0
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
        sethi %hi(s_39), %o0
        or %o0, %lo(s_39), %o0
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
        ba L104
        nop
L103:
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
        be L105
        nop
        sethi %hi(s_40), %o0
        or %o0, %lo(s_40), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        ba L106
        nop
L105:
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
L106:
L104:
L102:
        mov 1, %o0
        mov %g4, %g3
        ld [%g3 + 0], %g4
        ld [%g3 + 4], %g1
        mov %g1, %o7
        add %g3, 8, %g3
        retl
        nop
L98:
        sethi %hi(b_LINE), %o0
        or %o0, %lo(b_LINE), %o0
        st %o0, [%g4 + -8]
        sethi %hi(b_LINE), %o0
        or %o0, %lo(b_LINE), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_41), %o0
        or %o0, %lo(s_41), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_same
        nop
        add %g3, 8, %g3
        cmp %o0, 0
        be L107
        nop
        ld [%g4 + -4], %o0
        st %o0, [%g4 + -8]
L109:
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
        be L111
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
L111:
        cmp %o0, 0
        be L110
        nop
        ld [%g4 + -4], %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 1, %o0
        ld [%g3 + 0], %o1
        add %g3, 4, %g3
        add %o1, %o0, %o0
        st %o0, [%g4 + -4]
        ba L109
        nop
L110:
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
        be L112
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
L112:
L107:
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
        be L114
        nop
        sethi %hi(s_42), %o0
        or %o0, %lo(s_42), %o0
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
L114:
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
        sethi %hi(s_43), %o0
        or %o0, %lo(s_43), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_44), %o0
        or %o0, %lo(s_44), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_45), %o0
        or %o0, %lo(s_45), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_46), %o0
        or %o0, %lo(s_46), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_put
        nop
        add %g3, 20, %g3
        sethi %hi(s_47), %o0
        or %o0, %lo(s_47), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_44), %o0
        or %o0, %lo(s_44), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_48), %o0
        or %o0, %lo(s_48), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_49), %o0
        or %o0, %lo(s_49), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        mov 0, %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_put
        nop
        add %g3, 20, %g3
        sethi %hi(s_50), %o0
        or %o0, %lo(s_50), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_51), %o0
        or %o0, %lo(s_51), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_52), %o0
        or %o0, %lo(s_52), %o0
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
        sethi %hi(s_53), %o0
        or %o0, %lo(s_53), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_51), %o0
        or %o0, %lo(s_51), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_54), %o0
        or %o0, %lo(s_54), %o0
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
        sethi %hi(s_55), %o0
        or %o0, %lo(s_55), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_51), %o0
        or %o0, %lo(s_51), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_56), %o0
        or %o0, %lo(s_56), %o0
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
        sethi %hi(s_57), %o0
        or %o0, %lo(s_57), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_51), %o0
        or %o0, %lo(s_51), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_58), %o0
        or %o0, %lo(s_58), %o0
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
        sethi %hi(s_59), %o0
        or %o0, %lo(s_59), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_51), %o0
        or %o0, %lo(s_51), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_60), %o0
        or %o0, %lo(s_60), %o0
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
        sethi %hi(s_61), %o0
        or %o0, %lo(s_61), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_51), %o0
        or %o0, %lo(s_51), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_62), %o0
        or %o0, %lo(s_62), %o0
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
        sethi %hi(s_63), %o0
        or %o0, %lo(s_63), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_51), %o0
        or %o0, %lo(s_51), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_64), %o0
        or %o0, %lo(s_64), %o0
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
        sethi %hi(s_22), %o0
        or %o0, %lo(s_22), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_51), %o0
        or %o0, %lo(s_51), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        sethi %hi(s_65), %o0
        or %o0, %lo(s_65), %o0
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
        sethi %hi(s_66), %o0
        or %o0, %lo(s_66), %o0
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
        sethi %hi(s_67), %o0
        or %o0, %lo(s_67), %o0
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
        sethi %hi(s_68), %o0
        or %o0, %lo(s_68), %o0
        add %g3, -4, %g3
        st %o0, [%g3 + 0]
        call f_say
        nop
        add %g3, 4, %g3
        call f_selftest
        nop
L116:
        sethi %hi(s_69), %o0
        or %o0, %lo(s_69), %o0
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
        be L118
        nop
        ba L117
        nop
L118:
        ba L116
        nop
L117:
        sethi %hi(s_70), %o0
        or %o0, %lo(s_70), %o0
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
        .ascii "  "; .byte 0
s_21:
        .ascii "Self-test: every program of the cabinet is called."; .byte 0
s_22:
        .ascii "echo"; .byte 0
s_23:
        .byte 0
s_24:
        .ascii "help"; .byte 0
s_25:
        .ascii "list            the objects of the cabinet"; .byte 0
s_26:
        .ascii "show NAME       the DATA of an object, if it is a text"; .byte 0
s_27:
        .ascii "meta NAME       its META"; .byte 0
s_28:
        .ascii "NAME [text]     the object called through its socket (also: run NAME)"; .byte 0
s_29:
        .ascii "selftest        every program called"; .byte 0
s_30:
        .ascii "off             the machine stops"; .byte 0
s_31:
        .ascii "list"; .byte 0
s_32:
        .ascii "selftest"; .byte 0
s_33:
        .ascii "off"; .byte 0
s_34:
        .ascii "show"; .byte 0
s_35:
        .ascii "meta"; .byte 0
s_36:
        .ascii "No such object in the cabinet."; .byte 0
s_37:
        .ascii "name:"; .byte 0
s_38:
        .ascii "  type:"; .byte 0
s_39:
        .ascii "  what:"; .byte 0
s_40:
        .ascii "That object has no text as DATA (it is a program: type its name)."; .byte 0
s_41:
        .ascii "run"; .byte 0
s_42:
        .ascii "Not a word of the shell and not an object of the cabinet ('help' lists the words)."; .byte 0
s_43:
        .ascii "readme"; .byte 0
s_44:
        .ascii "text"; .byte 0
s_45:
        .ascii "what this is"; .byte 0
s_46:
        .ascii "The seed of NinuxOS: a cabinet of objects and a shell, from one source, on this machine."; .byte 0
s_47:
        .ascii "rules"; .byte 0
s_48:
        .ascii "the rules of the system"; .byte 0
s_49:
        .ascii "Objects, not files. Open by presumption. Nothing between the user and what the machine can do."; .byte 0
s_50:
        .ascii "hello"; .byte 0
s_51:
        .ascii "app"; .byte 0
s_52:
        .ascii "a greeting"; .byte 0
s_53:
        .ascii "primes"; .byte 0
s_54:
        .ascii "the primes below 100"; .byte 0
s_55:
        .ascii "fib"; .byte 0
s_56:
        .ascii "23 numbers of Fibonacci"; .byte 0
s_57:
        .ascii "total"; .byte 0
s_58:
        .ascii "1 + 2 + ... + 100"; .byte 0
s_59:
        .ascii "hanoi"; .byte 0
s_60:
        .ascii "ten discs moved, the moves counted"; .byte 0
s_61:
        .ascii "sort"; .byte 0
s_62:
        .ascii "the letters of a text put in order"; .byte 0
s_63:
        .ascii "bits"; .byte 0
s_64:
        .ascii "the word of this machine and its arithmetic"; .byte 0
s_65:
        .ascii "what was typed, said back"; .byte 0
s_66:
        .ascii "NinuxOS seed 0.1 - Functional Objects (DATA + META + SOCKETS) on "; .byte 0
s_67:
        .ascii "Cabinet: "; .byte 0
s_68:
        .ascii " objects. Type 'help'."; .byte 0
s_69:
        .ascii "ninux> "; .byte 0
s_70:
        .ascii "The machine stops."; .byte 0
        .balign 8
load_end:

        .bss
b_CAB: .skip 320
b_LINE: .skip 80
b_WORK: .skip 32
g_COUNT: .skip 8
g_MOVES: .skip 8
boot_stack: .skip 65536
boot_stack_top: .skip 0
