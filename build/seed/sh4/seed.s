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
f_puts:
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
        mov #(L13 >> 24), r0
        shll8 r0
        or #(L13 >> 16 & 255), r0
        shll8 r0
        or #(L13 >> 8 & 255), r0
        shll8 r0
        or #(L13 >> 0 & 255), r0
        jmp @r0        ! L13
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
L13:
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
        mov #(L15 >> 24), r0
        shll8 r0
        or #(L15 >> 16 & 255), r0
        shll8 r0
        or #(L15 >> 8 & 255), r0
        shll8 r0
        or #(L15 >> 0 & 255), r0
        jmp @r0        ! L15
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
L15:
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
L17:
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
        mov #(L19 >> 24), r0
        shll8 r0
        or #(L19 >> 16 & 255), r0
        shll8 r0
        or #(L19 >> 8 & 255), r0
        shll8 r0
        or #(L19 >> 0 & 255), r0
        jmp @r0        ! L19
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
L19:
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
        mov #(L17 >> 24), r0
        shll8 r0
        or #(L17 >> 16 & 255), r0
        shll8 r0
        or #(L17 >> 8 & 255), r0
        shll8 r0
        or #(L17 >> 0 & 255), r0
        jmp @r0        ! L17
        nop
L18:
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
L20:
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
        mov #(L21 >> 24), r0
        shll8 r0
        or #(L21 >> 16 & 255), r0
        shll8 r0
        or #(L21 >> 8 & 255), r0
        shll8 r0
        or #(L21 >> 0 & 255), r0
        jmp @r0        ! L21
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
        mov #(L20 >> 24), r0
        shll8 r0
        or #(L20 >> 16 & 255), r0
        shll8 r0
        or #(L20 >> 8 & 255), r0
        shll8 r0
        or #(L20 >> 0 & 255), r0
        jmp @r0        ! L20
        nop
L21:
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
L22:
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
        mov #(L24 >> 24), r0
        shll8 r0
        or #(L24 >> 16 & 255), r0
        shll8 r0
        or #(L24 >> 8 & 255), r0
        shll8 r0
        or #(L24 >> 0 & 255), r0
        jmp @r0        ! L24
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
L23:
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
        mov #(L22 >> 24), r0
        shll8 r0
        or #(L22 >> 16 & 255), r0
        shll8 r0
        or #(L22 >> 8 & 255), r0
        shll8 r0
        or #(L22 >> 0 & 255), r0
        jmp @r0        ! L22
        nop
L24:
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
        mov #(L25 >> 24), r0
        shll8 r0
        or #(L25 >> 16 & 255), r0
        shll8 r0
        or #(L25 >> 8 & 255), r0
        shll8 r0
        or #(L25 >> 0 & 255), r0
        jmp @r0        ! L25
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
L25:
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
L27:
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
        mov #(L29 >> 24), r0
        shll8 r0
        or #(L29 >> 16 & 255), r0
        shll8 r0
        or #(L29 >> 8 & 255), r0
        shll8 r0
        or #(L29 >> 0 & 255), r0
        jmp @r0        ! L29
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
        mov #(L30 >> 24), r0
        shll8 r0
        or #(L30 >> 16 & 255), r0
        shll8 r0
        or #(L30 >> 8 & 255), r0
        shll8 r0
        or #(L30 >> 0 & 255), r0
        jmp @r0        ! L30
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
L30:
L28:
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
        mov #(L27 >> 24), r0
        shll8 r0
        or #(L27 >> 16 & 255), r0
        shll8 r0
        or #(L27 >> 8 & 255), r0
        shll8 r0
        or #(L27 >> 0 & 255), r0
        jmp @r0        ! L27
        nop
L29:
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
        mov #(L32 >> 24), r0
        shll8 r0
        or #(L32 >> 16 & 255), r0
        shll8 r0
        or #(L32 >> 8 & 255), r0
        shll8 r0
        or #(L32 >> 0 & 255), r0
        jmp @r0        ! L32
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
L32:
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
L34:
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
        mov #(L36 >> 24), r0
        shll8 r0
        or #(L36 >> 16 & 255), r0
        shll8 r0
        or #(L36 >> 8 & 255), r0
        shll8 r0
        or #(L36 >> 0 & 255), r0
        jmp @r0        ! L36
        nop
        mov #2, r1
        mov #-8, r0
        mov.l r1, @(r0, r14)
        mov #1, r1
        mov #-12, r0
        mov.l r1, @(r0, r14)
