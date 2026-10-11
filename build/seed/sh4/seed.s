# Seed.asmo for SuperH SH-4
# written by py2asm for many machines (pyton/py2many.py), in the syntax of GNU as.
# The bytes of the image were packed by the same back that wrote this text.

        .text
boot:
        mov #(boot_stack_top >> 24), r0
        shll8 r0
        or #(boot_stack_top >> 16 & 255), r0
        shll8 r0
        or #(boot_stack_top >> 8 & 255), r0
        shll8 r0
        or #(boot_stack_top >> 0 & 255), r0
        mov r0, r15
        mov #(f___start >> 24), r0
        shll8 r0
        or #(f___start >> 16 & 255), r0
        shll8 r0
        or #(f___start >> 8 & 255), r0
        shll8 r0
        or #(f___start >> 0 & 255), r0
        jsr @r0        ! f___start
        nop
halted:
        bra .
        nop
f___start:
        add #-8, r15
        sts pr, r3
        mov.l r3, @(4, r15)
        mov.l r14, @(0, r15)
        mov r15, r14
        mov #2, r1
        mov #(g_OWNER >> 24), r0
        shll8 r0
        or #(g_OWNER >> 16 & 255), r0
        shll8 r0
        or #(g_OWNER >> 8 & 255), r0
        shll8 r0
        or #(g_OWNER >> 0 & 255), r0
        mov r0, r3
        mov.l r1, @(0, r3)
        mov #(f_main >> 24), r0
        shll8 r0
        or #(f_main >> 16 & 255), r0
        shll8 r0
        or #(f_main >> 8 & 255), r0
        shll8 r0
        or #(f_main >> 0 & 255), r0
        jsr @r0        ! f_main
        nop
        mov #(halted >> 24), r0
        shll8 r0
        or #(halted >> 16 & 255), r0
        shll8 r0
        or #(halted >> 8 & 255), r0
        shll8 r0
        or #(halted >> 0 & 255), r0
        jmp @r0        ! halted
        nop
f___putc:
        add #-8, r15
        sts pr, r3
        mov.l r3, @(4, r15)
        mov.l r14, @(0, r15)
        mov r15, r14
        mov #-24, r0
        shll8 r0
        shll8 r0
        or #0xc, r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov.l @(8, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        mov.b r1, @r2
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
f___getc:
        add #-8, r15
        sts pr, r3
        mov.l r3, @(4, r15)
        mov.l r14, @(0, r15)
        mov r15, r14
        mov #-24, r0
        shll8 r0
        shll8 r0
        or #0x8, r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #48, r1
        mov.l @(0, r15), r2
        add #4, r15
        mov.l r1, @(0, r2)
        mov #-24, r0
        shll8 r0
        shll8 r0
        or #0x1c, r0
        mov r0, r1
        mov.l @(0, r1), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #31, r1
        mov.l @(0, r15), r2
        add #4, r15
        and r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L1 >> 24), r0
        shll8 r0
        or #(L1 >> 16 & 255), r0
        shll8 r0
        or #(L1 >> 8 & 255), r0
        shll8 r0
        or #(L1 >> 0 & 255), r0
        jmp @r0        ! L1
        nop
        mov #-1, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
L1:
        mov #-24, r0
        shll8 r0
        shll8 r0
        or #0x14, r0
        mov r0, r1
        mov.l @(0, r1), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r0
        shll8 r0
        or #0xff, r0
        mov r0, r1
        mov.l @(0, r15), r2
        add #4, r15
        and r2, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
