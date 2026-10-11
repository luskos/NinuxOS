# Seed.asmo for PowerPC 32-bit
# written by py2asm for many machines (pyton/py2many.py), in the syntax of GNU as.
# The bytes of the image were packed by the same back that wrote this text.

        .org 0x100
        .text
boot:
        lis 1, boot_stack_top@h
        ori 1, 1, boot_stack_top@l
        bl f___start
halted:
        b halted
f___start:
        addi 1, 1, -8
        mflr 9
        stw 9, 4(1)
        stw 31, 0(1)
        mr 31, 1
        bl f_main
        b halted
f___putc:
        addi 1, 1, -8
        mflr 9
        stw 9, 4(1)
        stw 31, 0(1)
        mr 31, 1
L1:
        lis 3, 0x8000
        ori 3, 3, 0x3fd
        lbz 3, 0(3)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 32
        lwz 4, 0(1)
        addi 1, 1, 4
        and 3, 4, 3
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 0
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L2
        b L1
L2:
        lis 3, 0x8000
        ori 3, 3, 0x3f8
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, 8(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        stb 3, 0(4)
        li 3, 0
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
        li 3, 0
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
f___getc:
        addi 1, 1, -8
        mflr 9
        stw 9, 4(1)
        stw 31, 0(1)
        mr 31, 1
        lis 3, 0x8000
        ori 3, 3, 0x3fd
        lbz 3, 0(3)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 1
        lwz 4, 0(1)
        addi 1, 1, 4
        and 3, 4, 3
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 0
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L3
        li 3, -1
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
L3:
        lis 3, 0x8000
        ori 3, 3, 0x3f8
        lbz 3, 0(3)
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
        li 3, 0
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
f_puts:
        addi 1, 1, -8
        mflr 9
        stw 9, 4(1)
        stw 31, 0(1)
        mr 31, 1
L5:
        lwz 3, 8(31)
        lbz 3, 0(3)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 0
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 4, 2, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L6
        lwz 3, 8(31)
        lbz 3, 0(3)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f___putc
        addi 1, 1, 4
        lwz 3, 8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 1
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        stw 3, 8(31)
        b L5
L6:
        li 3, 0
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
f_nl:
        addi 1, 1, -8
        mflr 9
        stw 9, 4(1)
        stw 31, 0(1)
        mr 31, 1
        li 3, 13
        addi 1, 1, -4
        stw 3, 0(1)
        bl f___putc
        addi 1, 1, 4
        li 3, 10
        addi 1, 1, -4
        stw 3, 0(1)
        bl f___putc
        addi 1, 1, 4
        li 3, 0
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
f_say:
        addi 1, 1, -8
        mflr 9
        stw 9, 4(1)
        stw 31, 0(1)
        mr 31, 1
        lwz 3, 8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_puts
        addi 1, 1, 4
        bl f_nl
        li 3, 0
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
f_putn:
        addi 1, 1, -8
        mflr 9
        stw 9, 4(1)
        stw 31, 0(1)
        mr 31, 1
        lwz 3, 8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 0
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 0, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L7
        li 3, 45
        addi 1, 1, -4
        stw 3, 0(1)
        bl f___putc
        addi 1, 1, 4
        lwz 3, 8(31)
        neg 3, 3
        stw 3, 8(31)
L7:
        lwz 3, 8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 10
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 4, 0, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L9
        lwz 3, 8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 10
        lwz 4, 0(1)
        addi 1, 1, 4
        divw 3, 4, 3
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_putn
        addi 1, 1, 4
L9:
        li 3, 48
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, 8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 10
        lwz 4, 0(1)
        addi 1, 1, 4
        divw 10, 4, 3
        mullw 10, 10, 3
        subf 3, 10, 4
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        addi 1, 1, -4
        stw 3, 0(1)
        bl f___putc
        addi 1, 1, 4
        li 3, 0
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
f_same:
        addi 1, 1, -8
        mflr 9
        stw 9, 4(1)
        stw 31, 0(1)
        mr 31, 1
L11:
        lwz 3, 12(31)
        lbz 3, 0(3)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 0
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 4, 2, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L13
        lwz 3, 12(31)
        lbz 3, 0(3)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, 8(31)
        lbz 3, 0(3)
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
L13:
        cmpwi 3, 0
        bne . + 8
        b L12
        lwz 3, 12(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 1
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        stw 3, 12(31)
        lwz 3, 8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 1
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        stw 3, 8(31)
        b L11
L12:
        lwz 3, 12(31)
        lbz 3, 0(3)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, 8(31)
        lbz 3, 0(3)
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
        li 3, 0
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
f_length:
        addi 1, 1, -8
        mflr 9
        stw 9, 4(1)
        stw 31, 0(1)
        mr 31, 1
        addi 1, 1, -4
        li 3, 0
        stw 3, -4(31)
L14:
        lwz 3, 8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -4(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        lbz 3, 0(3)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 0
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 4, 2, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L15
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 1
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        stw 3, -4(31)
        b L14
L15:
        lwz 3, -4(31)
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
        li 3, 0
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
f_pad:
        addi 1, 1, -8
        mflr 9
        stw 9, 4(1)
        stw 31, 0(1)
        mr 31, 1
        addi 1, 1, -8
        lwz 3, 12(31)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_puts
        addi 1, 1, 4
        lwz 3, 12(31)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_length
        addi 1, 1, 4
        stw 3, -4(31)
        lwz 3, 8(31)
        stw 3, -8(31)
L16:
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -8(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 0, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L18
        li 3, 32
        addi 1, 1, -4
        stw 3, 0(1)
        bl f___putc
        addi 1, 1, 4
L17:
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 1
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        stw 3, -4(31)
        b L16
L18:
        li 3, 0
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
f_put:
        addi 1, 1, -8
        mflr 9
        stw 9, 4(1)
        stw 31, 0(1)
        mr 31, 1
        addi 1, 1, -4
        lis 9, g_COUNT@h
        ori 9, 9, g_COUNT@l
        lwz 3, 0(9)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 16
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 4, 0, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L19
        li 3, 0
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
L19:
        lis 3, b_CAB@h
        ori 3, 3, b_CAB@l
        addi 1, 1, -4
        stw 3, 0(1)
        lis 9, g_COUNT@h
        ori 9, 9, g_COUNT@l
        lwz 3, 0(9)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 5
        lwz 4, 0(1)
        addi 1, 1, 4
        mullw 3, 4, 3
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 4
        lwz 4, 0(1)
        addi 1, 1, 4
        mullw 3, 4, 3
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        stw 3, -4(31)
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, 24(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        stw 3, 0(4)
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 4
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, 20(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        stw 3, 0(4)
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 8
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, 16(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        stw 3, 0(4)
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 12
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, 12(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        stw 3, 0(4)
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 16
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, 8(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        stw 3, 0(4)
        lis 9, g_COUNT@h
        ori 9, 9, g_COUNT@l
        lwz 3, 0(9)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 1
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        lis 9, g_COUNT@h
        ori 9, 9, g_COUNT@l
        stw 3, 0(9)
        li 3, 1
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
        li 3, 0
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
f_find:
        addi 1, 1, -8
        mflr 9
        stw 9, 4(1)
        stw 31, 0(1)
        mr 31, 1
        addi 1, 1, -12
        li 3, 0
        stw 3, -4(31)
        lis 9, g_COUNT@h
        ori 9, 9, g_COUNT@l
        lwz 3, 0(9)
        stw 3, -12(31)
L21:
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -12(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 0, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L23
        lis 3, b_CAB@h
        ori 3, 3, b_CAB@l
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 5
        lwz 4, 0(1)
        addi 1, 1, 4
        mullw 3, 4, 3
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 4
        lwz 4, 0(1)
        addi 1, 1, 4
        mullw 3, 4, 3
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        stw 3, -8(31)
        lwz 3, -8(31)
        lwz 3, 0(3)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, 8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_same
        addi 1, 1, 8
        cmpwi 3, 0
        bne . + 8
        b L24
        lwz 3, -8(31)
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
L24:
L22:
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 1
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        stw 3, -4(31)
        b L21
L23:
        li 3, 0
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
        li 3, 0
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
f_run:
        addi 1, 1, -8
        mflr 9
        stw 9, 4(1)
        stw 31, 0(1)
        mr 31, 1
        addi 1, 1, -4
        lwz 3, 12(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 16
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        lwz 3, 0(3)
        stw 3, -4(31)
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 0
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L26
        lwz 3, 12(31)
        lwz 3, 0(3)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_puts
        addi 1, 1, 4
        lis 3, s_1@h
        ori 3, 3, s_1@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_say
        addi 1, 1, 4
        li 3, 0
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
L26:
        lwz 3, 8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -4(31)
        mtctr 3
        bctrl
        addi 1, 1, 4
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
        li 3, 0
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
f_hello:
        addi 1, 1, -8
        mflr 9
        stw 9, 4(1)
        stw 31, 0(1)
        mr 31, 1
        lis 3, s_2@h
        ori 3, 3, s_2@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_puts
        addi 1, 1, 4
        lis 3, s_0@h
        ori 3, 3, s_0@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_puts
        addi 1, 1, 4
        lis 3, s_3@h
        ori 3, 3, s_3@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_say
        addi 1, 1, 4
        li 3, 0
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
        li 3, 0
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
f_primes:
        addi 1, 1, -8
        mflr 9
        stw 9, 4(1)
        stw 31, 0(1)
        mr 31, 1
        addi 1, 1, -16
        lis 3, s_4@h
        ori 3, 3, s_4@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_puts
        addi 1, 1, 4
        li 3, 2
        stw 3, -4(31)
        li 3, 100
        stw 3, -16(31)
L28:
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -16(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 0, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L30
        li 3, 2
        stw 3, -8(31)
        li 3, 1
        stw 3, -12(31)
L31:
        lwz 3, -8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -8(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        mullw 3, 4, 3
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -4(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 4, 1, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L32
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -8(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        divw 10, 4, 3
        mullw 10, 10, 3
        subf 3, 10, 4
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 0
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L33
        li 3, 0
        stw 3, -12(31)
        b L32
L33:
        lwz 3, -8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 1
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        stw 3, -8(31)
        b L31
L32:
        lwz 3, -12(31)
        cmpwi 3, 0
        bne . + 8
        b L35
        li 3, 32
        addi 1, 1, -4
        stw 3, 0(1)
        bl f___putc
        addi 1, 1, 4
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_putn
        addi 1, 1, 4
L35:
L29:
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 1
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        stw 3, -4(31)
        b L28
L30:
        bl f_nl
        li 3, 0
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
        li 3, 0
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
f_fib:
        addi 1, 1, -8
        mflr 9
        stw 9, 4(1)
        stw 31, 0(1)
        mr 31, 1
        addi 1, 1, -20
        lis 3, s_5@h
        ori 3, 3, s_5@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_puts
        addi 1, 1, 4
        li 3, 0
        stw 3, -4(31)
        li 3, 1
        stw 3, -8(31)
        li 3, 0
        stw 3, -12(31)
        li 3, 23
        stw 3, -20(31)
L37:
        lwz 3, -12(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -20(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 0, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L39
        li 3, 32
        addi 1, 1, -4
        stw 3, 0(1)
        bl f___putc
        addi 1, 1, 4
        lwz 3, -8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_putn
        addi 1, 1, 4
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -8(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        stw 3, -16(31)
        lwz 3, -8(31)
        stw 3, -4(31)
        lwz 3, -16(31)
        stw 3, -8(31)
L38:
        lwz 3, -12(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 1
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        stw 3, -12(31)
        b L37
L39:
        bl f_nl
        li 3, 0
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
        li 3, 0
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
f_total:
        addi 1, 1, -8
        mflr 9
        stw 9, 4(1)
        stw 31, 0(1)
        mr 31, 1
        addi 1, 1, -12
        li 3, 0
        stw 3, -4(31)
        li 3, 1
        stw 3, -8(31)
        li 3, 101
        stw 3, -12(31)
L40:
        lwz 3, -8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -12(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 0, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L42
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -8(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        stw 3, -4(31)
L41:
        lwz 3, -8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 1
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        stw 3, -8(31)
        b L40
L42:
        lis 3, s_6@h
        ori 3, 3, s_6@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_puts
        addi 1, 1, 4
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_putn
        addi 1, 1, 4
        bl f_nl
        li 3, 0
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
        li 3, 0
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
f_move:
        addi 1, 1, -8
        mflr 9
        stw 9, 4(1)
        stw 31, 0(1)
        mr 31, 1
        lwz 3, 20(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 0
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L43
        li 3, 0
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
L43:
        lwz 3, 20(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 1
        lwz 4, 0(1)
        addi 1, 1, 4
        subf 3, 3, 4
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, 16(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, 8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, 12(31)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_move
        addi 1, 1, 16
        lis 9, g_MOVES@h
        ori 9, 9, g_MOVES@l
        lwz 3, 0(9)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 1
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        lis 9, g_MOVES@h
        ori 9, 9, g_MOVES@l
        stw 3, 0(9)
        lwz 3, 20(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 1
        lwz 4, 0(1)
        addi 1, 1, 4
        subf 3, 3, 4
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, 8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, 12(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, 16(31)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_move
        addi 1, 1, 16
        li 3, 0
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
        li 3, 0
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
f_hanoi:
        addi 1, 1, -8
        mflr 9
        stw 9, 4(1)
        stw 31, 0(1)
        mr 31, 1
        li 3, 0
        lis 9, g_MOVES@h
        ori 9, 9, g_MOVES@l
        stw 3, 0(9)
        li 3, 10
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 1
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 3
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 2
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_move
        addi 1, 1, 16
        lis 3, s_7@h
        ori 3, 3, s_7@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_puts
        addi 1, 1, 4
        lis 9, g_MOVES@h
        ori 9, 9, g_MOVES@l
        lwz 3, 0(9)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_putn
        addi 1, 1, 4
        lis 3, s_8@h
        ori 3, 3, s_8@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_say
        addi 1, 1, 4
        li 3, 0
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
        li 3, 0
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
f_sort:
        addi 1, 1, -8
        mflr 9
        stw 9, 4(1)
        stw 31, 0(1)
        mr 31, 1
        addi 1, 1, -28
        lwz 3, 8(31)
        lbz 3, 0(3)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 0
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L45
        lis 3, s_9@h
        ori 3, 3, s_9@l
        stw 3, 8(31)
L45:
        lwz 3, 8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_length
        addi 1, 1, 4
        stw 3, -4(31)
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 31
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 1, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L47
        li 3, 31
        stw 3, -4(31)
L47:
        li 3, 0
        stw 3, -8(31)
        lwz 3, -4(31)
        stw 3, -20(31)
L49:
        lwz 3, -8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -20(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 0, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L51
        lis 3, b_WORK@h
        ori 3, 3, b_WORK@l
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -8(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, 8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -8(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        lbz 3, 0(3)
        lwz 4, 0(1)
        addi 1, 1, 4
        stb 3, 0(4)
L50:
        lwz 3, -8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 1
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        stw 3, -8(31)
        b L49
L51:
        lis 3, b_WORK@h
        ori 3, 3, b_WORK@l
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -4(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 0
        lwz 4, 0(1)
        addi 1, 1, 4
        stb 3, 0(4)
        li 3, 0
        stw 3, -8(31)
        lwz 3, -4(31)
        stw 3, -24(31)
L52:
        lwz 3, -8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -24(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 0, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L54
        li 3, 0
        stw 3, -12(31)
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 1
        lwz 4, 0(1)
        addi 1, 1, 4
        subf 3, 3, 4
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -8(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        subf 3, 3, 4
        stw 3, -28(31)
L55:
        lwz 3, -12(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -28(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 0, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L57
        lis 3, b_WORK@h
        ori 3, 3, b_WORK@l
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -12(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        lbz 3, 0(3)
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, b_WORK@h
        ori 3, 3, b_WORK@l
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -12(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 1
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        lbz 3, 0(3)
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 1, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L58
        lis 3, b_WORK@h
        ori 3, 3, b_WORK@l
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -12(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        lbz 3, 0(3)
        stw 3, -16(31)
        lis 3, b_WORK@h
        ori 3, 3, b_WORK@l
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -12(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, b_WORK@h
        ori 3, 3, b_WORK@l
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -12(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 1
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        lbz 3, 0(3)
        lwz 4, 0(1)
        addi 1, 1, 4
        stb 3, 0(4)
        lis 3, b_WORK@h
        ori 3, 3, b_WORK@l
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -12(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 1
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -16(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        stb 3, 0(4)
L58:
L56:
        lwz 3, -12(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 1
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        stw 3, -12(31)
        b L55
L57:
L53:
        lwz 3, -8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 1
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        stw 3, -8(31)
        b L52
L54:
        lis 3, s_10@h
        ori 3, 3, s_10@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_puts
        addi 1, 1, 4
        lis 3, b_WORK@h
        ori 3, 3, b_WORK@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_puts
        addi 1, 1, 4
        lis 3, s_11@h
        ori 3, 3, s_11@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_say
        addi 1, 1, 4
        li 3, 0
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
        li 3, 0
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
f_bits:
        addi 1, 1, -8
        mflr 9
        stw 9, 4(1)
        stw 31, 0(1)
        mr 31, 1
        addi 1, 1, -16
        li 3, 7
        stw 3, -4(31)
        li 3, -6
        stw 3, -8(31)
        li 3, 12
        stw 3, -12(31)
        li 3, 30000
        stw 3, -16(31)
        lis 3, s_12@h
        ori 3, 3, s_12@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_puts
        addi 1, 1, 4
        li 3, 32
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_putn
        addi 1, 1, 4
        lis 3, s_13@h
        ori 3, 3, s_13@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_puts
        addi 1, 1, 4
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -8(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        mullw 3, 4, 3
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_putn
        addi 1, 1, 4
        lis 3, s_14@h
        ori 3, 3, s_14@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_puts
        addi 1, 1, 4
        li 3, 1
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -12(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        slw 3, 4, 3
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_putn
        addi 1, 1, 4
        lis 3, s_15@h
        ori 3, 3, s_15@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_puts
        addi 1, 1, 4
        lwz 3, -16(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -12(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 9
        lwz 4, 0(1)
        addi 1, 1, 4
        subf 3, 3, 4
        lwz 4, 0(1)
        addi 1, 1, 4
        sraw 3, 4, 3
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_putn
        addi 1, 1, 4
        lis 3, s_16@h
        ori 3, 3, s_16@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_puts
        addi 1, 1, 4
        lwz 3, -16(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -4(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        divw 3, 4, 3
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_putn
        addi 1, 1, 4
        lis 3, s_17@h
        ori 3, 3, s_17@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_puts
        addi 1, 1, 4
        lwz 3, -16(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -4(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        divw 10, 4, 3
        mullw 10, 10, 3
        subf 3, 10, 4
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_putn
        addi 1, 1, 4
        lis 3, s_18@h
        ori 3, 3, s_18@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_puts
        addi 1, 1, 4
        lwz 3, -12(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -4(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        xor 3, 4, 3
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_putn
        addi 1, 1, 4
        lis 3, s_19@h
        ori 3, 3, s_19@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_puts
        addi 1, 1, 4
        lwz 3, -12(31)
        not 3, 3
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_putn
        addi 1, 1, 4
        lis 3, s_3@h
        ori 3, 3, s_3@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_say
        addi 1, 1, 4
        li 3, 0
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
        li 3, 0
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
f_echo:
        addi 1, 1, -8
        mflr 9
        stw 9, 4(1)
        stw 31, 0(1)
        mr 31, 1
        lwz 3, 8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_say
        addi 1, 1, 4
        li 3, 0
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
        li 3, 0
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
f_listing:
        addi 1, 1, -8
        mflr 9
        stw 9, 4(1)
        stw 31, 0(1)
        mr 31, 1
        addi 1, 1, -12
        li 3, 0
        stw 3, -4(31)
        lis 9, g_COUNT@h
        ori 9, 9, g_COUNT@l
        lwz 3, 0(9)
        stw 3, -12(31)
L60:
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -12(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 0, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L62
        lis 3, b_CAB@h
        ori 3, 3, b_CAB@l
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 5
        lwz 4, 0(1)
        addi 1, 1, 4
        mullw 3, 4, 3
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 4
        lwz 4, 0(1)
        addi 1, 1, 4
        mullw 3, 4, 3
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        stw 3, -8(31)
        lis 3, s_20@h
        ori 3, 3, s_20@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_puts
        addi 1, 1, 4
        lwz 3, -8(31)
        lwz 3, 0(3)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 10
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_pad
        addi 1, 1, 8
        lwz 3, -8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 4
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        lwz 3, 0(3)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 6
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_pad
        addi 1, 1, 8
        lwz 3, -8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 8
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        lwz 3, 0(3)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_say
        addi 1, 1, 4
L61:
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 1
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        stw 3, -4(31)
        b L60
L62:
        li 3, 0
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
        li 3, 0
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
f_selftest:
        addi 1, 1, -8
        mflr 9
        stw 9, 4(1)
        stw 31, 0(1)
        mr 31, 1
        addi 1, 1, -12
        lis 3, s_21@h
        ori 3, 3, s_21@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_say
        addi 1, 1, 4
        li 3, 0
        stw 3, -4(31)
        lis 9, g_COUNT@h
        ori 9, 9, g_COUNT@l
        lwz 3, 0(9)
        stw 3, -12(31)
L63:
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -12(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 0, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L65
        lis 3, b_CAB@h
        ori 3, 3, b_CAB@l
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 5
        lwz 4, 0(1)
        addi 1, 1, 4
        mullw 3, 4, 3
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 4
        lwz 4, 0(1)
        addi 1, 1, 4
        mullw 3, 4, 3
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        stw 3, -8(31)
        lwz 3, -8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 16
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        lwz 3, 0(3)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 0
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 4, 2, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L68
        lwz 3, -8(31)
        lwz 3, 0(3)
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, s_22@h
        ori 3, 3, s_22@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_same
        addi 1, 1, 8
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 0
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
L68:
        cmpwi 3, 0
        bne . + 8
        b L66
        lis 3, s_20@h
        ori 3, 3, s_20@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_puts
        addi 1, 1, 4
        lwz 3, -8(31)
        lwz 3, 0(3)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 8
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_pad
        addi 1, 1, 8
        lwz 3, -8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, s_23@h
        ori 3, 3, s_23@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_run
        addi 1, 1, 8
L66:
L64:
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 1
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        stw 3, -4(31)
        b L63
L65:
        li 3, 0
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
        li 3, 0
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
f_readline:
        addi 1, 1, -8
        mflr 9
        stw 9, 4(1)
        stw 31, 0(1)
        mr 31, 1
        addi 1, 1, -8
        li 3, 0
        stw 3, -4(31)
L69:
        bl f___getc
        stw 3, -8(31)
        lwz 3, -8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 0
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 0, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L71
        b L69
L71:
        lwz 3, -8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 13
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L73
        b L70
L73:
        lwz 3, -8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 8
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpwi 3, 0
        beq . + 8
        b L77
        lwz 3, -8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 127
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
L77:
        cmpwi 3, 0
        bne . + 8
        b L75
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 0
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 1, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L78
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 1
        lwz 4, 0(1)
        addi 1, 1, 4
        subf 3, 3, 4
        stw 3, -4(31)
        li 3, 8
        addi 1, 1, -4
        stw 3, 0(1)
        bl f___putc
        addi 1, 1, 4
        li 3, 32
        addi 1, 1, -4
        stw 3, 0(1)
        bl f___putc
        addi 1, 1, 4
        li 3, 8
        addi 1, 1, -4
        stw 3, 0(1)
        bl f___putc
        addi 1, 1, 4
L78:
        b L69
L75:
        lwz 3, -8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 32
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 4, 0, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L82
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 78
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 0, . + 8
        li 3, 0
L82:
        cmpwi 3, 0
        bne . + 8
        b L80
        lis 3, b_LINE@h
        ori 3, 3, b_LINE@l
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -4(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -8(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        stb 3, 0(4)
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 1
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        stw 3, -4(31)
        lwz 3, -8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f___putc
        addi 1, 1, 4
L80:
        b L69
L70:
        lis 3, b_LINE@h
        ori 3, 3, b_LINE@l
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -4(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 0
        lwz 4, 0(1)
        addi 1, 1, 4
        stb 3, 0(4)
        bl f_nl
        lwz 3, -4(31)
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
        li 3, 0
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
f_command:
        addi 1, 1, -8
        mflr 9
        stw 9, 4(1)
        stw 31, 0(1)
        mr 31, 1
        addi 1, 1, -12
        lis 3, b_LINE@h
        ori 3, 3, b_LINE@l
        stw 3, -4(31)
L83:
        lwz 3, -4(31)
        lbz 3, 0(3)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 0
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 4, 2, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L85
        lwz 3, -4(31)
        lbz 3, 0(3)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 32
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 4, 2, . + 8
        li 3, 0
L85:
        cmpwi 3, 0
        bne . + 8
        b L84
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 1
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        stw 3, -4(31)
        b L83
L84:
        lwz 3, -4(31)
        lbz 3, 0(3)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 32
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L86
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 0
        lwz 4, 0(1)
        addi 1, 1, 4
        stb 3, 0(4)
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 1
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        stw 3, -4(31)
L88:
        lwz 3, -4(31)
        lbz 3, 0(3)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 32
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L89
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 1
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        stw 3, -4(31)
        b L88
L89:
L86:
        lis 3, b_LINE@h
        ori 3, 3, b_LINE@l
        lbz 3, 0(3)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 0
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L90
        li 3, 1
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
L90:
        lis 3, b_LINE@h
        ori 3, 3, b_LINE@l
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, s_24@h
        ori 3, 3, s_24@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_same
        addi 1, 1, 8
        cmpwi 3, 0
        bne . + 8
        b L92
        lis 3, s_25@h
        ori 3, 3, s_25@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_say
        addi 1, 1, 4
        lis 3, s_26@h
        ori 3, 3, s_26@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_say
        addi 1, 1, 4
        lis 3, s_27@h
        ori 3, 3, s_27@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_say
        addi 1, 1, 4
        lis 3, s_28@h
        ori 3, 3, s_28@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_say
        addi 1, 1, 4
        lis 3, s_29@h
        ori 3, 3, s_29@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_say
        addi 1, 1, 4
        lis 3, s_30@h
        ori 3, 3, s_30@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_say
        addi 1, 1, 4
        li 3, 1
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
L92:
        lis 3, b_LINE@h
        ori 3, 3, b_LINE@l
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, s_31@h
        ori 3, 3, s_31@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_same
        addi 1, 1, 8
        cmpwi 3, 0
        bne . + 8
        b L94
        bl f_listing
        li 3, 1
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
L94:
        lis 3, b_LINE@h
        ori 3, 3, b_LINE@l
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, s_32@h
        ori 3, 3, s_32@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_same
        addi 1, 1, 8
        cmpwi 3, 0
        bne . + 8
        b L96
        bl f_selftest
        li 3, 1
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
L96:
        lis 3, b_LINE@h
        ori 3, 3, b_LINE@l
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, s_33@h
        ori 3, 3, s_33@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_same
        addi 1, 1, 8
        cmpwi 3, 0
        bne . + 8
        b L98
        li 3, 0
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
L98:
        lis 3, b_LINE@h
        ori 3, 3, b_LINE@l
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, s_34@h
        ori 3, 3, s_34@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_same
        addi 1, 1, 8
        cmpwi 3, 0
        beq . + 8
        b L102
        lis 3, b_LINE@h
        ori 3, 3, b_LINE@l
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, s_35@h
        ori 3, 3, s_35@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_same
        addi 1, 1, 8
L102:
        cmpwi 3, 0
        bne . + 8
        b L100
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_find
        addi 1, 1, 4
        stw 3, -12(31)
        lwz 3, -12(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 0
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L103
        lis 3, s_36@h
        ori 3, 3, s_36@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_say
        addi 1, 1, 4
        b L104
L103:
        lis 3, b_LINE@h
        ori 3, 3, b_LINE@l
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, s_35@h
        ori 3, 3, s_35@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_same
        addi 1, 1, 8
        cmpwi 3, 0
        bne . + 8
        b L105
        lis 3, s_37@h
        ori 3, 3, s_37@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_puts
        addi 1, 1, 4
        lwz 3, -12(31)
        lwz 3, 0(3)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_puts
        addi 1, 1, 4
        lis 3, s_38@h
        ori 3, 3, s_38@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_puts
        addi 1, 1, 4
        lwz 3, -12(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 4
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        lwz 3, 0(3)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_puts
        addi 1, 1, 4
        lis 3, s_39@h
        ori 3, 3, s_39@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_puts
        addi 1, 1, 4
        lwz 3, -12(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 8
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        lwz 3, 0(3)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_say
        addi 1, 1, 4
        b L106
L105:
        lwz 3, -12(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 12
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        lwz 3, 0(3)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 0
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L107
        lis 3, s_40@h
        ori 3, 3, s_40@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_say
        addi 1, 1, 4
        b L108
L107:
        lwz 3, -12(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 12
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        lwz 3, 0(3)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_say
        addi 1, 1, 4
L108:
L106:
L104:
        li 3, 1
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
L100:
        lis 3, b_LINE@h
        ori 3, 3, b_LINE@l
        stw 3, -8(31)
        lis 3, b_LINE@h
        ori 3, 3, b_LINE@l
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, s_41@h
        ori 3, 3, s_41@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_same
        addi 1, 1, 8
        cmpwi 3, 0
        bne . + 8
        b L109
        lwz 3, -4(31)
        stw 3, -8(31)
L111:
        lwz 3, -4(31)
        lbz 3, 0(3)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 0
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 4, 2, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L113
        lwz 3, -4(31)
        lbz 3, 0(3)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 32
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 4, 2, . + 8
        li 3, 0
L113:
        cmpwi 3, 0
        bne . + 8
        b L112
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 1
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        stw 3, -4(31)
        b L111
L112:
        lwz 3, -4(31)
        lbz 3, 0(3)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 32
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L114
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 0
        lwz 4, 0(1)
        addi 1, 1, 4
        stb 3, 0(4)
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 1
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        stw 3, -4(31)
L114:
L109:
        lwz 3, -8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_find
        addi 1, 1, 4
        stw 3, -12(31)
        lwz 3, -12(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 0
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L116
        lis 3, s_42@h
        ori 3, 3, s_42@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_say
        addi 1, 1, 4
        li 3, 1
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
L116:
        lwz 3, -12(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_run
        addi 1, 1, 8
        li 3, 1
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
        li 3, 0
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
f_main:
        addi 1, 1, -8
        mflr 9
        stw 9, 4(1)
        stw 31, 0(1)
        mr 31, 1
        lis 3, s_43@h
        ori 3, 3, s_43@l
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, s_44@h
        ori 3, 3, s_44@l
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, s_45@h
        ori 3, 3, s_45@l
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, s_46@h
        ori 3, 3, s_46@l
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 0
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_put
        addi 1, 1, 20
        lis 3, s_47@h
        ori 3, 3, s_47@l
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, s_44@h
        ori 3, 3, s_44@l
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, s_48@h
        ori 3, 3, s_48@l
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, s_49@h
        ori 3, 3, s_49@l
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 0
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_put
        addi 1, 1, 20
        lis 3, s_50@h
        ori 3, 3, s_50@l
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, s_51@h
        ori 3, 3, s_51@l
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, s_52@h
        ori 3, 3, s_52@l
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 0
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, f_hello@h
        ori 3, 3, f_hello@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_put
        addi 1, 1, 20
        lis 3, s_53@h
        ori 3, 3, s_53@l
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, s_51@h
        ori 3, 3, s_51@l
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, s_54@h
        ori 3, 3, s_54@l
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 0
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, f_primes@h
        ori 3, 3, f_primes@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_put
        addi 1, 1, 20
        lis 3, s_55@h
        ori 3, 3, s_55@l
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, s_51@h
        ori 3, 3, s_51@l
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, s_56@h
        ori 3, 3, s_56@l
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 0
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, f_fib@h
        ori 3, 3, f_fib@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_put
        addi 1, 1, 20
        lis 3, s_57@h
        ori 3, 3, s_57@l
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, s_51@h
        ori 3, 3, s_51@l
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, s_58@h
        ori 3, 3, s_58@l
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 0
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, f_total@h
        ori 3, 3, f_total@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_put
        addi 1, 1, 20
        lis 3, s_59@h
        ori 3, 3, s_59@l
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, s_51@h
        ori 3, 3, s_51@l
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, s_60@h
        ori 3, 3, s_60@l
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 0
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, f_hanoi@h
        ori 3, 3, f_hanoi@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_put
        addi 1, 1, 20
        lis 3, s_61@h
        ori 3, 3, s_61@l
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, s_51@h
        ori 3, 3, s_51@l
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, s_62@h
        ori 3, 3, s_62@l
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 0
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, f_sort@h
        ori 3, 3, f_sort@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_put
        addi 1, 1, 20
        lis 3, s_63@h
        ori 3, 3, s_63@l
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, s_51@h
        ori 3, 3, s_51@l
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, s_64@h
        ori 3, 3, s_64@l
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 0
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, f_bits@h
        ori 3, 3, f_bits@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_put
        addi 1, 1, 20
        lis 3, s_22@h
        ori 3, 3, s_22@l
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, s_51@h
        ori 3, 3, s_51@l
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, s_65@h
        ori 3, 3, s_65@l
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 0
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, f_echo@h
        ori 3, 3, f_echo@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_put
        addi 1, 1, 20
        bl f_nl
        lis 3, s_66@h
        ori 3, 3, s_66@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_puts
        addi 1, 1, 4
        lis 3, s_0@h
        ori 3, 3, s_0@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_say
        addi 1, 1, 4
        lis 3, s_67@h
        ori 3, 3, s_67@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_puts
        addi 1, 1, 4
        lis 9, g_COUNT@h
        ori 9, 9, g_COUNT@l
        lwz 3, 0(9)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_putn
        addi 1, 1, 4
        lis 3, s_68@h
        ori 3, 3, s_68@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_say
        addi 1, 1, 4
        bl f_selftest
L118:
        lis 3, s_69@h
        ori 3, 3, s_69@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_puts
        addi 1, 1, 4
        bl f_readline
        bl f_command
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 0
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L120
        b L119
L120:
        b L118
L119:
        lis 3, s_70@h
        ori 3, 3, s_70@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_say
        addi 1, 1, 4
        b halted
        li 3, 0
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
        li 3, 0
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
        .balign 8
s_0:
        .ascii "PowerPC 32-bit"; .byte 0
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
