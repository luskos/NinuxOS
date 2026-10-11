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
        moveq #2, %d0
        move.l #g_OWNER, %a0
        move.l %d0, 0(%a0)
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
f_tm_puts:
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
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
f_tm_putn:
        lea -8(%a7), %a7
        move.l %a5, %a0
        move.l %a0, 4(%a7)
        move.l %a6, 0(%a7)
        move.l %a7, %a6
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
        beq.l L5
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
        bra.l f_tm_putn
        lea 4(%a7), %a7
L5:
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
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
f_tm_nl:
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
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
f_tm_head:
        lea -8(%a7), %a7
        move.l %a5, %a0
        move.l %a0, 4(%a7)
        move.l %a6, 0(%a7)
        move.l %a7, %a6
        moveq #32, %d0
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
f_tm_seal:
        lea -8(%a7), %a7
        move.l %a5, %a0
        move.l %a0, 4(%a7)
        move.l %a6, 0(%a7)
        move.l %a7, %a6
        move.l 8(%a6), %d0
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
        move.l 8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #8, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        movea.l %d0, %a1
        move.l 0(%a1), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        eor.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l 8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #12, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        movea.l %d0, %a1
        move.l 0(%a1), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        eor.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l 8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #16, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        movea.l %d0, %a1
        move.l 0(%a1), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        eor.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #0x5b4e, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        eor.l %d1, %d0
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
f_tm_write:
        lea -8(%a7), %a7
        move.l %a5, %a0
        move.l %a0, 4(%a7)
        move.l %a6, 0(%a7)
        move.l %a7, %a6
        move.l 24(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #0x5b4e, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        movea.l %d1, %a1
        move.l %d0, 0(%a1)
        move.l 24(%a6), %d0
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
        move.l 24(%a6), %d0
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
        move.l 24(%a6), %d0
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
        move.l 24(%a6), %d0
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
        move.l 24(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #20, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l 24(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_seal
        lea 4(%a7), %a7
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        movea.l %d1, %a1
        move.l %d0, 0(%a1)
        move.l 24(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l 20(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #8, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        sub.l %d0, %d1
        move.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l 20(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        movea.l %d1, %a1
        move.l %d0, 0(%a1)
        move.l 24(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l 20(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #4, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        sub.l %d0, %d1
        move.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #0x5d4e, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        movea.l %d1, %a1
        move.l %d0, 0(%a1)
        move.l 24(%a6), %d0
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
f_tm_fill:
        lea -8(%a7), %a7
        move.l %a5, %a0
        move.l %a0, 4(%a7)
        move.l %a6, 0(%a7)
        move.l %a7, %a6
        lea -8(%a7), %a7
        moveq #0, %d0
        move.l %d0, -4(%a6)
        move.l 12(%a6), %d0
        move.l %d0, -8(%a6)
L7:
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
        beq.l L9
        move.l 16(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -4(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l 8(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        movea.l %d1, %a1
        move.b %d0, 0(%a1)
L8:
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -4(%a6)
        bra.l L7
L9:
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
f_tm_start:
        lea -8(%a7), %a7
        move.l %a5, %a0
        move.l %a0, 4(%a7)
        move.l %a6, 0(%a7)
        move.l %a7, %a6
        move.l 12(%a6), %d0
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
        move.l #g_TM_FROM, %a0
        move.l %d0, 0(%a0)
        move.l 8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #16, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        sub.l %d0, %d1
        move.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #-16, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        and.l %d1, %d0
        move.l #g_TM_BYTES, %a0
        move.l %d0, 0(%a0)
        moveq #0, %d0
        move.l #g_TM_FAULTS, %a0
        move.l %d0, 0(%a0)
        move.l #g_TM_BYTES, %a0
        move.l 0(%a0), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #0x100, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        slt %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L10
        moveq #0, %d0
        move.l #g_TM_BYTES, %a0
        move.l %d0, 0(%a0)
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L10:
        move.l #g_TM_FROM, %a0
        move.l 0(%a0), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #g_TM_BYTES, %a0
        move.l 0(%a0), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #0xe5, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_fill
        lea 12(%a7), %a7
        move.l #g_TM_FROM, %a0
        move.l 0(%a0), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #g_TM_BYTES, %a0
        move.l 0(%a0), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_write
        lea 20(%a7), %a7
        move.l #g_TM_BYTES, %a0
        move.l 0(%a0), %d0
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
f_tm_inside:
        lea -8(%a7), %a7
        move.l %a5, %a0
        move.l %a0, 4(%a7)
        move.l %a6, 0(%a7)
        move.l %a7, %a6
        move.l 8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_head
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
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
f_tm_holds:
        lea -8(%a7), %a7
        move.l %a5, %a0
        move.l %a0, 4(%a7)
        move.l %a6, 0(%a7)
        move.l %a7, %a6
        move.l 8(%a6), %d0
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
        bra.l f_tm_head
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        sub.l %d0, %d1
        move.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #8, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        sub.l %d0, %d1
        move.l %d1, %d0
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
f_tm_sound:
        lea -8(%a7), %a7
        move.l %a5, %a0
        move.l %a0, 4(%a7)
        move.l %a6, 0(%a7)
        move.l %a7, %a6
        lea -4(%a7), %a7
        move.l 8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #4, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        movea.l %d0, %a1
        move.l 0(%a1), %d0
        move.l %d0, -4(%a6)
        move.l 8(%a6), %d0
        movea.l %d0, %a1
        move.l 0(%a1), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #0x5b4e, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sne %d0
        andi.l #1, %d0
        tst.l %d0
        bne.l L14
        move.l 8(%a6), %d0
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
        move.l 8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_seal
        lea 4(%a7), %a7
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sne %d0
        andi.l #1, %d0
L14:
        tst.l %d0
        beq.l L12
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L12:
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_head
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #8, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        slt %d0
        andi.l #1, %d0
        tst.l %d0
        bne.l L17
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #g_TM_BYTES, %a0
        move.l 0(%a0), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l 8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #g_TM_FROM, %a0
        move.l 0(%a0), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        sub.l %d0, %d1
        move.l %d1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        sub.l %d0, %d1
        move.l %d1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sgt %d0
        andi.l #1, %d0
L17:
        tst.l %d0
        beq.l L15
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L15:
        move.l 8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -4(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #8, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        sub.l %d0, %d1
        move.l %d1, %d0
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
        beq.l L18
        move.l 8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -4(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #4, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        sub.l %d0, %d1
        move.l %d1, %d0
        movea.l %d0, %a1
        move.l 0(%a1), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #0x5d4e, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
L18:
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
f_tm_next:
        lea -8(%a7), %a7
        move.l %a5, %a0
        move.l %a0, 4(%a7)
        move.l %a6, 0(%a7)
        move.l %a7, %a6
        move.l 8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_sound
        lea 4(%a7), %a7
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L21
        move.l 8(%a6), %d0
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
        move.l 8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_seal
        lea 4(%a7), %a7
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sne %d0
        andi.l #1, %d0
L21:
        tst.l %d0
        beq.l L19
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L19:
        move.l 8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l 8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #4, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        movea.l %d0, %a1
        move.l 0(%a1), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, 8(%a6)
        move.l 8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #g_TM_FROM, %a0
        move.l 0(%a0), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        sub.l %d0, %d1
        move.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #g_TM_BYTES, %a0
        move.l 0(%a0), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sge %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L22
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L22:
        move.l 8(%a6), %d0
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
f_tm_find:
        lea -8(%a7), %a7
        move.l %a5, %a0
        move.l %a0, 4(%a7)
        move.l %a6, 0(%a7)
        move.l %a7, %a6
        lea -4(%a7), %a7
        move.l #g_TM_BYTES, %a0
        move.l 0(%a0), %d0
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
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L24:
        move.l #g_TM_FROM, %a0
        move.l 0(%a0), %d0
        move.l %d0, -4(%a6)
L26:
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sne %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L27
        move.l 8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -4(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        sub.l %d0, %d1
        move.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sge %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L30
        move.l 8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -4(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        sub.l %d0, %d1
        move.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #4, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        movea.l %d0, %a1
        move.l 0(%a1), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        slt %d0
        andi.l #1, %d0
L30:
        tst.l %d0
        beq.l L28
        move.l -4(%a6), %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L28:
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_next
        lea 4(%a7), %a7
        move.l %d0, -4(%a6)
        bra.l L26
L27:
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
f_tm_free:
        lea -8(%a7), %a7
        move.l %a5, %a0
        move.l %a0, 4(%a7)
        move.l %a6, 0(%a7)
        move.l %a7, %a6
        lea -8(%a7), %a7
        moveq #0, %d0
        move.l %d0, -4(%a6)
        move.l #g_TM_FROM, %a0
        move.l 0(%a0), %d0
        move.l %d0, -8(%a6)
L31:
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sne %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L33
        move.l #g_TM_BYTES, %a0
        move.l 0(%a0), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sne %d0
        andi.l #1, %d0
L33:
        tst.l %d0
        beq.l L32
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
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L34
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_holds
        lea 4(%a7), %a7
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -4(%a6)
L34:
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_next
        lea 4(%a7), %a7
        move.l %d0, -8(%a6)
        bra.l L31
L32:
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
f_tm_largest:
        lea -8(%a7), %a7
        move.l %a5, %a0
        move.l %a0, 4(%a7)
        move.l %a6, 0(%a7)
        move.l %a7, %a6
        lea -8(%a7), %a7
        moveq #0, %d0
        move.l %d0, -4(%a6)
        move.l #g_TM_FROM, %a0
        move.l 0(%a0), %d0
        move.l %d0, -8(%a6)
L36:
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sne %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L38
        move.l #g_TM_BYTES, %a0
        move.l 0(%a0), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sne %d0
        andi.l #1, %d0
L38:
        tst.l %d0
        beq.l L37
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
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L41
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
        bne.l L42
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_holds
        lea 4(%a7), %a7
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_holds
        lea 4(%a7), %a7
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sgt %d0
        andi.l #1, %d0
L42:
L41:
        tst.l %d0
        beq.l L39
        move.l -8(%a6), %d0
        move.l %d0, -4(%a6)
L39:
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_next
        lea 4(%a7), %a7
        move.l %d0, -8(%a6)
        bra.l L36
L37:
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
f_tm_may:
        lea -8(%a7), %a7
        move.l %a5, %a0
        move.l %a0, 4(%a7)
        move.l %a6, 0(%a7)
        move.l %a7, %a6
        lea -4(%a7), %a7
        lea 8(%pc), %a5
        bra.l f_tm_free
        move.l %d0, -4(%a6)
        move.l 8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L43
        move.l -4(%a6), %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L43:
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #0x1000, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        sub.l %d0, %d1
        move.l %d1, %d0
        move.l %d0, -4(%a6)
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        slt %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L45
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L45:
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #4, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        divs.l %d0, %d1
        move.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #3, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        muls.l %d1, %d0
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
f_tm_give:
        lea -8(%a7), %a7
        move.l %a5, %a0
        move.l %a0, 4(%a7)
        move.l %a6, 0(%a7)
        move.l %a7, %a6
        lea -32(%a7), %a7
        move.l #g_TM_BYTES, %a0
        move.l 0(%a0), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        bne.l L49
        move.l 20(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        slt %d0
        andi.l #1, %d0
        tst.l %d0
        bne.l L49
        move.l 24(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        slt %d0
        andi.l #1, %d0
        tst.l %d0
        bne.l L49
        move.l 20(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l 24(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_may
        lea 4(%a7), %a7
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sgt %d0
        andi.l #1, %d0
L49:
        tst.l %d0
        beq.l L47
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L47:
        lea 8(%pc), %a5
        bra.l f_tm_head
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l 20(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #8, %d0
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
        move.l %d0, -4(%a6)
        move.l #g_TM_FROM, %a0
        move.l 0(%a0), %d0
        move.l %d0, -8(%a6)
L50:
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sne %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L51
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
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L54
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
        move.l -4(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sge %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L54
        move.l 8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        bne.l L55
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_inside
        lea 4(%a7), %a7
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l 8(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
L55:
L54:
        tst.l %d0
        beq.l L52
        bra.l L51
L52:
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_next
        lea 4(%a7), %a7
        move.l %d0, -8(%a6)
        bra.l L50
L51:
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L56
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L56:
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #4, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        movea.l %d0, %a1
        move.l 0(%a1), %d0
        move.l %d0, -12(%a6)
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -4(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        sub.l %d0, %d1
        move.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_head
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
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        slt %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L58
        move.l -12(%a6), %d0
        move.l %d0, -4(%a6)
L58:
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_inside
        lea 4(%a7), %a7
        move.l %d0, -16(%a6)
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_head
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        sub.l %d0, %d1
        move.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #8, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        sub.l %d0, %d1
        move.l %d1, %d0
        move.l %d0, -20(%a6)
        moveq #0, %d0
        move.l %d0, -24(%a6)
        moveq #0, %d0
        move.l %d0, -28(%a6)
        move.l -20(%a6), %d0
        move.l %d0, -32(%a6)
L60:
        move.l -28(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -32(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        slt %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L62
        move.l -16(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -28(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        movea.l %d0, %a1
        moveq #0, %d0
        move.b 0(%a1), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #0xe5, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sne %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L63
        moveq #1, %d0
        move.l %d0, -24(%a6)
L63:
L61:
        move.l -28(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -28(%a6)
        bra.l L60
L62:
        move.l -24(%a6), %d0
        tst.l %d0
        beq.l L65
        move.l #g_TM_FAULTS, %a0
        move.l 0(%a0), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l #g_TM_FAULTS, %a0
        move.l %d0, 0(%a0)
        move.l #s_1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_puts
        lea 4(%a7), %a7
        lea 8(%pc), %a5
        bra.l f_tm_nl
L65:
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
        beq.l L67
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -4(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -4(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        sub.l %d0, %d1
        move.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_write
        lea 20(%a7), %a7
L67:
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l 24(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l 16(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l 12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_write
        lea 20(%a7), %a7
        move.l -16(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_head
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        sub.l %d0, %d1
        move.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #8, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        sub.l %d0, %d1
        move.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_fill
        lea 12(%a7), %a7
        move.l -16(%a6), %d0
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
f_tm_take:
        lea -8(%a7), %a7
        move.l %a5, %a0
        move.l %a0, 4(%a7)
        move.l %a6, 0(%a7)
        move.l %a7, %a6
        lea -20(%a7), %a7
        move.l 8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_find
        lea 4(%a7), %a7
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
        bne.l L71
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_inside
        lea 4(%a7), %a7
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l 8(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sne %d0
        andi.l #1, %d0
        tst.l %d0
        bne.l L71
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
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
L71:
        tst.l %d0
        beq.l L69
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L69:
        move.l -4(%a6), %d0
        move.l %d0, -8(%a6)
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #4, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        movea.l %d0, %a1
        move.l 0(%a1), %d0
        move.l %d0, -12(%a6)
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -12(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -16(%a6)
        move.l -16(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #g_TM_FROM, %a0
        move.l 0(%a0), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        sub.l %d0, %d1
        move.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #g_TM_BYTES, %a0
        move.l 0(%a0), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        slt %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L74
        move.l -16(%a6), %d0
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
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L74
        move.l -16(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_sound
        lea 4(%a7), %a7
L74:
        tst.l %d0
        beq.l L72
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -16(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #4, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        movea.l %d0, %a1
        move.l 0(%a1), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -12(%a6)
L72:
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #g_TM_FROM, %a0
        move.l 0(%a0), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sne %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L77
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #4, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        sub.l %d0, %d1
        move.l %d1, %d0
        movea.l %d0, %a1
        move.l 0(%a1), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #0x5d4e, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
L77:
        tst.l %d0
        beq.l L75
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #8, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        sub.l %d0, %d1
        move.l %d1, %d0
        movea.l %d0, %a1
        move.l 0(%a1), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        sub.l %d0, %d1
        move.l %d1, %d0
        move.l %d0, -20(%a6)
        move.l -20(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #g_TM_FROM, %a0
        move.l 0(%a0), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        sub.l %d0, %d1
        move.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sge %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L80
        move.l -20(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_sound
        lea 4(%a7), %a7
        tst.l %d0
        beq.l L80
        move.l -20(%a6), %d0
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
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
L80:
        tst.l %d0
        beq.l L78
        move.l -20(%a6), %d0
        move.l %d0, -8(%a6)
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -20(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #4, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        movea.l %d0, %a1
        move.l 0(%a1), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -12(%a6)
L78:
L75:
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #0xe5, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_fill
        lea 12(%a7), %a7
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_write
        lea 20(%a7), %a7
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
f_tm_hand:
        lea -8(%a7), %a7
        move.l %a5, %a0
        move.l %a0, 4(%a7)
        move.l %a6, 0(%a7)
        move.l %a7, %a6
        lea -4(%a7), %a7
        move.l 12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_find
        lea 4(%a7), %a7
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
        bne.l L83
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_inside
        lea 4(%a7), %a7
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l 12(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sne %d0
        andi.l #1, %d0
        tst.l %d0
        bne.l L83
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
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        bne.l L83
        move.l 8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        slt %d0
        andi.l #1, %d0
L83:
        tst.l %d0
        beq.l L81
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
        moveq #8, %d0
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
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #20, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_seal
        lea 4(%a7), %a7
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        movea.l %d1, %a1
        move.l %d0, 0(%a1)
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
f_tm_lock:
        lea -8(%a7), %a7
        move.l %a5, %a0
        move.l %a0, 4(%a7)
        move.l %a6, 0(%a7)
        move.l %a7, %a6
        lea -4(%a7), %a7
        move.l 8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_find
        lea 4(%a7), %a7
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
        bne.l L86
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_inside
        lea 4(%a7), %a7
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l 8(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sne %d0
        andi.l #1, %d0
        tst.l %d0
        bne.l L86
        move.l -4(%a6), %d0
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
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sne %d0
        andi.l #1, %d0
L86:
        tst.l %d0
        beq.l L84
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L84:
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #12, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #3, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        movea.l %d1, %a1
        move.l %d0, 0(%a1)
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #20, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_seal
        lea 4(%a7), %a7
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        movea.l %d1, %a1
        move.l %d0, 0(%a1)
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
f_tm_whose:
        lea -8(%a7), %a7
        move.l %a5, %a0
        move.l %a0, 4(%a7)
        move.l %a6, 0(%a7)
        move.l %a7, %a6
        lea -4(%a7), %a7
        move.l 8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_find
        lea 4(%a7), %a7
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
        beq.l L87
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L87:
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #8, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        movea.l %d0, %a1
        move.l 0(%a1), %d0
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
f_tm_off:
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
L89:
        move.l -8(%a6), %d0
        tst.l %d0
        beq.l L91
        move.l #g_TM_BYTES, %a0
        move.l 0(%a0), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sne %d0
        andi.l #1, %d0
L91:
        tst.l %d0
        beq.l L90
        moveq #0, %d0
        move.l %d0, -8(%a6)
        move.l #g_TM_FROM, %a0
        move.l 0(%a0), %d0
        move.l %d0, -12(%a6)
L92:
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sne %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L93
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
        move.l 12(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L96
        move.l 8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        bne.l L97
        move.l -12(%a6), %d0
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
        move.l 8(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
L97:
L96:
        tst.l %d0
        beq.l L94
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_inside
        lea 4(%a7), %a7
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_take
        lea 4(%a7), %a7
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -4(%a6)
        moveq #1, %d0
        move.l %d0, -8(%a6)
        bra.l L93
L94:
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_next
        lea 4(%a7), %a7
        move.l %d0, -12(%a6)
        bra.l L92
L93:
        bra.l L89
L90:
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
f_tm_leave:
        lea -8(%a7), %a7
        move.l %a5, %a0
        move.l %a0, 4(%a7)
        move.l %a6, 0(%a7)
        move.l %a7, %a6
        move.l 8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #2, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        slt %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L98
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L98:
        move.l 8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_off
        lea 8(%a7), %a7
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
f_tm_end_call:
        lea -8(%a7), %a7
        move.l %a5, %a0
        move.l %a0, 4(%a7)
        move.l %a6, 0(%a7)
        move.l %a7, %a6
        move.l 8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #2, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        slt %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L100
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L100:
        move.l 8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_off
        lea 8(%a7), %a7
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
f_tm_list:
        lea -8(%a7), %a7
        move.l %a5, %a0
        move.l %a0, 4(%a7)
        move.l %a6, 0(%a7)
        move.l %a7, %a6
        lea -8(%a7), %a7
        move.l #g_TM_BYTES, %a0
        move.l 0(%a0), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L102
        move.l #s_2, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_puts
        lea 4(%a7), %a7
        lea 8(%pc), %a5
        bra.l f_tm_nl
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L102:
        move.l #g_TM_FROM, %a0
        move.l 0(%a0), %d0
        move.l %d0, -4(%a6)
L104:
        move.l -4(%a6), %d0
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
        move.l #s_3, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_puts
        lea 4(%a7), %a7
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #g_TM_FROM, %a0
        move.l 0(%a0), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        sub.l %d0, %d1
        move.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_putn
        lea 4(%a7), %a7
        move.l #s_4, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_puts
        lea 4(%a7), %a7
        move.l -4(%a6), %d0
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
        bra.l f_tm_putn
        lea 4(%a7), %a7
        move.l #s_5, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_puts
        lea 4(%a7), %a7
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
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L106
        move.l #s_6, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_puts
        lea 4(%a7), %a7
        bra.l L107
L106:
        move.l #s_7, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_puts
        lea 4(%a7), %a7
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
        lea 8(%pc), %a5
        bra.l f_tm_putn
        lea 4(%a7), %a7
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #12, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        movea.l %d0, %a1
        move.l 0(%a1), %d0
        move.l %d0, -8(%a6)
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L108
        move.l #s_8, %d0
        bra.l L109
L108:
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #2, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L110
        move.l #s_9, %d0
        bra.l L111
L110:
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #3, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L112
        move.l #s_10, %d0
        bra.l L113
L112:
        move.l #s_11, %d0
L113:
L111:
L109:
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_puts
        lea 4(%a7), %a7
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #16, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        movea.l %d0, %a1
        move.l 0(%a1), %d0
        move.l %d0, -8(%a6)
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L114
        move.l #s_12, %d0
        bra.l L115
L114:
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #2, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L116
        move.l #s_13, %d0
        bra.l L117
L116:
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #3, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L118
        move.l #s_14, %d0
        bra.l L119
L118:
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #4, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L120
        move.l #s_15, %d0
        bra.l L121
L120:
        move.l #s_16, %d0
L121:
L119:
L117:
L115:
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_puts
        lea 4(%a7), %a7
L107:
        lea 8(%pc), %a5
        bra.l f_tm_nl
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_next
        lea 4(%a7), %a7
        move.l %d0, -4(%a6)
        bra.l L104
L105:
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
f_tm_check:
        lea -8(%a7), %a7
        move.l %a5, %a0
        move.l %a0, 4(%a7)
        move.l %a6, 0(%a7)
        move.l %a7, %a6
        lea -32(%a7), %a7
        moveq #0, %d0
        move.l %d0, -4(%a6)
        moveq #0, %d0
        move.l %d0, -8(%a6)
        move.l #g_TM_FROM, %a0
        move.l 0(%a0), %d0
        move.l %d0, -12(%a6)
L122:
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sne %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L124
        move.l #g_TM_BYTES, %a0
        move.l 0(%a0), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sne %d0
        andi.l #1, %d0
L124:
        tst.l %d0
        beq.l L123
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #4, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        movea.l %d0, %a1
        move.l 0(%a1), %d0
        move.l %d0, -16(%a6)
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_sound
        lea 4(%a7), %a7
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L125
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -4(%a6)
        move.l #s_17, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_puts
        lea 4(%a7), %a7
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #g_TM_FROM, %a0
        move.l 0(%a0), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        sub.l %d0, %d1
        move.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_putn
        lea 4(%a7), %a7
        move.l -12(%a6), %d0
        movea.l %d0, %a1
        move.l 0(%a1), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #0x5b4e, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sne %d0
        andi.l #1, %d0
        tst.l %d0
        bne.l L129
        move.l -12(%a6), %d0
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
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_seal
        lea 4(%a7), %a7
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sne %d0
        andi.l #1, %d0
L129:
        tst.l %d0
        beq.l L127
        move.l #s_18, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_puts
        lea 4(%a7), %a7
        lea 8(%pc), %a5
        bra.l f_tm_nl
        move.l -4(%a6), %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L127:
        move.l #s_19, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_puts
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
        bra.l f_tm_putn
        lea 4(%a7), %a7
        move.l #s_20, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_puts
        lea 4(%a7), %a7
        lea 8(%pc), %a5
        bra.l f_tm_nl
        bra.l L126
L125:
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
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L130
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_inside
        lea 4(%a7), %a7
        move.l %d0, -20(%a6)
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_holds
        lea 4(%a7), %a7
        move.l %d0, -24(%a6)
        moveq #0, %d0
        move.l %d0, -28(%a6)
        move.l -24(%a6), %d0
        move.l %d0, -32(%a6)
L132:
        move.l -28(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -32(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        slt %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L134
        move.l -20(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -28(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        movea.l %d0, %a1
        moveq #0, %d0
        move.b 0(%a1), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #0xe5, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sne %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L135
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -4(%a6)
        move.l #s_21, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_puts
        lea 4(%a7), %a7
        move.l -20(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -28(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #g_TM_FROM, %a0
        move.l 0(%a0), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        sub.l %d0, %d1
        move.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_putn
        lea 4(%a7), %a7
        move.l #s_22, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_puts
        lea 4(%a7), %a7
        lea 8(%pc), %a5
        bra.l f_tm_nl
        bra.l L134
L135:
L133:
        move.l -28(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -28(%a6)
        bra.l L132
L134:
L130:
L126:
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -16(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -8(%a6)
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_next
        lea 4(%a7), %a7
        move.l %d0, -12(%a6)
        bra.l L122
L123:
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #g_TM_BYTES, %a0
        move.l 0(%a0), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sne %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L137
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -4(%a6)
        move.l #s_23, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_puts
        lea 4(%a7), %a7
        lea 8(%pc), %a5
        bra.l f_tm_nl
L137:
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
f_puts:
        lea -8(%a7), %a7
        move.l %a5, %a0
        move.l %a0, 4(%a7)
        move.l %a6, 0(%a7)
        move.l %a7, %a6
L139:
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
        beq.l L140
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
        bra.l L139
L140:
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
        beq.l L141
        moveq #45, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f___putc
        lea 4(%a7), %a7
        move.l 8(%a6), %d0
        neg.l %d0
        move.l %d0, 8(%a6)
L141:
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
        beq.l L143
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
L143:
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
L145:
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
        beq.l L147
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
L147:
        tst.l %d0
        beq.l L146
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
        bra.l L145
L146:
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
L148:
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
        beq.l L149
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -4(%a6)
        bra.l L148
L149:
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
L150:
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
        beq.l L152
        moveq #32, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f___putc
        lea 4(%a7), %a7
L151:
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -4(%a6)
        bra.l L150
L152:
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
        beq.l L153
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L153:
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
L155:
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
        beq.l L157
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
        beq.l L158
        move.l -8(%a6), %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L158:
L156:
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -4(%a6)
        bra.l L155
L157:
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
        beq.l L160
        move.l 12(%a6), %d0
        movea.l %d0, %a1
        move.l 0(%a1), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_puts
        lea 4(%a7), %a7
        move.l #s_24, %d0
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
L160:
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
        move.l #s_25, %d0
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
        move.l #s_22, %d0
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
        move.l #s_26, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_puts
        lea 4(%a7), %a7
        moveq #2, %d0
        move.l %d0, -4(%a6)
        moveq #100, %d0
        move.l %d0, -16(%a6)
L162:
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
        beq.l L164
        moveq #2, %d0
        move.l %d0, -8(%a6)
        moveq #1, %d0
        move.l %d0, -12(%a6)
L165:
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
        beq.l L166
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
        beq.l L167
        moveq #0, %d0
        move.l %d0, -12(%a6)
        bra.l L166
L167:
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -8(%a6)
        bra.l L165
L166:
        move.l -12(%a6), %d0
        tst.l %d0
        beq.l L169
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
L169:
L163:
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -4(%a6)
        bra.l L162
L164:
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
        move.l #s_27, %d0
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
L171:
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
        beq.l L173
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
L172:
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -12(%a6)
        bra.l L171
L173:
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
L174:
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
        beq.l L176
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -8(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -4(%a6)
L175:
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -8(%a6)
        bra.l L174
L176:
        move.l #s_28, %d0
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
        beq.l L177
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L177:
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
        move.l #s_29, %d0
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
        move.l #s_30, %d0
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
        beq.l L179
        move.l #s_31, %d0
        move.l %d0, 8(%a6)
L179:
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
        beq.l L181
        moveq #31, %d0
        move.l %d0, -4(%a6)
L181:
        moveq #0, %d0
        move.l %d0, -8(%a6)
        move.l -4(%a6), %d0
        move.l %d0, -20(%a6)
L183:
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
        beq.l L185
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
L184:
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -8(%a6)
        bra.l L183
L185:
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
L186:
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
        beq.l L188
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
L189:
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
        beq.l L191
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
        beq.l L192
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
L192:
L190:
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -12(%a6)
        bra.l L189
L191:
L187:
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -8(%a6)
        bra.l L186
L188:
        move.l #s_32, %d0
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
        move.l #s_33, %d0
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
        move.l #s_34, %d0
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
        move.l #s_35, %d0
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
        move.l #s_36, %d0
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
        move.l #s_37, %d0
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
        move.l #s_38, %d0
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
        move.l #s_39, %d0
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
        move.l #s_40, %d0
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
        move.l #s_41, %d0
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
        move.l #s_22, %d0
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
f_room:
        lea -8(%a7), %a7
        move.l %a5, %a0
        move.l %a0, 4(%a7)
        move.l %a6, 0(%a7)
        move.l %a7, %a6
        lea -8(%a7), %a7
        move.l #g_TM_BYTES, %a0
        move.l 0(%a0), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L194
        move.l #s_42, %d0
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
L194:
        lea 8(%pc), %a5
        bra.l f_tm_largest
        move.l %d0, -4(%a6)
        moveq #0, %d0
        move.l %d0, -8(%a6)
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sne %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L196
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_holds
        lea 4(%a7), %a7
        move.l %d0, -8(%a6)
        move.l #g_OWNER, %a0
        move.l 0(%a0), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_may
        lea 4(%a7), %a7
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -8(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        slt %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L198
        move.l #g_OWNER, %a0
        move.l 0(%a0), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_may
        lea 4(%a7), %a7
        move.l %d0, -8(%a6)
L198:
L196:
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #64, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        slt %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L200
        move.l #s_43, %d0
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
L200:
        move.l #s_44, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_puts
        lea 4(%a7), %a7
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_inside
        lea 4(%a7), %a7
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_putn
        lea 4(%a7), %a7
        move.l #s_45, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_puts
        lea 4(%a7), %a7
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_putn
        lea 4(%a7), %a7
        move.l #s_46, %d0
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
L202:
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
        beq.l L203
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
        beq.l L204
        bra.l L202
L204:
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
        beq.l L208
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #57, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sle %d0
        andi.l #1, %d0
L208:
        tst.l %d0
        beq.l L206
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #48, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        sub.l %d0, %d1
        move.l %d1, %d0
        move.l %d0, -16(%a6)
        bra.l L207
L206:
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
        beq.l L211
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #102, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sle %d0
        andi.l #1, %d0
L211:
        tst.l %d0
        beq.l L209
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #87, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        sub.l %d0, %d1
        move.l %d1, %d0
        move.l %d0, -16(%a6)
        bra.l L210
L209:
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
        beq.l L214
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #70, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sle %d0
        andi.l #1, %d0
L214:
        tst.l %d0
        beq.l L212
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #55, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        sub.l %d0, %d1
        move.l %d1, %d0
        move.l %d0, -16(%a6)
        bra.l L213
L212:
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
        beq.l L215
        moveq #-1, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L215:
L213:
L210:
L207:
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
        beq.l L217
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
L217:
        bra.l L202
L203:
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
        lea -36(%a7), %a7
        move.l #g_TM_BYTES, %a0
        move.l 0(%a0), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L219
        lea 8(%pc), %a5
        bra.l f_room
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L219:
        moveq #40, %d0
        move.l %d0, -4(%a6)
        move.l #s_47, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        moveq #0, %d0
        move.l %d0, -8(%a6)
L221:
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -4(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        slt %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L222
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
        beq.l L223
        move.l #s_48, %d0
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
L223:
        move.l #b_HEADBUF, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -8(%a6), %d0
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
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -8(%a6)
        bra.l L221
L222:
        move.l #b_HEADBUF, %d0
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
        move.l %d0, -12(%a6)
        move.l #b_HEADBUF, %d0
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
        move.l %d0, -16(%a6)
        move.l #b_HEADBUF, %d0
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
        beq.l L225
        move.l #b_HEADBUF, %d0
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
        beq.l L225
        move.l #b_HEADBUF, %d0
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
        beq.l L225
        move.l #b_HEADBUF, %d0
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
L225:
        move.l %d0, -20(%a6)
        move.l -20(%a6), %d0
        tst.l %d0
        beq.l L226
        move.l #b_HEADBUF, %d0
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
        tst.l %d0
        beq.l L226
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -4(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sge %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L226
        move.l -16(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -12(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sge %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L226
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
L226:
        move.l %d0, -20(%a6)
        moveq #0, %d0
        move.l %d0, -24(%a6)
        move.l -20(%a6), %d0
        tst.l %d0
        beq.l L227
        move.l #g_OWNER, %a0
        move.l 0(%a0), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -16(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #4, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #b_HEADBUF, %d0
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
        bra.l f_tm_give
        lea 20(%a7), %a7
        move.l %d0, -24(%a6)
L227:
        move.l -24(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sne %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L229
        moveq #0, %d0
        move.l %d0, -32(%a6)
        move.l -4(%a6), %d0
        move.l %d0, -36(%a6)
L231:
        move.l -32(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -36(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        slt %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L233
        move.l -24(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -32(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #b_HEADBUF, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -32(%a6), %d0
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
L232:
        move.l -32(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -32(%a6)
        bra.l L231
L233:
L229:
L234:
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
        beq.l L236
        bra.l L235
L236:
        move.l -24(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sne %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L240
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -12(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        slt %d0
        andi.l #1, %d0
L240:
        tst.l %d0
        beq.l L238
        move.l -24(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -8(%a6), %d0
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
L238:
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -8(%a6)
        bra.l L234
L235:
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
        bne.l L243
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -12(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sne %d0
        andi.l #1, %d0
L243:
        tst.l %d0
        beq.l L241
        move.l -24(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sne %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L244
        move.l -24(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_take
        lea 4(%a7), %a7
L244:
        move.l #s_49, %d0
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
L241:
        move.l -24(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_lock
        lea 4(%a7), %a7
        move.l -24(%a6), %d0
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
        move.l -24(%a6), %d0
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
        move.l -24(%a6), %d0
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
        move.l -24(%a6), %d0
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
        move.l -24(%a6), %d0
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
        move.l #g_OWNER, %a0
        move.l 0(%a0), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l #g_OWNER, %a0
        move.l %d0, 0(%a0)
        move.l #s_50, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_puts
        lea 4(%a7), %a7
        move.l -24(%a6), %d0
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
        move.l #s_51, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_puts
        lea 4(%a7), %a7
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_putn
        lea 4(%a7), %a7
        move.l #s_52, %d0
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
f_drop:
        lea -8(%a7), %a7
        move.l %a5, %a0
        move.l %a0, 4(%a7)
        move.l %a6, 0(%a7)
        move.l %a7, %a6
        lea -20(%a7), %a7
        move.l 8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_find
        lea 4(%a7), %a7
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
        beq.l L246
        move.l #s_53, %d0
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
L246:
        moveq #0, %d0
        move.l %d0, -8(%a6)
        move.l -4(%a6), %d0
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
        beq.l L248
        move.l -4(%a6), %d0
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
        bra.l f_tm_whose
        lea 4(%a7), %a7
        move.l %d0, -8(%a6)
L248:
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
        beq.l L250
        move.l #s_54, %d0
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
L250:
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_leave
        lea 4(%a7), %a7
        move.l #b_CAB, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #g_COUNT, %a0
        move.l 0(%a0), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        sub.l %d0, %d1
        move.l %d1, %d0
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
        move.l %d0, -12(%a6)
L252:
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -12(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sne %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L253
        moveq #0, %d0
        move.l %d0, -16(%a6)
        moveq #5, %d0
        move.l %d0, -20(%a6)
L254:
        move.l -16(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -20(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        slt %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L256
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -16(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #4, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        muls.l %d1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #5, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -16(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #4, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        muls.l %d1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        movea.l %d0, %a1
        move.l 0(%a1), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        movea.l %d1, %a1
        move.l %d0, 0(%a1)
L255:
        move.l -16(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -16(%a6)
        bra.l L254
L256:
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #20, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -4(%a6)
        bra.l L252
L253:
        move.l #g_COUNT, %a0
        move.l 0(%a0), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        sub.l %d0, %d1
        move.l %d1, %d0
        move.l #g_COUNT, %a0
        move.l %d0, 0(%a0)
        move.l #s_55, %d0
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
f_trial:
        lea -8(%a7), %a7
        move.l %a5, %a0
        move.l %a0, 4(%a7)
        move.l %a6, 0(%a7)
        move.l %a7, %a6
        lea -24(%a7), %a7
        move.l #g_TM_BYTES, %a0
        move.l 0(%a0), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L257
        move.l #s_56, %d0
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
L257:
        moveq #7, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #100, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #2, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_give
        lea 20(%a7), %a7
        move.l %d0, -4(%a6)
        moveq #7, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #0x3e8, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #2, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #2, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_give
        lea 20(%a7), %a7
        move.l %d0, -8(%a6)
        moveq #8, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #64, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #2, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #3, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_give
        lea 20(%a7), %a7
        move.l %d0, -12(%a6)
        move.l #s_57, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        lea 8(%pc), %a5
        bra.l f_tm_list
        move.l #s_58, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_puts
        lea 4(%a7), %a7
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #10, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_whose
        lea 4(%a7), %a7
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_putn
        lea 4(%a7), %a7
        move.l #s_59, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_puts
        lea 4(%a7), %a7
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #9, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_hand
        lea 8(%a7), %a7
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_whose
        lea 4(%a7), %a7
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_putn
        lea 4(%a7), %a7
        move.l #s_60, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        move.l #s_61, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_puts
        lea 4(%a7), %a7
        moveq #7, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_free
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #2, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #3, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_give
        lea 20(%a7), %a7
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L259
        move.l #s_62, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        bra.l L260
L259:
        move.l #s_63, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
L260:
        move.l #s_64, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_puts
        lea 4(%a7), %a7
        moveq #7, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_end_call
        lea 4(%a7), %a7
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_putn
        lea 4(%a7), %a7
        move.l #s_65, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        move.l #s_66, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_find
        lea 4(%a7), %a7
        move.l %d0, -16(%a6)
        move.l -16(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -16(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #4, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        movea.l %d0, %a1
        move.l 0(%a1), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #4, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        sub.l %d0, %d1
        move.l %d1, %d0
        move.l %d0, -20(%a6)
        lea 8(%pc), %a5
        bra.l f_tm_largest
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_inside
        lea 4(%a7), %a7
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #40, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -24(%a6)
        move.l -20(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        movea.l %d1, %a1
        move.l %d0, 0(%a1)
        move.l -24(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        movea.l %d1, %a1
        move.b %d0, 0(%a1)
        lea 8(%pc), %a5
        bra.l f_tm_check
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_putn
        lea 4(%a7), %a7
        move.l #s_67, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        move.l -20(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #0x5d4e, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        movea.l %d1, %a1
        move.l %d0, 0(%a1)
        move.l -24(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #0xe5, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        movea.l %d1, %a1
        move.b %d0, 0(%a1)
        moveq #7, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_leave
        lea 4(%a7), %a7
        moveq #9, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_leave
        lea 4(%a7), %a7
        move.l #s_68, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_puts
        lea 4(%a7), %a7
        lea 8(%pc), %a5
        bra.l f_tm_check
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_putn
        lea 4(%a7), %a7
        move.l #s_69, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        lea 8(%pc), %a5
        bra.l f_tm_list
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
L261:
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
        beq.l L263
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
        move.l #s_70, %d0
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
L262:
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -4(%a6)
        bra.l L261
L263:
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
        move.l #s_71, %d0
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
L264:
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
        beq.l L266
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
        beq.l L269
        move.l -8(%a6), %d0
        movea.l %d0, %a1
        move.l 0(%a1), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_72, %d0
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
L269:
        tst.l %d0
        beq.l L267
        move.l #s_70, %d0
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
        move.l #s_73, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_run
        lea 8(%a7), %a7
L267:
L265:
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -4(%a6)
        bra.l L264
L266:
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
L270:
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
        beq.l L272
        bra.l L270
L272:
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
        beq.l L274
        bra.l L271
L274:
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
        bne.l L278
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #127, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
L278:
        tst.l %d0
        beq.l L276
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
        beq.l L279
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
L279:
        bra.l L270
L276:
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
        beq.l L283
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #78, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        slt %d0
        andi.l #1, %d0
L283:
        tst.l %d0
        beq.l L281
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
L281:
        bra.l L270
L271:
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
L284:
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
        beq.l L286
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
L286:
        tst.l %d0
        beq.l L285
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -4(%a6)
        bra.l L284
L285:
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
        beq.l L287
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
L289:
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
        beq.l L290
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -4(%a6)
        bra.l L289
L290:
L287:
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
        beq.l L291
        moveq #1, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L291:
        move.l #b_LINE, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_74, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_same
        lea 8(%a7), %a7
        tst.l %d0
        beq.l L293
        move.l #s_75, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        move.l #s_76, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        move.l #s_77, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        move.l #s_78, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        move.l #s_79, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        move.l #s_80, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        move.l #s_81, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        move.l #s_82, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        move.l #s_83, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        move.l #s_84, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        move.l #s_85, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        move.l #s_86, %d0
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
L293:
        move.l #b_LINE, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_87, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_same
        lea 8(%a7), %a7
        tst.l %d0
        beq.l L295
        lea 8(%pc), %a5
        bra.l f_listing
        moveq #1, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L295:
        move.l #b_LINE, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_88, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_same
        lea 8(%a7), %a7
        tst.l %d0
        beq.l L297
        lea 8(%pc), %a5
        bra.l f_selftest
        moveq #1, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L297:
        move.l #b_LINE, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_89, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_same
        lea 8(%a7), %a7
        tst.l %d0
        beq.l L299
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L299:
        move.l #b_LINE, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_90, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_same
        lea 8(%a7), %a7
        tst.l %d0
        beq.l L301
        lea 8(%pc), %a5
        bra.l f_room
        moveq #1, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L301:
        move.l #b_LINE, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_91, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_same
        lea 8(%a7), %a7
        tst.l %d0
        beq.l L303
        lea 8(%pc), %a5
        bra.l f_load
        moveq #1, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L303:
        move.l #b_LINE, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_92, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_same
        lea 8(%a7), %a7
        tst.l %d0
        beq.l L305
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_drop
        lea 4(%a7), %a7
        moveq #1, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L305:
        move.l #b_LINE, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_93, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_same
        lea 8(%a7), %a7
        tst.l %d0
        beq.l L307
        lea 8(%pc), %a5
        bra.l f_tm_list
        moveq #1, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L307:
        move.l #b_LINE, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_94, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_same
        lea 8(%a7), %a7
        tst.l %d0
        beq.l L309
        lea 8(%pc), %a5
        bra.l f_tm_check
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_putn
        lea 4(%a7), %a7
        move.l #s_95, %d0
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
L309:
        move.l #b_LINE, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_96, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_same
        lea 8(%a7), %a7
        tst.l %d0
        beq.l L311
        lea 8(%pc), %a5
        bra.l f_trial
        moveq #1, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L311:
        move.l #b_LINE, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_97, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_same
        lea 8(%a7), %a7
        tst.l %d0
        bne.l L315
        move.l #b_LINE, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_98, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_same
        lea 8(%a7), %a7
L315:
        tst.l %d0
        beq.l L313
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
        beq.l L316
        move.l #s_53, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        bra.l L317
L316:
        move.l #b_LINE, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_98, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_same
        lea 8(%a7), %a7
        tst.l %d0
        beq.l L318
        move.l #s_99, %d0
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
        move.l #s_100, %d0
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
        move.l #s_101, %d0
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
        bra.l L319
L318:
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
        beq.l L320
        move.l #s_102, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        bra.l L321
L320:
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
L321:
L319:
L317:
        moveq #1, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L313:
        move.l #b_LINE, %d0
        move.l %d0, -8(%a6)
        move.l #b_LINE, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_103, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_same
        lea 8(%a7), %a7
        tst.l %d0
        beq.l L322
        move.l -4(%a6), %d0
        move.l %d0, -8(%a6)
L324:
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
        beq.l L326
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
L326:
        tst.l %d0
        beq.l L325
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -4(%a6)
        bra.l L324
L325:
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
        beq.l L327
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
L327:
L322:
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
        beq.l L329
        move.l #s_104, %d0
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
L329:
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
        move.l #s_105, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_106, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_107, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_108, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_put
        lea 20(%a7), %a7
        move.l #s_109, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_106, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_110, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_111, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_put
        lea 20(%a7), %a7
        move.l #s_112, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_113, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_114, %d0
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
        move.l #s_115, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_113, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_116, %d0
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
        move.l #s_117, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_113, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_118, %d0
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
        move.l #s_119, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_113, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_120, %d0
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
        move.l #s_121, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_113, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_122, %d0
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
        move.l #s_123, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_113, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_124, %d0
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
        move.l #s_125, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_113, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_126, %d0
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
        move.l #s_72, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_113, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_127, %d0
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
        move.l #b_SLOTS, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #0x40000, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_start
        lea 8(%a7), %a7
        move.l #s_128, %d0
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
        move.l #s_129, %d0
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
        move.l #s_130, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        move.l #s_131, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_puts
        lea 4(%a7), %a7
        move.l #g_TM_BYTES, %a0
        move.l 0(%a0), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_putn
        lea 4(%a7), %a7
        move.l #s_132, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        lea 8(%pc), %a5
        bra.l f_selftest
L331:
        move.l #s_133, %d0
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
        beq.l L333
        bra.l L332
L333:
        bra.l L331
L332:
        move.l #s_134, %d0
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
b_GF_KEY: .skip 8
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
