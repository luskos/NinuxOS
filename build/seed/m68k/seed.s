# Seed.asmo for Motorola 68040
# written by py2asm for many machines (pyton/py2many.py), in the syntax of GNU as.
# The bytes of the image were packed by the same back that wrote this text.

        .text
boot:
        move.l #boot_stack_top, %a7
        lea 8(%pc), %a5
        bra.l f___start
halted:
        bra.l halted
f___start:
        lea -8(%a7), %a7
        move.l %a5, %a0
        move.l %a0, 4(%a7)
        move.l %a6, 0(%a7)
        move.l %a7, %a6
        lea 8(%pc), %a5
        bra.l f_main
        bra.l halted
f___putc:
        lea -8(%a7), %a7
        move.l %a5, %a0
        move.l %a0, 4(%a7)
        move.l %a6, 0(%a7)
        move.l %a7, %a6
        move.l #0xff008000, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l 8(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        movea.l %d1, %a1
        move.l %d0, 0(%a1)
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
f___getc:
        lea -8(%a7), %a7
        move.l %a5, %a0
        move.l %a0, 4(%a7)
        move.l %a6, 0(%a7)
        move.l %a7, %a6
        move.l #0xff008004, %d0
        movea.l %d0, %a1
        move.l 0(%a1), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L1
        moveq #-1, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L1:
        move.l #0xff008010, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #b_GF_KEY, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        movea.l %d1, %a1
        move.l %d0, 0(%a1)
        move.l #0xff008014, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        movea.l %d1, %a1
        move.l %d0, 0(%a1)
        move.l #0xff008008, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #3, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        movea.l %d1, %a1
        move.l %d0, 0(%a1)
        move.l #b_GF_KEY, %d0
        movea.l %d0, %a1
        moveq #0, %d0
        move.b 0(%a1), %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
f_puts:
        lea -8(%a7), %a7
        move.l %a5, %a0
        move.l %a0, 4(%a7)
        move.l %a6, 0(%a7)
        move.l %a7, %a6
L3:
        move.l 8(%a6), %d0
        movea.l %d0, %a1
        moveq #0, %d0
        move.b 0(%a1), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sne %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L4
        move.l 8(%a6), %d0
        movea.l %d0, %a1
        moveq #0, %d0
        move.b 0(%a1), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f___putc
        lea 4(%a7), %a7
        move.l 8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, 8(%a6)
        bra.l L3
L4:
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
f_nl:
        lea -8(%a7), %a7
        move.l %a5, %a0
        move.l %a0, 4(%a7)
        move.l %a6, 0(%a7)
        move.l %a7, %a6
        moveq #13, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f___putc
        lea 4(%a7), %a7
        moveq #10, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f___putc
        lea 4(%a7), %a7
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
f_say:
        lea -8(%a7), %a7
        move.l %a5, %a0
        move.l %a0, 4(%a7)
        move.l %a6, 0(%a7)
        move.l %a7, %a6
        move.l 8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_puts
        lea 4(%a7), %a7
        lea 8(%pc), %a5
        bra.l f_nl
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
f_putn:
        lea -8(%a7), %a7
        move.l %a5, %a0
        move.l %a0, 4(%a7)
        move.l %a6, 0(%a7)
        move.l %a7, %a6
        move.l 8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        slt %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L5
        moveq #45, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f___putc
        lea 4(%a7), %a7
        move.l 8(%a6), %d0
        neg.l %d0
        move.l %d0, 8(%a6)
L5:
        move.l 8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #10, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sge %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L7
        move.l 8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #10, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        divs.l %d0, %d1
        move.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_putn
        lea 4(%a7), %a7
L7:
        moveq #48, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l 8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #10, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        divsl.l %d0, %d2:%d1
        move.l %d2, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f___putc
        lea 4(%a7), %a7
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
f_same:
        lea -8(%a7), %a7
        move.l %a5, %a0
        move.l %a0, 4(%a7)
        move.l %a6, 0(%a7)
        move.l %a7, %a6
L9:
        move.l 12(%a6), %d0
        movea.l %d0, %a1
        moveq #0, %d0
        move.b 0(%a1), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sne %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L11
        move.l 12(%a6), %d0
        movea.l %d0, %a1
        moveq #0, %d0
        move.b 0(%a1), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l 8(%a6), %d0
        movea.l %d0, %a1
        moveq #0, %d0
        move.b 0(%a1), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
L11:
        tst.l %d0
        beq.l L10
        move.l 12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, 12(%a6)
        move.l 8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, 8(%a6)
        bra.l L9