f___div:
        add #-8, r15
        sts pr, r3
        mov.l r3, @(4, r15)
        mov.l r14, @(0, r15)
        mov r15, r14
        add #-8, r15
        mov #0, r1
        mov #-4, r0
        mov.l r1, @(r0, r14)
        mov #1, r1
        mov #-8, r0
        mov.l r1, @(r0, r14)
        mov.l @(8, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L3 >> 24), r0
        shll8 r0
        or #(L3 >> 16 & 255), r0
        shll8 r0
        or #(L3 >> 8 & 255), r0
        shll8 r0
        or #(L3 >> 0 & 255), r0
        jmp @r0        ! L3
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
L3:
L5:
        mov.l @(8, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov.l @(12, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov.l @(8, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        sub r1, r2
        mov r2, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/ge r2, r1
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L6 >> 24), r0
        shll8 r0
        or #(L6 >> 16 & 255), r0
        shll8 r0
        or #(L6 >> 8 & 255), r0
        shll8 r0
        or #(L6 >> 0 & 255), r0
        jmp @r0        ! L6
        nop
        mov.l @(8, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #1, r1
        mov.l @(0, r15), r2
        add #4, r15
        shad r1, r2
        mov r2, r1
        mov.l r1, @(8, r14)
        mov #-8, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #1, r1
        mov.l @(0, r15), r2
        add #4, r15
        shad r1, r2
        mov r2, r1
        mov #-8, r0
        mov.l r1, @(r0, r14)
        mov #(L5 >> 24), r0
        shll8 r0
        or #(L5 >> 16 & 255), r0
        shll8 r0
        or #(L5 >> 8 & 255), r0
        shll8 r0
        or #(L5 >> 0 & 255), r0
        jmp @r0        ! L5
        nop
L6:
L7:
        mov #-8, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        add #-1, r1
        neg r1, r1
        tst r1, r1
        bf . + 20
        mov #(L8 >> 24), r0
        shll8 r0
        or #(L8 >> 16 & 255), r0
        shll8 r0
        or #(L8 >> 8 & 255), r0
        shll8 r0
        or #(L8 >> 0 & 255), r0
        jmp @r0        ! L8
        nop
        mov.l @(12, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov.l @(8, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/ge r1, r2
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L9 >> 24), r0
        shll8 r0
        or #(L9 >> 16 & 255), r0
        shll8 r0
        or #(L9 >> 8 & 255), r0
        shll8 r0
        or #(L9 >> 0 & 255), r0
        jmp @r0        ! L9
        nop
        mov.l @(12, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov.l @(8, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        sub r1, r2
        mov r2, r1
        mov.l r1, @(12, r14)
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-8, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        or r2, r1
        mov #-4, r0
        mov.l r1, @(r0, r14)
L9:
        mov.l @(8, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #1, r1
        mov.l @(0, r15), r2
        add #4, r15
        neg r1, r1
        shad r1, r2
        mov r2, r1
        mov.l r1, @(8, r14)
        mov #-8, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #1, r1
        mov.l @(0, r15), r2
        add #4, r15
        neg r1, r1
        shad r1, r2
        mov r2, r1
        mov #-8, r0
        mov.l r1, @(r0, r14)
        mov #(L7 >> 24), r0
        shll8 r0
        or #(L7 >> 16 & 255), r0
        shll8 r0
        or #(L7 >> 8 & 255), r0
        shll8 r0
        or #(L7 >> 0 & 255), r0
        jmp @r0        ! L7
        nop
L8:
        mov #-4, r0
        mov.l @(r0, r14), r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
f___mod:
        add #-8, r15
        sts pr, r3
        mov.l r3, @(4, r15)
        mov.l r14, @(0, r15)
        mov r15, r14
        mov.l @(12, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov.l @(12, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov.l @(8, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f___div >> 24), r0
        shll8 r0
        or #(f___div >> 16 & 255), r0
        shll8 r0
        or #(f___div >> 8 & 255), r0
        shll8 r0
        or #(f___div >> 0 & 255), r0
        jsr @r0        ! f___div
        nop
        add #8, r15
        add #-4, r15
        mov.l r1, @(0, r15)
        mov.l @(8, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        mul.l r2, r1
        sts macl, r1
        mov.l @(0, r15), r2
        add #4, r15
        sub r1, r2
        mov r2, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
f_tm_puts:
        add #-8, r15
        sts pr, r3
        mov.l r3, @(4, r15)
        mov.l r14, @(0, r15)
        mov r15, r14
L11:
        mov.l @(8, r14), r1
        mov.b @r1, r1
        extu.b r1, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        add #-1, r1
        neg r1, r1
        tst r1, r1
        bf . + 20
        mov #(L12 >> 24), r0
        shll8 r0
        or #(L12 >> 16 & 255), r0
        shll8 r0
        or #(L12 >> 8 & 255), r0
        shll8 r0
        or #(L12 >> 0 & 255), r0
        jmp @r0        ! L12
        nop
        mov.l @(8, r14), r1
        mov.b @r1, r1
        extu.b r1, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f___putc >> 24), r0
        shll8 r0
        or #(f___putc >> 16 & 255), r0
        shll8 r0
        or #(f___putc >> 8 & 255), r0
        shll8 r0
        or #(f___putc >> 0 & 255), r0
        jsr @r0        ! f___putc
        nop
        add #4, r15
        mov.l @(8, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #1, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.l r1, @(8, r14)
        mov #(L11 >> 24), r0
        shll8 r0
        or #(L11 >> 16 & 255), r0
        shll8 r0
        or #(L11 >> 8 & 255), r0
        shll8 r0
        or #(L11 >> 0 & 255), r0
        jmp @r0        ! L11
        nop
L12:
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
f_tm_putn:
        add #-8, r15
        sts pr, r3
        mov.l r3, @(4, r15)
        mov.l r14, @(0, r15)
        mov r15, r14
        mov.l @(8, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #10, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/ge r1, r2
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L13 >> 24), r0
        shll8 r0
        or #(L13 >> 16 & 255), r0
        shll8 r0
        or #(L13 >> 8 & 255), r0
        shll8 r0
        or #(L13 >> 0 & 255), r0
        jmp @r0        ! L13
        nop
        mov.l @(8, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #10, r1
        mov.l @(0, r15), r2
        add #4, r15
        add #-8, r15
        mov.l r2, @(4, r15)
        mov.l r1, @(0, r15)
        mov #(f___div >> 24), r0
        shll8 r0
        or #(f___div >> 16 & 255), r0
        shll8 r0
        or #(f___div >> 8 & 255), r0
        shll8 r0
        or #(f___div >> 0 & 255), r0
        jsr @r0        ! f___div
        nop
        add #8, r15
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_putn >> 24), r0
        shll8 r0
        or #(f_tm_putn >> 16 & 255), r0
        shll8 r0
        or #(f_tm_putn >> 8 & 255), r0
        shll8 r0
        or #(f_tm_putn >> 0 & 255), r0
        jsr @r0        ! f_tm_putn
        nop
        add #4, r15
L13:
        mov #48, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov.l @(8, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #10, r1
        mov.l @(0, r15), r2
        add #4, r15
        add #-8, r15
        mov.l r2, @(4, r15)
        mov.l r1, @(0, r15)
        mov #(f___mod >> 24), r0
        shll8 r0
        or #(f___mod >> 16 & 255), r0
        shll8 r0
        or #(f___mod >> 8 & 255), r0
        shll8 r0
        or #(f___mod >> 0 & 255), r0
        jsr @r0        ! f___mod
        nop
        add #8, r15
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f___putc >> 24), r0
        shll8 r0
        or #(f___putc >> 16 & 255), r0
        shll8 r0
        or #(f___putc >> 8 & 255), r0
        shll8 r0
        or #(f___putc >> 0 & 255), r0
        jsr @r0        ! f___putc
        nop
        add #4, r15
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
f_tm_nl:
        add #-8, r15
        sts pr, r3
        mov.l r3, @(4, r15)
        mov.l r14, @(0, r15)
        mov r15, r14
        mov #13, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f___putc >> 24), r0
        shll8 r0
        or #(f___putc >> 16 & 255), r0
        shll8 r0
        or #(f___putc >> 8 & 255), r0
        shll8 r0
        or #(f___putc >> 0 & 255), r0
        jsr @r0        ! f___putc
        nop
        add #4, r15
        mov #10, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f___putc >> 24), r0
        shll8 r0
        or #(f___putc >> 16 & 255), r0
        shll8 r0
        or #(f___putc >> 8 & 255), r0
        shll8 r0
        or #(f___putc >> 0 & 255), r0
        jsr @r0        ! f___putc
        nop
        add #4, r15
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
f_tm_head:
        add #-8, r15
        sts pr, r3
        mov.l r3, @(4, r15)
        mov.l r14, @(0, r15)
        mov r15, r14
        mov #32, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
f_tm_seal:
        add #-8, r15
        sts pr, r3
        mov.l r3, @(4, r15)
        mov.l r14, @(0, r15)
        mov r15, r14
        mov.l @(8, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #4, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.l @(0, r1), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov.l @(8, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #8, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.l @(0, r1), r1
        mov.l @(0, r15), r2
        add #4, r15
        xor r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov.l @(8, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #12, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.l @(0, r1), r1
        mov.l @(0, r15), r2
        add #4, r15
        xor r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov.l @(8, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #16, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.l @(0, r1), r1
        mov.l @(0, r15), r2
        add #4, r15
        xor r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #91, r0
        shll8 r0
        or #0x4e, r0
        mov r0, r1
        mov.l @(0, r15), r2
        add #4, r15
        xor r2, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
f_tm_write:
        add #-8, r15
        sts pr, r3
        mov.l r3, @(4, r15)
        mov.l r14, @(0, r15)
        mov r15, r14
        mov.l @(24, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #91, r0
        shll8 r0
        or #0x4e, r0
        mov r0, r1
        mov.l @(0, r15), r2
        add #4, r15
        mov.l r1, @(0, r2)
        mov.l @(24, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #4, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov.l @(20, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        mov.l r1, @(0, r2)
        mov.l @(24, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #8, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov.l @(16, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        mov.l r1, @(0, r2)
        mov.l @(24, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #12, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov.l @(12, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        mov.l r1, @(0, r2)
        mov.l @(24, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #16, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov.l @(8, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        mov.l r1, @(0, r2)
        mov.l @(24, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #20, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov.l @(24, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_seal >> 24), r0
        shll8 r0
        or #(f_tm_seal >> 16 & 255), r0
        shll8 r0
        or #(f_tm_seal >> 8 & 255), r0
        shll8 r0
        or #(f_tm_seal >> 0 & 255), r0
        jsr @r0        ! f_tm_seal
        nop
        add #4, r15
        mov.l @(0, r15), r2
        add #4, r15
        mov.l r1, @(0, r2)
        mov.l @(24, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov.l @(20, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #8, r1
        mov.l @(0, r15), r2
        add #4, r15
        sub r1, r2
        mov r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov.l @(20, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        mov.l r1, @(0, r2)
        mov.l @(24, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov.l @(20, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #4, r1
        mov.l @(0, r15), r2
        add #4, r15
        sub r1, r2
        mov r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #93, r0
        shll8 r0
        or #0x4e, r0
        mov r0, r1
        mov.l @(0, r15), r2
        add #4, r15
        mov.l r1, @(0, r2)
        mov.l @(24, r14), r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
f_tm_fill:
        add #-8, r15
        sts pr, r3
        mov.l r3, @(4, r15)
        mov.l r14, @(0, r15)
        mov r15, r14
        add #-8, r15
        mov #0, r1
        mov #-4, r0
        mov.l r1, @(r0, r14)
        mov.l @(12, r14), r1
        mov #-8, r0
        mov.l r1, @(r0, r14)
L15:
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-8, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/gt r2, r1
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L17 >> 24), r0
        shll8 r0
        or #(L17 >> 16 & 255), r0
        shll8 r0
        or #(L17 >> 8 & 255), r0
        shll8 r0
        or #(L17 >> 0 & 255), r0
        jmp @r0        ! L17
        nop
        mov.l @(16, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-4, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov.l @(8, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        mov.b r1, @r2
L16:
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #1, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov #-4, r0
        mov.l r1, @(r0, r14)
        mov #(L15 >> 24), r0
        shll8 r0
        or #(L15 >> 16 & 255), r0
        shll8 r0
        or #(L15 >> 8 & 255), r0
        shll8 r0
        or #(L15 >> 0 & 255), r0
        jmp @r0        ! L15
        nop
L17:
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
f_tm_start:
        add #-8, r15
        sts pr, r3
        mov.l r3, @(4, r15)
        mov.l r14, @(0, r15)
        mov r15, r14
        mov.l @(12, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #15, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-16, r1
        mov.l @(0, r15), r2
        add #4, r15
        and r2, r1
        mov #(g_TM_FROM >> 24), r0
        shll8 r0
        or #(g_TM_FROM >> 16 & 255), r0
        shll8 r0
        or #(g_TM_FROM >> 8 & 255), r0
        shll8 r0
        or #(g_TM_FROM >> 0 & 255), r0
        mov r0, r3
        mov.l r1, @(0, r3)
        mov.l @(8, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #16, r1
        mov.l @(0, r15), r2
        add #4, r15
        sub r1, r2
        mov r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-16, r1
        mov.l @(0, r15), r2
        add #4, r15
        and r2, r1
        mov #(g_TM_BYTES >> 24), r0
        shll8 r0
        or #(g_TM_BYTES >> 16 & 255), r0
        shll8 r0
        or #(g_TM_BYTES >> 8 & 255), r0
        shll8 r0
        or #(g_TM_BYTES >> 0 & 255), r0
        mov r0, r3
        mov.l r1, @(0, r3)
        mov #0, r1
        mov #(g_TM_FAULTS >> 24), r0
        shll8 r0
        or #(g_TM_FAULTS >> 16 & 255), r0
        shll8 r0
        or #(g_TM_FAULTS >> 8 & 255), r0
        shll8 r0
        or #(g_TM_FAULTS >> 0 & 255), r0
        mov r0, r3
        mov.l r1, @(0, r3)
        mov #(g_TM_BYTES >> 24), r0
        shll8 r0
        or #(g_TM_BYTES >> 16 & 255), r0
        shll8 r0
        or #(g_TM_BYTES >> 8 & 255), r0
        shll8 r0
        or #(g_TM_BYTES >> 0 & 255), r0
        mov r0, r3
        mov.l @(0, r3), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #1, r0
        shll8 r0
        mov r0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/gt r2, r1
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L18 >> 24), r0
        shll8 r0
        or #(L18 >> 16 & 255), r0
        shll8 r0
        or #(L18 >> 8 & 255), r0
        shll8 r0
        or #(L18 >> 0 & 255), r0
        jmp @r0        ! L18
        nop
        mov #0, r1
        mov #(g_TM_BYTES >> 24), r0
        shll8 r0
        or #(g_TM_BYTES >> 16 & 255), r0
        shll8 r0
        or #(g_TM_BYTES >> 8 & 255), r0
        shll8 r0
        or #(g_TM_BYTES >> 0 & 255), r0
        mov r0, r3
        mov.l r1, @(0, r3)
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
L18:
        mov #(g_TM_FROM >> 24), r0
        shll8 r0
        or #(g_TM_FROM >> 16 & 255), r0
        shll8 r0
        or #(g_TM_FROM >> 8 & 255), r0
        shll8 r0
        or #(g_TM_FROM >> 0 & 255), r0
        mov r0, r3
        mov.l @(0, r3), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(g_TM_BYTES >> 24), r0
        shll8 r0
        or #(g_TM_BYTES >> 16 & 255), r0
        shll8 r0
        or #(g_TM_BYTES >> 8 & 255), r0
        shll8 r0
        or #(g_TM_BYTES >> 0 & 255), r0
        mov r0, r3
        mov.l @(0, r3), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r0
        shll8 r0
        or #0xe5, r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_fill >> 24), r0
        shll8 r0
        or #(f_tm_fill >> 16 & 255), r0
        shll8 r0
        or #(f_tm_fill >> 8 & 255), r0
        shll8 r0
        or #(f_tm_fill >> 0 & 255), r0
        jsr @r0        ! f_tm_fill
        nop
        add #12, r15
        mov #(g_TM_FROM >> 24), r0
        shll8 r0
        or #(g_TM_FROM >> 16 & 255), r0
        shll8 r0
        or #(g_TM_FROM >> 8 & 255), r0
        shll8 r0
        or #(g_TM_FROM >> 0 & 255), r0
        mov r0, r3
        mov.l @(0, r3), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(g_TM_BYTES >> 24), r0
        shll8 r0
        or #(g_TM_BYTES >> 16 & 255), r0
        shll8 r0
        or #(g_TM_BYTES >> 8 & 255), r0
        shll8 r0
        or #(g_TM_BYTES >> 0 & 255), r0
        mov r0, r3
        mov.l @(0, r3), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_write >> 24), r0
        shll8 r0
        or #(f_tm_write >> 16 & 255), r0
        shll8 r0
        or #(f_tm_write >> 8 & 255), r0
        shll8 r0
        or #(f_tm_write >> 0 & 255), r0
        jsr @r0        ! f_tm_write
        nop
        add #20, r15
        mov #(g_TM_BYTES >> 24), r0
        shll8 r0
        or #(g_TM_BYTES >> 16 & 255), r0
        shll8 r0
        or #(g_TM_BYTES >> 8 & 255), r0
        shll8 r0
        or #(g_TM_BYTES >> 0 & 255), r0
        mov r0, r3
        mov.l @(0, r3), r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
f_tm_inside:
        add #-8, r15
        sts pr, r3
        mov.l r3, @(4, r15)
        mov.l r14, @(0, r15)
        mov r15, r14
        mov.l @(8, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_head >> 24), r0
        shll8 r0
        or #(f_tm_head >> 16 & 255), r0
        shll8 r0
        or #(f_tm_head >> 8 & 255), r0
        shll8 r0
        or #(f_tm_head >> 0 & 255), r0
        jsr @r0        ! f_tm_head
        nop
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
f_tm_holds:
        add #-8, r15
        sts pr, r3
        mov.l r3, @(4, r15)
        mov.l r14, @(0, r15)
        mov r15, r14
        mov.l @(8, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #4, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.l @(0, r1), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_head >> 24), r0
        shll8 r0
        or #(f_tm_head >> 16 & 255), r0
        shll8 r0
        or #(f_tm_head >> 8 & 255), r0
        shll8 r0
        or #(f_tm_head >> 0 & 255), r0
        jsr @r0        ! f_tm_head
        nop
        mov.l @(0, r15), r2
        add #4, r15
        sub r1, r2
        mov r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #8, r1
        mov.l @(0, r15), r2
        add #4, r15
        sub r1, r2
        mov r2, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
f_tm_sound:
        add #-8, r15
        sts pr, r3
        mov.l r3, @(4, r15)
        mov.l r14, @(0, r15)
        mov r15, r14
        add #-4, r15
        mov.l @(8, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #4, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.l @(0, r1), r1
        mov #-4, r0
        mov.l r1, @(r0, r14)
        mov.l @(8, r14), r1
        mov.l @(0, r1), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #91, r0
        shll8 r0
        or #0x4e, r0
        mov r0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        add #-1, r1
        neg r1, r1
        tst r1, r1
        bt . + 20
        mov #(L22 >> 24), r0
        shll8 r0
        or #(L22 >> 16 & 255), r0
        shll8 r0
        or #(L22 >> 8 & 255), r0
        shll8 r0
        or #(L22 >> 0 & 255), r0
        jmp @r0        ! L22
        nop
        mov.l @(8, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #20, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.l @(0, r1), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov.l @(8, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_seal >> 24), r0
        shll8 r0
        or #(f_tm_seal >> 16 & 255), r0
        shll8 r0
        or #(f_tm_seal >> 8 & 255), r0
        shll8 r0
        or #(f_tm_seal >> 0 & 255), r0
        jsr @r0        ! f_tm_seal
        nop
        add #4, r15
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        add #-1, r1
        neg r1, r1
L22:
        tst r1, r1
        bf . + 20
        mov #(L20 >> 24), r0
        shll8 r0
        or #(L20 >> 16 & 255), r0
        shll8 r0
        or #(L20 >> 8 & 255), r0
        shll8 r0
        or #(L20 >> 0 & 255), r0
        jmp @r0        ! L20
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
L20:
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_head >> 24), r0
        shll8 r0
        or #(f_tm_head >> 16 & 255), r0
        shll8 r0
        or #(f_tm_head >> 8 & 255), r0
        shll8 r0
        or #(f_tm_head >> 0 & 255), r0
        jsr @r0        ! f_tm_head
        nop
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #8, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/gt r2, r1
        movt r1
        tst r1, r1
        bt . + 20
        mov #(L25 >> 24), r0
        shll8 r0
        or #(L25 >> 16 & 255), r0
        shll8 r0
        or #(L25 >> 8 & 255), r0
        shll8 r0
        or #(L25 >> 0 & 255), r0
        jmp @r0        ! L25
        nop
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(g_TM_BYTES >> 24), r0
        shll8 r0
        or #(g_TM_BYTES >> 16 & 255), r0
        shll8 r0
        or #(g_TM_BYTES >> 8 & 255), r0
        shll8 r0
        or #(g_TM_BYTES >> 0 & 255), r0
        mov r0, r3
        mov.l @(0, r3), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov.l @(8, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(g_TM_FROM >> 24), r0
        shll8 r0
        or #(g_TM_FROM >> 16 & 255), r0
        shll8 r0
        or #(g_TM_FROM >> 8 & 255), r0
        shll8 r0
        or #(g_TM_FROM >> 0 & 255), r0
        mov r0, r3
        mov.l @(0, r3), r1
        mov.l @(0, r15), r2
        add #4, r15
        sub r1, r2
        mov r2, r1
        mov.l @(0, r15), r2
        add #4, r15
        sub r1, r2
        mov r2, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/gt r1, r2
        movt r1
L25:
        tst r1, r1
        bf . + 20
        mov #(L23 >> 24), r0
        shll8 r0
        or #(L23 >> 16 & 255), r0
        shll8 r0
        or #(L23 >> 8 & 255), r0
        shll8 r0
        or #(L23 >> 0 & 255), r0
        jmp @r0        ! L23
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
L23:
        mov.l @(8, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-4, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #8, r1
        mov.l @(0, r15), r2
        add #4, r15
        sub r1, r2
        mov r2, r1
        mov.l @(0, r1), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-4, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L26 >> 24), r0
        shll8 r0
        or #(L26 >> 16 & 255), r0
        shll8 r0
        or #(L26 >> 8 & 255), r0
        shll8 r0
        or #(L26 >> 0 & 255), r0
        jmp @r0        ! L26
        nop
        mov.l @(8, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-4, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #4, r1
        mov.l @(0, r15), r2
        add #4, r15
        sub r1, r2
        mov r2, r1
        mov.l @(0, r1), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #93, r0
        shll8 r0
        or #0x4e, r0
        mov r0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
L26:
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
f_tm_next:
        add #-8, r15
        sts pr, r3
        mov.l r3, @(4, r15)
        mov.l r14, @(0, r15)
        mov r15, r14
        mov.l @(8, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_sound >> 24), r0
        shll8 r0
        or #(f_tm_sound >> 16 & 255), r0
        shll8 r0
        or #(f_tm_sound >> 8 & 255), r0
        shll8 r0
        or #(f_tm_sound >> 0 & 255), r0
        jsr @r0        ! f_tm_sound
        nop
        add #4, r15
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L29 >> 24), r0
        shll8 r0
        or #(L29 >> 16 & 255), r0
        shll8 r0
        or #(L29 >> 8 & 255), r0
        shll8 r0
        or #(L29 >> 0 & 255), r0
        jmp @r0        ! L29
        nop
        mov.l @(8, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #20, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.l @(0, r1), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov.l @(8, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_seal >> 24), r0
        shll8 r0
        or #(f_tm_seal >> 16 & 255), r0
        shll8 r0
        or #(f_tm_seal >> 8 & 255), r0
        shll8 r0
        or #(f_tm_seal >> 0 & 255), r0
        jsr @r0        ! f_tm_seal
        nop
        add #4, r15
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        add #-1, r1
        neg r1, r1
L29:
        tst r1, r1
        bf . + 20
        mov #(L27 >> 24), r0
        shll8 r0
        or #(L27 >> 16 & 255), r0
        shll8 r0
        or #(L27 >> 8 & 255), r0
        shll8 r0
        or #(L27 >> 0 & 255), r0
        jmp @r0        ! L27
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
L27:
        mov.l @(8, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov.l @(8, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #4, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.l @(0, r1), r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.l r1, @(8, r14)
        mov.l @(8, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(g_TM_FROM >> 24), r0
        shll8 r0
        or #(g_TM_FROM >> 16 & 255), r0
        shll8 r0
        or #(g_TM_FROM >> 8 & 255), r0
        shll8 r0
        or #(g_TM_FROM >> 0 & 255), r0
        mov r0, r3
        mov.l @(0, r3), r1
        mov.l @(0, r15), r2
        add #4, r15
        sub r1, r2
        mov r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(g_TM_BYTES >> 24), r0
        shll8 r0
        or #(g_TM_BYTES >> 16 & 255), r0
        shll8 r0
        or #(g_TM_BYTES >> 8 & 255), r0
        shll8 r0
        or #(g_TM_BYTES >> 0 & 255), r0
        mov r0, r3
        mov.l @(0, r3), r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/ge r1, r2
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L30 >> 24), r0
        shll8 r0
        or #(L30 >> 16 & 255), r0
        shll8 r0
        or #(L30 >> 8 & 255), r0
        shll8 r0
        or #(L30 >> 0 & 255), r0
        jmp @r0        ! L30
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
L30:
        mov.l @(8, r14), r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
f_tm_find:
        add #-8, r15
        sts pr, r3
        mov.l r3, @(4, r15)
        mov.l r14, @(0, r15)
        mov r15, r14
        add #-4, r15
        mov #(g_TM_BYTES >> 24), r0
        shll8 r0
        or #(g_TM_BYTES >> 16 & 255), r0
        shll8 r0
        or #(g_TM_BYTES >> 8 & 255), r0
        shll8 r0
        or #(g_TM_BYTES >> 0 & 255), r0
        mov r0, r3
        mov.l @(0, r3), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L32 >> 24), r0
        shll8 r0
        or #(L32 >> 16 & 255), r0
        shll8 r0
        or #(L32 >> 8 & 255), r0
        shll8 r0
        or #(L32 >> 0 & 255), r0
        jmp @r0        ! L32
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
L32:
        mov #(g_TM_FROM >> 24), r0
        shll8 r0
        or #(g_TM_FROM >> 16 & 255), r0
        shll8 r0
        or #(g_TM_FROM >> 8 & 255), r0
        shll8 r0
        or #(g_TM_FROM >> 0 & 255), r0
        mov r0, r3
        mov.l @(0, r3), r1
        mov #-4, r0
        mov.l r1, @(r0, r14)
L34:
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        add #-1, r1
        neg r1, r1
        tst r1, r1
        bf . + 20
        mov #(L35 >> 24), r0
        shll8 r0
        or #(L35 >> 16 & 255), r0
        shll8 r0
        or #(L35 >> 8 & 255), r0
        shll8 r0
        or #(L35 >> 0 & 255), r0
        jmp @r0        ! L35
        nop
        mov.l @(8, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-4, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        sub r1, r2
        mov r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/ge r1, r2
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L38 >> 24), r0
        shll8 r0
        or #(L38 >> 16 & 255), r0
        shll8 r0
        or #(L38 >> 8 & 255), r0
        shll8 r0
        or #(L38 >> 0 & 255), r0
        jmp @r0        ! L38
        nop
        mov.l @(8, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-4, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        sub r1, r2
        mov r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #4, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.l @(0, r1), r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/gt r2, r1
        movt r1
L38:
        tst r1, r1
        bf . + 20
        mov #(L36 >> 24), r0
        shll8 r0
        or #(L36 >> 16 & 255), r0
        shll8 r0
        or #(L36 >> 8 & 255), r0
        shll8 r0
        or #(L36 >> 0 & 255), r0
        jmp @r0        ! L36
        nop
        mov #-4, r0
        mov.l @(r0, r14), r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
L36:
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_next >> 24), r0
        shll8 r0
        or #(f_tm_next >> 16 & 255), r0
        shll8 r0
        or #(f_tm_next >> 8 & 255), r0
        shll8 r0
        or #(f_tm_next >> 0 & 255), r0
        jsr @r0        ! f_tm_next
        nop
        add #4, r15
        mov #-4, r0
        mov.l r1, @(r0, r14)
        mov #(L34 >> 24), r0
        shll8 r0
        or #(L34 >> 16 & 255), r0
        shll8 r0
        or #(L34 >> 8 & 255), r0
        shll8 r0
        or #(L34 >> 0 & 255), r0
        jmp @r0        ! L34
        nop
L35:
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
f_tm_free:
        add #-8, r15
        sts pr, r3
        mov.l r3, @(4, r15)
        mov.l r14, @(0, r15)
        mov r15, r14
        add #-8, r15
        mov #0, r1
        mov #-4, r0
        mov.l r1, @(r0, r14)
        mov #(g_TM_FROM >> 24), r0
        shll8 r0
        or #(g_TM_FROM >> 16 & 255), r0
        shll8 r0
        or #(g_TM_FROM >> 8 & 255), r0
        shll8 r0
        or #(g_TM_FROM >> 0 & 255), r0
        mov r0, r3
        mov.l @(0, r3), r1
        mov #-8, r0
        mov.l r1, @(r0, r14)
L39:
        mov #-8, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        add #-1, r1
        neg r1, r1
        tst r1, r1
        bf . + 20
        mov #(L41 >> 24), r0
        shll8 r0
        or #(L41 >> 16 & 255), r0
        shll8 r0
        or #(L41 >> 8 & 255), r0
        shll8 r0
        or #(L41 >> 0 & 255), r0
        jmp @r0        ! L41
        nop
        mov #(g_TM_BYTES >> 24), r0
        shll8 r0
        or #(g_TM_BYTES >> 16 & 255), r0
        shll8 r0
        or #(g_TM_BYTES >> 8 & 255), r0
        shll8 r0
        or #(g_TM_BYTES >> 0 & 255), r0
        mov r0, r3
        mov.l @(0, r3), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        add #-1, r1
        neg r1, r1
L41:
        tst r1, r1
        bf . + 20
        mov #(L40 >> 24), r0
        shll8 r0
        or #(L40 >> 16 & 255), r0
        shll8 r0
        or #(L40 >> 8 & 255), r0
        shll8 r0
        or #(L40 >> 0 & 255), r0
        jmp @r0        ! L40
        nop
        mov #-8, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #8, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.l @(0, r1), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L42 >> 24), r0
        shll8 r0
        or #(L42 >> 16 & 255), r0
        shll8 r0
        or #(L42 >> 8 & 255), r0
        shll8 r0
        or #(L42 >> 0 & 255), r0
        jmp @r0        ! L42
        nop
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-8, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_holds >> 24), r0
        shll8 r0
        or #(f_tm_holds >> 16 & 255), r0
        shll8 r0
        or #(f_tm_holds >> 8 & 255), r0
        shll8 r0
        or #(f_tm_holds >> 0 & 255), r0
        jsr @r0        ! f_tm_holds
        nop
        add #4, r15
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov #-4, r0
        mov.l r1, @(r0, r14)
L42:
        mov #-8, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_next >> 24), r0
        shll8 r0
        or #(f_tm_next >> 16 & 255), r0
        shll8 r0
        or #(f_tm_next >> 8 & 255), r0
        shll8 r0
        or #(f_tm_next >> 0 & 255), r0
        jsr @r0        ! f_tm_next
        nop
        add #4, r15
        mov #-8, r0
        mov.l r1, @(r0, r14)
        mov #(L39 >> 24), r0
        shll8 r0
        or #(L39 >> 16 & 255), r0
        shll8 r0
        or #(L39 >> 8 & 255), r0
        shll8 r0
        or #(L39 >> 0 & 255), r0
        jmp @r0        ! L39
        nop
L40:
        mov #-4, r0
        mov.l @(r0, r14), r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
f_tm_largest:
        add #-8, r15
        sts pr, r3
        mov.l r3, @(4, r15)
        mov.l r14, @(0, r15)
        mov r15, r14
        add #-8, r15
        mov #0, r1
        mov #-4, r0
        mov.l r1, @(r0, r14)
        mov #(g_TM_FROM >> 24), r0
        shll8 r0
        or #(g_TM_FROM >> 16 & 255), r0
        shll8 r0
        or #(g_TM_FROM >> 8 & 255), r0
        shll8 r0
        or #(g_TM_FROM >> 0 & 255), r0
        mov r0, r3
        mov.l @(0, r3), r1
        mov #-8, r0
        mov.l r1, @(r0, r14)
L44:
        mov #-8, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        add #-1, r1
        neg r1, r1
        tst r1, r1
        bf . + 20
        mov #(L46 >> 24), r0
        shll8 r0
        or #(L46 >> 16 & 255), r0
        shll8 r0
        or #(L46 >> 8 & 255), r0
        shll8 r0
        or #(L46 >> 0 & 255), r0
        jmp @r0        ! L46
        nop
        mov #(g_TM_BYTES >> 24), r0
        shll8 r0
        or #(g_TM_BYTES >> 16 & 255), r0
        shll8 r0
        or #(g_TM_BYTES >> 8 & 255), r0
        shll8 r0
        or #(g_TM_BYTES >> 0 & 255), r0
        mov r0, r3
        mov.l @(0, r3), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        add #-1, r1
        neg r1, r1
L46:
        tst r1, r1
        bf . + 20
        mov #(L45 >> 24), r0
        shll8 r0
        or #(L45 >> 16 & 255), r0
        shll8 r0
        or #(L45 >> 8 & 255), r0
        shll8 r0
        or #(L45 >> 0 & 255), r0
        jmp @r0        ! L45
        nop
        mov #-8, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #8, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.l @(0, r1), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L49 >> 24), r0
        shll8 r0
        or #(L49 >> 16 & 255), r0
        shll8 r0
        or #(L49 >> 8 & 255), r0
        shll8 r0
        or #(L49 >> 0 & 255), r0
        jmp @r0        ! L49
        nop
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        tst r1, r1
        bt . + 20
        mov #(L50 >> 24), r0
        shll8 r0
        or #(L50 >> 16 & 255), r0
        shll8 r0
        or #(L50 >> 8 & 255), r0
        shll8 r0
        or #(L50 >> 0 & 255), r0
        jmp @r0        ! L50
        nop
        mov #-8, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_holds >> 24), r0
        shll8 r0
        or #(f_tm_holds >> 16 & 255), r0
        shll8 r0
        or #(f_tm_holds >> 8 & 255), r0
        shll8 r0
        or #(f_tm_holds >> 0 & 255), r0
        jsr @r0        ! f_tm_holds
        nop
        add #4, r15
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_holds >> 24), r0
        shll8 r0
        or #(f_tm_holds >> 16 & 255), r0
        shll8 r0
        or #(f_tm_holds >> 8 & 255), r0
        shll8 r0
        or #(f_tm_holds >> 0 & 255), r0
        jsr @r0        ! f_tm_holds
        nop
        add #4, r15
        mov.l @(0, r15), r2
        add #4, r15
        cmp/gt r1, r2
        movt r1
L50:
L49:
        tst r1, r1
        bf . + 20
        mov #(L47 >> 24), r0
        shll8 r0
        or #(L47 >> 16 & 255), r0
        shll8 r0
        or #(L47 >> 8 & 255), r0
        shll8 r0
        or #(L47 >> 0 & 255), r0
        jmp @r0        ! L47
        nop
        mov #-8, r0
        mov.l @(r0, r14), r1
        mov #-4, r0
        mov.l r1, @(r0, r14)
L47:
        mov #-8, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_next >> 24), r0
        shll8 r0
        or #(f_tm_next >> 16 & 255), r0
        shll8 r0
        or #(f_tm_next >> 8 & 255), r0
        shll8 r0
        or #(f_tm_next >> 0 & 255), r0
        jsr @r0        ! f_tm_next
        nop
        add #4, r15
        mov #-8, r0
        mov.l r1, @(r0, r14)
        mov #(L44 >> 24), r0
        shll8 r0
        or #(L44 >> 16 & 255), r0
        shll8 r0
        or #(L44 >> 8 & 255), r0
        shll8 r0
        or #(L44 >> 0 & 255), r0
        jmp @r0        ! L44
        nop
L45:
        mov #-4, r0
        mov.l @(r0, r14), r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
f_tm_may:
        add #-8, r15
        sts pr, r3
        mov.l r3, @(4, r15)
        mov.l r14, @(0, r15)
        mov r15, r14
        add #-4, r15
        mov #(f_tm_free >> 24), r0
        shll8 r0
        or #(f_tm_free >> 16 & 255), r0
        shll8 r0
        or #(f_tm_free >> 8 & 255), r0
        shll8 r0
        or #(f_tm_free >> 0 & 255), r0
        jsr @r0        ! f_tm_free
        nop
        mov #-4, r0
        mov.l r1, @(r0, r14)
        mov.l @(8, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #1, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L51 >> 24), r0
        shll8 r0
        or #(L51 >> 16 & 255), r0
        shll8 r0
        or #(L51 >> 8 & 255), r0
        shll8 r0
        or #(L51 >> 0 & 255), r0
        jmp @r0        ! L51
        nop
        mov #-4, r0
        mov.l @(r0, r14), r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
L51:
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #16, r0
        shll8 r0
        mov r0, r1
        mov.l @(0, r15), r2
        add #4, r15
        sub r1, r2
        mov r2, r1
        mov #-4, r0
        mov.l r1, @(r0, r14)
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/gt r2, r1
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L53 >> 24), r0
        shll8 r0
        or #(L53 >> 16 & 255), r0
        shll8 r0
        or #(L53 >> 8 & 255), r0
        shll8 r0
        or #(L53 >> 0 & 255), r0
        jmp @r0        ! L53
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
L53:
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #4, r1
        mov.l @(0, r15), r2
        add #4, r15
        add #-8, r15
        mov.l r2, @(4, r15)
        mov.l r1, @(0, r15)
        mov #(f___div >> 24), r0
        shll8 r0
        or #(f___div >> 16 & 255), r0
        shll8 r0
        or #(f___div >> 8 & 255), r0
        shll8 r0
        or #(f___div >> 0 & 255), r0
        jsr @r0        ! f___div
        nop
        add #8, r15
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #3, r1
        mov.l @(0, r15), r2
        add #4, r15
        mul.l r2, r1
        sts macl, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
f_tm_give:
        add #-8, r15
        sts pr, r3
        mov.l r3, @(4, r15)
        mov.l r14, @(0, r15)
        mov r15, r14
        add #-32, r15
        mov #(g_TM_BYTES >> 24), r0
        shll8 r0
        or #(g_TM_BYTES >> 16 & 255), r0
        shll8 r0
        or #(g_TM_BYTES >> 8 & 255), r0
        shll8 r0
        or #(g_TM_BYTES >> 0 & 255), r0
        mov r0, r3
        mov.l @(0, r3), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        tst r1, r1
        bt . + 20
        mov #(L57 >> 24), r0
        shll8 r0
        or #(L57 >> 16 & 255), r0
        shll8 r0
        or #(L57 >> 8 & 255), r0
        shll8 r0
        or #(L57 >> 0 & 255), r0
        jmp @r0        ! L57
        nop
        mov.l @(20, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #1, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/gt r2, r1
        movt r1
        tst r1, r1
        bt . + 20
        mov #(L57 >> 24), r0
        shll8 r0
        or #(L57 >> 16 & 255), r0
        shll8 r0
        or #(L57 >> 8 & 255), r0
        shll8 r0
        or #(L57 >> 0 & 255), r0
        jmp @r0        ! L57
        nop
        mov.l @(24, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #1, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/gt r2, r1
        movt r1
        tst r1, r1
        bt . + 20
        mov #(L57 >> 24), r0
        shll8 r0
        or #(L57 >> 16 & 255), r0
        shll8 r0
        or #(L57 >> 8 & 255), r0
        shll8 r0
        or #(L57 >> 0 & 255), r0
        jmp @r0        ! L57
        nop
        mov.l @(20, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov.l @(24, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_may >> 24), r0
        shll8 r0
        or #(f_tm_may >> 16 & 255), r0
        shll8 r0
        or #(f_tm_may >> 8 & 255), r0
        shll8 r0
        or #(f_tm_may >> 0 & 255), r0
        jsr @r0        ! f_tm_may
        nop
        add #4, r15
        mov.l @(0, r15), r2
        add #4, r15
        cmp/gt r1, r2
        movt r1
L57:
        tst r1, r1
        bf . + 20
        mov #(L55 >> 24), r0
        shll8 r0
        or #(L55 >> 16 & 255), r0
        shll8 r0
        or #(L55 >> 8 & 255), r0
        shll8 r0
        or #(L55 >> 0 & 255), r0
        jmp @r0        ! L55
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
L55:
        mov #(f_tm_head >> 24), r0
        shll8 r0
        or #(f_tm_head >> 16 & 255), r0
        shll8 r0
        or #(f_tm_head >> 8 & 255), r0
        shll8 r0
        or #(f_tm_head >> 0 & 255), r0
        jsr @r0        ! f_tm_head
        nop
        add #-4, r15
        mov.l r1, @(0, r15)
        mov.l @(20, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #8, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #15, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-16, r1
        mov.l @(0, r15), r2
        add #4, r15
        and r2, r1
        mov #-4, r0
        mov.l r1, @(r0, r14)
        mov #(g_TM_FROM >> 24), r0
        shll8 r0
        or #(g_TM_FROM >> 16 & 255), r0
        shll8 r0
        or #(g_TM_FROM >> 8 & 255), r0
        shll8 r0
        or #(g_TM_FROM >> 0 & 255), r0
        mov r0, r3
        mov.l @(0, r3), r1
        mov #-8, r0
        mov.l r1, @(r0, r14)
L58:
        mov #-8, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        add #-1, r1
        neg r1, r1
        tst r1, r1
        bf . + 20
        mov #(L59 >> 24), r0
        shll8 r0
        or #(L59 >> 16 & 255), r0
        shll8 r0
        or #(L59 >> 8 & 255), r0
        shll8 r0
        or #(L59 >> 0 & 255), r0
        jmp @r0        ! L59
        nop
        mov #-8, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #8, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.l @(0, r1), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L62 >> 24), r0
        shll8 r0
        or #(L62 >> 16 & 255), r0
        shll8 r0
        or #(L62 >> 8 & 255), r0
        shll8 r0
        or #(L62 >> 0 & 255), r0
        jmp @r0        ! L62
        nop
        mov #-8, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #4, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.l @(0, r1), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-4, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/ge r1, r2
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L62 >> 24), r0
        shll8 r0
        or #(L62 >> 16 & 255), r0
        shll8 r0
        or #(L62 >> 8 & 255), r0
        shll8 r0
        or #(L62 >> 0 & 255), r0
        jmp @r0        ! L62
        nop
        mov.l @(8, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        tst r1, r1
        bt . + 20
        mov #(L63 >> 24), r0
        shll8 r0
        or #(L63 >> 16 & 255), r0
        shll8 r0
        or #(L63 >> 8 & 255), r0
        shll8 r0
        or #(L63 >> 0 & 255), r0
        jmp @r0        ! L63
        nop
        mov #-8, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_inside >> 24), r0
        shll8 r0
        or #(f_tm_inside >> 16 & 255), r0
        shll8 r0
        or #(f_tm_inside >> 8 & 255), r0
        shll8 r0
        or #(f_tm_inside >> 0 & 255), r0
        jsr @r0        ! f_tm_inside
        nop
        add #4, r15
        add #-4, r15
        mov.l r1, @(0, r15)
        mov.l @(8, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
L63:
L62:
        tst r1, r1
        bf . + 20
        mov #(L60 >> 24), r0
        shll8 r0
        or #(L60 >> 16 & 255), r0
        shll8 r0
        or #(L60 >> 8 & 255), r0
        shll8 r0
        or #(L60 >> 0 & 255), r0
        jmp @r0        ! L60
        nop
        mov #(L59 >> 24), r0
        shll8 r0
        or #(L59 >> 16 & 255), r0
        shll8 r0
        or #(L59 >> 8 & 255), r0
        shll8 r0
        or #(L59 >> 0 & 255), r0
        jmp @r0        ! L59
        nop
L60:
        mov #-8, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_next >> 24), r0
        shll8 r0
        or #(f_tm_next >> 16 & 255), r0
        shll8 r0
        or #(f_tm_next >> 8 & 255), r0
        shll8 r0
        or #(f_tm_next >> 0 & 255), r0
        jsr @r0        ! f_tm_next
        nop
        add #4, r15
        mov #-8, r0
        mov.l r1, @(r0, r14)
        mov #(L58 >> 24), r0
        shll8 r0
        or #(L58 >> 16 & 255), r0
        shll8 r0
        or #(L58 >> 8 & 255), r0
        shll8 r0
        or #(L58 >> 0 & 255), r0
        jmp @r0        ! L58
        nop
L59:
        mov #-8, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L64 >> 24), r0
        shll8 r0
        or #(L64 >> 16 & 255), r0
        shll8 r0
        or #(L64 >> 8 & 255), r0
        shll8 r0
        or #(L64 >> 0 & 255), r0
        jmp @r0        ! L64
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
L64:
        mov #-8, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #4, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.l @(0, r1), r1
        mov #-12, r0
        mov.l r1, @(r0, r14)
        mov #-12, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-4, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        sub r1, r2
        mov r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_head >> 24), r0
        shll8 r0
        or #(f_tm_head >> 16 & 255), r0
        shll8 r0
        or #(f_tm_head >> 8 & 255), r0
        shll8 r0
        or #(f_tm_head >> 0 & 255), r0
        jsr @r0        ! f_tm_head
        nop
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #8, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #16, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/gt r2, r1
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L66 >> 24), r0
        shll8 r0
        or #(L66 >> 16 & 255), r0
        shll8 r0
        or #(L66 >> 8 & 255), r0
        shll8 r0
        or #(L66 >> 0 & 255), r0
        jmp @r0        ! L66
        nop
        mov #-12, r0
        mov.l @(r0, r14), r1
        mov #-4, r0
        mov.l r1, @(r0, r14)
L66:
        mov #-8, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_inside >> 24), r0
        shll8 r0
        or #(f_tm_inside >> 16 & 255), r0
        shll8 r0
        or #(f_tm_inside >> 8 & 255), r0
        shll8 r0
        or #(f_tm_inside >> 0 & 255), r0
        jsr @r0        ! f_tm_inside
        nop
        add #4, r15
        mov #-16, r0
        mov.l r1, @(r0, r14)
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_head >> 24), r0
        shll8 r0
        or #(f_tm_head >> 16 & 255), r0
        shll8 r0
        or #(f_tm_head >> 8 & 255), r0
        shll8 r0
        or #(f_tm_head >> 0 & 255), r0
        jsr @r0        ! f_tm_head
        nop
        mov.l @(0, r15), r2
        add #4, r15
        sub r1, r2
        mov r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #8, r1
        mov.l @(0, r15), r2
        add #4, r15
        sub r1, r2
        mov r2, r1
        mov #-20, r0
        mov.l r1, @(r0, r14)
        mov #0, r1
        mov #-24, r0
        mov.l r1, @(r0, r14)
        mov #0, r1
        mov #-28, r0
        mov.l r1, @(r0, r14)
        mov #-20, r0
        mov.l @(r0, r14), r1
        mov #-32, r0
        mov.l r1, @(r0, r14)
L68:
        mov #-28, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-32, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/gt r2, r1
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L70 >> 24), r0
        shll8 r0
        or #(L70 >> 16 & 255), r0
        shll8 r0
        or #(L70 >> 8 & 255), r0
        shll8 r0
        or #(L70 >> 0 & 255), r0
        jmp @r0        ! L70
        nop
        mov #-16, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-28, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.b @r1, r1
        extu.b r1, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r0
        shll8 r0
        or #0xe5, r0
        mov r0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        add #-1, r1
        neg r1, r1
        tst r1, r1
        bf . + 20
        mov #(L71 >> 24), r0
        shll8 r0
        or #(L71 >> 16 & 255), r0
        shll8 r0
        or #(L71 >> 8 & 255), r0
        shll8 r0
        or #(L71 >> 0 & 255), r0
        jmp @r0        ! L71
        nop
        mov #1, r1
        mov #-24, r0
        mov.l r1, @(r0, r14)
L71:
L69:
        mov #-28, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #1, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov #-28, r0
        mov.l r1, @(r0, r14)
        mov #(L68 >> 24), r0
        shll8 r0
        or #(L68 >> 16 & 255), r0
        shll8 r0
        or #(L68 >> 8 & 255), r0
        shll8 r0
        or #(L68 >> 0 & 255), r0
        jmp @r0        ! L68
        nop
L70:
        mov #-24, r0
        mov.l @(r0, r14), r1
        tst r1, r1
        bf . + 20
        mov #(L73 >> 24), r0
        shll8 r0
        or #(L73 >> 16 & 255), r0
        shll8 r0
        or #(L73 >> 8 & 255), r0
        shll8 r0
        or #(L73 >> 0 & 255), r0
        jmp @r0        ! L73
        nop
        mov #(g_TM_FAULTS >> 24), r0
        shll8 r0
        or #(g_TM_FAULTS >> 16 & 255), r0
        shll8 r0
        or #(g_TM_FAULTS >> 8 & 255), r0
        shll8 r0
        or #(g_TM_FAULTS >> 0 & 255), r0
        mov r0, r3
        mov.l @(0, r3), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #1, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov #(g_TM_FAULTS >> 24), r0
        shll8 r0
        or #(g_TM_FAULTS >> 16 & 255), r0
        shll8 r0
        or #(g_TM_FAULTS >> 8 & 255), r0
        shll8 r0
        or #(g_TM_FAULTS >> 0 & 255), r0
        mov r0, r3
        mov.l r1, @(0, r3)
        mov #(s_1 >> 24), r0
        shll8 r0
        or #(s_1 >> 16 & 255), r0
        shll8 r0
        or #(s_1 >> 8 & 255), r0
        shll8 r0
        or #(s_1 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_puts >> 24), r0
        shll8 r0
        or #(f_tm_puts >> 16 & 255), r0
        shll8 r0
        or #(f_tm_puts >> 8 & 255), r0
        shll8 r0
        or #(f_tm_puts >> 0 & 255), r0
        jsr @r0        ! f_tm_puts
        nop
        add #4, r15
        mov #(f_tm_nl >> 24), r0
        shll8 r0
        or #(f_tm_nl >> 16 & 255), r0
        shll8 r0
        or #(f_tm_nl >> 8 & 255), r0
        shll8 r0
        or #(f_tm_nl >> 0 & 255), r0
        jsr @r0        ! f_tm_nl
        nop
L73:
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-12, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/gt r2, r1
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L75 >> 24), r0
        shll8 r0
        or #(L75 >> 16 & 255), r0
        shll8 r0
        or #(L75 >> 8 & 255), r0
        shll8 r0
        or #(L75 >> 0 & 255), r0
        jmp @r0        ! L75
        nop
        mov #-8, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-4, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-12, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-4, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        sub r1, r2
        mov r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_write >> 24), r0
        shll8 r0
        or #(f_tm_write >> 16 & 255), r0
        shll8 r0
        or #(f_tm_write >> 8 & 255), r0
        shll8 r0
        or #(f_tm_write >> 0 & 255), r0
        jsr @r0        ! f_tm_write
        nop
        add #20, r15
L75:
        mov #-8, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov.l @(24, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov.l @(16, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov.l @(12, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_write >> 24), r0
        shll8 r0
        or #(f_tm_write >> 16 & 255), r0
        shll8 r0
        or #(f_tm_write >> 8 & 255), r0
        shll8 r0
        or #(f_tm_write >> 0 & 255), r0
        jsr @r0        ! f_tm_write
        nop
        add #20, r15
        mov #-16, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_head >> 24), r0
        shll8 r0
        or #(f_tm_head >> 16 & 255), r0
        shll8 r0
        or #(f_tm_head >> 8 & 255), r0
        shll8 r0
        or #(f_tm_head >> 0 & 255), r0
        jsr @r0        ! f_tm_head
        nop
        mov.l @(0, r15), r2
        add #4, r15
        sub r1, r2
        mov r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #8, r1
        mov.l @(0, r15), r2
        add #4, r15
        sub r1, r2
        mov r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_fill >> 24), r0
        shll8 r0
        or #(f_tm_fill >> 16 & 255), r0
        shll8 r0
        or #(f_tm_fill >> 8 & 255), r0
        shll8 r0
        or #(f_tm_fill >> 0 & 255), r0
        jsr @r0        ! f_tm_fill
        nop
        add #12, r15
        mov #-16, r0
        mov.l @(r0, r14), r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
f_tm_take:
        add #-8, r15
        sts pr, r3
        mov.l r3, @(4, r15)
        mov.l r14, @(0, r15)
        mov r15, r14
        add #-20, r15
        mov.l @(8, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_find >> 24), r0
        shll8 r0
        or #(f_tm_find >> 16 & 255), r0
        shll8 r0
        or #(f_tm_find >> 8 & 255), r0
        shll8 r0
        or #(f_tm_find >> 0 & 255), r0
        jsr @r0        ! f_tm_find
        nop
        add #4, r15
        mov #-4, r0
        mov.l r1, @(r0, r14)
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        tst r1, r1
        bt . + 20
        mov #(L79 >> 24), r0
        shll8 r0
        or #(L79 >> 16 & 255), r0
        shll8 r0
        or #(L79 >> 8 & 255), r0
        shll8 r0
        or #(L79 >> 0 & 255), r0
        jmp @r0        ! L79
        nop
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_inside >> 24), r0
        shll8 r0
        or #(f_tm_inside >> 16 & 255), r0
        shll8 r0
        or #(f_tm_inside >> 8 & 255), r0
        shll8 r0
        or #(f_tm_inside >> 0 & 255), r0
        jsr @r0        ! f_tm_inside
        nop
        add #4, r15
        add #-4, r15
        mov.l r1, @(0, r15)
        mov.l @(8, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        add #-1, r1
        neg r1, r1
        tst r1, r1
        bt . + 20
        mov #(L79 >> 24), r0
        shll8 r0
        or #(L79 >> 16 & 255), r0
        shll8 r0
        or #(L79 >> 8 & 255), r0
        shll8 r0
        or #(L79 >> 0 & 255), r0
        jmp @r0        ! L79
        nop
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #8, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.l @(0, r1), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
L79:
        tst r1, r1
        bf . + 20
        mov #(L77 >> 24), r0
        shll8 r0
        or #(L77 >> 16 & 255), r0
        shll8 r0
        or #(L77 >> 8 & 255), r0
        shll8 r0
        or #(L77 >> 0 & 255), r0
        jmp @r0        ! L77
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
L77:
        mov #-4, r0
        mov.l @(r0, r14), r1
        mov #-8, r0
        mov.l r1, @(r0, r14)
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #4, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.l @(0, r1), r1
        mov #-12, r0
        mov.l r1, @(r0, r14)
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-12, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov #-16, r0
        mov.l r1, @(r0, r14)
        mov #-16, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(g_TM_FROM >> 24), r0
        shll8 r0
        or #(g_TM_FROM >> 16 & 255), r0
        shll8 r0
        or #(g_TM_FROM >> 8 & 255), r0
        shll8 r0
        or #(g_TM_FROM >> 0 & 255), r0
        mov r0, r3
        mov.l @(0, r3), r1
        mov.l @(0, r15), r2
        add #4, r15
        sub r1, r2
        mov r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(g_TM_BYTES >> 24), r0
        shll8 r0
        or #(g_TM_BYTES >> 16 & 255), r0
        shll8 r0
        or #(g_TM_BYTES >> 8 & 255), r0
        shll8 r0
        or #(g_TM_BYTES >> 0 & 255), r0
        mov r0, r3
        mov.l @(0, r3), r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/gt r2, r1
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L82 >> 24), r0
        shll8 r0
        or #(L82 >> 16 & 255), r0
        shll8 r0
        or #(L82 >> 8 & 255), r0
        shll8 r0
        or #(L82 >> 0 & 255), r0
        jmp @r0        ! L82
        nop
        mov #-16, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #8, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.l @(0, r1), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L82 >> 24), r0
        shll8 r0
        or #(L82 >> 16 & 255), r0
        shll8 r0
        or #(L82 >> 8 & 255), r0
        shll8 r0
        or #(L82 >> 0 & 255), r0
        jmp @r0        ! L82
        nop
        mov #-16, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_sound >> 24), r0
        shll8 r0
        or #(f_tm_sound >> 16 & 255), r0
        shll8 r0
        or #(f_tm_sound >> 8 & 255), r0
        shll8 r0
        or #(f_tm_sound >> 0 & 255), r0
        jsr @r0        ! f_tm_sound
        nop
        add #4, r15
L82:
        tst r1, r1
        bf . + 20
        mov #(L80 >> 24), r0
        shll8 r0
        or #(L80 >> 16 & 255), r0
        shll8 r0
        or #(L80 >> 8 & 255), r0
        shll8 r0
        or #(L80 >> 0 & 255), r0
        jmp @r0        ! L80
        nop
        mov #-12, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-16, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #4, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.l @(0, r1), r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov #-12, r0
        mov.l r1, @(r0, r14)
L80:
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(g_TM_FROM >> 24), r0
        shll8 r0
        or #(g_TM_FROM >> 16 & 255), r0
        shll8 r0
        or #(g_TM_FROM >> 8 & 255), r0
        shll8 r0
        or #(g_TM_FROM >> 0 & 255), r0
        mov r0, r3
        mov.l @(0, r3), r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        add #-1, r1
        neg r1, r1
        tst r1, r1
        bf . + 20
        mov #(L85 >> 24), r0
        shll8 r0
        or #(L85 >> 16 & 255), r0
        shll8 r0
        or #(L85 >> 8 & 255), r0
        shll8 r0
        or #(L85 >> 0 & 255), r0
        jmp @r0        ! L85
        nop
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #4, r1
        mov.l @(0, r15), r2
        add #4, r15
        sub r1, r2
        mov r2, r1
        mov.l @(0, r1), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #93, r0
        shll8 r0
        or #0x4e, r0
        mov r0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
L85:
        tst r1, r1
        bf . + 20
        mov #(L83 >> 24), r0
        shll8 r0
        or #(L83 >> 16 & 255), r0
        shll8 r0
        or #(L83 >> 8 & 255), r0
        shll8 r0
        or #(L83 >> 0 & 255), r0
        jmp @r0        ! L83
        nop
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #8, r1
        mov.l @(0, r15), r2
        add #4, r15
        sub r1, r2
        mov r2, r1
        mov.l @(0, r1), r1
        mov.l @(0, r15), r2
        add #4, r15
        sub r1, r2
        mov r2, r1
        mov #-20, r0
        mov.l r1, @(r0, r14)
        mov #-20, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(g_TM_FROM >> 24), r0
        shll8 r0
        or #(g_TM_FROM >> 16 & 255), r0
        shll8 r0
        or #(g_TM_FROM >> 8 & 255), r0
        shll8 r0
        or #(g_TM_FROM >> 0 & 255), r0
        mov r0, r3
        mov.l @(0, r3), r1
        mov.l @(0, r15), r2
        add #4, r15
        sub r1, r2
        mov r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/ge r1, r2
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L88 >> 24), r0
        shll8 r0
        or #(L88 >> 16 & 255), r0
        shll8 r0
        or #(L88 >> 8 & 255), r0
        shll8 r0
        or #(L88 >> 0 & 255), r0
        jmp @r0        ! L88
        nop
        mov #-20, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_sound >> 24), r0
        shll8 r0
        or #(f_tm_sound >> 16 & 255), r0
        shll8 r0
        or #(f_tm_sound >> 8 & 255), r0
        shll8 r0
        or #(f_tm_sound >> 0 & 255), r0
        jsr @r0        ! f_tm_sound
        nop
        add #4, r15
        tst r1, r1
        bf . + 20
        mov #(L88 >> 24), r0
        shll8 r0
        or #(L88 >> 16 & 255), r0
        shll8 r0
        or #(L88 >> 8 & 255), r0
        shll8 r0
        or #(L88 >> 0 & 255), r0
        jmp @r0        ! L88
        nop
        mov #-20, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #8, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.l @(0, r1), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
L88:
        tst r1, r1
        bf . + 20
        mov #(L86 >> 24), r0
        shll8 r0
        or #(L86 >> 16 & 255), r0
        shll8 r0
        or #(L86 >> 8 & 255), r0
        shll8 r0
        or #(L86 >> 0 & 255), r0
        jmp @r0        ! L86
        nop
        mov #-20, r0
        mov.l @(r0, r14), r1
        mov #-8, r0
        mov.l r1, @(r0, r14)
        mov #-12, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-20, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #4, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.l @(0, r1), r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov #-12, r0
        mov.l r1, @(r0, r14)
L86:
L83:
        mov #-8, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-12, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r0
        shll8 r0
        or #0xe5, r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_fill >> 24), r0
        shll8 r0
        or #(f_tm_fill >> 16 & 255), r0
        shll8 r0
        or #(f_tm_fill >> 8 & 255), r0
        shll8 r0
        or #(f_tm_fill >> 0 & 255), r0
        jsr @r0        ! f_tm_fill
        nop
        add #12, r15
        mov #-8, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-12, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_write >> 24), r0
        shll8 r0
        or #(f_tm_write >> 16 & 255), r0
        shll8 r0
        or #(f_tm_write >> 8 & 255), r0
        shll8 r0
        or #(f_tm_write >> 0 & 255), r0
        jsr @r0        ! f_tm_write
        nop
        add #20, r15
        mov #1, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
f_tm_hand:
        add #-8, r15
        sts pr, r3
        mov.l r3, @(4, r15)
        mov.l r14, @(0, r15)
        mov r15, r14
        add #-4, r15
        mov.l @(12, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_find >> 24), r0
        shll8 r0
        or #(f_tm_find >> 16 & 255), r0
        shll8 r0
        or #(f_tm_find >> 8 & 255), r0
        shll8 r0
        or #(f_tm_find >> 0 & 255), r0
        jsr @r0        ! f_tm_find
        nop
        add #4, r15
        mov #-4, r0
        mov.l r1, @(r0, r14)
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        tst r1, r1
        bt . + 20
        mov #(L91 >> 24), r0
        shll8 r0
        or #(L91 >> 16 & 255), r0
        shll8 r0
        or #(L91 >> 8 & 255), r0
        shll8 r0
        or #(L91 >> 0 & 255), r0
        jmp @r0        ! L91
        nop
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_inside >> 24), r0
        shll8 r0
        or #(f_tm_inside >> 16 & 255), r0
        shll8 r0
        or #(f_tm_inside >> 8 & 255), r0
        shll8 r0
        or #(f_tm_inside >> 0 & 255), r0
        jsr @r0        ! f_tm_inside
        nop
        add #4, r15
        add #-4, r15
        mov.l r1, @(0, r15)
        mov.l @(12, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        add #-1, r1
        neg r1, r1
        tst r1, r1
        bt . + 20
        mov #(L91 >> 24), r0
        shll8 r0
        or #(L91 >> 16 & 255), r0
        shll8 r0
        or #(L91 >> 8 & 255), r0
        shll8 r0
        or #(L91 >> 0 & 255), r0
        jmp @r0        ! L91
        nop
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #8, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.l @(0, r1), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        tst r1, r1
        bt . + 20
        mov #(L91 >> 24), r0
        shll8 r0
        or #(L91 >> 16 & 255), r0
        shll8 r0
        or #(L91 >> 8 & 255), r0
        shll8 r0
        or #(L91 >> 0 & 255), r0
        jmp @r0        ! L91
        nop
        mov.l @(8, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #1, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/gt r2, r1
        movt r1
L91:
        tst r1, r1
        bf . + 20
        mov #(L89 >> 24), r0
        shll8 r0
        or #(L89 >> 16 & 255), r0
        shll8 r0
        or #(L89 >> 8 & 255), r0
        shll8 r0
        or #(L89 >> 0 & 255), r0
        jmp @r0        ! L89
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
L89:
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #8, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov.l @(8, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        mov.l r1, @(0, r2)
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #20, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_seal >> 24), r0
        shll8 r0
        or #(f_tm_seal >> 16 & 255), r0
        shll8 r0
        or #(f_tm_seal >> 8 & 255), r0
        shll8 r0
        or #(f_tm_seal >> 0 & 255), r0
        jsr @r0        ! f_tm_seal
        nop
        add #4, r15
        mov.l @(0, r15), r2
        add #4, r15
        mov.l r1, @(0, r2)
        mov #1, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
f_tm_lock:
        add #-8, r15
        sts pr, r3
        mov.l r3, @(4, r15)
        mov.l r14, @(0, r15)
        mov r15, r14
        add #-4, r15
        mov.l @(8, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_find >> 24), r0
        shll8 r0
        or #(f_tm_find >> 16 & 255), r0
        shll8 r0
        or #(f_tm_find >> 8 & 255), r0
        shll8 r0
        or #(f_tm_find >> 0 & 255), r0
        jsr @r0        ! f_tm_find
        nop
        add #4, r15
        mov #-4, r0
        mov.l r1, @(r0, r14)
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        tst r1, r1
        bt . + 20
        mov #(L94 >> 24), r0
        shll8 r0
        or #(L94 >> 16 & 255), r0
        shll8 r0
        or #(L94 >> 8 & 255), r0
        shll8 r0
        or #(L94 >> 0 & 255), r0
        jmp @r0        ! L94
        nop
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_inside >> 24), r0
        shll8 r0
        or #(f_tm_inside >> 16 & 255), r0
        shll8 r0
        or #(f_tm_inside >> 8 & 255), r0
        shll8 r0
        or #(f_tm_inside >> 0 & 255), r0
        jsr @r0        ! f_tm_inside
        nop
        add #4, r15
        add #-4, r15
        mov.l r1, @(0, r15)
        mov.l @(8, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        add #-1, r1
        neg r1, r1
        tst r1, r1
        bt . + 20
        mov #(L94 >> 24), r0
        shll8 r0
        or #(L94 >> 16 & 255), r0
        shll8 r0
        or #(L94 >> 8 & 255), r0
        shll8 r0
        or #(L94 >> 0 & 255), r0
        jmp @r0        ! L94
        nop
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #12, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.l @(0, r1), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #1, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        add #-1, r1
        neg r1, r1
L94:
        tst r1, r1
        bf . + 20
        mov #(L92 >> 24), r0
        shll8 r0
        or #(L92 >> 16 & 255), r0
        shll8 r0
        or #(L92 >> 8 & 255), r0
        shll8 r0
        or #(L92 >> 0 & 255), r0
        jmp @r0        ! L92
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
L92:
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #12, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #3, r1
        mov.l @(0, r15), r2
        add #4, r15
        mov.l r1, @(0, r2)
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #20, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_seal >> 24), r0
        shll8 r0
        or #(f_tm_seal >> 16 & 255), r0
        shll8 r0
        or #(f_tm_seal >> 8 & 255), r0
        shll8 r0
        or #(f_tm_seal >> 0 & 255), r0
        jsr @r0        ! f_tm_seal
        nop
        add #4, r15
        mov.l @(0, r15), r2
        add #4, r15
        mov.l r1, @(0, r2)
        mov #1, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
f_tm_whose:
        add #-8, r15
        sts pr, r3
        mov.l r3, @(4, r15)
        mov.l r14, @(0, r15)
        mov r15, r14
        add #-4, r15
        mov.l @(8, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_find >> 24), r0
        shll8 r0
        or #(f_tm_find >> 16 & 255), r0
        shll8 r0
        or #(f_tm_find >> 8 & 255), r0
        shll8 r0
        or #(f_tm_find >> 0 & 255), r0
        jsr @r0        ! f_tm_find
        nop
        add #4, r15
        mov #-4, r0
        mov.l r1, @(r0, r14)
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L95 >> 24), r0
        shll8 r0
        or #(L95 >> 16 & 255), r0
        shll8 r0
        or #(L95 >> 8 & 255), r0
        shll8 r0
        or #(L95 >> 0 & 255), r0
        jmp @r0        ! L95
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
L95:
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #8, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.l @(0, r1), r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
f_tm_off:
        add #-8, r15
        sts pr, r3
        mov.l r3, @(4, r15)
        mov.l r14, @(0, r15)
        mov r15, r14
        add #-12, r15
        mov #0, r1
        mov #-4, r0
        mov.l r1, @(r0, r14)
        mov #1, r1
        mov #-8, r0
        mov.l r1, @(r0, r14)
L97:
        mov #-8, r0
        mov.l @(r0, r14), r1
        tst r1, r1
        bf . + 20
        mov #(L99 >> 24), r0
        shll8 r0
        or #(L99 >> 16 & 255), r0
        shll8 r0
        or #(L99 >> 8 & 255), r0
        shll8 r0
        or #(L99 >> 0 & 255), r0
        jmp @r0        ! L99
        nop
        mov #(g_TM_BYTES >> 24), r0
        shll8 r0
        or #(g_TM_BYTES >> 16 & 255), r0
        shll8 r0
        or #(g_TM_BYTES >> 8 & 255), r0
        shll8 r0
        or #(g_TM_BYTES >> 0 & 255), r0
        mov r0, r3
        mov.l @(0, r3), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        add #-1, r1
        neg r1, r1
L99:
        tst r1, r1
        bf . + 20
        mov #(L98 >> 24), r0
        shll8 r0
        or #(L98 >> 16 & 255), r0
        shll8 r0
        or #(L98 >> 8 & 255), r0
        shll8 r0
        or #(L98 >> 0 & 255), r0
        jmp @r0        ! L98
        nop
        mov #0, r1
        mov #-8, r0
        mov.l r1, @(r0, r14)
        mov #(g_TM_FROM >> 24), r0
        shll8 r0
        or #(g_TM_FROM >> 16 & 255), r0
        shll8 r0
        or #(g_TM_FROM >> 8 & 255), r0
        shll8 r0
        or #(g_TM_FROM >> 0 & 255), r0
        mov r0, r3
        mov.l @(0, r3), r1
        mov #-12, r0
        mov.l r1, @(r0, r14)
L100:
        mov #-12, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        add #-1, r1
        neg r1, r1
        tst r1, r1
        bf . + 20
        mov #(L101 >> 24), r0
        shll8 r0
        or #(L101 >> 16 & 255), r0
        shll8 r0
        or #(L101 >> 8 & 255), r0
        shll8 r0
        or #(L101 >> 0 & 255), r0
        jmp @r0        ! L101
        nop
        mov #-12, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #8, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.l @(0, r1), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov.l @(12, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L104 >> 24), r0
        shll8 r0
        or #(L104 >> 16 & 255), r0
        shll8 r0
        or #(L104 >> 8 & 255), r0
        shll8 r0
        or #(L104 >> 0 & 255), r0
        jmp @r0        ! L104
        nop
        mov.l @(8, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        tst r1, r1
        bt . + 20
        mov #(L105 >> 24), r0
        shll8 r0
        or #(L105 >> 16 & 255), r0
        shll8 r0
        or #(L105 >> 8 & 255), r0
        shll8 r0
        or #(L105 >> 0 & 255), r0
        jmp @r0        ! L105
        nop
        mov #-12, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #16, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.l @(0, r1), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov.l @(8, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
L105:
L104:
        tst r1, r1
        bf . + 20
        mov #(L102 >> 24), r0
        shll8 r0
        or #(L102 >> 16 & 255), r0
        shll8 r0
        or #(L102 >> 8 & 255), r0
        shll8 r0
        or #(L102 >> 0 & 255), r0
        jmp @r0        ! L102
        nop
        mov #-12, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_inside >> 24), r0
        shll8 r0
        or #(f_tm_inside >> 16 & 255), r0
        shll8 r0
        or #(f_tm_inside >> 8 & 255), r0
        shll8 r0
        or #(f_tm_inside >> 0 & 255), r0
        jsr @r0        ! f_tm_inside
        nop
        add #4, r15
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_take >> 24), r0
        shll8 r0
        or #(f_tm_take >> 16 & 255), r0
        shll8 r0
        or #(f_tm_take >> 8 & 255), r0
        shll8 r0
        or #(f_tm_take >> 0 & 255), r0
        jsr @r0        ! f_tm_take
        nop
        add #4, r15
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #1, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov #-4, r0
        mov.l r1, @(r0, r14)
        mov #1, r1
        mov #-8, r0
        mov.l r1, @(r0, r14)
        mov #(L101 >> 24), r0
        shll8 r0
        or #(L101 >> 16 & 255), r0
        shll8 r0
        or #(L101 >> 8 & 255), r0
        shll8 r0
        or #(L101 >> 0 & 255), r0
        jmp @r0        ! L101
        nop
L102:
        mov #-12, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_next >> 24), r0
        shll8 r0
        or #(f_tm_next >> 16 & 255), r0
        shll8 r0
        or #(f_tm_next >> 8 & 255), r0
        shll8 r0
        or #(f_tm_next >> 0 & 255), r0
        jsr @r0        ! f_tm_next
        nop
        add #4, r15
        mov #-12, r0
        mov.l r1, @(r0, r14)
        mov #(L100 >> 24), r0
        shll8 r0
        or #(L100 >> 16 & 255), r0
        shll8 r0
        or #(L100 >> 8 & 255), r0
        shll8 r0
        or #(L100 >> 0 & 255), r0
        jmp @r0        ! L100
        nop
L101:
        mov #(L97 >> 24), r0
        shll8 r0
        or #(L97 >> 16 & 255), r0
        shll8 r0
        or #(L97 >> 8 & 255), r0
        shll8 r0
        or #(L97 >> 0 & 255), r0
        jmp @r0        ! L97
        nop
L98:
        mov #-4, r0
        mov.l @(r0, r14), r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
f_tm_leave:
        add #-8, r15
        sts pr, r3
        mov.l r3, @(4, r15)
        mov.l r14, @(0, r15)
        mov r15, r14
        mov.l @(8, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #2, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/gt r2, r1
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L106 >> 24), r0
        shll8 r0
        or #(L106 >> 16 & 255), r0
        shll8 r0
        or #(L106 >> 8 & 255), r0
        shll8 r0
        or #(L106 >> 0 & 255), r0
        jmp @r0        ! L106
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
L106:
        mov.l @(8, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_off >> 24), r0
        shll8 r0
        or #(f_tm_off >> 16 & 255), r0
        shll8 r0
        or #(f_tm_off >> 8 & 255), r0
        shll8 r0
        or #(f_tm_off >> 0 & 255), r0
        jsr @r0        ! f_tm_off
        nop
        add #8, r15
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
f_tm_end_call:
        add #-8, r15
        sts pr, r3
        mov.l r3, @(4, r15)
        mov.l r14, @(0, r15)
        mov r15, r14
        mov.l @(8, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #2, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/gt r2, r1
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L108 >> 24), r0
        shll8 r0
        or #(L108 >> 16 & 255), r0
        shll8 r0
        or #(L108 >> 8 & 255), r0
        shll8 r0
        or #(L108 >> 0 & 255), r0
        jmp @r0        ! L108
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
L108:
        mov.l @(8, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #1, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_off >> 24), r0
        shll8 r0
        or #(f_tm_off >> 16 & 255), r0
        shll8 r0
        or #(f_tm_off >> 8 & 255), r0
        shll8 r0
        or #(f_tm_off >> 0 & 255), r0
        jsr @r0        ! f_tm_off
        nop
        add #8, r15
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
f_tm_list:
        add #-8, r15
        sts pr, r3
        mov.l r3, @(4, r15)
        mov.l r14, @(0, r15)
        mov r15, r14
        add #-8, r15
        mov #(g_TM_BYTES >> 24), r0
        shll8 r0
        or #(g_TM_BYTES >> 16 & 255), r0
        shll8 r0
        or #(g_TM_BYTES >> 8 & 255), r0
        shll8 r0
        or #(g_TM_BYTES >> 0 & 255), r0
        mov r0, r3
        mov.l @(0, r3), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L110 >> 24), r0
        shll8 r0
        or #(L110 >> 16 & 255), r0
        shll8 r0
        or #(L110 >> 8 & 255), r0
        shll8 r0
        or #(L110 >> 0 & 255), r0
        jmp @r0        ! L110
        nop
        mov #(s_2 >> 24), r0
        shll8 r0
        or #(s_2 >> 16 & 255), r0
        shll8 r0
        or #(s_2 >> 8 & 255), r0
        shll8 r0
        or #(s_2 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_puts >> 24), r0
        shll8 r0
        or #(f_tm_puts >> 16 & 255), r0
        shll8 r0
        or #(f_tm_puts >> 8 & 255), r0
        shll8 r0
        or #(f_tm_puts >> 0 & 255), r0
        jsr @r0        ! f_tm_puts
        nop
        add #4, r15
        mov #(f_tm_nl >> 24), r0
        shll8 r0
        or #(f_tm_nl >> 16 & 255), r0
        shll8 r0
        or #(f_tm_nl >> 8 & 255), r0
        shll8 r0
        or #(f_tm_nl >> 0 & 255), r0
        jsr @r0        ! f_tm_nl
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
L110:
        mov #(g_TM_FROM >> 24), r0
        shll8 r0
        or #(g_TM_FROM >> 16 & 255), r0
        shll8 r0
        or #(g_TM_FROM >> 8 & 255), r0
        shll8 r0
        or #(g_TM_FROM >> 0 & 255), r0
        mov r0, r3
        mov.l @(0, r3), r1
        mov #-4, r0
        mov.l r1, @(r0, r14)
L112:
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        add #-1, r1
        neg r1, r1
        tst r1, r1
        bf . + 20
        mov #(L113 >> 24), r0
        shll8 r0
        or #(L113 >> 16 & 255), r0
        shll8 r0
        or #(L113 >> 8 & 255), r0
        shll8 r0
        or #(L113 >> 0 & 255), r0
        jmp @r0        ! L113
        nop
        mov #(s_3 >> 24), r0
        shll8 r0
        or #(s_3 >> 16 & 255), r0
        shll8 r0
        or #(s_3 >> 8 & 255), r0
        shll8 r0
        or #(s_3 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_puts >> 24), r0
        shll8 r0
        or #(f_tm_puts >> 16 & 255), r0
        shll8 r0
        or #(f_tm_puts >> 8 & 255), r0
        shll8 r0
        or #(f_tm_puts >> 0 & 255), r0
        jsr @r0        ! f_tm_puts
        nop
        add #4, r15
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(g_TM_FROM >> 24), r0
        shll8 r0
        or #(g_TM_FROM >> 16 & 255), r0
        shll8 r0
        or #(g_TM_FROM >> 8 & 255), r0
        shll8 r0
        or #(g_TM_FROM >> 0 & 255), r0
        mov r0, r3
        mov.l @(0, r3), r1
        mov.l @(0, r15), r2
        add #4, r15
        sub r1, r2
        mov r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_putn >> 24), r0
        shll8 r0
        or #(f_tm_putn >> 16 & 255), r0
        shll8 r0
        or #(f_tm_putn >> 8 & 255), r0
        shll8 r0
        or #(f_tm_putn >> 0 & 255), r0
        jsr @r0        ! f_tm_putn
        nop
        add #4, r15
        mov #(s_4 >> 24), r0
        shll8 r0
        or #(s_4 >> 16 & 255), r0
        shll8 r0
        or #(s_4 >> 8 & 255), r0
        shll8 r0
        or #(s_4 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_puts >> 24), r0
        shll8 r0
        or #(f_tm_puts >> 16 & 255), r0
        shll8 r0
        or #(f_tm_puts >> 8 & 255), r0
        shll8 r0
        or #(f_tm_puts >> 0 & 255), r0
        jsr @r0        ! f_tm_puts
        nop
        add #4, r15
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #4, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.l @(0, r1), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_putn >> 24), r0
        shll8 r0
        or #(f_tm_putn >> 16 & 255), r0
        shll8 r0
        or #(f_tm_putn >> 8 & 255), r0
        shll8 r0
        or #(f_tm_putn >> 0 & 255), r0
        jsr @r0        ! f_tm_putn
        nop
        add #4, r15
        mov #(s_5 >> 24), r0
        shll8 r0
        or #(s_5 >> 16 & 255), r0
        shll8 r0
        or #(s_5 >> 8 & 255), r0
        shll8 r0
        or #(s_5 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_puts >> 24), r0
        shll8 r0
        or #(f_tm_puts >> 16 & 255), r0
        shll8 r0
        or #(f_tm_puts >> 8 & 255), r0
        shll8 r0
        or #(f_tm_puts >> 0 & 255), r0
        jsr @r0        ! f_tm_puts
        nop
        add #4, r15
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #8, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.l @(0, r1), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L114 >> 24), r0
        shll8 r0
        or #(L114 >> 16 & 255), r0
        shll8 r0
        or #(L114 >> 8 & 255), r0
        shll8 r0
        or #(L114 >> 0 & 255), r0
        jmp @r0        ! L114
        nop
        mov #(s_6 >> 24), r0
        shll8 r0
        or #(s_6 >> 16 & 255), r0
        shll8 r0
        or #(s_6 >> 8 & 255), r0
        shll8 r0
        or #(s_6 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_puts >> 24), r0
        shll8 r0
        or #(f_tm_puts >> 16 & 255), r0
        shll8 r0
        or #(f_tm_puts >> 8 & 255), r0
        shll8 r0
        or #(f_tm_puts >> 0 & 255), r0
        jsr @r0        ! f_tm_puts
        nop
        add #4, r15
        mov #(L115 >> 24), r0
        shll8 r0
        or #(L115 >> 16 & 255), r0
        shll8 r0
        or #(L115 >> 8 & 255), r0
        shll8 r0
        or #(L115 >> 0 & 255), r0
        jmp @r0        ! L115
        nop
L114:
        mov #(s_7 >> 24), r0
        shll8 r0
        or #(s_7 >> 16 & 255), r0
        shll8 r0
        or #(s_7 >> 8 & 255), r0
        shll8 r0
        or #(s_7 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_puts >> 24), r0
        shll8 r0
        or #(f_tm_puts >> 16 & 255), r0
        shll8 r0
        or #(f_tm_puts >> 8 & 255), r0
        shll8 r0
        or #(f_tm_puts >> 0 & 255), r0
        jsr @r0        ! f_tm_puts
        nop
        add #4, r15
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #8, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.l @(0, r1), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_putn >> 24), r0
        shll8 r0
        or #(f_tm_putn >> 16 & 255), r0
        shll8 r0
        or #(f_tm_putn >> 8 & 255), r0
        shll8 r0
        or #(f_tm_putn >> 0 & 255), r0
        jsr @r0        ! f_tm_putn
        nop
        add #4, r15
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #12, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.l @(0, r1), r1
        mov #-8, r0
        mov.l r1, @(r0, r14)
        mov #-8, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #1, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L116 >> 24), r0
        shll8 r0
        or #(L116 >> 16 & 255), r0
        shll8 r0
        or #(L116 >> 8 & 255), r0
        shll8 r0
        or #(L116 >> 0 & 255), r0
        jmp @r0        ! L116
        nop
        mov #(s_8 >> 24), r0
        shll8 r0
        or #(s_8 >> 16 & 255), r0
        shll8 r0
        or #(s_8 >> 8 & 255), r0
        shll8 r0
        or #(s_8 >> 0 & 255), r0
        mov r0, r1
        mov #(L117 >> 24), r0
        shll8 r0
        or #(L117 >> 16 & 255), r0
        shll8 r0
        or #(L117 >> 8 & 255), r0
        shll8 r0
        or #(L117 >> 0 & 255), r0
        jmp @r0        ! L117
        nop
L116:
        mov #-8, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #2, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L118 >> 24), r0
        shll8 r0
        or #(L118 >> 16 & 255), r0
        shll8 r0
        or #(L118 >> 8 & 255), r0
        shll8 r0
        or #(L118 >> 0 & 255), r0
        jmp @r0        ! L118
        nop
        mov #(s_9 >> 24), r0
        shll8 r0
        or #(s_9 >> 16 & 255), r0
        shll8 r0
        or #(s_9 >> 8 & 255), r0
        shll8 r0
        or #(s_9 >> 0 & 255), r0
        mov r0, r1
        mov #(L119 >> 24), r0
        shll8 r0
        or #(L119 >> 16 & 255), r0
        shll8 r0
        or #(L119 >> 8 & 255), r0
        shll8 r0
        or #(L119 >> 0 & 255), r0
        jmp @r0        ! L119
        nop
L118:
        mov #-8, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #3, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L120 >> 24), r0
        shll8 r0
        or #(L120 >> 16 & 255), r0
        shll8 r0
        or #(L120 >> 8 & 255), r0
        shll8 r0
        or #(L120 >> 0 & 255), r0
        jmp @r0        ! L120
        nop
        mov #(s_10 >> 24), r0
        shll8 r0
        or #(s_10 >> 16 & 255), r0
        shll8 r0
        or #(s_10 >> 8 & 255), r0
        shll8 r0
        or #(s_10 >> 0 & 255), r0
        mov r0, r1
        mov #(L121 >> 24), r0
        shll8 r0
        or #(L121 >> 16 & 255), r0
        shll8 r0
        or #(L121 >> 8 & 255), r0
        shll8 r0
        or #(L121 >> 0 & 255), r0
        jmp @r0        ! L121
        nop
L120:
        mov #(s_11 >> 24), r0
        shll8 r0
        or #(s_11 >> 16 & 255), r0
        shll8 r0
        or #(s_11 >> 8 & 255), r0
        shll8 r0
        or #(s_11 >> 0 & 255), r0
        mov r0, r1
L121:
L119:
L117:
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_puts >> 24), r0
        shll8 r0
        or #(f_tm_puts >> 16 & 255), r0
        shll8 r0
        or #(f_tm_puts >> 8 & 255), r0
        shll8 r0
        or #(f_tm_puts >> 0 & 255), r0
        jsr @r0        ! f_tm_puts
        nop
        add #4, r15
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #16, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.l @(0, r1), r1
        mov #-8, r0
        mov.l r1, @(r0, r14)
        mov #-8, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #1, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L122 >> 24), r0
        shll8 r0
        or #(L122 >> 16 & 255), r0
        shll8 r0
        or #(L122 >> 8 & 255), r0
        shll8 r0
        or #(L122 >> 0 & 255), r0
        jmp @r0        ! L122
        nop
        mov #(s_12 >> 24), r0
        shll8 r0
        or #(s_12 >> 16 & 255), r0
        shll8 r0
        or #(s_12 >> 8 & 255), r0
        shll8 r0
        or #(s_12 >> 0 & 255), r0
        mov r0, r1
        mov #(L123 >> 24), r0
        shll8 r0
        or #(L123 >> 16 & 255), r0
        shll8 r0
        or #(L123 >> 8 & 255), r0
        shll8 r0
        or #(L123 >> 0 & 255), r0
        jmp @r0        ! L123
        nop
L122:
        mov #-8, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #2, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L124 >> 24), r0
        shll8 r0
        or #(L124 >> 16 & 255), r0
        shll8 r0
        or #(L124 >> 8 & 255), r0
        shll8 r0
        or #(L124 >> 0 & 255), r0
        jmp @r0        ! L124
        nop
        mov #(s_13 >> 24), r0
        shll8 r0
        or #(s_13 >> 16 & 255), r0
        shll8 r0
        or #(s_13 >> 8 & 255), r0
        shll8 r0
        or #(s_13 >> 0 & 255), r0
        mov r0, r1
        mov #(L125 >> 24), r0
        shll8 r0
        or #(L125 >> 16 & 255), r0
        shll8 r0
        or #(L125 >> 8 & 255), r0
        shll8 r0
        or #(L125 >> 0 & 255), r0
        jmp @r0        ! L125
        nop
L124:
        mov #-8, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #3, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L126 >> 24), r0
        shll8 r0
        or #(L126 >> 16 & 255), r0
        shll8 r0
        or #(L126 >> 8 & 255), r0
        shll8 r0
        or #(L126 >> 0 & 255), r0
        jmp @r0        ! L126
        nop
        mov #(s_14 >> 24), r0
        shll8 r0
        or #(s_14 >> 16 & 255), r0
        shll8 r0
        or #(s_14 >> 8 & 255), r0
        shll8 r0
        or #(s_14 >> 0 & 255), r0
        mov r0, r1
        mov #(L127 >> 24), r0
        shll8 r0
        or #(L127 >> 16 & 255), r0
        shll8 r0
        or #(L127 >> 8 & 255), r0
        shll8 r0
        or #(L127 >> 0 & 255), r0
        jmp @r0        ! L127
        nop
L126:
        mov #-8, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #4, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L128 >> 24), r0
        shll8 r0
        or #(L128 >> 16 & 255), r0
        shll8 r0
        or #(L128 >> 8 & 255), r0
        shll8 r0
        or #(L128 >> 0 & 255), r0
        jmp @r0        ! L128
        nop
        mov #(s_15 >> 24), r0
        shll8 r0
        or #(s_15 >> 16 & 255), r0
        shll8 r0
        or #(s_15 >> 8 & 255), r0
        shll8 r0
        or #(s_15 >> 0 & 255), r0
        mov r0, r1
        mov #(L129 >> 24), r0
        shll8 r0
        or #(L129 >> 16 & 255), r0
        shll8 r0
        or #(L129 >> 8 & 255), r0
        shll8 r0
        or #(L129 >> 0 & 255), r0
        jmp @r0        ! L129
        nop
L128:
        mov #(s_16 >> 24), r0
        shll8 r0
        or #(s_16 >> 16 & 255), r0
        shll8 r0
        or #(s_16 >> 8 & 255), r0
        shll8 r0
        or #(s_16 >> 0 & 255), r0
        mov r0, r1
L129:
L127:
L125:
L123:
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_puts >> 24), r0
        shll8 r0
        or #(f_tm_puts >> 16 & 255), r0
        shll8 r0
        or #(f_tm_puts >> 8 & 255), r0
        shll8 r0
        or #(f_tm_puts >> 0 & 255), r0
        jsr @r0        ! f_tm_puts
        nop
        add #4, r15
L115:
        mov #(f_tm_nl >> 24), r0
        shll8 r0
        or #(f_tm_nl >> 16 & 255), r0
        shll8 r0
        or #(f_tm_nl >> 8 & 255), r0
        shll8 r0
        or #(f_tm_nl >> 0 & 255), r0
        jsr @r0        ! f_tm_nl
        nop
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_next >> 24), r0
        shll8 r0
        or #(f_tm_next >> 16 & 255), r0
        shll8 r0
        or #(f_tm_next >> 8 & 255), r0
        shll8 r0
        or #(f_tm_next >> 0 & 255), r0
        jsr @r0        ! f_tm_next
        nop
        add #4, r15
        mov #-4, r0
        mov.l r1, @(r0, r14)
        mov #(L112 >> 24), r0
        shll8 r0
        or #(L112 >> 16 & 255), r0
        shll8 r0
        or #(L112 >> 8 & 255), r0
        shll8 r0
        or #(L112 >> 0 & 255), r0
        jmp @r0        ! L112
        nop
L113:
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
f_tm_check:
        add #-8, r15
        sts pr, r3
        mov.l r3, @(4, r15)
        mov.l r14, @(0, r15)
        mov r15, r14
        add #-32, r15
        mov #0, r1
        mov #-4, r0
        mov.l r1, @(r0, r14)
        mov #0, r1
        mov #-8, r0
        mov.l r1, @(r0, r14)
        mov #(g_TM_FROM >> 24), r0
        shll8 r0
        or #(g_TM_FROM >> 16 & 255), r0
        shll8 r0
        or #(g_TM_FROM >> 8 & 255), r0
        shll8 r0
        or #(g_TM_FROM >> 0 & 255), r0
        mov r0, r3
        mov.l @(0, r3), r1
        mov #-12, r0
        mov.l r1, @(r0, r14)
L130:
        mov #-12, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        add #-1, r1
        neg r1, r1
        tst r1, r1
        bf . + 20
        mov #(L132 >> 24), r0
        shll8 r0
        or #(L132 >> 16 & 255), r0
        shll8 r0
        or #(L132 >> 8 & 255), r0
        shll8 r0
        or #(L132 >> 0 & 255), r0
        jmp @r0        ! L132
        nop
        mov #(g_TM_BYTES >> 24), r0
        shll8 r0
        or #(g_TM_BYTES >> 16 & 255), r0
        shll8 r0
        or #(g_TM_BYTES >> 8 & 255), r0
        shll8 r0
        or #(g_TM_BYTES >> 0 & 255), r0
        mov r0, r3
        mov.l @(0, r3), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        add #-1, r1
        neg r1, r1
L132:
        tst r1, r1
        bf . + 20
        mov #(L131 >> 24), r0
        shll8 r0
        or #(L131 >> 16 & 255), r0
        shll8 r0
        or #(L131 >> 8 & 255), r0
        shll8 r0
        or #(L131 >> 0 & 255), r0
        jmp @r0        ! L131
        nop
        mov #-12, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #4, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.l @(0, r1), r1
        mov #-16, r0
        mov.l r1, @(r0, r14)
        mov #-12, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_sound >> 24), r0
        shll8 r0
        or #(f_tm_sound >> 16 & 255), r0
        shll8 r0
        or #(f_tm_sound >> 8 & 255), r0
        shll8 r0
        or #(f_tm_sound >> 0 & 255), r0
        jsr @r0        ! f_tm_sound
        nop
        add #4, r15
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L133 >> 24), r0
        shll8 r0
        or #(L133 >> 16 & 255), r0
        shll8 r0
        or #(L133 >> 8 & 255), r0
        shll8 r0
        or #(L133 >> 0 & 255), r0
        jmp @r0        ! L133
        nop
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #1, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov #-4, r0
        mov.l r1, @(r0, r14)
        mov #(s_17 >> 24), r0
        shll8 r0
        or #(s_17 >> 16 & 255), r0
        shll8 r0
        or #(s_17 >> 8 & 255), r0
        shll8 r0
        or #(s_17 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_puts >> 24), r0
        shll8 r0
        or #(f_tm_puts >> 16 & 255), r0
        shll8 r0
        or #(f_tm_puts >> 8 & 255), r0
        shll8 r0
        or #(f_tm_puts >> 0 & 255), r0
        jsr @r0        ! f_tm_puts
        nop
        add #4, r15
        mov #-12, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(g_TM_FROM >> 24), r0
        shll8 r0
        or #(g_TM_FROM >> 16 & 255), r0
        shll8 r0
        or #(g_TM_FROM >> 8 & 255), r0
        shll8 r0
        or #(g_TM_FROM >> 0 & 255), r0
        mov r0, r3
        mov.l @(0, r3), r1
        mov.l @(0, r15), r2
        add #4, r15
        sub r1, r2
        mov r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_putn >> 24), r0
        shll8 r0
        or #(f_tm_putn >> 16 & 255), r0
        shll8 r0
        or #(f_tm_putn >> 8 & 255), r0
        shll8 r0
        or #(f_tm_putn >> 0 & 255), r0
        jsr @r0        ! f_tm_putn
        nop
        add #4, r15
        mov #-12, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r1), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #91, r0
        shll8 r0
        or #0x4e, r0
        mov r0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        add #-1, r1
        neg r1, r1
        tst r1, r1
        bt . + 20
        mov #(L137 >> 24), r0
        shll8 r0
        or #(L137 >> 16 & 255), r0
        shll8 r0
        or #(L137 >> 8 & 255), r0
        shll8 r0
        or #(L137 >> 0 & 255), r0
        jmp @r0        ! L137
        nop
        mov #-12, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #20, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.l @(0, r1), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-12, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_seal >> 24), r0
        shll8 r0
        or #(f_tm_seal >> 16 & 255), r0
        shll8 r0
        or #(f_tm_seal >> 8 & 255), r0
        shll8 r0
        or #(f_tm_seal >> 0 & 255), r0
        jsr @r0        ! f_tm_seal
        nop
        add #4, r15
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        add #-1, r1
        neg r1, r1
L137:
        tst r1, r1
        bf . + 20
        mov #(L135 >> 24), r0
        shll8 r0
        or #(L135 >> 16 & 255), r0
        shll8 r0
        or #(L135 >> 8 & 255), r0
        shll8 r0
        or #(L135 >> 0 & 255), r0
        jmp @r0        ! L135
        nop
        mov #(s_18 >> 24), r0
        shll8 r0
        or #(s_18 >> 16 & 255), r0
        shll8 r0
        or #(s_18 >> 8 & 255), r0
        shll8 r0
        or #(s_18 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_puts >> 24), r0
        shll8 r0
        or #(f_tm_puts >> 16 & 255), r0
        shll8 r0
        or #(f_tm_puts >> 8 & 255), r0
        shll8 r0
        or #(f_tm_puts >> 0 & 255), r0
        jsr @r0        ! f_tm_puts
        nop
        add #4, r15
        mov #(f_tm_nl >> 24), r0
        shll8 r0
        or #(f_tm_nl >> 16 & 255), r0
        shll8 r0
        or #(f_tm_nl >> 8 & 255), r0
        shll8 r0
        or #(f_tm_nl >> 0 & 255), r0
        jsr @r0        ! f_tm_nl
        nop
        mov #-4, r0
        mov.l @(r0, r14), r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
L135:
        mov #(s_19 >> 24), r0
        shll8 r0
        or #(s_19 >> 16 & 255), r0
        shll8 r0
        or #(s_19 >> 8 & 255), r0
        shll8 r0
        or #(s_19 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_puts >> 24), r0
        shll8 r0
        or #(f_tm_puts >> 16 & 255), r0
        shll8 r0
        or #(f_tm_puts >> 8 & 255), r0
        shll8 r0
        or #(f_tm_puts >> 0 & 255), r0
        jsr @r0        ! f_tm_puts
        nop
        add #4, r15
        mov #-12, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #8, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.l @(0, r1), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_putn >> 24), r0
        shll8 r0
        or #(f_tm_putn >> 16 & 255), r0
        shll8 r0
        or #(f_tm_putn >> 8 & 255), r0
        shll8 r0
        or #(f_tm_putn >> 0 & 255), r0
        jsr @r0        ! f_tm_putn
        nop
        add #4, r15
        mov #(s_20 >> 24), r0
        shll8 r0
        or #(s_20 >> 16 & 255), r0
        shll8 r0
        or #(s_20 >> 8 & 255), r0
        shll8 r0
        or #(s_20 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_puts >> 24), r0
        shll8 r0
        or #(f_tm_puts >> 16 & 255), r0
        shll8 r0
        or #(f_tm_puts >> 8 & 255), r0
        shll8 r0
        or #(f_tm_puts >> 0 & 255), r0
        jsr @r0        ! f_tm_puts
        nop
        add #4, r15
        mov #(f_tm_nl >> 24), r0
        shll8 r0
        or #(f_tm_nl >> 16 & 255), r0
        shll8 r0
        or #(f_tm_nl >> 8 & 255), r0
        shll8 r0
        or #(f_tm_nl >> 0 & 255), r0
        jsr @r0        ! f_tm_nl
        nop
        mov #(L134 >> 24), r0
        shll8 r0
        or #(L134 >> 16 & 255), r0
        shll8 r0
        or #(L134 >> 8 & 255), r0
        shll8 r0
        or #(L134 >> 0 & 255), r0
        jmp @r0        ! L134
        nop
L133:
        mov #-12, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #8, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.l @(0, r1), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L138 >> 24), r0
        shll8 r0
        or #(L138 >> 16 & 255), r0
        shll8 r0
        or #(L138 >> 8 & 255), r0
        shll8 r0
        or #(L138 >> 0 & 255), r0
        jmp @r0        ! L138
        nop
        mov #-12, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_inside >> 24), r0
        shll8 r0
        or #(f_tm_inside >> 16 & 255), r0
        shll8 r0
        or #(f_tm_inside >> 8 & 255), r0
        shll8 r0
        or #(f_tm_inside >> 0 & 255), r0
        jsr @r0        ! f_tm_inside
        nop
        add #4, r15
        mov #-20, r0
        mov.l r1, @(r0, r14)
        mov #-12, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_holds >> 24), r0
        shll8 r0
        or #(f_tm_holds >> 16 & 255), r0
        shll8 r0
        or #(f_tm_holds >> 8 & 255), r0
        shll8 r0
        or #(f_tm_holds >> 0 & 255), r0
        jsr @r0        ! f_tm_holds
        nop
        add #4, r15
        mov #-24, r0
        mov.l r1, @(r0, r14)
        mov #0, r1
        mov #-28, r0
        mov.l r1, @(r0, r14)
        mov #-24, r0
        mov.l @(r0, r14), r1
        mov #-32, r0
        mov.l r1, @(r0, r14)
L140:
        mov #-28, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-32, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/gt r2, r1
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L142 >> 24), r0
        shll8 r0
        or #(L142 >> 16 & 255), r0
        shll8 r0
        or #(L142 >> 8 & 255), r0
        shll8 r0
        or #(L142 >> 0 & 255), r0
        jmp @r0        ! L142
        nop
        mov #-20, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-28, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.b @r1, r1
        extu.b r1, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r0
        shll8 r0
        or #0xe5, r0
        mov r0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        add #-1, r1
        neg r1, r1
        tst r1, r1
        bf . + 20
        mov #(L143 >> 24), r0
        shll8 r0
        or #(L143 >> 16 & 255), r0
        shll8 r0
        or #(L143 >> 8 & 255), r0
        shll8 r0
        or #(L143 >> 0 & 255), r0
        jmp @r0        ! L143
        nop
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #1, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov #-4, r0
        mov.l r1, @(r0, r14)
        mov #(s_21 >> 24), r0
        shll8 r0
        or #(s_21 >> 16 & 255), r0
        shll8 r0
        or #(s_21 >> 8 & 255), r0
        shll8 r0
        or #(s_21 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_puts >> 24), r0
        shll8 r0
        or #(f_tm_puts >> 16 & 255), r0
        shll8 r0
        or #(f_tm_puts >> 8 & 255), r0
        shll8 r0
        or #(f_tm_puts >> 0 & 255), r0
        jsr @r0        ! f_tm_puts
        nop
        add #4, r15
        mov #-20, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-28, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(g_TM_FROM >> 24), r0
        shll8 r0
        or #(g_TM_FROM >> 16 & 255), r0
        shll8 r0
        or #(g_TM_FROM >> 8 & 255), r0
        shll8 r0
        or #(g_TM_FROM >> 0 & 255), r0
        mov r0, r3
        mov.l @(0, r3), r1
        mov.l @(0, r15), r2
        add #4, r15
        sub r1, r2
        mov r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_putn >> 24), r0
        shll8 r0
        or #(f_tm_putn >> 16 & 255), r0
        shll8 r0
        or #(f_tm_putn >> 8 & 255), r0
        shll8 r0
        or #(f_tm_putn >> 0 & 255), r0
        jsr @r0        ! f_tm_putn
        nop
        add #4, r15
        mov #(s_22 >> 24), r0
        shll8 r0
        or #(s_22 >> 16 & 255), r0
        shll8 r0
        or #(s_22 >> 8 & 255), r0
        shll8 r0
        or #(s_22 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_puts >> 24), r0
        shll8 r0
        or #(f_tm_puts >> 16 & 255), r0
        shll8 r0
        or #(f_tm_puts >> 8 & 255), r0
        shll8 r0
        or #(f_tm_puts >> 0 & 255), r0
        jsr @r0        ! f_tm_puts
        nop
        add #4, r15
        mov #(f_tm_nl >> 24), r0
        shll8 r0
        or #(f_tm_nl >> 16 & 255), r0
        shll8 r0
        or #(f_tm_nl >> 8 & 255), r0
        shll8 r0
        or #(f_tm_nl >> 0 & 255), r0
        jsr @r0        ! f_tm_nl
        nop
        mov #(L142 >> 24), r0
        shll8 r0
        or #(L142 >> 16 & 255), r0
        shll8 r0
        or #(L142 >> 8 & 255), r0
        shll8 r0
        or #(L142 >> 0 & 255), r0
        jmp @r0        ! L142
        nop
L143:
L141:
        mov #-28, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #1, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov #-28, r0
        mov.l r1, @(r0, r14)
        mov #(L140 >> 24), r0
        shll8 r0
        or #(L140 >> 16 & 255), r0
        shll8 r0
        or #(L140 >> 8 & 255), r0
        shll8 r0
        or #(L140 >> 0 & 255), r0
        jmp @r0        ! L140
        nop
L142:
L138:
L134:
        mov #-8, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-16, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov #-8, r0
        mov.l r1, @(r0, r14)
        mov #-12, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_next >> 24), r0
        shll8 r0
        or #(f_tm_next >> 16 & 255), r0
        shll8 r0
        or #(f_tm_next >> 8 & 255), r0
        shll8 r0
        or #(f_tm_next >> 0 & 255), r0
        jsr @r0        ! f_tm_next
        nop
        add #4, r15
        mov #-12, r0
        mov.l r1, @(r0, r14)
        mov #(L130 >> 24), r0
        shll8 r0
        or #(L130 >> 16 & 255), r0
        shll8 r0
        or #(L130 >> 8 & 255), r0
        shll8 r0
        or #(L130 >> 0 & 255), r0
        jmp @r0        ! L130
        nop
L131:
        mov #-8, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(g_TM_BYTES >> 24), r0
        shll8 r0
        or #(g_TM_BYTES >> 16 & 255), r0
        shll8 r0
        or #(g_TM_BYTES >> 8 & 255), r0
        shll8 r0
        or #(g_TM_BYTES >> 0 & 255), r0
        mov r0, r3
        mov.l @(0, r3), r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        add #-1, r1
        neg r1, r1
        tst r1, r1
        bf . + 20
        mov #(L145 >> 24), r0
        shll8 r0
        or #(L145 >> 16 & 255), r0
        shll8 r0
        or #(L145 >> 8 & 255), r0
        shll8 r0
        or #(L145 >> 0 & 255), r0
        jmp @r0        ! L145
        nop
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #1, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov #-4, r0
        mov.l r1, @(r0, r14)
        mov #(s_23 >> 24), r0
        shll8 r0
        or #(s_23 >> 16 & 255), r0
        shll8 r0
        or #(s_23 >> 8 & 255), r0
        shll8 r0
        or #(s_23 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_puts >> 24), r0
        shll8 r0
        or #(f_tm_puts >> 16 & 255), r0
        shll8 r0
        or #(f_tm_puts >> 8 & 255), r0
        shll8 r0
        or #(f_tm_puts >> 0 & 255), r0
        jsr @r0        ! f_tm_puts
        nop
        add #4, r15
        mov #(f_tm_nl >> 24), r0
        shll8 r0
        or #(f_tm_nl >> 16 & 255), r0
        shll8 r0
        or #(f_tm_nl >> 8 & 255), r0
        shll8 r0
        or #(f_tm_nl >> 0 & 255), r0
        jsr @r0        ! f_tm_nl
        nop
L145:
        mov #-4, r0
        mov.l @(r0, r14), r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
f_puts:
        add #-8, r15
        sts pr, r3
        mov.l r3, @(4, r15)
        mov.l r14, @(0, r15)
        mov r15, r14
L147:
        mov.l @(8, r14), r1
        mov.b @r1, r1
        extu.b r1, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        add #-1, r1
        neg r1, r1
        tst r1, r1
        bf . + 20
        mov #(L148 >> 24), r0
        shll8 r0
        or #(L148 >> 16 & 255), r0
        shll8 r0
        or #(L148 >> 8 & 255), r0
        shll8 r0
        or #(L148 >> 0 & 255), r0
        jmp @r0        ! L148
        nop
        mov.l @(8, r14), r1
        mov.b @r1, r1
        extu.b r1, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f___putc >> 24), r0
        shll8 r0
        or #(f___putc >> 16 & 255), r0
        shll8 r0
        or #(f___putc >> 8 & 255), r0
        shll8 r0
        or #(f___putc >> 0 & 255), r0
        jsr @r0        ! f___putc
        nop
        add #4, r15
        mov.l @(8, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #1, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.l r1, @(8, r14)
        mov #(L147 >> 24), r0
        shll8 r0
        or #(L147 >> 16 & 255), r0
        shll8 r0
        or #(L147 >> 8 & 255), r0
        shll8 r0
        or #(L147 >> 0 & 255), r0
        jmp @r0        ! L147
        nop
L148:
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
f_nl:
        add #-8, r15
        sts pr, r3
        mov.l r3, @(4, r15)
        mov.l r14, @(0, r15)
        mov r15, r14
        mov #13, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f___putc >> 24), r0
        shll8 r0
        or #(f___putc >> 16 & 255), r0
        shll8 r0
        or #(f___putc >> 8 & 255), r0
        shll8 r0
        or #(f___putc >> 0 & 255), r0
        jsr @r0        ! f___putc
        nop
        add #4, r15
        mov #10, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f___putc >> 24), r0
        shll8 r0
        or #(f___putc >> 16 & 255), r0
        shll8 r0
        or #(f___putc >> 8 & 255), r0
        shll8 r0
        or #(f___putc >> 0 & 255), r0
        jsr @r0        ! f___putc
        nop
        add #4, r15
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
f_say:
        add #-8, r15
        sts pr, r3
        mov.l r3, @(4, r15)
        mov.l r14, @(0, r15)
        mov r15, r14
        mov.l @(8, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_puts >> 24), r0
        shll8 r0
        or #(f_puts >> 16 & 255), r0
        shll8 r0
        or #(f_puts >> 8 & 255), r0
        shll8 r0
        or #(f_puts >> 0 & 255), r0
        jsr @r0        ! f_puts
        nop
        add #4, r15
        mov #(f_nl >> 24), r0
        shll8 r0
        or #(f_nl >> 16 & 255), r0
        shll8 r0
        or #(f_nl >> 8 & 255), r0
        shll8 r0
        or #(f_nl >> 0 & 255), r0
        jsr @r0        ! f_nl
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
f_putn:
        add #-8, r15
        sts pr, r3
        mov.l r3, @(4, r15)
        mov.l r14, @(0, r15)
        mov r15, r14
        mov.l @(8, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/gt r2, r1
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L149 >> 24), r0
        shll8 r0
        or #(L149 >> 16 & 255), r0
        shll8 r0
        or #(L149 >> 8 & 255), r0
        shll8 r0
        or #(L149 >> 0 & 255), r0
        jmp @r0        ! L149
        nop
        mov #45, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f___putc >> 24), r0
        shll8 r0
        or #(f___putc >> 16 & 255), r0
        shll8 r0
        or #(f___putc >> 8 & 255), r0
        shll8 r0
        or #(f___putc >> 0 & 255), r0
        jsr @r0        ! f___putc
        nop
        add #4, r15
        mov.l @(8, r14), r1
        neg r1, r1
        mov.l r1, @(8, r14)
L149:
        mov.l @(8, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #10, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/ge r1, r2
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L151 >> 24), r0
        shll8 r0
        or #(L151 >> 16 & 255), r0
        shll8 r0
        or #(L151 >> 8 & 255), r0
        shll8 r0
        or #(L151 >> 0 & 255), r0
        jmp @r0        ! L151
        nop
        mov.l @(8, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #10, r1
        mov.l @(0, r15), r2
        add #4, r15
        add #-8, r15
        mov.l r2, @(4, r15)
        mov.l r1, @(0, r15)
        mov #(f___div >> 24), r0
        shll8 r0
        or #(f___div >> 16 & 255), r0
        shll8 r0
        or #(f___div >> 8 & 255), r0
        shll8 r0
        or #(f___div >> 0 & 255), r0
        jsr @r0        ! f___div
        nop
        add #8, r15
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_putn >> 24), r0
        shll8 r0
        or #(f_putn >> 16 & 255), r0
        shll8 r0
        or #(f_putn >> 8 & 255), r0
        shll8 r0
        or #(f_putn >> 0 & 255), r0
        jsr @r0        ! f_putn
        nop
        add #4, r15
L151:
        mov #48, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov.l @(8, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #10, r1
        mov.l @(0, r15), r2
        add #4, r15
        add #-8, r15
        mov.l r2, @(4, r15)
        mov.l r1, @(0, r15)
        mov #(f___mod >> 24), r0
        shll8 r0
        or #(f___mod >> 16 & 255), r0
        shll8 r0
        or #(f___mod >> 8 & 255), r0
        shll8 r0
        or #(f___mod >> 0 & 255), r0
        jsr @r0        ! f___mod
        nop
        add #8, r15
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f___putc >> 24), r0
        shll8 r0
        or #(f___putc >> 16 & 255), r0
        shll8 r0
        or #(f___putc >> 8 & 255), r0
        shll8 r0
        or #(f___putc >> 0 & 255), r0
        jsr @r0        ! f___putc
        nop
        add #4, r15
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
f_same:
        add #-8, r15
        sts pr, r3
        mov.l r3, @(4, r15)
        mov.l r14, @(0, r15)
        mov r15, r14
L153:
        mov.l @(12, r14), r1
        mov.b @r1, r1
        extu.b r1, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        add #-1, r1
        neg r1, r1
        tst r1, r1
        bf . + 20
        mov #(L155 >> 24), r0
        shll8 r0
        or #(L155 >> 16 & 255), r0
        shll8 r0
        or #(L155 >> 8 & 255), r0
        shll8 r0
        or #(L155 >> 0 & 255), r0
        jmp @r0        ! L155
        nop
        mov.l @(12, r14), r1
        mov.b @r1, r1
        extu.b r1, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov.l @(8, r14), r1
        mov.b @r1, r1
        extu.b r1, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
L155:
        tst r1, r1
        bf . + 20
        mov #(L154 >> 24), r0
        shll8 r0
        or #(L154 >> 16 & 255), r0
        shll8 r0
        or #(L154 >> 8 & 255), r0
        shll8 r0
        or #(L154 >> 0 & 255), r0
        jmp @r0        ! L154
        nop
        mov.l @(12, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #1, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.l r1, @(12, r14)
        mov.l @(8, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #1, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.l r1, @(8, r14)
        mov #(L153 >> 24), r0
        shll8 r0
        or #(L153 >> 16 & 255), r0
        shll8 r0
        or #(L153 >> 8 & 255), r0
        shll8 r0
        or #(L153 >> 0 & 255), r0
        jmp @r0        ! L153
        nop
L154:
        mov.l @(12, r14), r1
        mov.b @r1, r1
        extu.b r1, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov.l @(8, r14), r1
        mov.b @r1, r1
        extu.b r1, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
f_length:
        add #-8, r15
        sts pr, r3
        mov.l r3, @(4, r15)
        mov.l r14, @(0, r15)
        mov r15, r14
        add #-4, r15
        mov #0, r1
        mov #-4, r0
        mov.l r1, @(r0, r14)
L156:
        mov.l @(8, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-4, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.b @r1, r1
        extu.b r1, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        add #-1, r1
        neg r1, r1
        tst r1, r1
        bf . + 20
        mov #(L157 >> 24), r0
        shll8 r0
        or #(L157 >> 16 & 255), r0
        shll8 r0
        or #(L157 >> 8 & 255), r0
        shll8 r0
        or #(L157 >> 0 & 255), r0
        jmp @r0        ! L157
        nop
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #1, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov #-4, r0
        mov.l r1, @(r0, r14)
        mov #(L156 >> 24), r0
        shll8 r0
        or #(L156 >> 16 & 255), r0
        shll8 r0
        or #(L156 >> 8 & 255), r0
        shll8 r0
        or #(L156 >> 0 & 255), r0
        jmp @r0        ! L156
        nop
L157:
        mov #-4, r0
        mov.l @(r0, r14), r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
f_pad:
        add #-8, r15
        sts pr, r3
        mov.l r3, @(4, r15)
        mov.l r14, @(0, r15)
        mov r15, r14
        add #-8, r15
        mov.l @(12, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_puts >> 24), r0
        shll8 r0
        or #(f_puts >> 16 & 255), r0
        shll8 r0
        or #(f_puts >> 8 & 255), r0
        shll8 r0
        or #(f_puts >> 0 & 255), r0
        jsr @r0        ! f_puts
        nop
        add #4, r15
        mov.l @(12, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_length >> 24), r0
        shll8 r0
        or #(f_length >> 16 & 255), r0
        shll8 r0
        or #(f_length >> 8 & 255), r0
        shll8 r0
        or #(f_length >> 0 & 255), r0
        jsr @r0        ! f_length
        nop
        add #4, r15
        mov #-4, r0
        mov.l r1, @(r0, r14)
        mov.l @(8, r14), r1
        mov #-8, r0
        mov.l r1, @(r0, r14)
L158:
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-8, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/gt r2, r1
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L160 >> 24), r0
        shll8 r0
        or #(L160 >> 16 & 255), r0
        shll8 r0
        or #(L160 >> 8 & 255), r0
        shll8 r0
        or #(L160 >> 0 & 255), r0
        jmp @r0        ! L160
        nop
        mov #32, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f___putc >> 24), r0
        shll8 r0
        or #(f___putc >> 16 & 255), r0
        shll8 r0
        or #(f___putc >> 8 & 255), r0
        shll8 r0
        or #(f___putc >> 0 & 255), r0
        jsr @r0        ! f___putc
        nop
        add #4, r15
L159:
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #1, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov #-4, r0
        mov.l r1, @(r0, r14)
        mov #(L158 >> 24), r0
        shll8 r0
        or #(L158 >> 16 & 255), r0
        shll8 r0
        or #(L158 >> 8 & 255), r0
        shll8 r0
        or #(L158 >> 0 & 255), r0
        jmp @r0        ! L158
        nop
L160:
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
f_put:
        add #-8, r15
        sts pr, r3
        mov.l r3, @(4, r15)
        mov.l r14, @(0, r15)
        mov r15, r14
        add #-4, r15
        mov #(g_COUNT >> 24), r0
        shll8 r0
        or #(g_COUNT >> 16 & 255), r0
        shll8 r0
        or #(g_COUNT >> 8 & 255), r0
        shll8 r0
        or #(g_COUNT >> 0 & 255), r0
        mov r0, r3
        mov.l @(0, r3), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #16, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/ge r1, r2
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L161 >> 24), r0
        shll8 r0
        or #(L161 >> 16 & 255), r0
        shll8 r0
        or #(L161 >> 8 & 255), r0
        shll8 r0
        or #(L161 >> 0 & 255), r0
        jmp @r0        ! L161
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
L161:
        mov #(b_CAB >> 24), r0
        shll8 r0
        or #(b_CAB >> 16 & 255), r0
        shll8 r0
        or #(b_CAB >> 8 & 255), r0
        shll8 r0
        or #(b_CAB >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(g_COUNT >> 24), r0
        shll8 r0
        or #(g_COUNT >> 16 & 255), r0
        shll8 r0
        or #(g_COUNT >> 8 & 255), r0
        shll8 r0
        or #(g_COUNT >> 0 & 255), r0
        mov r0, r3
        mov.l @(0, r3), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #5, r1
        mov.l @(0, r15), r2
        add #4, r15
        mul.l r2, r1
        sts macl, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #4, r1
        mov.l @(0, r15), r2
        add #4, r15
        mul.l r2, r1
        sts macl, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov #-4, r0
        mov.l r1, @(r0, r14)
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov.l @(24, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        mov.l r1, @(0, r2)
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #4, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov.l @(20, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        mov.l r1, @(0, r2)
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #8, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov.l @(16, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        mov.l r1, @(0, r2)
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #12, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov.l @(12, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        mov.l r1, @(0, r2)
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #16, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov.l @(8, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        mov.l r1, @(0, r2)
        mov #(g_COUNT >> 24), r0
        shll8 r0
        or #(g_COUNT >> 16 & 255), r0
        shll8 r0
        or #(g_COUNT >> 8 & 255), r0
        shll8 r0
        or #(g_COUNT >> 0 & 255), r0
        mov r0, r3
        mov.l @(0, r3), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #1, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov #(g_COUNT >> 24), r0
        shll8 r0
        or #(g_COUNT >> 16 & 255), r0
        shll8 r0
        or #(g_COUNT >> 8 & 255), r0
        shll8 r0
        or #(g_COUNT >> 0 & 255), r0
        mov r0, r3
        mov.l r1, @(0, r3)
        mov #1, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
f_find:
        add #-8, r15
        sts pr, r3
        mov.l r3, @(4, r15)
        mov.l r14, @(0, r15)
        mov r15, r14
        add #-12, r15
        mov #0, r1
        mov #-4, r0
        mov.l r1, @(r0, r14)
        mov #(g_COUNT >> 24), r0
        shll8 r0
        or #(g_COUNT >> 16 & 255), r0
        shll8 r0
        or #(g_COUNT >> 8 & 255), r0
        shll8 r0
        or #(g_COUNT >> 0 & 255), r0
        mov r0, r3
        mov.l @(0, r3), r1
        mov #-12, r0
        mov.l r1, @(r0, r14)
L163:
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-12, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/gt r2, r1
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L165 >> 24), r0
        shll8 r0
        or #(L165 >> 16 & 255), r0
        shll8 r0
        or #(L165 >> 8 & 255), r0
        shll8 r0
        or #(L165 >> 0 & 255), r0
        jmp @r0        ! L165
        nop
        mov #(b_CAB >> 24), r0
        shll8 r0
        or #(b_CAB >> 16 & 255), r0
        shll8 r0
        or #(b_CAB >> 8 & 255), r0
        shll8 r0
        or #(b_CAB >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #5, r1
        mov.l @(0, r15), r2
        add #4, r15
        mul.l r2, r1
        sts macl, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #4, r1
        mov.l @(0, r15), r2
        add #4, r15
        mul.l r2, r1
        sts macl, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov #-8, r0
        mov.l r1, @(r0, r14)
        mov #-8, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r1), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov.l @(8, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_same >> 24), r0
        shll8 r0
        or #(f_same >> 16 & 255), r0
        shll8 r0
        or #(f_same >> 8 & 255), r0
        shll8 r0
        or #(f_same >> 0 & 255), r0
        jsr @r0        ! f_same
        nop
        add #8, r15
        tst r1, r1
        bf . + 20
        mov #(L166 >> 24), r0
        shll8 r0
        or #(L166 >> 16 & 255), r0
        shll8 r0
        or #(L166 >> 8 & 255), r0
        shll8 r0
        or #(L166 >> 0 & 255), r0
        jmp @r0        ! L166
        nop
        mov #-8, r0
        mov.l @(r0, r14), r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
L166:
L164:
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #1, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov #-4, r0
        mov.l r1, @(r0, r14)
        mov #(L163 >> 24), r0
        shll8 r0
        or #(L163 >> 16 & 255), r0
        shll8 r0
        or #(L163 >> 8 & 255), r0
        shll8 r0
        or #(L163 >> 0 & 255), r0
        jmp @r0        ! L163
        nop
L165:
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
f_run:
        add #-8, r15
        sts pr, r3
        mov.l r3, @(4, r15)
        mov.l r14, @(0, r15)
        mov r15, r14
        add #-4, r15
        mov.l @(12, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #16, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.l @(0, r1), r1
        mov #-4, r0
        mov.l r1, @(r0, r14)
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L168 >> 24), r0
        shll8 r0
        or #(L168 >> 16 & 255), r0
        shll8 r0
        or #(L168 >> 8 & 255), r0
        shll8 r0
        or #(L168 >> 0 & 255), r0
        jmp @r0        ! L168
        nop
        mov.l @(12, r14), r1
        mov.l @(0, r1), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_puts >> 24), r0
        shll8 r0
        or #(f_puts >> 16 & 255), r0
        shll8 r0
        or #(f_puts >> 8 & 255), r0
        shll8 r0
        or #(f_puts >> 0 & 255), r0
        jsr @r0        ! f_puts
        nop
        add #4, r15
        mov #(s_24 >> 24), r0
        shll8 r0
        or #(s_24 >> 16 & 255), r0
        shll8 r0
        or #(s_24 >> 8 & 255), r0
        shll8 r0
        or #(s_24 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_say >> 24), r0
        shll8 r0
        or #(f_say >> 16 & 255), r0
        shll8 r0
        or #(f_say >> 8 & 255), r0
        shll8 r0
        or #(f_say >> 0 & 255), r0
        jsr @r0        ! f_say
        nop
        add #4, r15
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
L168:
        mov.l @(8, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-4, r0
        mov.l @(r0, r14), r1
        jsr @r1
        nop
        add #4, r15
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
f_hello:
        add #-8, r15
        sts pr, r3
        mov.l r3, @(4, r15)
        mov.l r14, @(0, r15)
        mov r15, r14
        mov #(s_25 >> 24), r0
        shll8 r0
        or #(s_25 >> 16 & 255), r0
        shll8 r0
        or #(s_25 >> 8 & 255), r0
        shll8 r0
        or #(s_25 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_puts >> 24), r0
        shll8 r0
        or #(f_puts >> 16 & 255), r0
        shll8 r0
        or #(f_puts >> 8 & 255), r0
        shll8 r0
        or #(f_puts >> 0 & 255), r0
        jsr @r0        ! f_puts
        nop
        add #4, r15
        mov #(s_0 >> 24), r0
        shll8 r0
        or #(s_0 >> 16 & 255), r0
        shll8 r0
        or #(s_0 >> 8 & 255), r0
        shll8 r0
        or #(s_0 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_puts >> 24), r0
        shll8 r0
        or #(f_puts >> 16 & 255), r0
        shll8 r0
        or #(f_puts >> 8 & 255), r0
        shll8 r0
        or #(f_puts >> 0 & 255), r0
        jsr @r0        ! f_puts
        nop
        add #4, r15
        mov #(s_22 >> 24), r0
        shll8 r0
        or #(s_22 >> 16 & 255), r0
        shll8 r0
        or #(s_22 >> 8 & 255), r0
        shll8 r0
        or #(s_22 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_say >> 24), r0
        shll8 r0
        or #(f_say >> 16 & 255), r0
        shll8 r0
        or #(f_say >> 8 & 255), r0
        shll8 r0
        or #(f_say >> 0 & 255), r0
        jsr @r0        ! f_say
        nop
        add #4, r15
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
f_primes:
        add #-8, r15
        sts pr, r3
        mov.l r3, @(4, r15)
        mov.l r14, @(0, r15)
        mov r15, r14
        add #-16, r15
        mov #(s_26 >> 24), r0
        shll8 r0
        or #(s_26 >> 16 & 255), r0
        shll8 r0
        or #(s_26 >> 8 & 255), r0
        shll8 r0
        or #(s_26 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_puts >> 24), r0
        shll8 r0
        or #(f_puts >> 16 & 255), r0
        shll8 r0
        or #(f_puts >> 8 & 255), r0
        shll8 r0
        or #(f_puts >> 0 & 255), r0
        jsr @r0        ! f_puts
        nop
        add #4, r15
        mov #2, r1
        mov #-4, r0
        mov.l r1, @(r0, r14)
        mov #100, r1
        mov #-16, r0
        mov.l r1, @(r0, r14)
L170:
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-16, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/gt r2, r1
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L172 >> 24), r0
        shll8 r0
        or #(L172 >> 16 & 255), r0
        shll8 r0
        or #(L172 >> 8 & 255), r0
        shll8 r0
        or #(L172 >> 0 & 255), r0
        jmp @r0        ! L172
        nop
        mov #2, r1
        mov #-8, r0
        mov.l r1, @(r0, r14)
        mov #1, r1
        mov #-12, r0
        mov.l r1, @(r0, r14)
L173:
        mov #-8, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-8, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        mul.l r2, r1
        sts macl, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-4, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/ge r2, r1
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L174 >> 24), r0
        shll8 r0
        or #(L174 >> 16 & 255), r0
        shll8 r0
        or #(L174 >> 8 & 255), r0
        shll8 r0
        or #(L174 >> 0 & 255), r0
        jmp @r0        ! L174
        nop
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-8, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        add #-8, r15
        mov.l r2, @(4, r15)
        mov.l r1, @(0, r15)
        mov #(f___mod >> 24), r0
        shll8 r0
        or #(f___mod >> 16 & 255), r0
        shll8 r0
        or #(f___mod >> 8 & 255), r0
        shll8 r0
        or #(f___mod >> 0 & 255), r0
        jsr @r0        ! f___mod
        nop
        add #8, r15
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L175 >> 24), r0
        shll8 r0
        or #(L175 >> 16 & 255), r0
        shll8 r0
        or #(L175 >> 8 & 255), r0
        shll8 r0
        or #(L175 >> 0 & 255), r0
        jmp @r0        ! L175
        nop
        mov #0, r1
        mov #-12, r0
        mov.l r1, @(r0, r14)
        mov #(L174 >> 24), r0
        shll8 r0
        or #(L174 >> 16 & 255), r0
        shll8 r0
        or #(L174 >> 8 & 255), r0
        shll8 r0
        or #(L174 >> 0 & 255), r0
        jmp @r0        ! L174
        nop
L175:
        mov #-8, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #1, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov #-8, r0
        mov.l r1, @(r0, r14)
        mov #(L173 >> 24), r0
        shll8 r0
        or #(L173 >> 16 & 255), r0
        shll8 r0
        or #(L173 >> 8 & 255), r0
        shll8 r0
        or #(L173 >> 0 & 255), r0
        jmp @r0        ! L173
        nop
L174:
        mov #-12, r0
        mov.l @(r0, r14), r1
        tst r1, r1
        bf . + 20
        mov #(L177 >> 24), r0
        shll8 r0
        or #(L177 >> 16 & 255), r0
        shll8 r0
        or #(L177 >> 8 & 255), r0
        shll8 r0
        or #(L177 >> 0 & 255), r0
        jmp @r0        ! L177
        nop
        mov #32, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f___putc >> 24), r0
        shll8 r0
        or #(f___putc >> 16 & 255), r0
        shll8 r0
        or #(f___putc >> 8 & 255), r0
        shll8 r0
        or #(f___putc >> 0 & 255), r0
        jsr @r0        ! f___putc
        nop
        add #4, r15
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_putn >> 24), r0
        shll8 r0
        or #(f_putn >> 16 & 255), r0
        shll8 r0
        or #(f_putn >> 8 & 255), r0
        shll8 r0
        or #(f_putn >> 0 & 255), r0
        jsr @r0        ! f_putn
        nop
        add #4, r15
L177:
L171:
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #1, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov #-4, r0
        mov.l r1, @(r0, r14)
        mov #(L170 >> 24), r0
        shll8 r0
        or #(L170 >> 16 & 255), r0
        shll8 r0
        or #(L170 >> 8 & 255), r0
        shll8 r0
        or #(L170 >> 0 & 255), r0
        jmp @r0        ! L170
        nop
L172:
        mov #(f_nl >> 24), r0
        shll8 r0
        or #(f_nl >> 16 & 255), r0
        shll8 r0
        or #(f_nl >> 8 & 255), r0
        shll8 r0
        or #(f_nl >> 0 & 255), r0
        jsr @r0        ! f_nl
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
f_fib:
        add #-8, r15
        sts pr, r3
        mov.l r3, @(4, r15)
        mov.l r14, @(0, r15)
        mov r15, r14
        add #-20, r15
        mov #(s_27 >> 24), r0
        shll8 r0
        or #(s_27 >> 16 & 255), r0
        shll8 r0
        or #(s_27 >> 8 & 255), r0
        shll8 r0
        or #(s_27 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_puts >> 24), r0
        shll8 r0
        or #(f_puts >> 16 & 255), r0
        shll8 r0
        or #(f_puts >> 8 & 255), r0
        shll8 r0
        or #(f_puts >> 0 & 255), r0
        jsr @r0        ! f_puts
        nop
        add #4, r15
        mov #0, r1
        mov #-4, r0
        mov.l r1, @(r0, r14)
        mov #1, r1
        mov #-8, r0
        mov.l r1, @(r0, r14)
        mov #0, r1
        mov #-12, r0
        mov.l r1, @(r0, r14)
        mov #23, r1
        mov #-20, r0
        mov.l r1, @(r0, r14)
L179:
        mov #-12, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-20, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/gt r2, r1
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L181 >> 24), r0
        shll8 r0
        or #(L181 >> 16 & 255), r0
        shll8 r0
        or #(L181 >> 8 & 255), r0
        shll8 r0
        or #(L181 >> 0 & 255), r0
        jmp @r0        ! L181
        nop
        mov #32, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f___putc >> 24), r0
        shll8 r0
        or #(f___putc >> 16 & 255), r0
        shll8 r0
        or #(f___putc >> 8 & 255), r0
        shll8 r0
        or #(f___putc >> 0 & 255), r0
        jsr @r0        ! f___putc
        nop
        add #4, r15
        mov #-8, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_putn >> 24), r0
        shll8 r0
        or #(f_putn >> 16 & 255), r0
        shll8 r0
        or #(f_putn >> 8 & 255), r0
        shll8 r0
        or #(f_putn >> 0 & 255), r0
        jsr @r0        ! f_putn
        nop
        add #4, r15
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-8, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov #-16, r0
        mov.l r1, @(r0, r14)
        mov #-8, r0
        mov.l @(r0, r14), r1
        mov #-4, r0
        mov.l r1, @(r0, r14)
        mov #-16, r0
        mov.l @(r0, r14), r1
        mov #-8, r0
        mov.l r1, @(r0, r14)
L180:
        mov #-12, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #1, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov #-12, r0
        mov.l r1, @(r0, r14)
        mov #(L179 >> 24), r0
        shll8 r0
        or #(L179 >> 16 & 255), r0
        shll8 r0
        or #(L179 >> 8 & 255), r0
        shll8 r0
        or #(L179 >> 0 & 255), r0
        jmp @r0        ! L179
        nop
L181:
        mov #(f_nl >> 24), r0
        shll8 r0
        or #(f_nl >> 16 & 255), r0
        shll8 r0
        or #(f_nl >> 8 & 255), r0
        shll8 r0
        or #(f_nl >> 0 & 255), r0
        jsr @r0        ! f_nl
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
f_total:
        add #-8, r15
        sts pr, r3
        mov.l r3, @(4, r15)
        mov.l r14, @(0, r15)
        mov r15, r14
        add #-12, r15
        mov #0, r1
        mov #-4, r0
        mov.l r1, @(r0, r14)
        mov #1, r1
        mov #-8, r0
        mov.l r1, @(r0, r14)
        mov #101, r1
        mov #-12, r0
        mov.l r1, @(r0, r14)
L182:
        mov #-8, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-12, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/gt r2, r1
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L184 >> 24), r0
        shll8 r0
        or #(L184 >> 16 & 255), r0
        shll8 r0
        or #(L184 >> 8 & 255), r0
        shll8 r0
        or #(L184 >> 0 & 255), r0
        jmp @r0        ! L184
        nop
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-8, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov #-4, r0
        mov.l r1, @(r0, r14)
L183:
        mov #-8, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #1, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov #-8, r0
        mov.l r1, @(r0, r14)
        mov #(L182 >> 24), r0
        shll8 r0
        or #(L182 >> 16 & 255), r0
        shll8 r0
        or #(L182 >> 8 & 255), r0
        shll8 r0
        or #(L182 >> 0 & 255), r0
        jmp @r0        ! L182
        nop
L184:
        mov #(s_28 >> 24), r0
        shll8 r0
        or #(s_28 >> 16 & 255), r0
        shll8 r0
        or #(s_28 >> 8 & 255), r0
        shll8 r0
        or #(s_28 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_puts >> 24), r0
        shll8 r0
        or #(f_puts >> 16 & 255), r0
        shll8 r0
        or #(f_puts >> 8 & 255), r0
        shll8 r0
        or #(f_puts >> 0 & 255), r0
        jsr @r0        ! f_puts
        nop
        add #4, r15
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_putn >> 24), r0
        shll8 r0
        or #(f_putn >> 16 & 255), r0
        shll8 r0
        or #(f_putn >> 8 & 255), r0
        shll8 r0
        or #(f_putn >> 0 & 255), r0
        jsr @r0        ! f_putn
        nop
        add #4, r15
        mov #(f_nl >> 24), r0
        shll8 r0
        or #(f_nl >> 16 & 255), r0
        shll8 r0
        or #(f_nl >> 8 & 255), r0
        shll8 r0
        or #(f_nl >> 0 & 255), r0
        jsr @r0        ! f_nl
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
f_move:
        add #-8, r15
        sts pr, r3
        mov.l r3, @(4, r15)
        mov.l r14, @(0, r15)
        mov r15, r14
        mov.l @(20, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L185 >> 24), r0
        shll8 r0
        or #(L185 >> 16 & 255), r0
        shll8 r0
        or #(L185 >> 8 & 255), r0
        shll8 r0
        or #(L185 >> 0 & 255), r0
        jmp @r0        ! L185
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
L185:
        mov.l @(20, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #1, r1
        mov.l @(0, r15), r2
        add #4, r15
        sub r1, r2
        mov r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov.l @(16, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov.l @(8, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov.l @(12, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_move >> 24), r0
        shll8 r0
        or #(f_move >> 16 & 255), r0
        shll8 r0
        or #(f_move >> 8 & 255), r0
        shll8 r0
        or #(f_move >> 0 & 255), r0
        jsr @r0        ! f_move
        nop
        add #16, r15
        mov #(g_MOVES >> 24), r0
        shll8 r0
        or #(g_MOVES >> 16 & 255), r0
        shll8 r0
        or #(g_MOVES >> 8 & 255), r0
        shll8 r0
        or #(g_MOVES >> 0 & 255), r0
        mov r0, r3
        mov.l @(0, r3), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #1, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov #(g_MOVES >> 24), r0
        shll8 r0
        or #(g_MOVES >> 16 & 255), r0
        shll8 r0
        or #(g_MOVES >> 8 & 255), r0
        shll8 r0
        or #(g_MOVES >> 0 & 255), r0
        mov r0, r3
        mov.l r1, @(0, r3)
        mov.l @(20, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #1, r1
        mov.l @(0, r15), r2
        add #4, r15
        sub r1, r2
        mov r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov.l @(8, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov.l @(12, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov.l @(16, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_move >> 24), r0
        shll8 r0
        or #(f_move >> 16 & 255), r0
        shll8 r0
        or #(f_move >> 8 & 255), r0
        shll8 r0
        or #(f_move >> 0 & 255), r0
        jsr @r0        ! f_move
        nop
        add #16, r15
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
f_hanoi:
        add #-8, r15
        sts pr, r3
        mov.l r3, @(4, r15)
        mov.l r14, @(0, r15)
        mov r15, r14
        mov #0, r1
        mov #(g_MOVES >> 24), r0
        shll8 r0
        or #(g_MOVES >> 16 & 255), r0
        shll8 r0
        or #(g_MOVES >> 8 & 255), r0
        shll8 r0
        or #(g_MOVES >> 0 & 255), r0
        mov r0, r3
        mov.l r1, @(0, r3)
        mov #10, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #1, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #3, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_move >> 24), r0
        shll8 r0
        or #(f_move >> 16 & 255), r0
        shll8 r0
        or #(f_move >> 8 & 255), r0
        shll8 r0
        or #(f_move >> 0 & 255), r0
        jsr @r0        ! f_move
        nop
        add #16, r15
        mov #(s_29 >> 24), r0
        shll8 r0
        or #(s_29 >> 16 & 255), r0
        shll8 r0
        or #(s_29 >> 8 & 255), r0
        shll8 r0
        or #(s_29 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_puts >> 24), r0
        shll8 r0
        or #(f_puts >> 16 & 255), r0
        shll8 r0
        or #(f_puts >> 8 & 255), r0
        shll8 r0
        or #(f_puts >> 0 & 255), r0
        jsr @r0        ! f_puts
        nop
        add #4, r15
        mov #(g_MOVES >> 24), r0
        shll8 r0
        or #(g_MOVES >> 16 & 255), r0
        shll8 r0
        or #(g_MOVES >> 8 & 255), r0
        shll8 r0
        or #(g_MOVES >> 0 & 255), r0
        mov r0, r3
        mov.l @(0, r3), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_putn >> 24), r0
        shll8 r0
        or #(f_putn >> 16 & 255), r0
        shll8 r0
        or #(f_putn >> 8 & 255), r0
        shll8 r0
        or #(f_putn >> 0 & 255), r0
        jsr @r0        ! f_putn
        nop
        add #4, r15
        mov #(s_30 >> 24), r0
        shll8 r0
        or #(s_30 >> 16 & 255), r0
        shll8 r0
        or #(s_30 >> 8 & 255), r0
        shll8 r0
        or #(s_30 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_say >> 24), r0
        shll8 r0
        or #(f_say >> 16 & 255), r0
        shll8 r0
        or #(f_say >> 8 & 255), r0
        shll8 r0
        or #(f_say >> 0 & 255), r0
        jsr @r0        ! f_say
        nop
        add #4, r15
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
f_sort:
        add #-8, r15
        sts pr, r3
        mov.l r3, @(4, r15)
        mov.l r14, @(0, r15)
        mov r15, r14
        add #-28, r15
        mov.l @(8, r14), r1
        mov.b @r1, r1
        extu.b r1, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L187 >> 24), r0
        shll8 r0
        or #(L187 >> 16 & 255), r0
        shll8 r0
        or #(L187 >> 8 & 255), r0
        shll8 r0
        or #(L187 >> 0 & 255), r0
        jmp @r0        ! L187
        nop
        mov #(s_31 >> 24), r0
        shll8 r0
        or #(s_31 >> 16 & 255), r0
        shll8 r0
        or #(s_31 >> 8 & 255), r0
        shll8 r0
        or #(s_31 >> 0 & 255), r0
        mov r0, r1
        mov.l r1, @(8, r14)
L187:
        mov.l @(8, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_length >> 24), r0
        shll8 r0
        or #(f_length >> 16 & 255), r0
        shll8 r0
        or #(f_length >> 8 & 255), r0
        shll8 r0
        or #(f_length >> 0 & 255), r0
        jsr @r0        ! f_length
        nop
        add #4, r15
        mov #-4, r0
        mov.l r1, @(r0, r14)
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #31, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/gt r1, r2
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L189 >> 24), r0
        shll8 r0
        or #(L189 >> 16 & 255), r0
        shll8 r0
        or #(L189 >> 8 & 255), r0
        shll8 r0
        or #(L189 >> 0 & 255), r0
        jmp @r0        ! L189
        nop
        mov #31, r1
        mov #-4, r0
        mov.l r1, @(r0, r14)
L189:
        mov #0, r1
        mov #-8, r0
        mov.l r1, @(r0, r14)
        mov #-4, r0
        mov.l @(r0, r14), r1
        mov #-20, r0
        mov.l r1, @(r0, r14)
L191:
        mov #-8, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-20, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/gt r2, r1
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L193 >> 24), r0
        shll8 r0
        or #(L193 >> 16 & 255), r0
        shll8 r0
        or #(L193 >> 8 & 255), r0
        shll8 r0
        or #(L193 >> 0 & 255), r0
        jmp @r0        ! L193
        nop
        mov #(b_WORK >> 24), r0
        shll8 r0
        or #(b_WORK >> 16 & 255), r0
        shll8 r0
        or #(b_WORK >> 8 & 255), r0
        shll8 r0
        or #(b_WORK >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-8, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov.l @(8, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-8, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.b @r1, r1
        extu.b r1, r1
        mov.l @(0, r15), r2
        add #4, r15
        mov.b r1, @r2
L192:
        mov #-8, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #1, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov #-8, r0
        mov.l r1, @(r0, r14)
        mov #(L191 >> 24), r0
        shll8 r0
        or #(L191 >> 16 & 255), r0
        shll8 r0
        or #(L191 >> 8 & 255), r0
        shll8 r0
        or #(L191 >> 0 & 255), r0
        jmp @r0        ! L191
        nop
L193:
        mov #(b_WORK >> 24), r0
        shll8 r0
        or #(b_WORK >> 16 & 255), r0
        shll8 r0
        or #(b_WORK >> 8 & 255), r0
        shll8 r0
        or #(b_WORK >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-4, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        mov.b r1, @r2
        mov #0, r1
        mov #-8, r0
        mov.l r1, @(r0, r14)
        mov #-4, r0
        mov.l @(r0, r14), r1
        mov #-24, r0
        mov.l r1, @(r0, r14)
L194:
        mov #-8, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-24, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/gt r2, r1
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L196 >> 24), r0
        shll8 r0
        or #(L196 >> 16 & 255), r0
        shll8 r0
        or #(L196 >> 8 & 255), r0
        shll8 r0
        or #(L196 >> 0 & 255), r0
        jmp @r0        ! L196
        nop
        mov #0, r1
        mov #-12, r0
        mov.l r1, @(r0, r14)
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #1, r1
        mov.l @(0, r15), r2
        add #4, r15
        sub r1, r2
        mov r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-8, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        sub r1, r2
        mov r2, r1
        mov #-28, r0
        mov.l r1, @(r0, r14)
L197:
        mov #-12, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-28, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/gt r2, r1
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L199 >> 24), r0
        shll8 r0
        or #(L199 >> 16 & 255), r0
        shll8 r0
        or #(L199 >> 8 & 255), r0
        shll8 r0
        or #(L199 >> 0 & 255), r0
        jmp @r0        ! L199
        nop
        mov #(b_WORK >> 24), r0
        shll8 r0
        or #(b_WORK >> 16 & 255), r0
        shll8 r0
        or #(b_WORK >> 8 & 255), r0
        shll8 r0
        or #(b_WORK >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-12, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.b @r1, r1
        extu.b r1, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(b_WORK >> 24), r0
        shll8 r0
        or #(b_WORK >> 16 & 255), r0
        shll8 r0
        or #(b_WORK >> 8 & 255), r0
        shll8 r0
        or #(b_WORK >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-12, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #1, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.b @r1, r1
        extu.b r1, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/gt r1, r2
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L200 >> 24), r0
        shll8 r0
        or #(L200 >> 16 & 255), r0
        shll8 r0
        or #(L200 >> 8 & 255), r0
        shll8 r0
        or #(L200 >> 0 & 255), r0
        jmp @r0        ! L200
        nop
        mov #(b_WORK >> 24), r0
        shll8 r0
        or #(b_WORK >> 16 & 255), r0
        shll8 r0
        or #(b_WORK >> 8 & 255), r0
        shll8 r0
        or #(b_WORK >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-12, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.b @r1, r1
        extu.b r1, r1
        mov #-16, r0
        mov.l r1, @(r0, r14)
        mov #(b_WORK >> 24), r0
        shll8 r0
        or #(b_WORK >> 16 & 255), r0
        shll8 r0
        or #(b_WORK >> 8 & 255), r0
        shll8 r0
        or #(b_WORK >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-12, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(b_WORK >> 24), r0
        shll8 r0
        or #(b_WORK >> 16 & 255), r0
        shll8 r0
        or #(b_WORK >> 8 & 255), r0
        shll8 r0
        or #(b_WORK >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-12, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #1, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.b @r1, r1
        extu.b r1, r1
        mov.l @(0, r15), r2
        add #4, r15
        mov.b r1, @r2
        mov #(b_WORK >> 24), r0
        shll8 r0
        or #(b_WORK >> 16 & 255), r0
        shll8 r0
        or #(b_WORK >> 8 & 255), r0
        shll8 r0
        or #(b_WORK >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-12, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #1, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-16, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        mov.b r1, @r2
L200:
L198:
        mov #-12, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #1, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov #-12, r0
        mov.l r1, @(r0, r14)
        mov #(L197 >> 24), r0
        shll8 r0
        or #(L197 >> 16 & 255), r0
        shll8 r0
        or #(L197 >> 8 & 255), r0
        shll8 r0
        or #(L197 >> 0 & 255), r0
        jmp @r0        ! L197
        nop
L199:
L195:
        mov #-8, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #1, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov #-8, r0
        mov.l r1, @(r0, r14)
        mov #(L194 >> 24), r0
        shll8 r0
        or #(L194 >> 16 & 255), r0
        shll8 r0
        or #(L194 >> 8 & 255), r0
        shll8 r0
        or #(L194 >> 0 & 255), r0
        jmp @r0        ! L194
        nop
L196:
        mov #(s_32 >> 24), r0
        shll8 r0
        or #(s_32 >> 16 & 255), r0
        shll8 r0
        or #(s_32 >> 8 & 255), r0
        shll8 r0
        or #(s_32 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_puts >> 24), r0
        shll8 r0
        or #(f_puts >> 16 & 255), r0
        shll8 r0
        or #(f_puts >> 8 & 255), r0
        shll8 r0
        or #(f_puts >> 0 & 255), r0
        jsr @r0        ! f_puts
        nop
        add #4, r15
        mov #(b_WORK >> 24), r0
        shll8 r0
        or #(b_WORK >> 16 & 255), r0
        shll8 r0
        or #(b_WORK >> 8 & 255), r0
        shll8 r0
        or #(b_WORK >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_puts >> 24), r0
        shll8 r0
        or #(f_puts >> 16 & 255), r0
        shll8 r0
        or #(f_puts >> 8 & 255), r0
        shll8 r0
        or #(f_puts >> 0 & 255), r0
        jsr @r0        ! f_puts
        nop
        add #4, r15
        mov #(s_33 >> 24), r0
        shll8 r0
        or #(s_33 >> 16 & 255), r0
        shll8 r0
        or #(s_33 >> 8 & 255), r0
        shll8 r0
        or #(s_33 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_say >> 24), r0
        shll8 r0
        or #(f_say >> 16 & 255), r0
        shll8 r0
        or #(f_say >> 8 & 255), r0
        shll8 r0
        or #(f_say >> 0 & 255), r0
        jsr @r0        ! f_say
        nop
        add #4, r15
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
f_bits:
        add #-8, r15
        sts pr, r3
        mov.l r3, @(4, r15)
        mov.l r14, @(0, r15)
        mov r15, r14
        add #-16, r15
        mov #7, r1
        mov #-4, r0
        mov.l r1, @(r0, r14)
        mov #-6, r1
        mov #-8, r0
        mov.l r1, @(r0, r14)
        mov #12, r1
        mov #-12, r0
        mov.l r1, @(r0, r14)
        mov #117, r0
        shll8 r0
        or #0x30, r0
        mov r0, r1
        mov #-16, r0
        mov.l r1, @(r0, r14)
        mov #(s_34 >> 24), r0
        shll8 r0
        or #(s_34 >> 16 & 255), r0
        shll8 r0
        or #(s_34 >> 8 & 255), r0
        shll8 r0
        or #(s_34 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_puts >> 24), r0
        shll8 r0
        or #(f_puts >> 16 & 255), r0
        shll8 r0
        or #(f_puts >> 8 & 255), r0
        shll8 r0
        or #(f_puts >> 0 & 255), r0
        jsr @r0        ! f_puts
        nop
        add #4, r15
        mov #32, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_putn >> 24), r0
        shll8 r0
        or #(f_putn >> 16 & 255), r0
        shll8 r0
        or #(f_putn >> 8 & 255), r0
        shll8 r0
        or #(f_putn >> 0 & 255), r0
        jsr @r0        ! f_putn
        nop
        add #4, r15
        mov #(s_35 >> 24), r0
        shll8 r0
        or #(s_35 >> 16 & 255), r0
        shll8 r0
        or #(s_35 >> 8 & 255), r0
        shll8 r0
        or #(s_35 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_puts >> 24), r0
        shll8 r0
        or #(f_puts >> 16 & 255), r0
        shll8 r0
        or #(f_puts >> 8 & 255), r0
        shll8 r0
        or #(f_puts >> 0 & 255), r0
        jsr @r0        ! f_puts
        nop
        add #4, r15
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-8, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        mul.l r2, r1
        sts macl, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_putn >> 24), r0
        shll8 r0
        or #(f_putn >> 16 & 255), r0
        shll8 r0
        or #(f_putn >> 8 & 255), r0
        shll8 r0
        or #(f_putn >> 0 & 255), r0
        jsr @r0        ! f_putn
        nop
        add #4, r15
        mov #(s_36 >> 24), r0
        shll8 r0
        or #(s_36 >> 16 & 255), r0
        shll8 r0
        or #(s_36 >> 8 & 255), r0
        shll8 r0
        or #(s_36 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_puts >> 24), r0
        shll8 r0
        or #(f_puts >> 16 & 255), r0
        shll8 r0
        or #(f_puts >> 8 & 255), r0
        shll8 r0
        or #(f_puts >> 0 & 255), r0
        jsr @r0        ! f_puts
        nop
        add #4, r15
        mov #1, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-12, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        shad r1, r2
        mov r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_putn >> 24), r0
        shll8 r0
        or #(f_putn >> 16 & 255), r0
        shll8 r0
        or #(f_putn >> 8 & 255), r0
        shll8 r0
        or #(f_putn >> 0 & 255), r0
        jsr @r0        ! f_putn
        nop
        add #4, r15
        mov #(s_37 >> 24), r0
        shll8 r0
        or #(s_37 >> 16 & 255), r0
        shll8 r0
        or #(s_37 >> 8 & 255), r0
        shll8 r0
        or #(s_37 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_puts >> 24), r0
        shll8 r0
        or #(f_puts >> 16 & 255), r0
        shll8 r0
        or #(f_puts >> 8 & 255), r0
        shll8 r0
        or #(f_puts >> 0 & 255), r0
        jsr @r0        ! f_puts
        nop
        add #4, r15
        mov #-16, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-12, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #9, r1
        mov.l @(0, r15), r2
        add #4, r15
        sub r1, r2
        mov r2, r1
        mov.l @(0, r15), r2
        add #4, r15
        neg r1, r1
        shad r1, r2
        mov r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_putn >> 24), r0
        shll8 r0
        or #(f_putn >> 16 & 255), r0
        shll8 r0
        or #(f_putn >> 8 & 255), r0
        shll8 r0
        or #(f_putn >> 0 & 255), r0
        jsr @r0        ! f_putn
        nop
        add #4, r15
        mov #(s_38 >> 24), r0
        shll8 r0
        or #(s_38 >> 16 & 255), r0
        shll8 r0
        or #(s_38 >> 8 & 255), r0
        shll8 r0
        or #(s_38 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_puts >> 24), r0
        shll8 r0
        or #(f_puts >> 16 & 255), r0
        shll8 r0
        or #(f_puts >> 8 & 255), r0
        shll8 r0
        or #(f_puts >> 0 & 255), r0
        jsr @r0        ! f_puts
        nop
        add #4, r15
        mov #-16, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-4, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        add #-8, r15
        mov.l r2, @(4, r15)
        mov.l r1, @(0, r15)
        mov #(f___div >> 24), r0
        shll8 r0
        or #(f___div >> 16 & 255), r0
        shll8 r0
        or #(f___div >> 8 & 255), r0
        shll8 r0
        or #(f___div >> 0 & 255), r0
        jsr @r0        ! f___div
        nop
        add #8, r15
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_putn >> 24), r0
        shll8 r0
        or #(f_putn >> 16 & 255), r0
        shll8 r0
        or #(f_putn >> 8 & 255), r0
        shll8 r0
        or #(f_putn >> 0 & 255), r0
        jsr @r0        ! f_putn
        nop
        add #4, r15
        mov #(s_39 >> 24), r0
        shll8 r0
        or #(s_39 >> 16 & 255), r0
        shll8 r0
        or #(s_39 >> 8 & 255), r0
        shll8 r0
        or #(s_39 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_puts >> 24), r0
        shll8 r0
        or #(f_puts >> 16 & 255), r0
        shll8 r0
        or #(f_puts >> 8 & 255), r0
        shll8 r0
        or #(f_puts >> 0 & 255), r0
        jsr @r0        ! f_puts
        nop
        add #4, r15
        mov #-16, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-4, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        add #-8, r15
        mov.l r2, @(4, r15)
        mov.l r1, @(0, r15)
        mov #(f___mod >> 24), r0
        shll8 r0
        or #(f___mod >> 16 & 255), r0
        shll8 r0
        or #(f___mod >> 8 & 255), r0
        shll8 r0
        or #(f___mod >> 0 & 255), r0
        jsr @r0        ! f___mod
        nop
        add #8, r15
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_putn >> 24), r0
        shll8 r0
        or #(f_putn >> 16 & 255), r0
        shll8 r0
        or #(f_putn >> 8 & 255), r0
        shll8 r0
        or #(f_putn >> 0 & 255), r0
        jsr @r0        ! f_putn
        nop
        add #4, r15
        mov #(s_40 >> 24), r0
        shll8 r0
        or #(s_40 >> 16 & 255), r0
        shll8 r0
        or #(s_40 >> 8 & 255), r0
        shll8 r0
        or #(s_40 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_puts >> 24), r0
        shll8 r0
        or #(f_puts >> 16 & 255), r0
        shll8 r0
        or #(f_puts >> 8 & 255), r0
        shll8 r0
        or #(f_puts >> 0 & 255), r0
        jsr @r0        ! f_puts
        nop
        add #4, r15
        mov #-12, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-4, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        xor r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_putn >> 24), r0
        shll8 r0
        or #(f_putn >> 16 & 255), r0
        shll8 r0
        or #(f_putn >> 8 & 255), r0
        shll8 r0
        or #(f_putn >> 0 & 255), r0
        jsr @r0        ! f_putn
        nop
        add #4, r15
        mov #(s_41 >> 24), r0
        shll8 r0
        or #(s_41 >> 16 & 255), r0
        shll8 r0
        or #(s_41 >> 8 & 255), r0
        shll8 r0
        or #(s_41 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_puts >> 24), r0
        shll8 r0
        or #(f_puts >> 16 & 255), r0
        shll8 r0
        or #(f_puts >> 8 & 255), r0
        shll8 r0
        or #(f_puts >> 0 & 255), r0
        jsr @r0        ! f_puts
        nop
        add #4, r15
        mov #-12, r0
        mov.l @(r0, r14), r1
        not r1, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_putn >> 24), r0
        shll8 r0
        or #(f_putn >> 16 & 255), r0
        shll8 r0
        or #(f_putn >> 8 & 255), r0
        shll8 r0
        or #(f_putn >> 0 & 255), r0
        jsr @r0        ! f_putn
        nop
        add #4, r15
        mov #(s_22 >> 24), r0
        shll8 r0
        or #(s_22 >> 16 & 255), r0
        shll8 r0
        or #(s_22 >> 8 & 255), r0
        shll8 r0
        or #(s_22 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_say >> 24), r0
        shll8 r0
        or #(f_say >> 16 & 255), r0
        shll8 r0
        or #(f_say >> 8 & 255), r0
        shll8 r0
        or #(f_say >> 0 & 255), r0
        jsr @r0        ! f_say
        nop
        add #4, r15
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
f_echo:
        add #-8, r15
        sts pr, r3
        mov.l r3, @(4, r15)
        mov.l r14, @(0, r15)
        mov r15, r14
        mov.l @(8, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_say >> 24), r0
        shll8 r0
        or #(f_say >> 16 & 255), r0
        shll8 r0
        or #(f_say >> 8 & 255), r0
        shll8 r0
        or #(f_say >> 0 & 255), r0
        jsr @r0        ! f_say
        nop
        add #4, r15
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
f_room:
        add #-8, r15
        sts pr, r3
        mov.l r3, @(4, r15)
        mov.l r14, @(0, r15)
        mov r15, r14
        add #-8, r15
        mov #(g_TM_BYTES >> 24), r0
        shll8 r0
        or #(g_TM_BYTES >> 16 & 255), r0
        shll8 r0
        or #(g_TM_BYTES >> 8 & 255), r0
        shll8 r0
        or #(g_TM_BYTES >> 0 & 255), r0
        mov r0, r3
        mov.l @(0, r3), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L202 >> 24), r0
        shll8 r0
        or #(L202 >> 16 & 255), r0
        shll8 r0
        or #(L202 >> 8 & 255), r0
        shll8 r0
        or #(L202 >> 0 & 255), r0
        jmp @r0        ! L202
        nop
        mov #(s_42 >> 24), r0
        shll8 r0
        or #(s_42 >> 16 & 255), r0
        shll8 r0
        or #(s_42 >> 8 & 255), r0
        shll8 r0
        or #(s_42 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_say >> 24), r0
        shll8 r0
        or #(f_say >> 16 & 255), r0
        shll8 r0
        or #(f_say >> 8 & 255), r0
        shll8 r0
        or #(f_say >> 0 & 255), r0
        jsr @r0        ! f_say
        nop
        add #4, r15
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
L202:
        mov #(f_tm_largest >> 24), r0
        shll8 r0
        or #(f_tm_largest >> 16 & 255), r0
        shll8 r0
        or #(f_tm_largest >> 8 & 255), r0
        shll8 r0
        or #(f_tm_largest >> 0 & 255), r0
        jsr @r0        ! f_tm_largest
        nop
        mov #-4, r0
        mov.l r1, @(r0, r14)
        mov #0, r1
        mov #-8, r0
        mov.l r1, @(r0, r14)
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        add #-1, r1
        neg r1, r1
        tst r1, r1
        bf . + 20
        mov #(L204 >> 24), r0
        shll8 r0
        or #(L204 >> 16 & 255), r0
        shll8 r0
        or #(L204 >> 8 & 255), r0
        shll8 r0
        or #(L204 >> 0 & 255), r0
        jmp @r0        ! L204
        nop
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_holds >> 24), r0
        shll8 r0
        or #(f_tm_holds >> 16 & 255), r0
        shll8 r0
        or #(f_tm_holds >> 8 & 255), r0
        shll8 r0
        or #(f_tm_holds >> 0 & 255), r0
        jsr @r0        ! f_tm_holds
        nop
        add #4, r15
        mov #-8, r0
        mov.l r1, @(r0, r14)
        mov #(g_OWNER >> 24), r0
        shll8 r0
        or #(g_OWNER >> 16 & 255), r0
        shll8 r0
        or #(g_OWNER >> 8 & 255), r0
        shll8 r0
        or #(g_OWNER >> 0 & 255), r0
        mov r0, r3
        mov.l @(0, r3), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_may >> 24), r0
        shll8 r0
        or #(f_tm_may >> 16 & 255), r0
        shll8 r0
        or #(f_tm_may >> 8 & 255), r0
        shll8 r0
        or #(f_tm_may >> 0 & 255), r0
        jsr @r0        ! f_tm_may
        nop
        add #4, r15
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-8, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/gt r2, r1
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L206 >> 24), r0
        shll8 r0
        or #(L206 >> 16 & 255), r0
        shll8 r0
        or #(L206 >> 8 & 255), r0
        shll8 r0
        or #(L206 >> 0 & 255), r0
        jmp @r0        ! L206
        nop
        mov #(g_OWNER >> 24), r0
        shll8 r0
        or #(g_OWNER >> 16 & 255), r0
        shll8 r0
        or #(g_OWNER >> 8 & 255), r0
        shll8 r0
        or #(g_OWNER >> 0 & 255), r0
        mov r0, r3
        mov.l @(0, r3), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_may >> 24), r0
        shll8 r0
        or #(f_tm_may >> 16 & 255), r0
        shll8 r0
        or #(f_tm_may >> 8 & 255), r0
        shll8 r0
        or #(f_tm_may >> 0 & 255), r0
        jsr @r0        ! f_tm_may
        nop
        add #4, r15
        mov #-8, r0
        mov.l r1, @(r0, r14)
