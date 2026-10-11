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
f_vt_at:
        lea -8(%a7), %a7
        move.l %a5, %a0
        move.l %a0, 4(%a7)
        move.l %a6, 0(%a7)
        move.l %a7, %a6
        move.l 12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #3, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l 8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #5, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        muls.l %d1, %d0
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
f_vt_new:
        lea -8(%a7), %a7
        move.l %a5, %a0
        move.l %a0, 4(%a7)
        move.l %a6, 0(%a7)
        move.l %a7, %a6
        lea -4(%a7), %a7
        move.l 12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #3, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l 8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #5, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        muls.l %d1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #4, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        muls.l %d1, %d0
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
        beq.l L139
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L139:
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #0x7b56, %d0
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
        move.l 8(%a6), %d0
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
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        movea.l %d1, %a1
        move.l %d0, 0(%a1)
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
f_vt_set:
        lea -8(%a7), %a7
        move.l %a5, %a0
        move.l %a0, 4(%a7)
        move.l %a6, 0(%a7)
        move.l %a7, %a6
        lea -4(%a7), %a7
        move.l 24(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l 20(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_vt_at
        lea 8(%a7), %a7
        move.l %d0, -4(%a6)
        move.l -4(%a6), %d0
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
        moveq #4, %d0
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
        move.l 20(%a6), %d0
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
f_vt_put:
        lea -8(%a7), %a7
        move.l %a5, %a0
        move.l %a0, 4(%a7)
        move.l %a6, 0(%a7)
        move.l %a7, %a6
        move.l 16(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l 12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_vt_at
        lea 8(%a7), %a7
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #12, %d0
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
f_vt_get:
        lea -8(%a7), %a7
        move.l %a5, %a0
        move.l %a0, 4(%a7)
        move.l %a6, 0(%a7)
        move.l %a7, %a6
        move.l 12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l 8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_vt_at
        lea 8(%a7), %a7
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #12, %d0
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
f_vt_row:
        lea -8(%a7), %a7
        move.l %a5, %a0
        move.l %a0, 4(%a7)
        move.l %a6, 0(%a7)
        move.l %a7, %a6
        lea -8(%a7), %a7
        move.l 16(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l 12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_vt_get
        lea 8(%a7), %a7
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
        bne.l L143
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_whose
        lea 4(%a7), %a7
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l 8(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sne %d0
        andi.l #1, %d0
L143:
        tst.l %d0
        beq.l L141
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L141:
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_find
        lea 4(%a7), %a7
        move.l %d0, -8(%a6)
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
        bne.l L146
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_inside
        lea 4(%a7), %a7
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -4(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sne %d0
        andi.l #1, %d0
L146:
        tst.l %d0
        beq.l L144
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L144:
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_holds
        lea 4(%a7), %a7
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #4, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        divs.l %d0, %d1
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
f_vt_check:
        lea -8(%a7), %a7
        move.l %a5, %a0
        move.l %a0, 4(%a7)
        move.l %a6, 0(%a7)
        move.l %a7, %a6
        lea -40(%a7), %a7
        move.l 8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_whose
        lea 4(%a7), %a7
        move.l %d0, -4(%a6)
        move.l 8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_find
        lea 4(%a7), %a7
        move.l %d0, -8(%a6)
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        slt %d0
        andi.l #1, %d0
        tst.l %d0
        bne.l L149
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
        bne.l L149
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
        sne %d0
        andi.l #1, %d0
        tst.l %d0
        bne.l L149
        move.l 8(%a6), %d0
        movea.l %d0, %a1
        move.l 0(%a1), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #0x7b56, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sne %d0
        andi.l #1, %d0
L149:
        tst.l %d0
        beq.l L147
        moveq #-1, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L147:
        move.l 8(%a6), %d0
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
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        slt %d0
        andi.l #1, %d0
        tst.l %d0
        bne.l L152
        moveq #3, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #5, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        muls.l %d1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #4, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        muls.l %d1, %d0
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
        cmp.l %d0, %d1
        sgt %d0
        andi.l #1, %d0
L152:
        tst.l %d0
        beq.l L150
        moveq #-1, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L150:
        moveq #0, %d0
        move.l %d0, -16(%a6)
        move.l -12(%a6), %d0
        move.l %d0, -40(%a6)
L153:
        move.l -16(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -40(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        slt %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L155
        move.l 8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -16(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_vt_at
        lea 8(%a7), %a7
        move.l %d0, -20(%a6)
        move.l -20(%a6), %d0
        movea.l %d0, %a1
        move.l 0(%a1), %d0
        move.l %d0, -24(%a6)
        move.l -20(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #4, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        movea.l %d0, %a1
        move.l 0(%a1), %d0
        move.l %d0, -28(%a6)
        move.l -20(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #8, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        movea.l %d0, %a1
        move.l 0(%a1), %d0
        move.l %d0, -32(%a6)
        move.l -24(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        slt %d0
        andi.l #1, %d0
        tst.l %d0
        bne.l L158
        move.l -24(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #15, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sge %d0
        andi.l #1, %d0
L158:
        tst.l %d0
        beq.l L156
        move.l -16(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L156:
        move.l -24(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #2, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sge %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L159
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
        bne.l L163
        move.l -28(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -12(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sge %d0
        andi.l #1, %d0
        tst.l %d0
        bne.l L163
        move.l -32(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        slt %d0
        andi.l #1, %d0
        tst.l %d0
        bne.l L163
        move.l -32(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -12(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sge %d0
        andi.l #1, %d0
L163:
        tst.l %d0
        beq.l L161
        move.l -16(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L161:
        move.l -24(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #10, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sne %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L166
        move.l -28(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -16(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sge %d0
        andi.l #1, %d0
        tst.l %d0
        bne.l L167
        move.l -32(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -16(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sge %d0
        andi.l #1, %d0
L167:
L166:
        tst.l %d0
        beq.l L164
        move.l -16(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L164:
L159:
        move.l -24(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #11, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sge %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L168
        move.l 8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -16(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_vt_row
        lea 12(%a7), %a7
        move.l %d0, -36(%a6)
        move.l -36(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        bne.l L172
        move.l 8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -28(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_vt_row
        lea 12(%a7), %a7
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -36(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        slt %d0
        andi.l #1, %d0
L172:
        tst.l %d0
        beq.l L170
        move.l -16(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L170:
        move.l -24(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #14, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sne %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L175
        move.l 8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -32(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_vt_row
        lea 12(%a7), %a7
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -36(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        slt %d0
        andi.l #1, %d0
L175:
        tst.l %d0
        beq.l L173
        move.l -16(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L173:
L168:
L154:
        move.l -16(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -16(%a6)
        bra.l L153
L155:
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
f_vt_work:
        lea -8(%a7), %a7
        move.l %a5, %a0
        move.l %a0, 4(%a7)
        move.l %a6, 0(%a7)
        move.l %a7, %a6
        lea -40(%a7), %a7
        move.l 16(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l 12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_vt_at
        lea 8(%a7), %a7
        move.l %d0, -4(%a6)
        move.l -4(%a6), %d0
        movea.l %d0, %a1
        move.l 0(%a1), %d0
        move.l %d0, -8(%a6)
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
        beq.l L176
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L176:
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #10, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L178
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L178:
        move.l 16(%a6), %d0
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
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_vt_get
        lea 8(%a7), %a7
        move.l %d0, -12(%a6)
        move.l 16(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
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
        bra.l f_vt_get
        lea 8(%a7), %a7
        move.l %d0, -16(%a6)
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #11, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sge %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L180
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #12, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        movea.l %d0, %a1
        move.l 0(%a1), %d0
        move.l %d0, -24(%a6)
        moveq #0, %d0
        move.l %d0, -28(%a6)
        move.l 16(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l 12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l 8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_vt_row
        lea 12(%a7), %a7
        move.l %d0, -40(%a6)
L182:
        move.l -28(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -40(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        slt %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L184
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -28(%a6), %d0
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
        move.l %d0, -32(%a6)
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #14, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L185
        move.l -32(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #-1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        eor.l %d1, %d0
        move.l %d0, -32(%a6)
        bra.l L186
L185:
        move.l -16(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -28(%a6), %d0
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
        move.l %d0, -36(%a6)
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #11, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L187
        move.l -32(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -36(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        and.l %d1, %d0
        move.l %d0, -32(%a6)
        bra.l L188
L187:
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #12, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L189
        move.l -32(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -36(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        or.l %d1, %d0
        move.l %d0, -32(%a6)
        bra.l L190
L189:
        move.l -32(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -36(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        eor.l %d1, %d0
        move.l %d0, -32(%a6)
L190:
L188:
L186:
        move.l -24(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -28(%a6), %d0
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
        move.l -32(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        movea.l %d1, %a1
        move.l %d0, 0(%a1)
L183:
        move.l -28(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -28(%a6)
        bra.l L182
L184:
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L180:
        moveq #0, %d0
        move.l %d0, -20(%a6)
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
        beq.l L191
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -16(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        and.l %d1, %d0
        move.l %d0, -20(%a6)
        bra.l L192
L191:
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
        beq.l L193
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -16(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        or.l %d1, %d0
        move.l %d0, -20(%a6)
        bra.l L194
L193:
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
        beq.l L195
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -16(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        eor.l %d1, %d0
        move.l %d0, -20(%a6)
        bra.l L196
L195:
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #5, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L197
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #-1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        eor.l %d1, %d0
        move.l %d0, -20(%a6)
        bra.l L198
L197:
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #6, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L199
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -16(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -20(%a6)
        bra.l L200
L199:
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #7, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L201
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -16(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        sub.l %d0, %d1
        move.l %d1, %d0
        move.l %d0, -20(%a6)
        bra.l L202
L201:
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
        beq.l L203
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -16(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        slt %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L205
        moveq #1, %d0
        move.l %d0, -20(%a6)
L205:
        bra.l L204
L203:
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #12, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        movea.l %d0, %a1
        move.l 0(%a1), %d0
        move.l %d0, -20(%a6)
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
        beq.l L207
        move.l -16(%a6), %d0
        move.l %d0, -20(%a6)
L207:
L204:
L202:
L200:
L198:
L196:
L194:
L192:
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #12, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -20(%a6), %d0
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
f_vt_run:
        lea -8(%a7), %a7
        move.l %a5, %a0
        move.l %a0, 4(%a7)
        move.l %a6, 0(%a7)
        move.l %a7, %a6
        lea -36(%a7), %a7
        move.l 12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_vt_check
        lea 4(%a7), %a7
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sne %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L209
        move.l #g_VT_REFUSED, %a0
        move.l 0(%a0), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l #g_VT_REFUSED, %a0
        move.l %d0, 0(%a0)
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L209:
        move.l 12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_whose
        lea 4(%a7), %a7
        move.l %d0, -4(%a6)
        move.l 12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #4, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        movea.l %d0, %a1
        move.l 0(%a1), %d0
        move.l %d0, -8(%a6)
        moveq #0, %d0
        move.l %d0, -12(%a6)
        move.l 8(%a6), %d0
        move.l %d0, -24(%a6)
L211:
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -24(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        slt %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L213
        moveq #0, %d0
        move.l %d0, -16(%a6)
        move.l -8(%a6), %d0
        move.l %d0, -28(%a6)
L214:
        move.l -16(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -28(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        slt %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L216
        move.l 12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -16(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_vt_work
        lea 12(%a7), %a7
L215:
        move.l -16(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -16(%a6)
        bra.l L214
L216:
        moveq #0, %d0
        move.l %d0, -16(%a6)
        move.l -8(%a6), %d0
        move.l %d0, -32(%a6)
L217:
        move.l -16(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -32(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        slt %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L219
        move.l 12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -16(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_vt_at
        lea 8(%a7), %a7
        move.l %d0, -20(%a6)
        move.l -20(%a6), %d0
        movea.l %d0, %a1
        move.l 0(%a1), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #10, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L220
        move.l -20(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #16, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l 12(%a6), %d0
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
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_vt_get
        lea 8(%a7), %a7
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        movea.l %d1, %a1
        move.l %d0, 0(%a1)
L220:
L218:
        move.l -16(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -16(%a6)
        bra.l L217
L219:
        moveq #0, %d0
        move.l %d0, -16(%a6)
        move.l -8(%a6), %d0
        move.l %d0, -36(%a6)
L222:
        move.l -16(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -36(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        slt %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L224
        move.l 12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -16(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_vt_at
        lea 8(%a7), %a7
        move.l %d0, -20(%a6)
        move.l -20(%a6), %d0
        movea.l %d0, %a1
        move.l 0(%a1), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #10, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L225
        move.l -20(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #12, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -20(%a6), %d0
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
        movea.l %d1, %a1
        move.l %d0, 0(%a1)
L225:
L223:
        move.l -16(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -16(%a6)
        bra.l L222
L224:
        move.l 12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #8, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l 12(%a6), %d0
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
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        movea.l %d1, %a1
        move.l %d0, 0(%a1)
L212:
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -12(%a6)
        bra.l L211
L213:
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
f_vt_name:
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
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L227
        move.l #s_24, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L227:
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
        beq.l L229
        move.l #s_25, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L229:
        move.l 8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #2, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L231
        move.l #s_26, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L231:
        move.l 8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #3, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L233
        move.l #s_27, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L233:
        move.l 8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #4, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L235
        move.l #s_28, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L235:
        move.l 8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #5, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L237
        move.l #s_29, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L237:
        move.l 8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #6, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L239
        move.l #s_30, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L239:
        move.l 8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #7, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L241
        move.l #s_31, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L241:
        move.l 8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #8, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L243
        move.l #s_32, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L243:
        move.l 8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #9, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L245
        move.l #s_33, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L245:
        move.l 8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #10, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L247
        move.l #s_34, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L247:
        move.l 8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #11, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L249
        move.l #s_35, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L249:
        move.l 8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #12, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L251
        move.l #s_36, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L251:
        move.l 8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #13, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L253
        move.l #s_37, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L253:
        move.l 8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #14, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L255
        move.l #s_38, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L255:
        move.l #s_39, %d0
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
f_vt_list:
        lea -8(%a7), %a7
        move.l %a5, %a0
        move.l %a0, 4(%a7)
        move.l %a6, 0(%a7)
        move.l %a7, %a6
        lea -20(%a7), %a7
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
        moveq #0, %d0
        move.l %d0, -8(%a6)
        move.l -4(%a6), %d0
        move.l %d0, -20(%a6)
L257:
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
        beq.l L259
        move.l 8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_vt_at
        lea 8(%a7), %a7
        move.l %d0, -12(%a6)
        move.l -12(%a6), %d0
        movea.l %d0, %a1
        move.l 0(%a1), %d0
        move.l %d0, -16(%a6)
        move.l #s_40, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_puts
        lea 4(%a7), %a7
        move.l -8(%a6), %d0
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
        move.l -16(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_vt_name
        lea 4(%a7), %a7
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_puts
        lea 4(%a7), %a7
        move.l -16(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #2, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sge %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L260
        move.l #s_41, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_puts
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
        bra.l f_tm_putn
        lea 4(%a7), %a7
        move.l -16(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #5, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sne %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L264
        move.l -16(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #10, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sne %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L264
        move.l -16(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #14, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sne %d0
        andi.l #1, %d0
L264:
        tst.l %d0
        beq.l L262
        move.l #s_42, %d0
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
L262:
L260:
        move.l -16(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #11, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        slt %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L265
        move.l #s_43, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_puts
        lea 4(%a7), %a7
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
        bra.l f_tm_putn
        lea 4(%a7), %a7
L265:
        lea 8(%pc), %a5
        bra.l f_tm_nl
L258:
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -8(%a6)
        bra.l L257
L259:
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
f_puts:
        lea -8(%a7), %a7
        move.l %a5, %a0
        move.l %a0, 4(%a7)
        move.l %a6, 0(%a7)
        move.l %a7, %a6
L267:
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
        beq.l L268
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
        bra.l L267
L268:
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
        beq.l L269
        moveq #45, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f___putc
        lea 4(%a7), %a7
        move.l 8(%a6), %d0
        neg.l %d0
        move.l %d0, 8(%a6)
L269:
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
        beq.l L271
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
L271:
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
L273:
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
        beq.l L275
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
L275:
        tst.l %d0
        beq.l L274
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
        bra.l L273
L274:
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
L276:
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
        beq.l L277
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -4(%a6)
        bra.l L276
L277:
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
L278:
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
        beq.l L280
        moveq #32, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f___putc
        lea 4(%a7), %a7
L279:
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -4(%a6)
        bra.l L278
L280:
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
        beq.l L281
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L281:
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
L283:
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
        beq.l L285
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
        beq.l L286
        move.l -8(%a6), %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L286:
L284:
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -4(%a6)
        bra.l L283
L285:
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
        beq.l L288
        move.l 12(%a6), %d0
        movea.l %d0, %a1
        move.l 0(%a1), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_puts
        lea 4(%a7), %a7
        move.l #s_44, %d0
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
L288:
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
        move.l #s_45, %d0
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
        move.l #s_46, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_puts
        lea 4(%a7), %a7
        moveq #2, %d0
        move.l %d0, -4(%a6)
        moveq #100, %d0
        move.l %d0, -16(%a6)
L290:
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
        beq.l L292
        moveq #2, %d0
        move.l %d0, -8(%a6)
        moveq #1, %d0
        move.l %d0, -12(%a6)
L293:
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
        beq.l L294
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
        beq.l L295
        moveq #0, %d0
        move.l %d0, -12(%a6)
        bra.l L294
L295:
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -8(%a6)
        bra.l L293
L294:
        move.l -12(%a6), %d0
        tst.l %d0
        beq.l L297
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
L297:
L291:
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -4(%a6)
        bra.l L290
L292:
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
        move.l #s_47, %d0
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
L299:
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
        beq.l L301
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
L300:
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -12(%a6)
        bra.l L299
L301:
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
L302:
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
        beq.l L304
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -8(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -4(%a6)
L303:
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -8(%a6)
        bra.l L302
L304:
        move.l #s_48, %d0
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
        beq.l L305
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L305:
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
        move.l #s_49, %d0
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
        move.l #s_50, %d0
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
        beq.l L307
        move.l #s_51, %d0
        move.l %d0, 8(%a6)
L307:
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
        beq.l L309
        moveq #31, %d0
        move.l %d0, -4(%a6)
L309:
        moveq #0, %d0
        move.l %d0, -8(%a6)
        move.l -4(%a6), %d0
        move.l %d0, -20(%a6)
L311:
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
        beq.l L313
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
L312:
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -8(%a6)
        bra.l L311
L313:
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
L314:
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
        beq.l L316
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
L317:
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
        beq.l L319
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
        beq.l L320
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
L320:
L318:
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -12(%a6)
        bra.l L317
L319:
L315:
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -8(%a6)
        bra.l L314
L316:
        move.l #s_52, %d0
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
        move.l #s_54, %d0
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
        move.l #s_55, %d0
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
        move.l #s_56, %d0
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
        move.l #s_57, %d0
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
        move.l #s_58, %d0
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
        move.l #s_59, %d0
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
        move.l #s_60, %d0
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
        move.l #s_61, %d0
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
        beq.l L322
        move.l #s_62, %d0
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
L322:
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
        beq.l L324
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
        beq.l L326
        move.l #g_OWNER, %a0
        move.l 0(%a0), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_may
        lea 4(%a7), %a7
        move.l %d0, -8(%a6)
L326:
L324:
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
        beq.l L328
        move.l #s_63, %d0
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
L328:
        move.l #s_64, %d0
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
        move.l #s_65, %d0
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
        move.l #s_66, %d0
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
L330:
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
        beq.l L331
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
        beq.l L332
        bra.l L330
L332:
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
        beq.l L336
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #57, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sle %d0
        andi.l #1, %d0
L336:
        tst.l %d0
        beq.l L334
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #48, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        sub.l %d0, %d1
        move.l %d1, %d0
        move.l %d0, -16(%a6)
        bra.l L335
L334:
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
        beq.l L339
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #102, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sle %d0
        andi.l #1, %d0
L339:
        tst.l %d0
        beq.l L337
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #87, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        sub.l %d0, %d1
        move.l %d1, %d0
        move.l %d0, -16(%a6)
        bra.l L338
L337:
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
        beq.l L342
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #70, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sle %d0
        andi.l #1, %d0
L342:
        tst.l %d0
        beq.l L340
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #55, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        sub.l %d0, %d1
        move.l %d1, %d0
        move.l %d0, -16(%a6)
        bra.l L341
L340:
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
        beq.l L343
        moveq #-1, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L343:
L341:
L338:
L335:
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
        beq.l L345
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
L345:
        bra.l L330
L331:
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
        beq.l L347
        lea 8(%pc), %a5
        bra.l f_room
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L347:
        moveq #40, %d0
        move.l %d0, -4(%a6)
        move.l #s_67, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        moveq #0, %d0
        move.l %d0, -8(%a6)
L349:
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
        beq.l L350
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
        beq.l L351
        move.l #s_68, %d0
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
L351:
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
        bra.l L349
L350:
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
        beq.l L353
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
        beq.l L353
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
        beq.l L353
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
L353:
        move.l %d0, -20(%a6)
        move.l -20(%a6), %d0
        tst.l %d0
        beq.l L354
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
        beq.l L354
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
        beq.l L354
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
        beq.l L354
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
L354:
        move.l %d0, -20(%a6)
        moveq #0, %d0
        move.l %d0, -24(%a6)
        move.l -20(%a6), %d0
        tst.l %d0
        beq.l L355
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
L355:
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
        beq.l L357
        moveq #0, %d0
        move.l %d0, -32(%a6)
        move.l -4(%a6), %d0
        move.l %d0, -36(%a6)
L359:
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
        beq.l L361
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
L360:
        move.l -32(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -32(%a6)
        bra.l L359
L361:
L357:
L362:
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
        beq.l L364
        bra.l L363
L364:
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
        beq.l L368
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -12(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        slt %d0
        andi.l #1, %d0
L368:
        tst.l %d0
        beq.l L366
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
L366:
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -8(%a6)
        bra.l L362
L363:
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
        bne.l L371
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -12(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        sne %d0
        andi.l #1, %d0
L371:
        tst.l %d0
        beq.l L369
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
        beq.l L372
        move.l -24(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_take
        lea 4(%a7), %a7
L372:
        move.l #s_69, %d0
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
L369:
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
        move.l #s_70, %d0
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
        move.l #s_71, %d0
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
        move.l #s_72, %d0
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
        beq.l L374
        move.l #s_73, %d0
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
L374:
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
        beq.l L376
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
L376:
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
        beq.l L378
        move.l #s_74, %d0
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
L378:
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
L380:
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
        beq.l L381
        moveq #0, %d0
        move.l %d0, -16(%a6)
        moveq #5, %d0
        move.l %d0, -20(%a6)
L382:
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
        beq.l L384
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
L383:
        move.l -16(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -16(%a6)
        bra.l L382
L384:
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #20, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -4(%a6)
        bra.l L380
L381:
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
        move.l #s_75, %d0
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
        beq.l L385
        move.l #s_76, %d0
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
L385:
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
        move.l #s_77, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        lea 8(%pc), %a5
        bra.l f_tm_list
        move.l #s_78, %d0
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
        move.l #s_79, %d0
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
        beq.l L387
        move.l #s_82, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        bra.l L388
L387:
        move.l #s_83, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
L388:
        move.l #s_84, %d0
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
        move.l #s_87, %d0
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
        move.l #s_88, %d0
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
        move.l #s_89, %d0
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
f_circuits:
        lea -8(%a7), %a7
        move.l %a5, %a0
        move.l %a0, 4(%a7)
        move.l %a6, 0(%a7)
        move.l %a7, %a6
        lea -44(%a7), %a7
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
        beq.l L389
        move.l #s_90, %d0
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
L389:
        move.l #s_91, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        moveq #7, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #8, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_vt_new
        lea 8(%a7), %a7
        move.l %d0, -4(%a6)
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_vt_set
        lea 20(%a7), %a7
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_vt_set
        lea 20(%a7), %a7
        move.l -4(%a6), %d0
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
        moveq #0, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_vt_set
        lea 20(%a7), %a7
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #3, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #4, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_vt_set
        lea 20(%a7), %a7
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #4, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #4, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #3, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #2, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_vt_set
        lea 20(%a7), %a7
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #5, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #2, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_vt_set
        lea 20(%a7), %a7
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #6, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #2, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #3, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #2, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_vt_set
        lea 20(%a7), %a7
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #7, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #3, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #5, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #6, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_vt_set
        lea 20(%a7), %a7
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_vt_put
        lea 12(%a7), %a7
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_vt_put
        lea 12(%a7), %a7
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #2, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_vt_put
        lea 12(%a7), %a7
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_vt_run
        lea 8(%a7), %a7
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_vt_list
        lea 4(%a7), %a7
        move.l #s_92, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_puts
        lea 4(%a7), %a7
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #4, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_vt_get
        lea 8(%a7), %a7
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_putn
        lea 4(%a7), %a7
        move.l #s_93, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_puts
        lea 4(%a7), %a7
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #7, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_vt_get
        lea 8(%a7), %a7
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
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #12, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_vt_put
        lea 12(%a7), %a7
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #10, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_vt_put
        lea 12(%a7), %a7
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #2, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_vt_put
        lea 12(%a7), %a7
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_vt_run
        lea 8(%a7), %a7
        move.l #s_94, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_puts
        lea 4(%a7), %a7
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #4, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_vt_get
        lea 8(%a7), %a7
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_putn
        lea 4(%a7), %a7
        move.l #s_95, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_puts
        lea 4(%a7), %a7
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #7, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_vt_get
        lea 8(%a7), %a7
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
        moveq #7, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #3, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_vt_new
        lea 8(%a7), %a7
        move.l %d0, -8(%a6)
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #3, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_vt_put
        lea 12(%a7), %a7
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #10, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #2, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_vt_set
        lea 20(%a7), %a7
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #2, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #6, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_vt_set
        lea 20(%a7), %a7
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #10, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_vt_run
        lea 8(%a7), %a7
        move.l #s_96, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_puts
        lea 4(%a7), %a7
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_vt_get
        lea 8(%a7), %a7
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
        moveq #7, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #32, %d0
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
        moveq #7, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #32, %d0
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
        move.l %d0, -16(%a6)
        moveq #7, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #32, %d0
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
        move.l %d0, -20(%a6)
        moveq #0, %d0
        move.l %d0, -24(%a6)
        moveq #8, %d0
        move.l %d0, -40(%a6)
L391:
        move.l -24(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -40(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        slt %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L393
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -24(%a6), %d0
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
        move.l -24(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #5, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        muls.l %d1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        movea.l %d1, %a1
        move.l %d0, 0(%a1)
        move.l -16(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -24(%a6), %d0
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
        move.l #0xff, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -24(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        sub.l %d0, %d1
        move.l %d1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        movea.l %d1, %a1
        move.l %d0, 0(%a1)
L392:
        move.l -24(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -24(%a6)
        bra.l L391
L393:
        moveq #7, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #3, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_vt_new
        lea 8(%a7), %a7
        move.l %d0, -28(%a6)
        move.l -28(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_vt_put
        lea 12(%a7), %a7
        move.l -28(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -16(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_vt_put
        lea 12(%a7), %a7
        move.l -28(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #2, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #13, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_vt_set
        lea 20(%a7), %a7
        move.l -28(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #2, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -20(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_vt_put
        lea 12(%a7), %a7
        move.l -28(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_vt_run
        lea 8(%a7), %a7
        moveq #0, %d0
        move.l %d0, -32(%a6)
        moveq #0, %d0
        move.l %d0, -24(%a6)
        moveq #8, %d0
        move.l %d0, -44(%a6)
L394:
        move.l -24(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -44(%a6), %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        slt %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L396
        move.l -20(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -24(%a6), %d0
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
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -12(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -24(%a6), %d0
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
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -16(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -24(%a6), %d0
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
        eor.l %d1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L397
        move.l -32(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -32(%a6)
L397:
L395:
        move.l -24(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -24(%a6)
        bra.l L394
L396:
        move.l #s_97, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_puts
        lea 4(%a7), %a7
        move.l -32(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_putn
        lea 4(%a7), %a7
        move.l #s_98, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_puts
        lea 4(%a7), %a7
        move.l -20(%a6), %d0
        movea.l %d0, %a1
        move.l 0(%a1), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_putn
        lea 4(%a7), %a7
        move.l #s_99, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_puts
        lea 4(%a7), %a7
        move.l -20(%a6), %d0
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
        lea 8(%pc), %a5
        bra.l f_putn
        lea 4(%a7), %a7
        move.l #s_22, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        move.l #s_100, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #3, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #4, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #9, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_vt_set
        lea 20(%a7), %a7
        move.l #s_101, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_puts
        lea 4(%a7), %a7
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_vt_run
        lea 8(%a7), %a7
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L399
        move.l #s_102, %d0
        bra.l L400
L399:
        move.l #s_103, %d0
L400:
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #3, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #4, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #6, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_vt_set
        lea 20(%a7), %a7
        move.l #s_104, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_puts
        lea 4(%a7), %a7
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_vt_run
        lea 8(%a7), %a7
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L401
        move.l #s_102, %d0
        bra.l L402
L401:
        move.l #s_103, %d0
L402:
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        moveq #8, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #32, %d0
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
        move.l %d0, -36(%a6)
        move.l -28(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l -36(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_vt_put
        lea 12(%a7), %a7
        move.l #s_105, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_puts
        lea 4(%a7), %a7
        move.l -28(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_vt_run
        lea 8(%a7), %a7
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
        tst.l %d0
        beq.l L403
        move.l #s_102, %d0
        bra.l L404
L403:
        move.l #s_103, %d0
L404:
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        moveq #7, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_leave
        lea 4(%a7), %a7
        moveq #8, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_tm_leave
        lea 4(%a7), %a7
        move.l #s_106, %d0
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
        move.l #s_107, %d0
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
L405:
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
        beq.l L407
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
        move.l #s_40, %d0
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
L406:
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -4(%a6)
        bra.l L405
L407:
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
        move.l #s_108, %d0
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
L408:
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
        beq.l L410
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
        beq.l L413
        move.l -8(%a6), %d0
        movea.l %d0, %a1
        move.l 0(%a1), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_109, %d0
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
L413:
        tst.l %d0
        beq.l L411
        move.l #s_40, %d0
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
        move.l #s_110, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_run
        lea 8(%a7), %a7
L411:
L409:
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -4(%a6)
        bra.l L408
L410:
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
L414:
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
        beq.l L416
        bra.l L414
L416:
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
        beq.l L418
        bra.l L415
L418:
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
        bne.l L422
        move.l -8(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #127, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        seq %d0
        andi.l #1, %d0
L422:
        tst.l %d0
        beq.l L420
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
        beq.l L423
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
L423:
        bra.l L414
L420:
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
        beq.l L427
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #78, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        cmp.l %d0, %d1
        slt %d0
        andi.l #1, %d0
L427:
        tst.l %d0
        beq.l L425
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
L425:
        bra.l L414
L415:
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
L428:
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
        beq.l L430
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
L430:
        tst.l %d0
        beq.l L429
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -4(%a6)
        bra.l L428
L429:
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
        beq.l L431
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
L433:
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
        beq.l L434
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -4(%a6)
        bra.l L433
L434:
L431:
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
        beq.l L435
        moveq #1, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L435:
        move.l #b_LINE, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_111, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_same
        lea 8(%a7), %a7
        tst.l %d0
        beq.l L437
        move.l #s_112, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        move.l #s_113, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        move.l #s_114, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        move.l #s_115, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        move.l #s_116, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        move.l #s_117, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        move.l #s_118, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        move.l #s_119, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        move.l #s_120, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        move.l #s_121, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        move.l #s_122, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        move.l #s_123, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        move.l #s_124, %d0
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
L437:
        move.l #b_LINE, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_125, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_same
        lea 8(%a7), %a7
        tst.l %d0
        beq.l L439
        lea 8(%pc), %a5
        bra.l f_listing
        moveq #1, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L439:
        move.l #b_LINE, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_126, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_same
        lea 8(%a7), %a7
        tst.l %d0
        beq.l L441
        lea 8(%pc), %a5
        bra.l f_selftest
        moveq #1, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L441:
        move.l #b_LINE, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_127, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_same
        lea 8(%a7), %a7
        tst.l %d0
        beq.l L443
        moveq #0, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L443:
        move.l #b_LINE, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_128, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_same
        lea 8(%a7), %a7
        tst.l %d0
        beq.l L445
        lea 8(%pc), %a5
        bra.l f_room
        moveq #1, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L445:
        move.l #b_LINE, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_129, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_same
        lea 8(%a7), %a7
        tst.l %d0
        beq.l L447
        lea 8(%pc), %a5
        bra.l f_load
        moveq #1, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L447:
        move.l #b_LINE, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_130, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_same
        lea 8(%a7), %a7
        tst.l %d0
        beq.l L449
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
L449:
        move.l #b_LINE, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_131, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_same
        lea 8(%a7), %a7
        tst.l %d0
        beq.l L451
        lea 8(%pc), %a5
        bra.l f_tm_list
        moveq #1, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L451:
        move.l #b_LINE, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_132, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_same
        lea 8(%a7), %a7
        tst.l %d0
        beq.l L453
        lea 8(%pc), %a5
        bra.l f_tm_check
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_putn
        lea 4(%a7), %a7
        move.l #s_107, %d0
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
L453:
        move.l #b_LINE, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_133, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_same
        lea 8(%a7), %a7
        tst.l %d0
        beq.l L455
        lea 8(%pc), %a5
        bra.l f_trial
        moveq #1, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L455:
        move.l #b_LINE, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_134, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_same
        lea 8(%a7), %a7
        tst.l %d0
        beq.l L457
        lea 8(%pc), %a5
        bra.l f_circuits
        moveq #1, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L457:
        move.l #b_LINE, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_135, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_same
        lea 8(%a7), %a7
        tst.l %d0
        bne.l L461
        move.l #b_LINE, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_136, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_same
        lea 8(%a7), %a7
L461:
        tst.l %d0
        beq.l L459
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
        beq.l L462
        move.l #s_73, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        bra.l L463
L462:
        move.l #b_LINE, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_136, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_same
        lea 8(%a7), %a7
        tst.l %d0
        beq.l L464
        move.l #s_137, %d0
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
        move.l #s_138, %d0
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
        move.l #s_139, %d0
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
        bra.l L465
L464:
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
        beq.l L466
        move.l #s_140, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        bra.l L467
L466:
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
L467:
L465:
L463:
        moveq #1, %d0
        move.l %a6, %a7
        move.l 0(%a7), %a6
        move.l 4(%a7), %a0
        move.l %a0, %a5
        lea 8(%a7), %a7
        jmp (%a5)
L459:
        move.l #b_LINE, %d0
        move.l %d0, -8(%a6)
        move.l #b_LINE, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_141, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_same
        lea 8(%a7), %a7
        tst.l %d0
        beq.l L468
        move.l -4(%a6), %d0
        move.l %d0, -8(%a6)
L470:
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
        beq.l L472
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
L472:
        tst.l %d0
        beq.l L471
        move.l -4(%a6), %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #1, %d0
        move.l 0(%a7), %d1
        lea 4(%a7), %a7
        add.l %d1, %d0
        move.l %d0, -4(%a6)
        bra.l L470
L471:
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
        beq.l L473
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
L473:
L468:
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
        beq.l L475
        move.l #s_142, %d0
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
L475:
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
        move.l #s_143, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_144, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_145, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_146, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_put
        lea 20(%a7), %a7
        move.l #s_147, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_144, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_148, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_149, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        moveq #0, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_put
        lea 20(%a7), %a7
        move.l #s_150, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_151, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_152, %d0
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
        move.l #s_153, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_151, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_154, %d0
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
        move.l #s_155, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_151, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_156, %d0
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
        move.l #s_157, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_151, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_158, %d0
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
        move.l #s_159, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_151, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_160, %d0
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
        move.l #s_161, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_151, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_162, %d0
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
        move.l #s_163, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_151, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_164, %d0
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
        move.l #s_109, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_151, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        move.l #s_165, %d0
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
        move.l #s_166, %d0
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
        move.l #s_167, %d0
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
        move.l #s_168, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        move.l #s_169, %d0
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
        move.l #s_170, %d0
        lea -4(%a7), %a7
        move.l %d0, 0(%a7)
        lea 8(%pc), %a5
        bra.l f_say
        lea 4(%a7), %a7
        lea 8(%pc), %a5
        bra.l f_selftest
L477:
        move.l #s_171, %d0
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
        beq.l L479
        bra.l L478
L479:
        bra.l L477
L478:
        move.l #s_172, %d0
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
b_GF_KEY: .skip 8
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