L37:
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
        mov #(L38 >> 24), r0
        shll8 r0
        or #(L38 >> 16 & 255), r0
        shll8 r0
        or #(L38 >> 8 & 255), r0
        shll8 r0
        or #(L38 >> 0 & 255), r0
        jmp @r0        ! L38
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
        mov #(L39 >> 24), r0
        shll8 r0
        or #(L39 >> 16 & 255), r0
        shll8 r0
        or #(L39 >> 8 & 255), r0
        shll8 r0
        or #(L39 >> 0 & 255), r0
        jmp @r0        ! L39
        nop
        mov #0, r1
        mov #-12, r0
        mov.l r1, @(r0, r14)
        mov #(L38 >> 24), r0
        shll8 r0
        or #(L38 >> 16 & 255), r0
        shll8 r0
        or #(L38 >> 8 & 255), r0
        shll8 r0
        or #(L38 >> 0 & 255), r0
        jmp @r0        ! L38
        nop
L39:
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
        mov #(L37 >> 24), r0
        shll8 r0
        or #(L37 >> 16 & 255), r0
        shll8 r0
        or #(L37 >> 8 & 255), r0
        shll8 r0
        or #(L37 >> 0 & 255), r0
        jmp @r0        ! L37
        nop
L38:
        mov #-12, r0
        mov.l @(r0, r14), r1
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
L41:
L35:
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
        mov #(L34 >> 24), r0
        shll8 r0
        or #(L34 >> 16 & 255), r0
        shll8 r0
        or #(L34 >> 8 & 255), r0
        shll8 r0
        or #(L34 >> 0 & 255), r0
        jmp @r0        ! L34
        nop
L36:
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
L43:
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
        mov #(L45 >> 24), r0
        shll8 r0
        or #(L45 >> 16 & 255), r0
        shll8 r0
        or #(L45 >> 8 & 255), r0
        shll8 r0
        or #(L45 >> 0 & 255), r0
        jmp @r0        ! L45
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
L44:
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
        mov #(L43 >> 24), r0
        shll8 r0
        or #(L43 >> 16 & 255), r0
        shll8 r0
        or #(L43 >> 8 & 255), r0
        shll8 r0
        or #(L43 >> 0 & 255), r0
        jmp @r0        ! L43
        nop
L45:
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
L46:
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
        mov #(L48 >> 24), r0
        shll8 r0
        or #(L48 >> 16 & 255), r0
        shll8 r0
        or #(L48 >> 8 & 255), r0
        shll8 r0
        or #(L48 >> 0 & 255), r0
        jmp @r0        ! L48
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
L47:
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
        mov #(L46 >> 24), r0
        shll8 r0
        or #(L46 >> 16 & 255), r0
        shll8 r0
        or #(L46 >> 8 & 255), r0
        shll8 r0
        or #(L46 >> 0 & 255), r0
        jmp @r0        ! L46
        nop
L48:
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
        mov #(L49 >> 24), r0
        shll8 r0
        or #(L49 >> 16 & 255), r0
        shll8 r0
        or #(L49 >> 8 & 255), r0
        shll8 r0
        or #(L49 >> 0 & 255), r0
        jmp @r0        ! L49
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
L49:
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
        mov #(s_8 >> 24), r0
        shll8 r0
        or #(s_8 >> 16 & 255), r0
        shll8 r0
        or #(s_8 >> 8 & 255), r0
        shll8 r0
        or #(s_8 >> 0 & 255), r0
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
        mov #(L51 >> 24), r0
        shll8 r0
        or #(L51 >> 16 & 255), r0
        shll8 r0
        or #(L51 >> 8 & 255), r0
        shll8 r0
        or #(L51 >> 0 & 255), r0
        jmp @r0        ! L51
        nop
        mov #(s_9 >> 24), r0
        shll8 r0
        or #(s_9 >> 16 & 255), r0
        shll8 r0
        or #(s_9 >> 8 & 255), r0
        shll8 r0
        or #(s_9 >> 0 & 255), r0
        mov r0, r1
        mov.l r1, @(8, r14)
L51:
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
        mov #(L53 >> 24), r0
        shll8 r0
        or #(L53 >> 16 & 255), r0
        shll8 r0
        or #(L53 >> 8 & 255), r0
        shll8 r0
        or #(L53 >> 0 & 255), r0
        jmp @r0        ! L53
        nop
        mov #31, r1
        mov #-4, r0
        mov.l r1, @(r0, r14)