L10:
        move.l 12(%a6), %d0
        movea.l %d0, %a1
        moveq #0, %d0
        move.b 0(%a1), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l 8(%a6), %d0
        movea.l %d0, %a1
        moveq #0, %d0
        move.b 0(%a1), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
f_length:
        lea -8(%a7), %a7
        move.l %a5, %a0
        move.l %a0, 4(%a7)
        move.l %a6, 0(%a7)
        move.l %a7, %a6
        lea -4(%a7), %a7
        moveq #0, %d0
        move.l %d0, -4(%a6)
L12:
        move.l 8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -4(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        movea.l %d0, %a1
        moveq #0, %d0
        move.b 0(%a1), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sne %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L13
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -4(%a6)
        bra.l L12
L13:
        move.l -4(%a6), %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
f_pad:
        lea -8(%a7), %a7
        move.l %a5, %a0
        move.l %a0, 4(%a7)
        move.l %a6, 0(%a7)
        move.l %a7, %a6
        lea -8(%a7), %a7
        move.l 12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_puts
        lea 4(%a7), %a7
        move.l 12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_length
        lea 4(%a7), %a7
        move.l %d0, -4(%a6)
        move.l 8(%a6), %d0
        move.l %d0, -8(%a6)
L14:
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -8(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        slt %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L16
        moveq #32, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f___putc
        lea 4(%a7), %a7
L15:
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -4(%a6)
        bra.l L14
L16:
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
f_put:
        lea -8(%a7), %a7
        move.l %a5, %a0
        move.l %a0, 4(%a7)
        move.l %a6, 0(%a7)
        move.l %a7, %a6
        lea -4(%a7), %a7
        move.l #g_COUNT, %a0
        move.l 0(%a0), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #16, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sge %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L17
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L17:
        move.l #b_CAB, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #g_COUNT, %a0
        move.l 0(%a0), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #5, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        muls.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #4, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        muls.l %d1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -4(%a6)
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l 24(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        movea.l %d1, %a1
        move.l %d0, 0(%a1)
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #4, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l 20(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        movea.l %d1, %a1
        move.l %d0, 0(%a1)
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #8, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l 16(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        movea.l %d1, %a1
        move.l %d0, 0(%a1)
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #12, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l 12(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        movea.l %d1, %a1
        move.l %d0, 0(%a1)
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #16, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l 8(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        movea.l %d1, %a1
        move.l %d0, 0(%a1)
        move.l #g_COUNT, %a0
        move.l 0(%a0), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l #g_COUNT, %a0
        move.l %d0, 0(%a0)
        moveq #1, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
f_find:
        lea -8(%a7), %a7
        move.l %a5, %a0
        move.l %a0, 4(%a7)
        move.l %a6, 0(%a7)
        move.l %a7, %a6
        lea -12(%a7), %a7
        moveq #0, %d0
        move.l %d0, -4(%a6)
        move.l #g_COUNT, %a0
        move.l 0(%a0), %d0
        move.l %d0, -12(%a6)
L19:
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -12(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        slt %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L21
        move.l #b_CAB, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #5, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        muls.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #4, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        muls.l %d1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -8(%a6)
        move.l -8(%a6), %d0
        movea.l %d0, %a1
        move.l 0(%a1), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l 8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_same
        lea 8(%a7), %a7
        tst.l %d0
        beq.l L22
        move.l -8(%a6), %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L22:
L20:
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -4(%a6)
        bra.l L19
L21:
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
f_run:
        lea -8(%a7), %a7
        move.l %a5, %a0
        move.l %a0, 4(%a7)
        move.l %a6, 0(%a7)
        move.l %a7, %a6
        lea -4(%a7), %a7
        move.l 12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #16, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        movea.l %d0, %a1
        move.l 0(%a1), %d0
        move.l %d0, -4(%a6)
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L24
        move.l 12(%a6), %d0
        movea.l %d0, %a1
        move.l 0(%a1), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_puts
        lea 4(%a7), %a7
        move.l #s_1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L24:
        move.l 8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -4(%a6), %d0
        movea.l %d0, %a1
        lea 4(%pc), %a5
        jmp (%a1)
        lea 4(%a7), %a7
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
f_hello:
        lea -8(%a7), %a7
        move.l %a5, %a0
        move.l %a0, 4(%a7)
        move.l %a6, 0(%a7)
        move.l %a7, %a6
        move.l #s_2, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_puts
        lea 4(%a7), %a7
        move.l #s_0, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_puts
        lea 4(%a7), %a7
        move.l #s_3, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
f_primes:
        lea -8(%a7), %a7
        move.l %a5, %a0
        move.l %a0, 4(%a7)
        move.l %a6, 0(%a7)
        move.l %a7, %a6
        lea -16(%a7), %a7
        move.l #s_4, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_puts
        lea 4(%a7), %a7
        moveq #2, %d0
        move.l %d0, -4(%a6)
        moveq #100, %d0
        move.l %d0, -16(%a6)
L26:
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -16(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        slt %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L28
        moveq #2, %d0
        move.l %d0, -8(%a6)
        moveq #1, %d0
        move.l %d0, -12(%a6)
L29:
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -8(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        muls.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -4(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sle %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L30
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -8(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        divsl.l %d0, %d2:%d1
        move.l %d2, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L31
        moveq #0, %d0
        move.l %d0, -12(%a6)
        bra.l L30
L31:
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -8(%a6)
        bra.l L29
L30:
        move.l -12(%a6), %d0
        tst.l %d0
        beq.l L33
        moveq #32, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f___putc
        lea 4(%a7), %a7
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_putn
        lea 4(%a7), %a7
L33:
L27:
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -4(%a6)
        bra.l L26
L28:
        lea 8(%pc), %a5
        bra.l f_nl
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
f_fib:
        lea -8(%a7), %a7
        move.l %a5, %a0
        move.l %a0, 4(%a7)
        move.l %a6, 0(%a7)
        move.l %a7, %a6
        lea -20(%a7), %a7
        move.l #s_5, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_puts
        lea 4(%a7), %a7
        moveq #0, %d0
        move.l %d0, -4(%a6)
        moveq #1, %d0
        move.l %d0, -8(%a6)
        moveq #0, %d0
        move.l %d0, -12(%a6)
        moveq #23, %d0
        move.l %d0, -20(%a6)
L35:
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -20(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        slt %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L37
        moveq #32, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f___putc
        lea 4(%a7), %a7
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_putn
        lea 4(%a7), %a7
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -8(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -16(%a6)
        move.l -8(%a6), %d0
        move.l %d0, -4(%a6)
        move.l -16(%a6), %d0
        move.l %d0, -8(%a6)
L36:
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -12(%a6)
        bra.l L35
L37:
        lea 8(%pc), %a5
        bra.l f_nl
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
f_total:
        lea -8(%a7), %a7
        move.l %a5, %a0
        move.l %a0, 4(%a7)
        move.l %a6, 0(%a7)
        move.l %a7, %a6
        lea -12(%a7), %a7
        moveq #0, %d0
        move.l %d0, -4(%a6)
        moveq #1, %d0
        move.l %d0, -8(%a6)
        moveq #101, %d0
        move.l %d0, -12(%a6)
L38:
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -12(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        slt %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L40
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -8(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -4(%a6)
L39:
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -8(%a6)
        bra.l L38
L40:
        move.l #s_6, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_puts
        lea 4(%a7), %a7
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_putn
        lea 4(%a7), %a7
        lea 8(%pc), %a5
        bra.l f_nl
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
f_move:
        lea -8(%a7), %a7
        move.l %a5, %a0
        move.l %a0, 4(%a7)
        move.l %a6, 0(%a7)
        move.l %a7, %a6
        move.l 20(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L41
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L41:
        move.l 20(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        sub.l %d0, %d1
        move.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l 16(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l 8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l 12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_move
        lea 16(%a7), %a7
        move.l #g_MOVES, %a0
        move.l 0(%a0), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l #g_MOVES, %a0
        move.l %d0, 0(%a0)
        move.l 20(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        sub.l %d0, %d1
        move.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l 8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l 12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l 16(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_move
        lea 16(%a7), %a7
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
f_hanoi:
        lea -8(%a7), %a7
        move.l %a5, %a0
        move.l %a0, 4(%a7)
        move.l %a6, 0(%a7)
        move.l %a7, %a6
        moveq #0, %d0
        move.l #g_MOVES, %a0
        move.l %d0, 0(%a0)
        moveq #10, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #3, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #2, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_move
        lea 16(%a7), %a7
        move.l #s_7, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_puts
        lea 4(%a7), %a7
        move.l #g_MOVES, %a0
        move.l 0(%a0), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_putn
        lea 4(%a7), %a7
        move.l #s_8, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
f_sort:
        lea -8(%a7), %a7
        move.l %a5, %a0
        move.l %a0, 4(%a7)
        move.l %a6, 0(%a7)
        move.l %a7, %a6
        lea -28(%a7), %a7
        move.l 8(%a6), %d0
        movea.l %d0, %a1
        moveq #0, %d0
        move.b 0(%a1), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L43
        move.l #s_9, %d0
        move.l %d0, 8(%a6)
L43:
        move.l 8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_length
        lea 4(%a7), %a7
        move.l %d0, -4(%a6)
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #31, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sgt %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L45
        moveq #31, %d0
        move.l %d0, -4(%a6)
L45:
        moveq #0, %d0
        move.l %d0, -8(%a6)
        move.l -4(%a6), %d0
        move.l %d0, -20(%a6)
L47:
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -20(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        slt %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L49
        move.l #b_WORK, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -8(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l 8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -8(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        movea.l %d0, %a1
        moveq #0, %d0
        move.b 0(%a1), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        movea.l %d1, %a1
        move.b %d0, 0(%a1)
L48:
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -8(%a6)
        bra.l L47
L49:
        move.l #b_WORK, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -4(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        movea.l %d1, %a1
        move.b %d0, 0(%a1)
        moveq #0, %d0
        move.l %d0, -8(%a6)
        move.l -4(%a6), %d0
        move.l %d0, -24(%a6)
L50:
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -24(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        slt %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L52
        moveq #0, %d0
        move.l %d0, -12(%a6)
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        sub.l %d0, %d1
        move.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -8(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        sub.l %d0, %d1
        move.l %d1, %d0
        move.l %d0, -28(%a6)
L53:
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -28(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        slt %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L55
        move.l #b_WORK, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -12(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        movea.l %d0, %a1
        moveq #0, %d0
        move.b 0(%a1), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #b_WORK, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -12(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        movea.l %d0, %a1
        moveq #0, %d0
        move.b 0(%a1), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sgt %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L56
        move.l #b_WORK, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -12(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        movea.l %d0, %a1
        moveq #0, %d0
        move.b 0(%a1), %d0
        move.l %d0, -16(%a6)
        move.l #b_WORK, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -12(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #b_WORK, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -12(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        movea.l %d0, %a1
        moveq #0, %d0
        move.b 0(%a1), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        movea.l %d1, %a1
        move.b %d0, 0(%a1)
        move.l #b_WORK, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -12(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -16(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        movea.l %d1, %a1
        move.b %d0, 0(%a1)
L56:
L54:
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -12(%a6)
        bra.l L53
L55:
L51:
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -8(%a6)
        bra.l L50
L52:
        move.l #s_10, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_puts
        lea 4(%a7), %a7
        move.l #b_WORK, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_puts
        lea 4(%a7), %a7
        move.l #s_11, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
f_bits:
        lea -8(%a7), %a7
        move.l %a5, %a0
        move.l %a0, 4(%a7)
        move.l %a6, 0(%a7)
        move.l %a7, %a6
        lea -16(%a7), %a7
        moveq #7, %d0
        move.l %d0, -4(%a6)
        moveq #-6, %d0
        move.l %d0, -8(%a6)
        moveq #12, %d0
        move.l %d0, -12(%a6)
        move.l #0x7530, %d0
        move.l %d0, -16(%a6)
        move.l #s_12, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_puts
        lea 4(%a7), %a7
        moveq #32, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_putn
        lea 4(%a7), %a7
        move.l #s_13, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_puts
        lea 4(%a7), %a7
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -8(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        muls.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_putn
        lea 4(%a7), %a7
        move.l #s_14, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_puts
        lea 4(%a7), %a7
        moveq #1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -12(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        lsl.l %d0, %d1
        move.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_putn
        lea 4(%a7), %a7
        move.l #s_15, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_puts
        lea 4(%a7), %a7
        move.l -16(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #9, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        sub.l %d0, %d1
        move.l %d1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        asr.l %d0, %d1
        move.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_putn
        lea 4(%a7), %a7
        move.l #s_16, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_puts
        lea 4(%a7), %a7
        move.l -16(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -4(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        divs.l %d0, %d1
        move.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_putn
        lea 4(%a7), %a7
        move.l #s_17, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_puts
        lea 4(%a7), %a7
        move.l -16(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -4(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        divsl.l %d0, %d2:%d1
        move.l %d2, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_putn
        lea 4(%a7), %a7
        move.l #s_18, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_puts
        lea 4(%a7), %a7
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -4(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        eor.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_putn
        lea 4(%a7), %a7
        move.l #s_19, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_puts
        lea 4(%a7), %a7
        move.l -12(%a6), %d0
        not.l %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_putn
        lea 4(%a7), %a7
        move.l #s_3, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
f_echo:
        lea -8(%a7), %a7
        move.l %a5, %a0
        move.l %a0, 4(%a7)
        move.l %a6, 0(%a7)
        move.l %a7, %a6
        move.l 8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
f_free_place:
        lea -8(%a7), %a7
        move.l %a5, %a0
        move.l %a0, 4(%a7)
        move.l %a6, 0(%a7)
        move.l %a7, %a6
        move.l #b_SLOTS, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #g_USED, %a0
        move.l 0(%a0), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #15, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #-16, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        and.l %d1, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
f_room:
        lea -8(%a7), %a7
        move.l %a5, %a0
        move.l %a0, 4(%a7)
        move.l %a6, 0(%a7)
        move.l %a7, %a6
        move.l #0x40000, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #0x100, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        slt %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L58
        move.l #s_20, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L58:
        move.l #s_21, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_puts
        lea 4(%a7), %a7
        lea 8(%pc), %a5
        bra.l f_free_place
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_putn
        lea 4(%a7), %a7
        move.l #s_22, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_puts
        lea 4(%a7), %a7
        move.l #b_SLOTS, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #0x40000, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_free_place
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        sub.l %d0, %d1
        move.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_putn
        lea 4(%a7), %a7
        move.l #s_23, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
f_hexin:
        lea -8(%a7), %a7
        move.l %a5, %a0
        move.l %a0, 4(%a7)
        move.l %a6, 0(%a7)
        move.l %a7, %a6
        lea -16(%a7), %a7
        moveq #0, %d0
        move.l %d0, -4(%a6)
        moveq #0, %d0
        move.l %d0, -8(%a6)
L60:
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #2, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        slt %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L61
        lea 8(%pc), %a5
        bra.l f___getc
        move.l %d0, -12(%a6)
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        slt %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L62
        bra.l L60
L62:
        moveq #-1, %d0
        move.l %d0, -16(%a6)
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #48, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sge %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L66
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #57, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sle %d0
        andi.l #1, %d0
L66:
        tst.l %d0
        beq.l L64
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #48, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        sub.l %d0, %d1
        move.l %d1, %d0
        move.l %d0, -16(%a6)
        bra.l L65
L64:
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #97, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sge %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L69
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #102, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sle %d0
        andi.l #1, %d0
L69:
        tst.l %d0
        beq.l L67
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #87, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        sub.l %d0, %d1
        move.l %d1, %d0
        move.l %d0, -16(%a6)
        bra.l L68
L67:
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #65, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sge %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L72
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #70, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sle %d0
        andi.l #1, %d0
L72:
        tst.l %d0
        beq.l L70
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #55, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        sub.l %d0, %d1
        move.l %d1, %d0
        move.l %d0, -16(%a6)
        bra.l L71
L70:
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #46, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L73
        moveq #-1, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L73:
L71:
L68:
L65:
        move.l -16(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sge %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L75
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #16, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        muls.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -16(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -4(%a6)
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -8(%a6)
L75:
        bra.l L60
L61:
        move.l -4(%a6), %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
f_load:
        lea -8(%a7), %a7
        move.l %a5, %a0
        move.l %a0, 4(%a7)
        move.l %a6, 0(%a7)
        move.l %a7, %a6
        lea -28(%a7), %a7
        move.l #0x40000, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #0x100, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        slt %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L77
        lea 8(%pc), %a5
        bra.l f_room
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L77:
        lea 8(%pc), %a5
        bra.l f_free_place
        move.l %d0, -4(%a6)
        moveq #40, %d0
        move.l %d0, -8(%a6)
        move.l #s_24, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        moveq #0, %d0
        move.l %d0, -12(%a6)
L79:
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -8(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        slt %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L80
        lea 8(%pc), %a5
        bra.l f_hexin
        move.l %d0, -28(%a6)
        move.l -28(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        slt %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L81
        move.l #s_25, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L81:
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -12(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -28(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        movea.l %d1, %a1
        move.b %d0, 0(%a1)
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -12(%a6)
        bra.l L79
L80:
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #8, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #4, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        movea.l %d0, %a1
        move.l 0(%a1), %d0
        move.l %d0, -16(%a6)
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #8, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #8, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        movea.l %d0, %a1
        move.l 0(%a1), %d0
        move.l %d0, -20(%a6)
        move.l -4(%a6), %d0
        movea.l %d0, %a1
        moveq #0, %d0
        move.b 0(%a1), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #79, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L83
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        movea.l %d0, %a1
        moveq #0, %d0
        move.b 0(%a1), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #77, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L83
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #2, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        movea.l %d0, %a1
        moveq #0, %d0
        move.b 0(%a1), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #83, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L83
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #3, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        movea.l %d0, %a1
        moveq #0, %d0
        move.b 0(%a1), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #65, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L83
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #4, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        movea.l %d0, %a1
        moveq #0, %d0
        move.b 0(%a1), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #4, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
L83:
        move.l %d0, -24(%a6)
        move.l -24(%a6), %d0
        tst.l %d0
        beq.l L84
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #8, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        movea.l %d0, %a1
        move.l 0(%a1), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -4(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L84
        move.l -16(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -8(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sge %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L84
        move.l -20(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -16(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sge %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L84
        move.l -20(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #b_SLOTS, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #0x40000, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -4(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        sub.l %d0, %d1
        move.l %d1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sle %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L84
        move.l #g_COUNT, %a0
        move.l 0(%a0), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #16, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        slt %d0
        andi.l #1, %d0
L84:
        move.l %d0, -24(%a6)
L85:
        lea 8(%pc), %a5
        bra.l f_hexin
        move.l %d0, -28(%a6)
        move.l -28(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        slt %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L87
        bra.l L86
L87:
        move.l -24(%a6), %d0
        tst.l %d0
        beq.l L91
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -16(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        slt %d0
        andi.l #1, %d0
L91:
        tst.l %d0
        beq.l L89
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -12(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -28(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        movea.l %d1, %a1
        move.b %d0, 0(%a1)
L89:
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -12(%a6)
        bra.l L85
L86:
        move.l -24(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        bne.l L94
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -16(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sne %d0
        andi.l #1, %d0
L94:
        tst.l %d0
        beq.l L92
        move.l #s_26, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L92:
L95:
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -20(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        slt %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L96
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -12(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        movea.l %d1, %a1
        move.b %d0, 0(%a1)
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -12(%a6)
        bra.l L95
L96:
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #8, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #16, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        movea.l %d0, %a1
        move.l 0(%a1), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #8, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #20, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        movea.l %d0, %a1
        move.l 0(%a1), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #8, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #24, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        movea.l %d0, %a1
        move.l 0(%a1), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #8, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #28, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        movea.l %d0, %a1
        move.l 0(%a1), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #8, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #12, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        movea.l %d0, %a1
        move.l 0(%a1), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_put
        lea 20(%a7), %a7
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -20(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #b_SLOTS, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        sub.l %d0, %d1
        move.l %d1, %d0
        move.l #g_USED, %a0
        move.l %d0, 0(%a0)
        move.l #s_27, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_puts
        lea 4(%a7), %a7
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #8, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #16, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        movea.l %d0, %a1
        move.l 0(%a1), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_puts
        lea 4(%a7), %a7
        move.l #s_28, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_puts
        lea 4(%a7), %a7
        move.l -16(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_putn
        lea 4(%a7), %a7
        move.l #s_29, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
f_listing:
        lea -8(%a7), %a7
        move.l %a5, %a0
        move.l %a0, 4(%a7)
        move.l %a6, 0(%a7)
        move.l %a7, %a6
        lea -12(%a7), %a7
        moveq #0, %d0
        move.l %d0, -4(%a6)
        move.l #g_COUNT, %a0
        move.l 0(%a0), %d0
        move.l %d0, -12(%a6)
L97:
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -12(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        slt %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L99
        move.l #b_CAB, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #5, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        muls.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #4, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        muls.l %d1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -8(%a6)
        move.l #s_30, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_puts
        lea 4(%a7), %a7
        move.l -8(%a6), %d0
        movea.l %d0, %a1
        move.l 0(%a1), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #10, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_pad
        lea 8(%a7), %a7
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #4, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        movea.l %d0, %a1
        move.l 0(%a1), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #6, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_pad
        lea 8(%a7), %a7
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #8, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        movea.l %d0, %a1
        move.l 0(%a1), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
L98:
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -4(%a6)
        bra.l L97
L99:
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
f_selftest:
        lea -8(%a7), %a7
        move.l %a5, %a0
        move.l %a0, 4(%a7)
        move.l %a6, 0(%a7)
        move.l %a7, %a6
        lea -12(%a7), %a7
        move.l #s_31, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        moveq #0, %d0
        move.l %d0, -4(%a6)
        move.l #g_COUNT, %a0
        move.l 0(%a0), %d0
        move.l %d0, -12(%a6)
L100:
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -12(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        slt %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L102
        move.l #b_CAB, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #5, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        muls.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #4, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        muls.l %d1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -8(%a6)
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #16, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        movea.l %d0, %a1
        move.l 0(%a1), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sne %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L105
        move.l -8(%a6), %d0
        movea.l %d0, %a1
        move.l 0(%a1), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_32, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_same
        lea 8(%a7), %a7
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
L105:
        tst.l %d0
        beq.l L103
        move.l #s_30, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_puts
        lea 4(%a7), %a7
        move.l -8(%a6), %d0
        movea.l %d0, %a1
        move.l 0(%a1), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #8, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_pad
        lea 8(%a7), %a7
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_33, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_run
        lea 8(%a7), %a7
L103:
L101:
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -4(%a6)
        bra.l L100
L102:
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
f_readline:
        lea -8(%a7), %a7
        move.l %a5, %a0
        move.l %a0, 4(%a7)
        move.l %a6, 0(%a7)
        move.l %a7, %a6
        lea -8(%a7), %a7
        moveq #0, %d0
        move.l %d0, -4(%a6)
L106:
        lea 8(%pc), %a5
        bra.l f___getc
        move.l %d0, -8(%a6)
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        slt %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L108
        bra.l L106
L108:
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #13, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L110
        bra.l L107
L110:
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #8, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        bne.l L114
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #127, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
L114:
        tst.l %d0
        beq.l L112
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sgt %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L115
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        sub.l %d0, %d1
        move.l %d1, %d0
        move.l %d0, -4(%a6)
        moveq #8, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f___putc
        lea 4(%a7), %a7
        moveq #32, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f___putc
        lea 4(%a7), %a7
        moveq #8, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f___putc
        lea 4(%a7), %a7
L115:
        bra.l L106
L112:
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #32, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sge %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L119
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #78, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        slt %d0
        andi.l #1, %d0
L119:
        tst.l %d0
        beq.l L117
        move.l #b_LINE, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -4(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -8(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        movea.l %d1, %a1
        move.b %d0, 0(%a1)
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -4(%a6)
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f___putc
        lea 4(%a7), %a7
L117:
        bra.l L106
L107:
        move.l #b_LINE, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -4(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        movea.l %d1, %a1
        move.b %d0, 0(%a1)
        lea 8(%pc), %a5
        bra.l f_nl
        move.l -4(%a6), %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
f_command:
        lea -8(%a7), %a7
        move.l %a5, %a0
        move.l %a0, 4(%a7)
        move.l %a6, 0(%a7)
        move.l %a7, %a6
        lea -12(%a7), %a7
        move.l #b_LINE, %d0
        move.l %d0, -4(%a6)
L120:
        move.l -4(%a6), %d0
        movea.l %d0, %a1
        moveq #0, %d0
        move.b 0(%a1), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sne %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L122
        move.l -4(%a6), %d0
        movea.l %d0, %a1
        moveq #0, %d0
        move.b 0(%a1), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #32, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sne %d0
        andi.l #1, %d0
L122:
        tst.l %d0
        beq.l L121
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -4(%a6)
        bra.l L120
L121:
        move.l -4(%a6), %d0
        movea.l %d0, %a1
        moveq #0, %d0
        move.b 0(%a1), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #32, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L123
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        movea.l %d1, %a1
        move.b %d0, 0(%a1)
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -4(%a6)
L125:
        move.l -4(%a6), %d0
        movea.l %d0, %a1
        moveq #0, %d0
        move.b 0(%a1), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #32, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L126
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -4(%a6)
        bra.l L125
L126:
L123:
        move.l #b_LINE, %d0
        movea.l %d0, %a1
        moveq #0, %d0
        move.b 0(%a1), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L127
        moveq #1, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L127:
        move.l #b_LINE, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_34, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_same
        lea 8(%a7), %a7
        tst.l %d0
        beq.l L129
        move.l #s_35, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        move.l #s_36, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        move.l #s_37, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        move.l #s_38, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        move.l #s_39, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        move.l #s_40, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        move.l #s_41, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        move.l #s_42, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        moveq #1, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L129:
        move.l #b_LINE, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_43, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_same
        lea 8(%a7), %a7
        tst.l %d0
        beq.l L131
        lea 8(%pc), %a5
        bra.l f_listing
        moveq #1, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L131:
        move.l #b_LINE, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_44, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_same
        lea 8(%a7), %a7
        tst.l %d0
        beq.l L133
        lea 8(%pc), %a5
        bra.l f_selftest
        moveq #1, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L133:
        move.l #b_LINE, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_45, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_same
        lea 8(%a7), %a7
        tst.l %d0
        beq.l L135
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L135:
        move.l #b_LINE, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_46, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_same
        lea 8(%a7), %a7
        tst.l %d0
        beq.l L137
        lea 8(%pc), %a5
        bra.l f_room
        moveq #1, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L137:
        move.l #b_LINE, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_47, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_same
        lea 8(%a7), %a7
        tst.l %d0
        beq.l L139
        lea 8(%pc), %a5
        bra.l f_load
        moveq #1, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L139:
        move.l #b_LINE, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_48, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_same
        lea 8(%a7), %a7
        tst.l %d0
        bne.l L143
        move.l #b_LINE, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_49, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_same
        lea 8(%a7), %a7
L143:
        tst.l %d0
        beq.l L141
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_find
        lea 4(%a7), %a7
        move.l %d0, -12(%a6)
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L144
        move.l #s_50, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        bra.l L145
L144:
        move.l #b_LINE, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_49, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_same
        lea 8(%a7), %a7
        tst.l %d0
        beq.l L146
        move.l #s_51, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_puts
        lea 4(%a7), %a7
        move.l -12(%a6), %d0
        movea.l %d0, %a1
        move.l 0(%a1), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_puts
        lea 4(%a7), %a7
        move.l #s_52, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_puts
        lea 4(%a7), %a7
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #4, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        movea.l %d0, %a1
        move.l 0(%a1), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_puts
        lea 4(%a7), %a7
        move.l #s_53, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_puts
        lea 4(%a7), %a7
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #8, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        movea.l %d0, %a1
        move.l 0(%a1), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        bra.l L147
L146:
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #12, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        movea.l %d0, %a1
        move.l 0(%a1), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L148
        move.l #s_54, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        bra.l L149
L148:
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #12, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        movea.l %d0, %a1
        move.l 0(%a1), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
L149:
L147:
L145:
        moveq #1, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L141:
        move.l #b_LINE, %d0
        move.l %d0, -8(%a6)
        move.l #b_LINE, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_55, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_same
        lea 8(%a7), %a7
        tst.l %d0
        beq.l L150
        move.l -4(%a6), %d0
        move.l %d0, -8(%a6)
L152:
        move.l -4(%a6), %d0
        movea.l %d0, %a1
        moveq #0, %d0
        move.b 0(%a1), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sne %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L154
        move.l -4(%a6), %d0
        movea.l %d0, %a1
        moveq #0, %d0
        move.b 0(%a1), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #32, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sne %d0
        andi.l #1, %d0
L154:
        tst.l %d0
        beq.l L153
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -4(%a6)
        bra.l L152
L153:
        move.l -4(%a6), %d0
        movea.l %d0, %a1
        moveq #0, %d0
        move.b 0(%a1), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #32, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L155
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        movea.l %d1, %a1
        move.b %d0, 0(%a1)
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -4(%a6)
L155:
L150:
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_find
        lea 4(%a7), %a7
        move.l %d0, -12(%a6)
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L157
        move.l #s_56, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        moveq #1, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L157:
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_run
        lea 8(%a7), %a7
        moveq #1, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
f_main:
        lea -8(%a7), %a7
        move.l %a5, %a0
        move.l %a0, 4(%a7)
        move.l %a6, 0(%a7)
        move.l %a7, %a6
        move.l #s_57, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_58, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_59, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_60, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_put
        lea 20(%a7), %a7
        move.l #s_61, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_58, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_62, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_63, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_put
        lea 20(%a7), %a7
        move.l #s_64, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_65, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_66, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #f_hello, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_put
        lea 20(%a7), %a7
        move.l #s_67, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_65, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_68, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #f_primes, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_put
        lea 20(%a7), %a7
        move.l #s_69, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_65, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_70, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #f_fib, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_put
        lea 20(%a7), %a7
        move.l #s_71, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_65, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_72, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #f_total, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_put
        lea 20(%a7), %a7
        move.l #s_73, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_65, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_74, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #f_hanoi, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_put
        lea 20(%a7), %a7
        move.l #s_75, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_65, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_76, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #f_sort, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_put
        lea 20(%a7), %a7
        move.l #s_77, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_65, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_78, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #f_bits, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_put
        lea 20(%a7), %a7
        move.l #s_32, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_65, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_79, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #f_echo, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_put
        lea 20(%a7), %a7
        lea 8(%pc), %a5
        bra.l f_nl
        move.l #s_80, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_puts
        lea 4(%a7), %a7
        move.l #s_0, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        move.l #s_81, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_puts
        lea 4(%a7), %a7
        move.l #g_COUNT, %a0
        move.l 0(%a0), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_putn
        lea 4(%a7), %a7
        move.l #s_82, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        lea 8(%pc), %a5
        bra.l f_selftest
L159:
        move.l #s_83, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_puts
        lea 4(%a7), %a7
        lea 8(%pc), %a5
        bra.l f_readline
        lea 8(%pc), %a5
        bra.l f_command
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L161
        bra.l L160
L161:
        bra.l L159
L160:
        move.l #s_84, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        bra.l halted
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
        .balign 8
s_0:
        .ascii "Motorola 68040"; .byte 0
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
b_GF_KEY: .skip 8
b_CAB: .skip 320
b_LINE: .skip 80
b_WORK: .skip 32
b_SLOTS: .skip 262144
g_COUNT: .skip 8
g_MOVES: .skip 8
g_USED: .skip 8
boot_stack: .skip 65536
boot_stack_top: .skip 0