L206:
L204:
        mov #-8, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #64, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/gt r2, r1
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L208 >> 24), r0
        shll8 r0
        or #(L208 >> 16 & 255), r0
        shll8 r0
        or #(L208 >> 8 & 255), r0
        shll8 r0
        or #(L208 >> 0 & 255), r0
        jmp @r0        ! L208
        nop
        mov #(s_43 >> 24), r0
        shll8 r0
        or #(s_43 >> 16 & 255), r0
        shll8 r0
        or #(s_43 >> 8 & 255), r0
        shll8 r0
        or #(s_43 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_say >> 24), r0
        shll8 r0
        or #(f_say >> 16 & 255), r0
        shll8 r0
        or #(f_say >> 8 & 255), r0
        shll8 r0
        or #(f_say >> 0 & 255), r0
        jsr @r0        ! f_say
        nop
        add #4, r15
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
L208:
        mov #(s_44 >> 24), r0
        shll8 r0
        or #(s_44 >> 16 & 255), r0
        shll8 r0
        or #(s_44 >> 8 & 255), r0
        shll8 r0
        or #(s_44 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_puts >> 24), r0
        shll8 r0
        or #(f_puts >> 16 & 255), r0
        shll8 r0
        or #(f_puts >> 8 & 255), r0
        shll8 r0
        or #(f_puts >> 0 & 255), r0
        jsr @r0        ! f_puts
        nop
        add #4, r15
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_inside >> 24), r0
        shll8 r0
        or #(f_tm_inside >> 16 & 255), r0
        shll8 r0
        or #(f_tm_inside >> 8 & 255), r0
        shll8 r0
        or #(f_tm_inside >> 0 & 255), r0
        jsr @r0        ! f_tm_inside
        nop
        add #4, r15
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_putn >> 24), r0
        shll8 r0
        or #(f_putn >> 16 & 255), r0
        shll8 r0
        or #(f_putn >> 8 & 255), r0
        shll8 r0
        or #(f_putn >> 0 & 255), r0
        jsr @r0        ! f_putn
        nop
        add #4, r15
        mov #(s_45 >> 24), r0
        shll8 r0
        or #(s_45 >> 16 & 255), r0
        shll8 r0
        or #(s_45 >> 8 & 255), r0
        shll8 r0
        or #(s_45 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_puts >> 24), r0
        shll8 r0
        or #(f_puts >> 16 & 255), r0
        shll8 r0
        or #(f_puts >> 8 & 255), r0
        shll8 r0
        or #(f_puts >> 0 & 255), r0
        jsr @r0        ! f_puts
        nop
        add #4, r15
        mov #-8, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_putn >> 24), r0
        shll8 r0
        or #(f_putn >> 16 & 255), r0
        shll8 r0
        or #(f_putn >> 8 & 255), r0
        shll8 r0
        or #(f_putn >> 0 & 255), r0
        jsr @r0        ! f_putn
        nop
        add #4, r15
        mov #(s_46 >> 24), r0
        shll8 r0
        or #(s_46 >> 16 & 255), r0
        shll8 r0
        or #(s_46 >> 8 & 255), r0
        shll8 r0
        or #(s_46 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_say >> 24), r0
        shll8 r0
        or #(f_say >> 16 & 255), r0
        shll8 r0
        or #(f_say >> 8 & 255), r0
        shll8 r0
        or #(f_say >> 0 & 255), r0
        jsr @r0        ! f_say
        nop
        add #4, r15
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
f_hexin:
        add #-8, r15
        sts pr, r3
        mov.l r3, @(4, r15)
        mov.l r14, @(0, r15)
        mov r15, r14
        add #-16, r15
        mov #0, r1
        mov #-4, r0
        mov.l r1, @(r0, r14)
        mov #0, r1
        mov #-8, r0
        mov.l r1, @(r0, r14)