L53:
        mov #0, r1
        mov #-8, r0
        mov.l r1, @(r0, r14)
        mov #-4, r0
        mov.l @(r0, r14), r1
        mov #-20, r0
        mov.l r1, @(r0, r14)
L55:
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
        mov #(L57 >> 24), r0
        shll8 r0
        or #(L57 >> 16 & 255), r0
        shll8 r0
        or #(L57 >> 8 & 255), r0
        shll8 r0
        or #(L57 >> 0 & 255), r0
        jmp @r0        ! L57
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
L56:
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
        mov #(L55 >> 24), r0
        shll8 r0
        or #(L55 >> 16 & 255), r0
        shll8 r0
        or #(L55 >> 8 & 255), r0
        shll8 r0
        or #(L55 >> 0 & 255), r0
        jmp @r0        ! L55
        nop
L57:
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
L58:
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
        mov #(L60 >> 24), r0
        shll8 r0
        or #(L60 >> 16 & 255), r0
        shll8 r0
        or #(L60 >> 8 & 255), r0
        shll8 r0
        or #(L60 >> 0 & 255), r0
        jmp @r0        ! L60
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
L61:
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
        mov #(L63 >> 24), r0
        shll8 r0
        or #(L63 >> 16 & 255), r0
        shll8 r0
        or #(L63 >> 8 & 255), r0
        shll8 r0
        or #(L63 >> 0 & 255), r0
        jmp @r0        ! L63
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
        mov #(L64 >> 24), r0
        shll8 r0
        or #(L64 >> 16 & 255), r0
        shll8 r0
        or #(L64 >> 8 & 255), r0
        shll8 r0
        or #(L64 >> 0 & 255), r0
        jmp @r0        ! L64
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
L64:
L62:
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
        mov #(L61 >> 24), r0
        shll8 r0
        or #(L61 >> 16 & 255), r0
        shll8 r0
        or #(L61 >> 8 & 255), r0
        shll8 r0
        or #(L61 >> 0 & 255), r0
        jmp @r0        ! L61
        nop
L63:
L59:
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
        mov #(L58 >> 24), r0
        shll8 r0
        or #(L58 >> 16 & 255), r0
        shll8 r0
        or #(L58 >> 8 & 255), r0
        shll8 r0
        or #(L58 >> 0 & 255), r0
        jmp @r0        ! L58
        nop
L60:
        mov #(s_10 >> 24), r0
        shll8 r0
        or #(s_10 >> 16 & 255), r0
        shll8 r0
        or #(s_10 >> 8 & 255), r0
        shll8 r0
        or #(s_10 >> 0 & 255), r0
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
        mov #(s_11 >> 24), r0
        shll8 r0
        or #(s_11 >> 16 & 255), r0
        shll8 r0
        or #(s_11 >> 8 & 255), r0
        shll8 r0
        or #(s_11 >> 0 & 255), r0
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
        mov #(s_12 >> 24), r0
        shll8 r0
        or #(s_12 >> 16 & 255), r0
        shll8 r0
        or #(s_12 >> 8 & 255), r0
        shll8 r0
        or #(s_12 >> 0 & 255), r0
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
        mov #(s_13 >> 24), r0
        shll8 r0
        or #(s_13 >> 16 & 255), r0
        shll8 r0
        or #(s_13 >> 8 & 255), r0
        shll8 r0
        or #(s_13 >> 0 & 255), r0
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
        mov #(s_14 >> 24), r0
        shll8 r0
        or #(s_14 >> 16 & 255), r0
        shll8 r0
        or #(s_14 >> 8 & 255), r0
        shll8 r0
        or #(s_14 >> 0 & 255), r0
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
        mov #(s_15 >> 24), r0
        shll8 r0
        or #(s_15 >> 16 & 255), r0
        shll8 r0
        or #(s_15 >> 8 & 255), r0
        shll8 r0
        or #(s_15 >> 0 & 255), r0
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
        mov #(s_16 >> 24), r0
        shll8 r0
        or #(s_16 >> 16 & 255), r0
        shll8 r0
        or #(s_16 >> 8 & 255), r0
        shll8 r0
        or #(s_16 >> 0 & 255), r0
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
L66:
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
        mov #(L68 >> 24), r0
        shll8 r0
        or #(L68 >> 16 & 255), r0
        shll8 r0
        or #(L68 >> 8 & 255), r0
        shll8 r0
        or #(L68 >> 0 & 255), r0
        jmp @r0        ! L68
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
L67:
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
        mov #(L66 >> 24), r0
        shll8 r0
        or #(L66 >> 16 & 255), r0
        shll8 r0
        or #(L66 >> 8 & 255), r0
        shll8 r0
        or #(L66 >> 0 & 255), r0
        jmp @r0        ! L66
        nop
