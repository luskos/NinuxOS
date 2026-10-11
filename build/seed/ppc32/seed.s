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
        li 3, 2
        lis 9, g_OWNER@h
        ori 9, 9, g_OWNER@l
        stw 3, 0(9)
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
f_tm_puts:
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
        li 3, 0
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
f_tm_putn:
        addi 1, 1, -8
        mflr 9
        stw 9, 4(1)
        stw 31, 0(1)
        mr 31, 1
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
        b L7
        lwz 3, 8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 10
        lwz 4, 0(1)
        addi 1, 1, 4
        divw 3, 4, 3
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_putn
        addi 1, 1, 4
L7:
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
        li 3, 0
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
f_tm_nl:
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
        li 3, 0
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
f_tm_head:
        addi 1, 1, -8
        mflr 9
        stw 9, 4(1)
        stw 31, 0(1)
        mr 31, 1
        li 3, 32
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
f_tm_seal:
        addi 1, 1, -8
        mflr 9
        stw 9, 4(1)
        stw 31, 0(1)
        mr 31, 1
        lwz 3, 8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 4
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        lwz 3, 0(3)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, 8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 8
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        lwz 3, 0(3)
        lwz 4, 0(1)
        addi 1, 1, 4
        xor 3, 4, 3
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, 8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 12
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        lwz 3, 0(3)
        lwz 4, 0(1)
        addi 1, 1, 4
        xor 3, 4, 3
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, 8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 16
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        lwz 3, 0(3)
        lwz 4, 0(1)
        addi 1, 1, 4
        xor 3, 4, 3
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 23374
        lwz 4, 0(1)
        addi 1, 1, 4
        xor 3, 4, 3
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
f_tm_write:
        addi 1, 1, -8
        mflr 9
        stw 9, 4(1)
        stw 31, 0(1)
        mr 31, 1
        lwz 3, 24(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 23374
        lwz 4, 0(1)
        addi 1, 1, 4
        stw 3, 0(4)
        lwz 3, 24(31)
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
        lwz 3, 24(31)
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
        lwz 3, 24(31)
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
        lwz 3, 24(31)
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
        lwz 3, 24(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 20
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, 24(31)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_seal
        addi 1, 1, 4
        lwz 4, 0(1)
        addi 1, 1, 4
        stw 3, 0(4)
        lwz 3, 24(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, 20(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 8
        lwz 4, 0(1)
        addi 1, 1, 4
        subf 3, 3, 4
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, 20(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        stw 3, 0(4)
        lwz 3, 24(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, 20(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 4
        lwz 4, 0(1)
        addi 1, 1, 4
        subf 3, 3, 4
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 23886
        lwz 4, 0(1)
        addi 1, 1, 4
        stw 3, 0(4)
        lwz 3, 24(31)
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
f_tm_fill:
        addi 1, 1, -8
        mflr 9
        stw 9, 4(1)
        stw 31, 0(1)
        mr 31, 1
        addi 1, 1, -8
        li 3, 0
        stw 3, -4(31)
        lwz 3, 12(31)
        stw 3, -8(31)
L9:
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
        b L11
        lwz 3, 16(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -4(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, 8(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        stb 3, 0(4)
L10:
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 1
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        stw 3, -4(31)
        b L9
L11:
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
f_tm_start:
        addi 1, 1, -8
        mflr 9
        stw 9, 4(1)
        stw 31, 0(1)
        mr 31, 1
        lwz 3, 12(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 15
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, -16
        lwz 4, 0(1)
        addi 1, 1, 4
        and 3, 4, 3
        lis 9, g_TM_FROM@h
        ori 9, 9, g_TM_FROM@l
        stw 3, 0(9)
        lwz 3, 8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 16
        lwz 4, 0(1)
        addi 1, 1, 4
        subf 3, 3, 4
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, -16
        lwz 4, 0(1)
        addi 1, 1, 4
        and 3, 4, 3
        lis 9, g_TM_BYTES@h
        ori 9, 9, g_TM_BYTES@l
        stw 3, 0(9)
        li 3, 0
        lis 9, g_TM_FAULTS@h
        ori 9, 9, g_TM_FAULTS@l
        stw 3, 0(9)
        lis 9, g_TM_BYTES@h
        ori 9, 9, g_TM_BYTES@l
        lwz 3, 0(9)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 256
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 0, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L12
        li 3, 0
        lis 9, g_TM_BYTES@h
        ori 9, 9, g_TM_BYTES@l
        stw 3, 0(9)
        li 3, 0
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
L12:
        lis 9, g_TM_FROM@h
        ori 9, 9, g_TM_FROM@l
        lwz 3, 0(9)
        addi 1, 1, -4
        stw 3, 0(1)
        lis 9, g_TM_BYTES@h
        ori 9, 9, g_TM_BYTES@l
        lwz 3, 0(9)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 229
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_fill
        addi 1, 1, 12
        lis 9, g_TM_FROM@h
        ori 9, 9, g_TM_FROM@l
        lwz 3, 0(9)
        addi 1, 1, -4
        stw 3, 0(1)
        lis 9, g_TM_BYTES@h
        ori 9, 9, g_TM_BYTES@l
        lwz 3, 0(9)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 0
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 0
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 0
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_write
        addi 1, 1, 20
        lis 9, g_TM_BYTES@h
        ori 9, 9, g_TM_BYTES@l
        lwz 3, 0(9)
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
f_tm_inside:
        addi 1, 1, -8
        mflr 9
        stw 9, 4(1)
        stw 31, 0(1)
        mr 31, 1
        lwz 3, 8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_head
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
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
f_tm_holds:
        addi 1, 1, -8
        mflr 9
        stw 9, 4(1)
        stw 31, 0(1)
        mr 31, 1
        lwz 3, 8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 4
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        lwz 3, 0(3)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_head
        lwz 4, 0(1)
        addi 1, 1, 4
        subf 3, 3, 4
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 8
        lwz 4, 0(1)
        addi 1, 1, 4
        subf 3, 3, 4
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
f_tm_sound:
        addi 1, 1, -8
        mflr 9
        stw 9, 4(1)
        stw 31, 0(1)
        mr 31, 1
        addi 1, 1, -4
        lwz 3, 8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 4
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        lwz 3, 0(3)
        stw 3, -4(31)
        lwz 3, 8(31)
        lwz 3, 0(3)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 23374
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 4, 2, . + 8
        li 3, 0
        cmpwi 3, 0
        beq . + 8
        b L16
        lwz 3, 8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 20
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        lwz 3, 0(3)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, 8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_seal
        addi 1, 1, 4
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 4, 2, . + 8
        li 3, 0
L16:
        cmpwi 3, 0
        bne . + 8
        b L14
        li 3, 0
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
L14:
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_head
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 8
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 0, . + 8
        li 3, 0
        cmpwi 3, 0
        beq . + 8
        b L19
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lis 9, g_TM_BYTES@h
        ori 9, 9, g_TM_BYTES@l
        lwz 3, 0(9)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, 8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lis 9, g_TM_FROM@h
        ori 9, 9, g_TM_FROM@l
        lwz 3, 0(9)
        lwz 4, 0(1)
        addi 1, 1, 4
        subf 3, 3, 4
        lwz 4, 0(1)
        addi 1, 1, 4
        subf 3, 3, 4
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 1, . + 8
        li 3, 0
L19:
        cmpwi 3, 0
        bne . + 8
        b L17
        li 3, 0
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
L17:
        lwz 3, 8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -4(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 8
        lwz 4, 0(1)
        addi 1, 1, 4
        subf 3, 3, 4
        lwz 3, 0(3)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -4(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L20
        lwz 3, 8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -4(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 4
        lwz 4, 0(1)
        addi 1, 1, 4
        subf 3, 3, 4
        lwz 3, 0(3)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 23886
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
L20:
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
f_tm_next:
        addi 1, 1, -8
        mflr 9
        stw 9, 4(1)
        stw 31, 0(1)
        mr 31, 1
        lwz 3, 8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_sound
        addi 1, 1, 4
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
        b L23
        lwz 3, 8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 20
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        lwz 3, 0(3)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, 8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_seal
        addi 1, 1, 4
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 4, 2, . + 8
        li 3, 0
L23:
        cmpwi 3, 0
        bne . + 8
        b L21
        li 3, 0
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
L21:
        lwz 3, 8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, 8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 4
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        lwz 3, 0(3)
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        stw 3, 8(31)
        lwz 3, 8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lis 9, g_TM_FROM@h
        ori 9, 9, g_TM_FROM@l
        lwz 3, 0(9)
        lwz 4, 0(1)
        addi 1, 1, 4
        subf 3, 3, 4
        addi 1, 1, -4
        stw 3, 0(1)
        lis 9, g_TM_BYTES@h
        ori 9, 9, g_TM_BYTES@l
        lwz 3, 0(9)
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 4, 0, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L24
        li 3, 0
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
L24:
        lwz 3, 8(31)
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
f_tm_find:
        addi 1, 1, -8
        mflr 9
        stw 9, 4(1)
        stw 31, 0(1)
        mr 31, 1
        addi 1, 1, -4
        lis 9, g_TM_BYTES@h
        ori 9, 9, g_TM_BYTES@l
        lwz 3, 0(9)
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
        li 3, 0
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
L26:
        lis 9, g_TM_FROM@h
        ori 9, 9, g_TM_FROM@l
        lwz 3, 0(9)
        stw 3, -4(31)
L28:
        lwz 3, -4(31)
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
        b L29
        lwz 3, 8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -4(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        subf 3, 3, 4
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 0
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 4, 0, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L32
        lwz 3, 8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -4(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        subf 3, 3, 4
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 4
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        lwz 3, 0(3)
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 0, . + 8
        li 3, 0
L32:
        cmpwi 3, 0
        bne . + 8
        b L30
        lwz 3, -4(31)
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
L30:
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_next
        addi 1, 1, 4
        stw 3, -4(31)
        b L28
L29:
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
f_tm_free:
        addi 1, 1, -8
        mflr 9
        stw 9, 4(1)
        stw 31, 0(1)
        mr 31, 1
        addi 1, 1, -8
        li 3, 0
        stw 3, -4(31)
        lis 9, g_TM_FROM@h
        ori 9, 9, g_TM_FROM@l
        lwz 3, 0(9)
        stw 3, -8(31)
L33:
        lwz 3, -8(31)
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
        b L35
        lis 9, g_TM_BYTES@h
        ori 9, 9, g_TM_BYTES@l
        lwz 3, 0(9)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 0
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 4, 2, . + 8
        li 3, 0
L35:
        cmpwi 3, 0
        bne . + 8
        b L34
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
        li 3, 0
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L36
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_holds
        addi 1, 1, 4
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        stw 3, -4(31)
L36:
        lwz 3, -8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_next
        addi 1, 1, 4
        stw 3, -8(31)
        b L33
L34:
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
f_tm_largest:
        addi 1, 1, -8
        mflr 9
        stw 9, 4(1)
        stw 31, 0(1)
        mr 31, 1
        addi 1, 1, -8
        li 3, 0
        stw 3, -4(31)
        lis 9, g_TM_FROM@h
        ori 9, 9, g_TM_FROM@l
        lwz 3, 0(9)
        stw 3, -8(31)
L38:
        lwz 3, -8(31)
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
        b L40
        lis 9, g_TM_BYTES@h
        ori 9, 9, g_TM_BYTES@l
        lwz 3, 0(9)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 0
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 4, 2, . + 8
        li 3, 0
L40:
        cmpwi 3, 0
        bne . + 8
        b L39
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
        beq . + 8
        b L44
        lwz 3, -8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_holds
        addi 1, 1, 4
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_holds
        addi 1, 1, 4
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 1, . + 8
        li 3, 0
L44:
L43:
        cmpwi 3, 0
        bne . + 8
        b L41
        lwz 3, -8(31)
        stw 3, -4(31)
L41:
        lwz 3, -8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_next
        addi 1, 1, 4
        stw 3, -8(31)
        b L38
L39:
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
f_tm_may:
        addi 1, 1, -8
        mflr 9
        stw 9, 4(1)
        stw 31, 0(1)
        mr 31, 1
        addi 1, 1, -4
        bl f_tm_free
        stw 3, -4(31)
        lwz 3, 8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 1
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L45
        lwz 3, -4(31)
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
L45:
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 4096
        lwz 4, 0(1)
        addi 1, 1, 4
        subf 3, 3, 4
        stw 3, -4(31)
        lwz 3, -4(31)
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
        b L47
        li 3, 0
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
L47:
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 4
        lwz 4, 0(1)
        addi 1, 1, 4
        divw 3, 4, 3
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 3
        lwz 4, 0(1)
        addi 1, 1, 4
        mullw 3, 4, 3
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
f_tm_give:
        addi 1, 1, -8
        mflr 9
        stw 9, 4(1)
        stw 31, 0(1)
        mr 31, 1
        addi 1, 1, -32
        lis 9, g_TM_BYTES@h
        ori 9, 9, g_TM_BYTES@l
        lwz 3, 0(9)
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
        beq . + 8
        b L51
        lwz 3, 20(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 1
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 0, . + 8
        li 3, 0
        cmpwi 3, 0
        beq . + 8
        b L51
        lwz 3, 24(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 1
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 0, . + 8
        li 3, 0
        cmpwi 3, 0
        beq . + 8
        b L51
        lwz 3, 20(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, 24(31)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_may
        addi 1, 1, 4
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 1, . + 8
        li 3, 0
L51:
        cmpwi 3, 0
        bne . + 8
        b L49
        li 3, 0
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
L49:
        bl f_tm_head
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, 20(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 8
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 15
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, -16
        lwz 4, 0(1)
        addi 1, 1, 4
        and 3, 4, 3
        stw 3, -4(31)
        lis 9, g_TM_FROM@h
        ori 9, 9, g_TM_FROM@l
        lwz 3, 0(9)
        stw 3, -8(31)
L52:
        lwz 3, -8(31)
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
        b L53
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
        li 3, 0
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L56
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
        lwz 3, -4(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 4, 0, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L56
        lwz 3, 8(31)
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
        beq . + 8
        b L57
        lwz 3, -8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_inside
        addi 1, 1, 4
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, 8(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
L57:
L56:
        cmpwi 3, 0
        bne . + 8
        b L54
        b L53
L54:
        lwz 3, -8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_next
        addi 1, 1, 4
        stw 3, -8(31)
        b L52
L53:
        lwz 3, -8(31)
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
        b L58
        li 3, 0
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
L58:
        lwz 3, -8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 4
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        lwz 3, 0(3)
        stw 3, -12(31)
        lwz 3, -12(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -4(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        subf 3, 3, 4
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_head
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 8
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 16
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 0, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L60
        lwz 3, -12(31)
        stw 3, -4(31)
L60:
        lwz 3, -8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_inside
        addi 1, 1, 4
        stw 3, -16(31)
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_head
        lwz 4, 0(1)
        addi 1, 1, 4
        subf 3, 3, 4
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 8
        lwz 4, 0(1)
        addi 1, 1, 4
        subf 3, 3, 4
        stw 3, -20(31)
        li 3, 0
        stw 3, -24(31)
        li 3, 0
        stw 3, -28(31)
        lwz 3, -20(31)
        stw 3, -32(31)
L62:
        lwz 3, -28(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -32(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 0, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L64
        lwz 3, -16(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -28(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        lbz 3, 0(3)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 229
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 4, 2, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L65
        li 3, 1
        stw 3, -24(31)
L65:
L63:
        lwz 3, -28(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 1
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        stw 3, -28(31)
        b L62
L64:
        lwz 3, -24(31)
        cmpwi 3, 0
        bne . + 8
        b L67
        lis 9, g_TM_FAULTS@h
        ori 9, 9, g_TM_FAULTS@l
        lwz 3, 0(9)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 1
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        lis 9, g_TM_FAULTS@h
        ori 9, 9, g_TM_FAULTS@l
        stw 3, 0(9)
        lis 3, s_1@h
        ori 3, 3, s_1@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_puts
        addi 1, 1, 4
        bl f_tm_nl
L67:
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
        b L69
        lwz 3, -8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -4(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -12(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -4(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        subf 3, 3, 4
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 0
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 0
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 0
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_write
        addi 1, 1, 20
L69:
        lwz 3, -8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, 24(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, 16(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, 12(31)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_write
        addi 1, 1, 20
        lwz 3, -16(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_head
        lwz 4, 0(1)
        addi 1, 1, 4
        subf 3, 3, 4
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 8
        lwz 4, 0(1)
        addi 1, 1, 4
        subf 3, 3, 4
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 0
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_fill
        addi 1, 1, 12
        lwz 3, -16(31)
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
f_tm_take:
        addi 1, 1, -8
        mflr 9
        stw 9, 4(1)
        stw 31, 0(1)
        mr 31, 1
        addi 1, 1, -20
        lwz 3, 8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_find
        addi 1, 1, 4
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
        beq . + 8
        b L73
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_inside
        addi 1, 1, 4
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, 8(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 4, 2, . + 8
        li 3, 0
        cmpwi 3, 0
        beq . + 8
        b L73
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 8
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
L73:
        cmpwi 3, 0
        bne . + 8
        b L71
        li 3, 0
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
L71:
        lwz 3, -4(31)
        stw 3, -8(31)
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 4
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        lwz 3, 0(3)
        stw 3, -12(31)
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -12(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        stw 3, -16(31)
        lwz 3, -16(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lis 9, g_TM_FROM@h
        ori 9, 9, g_TM_FROM@l
        lwz 3, 0(9)
        lwz 4, 0(1)
        addi 1, 1, 4
        subf 3, 3, 4
        addi 1, 1, -4
        stw 3, 0(1)
        lis 9, g_TM_BYTES@h
        ori 9, 9, g_TM_BYTES@l
        lwz 3, 0(9)
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 0, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L76
        lwz 3, -16(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 8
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
        b L76
        lwz 3, -16(31)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_sound
        addi 1, 1, 4
L76:
        cmpwi 3, 0
        bne . + 8
        b L74
        lwz 3, -12(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -16(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 4
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        lwz 3, 0(3)
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        stw 3, -12(31)
L74:
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lis 9, g_TM_FROM@h
        ori 9, 9, g_TM_FROM@l
        lwz 3, 0(9)
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 4, 2, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L79
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 4
        lwz 4, 0(1)
        addi 1, 1, 4
        subf 3, 3, 4
        lwz 3, 0(3)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 23886
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
L79:
        cmpwi 3, 0
        bne . + 8
        b L77
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 8
        lwz 4, 0(1)
        addi 1, 1, 4
        subf 3, 3, 4
        lwz 3, 0(3)
        lwz 4, 0(1)
        addi 1, 1, 4
        subf 3, 3, 4
        stw 3, -20(31)
        lwz 3, -20(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lis 9, g_TM_FROM@h
        ori 9, 9, g_TM_FROM@l
        lwz 3, 0(9)
        lwz 4, 0(1)
        addi 1, 1, 4
        subf 3, 3, 4
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 0
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 4, 0, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L82
        lwz 3, -20(31)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_sound
        addi 1, 1, 4
        cmpwi 3, 0
        bne . + 8
        b L82
        lwz 3, -20(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 8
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
L82:
        cmpwi 3, 0
        bne . + 8
        b L80
        lwz 3, -20(31)
        stw 3, -8(31)
        lwz 3, -12(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -20(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 4
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        lwz 3, 0(3)
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        stw 3, -12(31)
L80:
L77:
        lwz 3, -8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -12(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 229
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_fill
        addi 1, 1, 12
        lwz 3, -8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -12(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 0
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 0
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 0
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_write
        addi 1, 1, 20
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
f_tm_hand:
        addi 1, 1, -8
        mflr 9
        stw 9, 4(1)
        stw 31, 0(1)
        mr 31, 1
        addi 1, 1, -4
        lwz 3, 12(31)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_find
        addi 1, 1, 4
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
        beq . + 8
        b L85
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_inside
        addi 1, 1, 4
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, 12(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 4, 2, . + 8
        li 3, 0
        cmpwi 3, 0
        beq . + 8
        b L85
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 8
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
        beq . + 8
        b L85
        lwz 3, 8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 1
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 0, . + 8
        li 3, 0
L85:
        cmpwi 3, 0
        bne . + 8
        b L83
        li 3, 0
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
L83:
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 8
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, 8(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        stw 3, 0(4)
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 20
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_seal
        addi 1, 1, 4
        lwz 4, 0(1)
        addi 1, 1, 4
        stw 3, 0(4)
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
f_tm_lock:
        addi 1, 1, -8
        mflr 9
        stw 9, 4(1)
        stw 31, 0(1)
        mr 31, 1
        addi 1, 1, -4
        lwz 3, 8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_find
        addi 1, 1, 4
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
        beq . + 8
        b L88
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_inside
        addi 1, 1, 4
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, 8(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 4, 2, . + 8
        li 3, 0
        cmpwi 3, 0
        beq . + 8
        b L88
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 12
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        lwz 3, 0(3)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 1
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 4, 2, . + 8
        li 3, 0
L88:
        cmpwi 3, 0
        bne . + 8
        b L86
        li 3, 0
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
L86:
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 12
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 3
        lwz 4, 0(1)
        addi 1, 1, 4
        stw 3, 0(4)
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 20
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_seal
        addi 1, 1, 4
        lwz 4, 0(1)
        addi 1, 1, 4
        stw 3, 0(4)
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
f_tm_whose:
        addi 1, 1, -8
        mflr 9
        stw 9, 4(1)
        stw 31, 0(1)
        mr 31, 1
        addi 1, 1, -4
        lwz 3, 8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_find
        addi 1, 1, 4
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
        b L89
        li 3, 0
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
L89:
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 8
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        lwz 3, 0(3)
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
f_tm_off:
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
L91:
        lwz 3, -8(31)
        cmpwi 3, 0
        bne . + 8
        b L93
        lis 9, g_TM_BYTES@h
        ori 9, 9, g_TM_BYTES@l
        lwz 3, 0(9)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 0
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 4, 2, . + 8
        li 3, 0
L93:
        cmpwi 3, 0
        bne . + 8
        b L92
        li 3, 0
        stw 3, -8(31)
        lis 9, g_TM_FROM@h
        ori 9, 9, g_TM_FROM@l
        lwz 3, 0(9)
        stw 3, -12(31)
L94:
        lwz 3, -12(31)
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
        b L95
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
        lwz 3, 12(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L98
        lwz 3, 8(31)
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
        beq . + 8
        b L99
        lwz 3, -12(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 16
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        lwz 3, 0(3)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, 8(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
L99:
L98:
        cmpwi 3, 0
        bne . + 8
        b L96
        lwz 3, -12(31)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_inside
        addi 1, 1, 4
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_take
        addi 1, 1, 4
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 1
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        stw 3, -4(31)
        li 3, 1
        stw 3, -8(31)
        b L95
L96:
        lwz 3, -12(31)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_next
        addi 1, 1, 4
        stw 3, -12(31)
        b L94
L95:
        b L91
L92:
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
f_tm_leave:
        addi 1, 1, -8
        mflr 9
        stw 9, 4(1)
        stw 31, 0(1)
        mr 31, 1
        lwz 3, 8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 2
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 0, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L100
        li 3, 0
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
L100:
        lwz 3, 8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 0
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_off
        addi 1, 1, 8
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
f_tm_end_call:
        addi 1, 1, -8
        mflr 9
        stw 9, 4(1)
        stw 31, 0(1)
        mr 31, 1
        lwz 3, 8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 2
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 0, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L102
        li 3, 0
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
L102:
        lwz 3, 8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 1
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_off
        addi 1, 1, 8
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
f_tm_list:
        addi 1, 1, -8
        mflr 9
        stw 9, 4(1)
        stw 31, 0(1)
        mr 31, 1
        addi 1, 1, -8
        lis 9, g_TM_BYTES@h
        ori 9, 9, g_TM_BYTES@l
        lwz 3, 0(9)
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
        b L104
        lis 3, s_2@h
        ori 3, 3, s_2@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_puts
        addi 1, 1, 4
        bl f_tm_nl
        li 3, 0
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
L104:
        lis 9, g_TM_FROM@h
        ori 9, 9, g_TM_FROM@l
        lwz 3, 0(9)
        stw 3, -4(31)
L106:
        lwz 3, -4(31)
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
        b L107
        lis 3, s_3@h
        ori 3, 3, s_3@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_puts
        addi 1, 1, 4
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lis 9, g_TM_FROM@h
        ori 9, 9, g_TM_FROM@l
        lwz 3, 0(9)
        lwz 4, 0(1)
        addi 1, 1, 4
        subf 3, 3, 4
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_putn
        addi 1, 1, 4
        lis 3, s_4@h
        ori 3, 3, s_4@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_puts
        addi 1, 1, 4
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 4
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        lwz 3, 0(3)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_putn
        addi 1, 1, 4
        lis 3, s_5@h
        ori 3, 3, s_5@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_puts
        addi 1, 1, 4
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 8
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
        b L108
        lis 3, s_6@h
        ori 3, 3, s_6@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_puts
        addi 1, 1, 4
        b L109
L108:
        lis 3, s_7@h
        ori 3, 3, s_7@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_puts
        addi 1, 1, 4
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 8
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        lwz 3, 0(3)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_putn
        addi 1, 1, 4
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 12
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        lwz 3, 0(3)
        stw 3, -8(31)
        lwz 3, -8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 1
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L110
        lis 3, s_8@h
        ori 3, 3, s_8@l
        b L111
L110:
        lwz 3, -8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 2
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L112
        lis 3, s_9@h
        ori 3, 3, s_9@l
        b L113
L112:
        lwz 3, -8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 3
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L114
        lis 3, s_10@h
        ori 3, 3, s_10@l
        b L115
L114:
        lis 3, s_11@h
        ori 3, 3, s_11@l
L115:
L113:
L111:
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_puts
        addi 1, 1, 4
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 16
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        lwz 3, 0(3)
        stw 3, -8(31)
        lwz 3, -8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 1
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L116
        lis 3, s_12@h
        ori 3, 3, s_12@l
        b L117
L116:
        lwz 3, -8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 2
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L118
        lis 3, s_13@h
        ori 3, 3, s_13@l
        b L119
L118:
        lwz 3, -8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 3
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L120
        lis 3, s_14@h
        ori 3, 3, s_14@l
        b L121
L120:
        lwz 3, -8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 4
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L122
        lis 3, s_15@h
        ori 3, 3, s_15@l
        b L123
L122:
        lis 3, s_16@h
        ori 3, 3, s_16@l
L123:
L121:
L119:
L117:
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_puts
        addi 1, 1, 4
L109:
        bl f_tm_nl
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_next
        addi 1, 1, 4
        stw 3, -4(31)
        b L106
L107:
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
f_tm_check:
        addi 1, 1, -8
        mflr 9
        stw 9, 4(1)
        stw 31, 0(1)
        mr 31, 1
        addi 1, 1, -32
        li 3, 0
        stw 3, -4(31)
        li 3, 0
        stw 3, -8(31)
        lis 9, g_TM_FROM@h
        ori 9, 9, g_TM_FROM@l
        lwz 3, 0(9)
        stw 3, -12(31)
L124:
        lwz 3, -12(31)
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
        b L126
        lis 9, g_TM_BYTES@h
        ori 9, 9, g_TM_BYTES@l
        lwz 3, 0(9)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 0
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 4, 2, . + 8
        li 3, 0
L126:
        cmpwi 3, 0
        bne . + 8
        b L125
        lwz 3, -12(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 4
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        lwz 3, 0(3)
        stw 3, -16(31)
        lwz 3, -12(31)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_sound
        addi 1, 1, 4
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
        b L127
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 1
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        stw 3, -4(31)
        lis 3, s_17@h
        ori 3, 3, s_17@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_puts
        addi 1, 1, 4
        lwz 3, -12(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lis 9, g_TM_FROM@h
        ori 9, 9, g_TM_FROM@l
        lwz 3, 0(9)
        lwz 4, 0(1)
        addi 1, 1, 4
        subf 3, 3, 4
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_putn
        addi 1, 1, 4
        lwz 3, -12(31)
        lwz 3, 0(3)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 23374
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 4, 2, . + 8
        li 3, 0
        cmpwi 3, 0
        beq . + 8
        b L131
        lwz 3, -12(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 20
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        lwz 3, 0(3)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -12(31)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_seal
        addi 1, 1, 4
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 4, 2, . + 8
        li 3, 0
L131:
        cmpwi 3, 0
        bne . + 8
        b L129
        lis 3, s_18@h
        ori 3, 3, s_18@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_puts
        addi 1, 1, 4
        bl f_tm_nl
        lwz 3, -4(31)
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
L129:
        lis 3, s_19@h
        ori 3, 3, s_19@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_puts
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
        bl f_tm_putn
        addi 1, 1, 4
        lis 3, s_20@h
        ori 3, 3, s_20@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_puts
        addi 1, 1, 4
        bl f_tm_nl
        b L128
L127:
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
        li 3, 0
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L132
        lwz 3, -12(31)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_inside
        addi 1, 1, 4
        stw 3, -20(31)
        lwz 3, -12(31)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_holds
        addi 1, 1, 4
        stw 3, -24(31)
        li 3, 0
        stw 3, -28(31)
        lwz 3, -24(31)
        stw 3, -32(31)
L134:
        lwz 3, -28(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -32(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 0, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L136
        lwz 3, -20(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -28(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        lbz 3, 0(3)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 229
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 4, 2, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L137
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 1
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        stw 3, -4(31)
        lis 3, s_21@h
        ori 3, 3, s_21@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_puts
        addi 1, 1, 4
        lwz 3, -20(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -28(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        addi 1, 1, -4
        stw 3, 0(1)
        lis 9, g_TM_FROM@h
        ori 9, 9, g_TM_FROM@l
        lwz 3, 0(9)
        lwz 4, 0(1)
        addi 1, 1, 4
        subf 3, 3, 4
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_putn
        addi 1, 1, 4
        lis 3, s_22@h
        ori 3, 3, s_22@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_puts
        addi 1, 1, 4
        bl f_tm_nl
        b L136
L137:
L135:
        lwz 3, -28(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 1
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        stw 3, -28(31)
        b L134
L136:
L132:
L128:
        lwz 3, -8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -16(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        stw 3, -8(31)
        lwz 3, -12(31)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_next
        addi 1, 1, 4
        stw 3, -12(31)
        b L124
L125:
        lwz 3, -8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lis 9, g_TM_BYTES@h
        ori 9, 9, g_TM_BYTES@l
        lwz 3, 0(9)
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 4, 2, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L139
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 1
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        stw 3, -4(31)
        lis 3, s_23@h
        ori 3, 3, s_23@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_puts
        addi 1, 1, 4
        bl f_tm_nl
L139:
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
f_puts:
        addi 1, 1, -8
        mflr 9
        stw 9, 4(1)
        stw 31, 0(1)
        mr 31, 1
L141:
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
        b L142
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
        b L141
L142:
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
        b L143
        li 3, 45
        addi 1, 1, -4
        stw 3, 0(1)
        bl f___putc
        addi 1, 1, 4
        lwz 3, 8(31)
        neg 3, 3
        stw 3, 8(31)
L143:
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
        b L145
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
L145:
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
L147:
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
        b L149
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
L149:
        cmpwi 3, 0
        bne . + 8
        b L148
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
        b L147
L148:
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
L150:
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
        b L151
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 1
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        stw 3, -4(31)
        b L150
L151:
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
L152:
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
        b L154
        li 3, 32
        addi 1, 1, -4
        stw 3, 0(1)
        bl f___putc
        addi 1, 1, 4
L153:
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 1
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        stw 3, -4(31)
        b L152
L154:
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
        b L155
        li 3, 0
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
L155:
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
L157:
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
        b L159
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
        b L160
        lwz 3, -8(31)
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
L160:
L158:
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 1
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        stw 3, -4(31)
        b L157
L159:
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
        b L162
        lwz 3, 12(31)
        lwz 3, 0(3)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_puts
        addi 1, 1, 4
        lis 3, s_24@h
        ori 3, 3, s_24@l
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
L162:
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
        lis 3, s_25@h
        ori 3, 3, s_25@l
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
        lis 3, s_22@h
        ori 3, 3, s_22@l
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
        lis 3, s_26@h
        ori 3, 3, s_26@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_puts
        addi 1, 1, 4
        li 3, 2
        stw 3, -4(31)
        li 3, 100
        stw 3, -16(31)
L164:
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
        b L166
        li 3, 2
        stw 3, -8(31)
        li 3, 1
        stw 3, -12(31)
L167:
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
        b L168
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
        b L169
        li 3, 0
        stw 3, -12(31)
        b L168
L169:
        lwz 3, -8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 1
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        stw 3, -8(31)
        b L167
L168:
        lwz 3, -12(31)
        cmpwi 3, 0
        bne . + 8
        b L171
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
L171:
L165:
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 1
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        stw 3, -4(31)
        b L164
L166:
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
        lis 3, s_27@h
        ori 3, 3, s_27@l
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
L173:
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
        b L175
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
L174:
        lwz 3, -12(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 1
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        stw 3, -12(31)
        b L173
L175:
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
L176:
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
        b L178
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -8(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        stw 3, -4(31)
L177:
        lwz 3, -8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 1
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        stw 3, -8(31)
        b L176
L178:
        lis 3, s_28@h
        ori 3, 3, s_28@l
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
        b L179
        li 3, 0
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
L179:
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
        lis 3, s_29@h
        ori 3, 3, s_29@l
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
        lis 3, s_30@h
        ori 3, 3, s_30@l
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
        b L181
        lis 3, s_31@h
        ori 3, 3, s_31@l
        stw 3, 8(31)
L181:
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
        b L183
        li 3, 31
        stw 3, -4(31)
L183:
        li 3, 0
        stw 3, -8(31)
        lwz 3, -4(31)
        stw 3, -20(31)
L185:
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
        b L187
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
L186:
        lwz 3, -8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 1
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        stw 3, -8(31)
        b L185
L187:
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
L188:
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
        b L190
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
L191:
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
        b L193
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
        b L194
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
L194:
L192:
        lwz 3, -12(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 1
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        stw 3, -12(31)
        b L191
L193:
L189:
        lwz 3, -8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 1
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        stw 3, -8(31)
        b L188
L190:
        lis 3, s_32@h
        ori 3, 3, s_32@l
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
        lis 3, s_33@h
        ori 3, 3, s_33@l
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
        lis 3, s_34@h
        ori 3, 3, s_34@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_puts
        addi 1, 1, 4
        li 3, 32
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_putn
        addi 1, 1, 4
        lis 3, s_35@h
        ori 3, 3, s_35@l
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
        lis 3, s_36@h
        ori 3, 3, s_36@l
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
        lis 3, s_37@h
        ori 3, 3, s_37@l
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
        lis 3, s_38@h
        ori 3, 3, s_38@l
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
        lis 3, s_39@h
        ori 3, 3, s_39@l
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
        lis 3, s_40@h
        ori 3, 3, s_40@l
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
        lis 3, s_41@h
        ori 3, 3, s_41@l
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
        lis 3, s_22@h
        ori 3, 3, s_22@l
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
f_room:
        addi 1, 1, -8
        mflr 9
        stw 9, 4(1)
        stw 31, 0(1)
        mr 31, 1
        addi 1, 1, -8
        lis 9, g_TM_BYTES@h
        ori 9, 9, g_TM_BYTES@l
        lwz 3, 0(9)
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
        b L196
        lis 3, s_42@h
        ori 3, 3, s_42@l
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
L196:
        bl f_tm_largest
        stw 3, -4(31)
        li 3, 0
        stw 3, -8(31)
        lwz 3, -4(31)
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
        b L198
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_holds
        addi 1, 1, 4
        stw 3, -8(31)
        lis 9, g_OWNER@h
        ori 9, 9, g_OWNER@l
        lwz 3, 0(9)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_may
        addi 1, 1, 4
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
        b L200
        lis 9, g_OWNER@h
        ori 9, 9, g_OWNER@l
        lwz 3, 0(9)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_may
        addi 1, 1, 4
        stw 3, -8(31)
L200:
L198:
        lwz 3, -8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 64
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 0, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L202
        lis 3, s_43@h
        ori 3, 3, s_43@l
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
L202:
        lis 3, s_44@h
        ori 3, 3, s_44@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_puts
        addi 1, 1, 4
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_inside
        addi 1, 1, 4
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_putn
        addi 1, 1, 4
        lis 3, s_45@h
        ori 3, 3, s_45@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_puts
        addi 1, 1, 4
        lwz 3, -8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_putn
        addi 1, 1, 4
        lis 3, s_46@h
        ori 3, 3, s_46@l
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
f_hexin:
        addi 1, 1, -8
        mflr 9
        stw 9, 4(1)
        stw 31, 0(1)
        mr 31, 1
        addi 1, 1, -16
        li 3, 0
        stw 3, -4(31)
        li 3, 0
        stw 3, -8(31)
L204:
        lwz 3, -8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 2
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 0, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L205
        bl f___getc
        stw 3, -12(31)
        lwz 3, -12(31)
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
        b L206
        b L204
L206:
        li 3, -1
        stw 3, -16(31)
        lwz 3, -12(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 48
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 4, 0, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L210
        lwz 3, -12(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 57
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 4, 1, . + 8
        li 3, 0
L210:
        cmpwi 3, 0
        bne . + 8
        b L208
        lwz 3, -12(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 48
        lwz 4, 0(1)
        addi 1, 1, 4
        subf 3, 3, 4
        stw 3, -16(31)
        b L209
L208:
        lwz 3, -12(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 97
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 4, 0, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L213
        lwz 3, -12(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 102
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 4, 1, . + 8
        li 3, 0
L213:
        cmpwi 3, 0
        bne . + 8
        b L211
        lwz 3, -12(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 87
        lwz 4, 0(1)
        addi 1, 1, 4
        subf 3, 3, 4
        stw 3, -16(31)
        b L212
L211:
        lwz 3, -12(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 65
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 4, 0, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L216
        lwz 3, -12(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 70
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 4, 1, . + 8
        li 3, 0
L216:
        cmpwi 3, 0
        bne . + 8
        b L214
        lwz 3, -12(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 55
        lwz 4, 0(1)
        addi 1, 1, 4
        subf 3, 3, 4
        stw 3, -16(31)
        b L215
L214:
        lwz 3, -12(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 46
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L217
        li 3, -1
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
L217:
L215:
L212:
L209:
        lwz 3, -16(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 0
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 4, 0, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L219
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 16
        lwz 4, 0(1)
        addi 1, 1, 4
        mullw 3, 4, 3
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -16(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        stw 3, -4(31)
        lwz 3, -8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 1
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        stw 3, -8(31)
L219:
        b L204
L205:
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
f_load:
        addi 1, 1, -8
        mflr 9
        stw 9, 4(1)
        stw 31, 0(1)
        mr 31, 1
        addi 1, 1, -36
        lis 9, g_TM_BYTES@h
        ori 9, 9, g_TM_BYTES@l
        lwz 3, 0(9)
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
        b L221
        bl f_room
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
L221:
        li 3, 40
        stw 3, -4(31)
        lis 3, s_47@h
        ori 3, 3, s_47@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_say
        addi 1, 1, 4
        li 3, 0
        stw 3, -8(31)
L223:
        lwz 3, -8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -4(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 0, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L224
        bl f_hexin
        stw 3, -28(31)
        lwz 3, -28(31)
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
        b L225
        lis 3, s_48@h
        ori 3, 3, s_48@l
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
L225:
        lis 3, b_HEADBUF@h
        ori 3, 3, b_HEADBUF@l
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -8(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -28(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        stb 3, 0(4)
        lwz 3, -8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 1
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        stw 3, -8(31)
        b L223
L224:
        lis 3, b_HEADBUF@h
        ori 3, 3, b_HEADBUF@l
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 8
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 4
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        lwz 3, 0(3)
        stw 3, -12(31)
        lis 3, b_HEADBUF@h
        ori 3, 3, b_HEADBUF@l
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 8
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 8
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        lwz 3, 0(3)
        stw 3, -16(31)
        lis 3, b_HEADBUF@h
        ori 3, 3, b_HEADBUF@l
        lbz 3, 0(3)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 79
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L227
        lis 3, b_HEADBUF@h
        ori 3, 3, b_HEADBUF@l
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 1
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        lbz 3, 0(3)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 77
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L227
        lis 3, b_HEADBUF@h
        ori 3, 3, b_HEADBUF@l
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 2
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        lbz 3, 0(3)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 83
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L227
        lis 3, b_HEADBUF@h
        ori 3, 3, b_HEADBUF@l
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 3
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        lbz 3, 0(3)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 65
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
L227:
        stw 3, -20(31)
        lwz 3, -20(31)
        cmpwi 3, 0
        bne . + 8
        b L228
        lis 3, b_HEADBUF@h
        ori 3, 3, b_HEADBUF@l
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 4
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        lbz 3, 0(3)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 4
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L228
        lwz 3, -12(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -4(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 4, 0, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L228
        lwz 3, -16(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -12(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 4, 0, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L228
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
        bc 12, 0, . + 8
        li 3, 0
L228:
        stw 3, -20(31)
        li 3, 0
        stw 3, -24(31)
        lwz 3, -20(31)
        cmpwi 3, 0
        bne . + 8
        b L229
        lis 9, g_OWNER@h
        ori 9, 9, g_OWNER@l
        lwz 3, 0(9)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -16(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 1
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 4
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, b_HEADBUF@h
        ori 3, 3, b_HEADBUF@l
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 8
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        lwz 3, 0(3)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_give
        addi 1, 1, 20
        stw 3, -24(31)
L229:
        lwz 3, -24(31)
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
        b L231
        li 3, 0
        stw 3, -32(31)
        lwz 3, -4(31)
        stw 3, -36(31)
L233:
        lwz 3, -32(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -36(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 0, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L235
        lwz 3, -24(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -32(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, b_HEADBUF@h
        ori 3, 3, b_HEADBUF@l
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -32(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        lbz 3, 0(3)
        lwz 4, 0(1)
        addi 1, 1, 4
        stb 3, 0(4)
L234:
        lwz 3, -32(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 1
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        stw 3, -32(31)
        b L233
L235:
L231:
L236:
        bl f_hexin
        stw 3, -28(31)
        lwz 3, -28(31)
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
        b L238
        b L237
L238:
        lwz 3, -24(31)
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
        b L242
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
L242:
        cmpwi 3, 0
        bne . + 8
        b L240
        lwz 3, -24(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -8(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -28(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        stb 3, 0(4)
L240:
        lwz 3, -8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 1
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        stw 3, -8(31)
        b L236
L237:
        lwz 3, -24(31)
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
        beq . + 8
        b L245
        lwz 3, -8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -12(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 4, 2, . + 8
        li 3, 0
L245:
        cmpwi 3, 0
        bne . + 8
        b L243
        lwz 3, -24(31)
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
        b L246
        lwz 3, -24(31)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_take
        addi 1, 1, 4
L246:
        lis 3, s_49@h
        ori 3, 3, s_49@l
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
L243:
        lwz 3, -24(31)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_lock
        addi 1, 1, 4
        lwz 3, -24(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 8
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 16
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        lwz 3, 0(3)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -24(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 8
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 20
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        lwz 3, 0(3)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -24(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 8
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 24
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        lwz 3, 0(3)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -24(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 8
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 28
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        lwz 3, 0(3)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -24(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 8
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 12
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        lwz 3, 0(3)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_put
        addi 1, 1, 20
        lis 9, g_OWNER@h
        ori 9, 9, g_OWNER@l
        lwz 3, 0(9)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 1
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        lis 9, g_OWNER@h
        ori 9, 9, g_OWNER@l
        stw 3, 0(9)
        lis 3, s_50@h
        ori 3, 3, s_50@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_puts
        addi 1, 1, 4
        lwz 3, -24(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 8
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 16
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        lwz 3, 0(3)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_puts
        addi 1, 1, 4
        lis 3, s_51@h
        ori 3, 3, s_51@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_puts
        addi 1, 1, 4
        lwz 3, -12(31)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_putn
        addi 1, 1, 4
        lis 3, s_52@h
        ori 3, 3, s_52@l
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
f_drop:
        addi 1, 1, -8
        mflr 9
        stw 9, 4(1)
        stw 31, 0(1)
        mr 31, 1
        addi 1, 1, -20
        lwz 3, 8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_find
        addi 1, 1, 4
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
        b L248
        lis 3, s_53@h
        ori 3, 3, s_53@l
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
L248:
        li 3, 0
        stw 3, -8(31)
        lwz 3, -4(31)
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
        b L250
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 16
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        lwz 3, 0(3)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_whose
        addi 1, 1, 4
        stw 3, -8(31)
L250:
        lwz 3, -8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 2
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 12, 0, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L252
        lis 3, s_54@h
        ori 3, 3, s_54@l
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
L252:
        lwz 3, -8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_leave
        addi 1, 1, 4
        lis 3, b_CAB@h
        ori 3, 3, b_CAB@l
        addi 1, 1, -4
        stw 3, 0(1)
        lis 9, g_COUNT@h
        ori 9, 9, g_COUNT@l
        lwz 3, 0(9)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 1
        lwz 4, 0(1)
        addi 1, 1, 4
        subf 3, 3, 4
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
        stw 3, -12(31)
L254:
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -12(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        cmpw 4, 3
        li 3, 1
        bc 4, 2, . + 8
        li 3, 0
        cmpwi 3, 0
        bne . + 8
        b L255
        li 3, 0
        stw 3, -16(31)
        li 3, 5
        stw 3, -20(31)
L256:
        lwz 3, -16(31)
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
        b L258
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -16(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 4
        lwz 4, 0(1)
        addi 1, 1, 4
        mullw 3, 4, 3
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 5
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -16(31)
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 4
        lwz 4, 0(1)
        addi 1, 1, 4
        mullw 3, 4, 3
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        lwz 3, 0(3)
        lwz 4, 0(1)
        addi 1, 1, 4
        stw 3, 0(4)
L257:
        lwz 3, -16(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 1
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        stw 3, -16(31)
        b L256
L258:
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 20
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        stw 3, -4(31)
        b L254
L255:
        lis 9, g_COUNT@h
        ori 9, 9, g_COUNT@l
        lwz 3, 0(9)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 1
        lwz 4, 0(1)
        addi 1, 1, 4
        subf 3, 3, 4
        lis 9, g_COUNT@h
        ori 9, 9, g_COUNT@l
        stw 3, 0(9)
        lis 3, s_55@h
        ori 3, 3, s_55@l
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
f_trial:
        addi 1, 1, -8
        mflr 9
        stw 9, 4(1)
        stw 31, 0(1)
        mr 31, 1
        addi 1, 1, -24
        lis 9, g_TM_BYTES@h
        ori 9, 9, g_TM_BYTES@l
        lwz 3, 0(9)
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
        b L259
        lis 3, s_56@h
        ori 3, 3, s_56@l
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
L259:
        li 3, 7
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 100
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 2
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 1
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 0
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_give
        addi 1, 1, 20
        stw 3, -4(31)
        li 3, 7
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 1000
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 2
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 2
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 0
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_give
        addi 1, 1, 20
        stw 3, -8(31)
        li 3, 8
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 64
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 2
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 3
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 0
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_give
        addi 1, 1, 20
        stw 3, -12(31)
        lis 3, s_57@h
        ori 3, 3, s_57@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_say
        addi 1, 1, 4
        bl f_tm_list
        lis 3, s_58@h
        ori 3, 3, s_58@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_puts
        addi 1, 1, 4
        lwz 3, -8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 10
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_whose
        addi 1, 1, 4
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_putn
        addi 1, 1, 4
        lis 3, s_59@h
        ori 3, 3, s_59@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_puts
        addi 1, 1, 4
        lwz 3, -12(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 9
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_hand
        addi 1, 1, 8
        lwz 3, -12(31)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_whose
        addi 1, 1, 4
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_putn
        addi 1, 1, 4
        lis 3, s_60@h
        ori 3, 3, s_60@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_say
        addi 1, 1, 4
        lis 3, s_61@h
        ori 3, 3, s_61@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_puts
        addi 1, 1, 4
        li 3, 7
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_free
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 2
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 3
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 0
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_give
        addi 1, 1, 20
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
        b L261
        lis 3, s_62@h
        ori 3, 3, s_62@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_say
        addi 1, 1, 4
        b L262
L261:
        lis 3, s_63@h
        ori 3, 3, s_63@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_say
        addi 1, 1, 4
L262:
        lis 3, s_64@h
        ori 3, 3, s_64@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_puts
        addi 1, 1, 4
        li 3, 7
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_end_call
        addi 1, 1, 4
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_putn
        addi 1, 1, 4
        lis 3, s_65@h
        ori 3, 3, s_65@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_say
        addi 1, 1, 4
        lis 3, s_66@h
        ori 3, 3, s_66@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_say
        addi 1, 1, 4
        lwz 3, -8(31)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_find
        addi 1, 1, 4
        stw 3, -16(31)
        lwz 3, -16(31)
        addi 1, 1, -4
        stw 3, 0(1)
        lwz 3, -16(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 4
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        lwz 3, 0(3)
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 4
        lwz 4, 0(1)
        addi 1, 1, 4
        subf 3, 3, 4
        stw 3, -20(31)
        bl f_tm_largest
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_inside
        addi 1, 1, 4
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 40
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        stw 3, -24(31)
        lwz 3, -20(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 0
        lwz 4, 0(1)
        addi 1, 1, 4
        stw 3, 0(4)
        lwz 3, -24(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 0
        lwz 4, 0(1)
        addi 1, 1, 4
        stb 3, 0(4)
        bl f_tm_check
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_putn
        addi 1, 1, 4
        lis 3, s_67@h
        ori 3, 3, s_67@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_say
        addi 1, 1, 4
        lwz 3, -20(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 23886
        lwz 4, 0(1)
        addi 1, 1, 4
        stw 3, 0(4)
        lwz 3, -24(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 229
        lwz 4, 0(1)
        addi 1, 1, 4
        stb 3, 0(4)
        li 3, 7
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_leave
        addi 1, 1, 4
        li 3, 9
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_leave
        addi 1, 1, 4
        lis 3, s_68@h
        ori 3, 3, s_68@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_puts
        addi 1, 1, 4
        bl f_tm_check
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_putn
        addi 1, 1, 4
        lis 3, s_69@h
        ori 3, 3, s_69@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_say
        addi 1, 1, 4
        bl f_tm_list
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
L263:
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
        b L265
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
        lis 3, s_70@h
        ori 3, 3, s_70@l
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
L264:
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 1
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        stw 3, -4(31)
        b L263
L265:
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
        lis 3, s_71@h
        ori 3, 3, s_71@l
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
L266:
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
        b L268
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
        b L271
        lwz 3, -8(31)
        lwz 3, 0(3)
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, s_72@h
        ori 3, 3, s_72@l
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
L271:
        cmpwi 3, 0
        bne . + 8
        b L269
        lis 3, s_70@h
        ori 3, 3, s_70@l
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
        lis 3, s_73@h
        ori 3, 3, s_73@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_run
        addi 1, 1, 8
L269:
L267:
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 1
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        stw 3, -4(31)
        b L266
L268:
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
L272:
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
        b L274
        b L272
L274:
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
        b L276
        b L273
L276:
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
        b L280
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
L280:
        cmpwi 3, 0
        bne . + 8
        b L278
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
        b L281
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
L281:
        b L272
L278:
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
        b L285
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
L285:
        cmpwi 3, 0
        bne . + 8
        b L283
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
L283:
        b L272
L273:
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
L286:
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
        b L288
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
L288:
        cmpwi 3, 0
        bne . + 8
        b L287
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 1
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        stw 3, -4(31)
        b L286
L287:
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
        b L289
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
L291:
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
        b L292
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 1
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        stw 3, -4(31)
        b L291
L292:
L289:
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
        b L293
        li 3, 1
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
L293:
        lis 3, b_LINE@h
        ori 3, 3, b_LINE@l
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, s_74@h
        ori 3, 3, s_74@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_same
        addi 1, 1, 8
        cmpwi 3, 0
        bne . + 8
        b L295
        lis 3, s_75@h
        ori 3, 3, s_75@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_say
        addi 1, 1, 4
        lis 3, s_76@h
        ori 3, 3, s_76@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_say
        addi 1, 1, 4
        lis 3, s_77@h
        ori 3, 3, s_77@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_say
        addi 1, 1, 4
        lis 3, s_78@h
        ori 3, 3, s_78@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_say
        addi 1, 1, 4
        lis 3, s_79@h
        ori 3, 3, s_79@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_say
        addi 1, 1, 4
        lis 3, s_80@h
        ori 3, 3, s_80@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_say
        addi 1, 1, 4
        lis 3, s_81@h
        ori 3, 3, s_81@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_say
        addi 1, 1, 4
        lis 3, s_82@h
        ori 3, 3, s_82@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_say
        addi 1, 1, 4
        lis 3, s_83@h
        ori 3, 3, s_83@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_say
        addi 1, 1, 4
        lis 3, s_84@h
        ori 3, 3, s_84@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_say
        addi 1, 1, 4
        lis 3, s_85@h
        ori 3, 3, s_85@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_say
        addi 1, 1, 4
        lis 3, s_86@h
        ori 3, 3, s_86@l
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
L295:
        lis 3, b_LINE@h
        ori 3, 3, b_LINE@l
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, s_87@h
        ori 3, 3, s_87@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_same
        addi 1, 1, 8
        cmpwi 3, 0
        bne . + 8
        b L297
        bl f_listing
        li 3, 1
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
L297:
        lis 3, b_LINE@h
        ori 3, 3, b_LINE@l
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, s_88@h
        ori 3, 3, s_88@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_same
        addi 1, 1, 8
        cmpwi 3, 0
        bne . + 8
        b L299
        bl f_selftest
        li 3, 1
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
L299:
        lis 3, b_LINE@h
        ori 3, 3, b_LINE@l
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, s_89@h
        ori 3, 3, s_89@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_same
        addi 1, 1, 8
        cmpwi 3, 0
        bne . + 8
        b L301
        li 3, 0
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
L301:
        lis 3, b_LINE@h
        ori 3, 3, b_LINE@l
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, s_90@h
        ori 3, 3, s_90@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_same
        addi 1, 1, 8
        cmpwi 3, 0
        bne . + 8
        b L303
        bl f_room
        li 3, 1
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
L303:
        lis 3, b_LINE@h
        ori 3, 3, b_LINE@l
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, s_91@h
        ori 3, 3, s_91@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_same
        addi 1, 1, 8
        cmpwi 3, 0
        bne . + 8
        b L305
        bl f_load
        li 3, 1
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
L305:
        lis 3, b_LINE@h
        ori 3, 3, b_LINE@l
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, s_92@h
        ori 3, 3, s_92@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_same
        addi 1, 1, 8
        cmpwi 3, 0
        bne . + 8
        b L307
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_drop
        addi 1, 1, 4
        li 3, 1
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
L307:
        lis 3, b_LINE@h
        ori 3, 3, b_LINE@l
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, s_93@h
        ori 3, 3, s_93@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_same
        addi 1, 1, 8
        cmpwi 3, 0
        bne . + 8
        b L309
        bl f_tm_list
        li 3, 1
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
L309:
        lis 3, b_LINE@h
        ori 3, 3, b_LINE@l
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, s_94@h
        ori 3, 3, s_94@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_same
        addi 1, 1, 8
        cmpwi 3, 0
        bne . + 8
        b L311
        bl f_tm_check
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_putn
        addi 1, 1, 4
        lis 3, s_95@h
        ori 3, 3, s_95@l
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
L311:
        lis 3, b_LINE@h
        ori 3, 3, b_LINE@l
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, s_96@h
        ori 3, 3, s_96@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_same
        addi 1, 1, 8
        cmpwi 3, 0
        bne . + 8
        b L313
        bl f_trial
        li 3, 1
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
L313:
        lis 3, b_LINE@h
        ori 3, 3, b_LINE@l
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, s_97@h
        ori 3, 3, s_97@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_same
        addi 1, 1, 8
        cmpwi 3, 0
        beq . + 8
        b L317
        lis 3, b_LINE@h
        ori 3, 3, b_LINE@l
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, s_98@h
        ori 3, 3, s_98@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_same
        addi 1, 1, 8
L317:
        cmpwi 3, 0
        bne . + 8
        b L315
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
        b L318
        lis 3, s_53@h
        ori 3, 3, s_53@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_say
        addi 1, 1, 4
        b L319
L318:
        lis 3, b_LINE@h
        ori 3, 3, b_LINE@l
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, s_98@h
        ori 3, 3, s_98@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_same
        addi 1, 1, 8
        cmpwi 3, 0
        bne . + 8
        b L320
        lis 3, s_99@h
        ori 3, 3, s_99@l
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
        lis 3, s_100@h
        ori 3, 3, s_100@l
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
        lis 3, s_101@h
        ori 3, 3, s_101@l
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
        b L321
L320:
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
        b L322
        lis 3, s_102@h
        ori 3, 3, s_102@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_say
        addi 1, 1, 4
        b L323
L322:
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
L323:
L321:
L319:
        li 3, 1
        mr 1, 31
        lwz 31, 0(1)
        lwz 9, 4(1)
        mtlr 9
        addi 1, 1, 8
        blr
L315:
        lis 3, b_LINE@h
        ori 3, 3, b_LINE@l
        stw 3, -8(31)
        lis 3, b_LINE@h
        ori 3, 3, b_LINE@l
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, s_103@h
        ori 3, 3, s_103@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_same
        addi 1, 1, 8
        cmpwi 3, 0
        bne . + 8
        b L324
        lwz 3, -4(31)
        stw 3, -8(31)
L326:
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
        b L328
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
L328:
        cmpwi 3, 0
        bne . + 8
        b L327
        lwz 3, -4(31)
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 1
        lwz 4, 0(1)
        addi 1, 1, 4
        add 3, 4, 3
        stw 3, -4(31)
        b L326
L327:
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
        b L329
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
L329:
L324:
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
        b L331
        lis 3, s_104@h
        ori 3, 3, s_104@l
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
L331:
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
        lis 3, s_105@h
        ori 3, 3, s_105@l
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, s_106@h
        ori 3, 3, s_106@l
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, s_107@h
        ori 3, 3, s_107@l
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, s_108@h
        ori 3, 3, s_108@l
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 0
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_put
        addi 1, 1, 20
        lis 3, s_109@h
        ori 3, 3, s_109@l
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, s_106@h
        ori 3, 3, s_106@l
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, s_110@h
        ori 3, 3, s_110@l
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, s_111@h
        ori 3, 3, s_111@l
        addi 1, 1, -4
        stw 3, 0(1)
        li 3, 0
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_put
        addi 1, 1, 20
        lis 3, s_112@h
        ori 3, 3, s_112@l
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, s_113@h
        ori 3, 3, s_113@l
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, s_114@h
        ori 3, 3, s_114@l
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
        lis 3, s_115@h
        ori 3, 3, s_115@l
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, s_113@h
        ori 3, 3, s_113@l
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, s_116@h
        ori 3, 3, s_116@l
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
        lis 3, s_117@h
        ori 3, 3, s_117@l
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, s_113@h
        ori 3, 3, s_113@l
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, s_118@h
        ori 3, 3, s_118@l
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
        lis 3, s_119@h
        ori 3, 3, s_119@l
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, s_113@h
        ori 3, 3, s_113@l
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, s_120@h
        ori 3, 3, s_120@l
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
        lis 3, s_121@h
        ori 3, 3, s_121@l
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, s_113@h
        ori 3, 3, s_113@l
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, s_122@h
        ori 3, 3, s_122@l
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
        lis 3, s_123@h
        ori 3, 3, s_123@l
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, s_113@h
        ori 3, 3, s_113@l
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, s_124@h
        ori 3, 3, s_124@l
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
        lis 3, s_125@h
        ori 3, 3, s_125@l
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, s_113@h
        ori 3, 3, s_113@l
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, s_126@h
        ori 3, 3, s_126@l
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
        lis 3, s_72@h
        ori 3, 3, s_72@l
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, s_113@h
        ori 3, 3, s_113@l
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, s_127@h
        ori 3, 3, s_127@l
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
        lis 3, b_SLOTS@h
        ori 3, 3, b_SLOTS@l
        addi 1, 1, -4
        stw 3, 0(1)
        lis 3, 0x4
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_tm_start
        addi 1, 1, 8
        lis 3, s_128@h
        ori 3, 3, s_128@l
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
        lis 3, s_129@h
        ori 3, 3, s_129@l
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
        lis 3, s_130@h
        ori 3, 3, s_130@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_say
        addi 1, 1, 4
        lis 3, s_131@h
        ori 3, 3, s_131@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_puts
        addi 1, 1, 4
        lis 9, g_TM_BYTES@h
        ori 9, 9, g_TM_BYTES@l
        lwz 3, 0(9)
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_putn
        addi 1, 1, 4
        lis 3, s_132@h
        ori 3, 3, s_132@l
        addi 1, 1, -4
        stw 3, 0(1)
        bl f_say
        addi 1, 1, 4
        bl f_selftest
L333:
        lis 3, s_133@h
        ori 3, 3, s_133@l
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
        b L335
        b L334
L335:
        b L333
L334:
        lis 3, s_134@h
        ori 3, 3, s_134@l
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