L210:
        mov #-8, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #2, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/gt r2, r1
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L211 >> 24), r0
        shll8 r0
        or #(L211 >> 16 & 255), r0
        shll8 r0
        or #(L211 >> 8 & 255), r0
        shll8 r0
        or #(L211 >> 0 & 255), r0
        jmp @r0        ! L211
        nop
        mov #(f___getc >> 24), r0
        shll8 r0
        or #(f___getc >> 16 & 255), r0
        shll8 r0
        or #(f___getc >> 8 & 255), r0
        shll8 r0
        or #(f___getc >> 0 & 255), r0
        jsr @r0        ! f___getc
        nop
        mov #-12, r0
        mov.l r1, @(r0, r14)
        mov #-12, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/gt r2, r1
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L212 >> 24), r0
        shll8 r0
        or #(L212 >> 16 & 255), r0
        shll8 r0
        or #(L212 >> 8 & 255), r0
        shll8 r0
        or #(L212 >> 0 & 255), r0
        jmp @r0        ! L212
        nop
        mov #(L210 >> 24), r0
        shll8 r0
        or #(L210 >> 16 & 255), r0
        shll8 r0
        or #(L210 >> 8 & 255), r0
        shll8 r0
        or #(L210 >> 0 & 255), r0
        jmp @r0        ! L210
        nop