L68:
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
L69:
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
        mov #(L71 >> 24), r0
        shll8 r0
        or #(L71 >> 16 & 255), r0
        shll8 r0
        or #(L71 >> 8 & 255), r0
        shll8 r0
        or #(L71 >> 0 & 255), r0
        jmp @r0        ! L71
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
        mov #(L74 >> 24), r0
        shll8 r0
        or #(L74 >> 16 & 255), r0
        shll8 r0
        or #(L74 >> 8 & 255), r0
        shll8 r0
        or #(L74 >> 0 & 255), r0
        jmp @r0        ! L74
        nop
        mov #-8, r0
        mov.l @(r0, r14), r1
        mov.l @(0, r1), r1
        add #-4, r15
        mov.l r1, @(0, r15)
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
L74:
        tst r1, r1
        bf . + 20
        mov #(L72 >> 24), r0
        shll8 r0
        or #(L72 >> 16 & 255), r0
        shll8 r0
        or #(L72 >> 8 & 255), r0
        shll8 r0
        or #(L72 >> 0 & 255), r0
        jmp @r0        ! L72
        nop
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
L72:
L70:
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
        mov #(L69 >> 24), r0
        shll8 r0
        or #(L69 >> 16 & 255), r0
        shll8 r0
        or #(L69 >> 8 & 255), r0
        shll8 r0
        or #(L69 >> 0 & 255), r0
        jmp @r0        ! L69
        nop
L71:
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
L75:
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
        mov #(L77 >> 24), r0
        shll8 r0
        or #(L77 >> 16 & 255), r0
        shll8 r0
        or #(L77 >> 8 & 255), r0
        shll8 r0
        or #(L77 >> 0 & 255), r0
        jmp @r0        ! L77
        nop
        mov #(L75 >> 24), r0
        shll8 r0
        or #(L75 >> 16 & 255), r0
        shll8 r0
        or #(L75 >> 8 & 255), r0
        shll8 r0
        or #(L75 >> 0 & 255), r0
        jmp @r0        ! L75
        nop
L77:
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
        mov #(L79 >> 24), r0
        shll8 r0
        or #(L79 >> 16 & 255), r0
        shll8 r0
        or #(L79 >> 8 & 255), r0
        shll8 r0
        or #(L79 >> 0 & 255), r0
        jmp @r0        ! L79
        nop
        mov #(L76 >> 24), r0
        shll8 r0
        or #(L76 >> 16 & 255), r0
        shll8 r0
        or #(L76 >> 8 & 255), r0
        shll8 r0
        or #(L76 >> 0 & 255), r0
        jmp @r0        ! L76
        nop
L79:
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
        mov #(L83 >> 24), r0
        shll8 r0
        or #(L83 >> 16 & 255), r0
        shll8 r0
        or #(L83 >> 8 & 255), r0
        shll8 r0
        or #(L83 >> 0 & 255), r0
        jmp @r0        ! L83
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
L83:
        tst r1, r1
        bf . + 20
        mov #(L81 >> 24), r0
        shll8 r0
        or #(L81 >> 16 & 255), r0
        shll8 r0
        or #(L81 >> 8 & 255), r0
        shll8 r0
        or #(L81 >> 0 & 255), r0
        jmp @r0        ! L81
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
        mov #(L84 >> 24), r0
        shll8 r0
        or #(L84 >> 16 & 255), r0
        shll8 r0
        or #(L84 >> 8 & 255), r0
        shll8 r0
        or #(L84 >> 0 & 255), r0
        jmp @r0        ! L84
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
L84:
        mov #(L75 >> 24), r0
        shll8 r0
        or #(L75 >> 16 & 255), r0
        shll8 r0
        or #(L75 >> 8 & 255), r0
        shll8 r0
        or #(L75 >> 0 & 255), r0
        jmp @r0        ! L75
        nop
