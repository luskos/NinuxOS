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
L58:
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
        beq.l L60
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
        move.l #s_20, %d0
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
L59:
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -4(%a6)
        bra.l L58
L60:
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
        move.l #s_21, %d0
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
L61:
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
        beq.l L63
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
        beq.l L66
        move.l -8(%a6), %d0
        movea.l %d0, %a1
        move.l 0(%a1), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_22, %d0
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
L66:
        tst.l %d0
        beq.l L64
        move.l #s_20, %d0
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
        move.l #s_23, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_run
        lea 8(%a7), %a7
L64:
L62:
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -4(%a6)
        bra.l L61
L63:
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
L67:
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
        beq.l L69
        bra.l L67
L69:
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
        beq.l L71
        bra.l L68
L71:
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
        bne.l L75
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #127, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
L75:
        tst.l %d0
        beq.l L73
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
        beq.l L76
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
L76:
        bra.l L67
L73:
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
        beq.l L80
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #78, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        slt %d0
        andi.l #1, %d0
L80:
        tst.l %d0
        beq.l L78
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
L78:
        bra.l L67
L68:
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
L81:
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
        beq.l L83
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
L83:
        tst.l %d0
        beq.l L82
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -4(%a6)
        bra.l L81
L82:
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
        beq.l L84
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
L86:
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
        beq.l L87
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -4(%a6)
        bra.l L86
L87:
L84:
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
        beq.l L88
        moveq #1, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L88:
        move.l #b_LINE, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_24, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_same
        lea 8(%a7), %a7
        tst.l %d0
        beq.l L90
        move.l #s_25, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        move.l #s_26, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        move.l #s_27, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        move.l #s_28, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        move.l #s_29, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        move.l #s_30, %d0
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
L90:
        move.l #b_LINE, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_31, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_same
        lea 8(%a7), %a7
        tst.l %d0
        beq.l L92
        lea 8(%pc), %a5
        bra.l f_listing
        moveq #1, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L92:
        move.l #b_LINE, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_32, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_same
        lea 8(%a7), %a7
        tst.l %d0
        beq.l L94
        lea 8(%pc), %a5
        bra.l f_selftest
        moveq #1, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L94:
        move.l #b_LINE, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_33, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_same
        lea 8(%a7), %a7
        tst.l %d0
        beq.l L96
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L96:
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
        bne.l L100
        move.l #b_LINE, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_35, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_same
        lea 8(%a7), %a7
L100:
        tst.l %d0
        beq.l L98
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
        beq.l L101
        move.l #s_36, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        bra.l L102
L101:
        move.l #b_LINE, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_35, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_same
        lea 8(%a7), %a7
        tst.l %d0
        beq.l L103
        move.l #s_37, %d0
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
        move.l #s_38, %d0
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
        move.l #s_39, %d0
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
        bra.l L104
L103:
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
        beq.l L105
        move.l #s_40, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        bra.l L106
L105:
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
L106:
L104:
L102:
        moveq #1, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L98:
        move.l #b_LINE, %d0
        move.l %d0, -8(%a6)
        move.l #b_LINE, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_41, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_same
        lea 8(%a7), %a7
        tst.l %d0
        beq.l L107
        move.l -4(%a6), %d0
        move.l %d0, -8(%a6)
L109:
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
        beq.l L111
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
L111:
        tst.l %d0
        beq.l L110
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -4(%a6)
        bra.l L109
L110:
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
        beq.l L112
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
L112:
L107:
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
        beq.l L114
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
L114:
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
        move.l #s_43, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_44, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_45, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_46, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_put
        lea 20(%a7), %a7
        move.l #s_47, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_44, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_48, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_49, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_put
        lea 20(%a7), %a7
        move.l #s_50, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_51, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_52, %d0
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
        move.l #s_53, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_51, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_54, %d0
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
        move.l #s_55, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_51, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_56, %d0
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
        move.l #s_57, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_51, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_58, %d0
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
        move.l #s_59, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_51, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_60, %d0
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
        move.l #s_61, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_51, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_62, %d0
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
        move.l #s_63, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_51, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_64, %d0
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
        move.l #s_22, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_51, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_65, %d0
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
        move.l #s_66, %d0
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
        move.l #s_67, %d0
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
        move.l #s_68, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        lea 8(%pc), %a5
        bra.l f_selftest
L116:
        move.l #s_69, %d0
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
        beq.l L118
        bra.l L117
L118:
        bra.l L116
L117:
        move.l #s_70, %d0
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
b_GF_KEY: .skip 8
b_CAB: .skip 320
b_LINE: .skip 80
b_WORK: .skip 32
g_COUNT: .skip 8
g_MOVES: .skip 8
boot_stack: .skip 65536
boot_stack_top: .skip 0