L212:
        mov #-1, r1
        mov #-16, r0
        mov.l r1, @(r0, r14)
        mov #-12, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #48, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/ge r1, r2
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L216 >> 24), r0
        shll8 r0
        or #(L216 >> 16 & 255), r0
        shll8 r0
        or #(L216 >> 8 & 255), r0
        shll8 r0
        or #(L216 >> 0 & 255), r0
        jmp @r0        ! L216
        nop
        mov #-12, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #57, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/ge r2, r1
        movt r1
L216:
        tst r1, r1
        bf . + 20
        mov #(L214 >> 24), r0
        shll8 r0
        or #(L214 >> 16 & 255), r0
        shll8 r0
        or #(L214 >> 8 & 255), r0
        shll8 r0
        or #(L214 >> 0 & 255), r0
        jmp @r0        ! L214
        nop
        mov #-12, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #48, r1
        mov.l @(0, r15), r2
        add #4, r15
        sub r1, r2
        mov r2, r1
        mov #-16, r0
        mov.l r1, @(r0, r14)
        mov #(L215 >> 24), r0
        shll8 r0
        or #(L215 >> 16 & 255), r0
        shll8 r0
        or #(L215 >> 8 & 255), r0
        shll8 r0
        or #(L215 >> 0 & 255), r0
        jmp @r0        ! L215
        nop
L214:
        mov #-12, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #97, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/ge r1, r2
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L219 >> 24), r0
        shll8 r0
        or #(L219 >> 16 & 255), r0
        shll8 r0
        or #(L219 >> 8 & 255), r0
        shll8 r0
        or #(L219 >> 0 & 255), r0
        jmp @r0        ! L219
        nop
        mov #-12, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #102, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/ge r2, r1
        movt r1
L219:
        tst r1, r1
        bf . + 20
        mov #(L217 >> 24), r0
        shll8 r0
        or #(L217 >> 16 & 255), r0
        shll8 r0
        or #(L217 >> 8 & 255), r0
        shll8 r0
        or #(L217 >> 0 & 255), r0
        jmp @r0        ! L217
        nop
        mov #-12, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #87, r1
        mov.l @(0, r15), r2
        add #4, r15
        sub r1, r2
        mov r2, r1
        mov #-16, r0
        mov.l r1, @(r0, r14)
        mov #(L218 >> 24), r0
        shll8 r0
        or #(L218 >> 16 & 255), r0
        shll8 r0
        or #(L218 >> 8 & 255), r0
        shll8 r0
        or #(L218 >> 0 & 255), r0
        jmp @r0        ! L218
        nop
L217:
        mov #-12, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #65, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/ge r1, r2
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L222 >> 24), r0
        shll8 r0
        or #(L222 >> 16 & 255), r0
        shll8 r0
        or #(L222 >> 8 & 255), r0
        shll8 r0
        or #(L222 >> 0 & 255), r0
        jmp @r0        ! L222
        nop
        mov #-12, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #70, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/ge r2, r1
        movt r1
L222:
        tst r1, r1
        bf . + 20
        mov #(L220 >> 24), r0
        shll8 r0
        or #(L220 >> 16 & 255), r0
        shll8 r0
        or #(L220 >> 8 & 255), r0
        shll8 r0
        or #(L220 >> 0 & 255), r0
        jmp @r0        ! L220
        nop
        mov #-12, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #55, r1
        mov.l @(0, r15), r2
        add #4, r15
        sub r1, r2
        mov r2, r1
        mov #-16, r0
        mov.l r1, @(r0, r14)
        mov #(L221 >> 24), r0
        shll8 r0
        or #(L221 >> 16 & 255), r0
        shll8 r0
        or #(L221 >> 8 & 255), r0
        shll8 r0
        or #(L221 >> 0 & 255), r0
        jmp @r0        ! L221
        nop
L220:
        mov #-12, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #46, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L223 >> 24), r0
        shll8 r0
        or #(L223 >> 16 & 255), r0
        shll8 r0
        or #(L223 >> 8 & 255), r0
        shll8 r0
        or #(L223 >> 0 & 255), r0
        jmp @r0        ! L223
        nop
        mov #-1, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
L223:
L221:
L218:
L215:
        mov #-16, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/ge r1, r2
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L225 >> 24), r0
        shll8 r0
        or #(L225 >> 16 & 255), r0
        shll8 r0
        or #(L225 >> 8 & 255), r0
        shll8 r0
        or #(L225 >> 0 & 255), r0
        jmp @r0        ! L225
        nop
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #16, r1
        mov.l @(0, r15), r2
        add #4, r15
        mul.l r2, r1
        sts macl, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-16, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov #-4, r0
        mov.l r1, @(r0, r14)
        mov #-8, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #1, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov #-8, r0
        mov.l r1, @(r0, r14)
L225:
        mov #(L210 >> 24), r0
        shll8 r0
        or #(L210 >> 16 & 255), r0
        shll8 r0
        or #(L210 >> 8 & 255), r0
        shll8 r0
        or #(L210 >> 0 & 255), r0
        jmp @r0        ! L210
        nop
L211:
        mov #-4, r0
        mov.l @(r0, r14), r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
f_load:
        add #-8, r15
        sts pr, r3
        mov.l r3, @(4, r15)
        mov.l r14, @(0, r15)
        mov r15, r14
        add #-36, r15
        mov #(g_TM_BYTES >> 24), r0
        shll8 r0
        or #(g_TM_BYTES >> 16 & 255), r0
        shll8 r0
        or #(g_TM_BYTES >> 8 & 255), r0
        shll8 r0
        or #(g_TM_BYTES >> 0 & 255), r0
        mov r0, r3
        mov.l @(0, r3), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L227 >> 24), r0
        shll8 r0
        or #(L227 >> 16 & 255), r0
        shll8 r0
        or #(L227 >> 8 & 255), r0
        shll8 r0
        or #(L227 >> 0 & 255), r0
        jmp @r0        ! L227
        nop
        mov #(f_room >> 24), r0
        shll8 r0
        or #(f_room >> 16 & 255), r0
        shll8 r0
        or #(f_room >> 8 & 255), r0
        shll8 r0
        or #(f_room >> 0 & 255), r0
        jsr @r0        ! f_room
        nop
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
L227:
        mov #40, r1
        mov #-4, r0
        mov.l r1, @(r0, r14)
        mov #(s_47 >> 24), r0
        shll8 r0
        or #(s_47 >> 16 & 255), r0
        shll8 r0
        or #(s_47 >> 8 & 255), r0
        shll8 r0
        or #(s_47 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_say >> 24), r0
        shll8 r0
        or #(f_say >> 16 & 255), r0
        shll8 r0
        or #(f_say >> 8 & 255), r0
        shll8 r0
        or #(f_say >> 0 & 255), r0
        jsr @r0        ! f_say
        nop
        add #4, r15
        mov #0, r1
        mov #-8, r0
        mov.l r1, @(r0, r14)
L229:
        mov #-8, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-4, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/gt r2, r1
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L230 >> 24), r0
        shll8 r0
        or #(L230 >> 16 & 255), r0
        shll8 r0
        or #(L230 >> 8 & 255), r0
        shll8 r0
        or #(L230 >> 0 & 255), r0
        jmp @r0        ! L230
        nop
        mov #(f_hexin >> 24), r0
        shll8 r0
        or #(f_hexin >> 16 & 255), r0
        shll8 r0
        or #(f_hexin >> 8 & 255), r0
        shll8 r0
        or #(f_hexin >> 0 & 255), r0
        jsr @r0        ! f_hexin
        nop
        mov #-28, r0
        mov.l r1, @(r0, r14)
        mov #-28, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/gt r2, r1
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L231 >> 24), r0
        shll8 r0
        or #(L231 >> 16 & 255), r0
        shll8 r0
        or #(L231 >> 8 & 255), r0
        shll8 r0
        or #(L231 >> 0 & 255), r0
        jmp @r0        ! L231
        nop
        mov #(s_48 >> 24), r0
        shll8 r0
        or #(s_48 >> 16 & 255), r0
        shll8 r0
        or #(s_48 >> 8 & 255), r0
        shll8 r0
        or #(s_48 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_say >> 24), r0
        shll8 r0
        or #(f_say >> 16 & 255), r0
        shll8 r0
        or #(f_say >> 8 & 255), r0
        shll8 r0
        or #(f_say >> 0 & 255), r0
        jsr @r0        ! f_say
        nop
        add #4, r15
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
L231:
        mov #(b_HEADBUF >> 24), r0
        shll8 r0
        or #(b_HEADBUF >> 16 & 255), r0
        shll8 r0
        or #(b_HEADBUF >> 8 & 255), r0
        shll8 r0
        or #(b_HEADBUF >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-8, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-28, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        mov.b r1, @r2
        mov #-8, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #1, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov #-8, r0
        mov.l r1, @(r0, r14)
        mov #(L229 >> 24), r0
        shll8 r0
        or #(L229 >> 16 & 255), r0
        shll8 r0
        or #(L229 >> 8 & 255), r0
        shll8 r0
        or #(L229 >> 0 & 255), r0
        jmp @r0        ! L229
        nop
L230:
        mov #(b_HEADBUF >> 24), r0
        shll8 r0
        or #(b_HEADBUF >> 16 & 255), r0
        shll8 r0
        or #(b_HEADBUF >> 8 & 255), r0
        shll8 r0
        or #(b_HEADBUF >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #8, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #4, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.l @(0, r1), r1
        mov #-12, r0
        mov.l r1, @(r0, r14)
        mov #(b_HEADBUF >> 24), r0
        shll8 r0
        or #(b_HEADBUF >> 16 & 255), r0
        shll8 r0
        or #(b_HEADBUF >> 8 & 255), r0
        shll8 r0
        or #(b_HEADBUF >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #8, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #8, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.l @(0, r1), r1
        mov #-16, r0
        mov.l r1, @(r0, r14)
        mov #(b_HEADBUF >> 24), r0
        shll8 r0
        or #(b_HEADBUF >> 16 & 255), r0
        shll8 r0
        or #(b_HEADBUF >> 8 & 255), r0
        shll8 r0
        or #(b_HEADBUF >> 0 & 255), r0
        mov r0, r1
        mov.b @r1, r1
        extu.b r1, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #79, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L233 >> 24), r0
        shll8 r0
        or #(L233 >> 16 & 255), r0
        shll8 r0
        or #(L233 >> 8 & 255), r0
        shll8 r0
        or #(L233 >> 0 & 255), r0
        jmp @r0        ! L233
        nop
        mov #(b_HEADBUF >> 24), r0
        shll8 r0
        or #(b_HEADBUF >> 16 & 255), r0
        shll8 r0
        or #(b_HEADBUF >> 8 & 255), r0
        shll8 r0
        or #(b_HEADBUF >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #1, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.b @r1, r1
        extu.b r1, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #77, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L233 >> 24), r0
        shll8 r0
        or #(L233 >> 16 & 255), r0
        shll8 r0
        or #(L233 >> 8 & 255), r0
        shll8 r0
        or #(L233 >> 0 & 255), r0
        jmp @r0        ! L233
        nop
        mov #(b_HEADBUF >> 24), r0
        shll8 r0
        or #(b_HEADBUF >> 16 & 255), r0
        shll8 r0
        or #(b_HEADBUF >> 8 & 255), r0
        shll8 r0
        or #(b_HEADBUF >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #2, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.b @r1, r1
        extu.b r1, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #83, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L233 >> 24), r0
        shll8 r0
        or #(L233 >> 16 & 255), r0
        shll8 r0
        or #(L233 >> 8 & 255), r0
        shll8 r0
        or #(L233 >> 0 & 255), r0
        jmp @r0        ! L233
        nop
        mov #(b_HEADBUF >> 24), r0
        shll8 r0
        or #(b_HEADBUF >> 16 & 255), r0
        shll8 r0
        or #(b_HEADBUF >> 8 & 255), r0
        shll8 r0
        or #(b_HEADBUF >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #3, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.b @r1, r1
        extu.b r1, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #65, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