L81:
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
        mov #(L88 >> 24), r0
        shll8 r0
        or #(L88 >> 16 & 255), r0
        shll8 r0
        or #(L88 >> 8 & 255), r0
        shll8 r0
        or #(L88 >> 0 & 255), r0
        jmp @r0        ! L88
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
L86:
        mov #(L75 >> 24), r0
        shll8 r0
        or #(L75 >> 16 & 255), r0
        shll8 r0
        or #(L75 >> 8 & 255), r0
        shll8 r0
        or #(L75 >> 0 & 255), r0
        jmp @r0        ! L75
        nop
L76:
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
L89:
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
L91:
        tst r1, r1
        bf . + 20
        mov #(L90 >> 24), r0
        shll8 r0
        or #(L90 >> 16 & 255), r0
        shll8 r0
        or #(L90 >> 8 & 255), r0
        shll8 r0
        or #(L90 >> 0 & 255), r0
        jmp @r0        ! L90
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
        mov #(L89 >> 24), r0
        shll8 r0
        or #(L89 >> 16 & 255), r0
        shll8 r0
        or #(L89 >> 8 & 255), r0
        shll8 r0
        or #(L89 >> 0 & 255), r0
        jmp @r0        ! L89
        nop
L90:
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
        mov #(L92 >> 24), r0
        shll8 r0
        or #(L92 >> 16 & 255), r0
        shll8 r0
        or #(L92 >> 8 & 255), r0
        shll8 r0
        or #(L92 >> 0 & 255), r0
        jmp @r0        ! L92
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
L94:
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
        mov #(L95 >> 24), r0
        shll8 r0
        or #(L95 >> 16 & 255), r0
        shll8 r0
        or #(L95 >> 8 & 255), r0
        shll8 r0
        or #(L95 >> 0 & 255), r0
        jmp @r0        ! L95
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
        mov #(L94 >> 24), r0
        shll8 r0
        or #(L94 >> 16 & 255), r0
        shll8 r0
        or #(L94 >> 8 & 255), r0
        shll8 r0
        or #(L94 >> 0 & 255), r0
        jmp @r0        ! L94
        nop
L95:
L92:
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
        mov #(L96 >> 24), r0
        shll8 r0
        or #(L96 >> 16 & 255), r0
        shll8 r0
        or #(L96 >> 8 & 255), r0
        shll8 r0
        or #(L96 >> 0 & 255), r0
        jmp @r0        ! L96
        nop
        mov #1, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
L96:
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
        mov #(L98 >> 24), r0
        shll8 r0
        or #(L98 >> 16 & 255), r0
        shll8 r0
        or #(L98 >> 8 & 255), r0
        shll8 r0
        or #(L98 >> 0 & 255), r0
        jmp @r0        ! L98
        nop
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
        mov #1, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
L98:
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
        mov #(s_31 >> 24), r0
        shll8 r0
        or #(s_31 >> 16 & 255), r0
        shll8 r0
        or #(s_31 >> 8 & 255), r0
        shll8 r0
        or #(s_31 >> 0 & 255), r0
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
        mov #(L100 >> 24), r0
        shll8 r0
        or #(L100 >> 16 & 255), r0
        shll8 r0
        or #(L100 >> 8 & 255), r0
        shll8 r0
        or #(L100 >> 0 & 255), r0
        jmp @r0        ! L100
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
L100:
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
        mov #(L102 >> 24), r0
        shll8 r0
        or #(L102 >> 16 & 255), r0
        shll8 r0
        or #(L102 >> 8 & 255), r0
        shll8 r0
        or #(L102 >> 0 & 255), r0
        jmp @r0        ! L102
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
L102:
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
        mov #(L104 >> 24), r0
        shll8 r0
        or #(L104 >> 16 & 255), r0
        shll8 r0
        or #(L104 >> 8 & 255), r0
        shll8 r0
        or #(L104 >> 0 & 255), r0
        jmp @r0        ! L104
        nop
        mov #0, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
L104:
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
        mov #(L108 >> 24), r0
        shll8 r0
        or #(L108 >> 16 & 255), r0
        shll8 r0
        or #(L108 >> 8 & 255), r0
        shll8 r0
        or #(L108 >> 0 & 255), r0
        jmp @r0        ! L108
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
L108:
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
        mov #(L109 >> 24), r0
        shll8 r0
        or #(L109 >> 16 & 255), r0
        shll8 r0
        or #(L109 >> 8 & 255), r0
        shll8 r0
        or #(L109 >> 0 & 255), r0
        jmp @r0        ! L109
        nop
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
        mov #(L110 >> 24), r0
        shll8 r0
        or #(L110 >> 16 & 255), r0
        shll8 r0
        or #(L110 >> 8 & 255), r0
        shll8 r0
        or #(L110 >> 0 & 255), r0
        jmp @r0        ! L110
        nop