L233:
        mov #-20, r0
        mov.l r1, @(r0, r14)
        mov #-20, r0
        mov.l @(r0, r14), r1
        tst r1, r1
        bf . + 20
        mov #(L234 >> 24), r0
        shll8 r0
        or #(L234 >> 16 & 255), r0
        shll8 r0
        or #(L234 >> 8 & 255), r0
        shll8 r0
        or #(L234 >> 0 & 255), r0
        jmp @r0        ! L234
        nop
        mov #(b_HEADBUF >> 24), r0
        shll8 r0
        or #(b_HEADBUF >> 16 & 255), r0
        shll8 r0
        or #(b_HEADBUF >> 8 & 255), r0
        shll8 r0
        or #(b_HEADBUF >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #4, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.b @r1, r1
        extu.b r1, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #4, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L234 >> 24), r0
        shll8 r0
        or #(L234 >> 16 & 255), r0
        shll8 r0
        or #(L234 >> 8 & 255), r0
        shll8 r0
        or #(L234 >> 0 & 255), r0
        jmp @r0        ! L234
        nop
        mov #-12, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-4, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/ge r1, r2
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L234 >> 24), r0
        shll8 r0
        or #(L234 >> 16 & 255), r0
        shll8 r0
        or #(L234 >> 8 & 255), r0
        shll8 r0
        or #(L234 >> 0 & 255), r0
        jmp @r0        ! L234
        nop
        mov #-16, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-12, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/ge r1, r2
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L234 >> 24), r0
        shll8 r0
        or #(L234 >> 16 & 255), r0
        shll8 r0
        or #(L234 >> 8 & 255), r0
        shll8 r0
        or #(L234 >> 0 & 255), r0
        jmp @r0        ! L234
        nop
        mov #(g_COUNT >> 24), r0
        shll8 r0
        or #(g_COUNT >> 16 & 255), r0
        shll8 r0
        or #(g_COUNT >> 8 & 255), r0
        shll8 r0
        or #(g_COUNT >> 0 & 255), r0
        mov r0, r3
        mov.l @(0, r3), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #16, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/gt r2, r1
        movt r1
L234:
        mov #-20, r0
        mov.l r1, @(r0, r14)
        mov #0, r1
        mov #-24, r0
        mov.l r1, @(r0, r14)
        mov #-20, r0
        mov.l @(r0, r14), r1
        tst r1, r1
        bf . + 20
        mov #(L235 >> 24), r0
        shll8 r0
        or #(L235 >> 16 & 255), r0
        shll8 r0
        or #(L235 >> 8 & 255), r0
        shll8 r0
        or #(L235 >> 0 & 255), r0
        jmp @r0        ! L235
        nop
        mov #(g_OWNER >> 24), r0
        shll8 r0
        or #(g_OWNER >> 16 & 255), r0
        shll8 r0
        or #(g_OWNER >> 8 & 255), r0
        shll8 r0
        or #(g_OWNER >> 0 & 255), r0
        mov r0, r3
        mov.l @(0, r3), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-16, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #1, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #4, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(b_HEADBUF >> 24), r0
        shll8 r0
        or #(b_HEADBUF >> 16 & 255), r0
        shll8 r0
        or #(b_HEADBUF >> 8 & 255), r0
        shll8 r0
        or #(b_HEADBUF >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #8, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.l @(0, r1), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_give >> 24), r0
        shll8 r0
        or #(f_tm_give >> 16 & 255), r0
        shll8 r0
        or #(f_tm_give >> 8 & 255), r0
        shll8 r0
        or #(f_tm_give >> 0 & 255), r0
        jsr @r0        ! f_tm_give
        nop
        add #20, r15
        mov #-24, r0
        mov.l r1, @(r0, r14)
L235:
        mov #-24, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        add #-1, r1
        neg r1, r1
        tst r1, r1
        bf . + 20
        mov #(L237 >> 24), r0
        shll8 r0
        or #(L237 >> 16 & 255), r0
        shll8 r0
        or #(L237 >> 8 & 255), r0
        shll8 r0
        or #(L237 >> 0 & 255), r0
        jmp @r0        ! L237
        nop
        mov #0, r1
        mov #-32, r0
        mov.l r1, @(r0, r14)
        mov #-4, r0
        mov.l @(r0, r14), r1
        mov #-36, r0
        mov.l r1, @(r0, r14)
L239:
        mov #-32, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-36, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/gt r2, r1
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L241 >> 24), r0
        shll8 r0
        or #(L241 >> 16 & 255), r0
        shll8 r0
        or #(L241 >> 8 & 255), r0
        shll8 r0
        or #(L241 >> 0 & 255), r0
        jmp @r0        ! L241
        nop
        mov #-24, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-32, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(b_HEADBUF >> 24), r0
        shll8 r0
        or #(b_HEADBUF >> 16 & 255), r0
        shll8 r0
        or #(b_HEADBUF >> 8 & 255), r0
        shll8 r0
        or #(b_HEADBUF >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-32, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.b @r1, r1
        extu.b r1, r1
        mov.l @(0, r15), r2
        add #4, r15
        mov.b r1, @r2
L240:
        mov #-32, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #1, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov #-32, r0
        mov.l r1, @(r0, r14)
        mov #(L239 >> 24), r0
        shll8 r0
        or #(L239 >> 16 & 255), r0
        shll8 r0
        or #(L239 >> 8 & 255), r0
        shll8 r0
        or #(L239 >> 0 & 255), r0
        jmp @r0        ! L239
        nop
L241:
L237:
L242:
        mov #(f_hexin >> 24), r0
        shll8 r0
        or #(f_hexin >> 16 & 255), r0
        shll8 r0
        or #(f_hexin >> 8 & 255), r0
        shll8 r0
        or #(f_hexin >> 0 & 255), r0
        jsr @r0        ! f_hexin
        nop
        mov #-28, r0
        mov.l r1, @(r0, r14)
        mov #-28, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/gt r2, r1
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L244 >> 24), r0
        shll8 r0
        or #(L244 >> 16 & 255), r0
        shll8 r0
        or #(L244 >> 8 & 255), r0
        shll8 r0
        or #(L244 >> 0 & 255), r0
        jmp @r0        ! L244
        nop
        mov #(L243 >> 24), r0
        shll8 r0
        or #(L243 >> 16 & 255), r0
        shll8 r0
        or #(L243 >> 8 & 255), r0
        shll8 r0
        or #(L243 >> 0 & 255), r0
        jmp @r0        ! L243
        nop
L244:
        mov #-24, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        add #-1, r1
        neg r1, r1
        tst r1, r1
        bf . + 20
        mov #(L248 >> 24), r0
        shll8 r0
        or #(L248 >> 16 & 255), r0
        shll8 r0
        or #(L248 >> 8 & 255), r0
        shll8 r0
        or #(L248 >> 0 & 255), r0
        jmp @r0        ! L248
        nop
        mov #-8, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-12, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/gt r2, r1
        movt r1
L248:
        tst r1, r1
        bf . + 20
        mov #(L246 >> 24), r0
        shll8 r0
        or #(L246 >> 16 & 255), r0
        shll8 r0
        or #(L246 >> 8 & 255), r0
        shll8 r0
        or #(L246 >> 0 & 255), r0
        jmp @r0        ! L246
        nop
        mov #-24, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-8, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-28, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        mov.b r1, @r2
L246:
        mov #-8, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #1, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov #-8, r0
        mov.l r1, @(r0, r14)
        mov #(L242 >> 24), r0
        shll8 r0
        or #(L242 >> 16 & 255), r0
        shll8 r0
        or #(L242 >> 8 & 255), r0
        shll8 r0
        or #(L242 >> 0 & 255), r0
        jmp @r0        ! L242
        nop
L243:
        mov #-24, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        tst r1, r1
        bt . + 20
        mov #(L251 >> 24), r0
        shll8 r0
        or #(L251 >> 16 & 255), r0
        shll8 r0
        or #(L251 >> 8 & 255), r0
        shll8 r0
        or #(L251 >> 0 & 255), r0
        jmp @r0        ! L251
        nop
        mov #-8, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-12, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        add #-1, r1
        neg r1, r1
L251:
        tst r1, r1
        bf . + 20
        mov #(L249 >> 24), r0
        shll8 r0
        or #(L249 >> 16 & 255), r0
        shll8 r0
        or #(L249 >> 8 & 255), r0
        shll8 r0
        or #(L249 >> 0 & 255), r0
        jmp @r0        ! L249
        nop
        mov #-24, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        add #-1, r1
        neg r1, r1
        tst r1, r1
        bf . + 20
        mov #(L252 >> 24), r0
        shll8 r0
        or #(L252 >> 16 & 255), r0
        shll8 r0
        or #(L252 >> 8 & 255), r0
        shll8 r0
        or #(L252 >> 0 & 255), r0
        jmp @r0        ! L252
        nop
        mov #-24, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_take >> 24), r0
        shll8 r0
        or #(f_tm_take >> 16 & 255), r0
        shll8 r0
        or #(f_tm_take >> 8 & 255), r0
        shll8 r0
        or #(f_tm_take >> 0 & 255), r0
        jsr @r0        ! f_tm_take
        nop
        add #4, r15
L252:
        mov #(s_49 >> 24), r0
        shll8 r0
        or #(s_49 >> 16 & 255), r0
        shll8 r0
        or #(s_49 >> 8 & 255), r0
        shll8 r0
        or #(s_49 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_say >> 24), r0
        shll8 r0
        or #(f_say >> 16 & 255), r0
        shll8 r0
        or #(f_say >> 8 & 255), r0
        shll8 r0
        or #(f_say >> 0 & 255), r0
        jsr @r0        ! f_say
        nop
        add #4, r15
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
L249:
        mov #-24, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_lock >> 24), r0
        shll8 r0
        or #(f_tm_lock >> 16 & 255), r0
        shll8 r0
        or #(f_tm_lock >> 8 & 255), r0
        shll8 r0
        or #(f_tm_lock >> 0 & 255), r0
        jsr @r0        ! f_tm_lock
        nop
        add #4, r15
        mov #-24, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #8, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #16, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.l @(0, r1), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-24, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #8, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #20, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.l @(0, r1), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-24, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #8, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #24, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.l @(0, r1), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-24, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #8, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #28, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.l @(0, r1), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-24, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #8, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #12, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.l @(0, r1), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_put >> 24), r0
        shll8 r0
        or #(f_put >> 16 & 255), r0
        shll8 r0
        or #(f_put >> 8 & 255), r0
        shll8 r0
        or #(f_put >> 0 & 255), r0
        jsr @r0        ! f_put
        nop
        add #20, r15
        mov #(g_OWNER >> 24), r0
        shll8 r0
        or #(g_OWNER >> 16 & 255), r0
        shll8 r0
        or #(g_OWNER >> 8 & 255), r0
        shll8 r0
        or #(g_OWNER >> 0 & 255), r0
        mov r0, r3
        mov.l @(0, r3), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #1, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov #(g_OWNER >> 24), r0
        shll8 r0
        or #(g_OWNER >> 16 & 255), r0
        shll8 r0
        or #(g_OWNER >> 8 & 255), r0
        shll8 r0
        or #(g_OWNER >> 0 & 255), r0
        mov r0, r3
        mov.l r1, @(0, r3)
        mov #(s_50 >> 24), r0
        shll8 r0
        or #(s_50 >> 16 & 255), r0
        shll8 r0
        or #(s_50 >> 8 & 255), r0
        shll8 r0
        or #(s_50 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_puts >> 24), r0
        shll8 r0
        or #(f_puts >> 16 & 255), r0
        shll8 r0
        or #(f_puts >> 8 & 255), r0
        shll8 r0
        or #(f_puts >> 0 & 255), r0
        jsr @r0        ! f_puts
        nop
        add #4, r15
        mov #-24, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #8, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #16, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.l @(0, r1), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_puts >> 24), r0
        shll8 r0
        or #(f_puts >> 16 & 255), r0
        shll8 r0
        or #(f_puts >> 8 & 255), r0
        shll8 r0
        or #(f_puts >> 0 & 255), r0
        jsr @r0        ! f_puts
        nop
        add #4, r15
        mov #(s_51 >> 24), r0
        shll8 r0
        or #(s_51 >> 16 & 255), r0
        shll8 r0
        or #(s_51 >> 8 & 255), r0
        shll8 r0
        or #(s_51 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_puts >> 24), r0
        shll8 r0
        or #(f_puts >> 16 & 255), r0
        shll8 r0
        or #(f_puts >> 8 & 255), r0
        shll8 r0
        or #(f_puts >> 0 & 255), r0
        jsr @r0        ! f_puts
        nop
        add #4, r15
        mov #-12, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_putn >> 24), r0
        shll8 r0
        or #(f_putn >> 16 & 255), r0
        shll8 r0
        or #(f_putn >> 8 & 255), r0
        shll8 r0
        or #(f_putn >> 0 & 255), r0
        jsr @r0        ! f_putn
        nop
        add #4, r15
        mov #(s_52 >> 24), r0
        shll8 r0
        or #(s_52 >> 16 & 255), r0
        shll8 r0
        or #(s_52 >> 8 & 255), r0
        shll8 r0
        or #(s_52 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_say >> 24), r0
        shll8 r0
        or #(f_say >> 16 & 255), r0
        shll8 r0
        or #(f_say >> 8 & 255), r0
        shll8 r0
        or #(f_say >> 0 & 255), r0
        jsr @r0        ! f_say
        nop
        add #4, r15
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
f_drop:
        add #-8, r15
        sts pr, r3
        mov.l r3, @(4, r15)
        mov.l r14, @(0, r15)
        mov r15, r14
        add #-20, r15
        mov.l @(8, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_find >> 24), r0
        shll8 r0
        or #(f_find >> 16 & 255), r0
        shll8 r0
        or #(f_find >> 8 & 255), r0
        shll8 r0
        or #(f_find >> 0 & 255), r0
        jsr @r0        ! f_find
        nop
        add #4, r15
        mov #-4, r0
        mov.l r1, @(r0, r14)
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L254 >> 24), r0
        shll8 r0
        or #(L254 >> 16 & 255), r0
        shll8 r0
        or #(L254 >> 8 & 255), r0
        shll8 r0
        or #(L254 >> 0 & 255), r0
        jmp @r0        ! L254
        nop
        mov #(s_53 >> 24), r0
        shll8 r0
        or #(s_53 >> 16 & 255), r0
        shll8 r0
        or #(s_53 >> 8 & 255), r0
        shll8 r0
        or #(s_53 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_say >> 24), r0
        shll8 r0
        or #(f_say >> 16 & 255), r0
        shll8 r0
        or #(f_say >> 8 & 255), r0
        shll8 r0
        or #(f_say >> 0 & 255), r0
        jsr @r0        ! f_say
        nop
        add #4, r15
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
L254:
        mov #0, r1
        mov #-8, r0
        mov.l r1, @(r0, r14)
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #16, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.l @(0, r1), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        add #-1, r1
        neg r1, r1
        tst r1, r1
        bf . + 20
        mov #(L256 >> 24), r0
        shll8 r0
        or #(L256 >> 16 & 255), r0
        shll8 r0
        or #(L256 >> 8 & 255), r0
        shll8 r0
        or #(L256 >> 0 & 255), r0
        jmp @r0        ! L256
        nop
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #16, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.l @(0, r1), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_whose >> 24), r0
        shll8 r0
        or #(f_tm_whose >> 16 & 255), r0
        shll8 r0
        or #(f_tm_whose >> 8 & 255), r0
        shll8 r0
        or #(f_tm_whose >> 0 & 255), r0
        jsr @r0        ! f_tm_whose
        nop
        add #4, r15
        mov #-8, r0
        mov.l r1, @(r0, r14)
L256:
        mov #-8, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #2, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/gt r2, r1
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L258 >> 24), r0
        shll8 r0
        or #(L258 >> 16 & 255), r0
        shll8 r0
        or #(L258 >> 8 & 255), r0
        shll8 r0
        or #(L258 >> 0 & 255), r0
        jmp @r0        ! L258
        nop
        mov #(s_54 >> 24), r0
        shll8 r0
        or #(s_54 >> 16 & 255), r0
        shll8 r0
        or #(s_54 >> 8 & 255), r0
        shll8 r0
        or #(s_54 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_say >> 24), r0
        shll8 r0
        or #(f_say >> 16 & 255), r0
        shll8 r0
        or #(f_say >> 8 & 255), r0
        shll8 r0
        or #(f_say >> 0 & 255), r0
        jsr @r0        ! f_say
        nop
        add #4, r15
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
L258:
        mov #-8, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_leave >> 24), r0
        shll8 r0
        or #(f_tm_leave >> 16 & 255), r0
        shll8 r0
        or #(f_tm_leave >> 8 & 255), r0
        shll8 r0
        or #(f_tm_leave >> 0 & 255), r0
        jsr @r0        ! f_tm_leave
        nop
        add #4, r15
        mov #(b_CAB >> 24), r0
        shll8 r0
        or #(b_CAB >> 16 & 255), r0
        shll8 r0
        or #(b_CAB >> 8 & 255), r0
        shll8 r0
        or #(b_CAB >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(g_COUNT >> 24), r0
        shll8 r0
        or #(g_COUNT >> 16 & 255), r0
        shll8 r0
        or #(g_COUNT >> 8 & 255), r0
        shll8 r0
        or #(g_COUNT >> 0 & 255), r0
        mov r0, r3
        mov.l @(0, r3), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #1, r1
        mov.l @(0, r15), r2
        add #4, r15
        sub r1, r2
        mov r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #5, r1
        mov.l @(0, r15), r2
        add #4, r15
        mul.l r2, r1
        sts macl, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #4, r1
        mov.l @(0, r15), r2
        add #4, r15
        mul.l r2, r1
        sts macl, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov #-12, r0
        mov.l r1, @(r0, r14)
L260:
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-12, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        add #-1, r1
        neg r1, r1
        tst r1, r1
        bf . + 20
        mov #(L261 >> 24), r0
        shll8 r0
        or #(L261 >> 16 & 255), r0
        shll8 r0
        or #(L261 >> 8 & 255), r0
        shll8 r0
        or #(L261 >> 0 & 255), r0
        jmp @r0        ! L261
        nop
        mov #0, r1
        mov #-16, r0
        mov.l r1, @(r0, r14)
        mov #5, r1
        mov #-20, r0
        mov.l r1, @(r0, r14)
L262:
        mov #-16, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-20, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/gt r2, r1
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L264 >> 24), r0
        shll8 r0
        or #(L264 >> 16 & 255), r0
        shll8 r0
        or #(L264 >> 8 & 255), r0
        shll8 r0
        or #(L264 >> 0 & 255), r0
        jmp @r0        ! L264
        nop
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-16, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #4, r1
        mov.l @(0, r15), r2
        add #4, r15
        mul.l r2, r1
        sts macl, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #5, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-16, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #4, r1
        mov.l @(0, r15), r2
        add #4, r15
        mul.l r2, r1
        sts macl, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.l @(0, r1), r1
        mov.l @(0, r15), r2
        add #4, r15
        mov.l r1, @(0, r2)
L263:
        mov #-16, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #1, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov #-16, r0
        mov.l r1, @(r0, r14)
        mov #(L262 >> 24), r0
        shll8 r0
        or #(L262 >> 16 & 255), r0
        shll8 r0
        or #(L262 >> 8 & 255), r0
        shll8 r0
        or #(L262 >> 0 & 255), r0
        jmp @r0        ! L262
        nop
L264:
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #20, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov #-4, r0
        mov.l r1, @(r0, r14)
        mov #(L260 >> 24), r0
        shll8 r0
        or #(L260 >> 16 & 255), r0
        shll8 r0
        or #(L260 >> 8 & 255), r0
        shll8 r0
        or #(L260 >> 0 & 255), r0
        jmp @r0        ! L260
        nop
L261:
        mov #(g_COUNT >> 24), r0
        shll8 r0
        or #(g_COUNT >> 16 & 255), r0
        shll8 r0
        or #(g_COUNT >> 8 & 255), r0
        shll8 r0
        or #(g_COUNT >> 0 & 255), r0
        mov r0, r3
        mov.l @(0, r3), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #1, r1
        mov.l @(0, r15), r2
        add #4, r15
        sub r1, r2
        mov r2, r1
        mov #(g_COUNT >> 24), r0
        shll8 r0
        or #(g_COUNT >> 16 & 255), r0
        shll8 r0
        or #(g_COUNT >> 8 & 255), r0
        shll8 r0
        or #(g_COUNT >> 0 & 255), r0
        mov r0, r3
        mov.l r1, @(0, r3)
        mov #(s_55 >> 24), r0
        shll8 r0
        or #(s_55 >> 16 & 255), r0
        shll8 r0
        or #(s_55 >> 8 & 255), r0
        shll8 r0
        or #(s_55 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_say >> 24), r0
        shll8 r0
        or #(f_say >> 16 & 255), r0
        shll8 r0
        or #(f_say >> 8 & 255), r0
        shll8 r0
        or #(f_say >> 0 & 255), r0
        jsr @r0        ! f_say
        nop
        add #4, r15
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
f_trial:
        add #-8, r15
        sts pr, r3
        mov.l r3, @(4, r15)
        mov.l r14, @(0, r15)
        mov r15, r14
        add #-24, r15
        mov #(g_TM_BYTES >> 24), r0
        shll8 r0
        or #(g_TM_BYTES >> 16 & 255), r0
        shll8 r0
        or #(g_TM_BYTES >> 8 & 255), r0
        shll8 r0
        or #(g_TM_BYTES >> 0 & 255), r0
        mov r0, r3
        mov.l @(0, r3), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L265 >> 24), r0
        shll8 r0
        or #(L265 >> 16 & 255), r0
        shll8 r0
        or #(L265 >> 8 & 255), r0
        shll8 r0
        or #(L265 >> 0 & 255), r0
        jmp @r0        ! L265
        nop
        mov #(s_56 >> 24), r0
        shll8 r0
        or #(s_56 >> 16 & 255), r0
        shll8 r0
        or #(s_56 >> 8 & 255), r0
        shll8 r0
        or #(s_56 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_say >> 24), r0
        shll8 r0
        or #(f_say >> 16 & 255), r0
        shll8 r0
        or #(f_say >> 8 & 255), r0
        shll8 r0
        or #(f_say >> 0 & 255), r0
        jsr @r0        ! f_say
        nop
        add #4, r15
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
L265:
        mov #7, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #100, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #1, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_give >> 24), r0
        shll8 r0
        or #(f_tm_give >> 16 & 255), r0
        shll8 r0
        or #(f_tm_give >> 8 & 255), r0
        shll8 r0
        or #(f_tm_give >> 0 & 255), r0
        jsr @r0        ! f_tm_give
        nop
        add #20, r15
        mov #-4, r0
        mov.l r1, @(r0, r14)
        mov #7, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #3, r0
        shll8 r0
        or #0xe8, r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_give >> 24), r0
        shll8 r0
        or #(f_tm_give >> 16 & 255), r0
        shll8 r0
        or #(f_tm_give >> 8 & 255), r0
        shll8 r0
        or #(f_tm_give >> 0 & 255), r0
        jsr @r0        ! f_tm_give
        nop
        add #20, r15
        mov #-8, r0
        mov.l r1, @(r0, r14)
        mov #8, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #64, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #3, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_give >> 24), r0
        shll8 r0
        or #(f_tm_give >> 16 & 255), r0
        shll8 r0
        or #(f_tm_give >> 8 & 255), r0
        shll8 r0
        or #(f_tm_give >> 0 & 255), r0
        jsr @r0        ! f_tm_give
        nop
        add #20, r15
        mov #-12, r0
        mov.l r1, @(r0, r14)
        mov #(s_57 >> 24), r0
        shll8 r0
        or #(s_57 >> 16 & 255), r0
        shll8 r0
        or #(s_57 >> 8 & 255), r0
        shll8 r0
        or #(s_57 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_say >> 24), r0
        shll8 r0
        or #(f_say >> 16 & 255), r0
        shll8 r0
        or #(f_say >> 8 & 255), r0
        shll8 r0
        or #(f_say >> 0 & 255), r0
        jsr @r0        ! f_say
        nop
        add #4, r15
        mov #(f_tm_list >> 24), r0
        shll8 r0
        or #(f_tm_list >> 16 & 255), r0
        shll8 r0
        or #(f_tm_list >> 8 & 255), r0
        shll8 r0
        or #(f_tm_list >> 0 & 255), r0
        jsr @r0        ! f_tm_list
        nop
        mov #(s_58 >> 24), r0
        shll8 r0
        or #(s_58 >> 16 & 255), r0
        shll8 r0
        or #(s_58 >> 8 & 255), r0
        shll8 r0
        or #(s_58 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_puts >> 24), r0
        shll8 r0
        or #(f_puts >> 16 & 255), r0
        shll8 r0
        or #(f_puts >> 8 & 255), r0
        shll8 r0
        or #(f_puts >> 0 & 255), r0
        jsr @r0        ! f_puts
        nop
        add #4, r15
        mov #-8, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #10, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_whose >> 24), r0
        shll8 r0
        or #(f_tm_whose >> 16 & 255), r0
        shll8 r0
        or #(f_tm_whose >> 8 & 255), r0
        shll8 r0
        or #(f_tm_whose >> 0 & 255), r0
        jsr @r0        ! f_tm_whose
        nop
        add #4, r15
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_putn >> 24), r0
        shll8 r0
        or #(f_putn >> 16 & 255), r0
        shll8 r0
        or #(f_putn >> 8 & 255), r0
        shll8 r0
        or #(f_putn >> 0 & 255), r0
        jsr @r0        ! f_putn
        nop
        add #4, r15
        mov #(s_59 >> 24), r0
        shll8 r0
        or #(s_59 >> 16 & 255), r0
        shll8 r0
        or #(s_59 >> 8 & 255), r0
        shll8 r0
        or #(s_59 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_puts >> 24), r0
        shll8 r0
        or #(f_puts >> 16 & 255), r0
        shll8 r0
        or #(f_puts >> 8 & 255), r0
        shll8 r0
        or #(f_puts >> 0 & 255), r0
        jsr @r0        ! f_puts
        nop
        add #4, r15
        mov #-12, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #9, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_hand >> 24), r0
        shll8 r0
        or #(f_tm_hand >> 16 & 255), r0
        shll8 r0
        or #(f_tm_hand >> 8 & 255), r0
        shll8 r0
        or #(f_tm_hand >> 0 & 255), r0
        jsr @r0        ! f_tm_hand
        nop
        add #8, r15
        mov #-12, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_whose >> 24), r0
        shll8 r0
        or #(f_tm_whose >> 16 & 255), r0
        shll8 r0
        or #(f_tm_whose >> 8 & 255), r0
        shll8 r0
        or #(f_tm_whose >> 0 & 255), r0
        jsr @r0        ! f_tm_whose
        nop
        add #4, r15
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_putn >> 24), r0
        shll8 r0
        or #(f_putn >> 16 & 255), r0
        shll8 r0
        or #(f_putn >> 8 & 255), r0
        shll8 r0
        or #(f_putn >> 0 & 255), r0
        jsr @r0        ! f_putn
        nop
        add #4, r15
        mov #(s_60 >> 24), r0
        shll8 r0
        or #(s_60 >> 16 & 255), r0
        shll8 r0
        or #(s_60 >> 8 & 255), r0
        shll8 r0
        or #(s_60 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_say >> 24), r0
        shll8 r0
        or #(f_say >> 16 & 255), r0
        shll8 r0
        or #(f_say >> 8 & 255), r0
        shll8 r0
        or #(f_say >> 0 & 255), r0
        jsr @r0        ! f_say
        nop
        add #4, r15
        mov #(s_61 >> 24), r0
        shll8 r0
        or #(s_61 >> 16 & 255), r0
        shll8 r0
        or #(s_61 >> 8 & 255), r0
        shll8 r0
        or #(s_61 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_puts >> 24), r0
        shll8 r0
        or #(f_puts >> 16 & 255), r0
        shll8 r0
        or #(f_puts >> 8 & 255), r0
        shll8 r0
        or #(f_puts >> 0 & 255), r0
        jsr @r0        ! f_puts
        nop
        add #4, r15
        mov #7, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_free >> 24), r0
        shll8 r0
        or #(f_tm_free >> 16 & 255), r0
        shll8 r0
        or #(f_tm_free >> 8 & 255), r0
        shll8 r0
        or #(f_tm_free >> 0 & 255), r0
        jsr @r0        ! f_tm_free
        nop
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #3, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_give >> 24), r0
        shll8 r0
        or #(f_tm_give >> 16 & 255), r0
        shll8 r0
        or #(f_tm_give >> 8 & 255), r0
        shll8 r0
        or #(f_tm_give >> 0 & 255), r0
        jsr @r0        ! f_tm_give
        nop
        add #20, r15
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L267 >> 24), r0
        shll8 r0
        or #(L267 >> 16 & 255), r0
        shll8 r0
        or #(L267 >> 8 & 255), r0
        shll8 r0
        or #(L267 >> 0 & 255), r0
        jmp @r0        ! L267
        nop
        mov #(s_62 >> 24), r0
        shll8 r0
        or #(s_62 >> 16 & 255), r0
        shll8 r0
        or #(s_62 >> 8 & 255), r0
        shll8 r0
        or #(s_62 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_say >> 24), r0
        shll8 r0
        or #(f_say >> 16 & 255), r0
        shll8 r0
        or #(f_say >> 8 & 255), r0
        shll8 r0
        or #(f_say >> 0 & 255), r0
        jsr @r0        ! f_say
        nop
        add #4, r15
        mov #(L268 >> 24), r0
        shll8 r0
        or #(L268 >> 16 & 255), r0
        shll8 r0
        or #(L268 >> 8 & 255), r0
        shll8 r0
        or #(L268 >> 0 & 255), r0
        jmp @r0        ! L268
        nop
L267:
        mov #(s_63 >> 24), r0
        shll8 r0
        or #(s_63 >> 16 & 255), r0
        shll8 r0
        or #(s_63 >> 8 & 255), r0
        shll8 r0
        or #(s_63 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_say >> 24), r0
        shll8 r0
        or #(f_say >> 16 & 255), r0
        shll8 r0
        or #(f_say >> 8 & 255), r0
        shll8 r0
        or #(f_say >> 0 & 255), r0
        jsr @r0        ! f_say
        nop
        add #4, r15
L268:
        mov #(s_64 >> 24), r0
        shll8 r0
        or #(s_64 >> 16 & 255), r0
        shll8 r0
        or #(s_64 >> 8 & 255), r0
        shll8 r0
        or #(s_64 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_puts >> 24), r0
        shll8 r0
        or #(f_puts >> 16 & 255), r0
        shll8 r0
        or #(f_puts >> 8 & 255), r0
        shll8 r0
        or #(f_puts >> 0 & 255), r0
        jsr @r0        ! f_puts
        nop
        add #4, r15
        mov #7, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_end_call >> 24), r0
        shll8 r0
        or #(f_tm_end_call >> 16 & 255), r0
        shll8 r0
        or #(f_tm_end_call >> 8 & 255), r0
        shll8 r0
        or #(f_tm_end_call >> 0 & 255), r0
        jsr @r0        ! f_tm_end_call
        nop
        add #4, r15
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_putn >> 24), r0
        shll8 r0
        or #(f_putn >> 16 & 255), r0
        shll8 r0
        or #(f_putn >> 8 & 255), r0
        shll8 r0
        or #(f_putn >> 0 & 255), r0
        jsr @r0        ! f_putn
        nop
        add #4, r15
        mov #(s_65 >> 24), r0
        shll8 r0
        or #(s_65 >> 16 & 255), r0
        shll8 r0
        or #(s_65 >> 8 & 255), r0
        shll8 r0
        or #(s_65 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_say >> 24), r0
        shll8 r0
        or #(f_say >> 16 & 255), r0
        shll8 r0
        or #(f_say >> 8 & 255), r0
        shll8 r0
        or #(f_say >> 0 & 255), r0
        jsr @r0        ! f_say
        nop
        add #4, r15
        mov #(s_66 >> 24), r0
        shll8 r0
        or #(s_66 >> 16 & 255), r0
        shll8 r0
        or #(s_66 >> 8 & 255), r0
        shll8 r0
        or #(s_66 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_say >> 24), r0
        shll8 r0
        or #(f_say >> 16 & 255), r0
        shll8 r0
        or #(f_say >> 8 & 255), r0
        shll8 r0
        or #(f_say >> 0 & 255), r0
        jsr @r0        ! f_say
        nop
        add #4, r15
        mov #-8, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_find >> 24), r0
        shll8 r0
        or #(f_tm_find >> 16 & 255), r0
        shll8 r0
        or #(f_tm_find >> 8 & 255), r0
        shll8 r0
        or #(f_tm_find >> 0 & 255), r0
        jsr @r0        ! f_tm_find
        nop
        add #4, r15
        mov #-16, r0
        mov.l r1, @(r0, r14)
        mov #-16, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-16, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #4, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.l @(0, r1), r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #4, r1
        mov.l @(0, r15), r2
        add #4, r15
        sub r1, r2
        mov r2, r1
        mov #-20, r0
        mov.l r1, @(r0, r14)
        mov #(f_tm_largest >> 24), r0
        shll8 r0
        or #(f_tm_largest >> 16 & 255), r0
        shll8 r0
        or #(f_tm_largest >> 8 & 255), r0
        shll8 r0
        or #(f_tm_largest >> 0 & 255), r0
        jsr @r0        ! f_tm_largest
        nop
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_inside >> 24), r0
        shll8 r0
        or #(f_tm_inside >> 16 & 255), r0
        shll8 r0
        or #(f_tm_inside >> 8 & 255), r0
        shll8 r0
        or #(f_tm_inside >> 0 & 255), r0
        jsr @r0        ! f_tm_inside
        nop
        add #4, r15
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #40, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov #-24, r0
        mov.l r1, @(r0, r14)
        mov #-20, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        mov.l r1, @(0, r2)
        mov #-24, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        mov.b r1, @r2
        mov #(f_tm_check >> 24), r0
        shll8 r0
        or #(f_tm_check >> 16 & 255), r0
        shll8 r0
        or #(f_tm_check >> 8 & 255), r0
        shll8 r0
        or #(f_tm_check >> 0 & 255), r0
        jsr @r0        ! f_tm_check
        nop
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_putn >> 24), r0
        shll8 r0
        or #(f_putn >> 16 & 255), r0
        shll8 r0
        or #(f_putn >> 8 & 255), r0
        shll8 r0
        or #(f_putn >> 0 & 255), r0
        jsr @r0        ! f_putn
        nop
        add #4, r15
        mov #(s_67 >> 24), r0
        shll8 r0
        or #(s_67 >> 16 & 255), r0
        shll8 r0
        or #(s_67 >> 8 & 255), r0
        shll8 r0
        or #(s_67 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_say >> 24), r0
        shll8 r0
        or #(f_say >> 16 & 255), r0
        shll8 r0
        or #(f_say >> 8 & 255), r0
        shll8 r0
        or #(f_say >> 0 & 255), r0
        jsr @r0        ! f_say
        nop
        add #4, r15
        mov #-20, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #93, r0
        shll8 r0
        or #0x4e, r0
        mov r0, r1
        mov.l @(0, r15), r2
        add #4, r15
        mov.l r1, @(0, r2)
        mov #-24, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r0
        shll8 r0
        or #0xe5, r0
        mov r0, r1
        mov.l @(0, r15), r2
        add #4, r15
        mov.b r1, @r2
        mov #7, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_leave >> 24), r0
        shll8 r0
        or #(f_tm_leave >> 16 & 255), r0
        shll8 r0
        or #(f_tm_leave >> 8 & 255), r0
        shll8 r0
        or #(f_tm_leave >> 0 & 255), r0
        jsr @r0        ! f_tm_leave
        nop
        add #4, r15
        mov #9, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_leave >> 24), r0
        shll8 r0
        or #(f_tm_leave >> 16 & 255), r0
        shll8 r0
        or #(f_tm_leave >> 8 & 255), r0
        shll8 r0
        or #(f_tm_leave >> 0 & 255), r0
        jsr @r0        ! f_tm_leave
        nop
        add #4, r15
        mov #(s_68 >> 24), r0
        shll8 r0
        or #(s_68 >> 16 & 255), r0
        shll8 r0
        or #(s_68 >> 8 & 255), r0
        shll8 r0
        or #(s_68 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_puts >> 24), r0
        shll8 r0
        or #(f_puts >> 16 & 255), r0
        shll8 r0
        or #(f_puts >> 8 & 255), r0
        shll8 r0
        or #(f_puts >> 0 & 255), r0
        jsr @r0        ! f_puts
        nop
        add #4, r15
        mov #(f_tm_check >> 24), r0
        shll8 r0
        or #(f_tm_check >> 16 & 255), r0
        shll8 r0
        or #(f_tm_check >> 8 & 255), r0
        shll8 r0
        or #(f_tm_check >> 0 & 255), r0
        jsr @r0        ! f_tm_check
        nop
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_putn >> 24), r0
        shll8 r0
        or #(f_putn >> 16 & 255), r0
        shll8 r0
        or #(f_putn >> 8 & 255), r0
        shll8 r0
        or #(f_putn >> 0 & 255), r0
        jsr @r0        ! f_putn
        nop
        add #4, r15
        mov #(s_69 >> 24), r0
        shll8 r0
        or #(s_69 >> 16 & 255), r0
        shll8 r0
        or #(s_69 >> 8 & 255), r0
        shll8 r0
        or #(s_69 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_say >> 24), r0
        shll8 r0
        or #(f_say >> 16 & 255), r0
        shll8 r0
        or #(f_say >> 8 & 255), r0
        shll8 r0
        or #(f_say >> 0 & 255), r0
        jsr @r0        ! f_say
        nop
        add #4, r15
        mov #(f_tm_list >> 24), r0
        shll8 r0
        or #(f_tm_list >> 16 & 255), r0
        shll8 r0
        or #(f_tm_list >> 8 & 255), r0
        shll8 r0
        or #(f_tm_list >> 0 & 255), r0
        jsr @r0        ! f_tm_list
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
f_listing:
        add #-8, r15
        sts pr, r3
        mov.l r3, @(4, r15)
        mov.l r14, @(0, r15)
        mov r15, r14
        add #-12, r15
        mov #0, r1
        mov #-4, r0
        mov.l r1, @(r0, r14)
        mov #(g_COUNT >> 24), r0
        shll8 r0
        or #(g_COUNT >> 16 & 255), r0
        shll8 r0
        or #(g_COUNT >> 8 & 255), r0
        shll8 r0
        or #(g_COUNT >> 0 & 255), r0
        mov r0, r3
        mov.l @(0, r3), r1
        mov #-12, r0
        mov.l r1, @(r0, r14)
L269:
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-12, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/gt r2, r1
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L271 >> 24), r0
        shll8 r0
        or #(L271 >> 16 & 255), r0
        shll8 r0
        or #(L271 >> 8 & 255), r0
        shll8 r0
        or #(L271 >> 0 & 255), r0
        jmp @r0        ! L271
        nop
        mov #(b_CAB >> 24), r0
        shll8 r0
        or #(b_CAB >> 16 & 255), r0
        shll8 r0
        or #(b_CAB >> 8 & 255), r0
        shll8 r0
        or #(b_CAB >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #5, r1
        mov.l @(0, r15), r2
        add #4, r15
        mul.l r2, r1
        sts macl, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #4, r1
        mov.l @(0, r15), r2
        add #4, r15
        mul.l r2, r1
        sts macl, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov #-8, r0
        mov.l r1, @(r0, r14)
        mov #(s_70 >> 24), r0
        shll8 r0
        or #(s_70 >> 16 & 255), r0
        shll8 r0
        or #(s_70 >> 8 & 255), r0
        shll8 r0
        or #(s_70 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_puts >> 24), r0
        shll8 r0
        or #(f_puts >> 16 & 255), r0
        shll8 r0
        or #(f_puts >> 8 & 255), r0
        shll8 r0
        or #(f_puts >> 0 & 255), r0
        jsr @r0        ! f_puts
        nop
        add #4, r15
        mov #-8, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r1), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #10, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_pad >> 24), r0
        shll8 r0
        or #(f_pad >> 16 & 255), r0
        shll8 r0
        or #(f_pad >> 8 & 255), r0
        shll8 r0
        or #(f_pad >> 0 & 255), r0
        jsr @r0        ! f_pad
        nop
        add #8, r15
        mov #-8, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #4, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.l @(0, r1), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #6, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_pad >> 24), r0
        shll8 r0
        or #(f_pad >> 16 & 255), r0
        shll8 r0
        or #(f_pad >> 8 & 255), r0
        shll8 r0
        or #(f_pad >> 0 & 255), r0
        jsr @r0        ! f_pad
        nop
        add #8, r15
        mov #-8, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #8, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.l @(0, r1), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_say >> 24), r0
        shll8 r0
        or #(f_say >> 16 & 255), r0
        shll8 r0
        or #(f_say >> 8 & 255), r0
        shll8 r0
        or #(f_say >> 0 & 255), r0
        jsr @r0        ! f_say
        nop
        add #4, r15
L270:
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #1, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov #-4, r0
        mov.l r1, @(r0, r14)
        mov #(L269 >> 24), r0
        shll8 r0
        or #(L269 >> 16 & 255), r0
        shll8 r0
        or #(L269 >> 8 & 255), r0
        shll8 r0
        or #(L269 >> 0 & 255), r0
        jmp @r0        ! L269
        nop
L271:
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
f_selftest:
        add #-8, r15
        sts pr, r3
        mov.l r3, @(4, r15)
        mov.l r14, @(0, r15)
        mov r15, r14
        add #-12, r15
        mov #(s_71 >> 24), r0
        shll8 r0
        or #(s_71 >> 16 & 255), r0
        shll8 r0
        or #(s_71 >> 8 & 255), r0
        shll8 r0
        or #(s_71 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_say >> 24), r0
        shll8 r0
        or #(f_say >> 16 & 255), r0
        shll8 r0
        or #(f_say >> 8 & 255), r0
        shll8 r0
        or #(f_say >> 0 & 255), r0
        jsr @r0        ! f_say
        nop
        add #4, r15
        mov #0, r1
        mov #-4, r0
        mov.l r1, @(r0, r14)
        mov #(g_COUNT >> 24), r0
        shll8 r0
        or #(g_COUNT >> 16 & 255), r0
        shll8 r0
        or #(g_COUNT >> 8 & 255), r0
        shll8 r0
        or #(g_COUNT >> 0 & 255), r0
        mov r0, r3
        mov.l @(0, r3), r1
        mov #-12, r0
        mov.l r1, @(r0, r14)
L272:
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-12, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/gt r2, r1
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L274 >> 24), r0
        shll8 r0
        or #(L274 >> 16 & 255), r0
        shll8 r0
        or #(L274 >> 8 & 255), r0
        shll8 r0
        or #(L274 >> 0 & 255), r0
        jmp @r0        ! L274
        nop
        mov #(b_CAB >> 24), r0
        shll8 r0
        or #(b_CAB >> 16 & 255), r0
        shll8 r0
        or #(b_CAB >> 8 & 255), r0
        shll8 r0
        or #(b_CAB >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #5, r1
        mov.l @(0, r15), r2
        add #4, r15
        mul.l r2, r1
        sts macl, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #4, r1
        mov.l @(0, r15), r2
        add #4, r15
        mul.l r2, r1
        sts macl, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov #-8, r0
        mov.l r1, @(r0, r14)
        mov #-8, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #16, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.l @(0, r1), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        add #-1, r1
        neg r1, r1
        tst r1, r1
        bf . + 20
        mov #(L277 >> 24), r0
        shll8 r0
        or #(L277 >> 16 & 255), r0
        shll8 r0
        or #(L277 >> 8 & 255), r0
        shll8 r0
        or #(L277 >> 0 & 255), r0
        jmp @r0        ! L277
        nop
        mov #-8, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r1), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(s_72 >> 24), r0
        shll8 r0
        or #(s_72 >> 16 & 255), r0
        shll8 r0
        or #(s_72 >> 8 & 255), r0
        shll8 r0
        or #(s_72 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_same >> 24), r0
        shll8 r0
        or #(f_same >> 16 & 255), r0
        shll8 r0
        or #(f_same >> 8 & 255), r0
        shll8 r0
        or #(f_same >> 0 & 255), r0
        jsr @r0        ! f_same
        nop
        add #8, r15
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
L277:
        tst r1, r1
        bf . + 20
        mov #(L275 >> 24), r0
        shll8 r0
        or #(L275 >> 16 & 255), r0
        shll8 r0
        or #(L275 >> 8 & 255), r0
        shll8 r0
        or #(L275 >> 0 & 255), r0
        jmp @r0        ! L275
        nop
        mov #(s_70 >> 24), r0
        shll8 r0
        or #(s_70 >> 16 & 255), r0
        shll8 r0
        or #(s_70 >> 8 & 255), r0
        shll8 r0
        or #(s_70 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_puts >> 24), r0
        shll8 r0
        or #(f_puts >> 16 & 255), r0
        shll8 r0
        or #(f_puts >> 8 & 255), r0
        shll8 r0
        or #(f_puts >> 0 & 255), r0
        jsr @r0        ! f_puts
        nop
        add #4, r15
        mov #-8, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r1), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #8, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_pad >> 24), r0
        shll8 r0
        or #(f_pad >> 16 & 255), r0
        shll8 r0
        or #(f_pad >> 8 & 255), r0
        shll8 r0
        or #(f_pad >> 0 & 255), r0
        jsr @r0        ! f_pad
        nop
        add #8, r15
        mov #-8, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(s_73 >> 24), r0
        shll8 r0
        or #(s_73 >> 16 & 255), r0
        shll8 r0
        or #(s_73 >> 8 & 255), r0
        shll8 r0
        or #(s_73 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_run >> 24), r0
        shll8 r0
        or #(f_run >> 16 & 255), r0
        shll8 r0
        or #(f_run >> 8 & 255), r0
        shll8 r0
        or #(f_run >> 0 & 255), r0
        jsr @r0        ! f_run
        nop
        add #8, r15
L275:
L273:
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #1, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov #-4, r0
        mov.l r1, @(r0, r14)
        mov #(L272 >> 24), r0
        shll8 r0
        or #(L272 >> 16 & 255), r0
        shll8 r0
        or #(L272 >> 8 & 255), r0
        shll8 r0
        or #(L272 >> 0 & 255), r0
        jmp @r0        ! L272
        nop
L274:
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
f_readline:
        add #-8, r15
        sts pr, r3
        mov.l r3, @(4, r15)
        mov.l r14, @(0, r15)
        mov r15, r14
        add #-8, r15
        mov #0, r1
        mov #-4, r0
        mov.l r1, @(r0, r14)
L278:
        mov #(f___getc >> 24), r0
        shll8 r0
        or #(f___getc >> 16 & 255), r0
        shll8 r0
        or #(f___getc >> 8 & 255), r0
        shll8 r0
        or #(f___getc >> 0 & 255), r0
        jsr @r0        ! f___getc
        nop
        mov #-8, r0
        mov.l r1, @(r0, r14)
        mov #-8, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/gt r2, r1
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L280 >> 24), r0
        shll8 r0
        or #(L280 >> 16 & 255), r0
        shll8 r0
        or #(L280 >> 8 & 255), r0
        shll8 r0
        or #(L280 >> 0 & 255), r0
        jmp @r0        ! L280
        nop
        mov #(L278 >> 24), r0
        shll8 r0
        or #(L278 >> 16 & 255), r0
        shll8 r0
        or #(L278 >> 8 & 255), r0
        shll8 r0
        or #(L278 >> 0 & 255), r0
        jmp @r0        ! L278
        nop
L280:
        mov #-8, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #13, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L282 >> 24), r0
        shll8 r0
        or #(L282 >> 16 & 255), r0
        shll8 r0
        or #(L282 >> 8 & 255), r0
        shll8 r0
        or #(L282 >> 0 & 255), r0
        jmp @r0        ! L282
        nop
        mov #(L279 >> 24), r0
        shll8 r0
        or #(L279 >> 16 & 255), r0
        shll8 r0
        or #(L279 >> 8 & 255), r0
        shll8 r0
        or #(L279 >> 0 & 255), r0
        jmp @r0        ! L279
        nop
L282:
        mov #-8, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #8, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        tst r1, r1
        bt . + 20
        mov #(L286 >> 24), r0
        shll8 r0
        or #(L286 >> 16 & 255), r0
        shll8 r0
        or #(L286 >> 8 & 255), r0
        shll8 r0
        or #(L286 >> 0 & 255), r0
        jmp @r0        ! L286
        nop
        mov #-8, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #127, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
L286:
        tst r1, r1
        bf . + 20
        mov #(L284 >> 24), r0
        shll8 r0
        or #(L284 >> 16 & 255), r0
        shll8 r0
        or #(L284 >> 8 & 255), r0
        shll8 r0
        or #(L284 >> 0 & 255), r0
        jmp @r0        ! L284
        nop
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/gt r1, r2
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L287 >> 24), r0
        shll8 r0
        or #(L287 >> 16 & 255), r0
        shll8 r0
        or #(L287 >> 8 & 255), r0
        shll8 r0
        or #(L287 >> 0 & 255), r0
        jmp @r0        ! L287
        nop
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #1, r1
        mov.l @(0, r15), r2
        add #4, r15
        sub r1, r2
        mov r2, r1
        mov #-4, r0
        mov.l r1, @(r0, r14)
        mov #8, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f___putc >> 24), r0
        shll8 r0
        or #(f___putc >> 16 & 255), r0
        shll8 r0
        or #(f___putc >> 8 & 255), r0
        shll8 r0
        or #(f___putc >> 0 & 255), r0
        jsr @r0        ! f___putc
        nop
        add #4, r15
        mov #32, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f___putc >> 24), r0
        shll8 r0
        or #(f___putc >> 16 & 255), r0
        shll8 r0
        or #(f___putc >> 8 & 255), r0
        shll8 r0
        or #(f___putc >> 0 & 255), r0
        jsr @r0        ! f___putc
        nop
        add #4, r15
        mov #8, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f___putc >> 24), r0
        shll8 r0
        or #(f___putc >> 16 & 255), r0
        shll8 r0
        or #(f___putc >> 8 & 255), r0
        shll8 r0
        or #(f___putc >> 0 & 255), r0
        jsr @r0        ! f___putc
        nop
        add #4, r15
L287:
        mov #(L278 >> 24), r0
        shll8 r0
        or #(L278 >> 16 & 255), r0
        shll8 r0
        or #(L278 >> 8 & 255), r0
        shll8 r0
        or #(L278 >> 0 & 255), r0
        jmp @r0        ! L278
        nop
L284:
        mov #-8, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #32, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/ge r1, r2
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L291 >> 24), r0
        shll8 r0
        or #(L291 >> 16 & 255), r0
        shll8 r0
        or #(L291 >> 8 & 255), r0
        shll8 r0
        or #(L291 >> 0 & 255), r0
        jmp @r0        ! L291
        nop
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #78, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/gt r2, r1
        movt r1
L291:
        tst r1, r1
        bf . + 20
        mov #(L289 >> 24), r0
        shll8 r0
        or #(L289 >> 16 & 255), r0
        shll8 r0
        or #(L289 >> 8 & 255), r0
        shll8 r0
        or #(L289 >> 0 & 255), r0
        jmp @r0        ! L289
        nop
        mov #(b_LINE >> 24), r0
        shll8 r0
        or #(b_LINE >> 16 & 255), r0
        shll8 r0
        or #(b_LINE >> 8 & 255), r0
        shll8 r0
        or #(b_LINE >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-4, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-8, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        mov.b r1, @r2
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #1, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov #-4, r0
        mov.l r1, @(r0, r14)
        mov #-8, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f___putc >> 24), r0
        shll8 r0
        or #(f___putc >> 16 & 255), r0
        shll8 r0
        or #(f___putc >> 8 & 255), r0
        shll8 r0
        or #(f___putc >> 0 & 255), r0
        jsr @r0        ! f___putc
        nop
        add #4, r15
L289:
        mov #(L278 >> 24), r0
        shll8 r0
        or #(L278 >> 16 & 255), r0
        shll8 r0
        or #(L278 >> 8 & 255), r0
        shll8 r0
        or #(L278 >> 0 & 255), r0
        jmp @r0        ! L278
        nop
L279:
        mov #(b_LINE >> 24), r0
        shll8 r0
        or #(b_LINE >> 16 & 255), r0
        shll8 r0
        or #(b_LINE >> 8 & 255), r0
        shll8 r0
        or #(b_LINE >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-4, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        mov.b r1, @r2
        mov #(f_nl >> 24), r0
        shll8 r0
        or #(f_nl >> 16 & 255), r0
        shll8 r0
        or #(f_nl >> 8 & 255), r0
        shll8 r0
        or #(f_nl >> 0 & 255), r0
        jsr @r0        ! f_nl
        nop
        mov #-4, r0
        mov.l @(r0, r14), r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
f_command:
        add #-8, r15
        sts pr, r3
        mov.l r3, @(4, r15)
        mov.l r14, @(0, r15)
        mov r15, r14
        add #-12, r15
        mov #(b_LINE >> 24), r0
        shll8 r0
        or #(b_LINE >> 16 & 255), r0
        shll8 r0
        or #(b_LINE >> 8 & 255), r0
        shll8 r0
        or #(b_LINE >> 0 & 255), r0
        mov r0, r1
        mov #-4, r0
        mov.l r1, @(r0, r14)
L292:
        mov #-4, r0
        mov.l @(r0, r14), r1
        mov.b @r1, r1
        extu.b r1, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        add #-1, r1
        neg r1, r1
        tst r1, r1
        bf . + 20
        mov #(L294 >> 24), r0
        shll8 r0
        or #(L294 >> 16 & 255), r0
        shll8 r0
        or #(L294 >> 8 & 255), r0
        shll8 r0
        or #(L294 >> 0 & 255), r0
        jmp @r0        ! L294
        nop
        mov #-4, r0
        mov.l @(r0, r14), r1
        mov.b @r1, r1
        extu.b r1, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #32, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        add #-1, r1
        neg r1, r1
L294:
        tst r1, r1
        bf . + 20
        mov #(L293 >> 24), r0
        shll8 r0
        or #(L293 >> 16 & 255), r0
        shll8 r0
        or #(L293 >> 8 & 255), r0
        shll8 r0
        or #(L293 >> 0 & 255), r0
        jmp @r0        ! L293
        nop
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #1, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov #-4, r0
        mov.l r1, @(r0, r14)
        mov #(L292 >> 24), r0
        shll8 r0
        or #(L292 >> 16 & 255), r0
        shll8 r0
        or #(L292 >> 8 & 255), r0
        shll8 r0
        or #(L292 >> 0 & 255), r0
        jmp @r0        ! L292
        nop
L293:
        mov #-4, r0
        mov.l @(r0, r14), r1
        mov.b @r1, r1
        extu.b r1, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #32, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L295 >> 24), r0
        shll8 r0
        or #(L295 >> 16 & 255), r0
        shll8 r0
        or #(L295 >> 8 & 255), r0
        shll8 r0
        or #(L295 >> 0 & 255), r0
        jmp @r0        ! L295
        nop
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        mov.b r1, @r2
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #1, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov #-4, r0
        mov.l r1, @(r0, r14)
L297:
        mov #-4, r0
        mov.l @(r0, r14), r1
        mov.b @r1, r1
        extu.b r1, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #32, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L298 >> 24), r0
        shll8 r0
        or #(L298 >> 16 & 255), r0
        shll8 r0
        or #(L298 >> 8 & 255), r0
        shll8 r0
        or #(L298 >> 0 & 255), r0
        jmp @r0        ! L298
        nop
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #1, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov #-4, r0
        mov.l r1, @(r0, r14)
        mov #(L297 >> 24), r0
        shll8 r0
        or #(L297 >> 16 & 255), r0
        shll8 r0
        or #(L297 >> 8 & 255), r0
        shll8 r0
        or #(L297 >> 0 & 255), r0
        jmp @r0        ! L297
        nop
L298:
L295:
        mov #(b_LINE >> 24), r0
        shll8 r0
        or #(b_LINE >> 16 & 255), r0
        shll8 r0
        or #(b_LINE >> 8 & 255), r0
        shll8 r0
        or #(b_LINE >> 0 & 255), r0
        mov r0, r1
        mov.b @r1, r1
        extu.b r1, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L299 >> 24), r0
        shll8 r0
        or #(L299 >> 16 & 255), r0
        shll8 r0
        or #(L299 >> 8 & 255), r0
        shll8 r0
        or #(L299 >> 0 & 255), r0
        jmp @r0        ! L299
        nop
        mov #1, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
L299:
        mov #(b_LINE >> 24), r0
        shll8 r0
        or #(b_LINE >> 16 & 255), r0
        shll8 r0
        or #(b_LINE >> 8 & 255), r0
        shll8 r0
        or #(b_LINE >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(s_74 >> 24), r0
        shll8 r0
        or #(s_74 >> 16 & 255), r0
        shll8 r0
        or #(s_74 >> 8 & 255), r0
        shll8 r0
        or #(s_74 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_same >> 24), r0
        shll8 r0
        or #(f_same >> 16 & 255), r0
        shll8 r0
        or #(f_same >> 8 & 255), r0
        shll8 r0
        or #(f_same >> 0 & 255), r0
        jsr @r0        ! f_same
        nop
        add #8, r15
        tst r1, r1
        bf . + 20
        mov #(L301 >> 24), r0
        shll8 r0
        or #(L301 >> 16 & 255), r0
        shll8 r0
        or #(L301 >> 8 & 255), r0
        shll8 r0
        or #(L301 >> 0 & 255), r0
        jmp @r0        ! L301
        nop
        mov #(s_75 >> 24), r0
        shll8 r0
        or #(s_75 >> 16 & 255), r0
        shll8 r0
        or #(s_75 >> 8 & 255), r0
        shll8 r0
        or #(s_75 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_say >> 24), r0
        shll8 r0
        or #(f_say >> 16 & 255), r0
        shll8 r0
        or #(f_say >> 8 & 255), r0
        shll8 r0
        or #(f_say >> 0 & 255), r0
        jsr @r0        ! f_say
        nop
        add #4, r15
        mov #(s_76 >> 24), r0
        shll8 r0
        or #(s_76 >> 16 & 255), r0
        shll8 r0
        or #(s_76 >> 8 & 255), r0
        shll8 r0
        or #(s_76 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_say >> 24), r0
        shll8 r0
        or #(f_say >> 16 & 255), r0
        shll8 r0
        or #(f_say >> 8 & 255), r0
        shll8 r0
        or #(f_say >> 0 & 255), r0
        jsr @r0        ! f_say
        nop
        add #4, r15
        mov #(s_77 >> 24), r0
        shll8 r0
        or #(s_77 >> 16 & 255), r0
        shll8 r0
        or #(s_77 >> 8 & 255), r0
        shll8 r0
        or #(s_77 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_say >> 24), r0
        shll8 r0
        or #(f_say >> 16 & 255), r0
        shll8 r0
        or #(f_say >> 8 & 255), r0
        shll8 r0
        or #(f_say >> 0 & 255), r0
        jsr @r0        ! f_say
        nop
        add #4, r15
        mov #(s_78 >> 24), r0
        shll8 r0
        or #(s_78 >> 16 & 255), r0
        shll8 r0
        or #(s_78 >> 8 & 255), r0
        shll8 r0
        or #(s_78 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_say >> 24), r0
        shll8 r0
        or #(f_say >> 16 & 255), r0
        shll8 r0
        or #(f_say >> 8 & 255), r0
        shll8 r0
        or #(f_say >> 0 & 255), r0
        jsr @r0        ! f_say
        nop
        add #4, r15
        mov #(s_79 >> 24), r0
        shll8 r0
        or #(s_79 >> 16 & 255), r0
        shll8 r0
        or #(s_79 >> 8 & 255), r0
        shll8 r0
        or #(s_79 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_say >> 24), r0
        shll8 r0
        or #(f_say >> 16 & 255), r0
        shll8 r0
        or #(f_say >> 8 & 255), r0
        shll8 r0
        or #(f_say >> 0 & 255), r0
        jsr @r0        ! f_say
        nop
        add #4, r15
        mov #(s_80 >> 24), r0
        shll8 r0
        or #(s_80 >> 16 & 255), r0
        shll8 r0
        or #(s_80 >> 8 & 255), r0
        shll8 r0
        or #(s_80 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_say >> 24), r0
        shll8 r0
        or #(f_say >> 16 & 255), r0
        shll8 r0
        or #(f_say >> 8 & 255), r0
        shll8 r0
        or #(f_say >> 0 & 255), r0
        jsr @r0        ! f_say
        nop
        add #4, r15
        mov #(s_81 >> 24), r0
        shll8 r0
        or #(s_81 >> 16 & 255), r0
        shll8 r0
        or #(s_81 >> 8 & 255), r0
        shll8 r0
        or #(s_81 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_say >> 24), r0
        shll8 r0
        or #(f_say >> 16 & 255), r0
        shll8 r0
        or #(f_say >> 8 & 255), r0
        shll8 r0
        or #(f_say >> 0 & 255), r0
        jsr @r0        ! f_say
        nop
        add #4, r15
        mov #(s_82 >> 24), r0
        shll8 r0
        or #(s_82 >> 16 & 255), r0
        shll8 r0
        or #(s_82 >> 8 & 255), r0
        shll8 r0
        or #(s_82 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_say >> 24), r0
        shll8 r0
        or #(f_say >> 16 & 255), r0
        shll8 r0
        or #(f_say >> 8 & 255), r0
        shll8 r0
        or #(f_say >> 0 & 255), r0
        jsr @r0        ! f_say
        nop
        add #4, r15
        mov #(s_83 >> 24), r0
        shll8 r0
        or #(s_83 >> 16 & 255), r0
        shll8 r0
        or #(s_83 >> 8 & 255), r0
        shll8 r0
        or #(s_83 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_say >> 24), r0
        shll8 r0
        or #(f_say >> 16 & 255), r0
        shll8 r0
        or #(f_say >> 8 & 255), r0
        shll8 r0
        or #(f_say >> 0 & 255), r0
        jsr @r0        ! f_say
        nop
        add #4, r15
        mov #(s_84 >> 24), r0
        shll8 r0
        or #(s_84 >> 16 & 255), r0
        shll8 r0
        or #(s_84 >> 8 & 255), r0
        shll8 r0
        or #(s_84 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_say >> 24), r0
        shll8 r0
        or #(f_say >> 16 & 255), r0
        shll8 r0
        or #(f_say >> 8 & 255), r0
        shll8 r0
        or #(f_say >> 0 & 255), r0
        jsr @r0        ! f_say
        nop
        add #4, r15
        mov #(s_85 >> 24), r0
        shll8 r0
        or #(s_85 >> 16 & 255), r0
        shll8 r0
        or #(s_85 >> 8 & 255), r0
        shll8 r0
        or #(s_85 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_say >> 24), r0
        shll8 r0
        or #(f_say >> 16 & 255), r0
        shll8 r0
        or #(f_say >> 8 & 255), r0
        shll8 r0
        or #(f_say >> 0 & 255), r0
        jsr @r0        ! f_say
        nop
        add #4, r15
        mov #(s_86 >> 24), r0
        shll8 r0
        or #(s_86 >> 16 & 255), r0
        shll8 r0
        or #(s_86 >> 8 & 255), r0
        shll8 r0
        or #(s_86 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_say >> 24), r0
        shll8 r0
        or #(f_say >> 16 & 255), r0
        shll8 r0
        or #(f_say >> 8 & 255), r0
        shll8 r0
        or #(f_say >> 0 & 255), r0
        jsr @r0        ! f_say
        nop
        add #4, r15
        mov #1, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
L301:
        mov #(b_LINE >> 24), r0
        shll8 r0
        or #(b_LINE >> 16 & 255), r0
        shll8 r0
        or #(b_LINE >> 8 & 255), r0
        shll8 r0
        or #(b_LINE >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(s_87 >> 24), r0
        shll8 r0
        or #(s_87 >> 16 & 255), r0
        shll8 r0
        or #(s_87 >> 8 & 255), r0
        shll8 r0
        or #(s_87 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_same >> 24), r0
        shll8 r0
        or #(f_same >> 16 & 255), r0
        shll8 r0
        or #(f_same >> 8 & 255), r0
        shll8 r0
        or #(f_same >> 0 & 255), r0
        jsr @r0        ! f_same
        nop
        add #8, r15
        tst r1, r1
        bf . + 20
        mov #(L303 >> 24), r0
        shll8 r0
        or #(L303 >> 16 & 255), r0
        shll8 r0
        or #(L303 >> 8 & 255), r0
        shll8 r0
        or #(L303 >> 0 & 255), r0
        jmp @r0        ! L303
        nop
        mov #(f_listing >> 24), r0
        shll8 r0
        or #(f_listing >> 16 & 255), r0
        shll8 r0
        or #(f_listing >> 8 & 255), r0
        shll8 r0
        or #(f_listing >> 0 & 255), r0
        jsr @r0        ! f_listing
        nop
        mov #1, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
L303:
        mov #(b_LINE >> 24), r0
        shll8 r0
        or #(b_LINE >> 16 & 255), r0
        shll8 r0
        or #(b_LINE >> 8 & 255), r0
        shll8 r0
        or #(b_LINE >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(s_88 >> 24), r0
        shll8 r0
        or #(s_88 >> 16 & 255), r0
        shll8 r0
        or #(s_88 >> 8 & 255), r0
        shll8 r0
        or #(s_88 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_same >> 24), r0
        shll8 r0
        or #(f_same >> 16 & 255), r0
        shll8 r0
        or #(f_same >> 8 & 255), r0
        shll8 r0
        or #(f_same >> 0 & 255), r0
        jsr @r0        ! f_same
        nop
        add #8, r15
        tst r1, r1
        bf . + 20
        mov #(L305 >> 24), r0
        shll8 r0
        or #(L305 >> 16 & 255), r0
        shll8 r0
        or #(L305 >> 8 & 255), r0
        shll8 r0
        or #(L305 >> 0 & 255), r0
        jmp @r0        ! L305
        nop
        mov #(f_selftest >> 24), r0
        shll8 r0
        or #(f_selftest >> 16 & 255), r0
        shll8 r0
        or #(f_selftest >> 8 & 255), r0
        shll8 r0
        or #(f_selftest >> 0 & 255), r0
        jsr @r0        ! f_selftest
        nop
        mov #1, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
L305:
        mov #(b_LINE >> 24), r0
        shll8 r0
        or #(b_LINE >> 16 & 255), r0
        shll8 r0
        or #(b_LINE >> 8 & 255), r0
        shll8 r0
        or #(b_LINE >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(s_89 >> 24), r0
        shll8 r0
        or #(s_89 >> 16 & 255), r0
        shll8 r0
        or #(s_89 >> 8 & 255), r0
        shll8 r0
        or #(s_89 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_same >> 24), r0
        shll8 r0
        or #(f_same >> 16 & 255), r0
        shll8 r0
        or #(f_same >> 8 & 255), r0
        shll8 r0
        or #(f_same >> 0 & 255), r0
        jsr @r0        ! f_same
        nop
        add #8, r15
        tst r1, r1
        bf . + 20
        mov #(L307 >> 24), r0
        shll8 r0
        or #(L307 >> 16 & 255), r0
        shll8 r0
        or #(L307 >> 8 & 255), r0
        shll8 r0
        or #(L307 >> 0 & 255), r0
        jmp @r0        ! L307
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
L307:
        mov #(b_LINE >> 24), r0
        shll8 r0
        or #(b_LINE >> 16 & 255), r0
        shll8 r0
        or #(b_LINE >> 8 & 255), r0
        shll8 r0
        or #(b_LINE >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(s_90 >> 24), r0
        shll8 r0
        or #(s_90 >> 16 & 255), r0
        shll8 r0
        or #(s_90 >> 8 & 255), r0
        shll8 r0
        or #(s_90 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_same >> 24), r0
        shll8 r0
        or #(f_same >> 16 & 255), r0
        shll8 r0
        or #(f_same >> 8 & 255), r0
        shll8 r0
        or #(f_same >> 0 & 255), r0
        jsr @r0        ! f_same
        nop
        add #8, r15
        tst r1, r1
        bf . + 20
        mov #(L309 >> 24), r0
        shll8 r0
        or #(L309 >> 16 & 255), r0
        shll8 r0
        or #(L309 >> 8 & 255), r0
        shll8 r0
        or #(L309 >> 0 & 255), r0
        jmp @r0        ! L309
        nop
        mov #(f_room >> 24), r0
        shll8 r0
        or #(f_room >> 16 & 255), r0
        shll8 r0
        or #(f_room >> 8 & 255), r0
        shll8 r0
        or #(f_room >> 0 & 255), r0
        jsr @r0        ! f_room
        nop
        mov #1, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
L309:
        mov #(b_LINE >> 24), r0
        shll8 r0
        or #(b_LINE >> 16 & 255), r0
        shll8 r0
        or #(b_LINE >> 8 & 255), r0
        shll8 r0
        or #(b_LINE >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(s_91 >> 24), r0
        shll8 r0
        or #(s_91 >> 16 & 255), r0
        shll8 r0
        or #(s_91 >> 8 & 255), r0
        shll8 r0
        or #(s_91 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_same >> 24), r0
        shll8 r0
        or #(f_same >> 16 & 255), r0
        shll8 r0
        or #(f_same >> 8 & 255), r0
        shll8 r0
        or #(f_same >> 0 & 255), r0
        jsr @r0        ! f_same
        nop
        add #8, r15
        tst r1, r1
        bf . + 20
        mov #(L311 >> 24), r0
        shll8 r0
        or #(L311 >> 16 & 255), r0
        shll8 r0
        or #(L311 >> 8 & 255), r0
        shll8 r0
        or #(L311 >> 0 & 255), r0
        jmp @r0        ! L311
        nop
        mov #(f_load >> 24), r0
        shll8 r0
        or #(f_load >> 16 & 255), r0
        shll8 r0
        or #(f_load >> 8 & 255), r0
        shll8 r0
        or #(f_load >> 0 & 255), r0
        jsr @r0        ! f_load
        nop
        mov #1, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
L311:
        mov #(b_LINE >> 24), r0
        shll8 r0
        or #(b_LINE >> 16 & 255), r0
        shll8 r0
        or #(b_LINE >> 8 & 255), r0
        shll8 r0
        or #(b_LINE >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(s_92 >> 24), r0
        shll8 r0
        or #(s_92 >> 16 & 255), r0
        shll8 r0
        or #(s_92 >> 8 & 255), r0
        shll8 r0
        or #(s_92 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_same >> 24), r0
        shll8 r0
        or #(f_same >> 16 & 255), r0
        shll8 r0
        or #(f_same >> 8 & 255), r0
        shll8 r0
        or #(f_same >> 0 & 255), r0
        jsr @r0        ! f_same
        nop
        add #8, r15
        tst r1, r1
        bf . + 20
        mov #(L313 >> 24), r0
        shll8 r0
        or #(L313 >> 16 & 255), r0
        shll8 r0
        or #(L313 >> 8 & 255), r0
        shll8 r0
        or #(L313 >> 0 & 255), r0
        jmp @r0        ! L313
        nop
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_drop >> 24), r0
        shll8 r0
        or #(f_drop >> 16 & 255), r0
        shll8 r0
        or #(f_drop >> 8 & 255), r0
        shll8 r0
        or #(f_drop >> 0 & 255), r0
        jsr @r0        ! f_drop
        nop
        add #4, r15
        mov #1, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
L313:
        mov #(b_LINE >> 24), r0
        shll8 r0
        or #(b_LINE >> 16 & 255), r0
        shll8 r0
        or #(b_LINE >> 8 & 255), r0
        shll8 r0
        or #(b_LINE >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(s_93 >> 24), r0
        shll8 r0
        or #(s_93 >> 16 & 255), r0
        shll8 r0
        or #(s_93 >> 8 & 255), r0
        shll8 r0
        or #(s_93 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_same >> 24), r0
        shll8 r0
        or #(f_same >> 16 & 255), r0
        shll8 r0
        or #(f_same >> 8 & 255), r0
        shll8 r0
        or #(f_same >> 0 & 255), r0
        jsr @r0        ! f_same
        nop
        add #8, r15
        tst r1, r1
        bf . + 20
        mov #(L315 >> 24), r0
        shll8 r0
        or #(L315 >> 16 & 255), r0
        shll8 r0
        or #(L315 >> 8 & 255), r0
        shll8 r0
        or #(L315 >> 0 & 255), r0
        jmp @r0        ! L315
        nop
        mov #(f_tm_list >> 24), r0
        shll8 r0
        or #(f_tm_list >> 16 & 255), r0
        shll8 r0
        or #(f_tm_list >> 8 & 255), r0
        shll8 r0
        or #(f_tm_list >> 0 & 255), r0
        jsr @r0        ! f_tm_list
        nop
        mov #1, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