L109:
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
        mov #(L111 >> 24), r0
        shll8 r0
        or #(L111 >> 16 & 255), r0
        shll8 r0
        or #(L111 >> 8 & 255), r0
        shll8 r0
        or #(L111 >> 0 & 255), r0
        jmp @r0        ! L111
        nop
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
        mov #(L112 >> 24), r0
        shll8 r0
        or #(L112 >> 16 & 255), r0
        shll8 r0
        or #(L112 >> 8 & 255), r0
        shll8 r0
        or #(L112 >> 0 & 255), r0
        jmp @r0        ! L112
        nop
L111:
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
        mov #(L113 >> 24), r0
        shll8 r0
        or #(L113 >> 16 & 255), r0
        shll8 r0
        or #(L113 >> 8 & 255), r0
        shll8 r0
        or #(L113 >> 0 & 255), r0
        jmp @r0        ! L113
        nop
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
        mov #(L114 >> 24), r0
        shll8 r0
        or #(L114 >> 16 & 255), r0
        shll8 r0
        or #(L114 >> 8 & 255), r0
        shll8 r0
        or #(L114 >> 0 & 255), r0
        jmp @r0        ! L114
        nop
L113:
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
L114:
L112:
L110:
        mov #1, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
L106:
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
        mov #(L115 >> 24), r0
        shll8 r0
        or #(L115 >> 16 & 255), r0
        shll8 r0
        or #(L115 >> 8 & 255), r0
        shll8 r0
        or #(L115 >> 0 & 255), r0
        jmp @r0        ! L115
        nop
        mov #-4, r0
        mov.l @(r0, r14), r1
        mov #-8, r0
        mov.l r1, @(r0, r14)
L117:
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
        mov #(L119 >> 24), r0
        shll8 r0
        or #(L119 >> 16 & 255), r0
        shll8 r0
        or #(L119 >> 8 & 255), r0
        shll8 r0
        or #(L119 >> 0 & 255), r0
        jmp @r0        ! L119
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
L119:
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
        mov #(L117 >> 24), r0
        shll8 r0
        or #(L117 >> 16 & 255), r0
        shll8 r0
        or #(L117 >> 8 & 255), r0
        shll8 r0
        or #(L117 >> 0 & 255), r0
        jmp @r0        ! L117
        nop
L118:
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
        mov #(L120 >> 24), r0
        shll8 r0
        or #(L120 >> 16 & 255), r0
        shll8 r0
        or #(L120 >> 8 & 255), r0
        shll8 r0
        or #(L120 >> 0 & 255), r0
        jmp @r0        ! L120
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
L120:
L115:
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
        mov #(L122 >> 24), r0
        shll8 r0
        or #(L122 >> 16 & 255), r0
        shll8 r0
        or #(L122 >> 8 & 255), r0
        shll8 r0
        or #(L122 >> 0 & 255), r0
        jmp @r0        ! L122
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
        mov #1, r1
        mov r14, r15
        mov.l @(0, r15), r14
        mov.l @(4, r15), r3
        lds r3, pr
        add #8, r15
        rts
        nop
L122:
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
L124:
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
        mov #(L126 >> 24), r0
        shll8 r0
        or #(L126 >> 16 & 255), r0
        shll8 r0
        or #(L126 >> 8 & 255), r0
        shll8 r0
        or #(L126 >> 0 & 255), r0
        jmp @r0        ! L126
        nop
        mov #(L125 >> 24), r0
        shll8 r0
        or #(L125 >> 16 & 255), r0
        shll8 r0
        or #(L125 >> 8 & 255), r0
        shll8 r0
        or #(L125 >> 0 & 255), r0
        jmp @r0        ! L125
        nop
L126:
        mov #(L124 >> 24), r0
        shll8 r0
        or #(L124 >> 16 & 255), r0
        shll8 r0
        or #(L124 >> 8 & 255), r0
        shll8 r0
        or #(L124 >> 0 & 255), r0
        jmp @r0        ! L124
        nop
L125:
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