L315:
        mov #(b_LINE >> 24), r0
        shll8 r0
        or #(b_LINE >> 16 & 255), r0
        shll8 r0
        or #(b_LINE >> 8 & 255), r0
        shll8 r0
        or #(b_LINE >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(s_94 >> 24), r0
        shll8 r0
        or #(s_94 >> 16 & 255), r0
        shll8 r0
        or #(s_94 >> 8 & 255), r0
        shll8 r0
        or #(s_94 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_same >> 24), r0
        shll8 r0
        or #(f_same >> 16 & 255), r0
        shll8 r0
        or #(f_same >> 8 & 255), r0
        shll8 r0
        or #(f_same >> 0 & 255), r0
        jsr @r0        ! f_same
        nop
        add #8, r15
        tst r1, r1
        bf . + 20
        mov #(L317 >> 24), r0
        shll8 r0
        or #(L317 >> 16 & 255), r0
        shll8 r0
        or #(L317 >> 8 & 255), r0
        shll8 r0
        or #(L317 >> 0 & 255), r0
        jmp @r0        ! L317
        nop
        mov #(f_tm_check >> 24), r0
        shll8 r0
        or #(f_tm_check >> 16 & 255), r0
        shll8 r0
        or #(f_tm_check >> 8 & 255), r0
        shll8 r0
        or #(f_tm_check >> 0 & 255), r0
        jsr @r0        ! f_tm_check
        nop
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_putn >> 24), r0
        shll8 r0
        or #(f_putn >> 16 & 255), r0
        shll8 r0
        or #(f_putn >> 8 & 255), r0
        shll8 r0
        or #(f_putn >> 0 & 255), r0
        jsr @r0        ! f_putn
        nop
        add #4, r15
        mov #(s_95 >> 24), r0
        shll8 r0
        or #(s_95 >> 16 & 255), r0
        shll8 r0
        or #(s_95 >> 8 & 255), r0
        shll8 r0
        or #(s_95 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_say >> 24), r0
        shll8 r0
        or #(f_say >> 16 & 255), r0
        shll8 r0
        or #(f_say >> 8 & 255), r0
        shll8 r0
        or #(f_say >> 0 & 255), r0
        jsr @r0        ! f_say
        nop
        add #4, r15
        mov #1, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
L317:
        mov #(b_LINE >> 24), r0
        shll8 r0
        or #(b_LINE >> 16 & 255), r0
        shll8 r0
        or #(b_LINE >> 8 & 255), r0
        shll8 r0
        or #(b_LINE >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(s_96 >> 24), r0
        shll8 r0
        or #(s_96 >> 16 & 255), r0
        shll8 r0
        or #(s_96 >> 8 & 255), r0
        shll8 r0
        or #(s_96 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_same >> 24), r0
        shll8 r0
        or #(f_same >> 16 & 255), r0
        shll8 r0
        or #(f_same >> 8 & 255), r0
        shll8 r0
        or #(f_same >> 0 & 255), r0
        jsr @r0        ! f_same
        nop
        add #8, r15
        tst r1, r1
        bf . + 20
        mov #(L319 >> 24), r0
        shll8 r0
        or #(L319 >> 16 & 255), r0
        shll8 r0
        or #(L319 >> 8 & 255), r0
        shll8 r0
        or #(L319 >> 0 & 255), r0
        jmp @r0        ! L319
        nop
        mov #(f_trial >> 24), r0
        shll8 r0
        or #(f_trial >> 16 & 255), r0
        shll8 r0
        or #(f_trial >> 8 & 255), r0
        shll8 r0
        or #(f_trial >> 0 & 255), r0
        jsr @r0        ! f_trial
        nop
        mov #1, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
L319:
        mov #(b_LINE >> 24), r0
        shll8 r0
        or #(b_LINE >> 16 & 255), r0
        shll8 r0
        or #(b_LINE >> 8 & 255), r0
        shll8 r0
        or #(b_LINE >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(s_97 >> 24), r0
        shll8 r0
        or #(s_97 >> 16 & 255), r0
        shll8 r0
        or #(s_97 >> 8 & 255), r0
        shll8 r0
        or #(s_97 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_same >> 24), r0
        shll8 r0
        or #(f_same >> 16 & 255), r0
        shll8 r0
        or #(f_same >> 8 & 255), r0
        shll8 r0
        or #(f_same >> 0 & 255), r0
        jsr @r0        ! f_same
        nop
        add #8, r15
        tst r1, r1
        bt . + 20
        mov #(L323 >> 24), r0
        shll8 r0
        or #(L323 >> 16 & 255), r0
        shll8 r0
        or #(L323 >> 8 & 255), r0
        shll8 r0
        or #(L323 >> 0 & 255), r0
        jmp @r0        ! L323
        nop
        mov #(b_LINE >> 24), r0
        shll8 r0
        or #(b_LINE >> 16 & 255), r0
        shll8 r0
        or #(b_LINE >> 8 & 255), r0
        shll8 r0
        or #(b_LINE >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(s_98 >> 24), r0
        shll8 r0
        or #(s_98 >> 16 & 255), r0
        shll8 r0
        or #(s_98 >> 8 & 255), r0
        shll8 r0
        or #(s_98 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_same >> 24), r0
        shll8 r0
        or #(f_same >> 16 & 255), r0
        shll8 r0
        or #(f_same >> 8 & 255), r0
        shll8 r0
        or #(f_same >> 0 & 255), r0
        jsr @r0        ! f_same
        nop
        add #8, r15
L323:
        tst r1, r1
        bf . + 20
        mov #(L321 >> 24), r0
        shll8 r0
        or #(L321 >> 16 & 255), r0
        shll8 r0
        or #(L321 >> 8 & 255), r0
        shll8 r0
        or #(L321 >> 0 & 255), r0
        jmp @r0        ! L321
        nop
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_find >> 24), r0
        shll8 r0
        or #(f_find >> 16 & 255), r0
        shll8 r0
        or #(f_find >> 8 & 255), r0
        shll8 r0
        or #(f_find >> 0 & 255), r0
        jsr @r0        ! f_find
        nop
        add #4, r15
        mov #-12, r0
        mov.l r1, @(r0, r14)
        mov #-12, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L324 >> 24), r0
        shll8 r0
        or #(L324 >> 16 & 255), r0
        shll8 r0
        or #(L324 >> 8 & 255), r0
        shll8 r0
        or #(L324 >> 0 & 255), r0
        jmp @r0        ! L324
        nop
        mov #(s_53 >> 24), r0
        shll8 r0
        or #(s_53 >> 16 & 255), r0
        shll8 r0
        or #(s_53 >> 8 & 255), r0
        shll8 r0
        or #(s_53 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_say >> 24), r0
        shll8 r0
        or #(f_say >> 16 & 255), r0
        shll8 r0
        or #(f_say >> 8 & 255), r0
        shll8 r0
        or #(f_say >> 0 & 255), r0
        jsr @r0        ! f_say
        nop
        add #4, r15
        mov #(L325 >> 24), r0
        shll8 r0
        or #(L325 >> 16 & 255), r0
        shll8 r0
        or #(L325 >> 8 & 255), r0
        shll8 r0
        or #(L325 >> 0 & 255), r0
        jmp @r0        ! L325
        nop
L324:
        mov #(b_LINE >> 24), r0
        shll8 r0
        or #(b_LINE >> 16 & 255), r0
        shll8 r0
        or #(b_LINE >> 8 & 255), r0
        shll8 r0
        or #(b_LINE >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(s_98 >> 24), r0
        shll8 r0
        or #(s_98 >> 16 & 255), r0
        shll8 r0
        or #(s_98 >> 8 & 255), r0
        shll8 r0
        or #(s_98 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_same >> 24), r0
        shll8 r0
        or #(f_same >> 16 & 255), r0
        shll8 r0
        or #(f_same >> 8 & 255), r0
        shll8 r0
        or #(f_same >> 0 & 255), r0
        jsr @r0        ! f_same
        nop
        add #8, r15
        tst r1, r1
        bf . + 20
        mov #(L326 >> 24), r0
        shll8 r0
        or #(L326 >> 16 & 255), r0
        shll8 r0
        or #(L326 >> 8 & 255), r0
        shll8 r0
        or #(L326 >> 0 & 255), r0
        jmp @r0        ! L326
        nop
        mov #(s_99 >> 24), r0
        shll8 r0
        or #(s_99 >> 16 & 255), r0
        shll8 r0
        or #(s_99 >> 8 & 255), r0
        shll8 r0
        or #(s_99 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_puts >> 24), r0
        shll8 r0
        or #(f_puts >> 16 & 255), r0
        shll8 r0
        or #(f_puts >> 8 & 255), r0
        shll8 r0
        or #(f_puts >> 0 & 255), r0
        jsr @r0        ! f_puts
        nop
        add #4, r15
        mov #-12, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r1), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_puts >> 24), r0
        shll8 r0
        or #(f_puts >> 16 & 255), r0
        shll8 r0
        or #(f_puts >> 8 & 255), r0
        shll8 r0
        or #(f_puts >> 0 & 255), r0
        jsr @r0        ! f_puts
        nop
        add #4, r15
        mov #(s_100 >> 24), r0
        shll8 r0
        or #(s_100 >> 16 & 255), r0
        shll8 r0
        or #(s_100 >> 8 & 255), r0
        shll8 r0
        or #(s_100 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_puts >> 24), r0
        shll8 r0
        or #(f_puts >> 16 & 255), r0
        shll8 r0
        or #(f_puts >> 8 & 255), r0
        shll8 r0
        or #(f_puts >> 0 & 255), r0
        jsr @r0        ! f_puts
        nop
        add #4, r15
        mov #-12, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #4, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.l @(0, r1), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_puts >> 24), r0
        shll8 r0
        or #(f_puts >> 16 & 255), r0
        shll8 r0
        or #(f_puts >> 8 & 255), r0
        shll8 r0
        or #(f_puts >> 0 & 255), r0
        jsr @r0        ! f_puts
        nop
        add #4, r15
        mov #(s_101 >> 24), r0
        shll8 r0
        or #(s_101 >> 16 & 255), r0
        shll8 r0
        or #(s_101 >> 8 & 255), r0
        shll8 r0
        or #(s_101 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_puts >> 24), r0
        shll8 r0
        or #(f_puts >> 16 & 255), r0
        shll8 r0
        or #(f_puts >> 8 & 255), r0
        shll8 r0
        or #(f_puts >> 0 & 255), r0
        jsr @r0        ! f_puts
        nop
        add #4, r15
        mov #-12, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #8, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.l @(0, r1), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_say >> 24), r0
        shll8 r0
        or #(f_say >> 16 & 255), r0
        shll8 r0
        or #(f_say >> 8 & 255), r0
        shll8 r0
        or #(f_say >> 0 & 255), r0
        jsr @r0        ! f_say
        nop
        add #4, r15
        mov #(L327 >> 24), r0
        shll8 r0
        or #(L327 >> 16 & 255), r0
        shll8 r0
        or #(L327 >> 8 & 255), r0
        shll8 r0
        or #(L327 >> 0 & 255), r0
        jmp @r0        ! L327
        nop
L326:
        mov #-12, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #12, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.l @(0, r1), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L328 >> 24), r0
        shll8 r0
        or #(L328 >> 16 & 255), r0
        shll8 r0
        or #(L328 >> 8 & 255), r0
        shll8 r0
        or #(L328 >> 0 & 255), r0
        jmp @r0        ! L328
        nop
        mov #(s_102 >> 24), r0
        shll8 r0
        or #(s_102 >> 16 & 255), r0
        shll8 r0
        or #(s_102 >> 8 & 255), r0
        shll8 r0
        or #(s_102 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_say >> 24), r0
        shll8 r0
        or #(f_say >> 16 & 255), r0
        shll8 r0
        or #(f_say >> 8 & 255), r0
        shll8 r0
        or #(f_say >> 0 & 255), r0
        jsr @r0        ! f_say
        nop
        add #4, r15
        mov #(L329 >> 24), r0
        shll8 r0
        or #(L329 >> 16 & 255), r0
        shll8 r0
        or #(L329 >> 8 & 255), r0
        shll8 r0
        or #(L329 >> 0 & 255), r0
        jmp @r0        ! L329
        nop
L328:
        mov #-12, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #12, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov.l @(0, r1), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_say >> 24), r0
        shll8 r0
        or #(f_say >> 16 & 255), r0
        shll8 r0
        or #(f_say >> 8 & 255), r0
        shll8 r0
        or #(f_say >> 0 & 255), r0
        jsr @r0        ! f_say
        nop
        add #4, r15
L329:
L327:
L325:
        mov #1, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
L321:
        mov #(b_LINE >> 24), r0
        shll8 r0
        or #(b_LINE >> 16 & 255), r0
        shll8 r0
        or #(b_LINE >> 8 & 255), r0
        shll8 r0
        or #(b_LINE >> 0 & 255), r0
        mov r0, r1
        mov #-8, r0
        mov.l r1, @(r0, r14)
        mov #(b_LINE >> 24), r0
        shll8 r0
        or #(b_LINE >> 16 & 255), r0
        shll8 r0
        or #(b_LINE >> 8 & 255), r0
        shll8 r0
        or #(b_LINE >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(s_103 >> 24), r0
        shll8 r0
        or #(s_103 >> 16 & 255), r0
        shll8 r0
        or #(s_103 >> 8 & 255), r0
        shll8 r0
        or #(s_103 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_same >> 24), r0
        shll8 r0
        or #(f_same >> 16 & 255), r0
        shll8 r0
        or #(f_same >> 8 & 255), r0
        shll8 r0
        or #(f_same >> 0 & 255), r0
        jsr @r0        ! f_same
        nop
        add #8, r15
        tst r1, r1
        bf . + 20
        mov #(L330 >> 24), r0
        shll8 r0
        or #(L330 >> 16 & 255), r0
        shll8 r0
        or #(L330 >> 8 & 255), r0
        shll8 r0
        or #(L330 >> 0 & 255), r0
        jmp @r0        ! L330
        nop
        mov #-4, r0
        mov.l @(r0, r14), r1
        mov #-8, r0
        mov.l r1, @(r0, r14)
L332:
        mov #-4, r0
        mov.l @(r0, r14), r1
        mov.b @r1, r1
        extu.b r1, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        add #-1, r1
        neg r1, r1
        tst r1, r1
        bf . + 20
        mov #(L334 >> 24), r0
        shll8 r0
        or #(L334 >> 16 & 255), r0
        shll8 r0
        or #(L334 >> 8 & 255), r0
        shll8 r0
        or #(L334 >> 0 & 255), r0
        jmp @r0        ! L334
        nop
        mov #-4, r0
        mov.l @(r0, r14), r1
        mov.b @r1, r1
        extu.b r1, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #32, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        add #-1, r1
        neg r1, r1
L334:
        tst r1, r1
        bf . + 20
        mov #(L333 >> 24), r0
        shll8 r0
        or #(L333 >> 16 & 255), r0
        shll8 r0
        or #(L333 >> 8 & 255), r0
        shll8 r0
        or #(L333 >> 0 & 255), r0
        jmp @r0        ! L333
        nop
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #1, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov #-4, r0
        mov.l r1, @(r0, r14)
        mov #(L332 >> 24), r0
        shll8 r0
        or #(L332 >> 16 & 255), r0
        shll8 r0
        or #(L332 >> 8 & 255), r0
        shll8 r0
        or #(L332 >> 0 & 255), r0
        jmp @r0        ! L332
        nop
L333:
        mov #-4, r0
        mov.l @(r0, r14), r1
        mov.b @r1, r1
        extu.b r1, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #32, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L335 >> 24), r0
        shll8 r0
        or #(L335 >> 16 & 255), r0
        shll8 r0
        or #(L335 >> 8 & 255), r0
        shll8 r0
        or #(L335 >> 0 & 255), r0
        jmp @r0        ! L335
        nop
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        mov.b r1, @r2
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #1, r1
        mov.l @(0, r15), r2
        add #4, r15
        add r2, r1
        mov #-4, r0
        mov.l r1, @(r0, r14)
L335:
L330:
        mov #-8, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_find >> 24), r0
        shll8 r0
        or #(f_find >> 16 & 255), r0
        shll8 r0
        or #(f_find >> 8 & 255), r0
        shll8 r0
        or #(f_find >> 0 & 255), r0
        jsr @r0        ! f_find
        nop
        add #4, r15
        mov #-12, r0
        mov.l r1, @(r0, r14)
        mov #-12, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L337 >> 24), r0
        shll8 r0
        or #(L337 >> 16 & 255), r0
        shll8 r0
        or #(L337 >> 8 & 255), r0
        shll8 r0
        or #(L337 >> 0 & 255), r0
        jmp @r0        ! L337
        nop
        mov #(s_104 >> 24), r0
        shll8 r0
        or #(s_104 >> 16 & 255), r0
        shll8 r0
        or #(s_104 >> 8 & 255), r0
        shll8 r0
        or #(s_104 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_say >> 24), r0
        shll8 r0
        or #(f_say >> 16 & 255), r0
        shll8 r0
        or #(f_say >> 8 & 255), r0
        shll8 r0
        or #(f_say >> 0 & 255), r0
        jsr @r0        ! f_say
        nop
        add #4, r15
        mov #1, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
L337:
        mov #-12, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #-4, r0
        mov.l @(r0, r14), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_run >> 24), r0
        shll8 r0
        or #(f_run >> 16 & 255), r0
        shll8 r0
        or #(f_run >> 8 & 255), r0
        shll8 r0
        or #(f_run >> 0 & 255), r0
        jsr @r0        ! f_run
        nop
        add #8, r15
        mov #1, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
f_main:
        add #-8, r15
        sts pr, r3
        mov.l r3, @(4, r15)
        mov.l r14, @(0, r15)
        mov r15, r14
        mov #(s_105 >> 24), r0
        shll8 r0
        or #(s_105 >> 16 & 255), r0
        shll8 r0
        or #(s_105 >> 8 & 255), r0
        shll8 r0
        or #(s_105 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(s_106 >> 24), r0
        shll8 r0
        or #(s_106 >> 16 & 255), r0
        shll8 r0
        or #(s_106 >> 8 & 255), r0
        shll8 r0
        or #(s_106 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(s_107 >> 24), r0
        shll8 r0
        or #(s_107 >> 16 & 255), r0
        shll8 r0
        or #(s_107 >> 8 & 255), r0
        shll8 r0
        or #(s_107 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(s_108 >> 24), r0
        shll8 r0
        or #(s_108 >> 16 & 255), r0
        shll8 r0
        or #(s_108 >> 8 & 255), r0
        shll8 r0
        or #(s_108 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_put >> 24), r0
        shll8 r0
        or #(f_put >> 16 & 255), r0
        shll8 r0
        or #(f_put >> 8 & 255), r0
        shll8 r0
        or #(f_put >> 0 & 255), r0
        jsr @r0        ! f_put
        nop
        add #20, r15
        mov #(s_109 >> 24), r0
        shll8 r0
        or #(s_109 >> 16 & 255), r0
        shll8 r0
        or #(s_109 >> 8 & 255), r0
        shll8 r0
        or #(s_109 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(s_106 >> 24), r0
        shll8 r0
        or #(s_106 >> 16 & 255), r0
        shll8 r0
        or #(s_106 >> 8 & 255), r0
        shll8 r0
        or #(s_106 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(s_110 >> 24), r0
        shll8 r0
        or #(s_110 >> 16 & 255), r0
        shll8 r0
        or #(s_110 >> 8 & 255), r0
        shll8 r0
        or #(s_110 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(s_111 >> 24), r0
        shll8 r0
        or #(s_111 >> 16 & 255), r0
        shll8 r0
        or #(s_111 >> 8 & 255), r0
        shll8 r0
        or #(s_111 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_put >> 24), r0
        shll8 r0
        or #(f_put >> 16 & 255), r0
        shll8 r0
        or #(f_put >> 8 & 255), r0
        shll8 r0
        or #(f_put >> 0 & 255), r0
        jsr @r0        ! f_put
        nop
        add #20, r15
        mov #(s_112 >> 24), r0
        shll8 r0
        or #(s_112 >> 16 & 255), r0
        shll8 r0
        or #(s_112 >> 8 & 255), r0
        shll8 r0
        or #(s_112 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(s_113 >> 24), r0
        shll8 r0
        or #(s_113 >> 16 & 255), r0
        shll8 r0
        or #(s_113 >> 8 & 255), r0
        shll8 r0
        or #(s_113 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(s_114 >> 24), r0
        shll8 r0
        or #(s_114 >> 16 & 255), r0
        shll8 r0
        or #(s_114 >> 8 & 255), r0
        shll8 r0
        or #(s_114 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_hello >> 24), r0
        shll8 r0
        or #(f_hello >> 16 & 255), r0
        shll8 r0
        or #(f_hello >> 8 & 255), r0
        shll8 r0
        or #(f_hello >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_put >> 24), r0
        shll8 r0
        or #(f_put >> 16 & 255), r0
        shll8 r0
        or #(f_put >> 8 & 255), r0
        shll8 r0
        or #(f_put >> 0 & 255), r0
        jsr @r0        ! f_put
        nop
        add #20, r15
        mov #(s_115 >> 24), r0
        shll8 r0
        or #(s_115 >> 16 & 255), r0
        shll8 r0
        or #(s_115 >> 8 & 255), r0
        shll8 r0
        or #(s_115 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(s_113 >> 24), r0
        shll8 r0
        or #(s_113 >> 16 & 255), r0
        shll8 r0
        or #(s_113 >> 8 & 255), r0
        shll8 r0
        or #(s_113 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(s_116 >> 24), r0
        shll8 r0
        or #(s_116 >> 16 & 255), r0
        shll8 r0
        or #(s_116 >> 8 & 255), r0
        shll8 r0
        or #(s_116 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_primes >> 24), r0
        shll8 r0
        or #(f_primes >> 16 & 255), r0
        shll8 r0
        or #(f_primes >> 8 & 255), r0
        shll8 r0
        or #(f_primes >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_put >> 24), r0
        shll8 r0
        or #(f_put >> 16 & 255), r0
        shll8 r0
        or #(f_put >> 8 & 255), r0
        shll8 r0
        or #(f_put >> 0 & 255), r0
        jsr @r0        ! f_put
        nop
        add #20, r15
        mov #(s_117 >> 24), r0
        shll8 r0
        or #(s_117 >> 16 & 255), r0
        shll8 r0
        or #(s_117 >> 8 & 255), r0
        shll8 r0
        or #(s_117 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(s_113 >> 24), r0
        shll8 r0
        or #(s_113 >> 16 & 255), r0
        shll8 r0
        or #(s_113 >> 8 & 255), r0
        shll8 r0
        or #(s_113 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(s_118 >> 24), r0
        shll8 r0
        or #(s_118 >> 16 & 255), r0
        shll8 r0
        or #(s_118 >> 8 & 255), r0
        shll8 r0
        or #(s_118 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_fib >> 24), r0
        shll8 r0
        or #(f_fib >> 16 & 255), r0
        shll8 r0
        or #(f_fib >> 8 & 255), r0
        shll8 r0
        or #(f_fib >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_put >> 24), r0
        shll8 r0
        or #(f_put >> 16 & 255), r0
        shll8 r0
        or #(f_put >> 8 & 255), r0
        shll8 r0
        or #(f_put >> 0 & 255), r0
        jsr @r0        ! f_put
        nop
        add #20, r15
        mov #(s_119 >> 24), r0
        shll8 r0
        or #(s_119 >> 16 & 255), r0
        shll8 r0
        or #(s_119 >> 8 & 255), r0
        shll8 r0
        or #(s_119 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(s_113 >> 24), r0
        shll8 r0
        or #(s_113 >> 16 & 255), r0
        shll8 r0
        or #(s_113 >> 8 & 255), r0
        shll8 r0
        or #(s_113 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(s_120 >> 24), r0
        shll8 r0
        or #(s_120 >> 16 & 255), r0
        shll8 r0
        or #(s_120 >> 8 & 255), r0
        shll8 r0
        or #(s_120 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_total >> 24), r0
        shll8 r0
        or #(f_total >> 16 & 255), r0
        shll8 r0
        or #(f_total >> 8 & 255), r0
        shll8 r0
        or #(f_total >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_put >> 24), r0
        shll8 r0
        or #(f_put >> 16 & 255), r0
        shll8 r0
        or #(f_put >> 8 & 255), r0
        shll8 r0
        or #(f_put >> 0 & 255), r0
        jsr @r0        ! f_put
        nop
        add #20, r15
        mov #(s_121 >> 24), r0
        shll8 r0
        or #(s_121 >> 16 & 255), r0
        shll8 r0
        or #(s_121 >> 8 & 255), r0
        shll8 r0
        or #(s_121 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(s_113 >> 24), r0
        shll8 r0
        or #(s_113 >> 16 & 255), r0
        shll8 r0
        or #(s_113 >> 8 & 255), r0
        shll8 r0
        or #(s_113 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(s_122 >> 24), r0
        shll8 r0
        or #(s_122 >> 16 & 255), r0
        shll8 r0
        or #(s_122 >> 8 & 255), r0
        shll8 r0
        or #(s_122 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_hanoi >> 24), r0
        shll8 r0
        or #(f_hanoi >> 16 & 255), r0
        shll8 r0
        or #(f_hanoi >> 8 & 255), r0
        shll8 r0
        or #(f_hanoi >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_put >> 24), r0
        shll8 r0
        or #(f_put >> 16 & 255), r0
        shll8 r0
        or #(f_put >> 8 & 255), r0
        shll8 r0
        or #(f_put >> 0 & 255), r0
        jsr @r0        ! f_put
        nop
        add #20, r15
        mov #(s_123 >> 24), r0
        shll8 r0
        or #(s_123 >> 16 & 255), r0
        shll8 r0
        or #(s_123 >> 8 & 255), r0
        shll8 r0
        or #(s_123 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(s_113 >> 24), r0
        shll8 r0
        or #(s_113 >> 16 & 255), r0
        shll8 r0
        or #(s_113 >> 8 & 255), r0
        shll8 r0
        or #(s_113 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(s_124 >> 24), r0
        shll8 r0
        or #(s_124 >> 16 & 255), r0
        shll8 r0
        or #(s_124 >> 8 & 255), r0
        shll8 r0
        or #(s_124 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_sort >> 24), r0
        shll8 r0
        or #(f_sort >> 16 & 255), r0
        shll8 r0
        or #(f_sort >> 8 & 255), r0
        shll8 r0
        or #(f_sort >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_put >> 24), r0
        shll8 r0
        or #(f_put >> 16 & 255), r0
        shll8 r0
        or #(f_put >> 8 & 255), r0
        shll8 r0
        or #(f_put >> 0 & 255), r0
        jsr @r0        ! f_put
        nop
        add #20, r15
        mov #(s_125 >> 24), r0
        shll8 r0
        or #(s_125 >> 16 & 255), r0
        shll8 r0
        or #(s_125 >> 8 & 255), r0
        shll8 r0
        or #(s_125 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(s_113 >> 24), r0
        shll8 r0
        or #(s_113 >> 16 & 255), r0
        shll8 r0
        or #(s_113 >> 8 & 255), r0
        shll8 r0
        or #(s_113 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(s_126 >> 24), r0
        shll8 r0
        or #(s_126 >> 16 & 255), r0
        shll8 r0
        or #(s_126 >> 8 & 255), r0
        shll8 r0
        or #(s_126 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_bits >> 24), r0
        shll8 r0
        or #(f_bits >> 16 & 255), r0
        shll8 r0
        or #(f_bits >> 8 & 255), r0
        shll8 r0
        or #(f_bits >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_put >> 24), r0
        shll8 r0
        or #(f_put >> 16 & 255), r0
        shll8 r0
        or #(f_put >> 8 & 255), r0
        shll8 r0
        or #(f_put >> 0 & 255), r0
        jsr @r0        ! f_put
        nop
        add #20, r15
        mov #(s_72 >> 24), r0
        shll8 r0
        or #(s_72 >> 16 & 255), r0
        shll8 r0
        or #(s_72 >> 8 & 255), r0
        shll8 r0
        or #(s_72 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(s_113 >> 24), r0
        shll8 r0
        or #(s_113 >> 16 & 255), r0
        shll8 r0
        or #(s_113 >> 8 & 255), r0
        shll8 r0
        or #(s_113 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(s_127 >> 24), r0
        shll8 r0
        or #(s_127 >> 16 & 255), r0
        shll8 r0
        or #(s_127 >> 8 & 255), r0
        shll8 r0
        or #(s_127 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_echo >> 24), r0
        shll8 r0
        or #(f_echo >> 16 & 255), r0
        shll8 r0
        or #(f_echo >> 8 & 255), r0
        shll8 r0
        or #(f_echo >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_put >> 24), r0
        shll8 r0
        or #(f_put >> 16 & 255), r0
        shll8 r0
        or #(f_put >> 8 & 255), r0
        shll8 r0
        or #(f_put >> 0 & 255), r0
        jsr @r0        ! f_put
        nop
        add #20, r15
        mov #(f_nl >> 24), r0
        shll8 r0
        or #(f_nl >> 16 & 255), r0
        shll8 r0
        or #(f_nl >> 8 & 255), r0
        shll8 r0
        or #(f_nl >> 0 & 255), r0
        jsr @r0        ! f_nl
        nop
        mov #(b_SLOTS >> 24), r0
        shll8 r0
        or #(b_SLOTS >> 16 & 255), r0
        shll8 r0
        or #(b_SLOTS >> 8 & 255), r0
        shll8 r0
        or #(b_SLOTS >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #4, r0
        shll8 r0
        shll8 r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_tm_start >> 24), r0
        shll8 r0
        or #(f_tm_start >> 16 & 255), r0
        shll8 r0
        or #(f_tm_start >> 8 & 255), r0
        shll8 r0
        or #(f_tm_start >> 0 & 255), r0
        jsr @r0        ! f_tm_start
        nop
        add #8, r15
        mov #(s_128 >> 24), r0
        shll8 r0
        or #(s_128 >> 16 & 255), r0
        shll8 r0
        or #(s_128 >> 8 & 255), r0
        shll8 r0
        or #(s_128 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_puts >> 24), r0
        shll8 r0
        or #(f_puts >> 16 & 255), r0
        shll8 r0
        or #(f_puts >> 8 & 255), r0
        shll8 r0
        or #(f_puts >> 0 & 255), r0
        jsr @r0        ! f_puts
        nop
        add #4, r15
        mov #(s_0 >> 24), r0
        shll8 r0
        or #(s_0 >> 16 & 255), r0
        shll8 r0
        or #(s_0 >> 8 & 255), r0
        shll8 r0
        or #(s_0 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_say >> 24), r0
        shll8 r0
        or #(f_say >> 16 & 255), r0
        shll8 r0
        or #(f_say >> 8 & 255), r0
        shll8 r0
        or #(f_say >> 0 & 255), r0
        jsr @r0        ! f_say
        nop
        add #4, r15
        mov #(s_129 >> 24), r0
        shll8 r0
        or #(s_129 >> 16 & 255), r0
        shll8 r0
        or #(s_129 >> 8 & 255), r0
        shll8 r0
        or #(s_129 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_puts >> 24), r0
        shll8 r0
        or #(f_puts >> 16 & 255), r0
        shll8 r0
        or #(f_puts >> 8 & 255), r0
        shll8 r0
        or #(f_puts >> 0 & 255), r0
        jsr @r0        ! f_puts
        nop
        add #4, r15
        mov #(g_COUNT >> 24), r0
        shll8 r0
        or #(g_COUNT >> 16 & 255), r0
        shll8 r0
        or #(g_COUNT >> 8 & 255), r0
        shll8 r0
        or #(g_COUNT >> 0 & 255), r0
        mov r0, r3
        mov.l @(0, r3), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_putn >> 24), r0
        shll8 r0
        or #(f_putn >> 16 & 255), r0
        shll8 r0
        or #(f_putn >> 8 & 255), r0
        shll8 r0
        or #(f_putn >> 0 & 255), r0
        jsr @r0        ! f_putn
        nop
        add #4, r15
        mov #(s_130 >> 24), r0
        shll8 r0
        or #(s_130 >> 16 & 255), r0
        shll8 r0
        or #(s_130 >> 8 & 255), r0
        shll8 r0
        or #(s_130 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_say >> 24), r0
        shll8 r0
        or #(f_say >> 16 & 255), r0
        shll8 r0
        or #(f_say >> 8 & 255), r0
        shll8 r0
        or #(f_say >> 0 & 255), r0
        jsr @r0        ! f_say
        nop
        add #4, r15
        mov #(s_131 >> 24), r0
        shll8 r0
        or #(s_131 >> 16 & 255), r0
        shll8 r0
        or #(s_131 >> 8 & 255), r0
        shll8 r0
        or #(s_131 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_puts >> 24), r0
        shll8 r0
        or #(f_puts >> 16 & 255), r0
        shll8 r0
        or #(f_puts >> 8 & 255), r0
        shll8 r0
        or #(f_puts >> 0 & 255), r0
        jsr @r0        ! f_puts
        nop
        add #4, r15
        mov #(g_TM_BYTES >> 24), r0
        shll8 r0
        or #(g_TM_BYTES >> 16 & 255), r0
        shll8 r0
        or #(g_TM_BYTES >> 8 & 255), r0
        shll8 r0
        or #(g_TM_BYTES >> 0 & 255), r0
        mov r0, r3
        mov.l @(0, r3), r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_putn >> 24), r0
        shll8 r0
        or #(f_putn >> 16 & 255), r0
        shll8 r0
        or #(f_putn >> 8 & 255), r0
        shll8 r0
        or #(f_putn >> 0 & 255), r0
        jsr @r0        ! f_putn
        nop
        add #4, r15
        mov #(s_132 >> 24), r0
        shll8 r0
        or #(s_132 >> 16 & 255), r0
        shll8 r0
        or #(s_132 >> 8 & 255), r0
        shll8 r0
        or #(s_132 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_say >> 24), r0
        shll8 r0
        or #(f_say >> 16 & 255), r0
        shll8 r0
        or #(f_say >> 8 & 255), r0
        shll8 r0
        or #(f_say >> 0 & 255), r0
        jsr @r0        ! f_say
        nop
        add #4, r15
        mov #(f_selftest >> 24), r0
        shll8 r0
        or #(f_selftest >> 16 & 255), r0
        shll8 r0
        or #(f_selftest >> 8 & 255), r0
        shll8 r0
        or #(f_selftest >> 0 & 255), r0
        jsr @r0        ! f_selftest
        nop
L339:
        mov #(s_133 >> 24), r0
        shll8 r0
        or #(s_133 >> 16 & 255), r0
        shll8 r0
        or #(s_133 >> 8 & 255), r0
        shll8 r0
        or #(s_133 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_puts >> 24), r0
        shll8 r0
        or #(f_puts >> 16 & 255), r0
        shll8 r0
        or #(f_puts >> 8 & 255), r0
        shll8 r0
        or #(f_puts >> 0 & 255), r0
        jsr @r0        ! f_puts
        nop
        add #4, r15
        mov #(f_readline >> 24), r0
        shll8 r0
        or #(f_readline >> 16 & 255), r0
        shll8 r0
        or #(f_readline >> 8 & 255), r0
        shll8 r0
        or #(f_readline >> 0 & 255), r0
        jsr @r0        ! f_readline
        nop
        mov #(f_command >> 24), r0
        shll8 r0
        or #(f_command >> 16 & 255), r0
        shll8 r0
        or #(f_command >> 8 & 255), r0
        shll8 r0
        or #(f_command >> 0 & 255), r0
        jsr @r0        ! f_command
        nop
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #0, r1
        mov.l @(0, r15), r2
        add #4, r15
        cmp/eq r1, r2
        movt r1
        tst r1, r1
        bf . + 20
        mov #(L341 >> 24), r0
        shll8 r0
        or #(L341 >> 16 & 255), r0
        shll8 r0
        or #(L341 >> 8 & 255), r0
        shll8 r0
        or #(L341 >> 0 & 255), r0
        jmp @r0        ! L341
        nop
        mov #(L340 >> 24), r0
        shll8 r0
        or #(L340 >> 16 & 255), r0
        shll8 r0
        or #(L340 >> 8 & 255), r0
        shll8 r0
        or #(L340 >> 0 & 255), r0
        jmp @r0        ! L340
        nop
L341:
        mov #(L339 >> 24), r0
        shll8 r0
        or #(L339 >> 16 & 255), r0
        shll8 r0
        or #(L339 >> 8 & 255), r0
        shll8 r0
        or #(L339 >> 0 & 255), r0
        jmp @r0        ! L339
        nop
L340:
        mov #(s_134 >> 24), r0
        shll8 r0
        or #(s_134 >> 16 & 255), r0
        shll8 r0
        or #(s_134 >> 8 & 255), r0
        shll8 r0
        or #(s_134 >> 0 & 255), r0
        mov r0, r1
        add #-4, r15
        mov.l r1, @(0, r15)
        mov #(f_say >> 24), r0
        shll8 r0
        or #(f_say >> 16 & 255), r0
        shll8 r0
        or #(f_say >> 8 & 255), r0
        shll8 r0
        or #(f_say >> 0 & 255), r0
        jsr @r0        ! f_say
        nop
        add #4, r15
        mov #(halted >> 24), r0
        shll8 r0
        or #(halted >> 16 & 255), r0
        shll8 r0
        or #(halted >> 8 & 255), r0
        shll8 r0
        or #(halted >> 0 & 255), r0
        jmp @r0        ! halted
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
        .balign 8
s_0:
        .ascii "SuperH SH-4"; .byte 0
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
