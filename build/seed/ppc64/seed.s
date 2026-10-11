# Seed.asmo for PowerPC64 (POWER)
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
        addi 1, 1, -16
        mflr 9
        std 9, 8(1)
        std 31, 0(1)
        mr 31, 1
        li 3, 2
        lis 9, g_OWNER@h
        ori 9, 9, g_OWNER@l
        std 3, 0(9)
        bl f_main
        b halted
f___putc:
        addi 1, 1, -16
        mflr 9
        std 9, 8(1)
        std 31, 0(1)
        mr 31, 1
        li 3, 88
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, 16(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 56
        ld 4, 0(1)
        addi 1, 1, 8
        sld 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        ld 6, 0(1)
        ld 5, 8(1)
        ld 4, 16(1)
        ld 3, 24(1)
        addi 1, 1, 32
        sc 1
        std 4, 0x80(0)
        std 5, 0x88(0)
        std 6, 0x90(0)
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
f___getc:
        addi 1, 1, -16
        mflr 9
        std 9, 8(1)
        std 31, 0(1)
        mr 31, 1
        addi 1, 1, -24
        lis 9, g_KEYS@h
        ori 9, 9, g_KEYS@l
        ld 3, 0(9)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L1
        li 3, 84
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        addi 1, 1, -8
        std 3, 0(1)
        ld 6, 0(1)
        ld 5, 8(1)
        ld 4, 16(1)
        ld 3, 24(1)
        addi 1, 1, 32
        sc 1
        std 4, 0x80(0)
        std 5, 0x88(0)
        std 6, 0x90(0)
        li 3, 128
        ld 3, 0(3)
        lis 9, g_KEYS@h
        ori 9, 9, g_KEYS@l
        std 3, 0(9)
        li 3, 0
        std 3, -16(31)
        li 3, 16
        std 3, -24(31)
L3:
        ld 3, -16(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -24(31)
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 0, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L5
        lis 3, b_KEYBUF@h
        ori 3, 3, b_KEYBUF@l
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -16(31)
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 136
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -16(31)
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        lbz 3, 0(3)
        ld 4, 0(1)
        addi 1, 1, 8
        stb 3, 0(4)
L4:
        ld 3, -16(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        std 3, -16(31)
        b L3
L5:
        lis 3, b_KEYBUF@h
        ori 3, 3, b_KEYBUF@l
        lis 9, g_KEY_AT@h
        ori 9, 9, g_KEY_AT@l
        std 3, 0(9)
        lis 9, g_KEYS@h
        ori 9, 9, g_KEYS@l
        ld 3, 0(9)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L6
        li 3, -1
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
L6:
L1:
        lis 9, g_KEY_AT@h
        ori 9, 9, g_KEY_AT@l
        ld 3, 0(9)
        lbz 3, 0(3)
        std 3, -8(31)
        lis 9, g_KEY_AT@h
        ori 9, 9, g_KEY_AT@l
        ld 3, 0(9)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        lis 9, g_KEY_AT@h
        ori 9, 9, g_KEY_AT@l
        std 3, 0(9)
        lis 9, g_KEYS@h
        ori 9, 9, g_KEYS@l
        ld 3, 0(9)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        subf 3, 3, 4
        lis 9, g_KEYS@h
        ori 9, 9, g_KEYS@l
        std 3, 0(9)
        ld 3, -8(31)
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
f_tm_puts:
        addi 1, 1, -16
        mflr 9
        std 9, 8(1)
        std 31, 0(1)
        mr 31, 1
L8:
        ld 3, 16(31)
        lbz 3, 0(3)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 4, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L9
        ld 3, 16(31)
        lbz 3, 0(3)
        addi 1, 1, -8
        std 3, 0(1)
        bl f___putc
        addi 1, 1, 8
        ld 3, 16(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        std 3, 16(31)
        b L8
L9:
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
f_tm_putn:
        addi 1, 1, -16
        mflr 9
        std 9, 8(1)
        std 31, 0(1)
        mr 31, 1
        ld 3, 16(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 10
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 4, 0, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L10
        ld 3, 16(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 10
        ld 4, 0(1)
        addi 1, 1, 8
        divd 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_putn
        addi 1, 1, 8
L10:
        li 3, 48
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, 16(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 10
        ld 4, 0(1)
        addi 1, 1, 8
        divd 10, 4, 3
        mulld 10, 10, 3
        subf 3, 10, 4
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        bl f___putc
        addi 1, 1, 8
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
f_tm_nl:
        addi 1, 1, -16
        mflr 9
        std 9, 8(1)
        std 31, 0(1)
        mr 31, 1
        li 3, 13
        addi 1, 1, -8
        std 3, 0(1)
        bl f___putc
        addi 1, 1, 8
        li 3, 10
        addi 1, 1, -8
        std 3, 0(1)
        bl f___putc
        addi 1, 1, 8
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
f_tm_head:
        addi 1, 1, -16
        mflr 9
        std 9, 8(1)
        std 31, 0(1)
        mr 31, 1
        li 3, 48
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
f_tm_seal:
        addi 1, 1, -16
        mflr 9
        std 9, 8(1)
        std 31, 0(1)
        mr 31, 1
        ld 3, 16(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 8
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        ld 3, 0(3)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, 16(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 16
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        ld 3, 0(3)
        ld 4, 0(1)
        addi 1, 1, 8
        xor 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, 16(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 24
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        ld 3, 0(3)
        ld 4, 0(1)
        addi 1, 1, 8
        xor 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, 16(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 32
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        ld 3, 0(3)
        ld 4, 0(1)
        addi 1, 1, 8
        xor 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 23374
        ld 4, 0(1)
        addi 1, 1, 8
        xor 3, 4, 3
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
f_tm_write:
        addi 1, 1, -16
        mflr 9
        std 9, 8(1)
        std 31, 0(1)
        mr 31, 1
        ld 3, 48(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 23374
        ld 4, 0(1)
        addi 1, 1, 8
        std 3, 0(4)
        ld 3, 48(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 8
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, 40(31)
        ld 4, 0(1)
        addi 1, 1, 8
        std 3, 0(4)
        ld 3, 48(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 16
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, 32(31)
        ld 4, 0(1)
        addi 1, 1, 8
        std 3, 0(4)
        ld 3, 48(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 24
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, 24(31)
        ld 4, 0(1)
        addi 1, 1, 8
        std 3, 0(4)
        ld 3, 48(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 32
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, 16(31)
        ld 4, 0(1)
        addi 1, 1, 8
        std 3, 0(4)
        ld 3, 48(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 40
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, 48(31)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_seal
        addi 1, 1, 8
        ld 4, 0(1)
        addi 1, 1, 8
        std 3, 0(4)
        ld 3, 48(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, 40(31)
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 16
        ld 4, 0(1)
        addi 1, 1, 8
        subf 3, 3, 4
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, 40(31)
        ld 4, 0(1)
        addi 1, 1, 8
        std 3, 0(4)
        ld 3, 48(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, 40(31)
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 8
        ld 4, 0(1)
        addi 1, 1, 8
        subf 3, 3, 4
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 23886
        ld 4, 0(1)
        addi 1, 1, 8
        std 3, 0(4)
        ld 3, 48(31)
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
f_tm_fill:
        addi 1, 1, -16
        mflr 9
        std 9, 8(1)
        std 31, 0(1)
        mr 31, 1
        addi 1, 1, -16
        li 3, 0
        std 3, -8(31)
        ld 3, 24(31)
        std 3, -16(31)
L12:
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -16(31)
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 0, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L14
        ld 3, 32(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -8(31)
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, 16(31)
        ld 4, 0(1)
        addi 1, 1, 8
        stb 3, 0(4)
L13:
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        std 3, -8(31)
        b L12
L14:
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
f_tm_start:
        addi 1, 1, -16
        mflr 9
        std 9, 8(1)
        std 31, 0(1)
        mr 31, 1
        ld 3, 24(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 15
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        li 3, -16
        ld 4, 0(1)
        addi 1, 1, 8
        and 3, 4, 3
        lis 9, g_TM_FROM@h
        ori 9, 9, g_TM_FROM@l
        std 3, 0(9)
        ld 3, 16(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 16
        ld 4, 0(1)
        addi 1, 1, 8
        subf 3, 3, 4
        addi 1, 1, -8
        std 3, 0(1)
        li 3, -16
        ld 4, 0(1)
        addi 1, 1, 8
        and 3, 4, 3
        lis 9, g_TM_BYTES@h
        ori 9, 9, g_TM_BYTES@l
        std 3, 0(9)
        li 3, 0
        lis 9, g_TM_FAULTS@h
        ori 9, 9, g_TM_FAULTS@l
        std 3, 0(9)
        lis 9, g_TM_BYTES@h
        ori 9, 9, g_TM_BYTES@l
        ld 3, 0(9)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 256
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 0, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L15
        li 3, 0
        lis 9, g_TM_BYTES@h
        ori 9, 9, g_TM_BYTES@l
        std 3, 0(9)
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
L15:
        lis 9, g_TM_FROM@h
        ori 9, 9, g_TM_FROM@l
        ld 3, 0(9)
        addi 1, 1, -8
        std 3, 0(1)
        lis 9, g_TM_BYTES@h
        ori 9, 9, g_TM_BYTES@l
        ld 3, 0(9)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 229
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_fill
        addi 1, 1, 24
        lis 9, g_TM_FROM@h
        ori 9, 9, g_TM_FROM@l
        ld 3, 0(9)
        addi 1, 1, -8
        std 3, 0(1)
        lis 9, g_TM_BYTES@h
        ori 9, 9, g_TM_BYTES@l
        ld 3, 0(9)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_write
        addi 1, 1, 40
        lis 9, g_TM_BYTES@h
        ori 9, 9, g_TM_BYTES@l
        ld 3, 0(9)
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
f_tm_inside:
        addi 1, 1, -16
        mflr 9
        std 9, 8(1)
        std 31, 0(1)
        mr 31, 1
        ld 3, 16(31)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_head
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
f_tm_holds:
        addi 1, 1, -16
        mflr 9
        std 9, 8(1)
        std 31, 0(1)
        mr 31, 1
        ld 3, 16(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 8
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        ld 3, 0(3)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_head
        ld 4, 0(1)
        addi 1, 1, 8
        subf 3, 3, 4
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 16
        ld 4, 0(1)
        addi 1, 1, 8
        subf 3, 3, 4
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
f_tm_sound:
        addi 1, 1, -16
        mflr 9
        std 9, 8(1)
        std 31, 0(1)
        mr 31, 1
        addi 1, 1, -8
        ld 3, 16(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 8
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        ld 3, 0(3)
        std 3, -8(31)
        ld 3, 16(31)
        ld 3, 0(3)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 23374
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 4, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        beq . + 8
        b L19
        ld 3, 16(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 40
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        ld 3, 0(3)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, 16(31)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_seal
        addi 1, 1, 8
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 4, 2, . + 8
        li 3, 0
L19:
        cmpdi 3, 0
        bne . + 8
        b L17
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
L17:
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_head
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 16
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 0, . + 8
        li 3, 0
        cmpdi 3, 0
        beq . + 8
        b L22
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        lis 9, g_TM_BYTES@h
        ori 9, 9, g_TM_BYTES@l
        ld 3, 0(9)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, 16(31)
        addi 1, 1, -8
        std 3, 0(1)
        lis 9, g_TM_FROM@h
        ori 9, 9, g_TM_FROM@l
        ld 3, 0(9)
        ld 4, 0(1)
        addi 1, 1, 8
        subf 3, 3, 4
        ld 4, 0(1)
        addi 1, 1, 8
        subf 3, 3, 4
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 1, . + 8
        li 3, 0
L22:
        cmpdi 3, 0
        bne . + 8
        b L20
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
L20:
        ld 3, 16(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -8(31)
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 16
        ld 4, 0(1)
        addi 1, 1, 8
        subf 3, 3, 4
        ld 3, 0(3)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -8(31)
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L23
        ld 3, 16(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -8(31)
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 8
        ld 4, 0(1)
        addi 1, 1, 8
        subf 3, 3, 4
        ld 3, 0(3)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 23886
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
L23:
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
f_tm_next:
        addi 1, 1, -16
        mflr 9
        std 9, 8(1)
        std 31, 0(1)
        mr 31, 1
        ld 3, 16(31)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_sound
        addi 1, 1, 8
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L26
        ld 3, 16(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 40
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        ld 3, 0(3)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, 16(31)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_seal
        addi 1, 1, 8
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 4, 2, . + 8
        li 3, 0
L26:
        cmpdi 3, 0
        bne . + 8
        b L24
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
L24:
        ld 3, 16(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, 16(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 8
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        ld 3, 0(3)
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        std 3, 16(31)
        ld 3, 16(31)
        addi 1, 1, -8
        std 3, 0(1)
        lis 9, g_TM_FROM@h
        ori 9, 9, g_TM_FROM@l
        ld 3, 0(9)
        ld 4, 0(1)
        addi 1, 1, 8
        subf 3, 3, 4
        addi 1, 1, -8
        std 3, 0(1)
        lis 9, g_TM_BYTES@h
        ori 9, 9, g_TM_BYTES@l
        ld 3, 0(9)
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 4, 0, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L27
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
L27:
        ld 3, 16(31)
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
f_tm_find:
        addi 1, 1, -16
        mflr 9
        std 9, 8(1)
        std 31, 0(1)
        mr 31, 1
        addi 1, 1, -8
        lis 9, g_TM_BYTES@h
        ori 9, 9, g_TM_BYTES@l
        ld 3, 0(9)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L29
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
L29:
        lis 9, g_TM_FROM@h
        ori 9, 9, g_TM_FROM@l
        ld 3, 0(9)
        std 3, -8(31)
L31:
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 4, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L32
        ld 3, 16(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -8(31)
        ld 4, 0(1)
        addi 1, 1, 8
        subf 3, 3, 4
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 4, 0, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L35
        ld 3, 16(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -8(31)
        ld 4, 0(1)
        addi 1, 1, 8
        subf 3, 3, 4
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 8
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        ld 3, 0(3)
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 0, . + 8
        li 3, 0
L35:
        cmpdi 3, 0
        bne . + 8
        b L33
        ld 3, -8(31)
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
L33:
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_next
        addi 1, 1, 8
        std 3, -8(31)
        b L31
L32:
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
f_tm_free:
        addi 1, 1, -16
        mflr 9
        std 9, 8(1)
        std 31, 0(1)
        mr 31, 1
        addi 1, 1, -16
        li 3, 0
        std 3, -8(31)
        lis 9, g_TM_FROM@h
        ori 9, 9, g_TM_FROM@l
        ld 3, 0(9)
        std 3, -16(31)
L36:
        ld 3, -16(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 4, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L38
        lis 9, g_TM_BYTES@h
        ori 9, 9, g_TM_BYTES@l
        ld 3, 0(9)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 4, 2, . + 8
        li 3, 0
L38:
        cmpdi 3, 0
        bne . + 8
        b L37
        ld 3, -16(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 16
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        ld 3, 0(3)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L39
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -16(31)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_holds
        addi 1, 1, 8
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        std 3, -8(31)
L39:
        ld 3, -16(31)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_next
        addi 1, 1, 8
        std 3, -16(31)
        b L36
L37:
        ld 3, -8(31)
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
f_tm_largest:
        addi 1, 1, -16
        mflr 9
        std 9, 8(1)
        std 31, 0(1)
        mr 31, 1
        addi 1, 1, -16
        li 3, 0
        std 3, -8(31)
        lis 9, g_TM_FROM@h
        ori 9, 9, g_TM_FROM@l
        ld 3, 0(9)
        std 3, -16(31)
L41:
        ld 3, -16(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 4, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L43
        lis 9, g_TM_BYTES@h
        ori 9, 9, g_TM_BYTES@l
        ld 3, 0(9)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 4, 2, . + 8
        li 3, 0
L43:
        cmpdi 3, 0
        bne . + 8
        b L42
        ld 3, -16(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 16
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        ld 3, 0(3)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L46
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        beq . + 8
        b L47
        ld 3, -16(31)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_holds
        addi 1, 1, 8
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_holds
        addi 1, 1, 8
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 1, . + 8
        li 3, 0
L47:
L46:
        cmpdi 3, 0
        bne . + 8
        b L44
        ld 3, -16(31)
        std 3, -8(31)
L44:
        ld 3, -16(31)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_next
        addi 1, 1, 8
        std 3, -16(31)
        b L41
L42:
        ld 3, -8(31)
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
f_tm_may:
        addi 1, 1, -16
        mflr 9
        std 9, 8(1)
        std 31, 0(1)
        mr 31, 1
        addi 1, 1, -8
        bl f_tm_free
        std 3, -8(31)
        ld 3, 16(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L48
        ld 3, -8(31)
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
L48:
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 4096
        ld 4, 0(1)
        addi 1, 1, 8
        subf 3, 3, 4
        std 3, -8(31)
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 0, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L50
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
L50:
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 4
        ld 4, 0(1)
        addi 1, 1, 8
        divd 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 3
        ld 4, 0(1)
        addi 1, 1, 8
        mulld 3, 4, 3
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
f_tm_give:
        addi 1, 1, -16
        mflr 9
        std 9, 8(1)
        std 31, 0(1)
        mr 31, 1
        addi 1, 1, -64
        lis 9, g_TM_BYTES@h
        ori 9, 9, g_TM_BYTES@l
        ld 3, 0(9)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        beq . + 8
        b L54
        ld 3, 40(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 0, . + 8
        li 3, 0
        cmpdi 3, 0
        beq . + 8
        b L54
        ld 3, 48(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 0, . + 8
        li 3, 0
        cmpdi 3, 0
        beq . + 8
        b L54
        ld 3, 40(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, 48(31)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_may
        addi 1, 1, 8
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 1, . + 8
        li 3, 0
L54:
        cmpdi 3, 0
        bne . + 8
        b L52
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
L52:
        bl f_tm_head
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, 40(31)
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 16
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 15
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        li 3, -16
        ld 4, 0(1)
        addi 1, 1, 8
        and 3, 4, 3
        std 3, -8(31)
        lis 9, g_TM_FROM@h
        ori 9, 9, g_TM_FROM@l
        ld 3, 0(9)
        std 3, -16(31)
L55:
        ld 3, -16(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 4, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L56
        ld 3, -16(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 16
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        ld 3, 0(3)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L59
        ld 3, -16(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 8
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        ld 3, 0(3)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -8(31)
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 4, 0, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L59
        ld 3, 16(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        beq . + 8
        b L60
        ld 3, -16(31)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_inside
        addi 1, 1, 8
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, 16(31)
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
L60:
L59:
        cmpdi 3, 0
        bne . + 8
        b L57
        b L56
L57:
        ld 3, -16(31)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_next
        addi 1, 1, 8
        std 3, -16(31)
        b L55
L56:
        ld 3, -16(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L61
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
L61:
        ld 3, -16(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 8
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        ld 3, 0(3)
        std 3, -24(31)
        ld 3, -24(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -8(31)
        ld 4, 0(1)
        addi 1, 1, 8
        subf 3, 3, 4
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_head
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 16
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 16
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 0, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L63
        ld 3, -24(31)
        std 3, -8(31)
L63:
        ld 3, -16(31)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_inside
        addi 1, 1, 8
        std 3, -32(31)
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_head
        ld 4, 0(1)
        addi 1, 1, 8
        subf 3, 3, 4
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 16
        ld 4, 0(1)
        addi 1, 1, 8
        subf 3, 3, 4
        std 3, -40(31)
        li 3, 0
        std 3, -48(31)
        li 3, 0
        std 3, -56(31)
        ld 3, -40(31)
        std 3, -64(31)
L65:
        ld 3, -56(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -64(31)
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 0, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L67
        ld 3, -32(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -56(31)
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        lbz 3, 0(3)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 229
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 4, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L68
        li 3, 1
        std 3, -48(31)
L68:
L66:
        ld 3, -56(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        std 3, -56(31)
        b L65
L67:
        ld 3, -48(31)
        cmpdi 3, 0
        bne . + 8
        b L70
        lis 9, g_TM_FAULTS@h
        ori 9, 9, g_TM_FAULTS@l
        ld 3, 0(9)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        lis 9, g_TM_FAULTS@h
        ori 9, 9, g_TM_FAULTS@l
        std 3, 0(9)
        lis 3, s_1@h
        ori 3, 3, s_1@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_puts
        addi 1, 1, 8
        bl f_tm_nl
L70:
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -24(31)
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 0, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L72
        ld 3, -16(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -8(31)
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -24(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -8(31)
        ld 4, 0(1)
        addi 1, 1, 8
        subf 3, 3, 4
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_write
        addi 1, 1, 40
L72:
        ld 3, -16(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, 48(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, 32(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, 24(31)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_write
        addi 1, 1, 40
        ld 3, -32(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_head
        ld 4, 0(1)
        addi 1, 1, 8
        subf 3, 3, 4
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 16
        ld 4, 0(1)
        addi 1, 1, 8
        subf 3, 3, 4
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_fill
        addi 1, 1, 24
        ld 3, -32(31)
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
f_tm_take:
        addi 1, 1, -16
        mflr 9
        std 9, 8(1)
        std 31, 0(1)
        mr 31, 1
        addi 1, 1, -40
        ld 3, 16(31)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_find
        addi 1, 1, 8
        std 3, -8(31)
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        beq . + 8
        b L76
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_inside
        addi 1, 1, 8
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, 16(31)
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 4, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        beq . + 8
        b L76
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 16
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        ld 3, 0(3)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
L76:
        cmpdi 3, 0
        bne . + 8
        b L74
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
L74:
        ld 3, -8(31)
        std 3, -16(31)
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 8
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        ld 3, 0(3)
        std 3, -24(31)
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -24(31)
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        std 3, -32(31)
        ld 3, -32(31)
        addi 1, 1, -8
        std 3, 0(1)
        lis 9, g_TM_FROM@h
        ori 9, 9, g_TM_FROM@l
        ld 3, 0(9)
        ld 4, 0(1)
        addi 1, 1, 8
        subf 3, 3, 4
        addi 1, 1, -8
        std 3, 0(1)
        lis 9, g_TM_BYTES@h
        ori 9, 9, g_TM_BYTES@l
        ld 3, 0(9)
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 0, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L79
        ld 3, -32(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 16
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        ld 3, 0(3)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L79
        ld 3, -32(31)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_sound
        addi 1, 1, 8
L79:
        cmpdi 3, 0
        bne . + 8
        b L77
        ld 3, -24(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -32(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 8
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        ld 3, 0(3)
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        std 3, -24(31)
L77:
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        lis 9, g_TM_FROM@h
        ori 9, 9, g_TM_FROM@l
        ld 3, 0(9)
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 4, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L82
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 8
        ld 4, 0(1)
        addi 1, 1, 8
        subf 3, 3, 4
        ld 3, 0(3)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 23886
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
L82:
        cmpdi 3, 0
        bne . + 8
        b L80
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 16
        ld 4, 0(1)
        addi 1, 1, 8
        subf 3, 3, 4
        ld 3, 0(3)
        ld 4, 0(1)
        addi 1, 1, 8
        subf 3, 3, 4
        std 3, -40(31)
        ld 3, -40(31)
        addi 1, 1, -8
        std 3, 0(1)
        lis 9, g_TM_FROM@h
        ori 9, 9, g_TM_FROM@l
        ld 3, 0(9)
        ld 4, 0(1)
        addi 1, 1, 8
        subf 3, 3, 4
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 4, 0, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L85
        ld 3, -40(31)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_sound
        addi 1, 1, 8
        cmpdi 3, 0
        bne . + 8
        b L85
        ld 3, -40(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 16
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        ld 3, 0(3)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
L85:
        cmpdi 3, 0
        bne . + 8
        b L83
        ld 3, -40(31)
        std 3, -16(31)
        ld 3, -24(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -40(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 8
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        ld 3, 0(3)
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        std 3, -24(31)
L83:
L80:
        ld 3, -16(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -24(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 229
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_fill
        addi 1, 1, 24
        ld 3, -16(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -24(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_write
        addi 1, 1, 40
        li 3, 1
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
f_tm_hand:
        addi 1, 1, -16
        mflr 9
        std 9, 8(1)
        std 31, 0(1)
        mr 31, 1
        addi 1, 1, -8
        ld 3, 24(31)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_find
        addi 1, 1, 8
        std 3, -8(31)
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        beq . + 8
        b L88
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_inside
        addi 1, 1, 8
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, 24(31)
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 4, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        beq . + 8
        b L88
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 16
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        ld 3, 0(3)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        beq . + 8
        b L88
        ld 3, 16(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 0, . + 8
        li 3, 0
L88:
        cmpdi 3, 0
        bne . + 8
        b L86
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
L86:
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 16
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, 16(31)
        ld 4, 0(1)
        addi 1, 1, 8
        std 3, 0(4)
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 40
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_seal
        addi 1, 1, 8
        ld 4, 0(1)
        addi 1, 1, 8
        std 3, 0(4)
        li 3, 1
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
f_tm_lock:
        addi 1, 1, -16
        mflr 9
        std 9, 8(1)
        std 31, 0(1)
        mr 31, 1
        addi 1, 1, -8
        ld 3, 16(31)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_find
        addi 1, 1, 8
        std 3, -8(31)
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        beq . + 8
        b L91
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_inside
        addi 1, 1, 8
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, 16(31)
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 4, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        beq . + 8
        b L91
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 24
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        ld 3, 0(3)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 4, 2, . + 8
        li 3, 0
L91:
        cmpdi 3, 0
        bne . + 8
        b L89
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
L89:
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 24
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 3
        ld 4, 0(1)
        addi 1, 1, 8
        std 3, 0(4)
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 40
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_seal
        addi 1, 1, 8
        ld 4, 0(1)
        addi 1, 1, 8
        std 3, 0(4)
        li 3, 1
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
f_tm_whose:
        addi 1, 1, -16
        mflr 9
        std 9, 8(1)
        std 31, 0(1)
        mr 31, 1
        addi 1, 1, -8
        ld 3, 16(31)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_find
        addi 1, 1, 8
        std 3, -8(31)
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L92
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
L92:
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 16
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        ld 3, 0(3)
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
f_tm_off:
        addi 1, 1, -16
        mflr 9
        std 9, 8(1)
        std 31, 0(1)
        mr 31, 1
        addi 1, 1, -24
        li 3, 0
        std 3, -8(31)
        li 3, 1
        std 3, -16(31)
L94:
        ld 3, -16(31)
        cmpdi 3, 0
        bne . + 8
        b L96
        lis 9, g_TM_BYTES@h
        ori 9, 9, g_TM_BYTES@l
        ld 3, 0(9)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 4, 2, . + 8
        li 3, 0
L96:
        cmpdi 3, 0
        bne . + 8
        b L95
        li 3, 0
        std 3, -16(31)
        lis 9, g_TM_FROM@h
        ori 9, 9, g_TM_FROM@l
        ld 3, 0(9)
        std 3, -24(31)
L97:
        ld 3, -24(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 4, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L98
        ld 3, -24(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 16
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        ld 3, 0(3)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, 24(31)
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L101
        ld 3, 16(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        beq . + 8
        b L102
        ld 3, -24(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 32
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        ld 3, 0(3)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, 16(31)
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
L102:
L101:
        cmpdi 3, 0
        bne . + 8
        b L99
        ld 3, -24(31)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_inside
        addi 1, 1, 8
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_take
        addi 1, 1, 8
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        std 3, -8(31)
        li 3, 1
        std 3, -16(31)
        b L98
L99:
        ld 3, -24(31)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_next
        addi 1, 1, 8
        std 3, -24(31)
        b L97
L98:
        b L94
L95:
        ld 3, -8(31)
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
f_tm_leave:
        addi 1, 1, -16
        mflr 9
        std 9, 8(1)
        std 31, 0(1)
        mr 31, 1
        ld 3, 16(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 2
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 0, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L103
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
L103:
        ld 3, 16(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_off
        addi 1, 1, 16
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
f_tm_end_call:
        addi 1, 1, -16
        mflr 9
        std 9, 8(1)
        std 31, 0(1)
        mr 31, 1
        ld 3, 16(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 2
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 0, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L105
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
L105:
        ld 3, 16(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_off
        addi 1, 1, 16
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
f_tm_list:
        addi 1, 1, -16
        mflr 9
        std 9, 8(1)
        std 31, 0(1)
        mr 31, 1
        addi 1, 1, -16
        lis 9, g_TM_BYTES@h
        ori 9, 9, g_TM_BYTES@l
        ld 3, 0(9)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L107
        lis 3, s_2@h
        ori 3, 3, s_2@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_puts
        addi 1, 1, 8
        bl f_tm_nl
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
L107:
        lis 9, g_TM_FROM@h
        ori 9, 9, g_TM_FROM@l
        ld 3, 0(9)
        std 3, -8(31)
L109:
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 4, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L110
        lis 3, s_3@h
        ori 3, 3, s_3@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_puts
        addi 1, 1, 8
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        lis 9, g_TM_FROM@h
        ori 9, 9, g_TM_FROM@l
        ld 3, 0(9)
        ld 4, 0(1)
        addi 1, 1, 8
        subf 3, 3, 4
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_putn
        addi 1, 1, 8
        lis 3, s_4@h
        ori 3, 3, s_4@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_puts
        addi 1, 1, 8
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 8
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        ld 3, 0(3)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_putn
        addi 1, 1, 8
        lis 3, s_5@h
        ori 3, 3, s_5@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_puts
        addi 1, 1, 8
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 16
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        ld 3, 0(3)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L111
        lis 3, s_6@h
        ori 3, 3, s_6@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_puts
        addi 1, 1, 8
        b L112
L111:
        lis 3, s_7@h
        ori 3, 3, s_7@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_puts
        addi 1, 1, 8
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 16
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        ld 3, 0(3)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_putn
        addi 1, 1, 8
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 24
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        ld 3, 0(3)
        std 3, -16(31)
        ld 3, -16(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L113
        lis 3, s_8@h
        ori 3, 3, s_8@l
        b L114
L113:
        ld 3, -16(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 2
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L115
        lis 3, s_9@h
        ori 3, 3, s_9@l
        b L116
L115:
        ld 3, -16(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 3
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L117
        lis 3, s_10@h
        ori 3, 3, s_10@l
        b L118
L117:
        lis 3, s_11@h
        ori 3, 3, s_11@l
L118:
L116:
L114:
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_puts
        addi 1, 1, 8
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 32
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        ld 3, 0(3)
        std 3, -16(31)
        ld 3, -16(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L119
        lis 3, s_12@h
        ori 3, 3, s_12@l
        b L120
L119:
        ld 3, -16(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 2
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L121
        lis 3, s_13@h
        ori 3, 3, s_13@l
        b L122
L121:
        ld 3, -16(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 3
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L123
        lis 3, s_14@h
        ori 3, 3, s_14@l
        b L124
L123:
        ld 3, -16(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 4
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L125
        lis 3, s_15@h
        ori 3, 3, s_15@l
        b L126
L125:
        lis 3, s_16@h
        ori 3, 3, s_16@l
L126:
L124:
L122:
L120:
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_puts
        addi 1, 1, 8
L112:
        bl f_tm_nl
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_next
        addi 1, 1, 8
        std 3, -8(31)
        b L109
L110:
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
f_tm_check:
        addi 1, 1, -16
        mflr 9
        std 9, 8(1)
        std 31, 0(1)
        mr 31, 1
        addi 1, 1, -64
        li 3, 0
        std 3, -8(31)
        li 3, 0
        std 3, -16(31)
        lis 9, g_TM_FROM@h
        ori 9, 9, g_TM_FROM@l
        ld 3, 0(9)
        std 3, -24(31)
L127:
        ld 3, -24(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 4, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L129
        lis 9, g_TM_BYTES@h
        ori 9, 9, g_TM_BYTES@l
        ld 3, 0(9)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 4, 2, . + 8
        li 3, 0
L129:
        cmpdi 3, 0
        bne . + 8
        b L128
        ld 3, -24(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 8
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        ld 3, 0(3)
        std 3, -32(31)
        ld 3, -24(31)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_sound
        addi 1, 1, 8
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L130
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        std 3, -8(31)
        lis 3, s_17@h
        ori 3, 3, s_17@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_puts
        addi 1, 1, 8
        ld 3, -24(31)
        addi 1, 1, -8
        std 3, 0(1)
        lis 9, g_TM_FROM@h
        ori 9, 9, g_TM_FROM@l
        ld 3, 0(9)
        ld 4, 0(1)
        addi 1, 1, 8
        subf 3, 3, 4
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_putn
        addi 1, 1, 8
        ld 3, -24(31)
        ld 3, 0(3)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 23374
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 4, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        beq . + 8
        b L134
        ld 3, -24(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 40
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        ld 3, 0(3)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -24(31)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_seal
        addi 1, 1, 8
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 4, 2, . + 8
        li 3, 0
L134:
        cmpdi 3, 0
        bne . + 8
        b L132
        lis 3, s_18@h
        ori 3, 3, s_18@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_puts
        addi 1, 1, 8
        bl f_tm_nl
        ld 3, -8(31)
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
L132:
        lis 3, s_19@h
        ori 3, 3, s_19@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_puts
        addi 1, 1, 8
        ld 3, -24(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 16
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        ld 3, 0(3)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_putn
        addi 1, 1, 8
        lis 3, s_20@h
        ori 3, 3, s_20@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_puts
        addi 1, 1, 8
        bl f_tm_nl
        b L131
L130:
        ld 3, -24(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 16
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        ld 3, 0(3)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L135
        ld 3, -24(31)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_inside
        addi 1, 1, 8
        std 3, -40(31)
        ld 3, -24(31)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_holds
        addi 1, 1, 8
        std 3, -48(31)
        li 3, 0
        std 3, -56(31)
        ld 3, -48(31)
        std 3, -64(31)
L137:
        ld 3, -56(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -64(31)
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 0, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L139
        ld 3, -40(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -56(31)
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        lbz 3, 0(3)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 229
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 4, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L140
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        std 3, -8(31)
        lis 3, s_21@h
        ori 3, 3, s_21@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_puts
        addi 1, 1, 8
        ld 3, -40(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -56(31)
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        lis 9, g_TM_FROM@h
        ori 9, 9, g_TM_FROM@l
        ld 3, 0(9)
        ld 4, 0(1)
        addi 1, 1, 8
        subf 3, 3, 4
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_putn
        addi 1, 1, 8
        lis 3, s_22@h
        ori 3, 3, s_22@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_puts
        addi 1, 1, 8
        bl f_tm_nl
        b L139
L140:
L138:
        ld 3, -56(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        std 3, -56(31)
        b L137
L139:
L135:
L131:
        ld 3, -16(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -32(31)
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        std 3, -16(31)
        ld 3, -24(31)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_next
        addi 1, 1, 8
        std 3, -24(31)
        b L127
L128:
        ld 3, -16(31)
        addi 1, 1, -8
        std 3, 0(1)
        lis 9, g_TM_BYTES@h
        ori 9, 9, g_TM_BYTES@l
        ld 3, 0(9)
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 4, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L142
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        std 3, -8(31)
        lis 3, s_23@h
        ori 3, 3, s_23@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_puts
        addi 1, 1, 8
        bl f_tm_nl
L142:
        ld 3, -8(31)
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
f_puts:
        addi 1, 1, -16
        mflr 9
        std 9, 8(1)
        std 31, 0(1)
        mr 31, 1
L144:
        ld 3, 16(31)
        lbz 3, 0(3)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 4, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L145
        ld 3, 16(31)
        lbz 3, 0(3)
        addi 1, 1, -8
        std 3, 0(1)
        bl f___putc
        addi 1, 1, 8
        ld 3, 16(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        std 3, 16(31)
        b L144
L145:
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
f_nl:
        addi 1, 1, -16
        mflr 9
        std 9, 8(1)
        std 31, 0(1)
        mr 31, 1
        li 3, 13
        addi 1, 1, -8
        std 3, 0(1)
        bl f___putc
        addi 1, 1, 8
        li 3, 10
        addi 1, 1, -8
        std 3, 0(1)
        bl f___putc
        addi 1, 1, 8
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
f_say:
        addi 1, 1, -16
        mflr 9
        std 9, 8(1)
        std 31, 0(1)
        mr 31, 1
        ld 3, 16(31)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_puts
        addi 1, 1, 8
        bl f_nl
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
f_putn:
        addi 1, 1, -16
        mflr 9
        std 9, 8(1)
        std 31, 0(1)
        mr 31, 1
        ld 3, 16(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 0, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L146
        li 3, 45
        addi 1, 1, -8
        std 3, 0(1)
        bl f___putc
        addi 1, 1, 8
        ld 3, 16(31)
        neg 3, 3
        std 3, 16(31)
L146:
        ld 3, 16(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 10
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 4, 0, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L148
        ld 3, 16(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 10
        ld 4, 0(1)
        addi 1, 1, 8
        divd 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        bl f_putn
        addi 1, 1, 8
L148:
        li 3, 48
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, 16(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 10
        ld 4, 0(1)
        addi 1, 1, 8
        divd 10, 4, 3
        mulld 10, 10, 3
        subf 3, 10, 4
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        bl f___putc
        addi 1, 1, 8
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
f_same:
        addi 1, 1, -16
        mflr 9
        std 9, 8(1)
        std 31, 0(1)
        mr 31, 1
L150:
        ld 3, 24(31)
        lbz 3, 0(3)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 4, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L152
        ld 3, 24(31)
        lbz 3, 0(3)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, 16(31)
        lbz 3, 0(3)
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
L152:
        cmpdi 3, 0
        bne . + 8
        b L151
        ld 3, 24(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        std 3, 24(31)
        ld 3, 16(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        std 3, 16(31)
        b L150
L151:
        ld 3, 24(31)
        lbz 3, 0(3)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, 16(31)
        lbz 3, 0(3)
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
f_length:
        addi 1, 1, -16
        mflr 9
        std 9, 8(1)
        std 31, 0(1)
        mr 31, 1
        addi 1, 1, -8
        li 3, 0
        std 3, -8(31)
L153:
        ld 3, 16(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -8(31)
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        lbz 3, 0(3)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 4, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L154
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        std 3, -8(31)
        b L153
L154:
        ld 3, -8(31)
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
f_pad:
        addi 1, 1, -16
        mflr 9
        std 9, 8(1)
        std 31, 0(1)
        mr 31, 1
        addi 1, 1, -16
        ld 3, 24(31)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_puts
        addi 1, 1, 8
        ld 3, 24(31)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_length
        addi 1, 1, 8
        std 3, -8(31)
        ld 3, 16(31)
        std 3, -16(31)
L155:
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -16(31)
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 0, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L157
        li 3, 32
        addi 1, 1, -8
        std 3, 0(1)
        bl f___putc
        addi 1, 1, 8
L156:
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        std 3, -8(31)
        b L155
L157:
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
f_put:
        addi 1, 1, -16
        mflr 9
        std 9, 8(1)
        std 31, 0(1)
        mr 31, 1
        addi 1, 1, -8
        lis 9, g_COUNT@h
        ori 9, 9, g_COUNT@l
        ld 3, 0(9)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 16
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 4, 0, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L158
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
L158:
        lis 3, b_CAB@h
        ori 3, 3, b_CAB@l
        addi 1, 1, -8
        std 3, 0(1)
        lis 9, g_COUNT@h
        ori 9, 9, g_COUNT@l
        ld 3, 0(9)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 5
        ld 4, 0(1)
        addi 1, 1, 8
        mulld 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 8
        ld 4, 0(1)
        addi 1, 1, 8
        mulld 3, 4, 3
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        std 3, -8(31)
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, 48(31)
        ld 4, 0(1)
        addi 1, 1, 8
        std 3, 0(4)
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 8
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, 40(31)
        ld 4, 0(1)
        addi 1, 1, 8
        std 3, 0(4)
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 16
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, 32(31)
        ld 4, 0(1)
        addi 1, 1, 8
        std 3, 0(4)
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 24
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, 24(31)
        ld 4, 0(1)
        addi 1, 1, 8
        std 3, 0(4)
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 32
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, 16(31)
        ld 4, 0(1)
        addi 1, 1, 8
        std 3, 0(4)
        lis 9, g_COUNT@h
        ori 9, 9, g_COUNT@l
        ld 3, 0(9)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        lis 9, g_COUNT@h
        ori 9, 9, g_COUNT@l
        std 3, 0(9)
        li 3, 1
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
f_find:
        addi 1, 1, -16
        mflr 9
        std 9, 8(1)
        std 31, 0(1)
        mr 31, 1
        addi 1, 1, -24
        li 3, 0
        std 3, -8(31)
        lis 9, g_COUNT@h
        ori 9, 9, g_COUNT@l
        ld 3, 0(9)
        std 3, -24(31)
L160:
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -24(31)
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 0, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L162
        lis 3, b_CAB@h
        ori 3, 3, b_CAB@l
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 5
        ld 4, 0(1)
        addi 1, 1, 8
        mulld 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 8
        ld 4, 0(1)
        addi 1, 1, 8
        mulld 3, 4, 3
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        std 3, -16(31)
        ld 3, -16(31)
        ld 3, 0(3)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, 16(31)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_same
        addi 1, 1, 16
        cmpdi 3, 0
        bne . + 8
        b L163
        ld 3, -16(31)
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
L163:
L161:
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        std 3, -8(31)
        b L160
L162:
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
f_run:
        addi 1, 1, -16
        mflr 9
        std 9, 8(1)
        std 31, 0(1)
        mr 31, 1
        addi 1, 1, -8
        ld 3, 24(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 32
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        ld 3, 0(3)
        std 3, -8(31)
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L165
        ld 3, 24(31)
        ld 3, 0(3)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_puts
        addi 1, 1, 8
        lis 3, s_24@h
        ori 3, 3, s_24@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_say
        addi 1, 1, 8
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
L165:
        ld 3, 16(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -8(31)
        mtctr 3
        bctrl
        addi 1, 1, 8
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
f_hello:
        addi 1, 1, -16
        mflr 9
        std 9, 8(1)
        std 31, 0(1)
        mr 31, 1
        lis 3, s_25@h
        ori 3, 3, s_25@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_puts
        addi 1, 1, 8
        lis 3, s_0@h
        ori 3, 3, s_0@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_puts
        addi 1, 1, 8
        lis 3, s_22@h
        ori 3, 3, s_22@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_say
        addi 1, 1, 8
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
f_primes:
        addi 1, 1, -16
        mflr 9
        std 9, 8(1)
        std 31, 0(1)
        mr 31, 1
        addi 1, 1, -32
        lis 3, s_26@h
        ori 3, 3, s_26@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_puts
        addi 1, 1, 8
        li 3, 2
        std 3, -8(31)
        li 3, 100
        std 3, -32(31)
L167:
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -32(31)
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 0, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L169
        li 3, 2
        std 3, -16(31)
        li 3, 1
        std 3, -24(31)
L170:
        ld 3, -16(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -16(31)
        ld 4, 0(1)
        addi 1, 1, 8
        mulld 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -8(31)
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 4, 1, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L171
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -16(31)
        ld 4, 0(1)
        addi 1, 1, 8
        divd 10, 4, 3
        mulld 10, 10, 3
        subf 3, 10, 4
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L172
        li 3, 0
        std 3, -24(31)
        b L171
L172:
        ld 3, -16(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        std 3, -16(31)
        b L170
L171:
        ld 3, -24(31)
        cmpdi 3, 0
        bne . + 8
        b L174
        li 3, 32
        addi 1, 1, -8
        std 3, 0(1)
        bl f___putc
        addi 1, 1, 8
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_putn
        addi 1, 1, 8
L174:
L168:
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        std 3, -8(31)
        b L167
L169:
        bl f_nl
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
f_fib:
        addi 1, 1, -16
        mflr 9
        std 9, 8(1)
        std 31, 0(1)
        mr 31, 1
        addi 1, 1, -40
        lis 3, s_27@h
        ori 3, 3, s_27@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_puts
        addi 1, 1, 8
        li 3, 0
        std 3, -8(31)
        li 3, 1
        std 3, -16(31)
        li 3, 0
        std 3, -24(31)
        li 3, 23
        std 3, -40(31)
L176:
        ld 3, -24(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -40(31)
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 0, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L178
        li 3, 32
        addi 1, 1, -8
        std 3, 0(1)
        bl f___putc
        addi 1, 1, 8
        ld 3, -16(31)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_putn
        addi 1, 1, 8
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -16(31)
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        std 3, -32(31)
        ld 3, -16(31)
        std 3, -8(31)
        ld 3, -32(31)
        std 3, -16(31)
L177:
        ld 3, -24(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        std 3, -24(31)
        b L176
L178:
        bl f_nl
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
f_total:
        addi 1, 1, -16
        mflr 9
        std 9, 8(1)
        std 31, 0(1)
        mr 31, 1
        addi 1, 1, -24
        li 3, 0
        std 3, -8(31)
        li 3, 1
        std 3, -16(31)
        li 3, 101
        std 3, -24(31)
L179:
        ld 3, -16(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -24(31)
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 0, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L181
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -16(31)
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        std 3, -8(31)
L180:
        ld 3, -16(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        std 3, -16(31)
        b L179
L181:
        lis 3, s_28@h
        ori 3, 3, s_28@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_puts
        addi 1, 1, 8
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_putn
        addi 1, 1, 8
        bl f_nl
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
f_move:
        addi 1, 1, -16
        mflr 9
        std 9, 8(1)
        std 31, 0(1)
        mr 31, 1
        ld 3, 40(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L182
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
L182:
        ld 3, 40(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        subf 3, 3, 4
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, 32(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, 16(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, 24(31)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_move
        addi 1, 1, 32
        lis 9, g_MOVES@h
        ori 9, 9, g_MOVES@l
        ld 3, 0(9)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        lis 9, g_MOVES@h
        ori 9, 9, g_MOVES@l
        std 3, 0(9)
        ld 3, 40(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        subf 3, 3, 4
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, 16(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, 24(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, 32(31)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_move
        addi 1, 1, 32
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
f_hanoi:
        addi 1, 1, -16
        mflr 9
        std 9, 8(1)
        std 31, 0(1)
        mr 31, 1
        li 3, 0
        lis 9, g_MOVES@h
        ori 9, 9, g_MOVES@l
        std 3, 0(9)
        li 3, 10
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 3
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 2
        addi 1, 1, -8
        std 3, 0(1)
        bl f_move
        addi 1, 1, 32
        lis 3, s_29@h
        ori 3, 3, s_29@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_puts
        addi 1, 1, 8
        lis 9, g_MOVES@h
        ori 9, 9, g_MOVES@l
        ld 3, 0(9)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_putn
        addi 1, 1, 8
        lis 3, s_30@h
        ori 3, 3, s_30@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_say
        addi 1, 1, 8
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
f_sort:
        addi 1, 1, -16
        mflr 9
        std 9, 8(1)
        std 31, 0(1)
        mr 31, 1
        addi 1, 1, -56
        ld 3, 16(31)
        lbz 3, 0(3)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L184
        lis 3, s_31@h
        ori 3, 3, s_31@l
        std 3, 16(31)
L184:
        ld 3, 16(31)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_length
        addi 1, 1, 8
        std 3, -8(31)
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 31
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 1, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L186
        li 3, 31
        std 3, -8(31)
L186:
        li 3, 0
        std 3, -16(31)
        ld 3, -8(31)
        std 3, -40(31)
L188:
        ld 3, -16(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -40(31)
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 0, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L190
        lis 3, b_WORK@h
        ori 3, 3, b_WORK@l
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -16(31)
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, 16(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -16(31)
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        lbz 3, 0(3)
        ld 4, 0(1)
        addi 1, 1, 8
        stb 3, 0(4)
L189:
        ld 3, -16(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        std 3, -16(31)
        b L188
L190:
        lis 3, b_WORK@h
        ori 3, 3, b_WORK@l
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -8(31)
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        stb 3, 0(4)
        li 3, 0
        std 3, -16(31)
        ld 3, -8(31)
        std 3, -48(31)
L191:
        ld 3, -16(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -48(31)
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 0, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L193
        li 3, 0
        std 3, -24(31)
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        subf 3, 3, 4
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -16(31)
        ld 4, 0(1)
        addi 1, 1, 8
        subf 3, 3, 4
        std 3, -56(31)
L194:
        ld 3, -24(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -56(31)
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 0, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L196
        lis 3, b_WORK@h
        ori 3, 3, b_WORK@l
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -24(31)
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        lbz 3, 0(3)
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, b_WORK@h
        ori 3, 3, b_WORK@l
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -24(31)
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        lbz 3, 0(3)
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 1, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L197
        lis 3, b_WORK@h
        ori 3, 3, b_WORK@l
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -24(31)
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        lbz 3, 0(3)
        std 3, -32(31)
        lis 3, b_WORK@h
        ori 3, 3, b_WORK@l
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -24(31)
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, b_WORK@h
        ori 3, 3, b_WORK@l
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -24(31)
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        lbz 3, 0(3)
        ld 4, 0(1)
        addi 1, 1, 8
        stb 3, 0(4)
        lis 3, b_WORK@h
        ori 3, 3, b_WORK@l
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -24(31)
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -32(31)
        ld 4, 0(1)
        addi 1, 1, 8
        stb 3, 0(4)
L197:
L195:
        ld 3, -24(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        std 3, -24(31)
        b L194
L196:
L192:
        ld 3, -16(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        std 3, -16(31)
        b L191
L193:
        lis 3, s_32@h
        ori 3, 3, s_32@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_puts
        addi 1, 1, 8
        lis 3, b_WORK@h
        ori 3, 3, b_WORK@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_puts
        addi 1, 1, 8
        lis 3, s_33@h
        ori 3, 3, s_33@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_say
        addi 1, 1, 8
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
f_bits:
        addi 1, 1, -16
        mflr 9
        std 9, 8(1)
        std 31, 0(1)
        mr 31, 1
        addi 1, 1, -32
        li 3, 7
        std 3, -8(31)
        li 3, -6
        std 3, -16(31)
        li 3, 12
        std 3, -24(31)
        li 3, 30000
        std 3, -32(31)
        lis 3, s_34@h
        ori 3, 3, s_34@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_puts
        addi 1, 1, 8
        li 3, 64
        addi 1, 1, -8
        std 3, 0(1)
        bl f_putn
        addi 1, 1, 8
        lis 3, s_35@h
        ori 3, 3, s_35@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_puts
        addi 1, 1, 8
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -16(31)
        ld 4, 0(1)
        addi 1, 1, 8
        mulld 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        bl f_putn
        addi 1, 1, 8
        lis 3, s_36@h
        ori 3, 3, s_36@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_puts
        addi 1, 1, 8
        li 3, 1
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -24(31)
        ld 4, 0(1)
        addi 1, 1, 8
        sld 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        bl f_putn
        addi 1, 1, 8
        lis 3, s_37@h
        ori 3, 3, s_37@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_puts
        addi 1, 1, 8
        ld 3, -32(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -24(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 9
        ld 4, 0(1)
        addi 1, 1, 8
        subf 3, 3, 4
        ld 4, 0(1)
        addi 1, 1, 8
        srad 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        bl f_putn
        addi 1, 1, 8
        lis 3, s_38@h
        ori 3, 3, s_38@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_puts
        addi 1, 1, 8
        ld 3, -32(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -8(31)
        ld 4, 0(1)
        addi 1, 1, 8
        divd 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        bl f_putn
        addi 1, 1, 8
        lis 3, s_39@h
        ori 3, 3, s_39@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_puts
        addi 1, 1, 8
        ld 3, -32(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -8(31)
        ld 4, 0(1)
        addi 1, 1, 8
        divd 10, 4, 3
        mulld 10, 10, 3
        subf 3, 10, 4
        addi 1, 1, -8
        std 3, 0(1)
        bl f_putn
        addi 1, 1, 8
        lis 3, s_40@h
        ori 3, 3, s_40@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_puts
        addi 1, 1, 8
        ld 3, -24(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -8(31)
        ld 4, 0(1)
        addi 1, 1, 8
        xor 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        bl f_putn
        addi 1, 1, 8
        lis 3, s_41@h
        ori 3, 3, s_41@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_puts
        addi 1, 1, 8
        ld 3, -24(31)
        not 3, 3
        addi 1, 1, -8
        std 3, 0(1)
        bl f_putn
        addi 1, 1, 8
        lis 3, s_22@h
        ori 3, 3, s_22@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_say
        addi 1, 1, 8
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
f_echo:
        addi 1, 1, -16
        mflr 9
        std 9, 8(1)
        std 31, 0(1)
        mr 31, 1
        ld 3, 16(31)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_say
        addi 1, 1, 8
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
f_room:
        addi 1, 1, -16
        mflr 9
        std 9, 8(1)
        std 31, 0(1)
        mr 31, 1
        addi 1, 1, -16
        lis 9, g_TM_BYTES@h
        ori 9, 9, g_TM_BYTES@l
        ld 3, 0(9)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L199
        lis 3, s_42@h
        ori 3, 3, s_42@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_say
        addi 1, 1, 8
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
L199:
        bl f_tm_largest
        std 3, -8(31)
        li 3, 0
        std 3, -16(31)
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 4, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L201
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_holds
        addi 1, 1, 8
        std 3, -16(31)
        lis 9, g_OWNER@h
        ori 9, 9, g_OWNER@l
        ld 3, 0(9)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_may
        addi 1, 1, 8
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -16(31)
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 0, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L203
        lis 9, g_OWNER@h
        ori 9, 9, g_OWNER@l
        ld 3, 0(9)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_may
        addi 1, 1, 8
        std 3, -16(31)
L203:
L201:
        ld 3, -16(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 64
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 0, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L205
        lis 3, s_43@h
        ori 3, 3, s_43@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_say
        addi 1, 1, 8
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
L205:
        lis 3, s_44@h
        ori 3, 3, s_44@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_puts
        addi 1, 1, 8
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_inside
        addi 1, 1, 8
        addi 1, 1, -8
        std 3, 0(1)
        bl f_putn
        addi 1, 1, 8
        lis 3, s_45@h
        ori 3, 3, s_45@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_puts
        addi 1, 1, 8
        ld 3, -16(31)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_putn
        addi 1, 1, 8
        lis 3, s_46@h
        ori 3, 3, s_46@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_say
        addi 1, 1, 8
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
f_hexin:
        addi 1, 1, -16
        mflr 9
        std 9, 8(1)
        std 31, 0(1)
        mr 31, 1
        addi 1, 1, -32
        li 3, 0
        std 3, -8(31)
        li 3, 0
        std 3, -16(31)
L207:
        ld 3, -16(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 2
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 0, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L208
        bl f___getc
        std 3, -24(31)
        ld 3, -24(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 0, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L209
        b L207
L209:
        li 3, -1
        std 3, -32(31)
        ld 3, -24(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 48
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 4, 0, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L213
        ld 3, -24(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 57
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 4, 1, . + 8
        li 3, 0
L213:
        cmpdi 3, 0
        bne . + 8
        b L211
        ld 3, -24(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 48
        ld 4, 0(1)
        addi 1, 1, 8
        subf 3, 3, 4
        std 3, -32(31)
        b L212
L211:
        ld 3, -24(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 97
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 4, 0, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L216
        ld 3, -24(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 102
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 4, 1, . + 8
        li 3, 0
L216:
        cmpdi 3, 0
        bne . + 8
        b L214
        ld 3, -24(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 87
        ld 4, 0(1)
        addi 1, 1, 8
        subf 3, 3, 4
        std 3, -32(31)
        b L215
L214:
        ld 3, -24(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 65
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 4, 0, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L219
        ld 3, -24(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 70
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 4, 1, . + 8
        li 3, 0
L219:
        cmpdi 3, 0
        bne . + 8
        b L217
        ld 3, -24(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 55
        ld 4, 0(1)
        addi 1, 1, 8
        subf 3, 3, 4
        std 3, -32(31)
        b L218
L217:
        ld 3, -24(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 46
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L220
        li 3, -1
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
L220:
L218:
L215:
L212:
        ld 3, -32(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 4, 0, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L222
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 16
        ld 4, 0(1)
        addi 1, 1, 8
        mulld 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -32(31)
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        std 3, -8(31)
        ld 3, -16(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        std 3, -16(31)
L222:
        b L207
L208:
        ld 3, -8(31)
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
f_load:
        addi 1, 1, -16
        mflr 9
        std 9, 8(1)
        std 31, 0(1)
        mr 31, 1
        addi 1, 1, -72
        lis 9, g_TM_BYTES@h
        ori 9, 9, g_TM_BYTES@l
        ld 3, 0(9)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L224
        bl f_room
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
L224:
        li 3, 72
        std 3, -8(31)
        lis 3, s_47@h
        ori 3, 3, s_47@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_say
        addi 1, 1, 8
        li 3, 0
        std 3, -16(31)
L226:
        ld 3, -16(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -8(31)
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 0, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L227
        bl f_hexin
        std 3, -56(31)
        ld 3, -56(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 0, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L228
        lis 3, s_48@h
        ori 3, 3, s_48@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_say
        addi 1, 1, 8
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
L228:
        lis 3, b_HEADBUF@h
        ori 3, 3, b_HEADBUF@l
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -16(31)
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -56(31)
        ld 4, 0(1)
        addi 1, 1, 8
        stb 3, 0(4)
        ld 3, -16(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        std 3, -16(31)
        b L226
L227:
        lis 3, b_HEADBUF@h
        ori 3, 3, b_HEADBUF@l
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 8
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 8
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        ld 3, 0(3)
        std 3, -24(31)
        lis 3, b_HEADBUF@h
        ori 3, 3, b_HEADBUF@l
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 8
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 16
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        ld 3, 0(3)
        std 3, -32(31)
        lis 3, b_HEADBUF@h
        ori 3, 3, b_HEADBUF@l
        lbz 3, 0(3)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 79
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L230
        lis 3, b_HEADBUF@h
        ori 3, 3, b_HEADBUF@l
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        lbz 3, 0(3)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 77
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L230
        lis 3, b_HEADBUF@h
        ori 3, 3, b_HEADBUF@l
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 2
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        lbz 3, 0(3)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 83
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L230
        lis 3, b_HEADBUF@h
        ori 3, 3, b_HEADBUF@l
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 3
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        lbz 3, 0(3)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 65
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
L230:
        std 3, -40(31)
        ld 3, -40(31)
        cmpdi 3, 0
        bne . + 8
        b L231
        lis 3, b_HEADBUF@h
        ori 3, 3, b_HEADBUF@l
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 4
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        lbz 3, 0(3)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 8
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L231
        ld 3, -24(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -8(31)
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 4, 0, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L231
        ld 3, -32(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -24(31)
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 4, 0, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L231
        lis 9, g_COUNT@h
        ori 9, 9, g_COUNT@l
        ld 3, 0(9)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 16
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 0, . + 8
        li 3, 0
L231:
        std 3, -40(31)
        li 3, 0
        std 3, -48(31)
        ld 3, -40(31)
        cmpdi 3, 0
        bne . + 8
        b L232
        lis 9, g_OWNER@h
        ori 9, 9, g_OWNER@l
        ld 3, 0(9)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -32(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 4
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, b_HEADBUF@h
        ori 3, 3, b_HEADBUF@l
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 8
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        ld 3, 0(3)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_give
        addi 1, 1, 40
        std 3, -48(31)
L232:
        ld 3, -48(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 4, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L234
        li 3, 0
        std 3, -64(31)
        ld 3, -8(31)
        std 3, -72(31)
L236:
        ld 3, -64(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -72(31)
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 0, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L238
        ld 3, -48(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -64(31)
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, b_HEADBUF@h
        ori 3, 3, b_HEADBUF@l
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -64(31)
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        lbz 3, 0(3)
        ld 4, 0(1)
        addi 1, 1, 8
        stb 3, 0(4)
L237:
        ld 3, -64(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        std 3, -64(31)
        b L236
L238:
L234:
L239:
        bl f_hexin
        std 3, -56(31)
        ld 3, -56(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 0, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L241
        b L240
L241:
        ld 3, -48(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 4, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L245
        ld 3, -16(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -24(31)
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 0, . + 8
        li 3, 0
L245:
        cmpdi 3, 0
        bne . + 8
        b L243
        ld 3, -48(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -16(31)
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -56(31)
        ld 4, 0(1)
        addi 1, 1, 8
        stb 3, 0(4)
L243:
        ld 3, -16(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        std 3, -16(31)
        b L239
L240:
        ld 3, -48(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        beq . + 8
        b L248
        ld 3, -16(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -24(31)
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 4, 2, . + 8
        li 3, 0
L248:
        cmpdi 3, 0
        bne . + 8
        b L246
        ld 3, -48(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 4, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L249
        ld 3, -48(31)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_take
        addi 1, 1, 8
L249:
        lis 3, s_49@h
        ori 3, 3, s_49@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_say
        addi 1, 1, 8
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
L246:
        ld 3, -48(31)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_lock
        addi 1, 1, 8
        ld 3, -48(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 8
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 32
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        ld 3, 0(3)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -48(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 8
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 40
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        ld 3, 0(3)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -48(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 8
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 48
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        ld 3, 0(3)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -48(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 8
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 56
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        ld 3, 0(3)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -48(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 8
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 24
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        ld 3, 0(3)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_put
        addi 1, 1, 40
        lis 9, g_OWNER@h
        ori 9, 9, g_OWNER@l
        ld 3, 0(9)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        lis 9, g_OWNER@h
        ori 9, 9, g_OWNER@l
        std 3, 0(9)
        lis 3, s_50@h
        ori 3, 3, s_50@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_puts
        addi 1, 1, 8
        ld 3, -48(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 8
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 32
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        ld 3, 0(3)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_puts
        addi 1, 1, 8
        lis 3, s_51@h
        ori 3, 3, s_51@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_puts
        addi 1, 1, 8
        ld 3, -24(31)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_putn
        addi 1, 1, 8
        lis 3, s_52@h
        ori 3, 3, s_52@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_say
        addi 1, 1, 8
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
f_drop:
        addi 1, 1, -16
        mflr 9
        std 9, 8(1)
        std 31, 0(1)
        mr 31, 1
        addi 1, 1, -40
        ld 3, 16(31)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_find
        addi 1, 1, 8
        std 3, -8(31)
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L251
        lis 3, s_53@h
        ori 3, 3, s_53@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_say
        addi 1, 1, 8
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
L251:
        li 3, 0
        std 3, -16(31)
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 32
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        ld 3, 0(3)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 4, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L253
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 32
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        ld 3, 0(3)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_whose
        addi 1, 1, 8
        std 3, -16(31)
L253:
        ld 3, -16(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 2
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 0, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L255
        lis 3, s_54@h
        ori 3, 3, s_54@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_say
        addi 1, 1, 8
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
L255:
        ld 3, -16(31)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_leave
        addi 1, 1, 8
        lis 3, b_CAB@h
        ori 3, 3, b_CAB@l
        addi 1, 1, -8
        std 3, 0(1)
        lis 9, g_COUNT@h
        ori 9, 9, g_COUNT@l
        ld 3, 0(9)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        subf 3, 3, 4
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 5
        ld 4, 0(1)
        addi 1, 1, 8
        mulld 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 8
        ld 4, 0(1)
        addi 1, 1, 8
        mulld 3, 4, 3
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        std 3, -24(31)
L257:
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -24(31)
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 4, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L258
        li 3, 0
        std 3, -32(31)
        li 3, 5
        std 3, -40(31)
L259:
        ld 3, -32(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -40(31)
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 0, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L261
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -32(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 8
        ld 4, 0(1)
        addi 1, 1, 8
        mulld 3, 4, 3
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 5
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -32(31)
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 8
        ld 4, 0(1)
        addi 1, 1, 8
        mulld 3, 4, 3
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        ld 3, 0(3)
        ld 4, 0(1)
        addi 1, 1, 8
        std 3, 0(4)
L260:
        ld 3, -32(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        std 3, -32(31)
        b L259
L261:
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 40
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        std 3, -8(31)
        b L257
L258:
        lis 9, g_COUNT@h
        ori 9, 9, g_COUNT@l
        ld 3, 0(9)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        subf 3, 3, 4
        lis 9, g_COUNT@h
        ori 9, 9, g_COUNT@l
        std 3, 0(9)
        lis 3, s_55@h
        ori 3, 3, s_55@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_say
        addi 1, 1, 8
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
f_trial:
        addi 1, 1, -16
        mflr 9
        std 9, 8(1)
        std 31, 0(1)
        mr 31, 1
        addi 1, 1, -48
        lis 9, g_TM_BYTES@h
        ori 9, 9, g_TM_BYTES@l
        ld 3, 0(9)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L262
        lis 3, s_56@h
        ori 3, 3, s_56@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_say
        addi 1, 1, 8
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
L262:
        li 3, 7
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 100
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 2
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_give
        addi 1, 1, 40
        std 3, -8(31)
        li 3, 7
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1000
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 2
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 2
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_give
        addi 1, 1, 40
        std 3, -16(31)
        li 3, 8
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 64
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 2
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 3
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_give
        addi 1, 1, 40
        std 3, -24(31)
        lis 3, s_57@h
        ori 3, 3, s_57@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_say
        addi 1, 1, 8
        bl f_tm_list
        lis 3, s_58@h
        ori 3, 3, s_58@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_puts
        addi 1, 1, 8
        ld 3, -16(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 10
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_whose
        addi 1, 1, 8
        addi 1, 1, -8
        std 3, 0(1)
        bl f_putn
        addi 1, 1, 8
        lis 3, s_59@h
        ori 3, 3, s_59@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_puts
        addi 1, 1, 8
        ld 3, -24(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 9
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_hand
        addi 1, 1, 16
        ld 3, -24(31)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_whose
        addi 1, 1, 8
        addi 1, 1, -8
        std 3, 0(1)
        bl f_putn
        addi 1, 1, 8
        lis 3, s_60@h
        ori 3, 3, s_60@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_say
        addi 1, 1, 8
        lis 3, s_61@h
        ori 3, 3, s_61@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_puts
        addi 1, 1, 8
        li 3, 7
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_free
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 2
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 3
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_give
        addi 1, 1, 40
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L264
        lis 3, s_62@h
        ori 3, 3, s_62@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_say
        addi 1, 1, 8
        b L265
L264:
        lis 3, s_63@h
        ori 3, 3, s_63@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_say
        addi 1, 1, 8
L265:
        lis 3, s_64@h
        ori 3, 3, s_64@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_puts
        addi 1, 1, 8
        li 3, 7
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_end_call
        addi 1, 1, 8
        addi 1, 1, -8
        std 3, 0(1)
        bl f_putn
        addi 1, 1, 8
        lis 3, s_65@h
        ori 3, 3, s_65@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_say
        addi 1, 1, 8
        lis 3, s_66@h
        ori 3, 3, s_66@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_say
        addi 1, 1, 8
        ld 3, -16(31)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_find
        addi 1, 1, 8
        std 3, -32(31)
        ld 3, -32(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -32(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 8
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        ld 3, 0(3)
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 8
        ld 4, 0(1)
        addi 1, 1, 8
        subf 3, 3, 4
        std 3, -40(31)
        bl f_tm_largest
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_inside
        addi 1, 1, 8
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 40
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        std 3, -48(31)
        ld 3, -40(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        std 3, 0(4)
        ld 3, -48(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        stb 3, 0(4)
        bl f_tm_check
        addi 1, 1, -8
        std 3, 0(1)
        bl f_putn
        addi 1, 1, 8
        lis 3, s_67@h
        ori 3, 3, s_67@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_say
        addi 1, 1, 8
        ld 3, -40(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 23886
        ld 4, 0(1)
        addi 1, 1, 8
        std 3, 0(4)
        ld 3, -48(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 229
        ld 4, 0(1)
        addi 1, 1, 8
        stb 3, 0(4)
        li 3, 7
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_leave
        addi 1, 1, 8
        li 3, 9
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_leave
        addi 1, 1, 8
        lis 3, s_68@h
        ori 3, 3, s_68@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_puts
        addi 1, 1, 8
        bl f_tm_check
        addi 1, 1, -8
        std 3, 0(1)
        bl f_putn
        addi 1, 1, 8
        lis 3, s_69@h
        ori 3, 3, s_69@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_say
        addi 1, 1, 8
        bl f_tm_list
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
f_listing:
        addi 1, 1, -16
        mflr 9
        std 9, 8(1)
        std 31, 0(1)
        mr 31, 1
        addi 1, 1, -24
        li 3, 0
        std 3, -8(31)
        lis 9, g_COUNT@h
        ori 9, 9, g_COUNT@l
        ld 3, 0(9)
        std 3, -24(31)
L266:
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -24(31)
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 0, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L268
        lis 3, b_CAB@h
        ori 3, 3, b_CAB@l
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 5
        ld 4, 0(1)
        addi 1, 1, 8
        mulld 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 8
        ld 4, 0(1)
        addi 1, 1, 8
        mulld 3, 4, 3
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        std 3, -16(31)
        lis 3, s_70@h
        ori 3, 3, s_70@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_puts
        addi 1, 1, 8
        ld 3, -16(31)
        ld 3, 0(3)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 10
        addi 1, 1, -8
        std 3, 0(1)
        bl f_pad
        addi 1, 1, 16
        ld 3, -16(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 8
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        ld 3, 0(3)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 6
        addi 1, 1, -8
        std 3, 0(1)
        bl f_pad
        addi 1, 1, 16
        ld 3, -16(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 16
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        ld 3, 0(3)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_say
        addi 1, 1, 8
L267:
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        std 3, -8(31)
        b L266
L268:
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
f_selftest:
        addi 1, 1, -16
        mflr 9
        std 9, 8(1)
        std 31, 0(1)
        mr 31, 1
        addi 1, 1, -24
        lis 3, s_71@h
        ori 3, 3, s_71@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_say
        addi 1, 1, 8
        li 3, 0
        std 3, -8(31)
        lis 9, g_COUNT@h
        ori 9, 9, g_COUNT@l
        ld 3, 0(9)
        std 3, -24(31)
L269:
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -24(31)
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 0, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L271
        lis 3, b_CAB@h
        ori 3, 3, b_CAB@l
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 5
        ld 4, 0(1)
        addi 1, 1, 8
        mulld 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 8
        ld 4, 0(1)
        addi 1, 1, 8
        mulld 3, 4, 3
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        std 3, -16(31)
        ld 3, -16(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 32
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        ld 3, 0(3)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 4, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L274
        ld 3, -16(31)
        ld 3, 0(3)
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, s_72@h
        ori 3, 3, s_72@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_same
        addi 1, 1, 16
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
L274:
        cmpdi 3, 0
        bne . + 8
        b L272
        lis 3, s_70@h
        ori 3, 3, s_70@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_puts
        addi 1, 1, 8
        ld 3, -16(31)
        ld 3, 0(3)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 8
        addi 1, 1, -8
        std 3, 0(1)
        bl f_pad
        addi 1, 1, 16
        ld 3, -16(31)
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, s_73@h
        ori 3, 3, s_73@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_run
        addi 1, 1, 16
L272:
L270:
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        std 3, -8(31)
        b L269
L271:
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
f_readline:
        addi 1, 1, -16
        mflr 9
        std 9, 8(1)
        std 31, 0(1)
        mr 31, 1
        addi 1, 1, -16
        li 3, 0
        std 3, -8(31)
L275:
        bl f___getc
        std 3, -16(31)
        ld 3, -16(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 0, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L277
        b L275
L277:
        ld 3, -16(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 13
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L279
        b L276
L279:
        ld 3, -16(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 8
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        beq . + 8
        b L283
        ld 3, -16(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 127
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
L283:
        cmpdi 3, 0
        bne . + 8
        b L281
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 1, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L284
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        subf 3, 3, 4
        std 3, -8(31)
        li 3, 8
        addi 1, 1, -8
        std 3, 0(1)
        bl f___putc
        addi 1, 1, 8
        li 3, 32
        addi 1, 1, -8
        std 3, 0(1)
        bl f___putc
        addi 1, 1, 8
        li 3, 8
        addi 1, 1, -8
        std 3, 0(1)
        bl f___putc
        addi 1, 1, 8
L284:
        b L275
L281:
        ld 3, -16(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 32
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 4, 0, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L288
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 78
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 0, . + 8
        li 3, 0
L288:
        cmpdi 3, 0
        bne . + 8
        b L286
        lis 3, b_LINE@h
        ori 3, 3, b_LINE@l
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -8(31)
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -16(31)
        ld 4, 0(1)
        addi 1, 1, 8
        stb 3, 0(4)
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        std 3, -8(31)
        ld 3, -16(31)
        addi 1, 1, -8
        std 3, 0(1)
        bl f___putc
        addi 1, 1, 8
L286:
        b L275
L276:
        lis 3, b_LINE@h
        ori 3, 3, b_LINE@l
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -8(31)
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        stb 3, 0(4)
        bl f_nl
        ld 3, -8(31)
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
f_command:
        addi 1, 1, -16
        mflr 9
        std 9, 8(1)
        std 31, 0(1)
        mr 31, 1
        addi 1, 1, -24
        lis 3, b_LINE@h
        ori 3, 3, b_LINE@l
        std 3, -8(31)
L289:
        ld 3, -8(31)
        lbz 3, 0(3)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 4, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L291
        ld 3, -8(31)
        lbz 3, 0(3)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 32
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 4, 2, . + 8
        li 3, 0
L291:
        cmpdi 3, 0
        bne . + 8
        b L290
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        std 3, -8(31)
        b L289
L290:
        ld 3, -8(31)
        lbz 3, 0(3)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 32
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L292
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        stb 3, 0(4)
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        std 3, -8(31)
L294:
        ld 3, -8(31)
        lbz 3, 0(3)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 32
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L295
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        std 3, -8(31)
        b L294
L295:
L292:
        lis 3, b_LINE@h
        ori 3, 3, b_LINE@l
        lbz 3, 0(3)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L296
        li 3, 1
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
L296:
        lis 3, b_LINE@h
        ori 3, 3, b_LINE@l
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, s_74@h
        ori 3, 3, s_74@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_same
        addi 1, 1, 16
        cmpdi 3, 0
        bne . + 8
        b L298
        lis 3, s_75@h
        ori 3, 3, s_75@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_say
        addi 1, 1, 8
        lis 3, s_76@h
        ori 3, 3, s_76@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_say
        addi 1, 1, 8
        lis 3, s_77@h
        ori 3, 3, s_77@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_say
        addi 1, 1, 8
        lis 3, s_78@h
        ori 3, 3, s_78@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_say
        addi 1, 1, 8
        lis 3, s_79@h
        ori 3, 3, s_79@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_say
        addi 1, 1, 8
        lis 3, s_80@h
        ori 3, 3, s_80@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_say
        addi 1, 1, 8
        lis 3, s_81@h
        ori 3, 3, s_81@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_say
        addi 1, 1, 8
        lis 3, s_82@h
        ori 3, 3, s_82@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_say
        addi 1, 1, 8
        lis 3, s_83@h
        ori 3, 3, s_83@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_say
        addi 1, 1, 8
        lis 3, s_84@h
        ori 3, 3, s_84@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_say
        addi 1, 1, 8
        lis 3, s_85@h
        ori 3, 3, s_85@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_say
        addi 1, 1, 8
        lis 3, s_86@h
        ori 3, 3, s_86@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_say
        addi 1, 1, 8
        li 3, 1
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
L298:
        lis 3, b_LINE@h
        ori 3, 3, b_LINE@l
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, s_87@h
        ori 3, 3, s_87@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_same
        addi 1, 1, 16
        cmpdi 3, 0
        bne . + 8
        b L300
        bl f_listing
        li 3, 1
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
L300:
        lis 3, b_LINE@h
        ori 3, 3, b_LINE@l
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, s_88@h
        ori 3, 3, s_88@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_same
        addi 1, 1, 16
        cmpdi 3, 0
        bne . + 8
        b L302
        bl f_selftest
        li 3, 1
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
L302:
        lis 3, b_LINE@h
        ori 3, 3, b_LINE@l
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, s_89@h
        ori 3, 3, s_89@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_same
        addi 1, 1, 16
        cmpdi 3, 0
        bne . + 8
        b L304
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
L304:
        lis 3, b_LINE@h
        ori 3, 3, b_LINE@l
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, s_90@h
        ori 3, 3, s_90@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_same
        addi 1, 1, 16
        cmpdi 3, 0
        bne . + 8
        b L306
        bl f_room
        li 3, 1
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
L306:
        lis 3, b_LINE@h
        ori 3, 3, b_LINE@l
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, s_91@h
        ori 3, 3, s_91@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_same
        addi 1, 1, 16
        cmpdi 3, 0
        bne . + 8
        b L308
        bl f_load
        li 3, 1
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
L308:
        lis 3, b_LINE@h
        ori 3, 3, b_LINE@l
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, s_92@h
        ori 3, 3, s_92@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_same
        addi 1, 1, 16
        cmpdi 3, 0
        bne . + 8
        b L310
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_drop
        addi 1, 1, 8
        li 3, 1
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
L310:
        lis 3, b_LINE@h
        ori 3, 3, b_LINE@l
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, s_93@h
        ori 3, 3, s_93@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_same
        addi 1, 1, 16
        cmpdi 3, 0
        bne . + 8
        b L312
        bl f_tm_list
        li 3, 1
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
L312:
        lis 3, b_LINE@h
        ori 3, 3, b_LINE@l
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, s_94@h
        ori 3, 3, s_94@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_same
        addi 1, 1, 16
        cmpdi 3, 0
        bne . + 8
        b L314
        bl f_tm_check
        addi 1, 1, -8
        std 3, 0(1)
        bl f_putn
        addi 1, 1, 8
        lis 3, s_95@h
        ori 3, 3, s_95@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_say
        addi 1, 1, 8
        li 3, 1
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
L314:
        lis 3, b_LINE@h
        ori 3, 3, b_LINE@l
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, s_96@h
        ori 3, 3, s_96@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_same
        addi 1, 1, 16
        cmpdi 3, 0
        bne . + 8
        b L316
        bl f_trial
        li 3, 1
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
L316:
        lis 3, b_LINE@h
        ori 3, 3, b_LINE@l
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, s_97@h
        ori 3, 3, s_97@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_same
        addi 1, 1, 16
        cmpdi 3, 0
        beq . + 8
        b L320
        lis 3, b_LINE@h
        ori 3, 3, b_LINE@l
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, s_98@h
        ori 3, 3, s_98@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_same
        addi 1, 1, 16
L320:
        cmpdi 3, 0
        bne . + 8
        b L318
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_find
        addi 1, 1, 8
        std 3, -24(31)
        ld 3, -24(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L321
        lis 3, s_53@h
        ori 3, 3, s_53@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_say
        addi 1, 1, 8
        b L322
L321:
        lis 3, b_LINE@h
        ori 3, 3, b_LINE@l
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, s_98@h
        ori 3, 3, s_98@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_same
        addi 1, 1, 16
        cmpdi 3, 0
        bne . + 8
        b L323
        lis 3, s_99@h
        ori 3, 3, s_99@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_puts
        addi 1, 1, 8
        ld 3, -24(31)
        ld 3, 0(3)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_puts
        addi 1, 1, 8
        lis 3, s_100@h
        ori 3, 3, s_100@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_puts
        addi 1, 1, 8
        ld 3, -24(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 8
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        ld 3, 0(3)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_puts
        addi 1, 1, 8
        lis 3, s_101@h
        ori 3, 3, s_101@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_puts
        addi 1, 1, 8
        ld 3, -24(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 16
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        ld 3, 0(3)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_say
        addi 1, 1, 8
        b L324
L323:
        ld 3, -24(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 24
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        ld 3, 0(3)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L325
        lis 3, s_102@h
        ori 3, 3, s_102@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_say
        addi 1, 1, 8
        b L326
L325:
        ld 3, -24(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 24
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        ld 3, 0(3)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_say
        addi 1, 1, 8
L326:
L324:
L322:
        li 3, 1
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
L318:
        lis 3, b_LINE@h
        ori 3, 3, b_LINE@l
        std 3, -16(31)
        lis 3, b_LINE@h
        ori 3, 3, b_LINE@l
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, s_103@h
        ori 3, 3, s_103@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_same
        addi 1, 1, 16
        cmpdi 3, 0
        bne . + 8
        b L327
        ld 3, -8(31)
        std 3, -16(31)
L329:
        ld 3, -8(31)
        lbz 3, 0(3)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 4, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L331
        ld 3, -8(31)
        lbz 3, 0(3)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 32
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 4, 2, . + 8
        li 3, 0
L331:
        cmpdi 3, 0
        bne . + 8
        b L330
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        std 3, -8(31)
        b L329
L330:
        ld 3, -8(31)
        lbz 3, 0(3)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 32
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L332
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        stb 3, 0(4)
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 1
        ld 4, 0(1)
        addi 1, 1, 8
        add 3, 4, 3
        std 3, -8(31)
L332:
L327:
        ld 3, -16(31)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_find
        addi 1, 1, 8
        std 3, -24(31)
        ld 3, -24(31)
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L334
        lis 3, s_104@h
        ori 3, 3, s_104@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_say
        addi 1, 1, 8
        li 3, 1
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
L334:
        ld 3, -24(31)
        addi 1, 1, -8
        std 3, 0(1)
        ld 3, -8(31)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_run
        addi 1, 1, 16
        li 3, 1
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
f_main:
        addi 1, 1, -16
        mflr 9
        std 9, 8(1)
        std 31, 0(1)
        mr 31, 1
        lis 3, s_105@h
        ori 3, 3, s_105@l
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, s_106@h
        ori 3, 3, s_106@l
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, s_107@h
        ori 3, 3, s_107@l
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, s_108@h
        ori 3, 3, s_108@l
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        addi 1, 1, -8
        std 3, 0(1)
        bl f_put
        addi 1, 1, 40
        lis 3, s_109@h
        ori 3, 3, s_109@l
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, s_106@h
        ori 3, 3, s_106@l
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, s_110@h
        ori 3, 3, s_110@l
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, s_111@h
        ori 3, 3, s_111@l
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        addi 1, 1, -8
        std 3, 0(1)
        bl f_put
        addi 1, 1, 40
        lis 3, s_112@h
        ori 3, 3, s_112@l
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, s_113@h
        ori 3, 3, s_113@l
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, s_114@h
        ori 3, 3, s_114@l
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, f_hello@h
        ori 3, 3, f_hello@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_put
        addi 1, 1, 40
        lis 3, s_115@h
        ori 3, 3, s_115@l
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, s_113@h
        ori 3, 3, s_113@l
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, s_116@h
        ori 3, 3, s_116@l
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, f_primes@h
        ori 3, 3, f_primes@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_put
        addi 1, 1, 40
        lis 3, s_117@h
        ori 3, 3, s_117@l
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, s_113@h
        ori 3, 3, s_113@l
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, s_118@h
        ori 3, 3, s_118@l
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, f_fib@h
        ori 3, 3, f_fib@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_put
        addi 1, 1, 40
        lis 3, s_119@h
        ori 3, 3, s_119@l
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, s_113@h
        ori 3, 3, s_113@l
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, s_120@h
        ori 3, 3, s_120@l
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, f_total@h
        ori 3, 3, f_total@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_put
        addi 1, 1, 40
        lis 3, s_121@h
        ori 3, 3, s_121@l
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, s_113@h
        ori 3, 3, s_113@l
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, s_122@h
        ori 3, 3, s_122@l
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, f_hanoi@h
        ori 3, 3, f_hanoi@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_put
        addi 1, 1, 40
        lis 3, s_123@h
        ori 3, 3, s_123@l
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, s_113@h
        ori 3, 3, s_113@l
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, s_124@h
        ori 3, 3, s_124@l
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, f_sort@h
        ori 3, 3, f_sort@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_put
        addi 1, 1, 40
        lis 3, s_125@h
        ori 3, 3, s_125@l
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, s_113@h
        ori 3, 3, s_113@l
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, s_126@h
        ori 3, 3, s_126@l
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, f_bits@h
        ori 3, 3, f_bits@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_put
        addi 1, 1, 40
        lis 3, s_72@h
        ori 3, 3, s_72@l
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, s_113@h
        ori 3, 3, s_113@l
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, s_127@h
        ori 3, 3, s_127@l
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, f_echo@h
        ori 3, 3, f_echo@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_put
        addi 1, 1, 40
        bl f_nl
        lis 3, b_SLOTS@h
        ori 3, 3, b_SLOTS@l
        addi 1, 1, -8
        std 3, 0(1)
        lis 3, 0x4
        addi 1, 1, -8
        std 3, 0(1)
        bl f_tm_start
        addi 1, 1, 16
        lis 3, s_128@h
        ori 3, 3, s_128@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_puts
        addi 1, 1, 8
        lis 3, s_0@h
        ori 3, 3, s_0@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_say
        addi 1, 1, 8
        lis 3, s_129@h
        ori 3, 3, s_129@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_puts
        addi 1, 1, 8
        lis 9, g_COUNT@h
        ori 9, 9, g_COUNT@l
        ld 3, 0(9)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_putn
        addi 1, 1, 8
        lis 3, s_130@h
        ori 3, 3, s_130@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_say
        addi 1, 1, 8
        lis 3, s_131@h
        ori 3, 3, s_131@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_puts
        addi 1, 1, 8
        lis 9, g_TM_BYTES@h
        ori 9, 9, g_TM_BYTES@l
        ld 3, 0(9)
        addi 1, 1, -8
        std 3, 0(1)
        bl f_putn
        addi 1, 1, 8
        lis 3, s_132@h
        ori 3, 3, s_132@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_say
        addi 1, 1, 8
        bl f_selftest
L336:
        lis 3, s_133@h
        ori 3, 3, s_133@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_puts
        addi 1, 1, 8
        bl f_readline
        bl f_command
        addi 1, 1, -8
        std 3, 0(1)
        li 3, 0
        ld 4, 0(1)
        addi 1, 1, 8
        cmpd 4, 3
        li 3, 1
        bc 12, 2, . + 8
        li 3, 0
        cmpdi 3, 0
        bne . + 8
        b L338
        b L337
L338:
        b L336
L337:
        lis 3, s_134@h
        ori 3, 3, s_134@l
        addi 1, 1, -8
        std 3, 0(1)
        bl f_say
        addi 1, 1, 8
        b halted
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
        li 3, 0
        mr 1, 31
        ld 31, 0(1)
        ld 9, 8(1)
        mtlr 9
        addi 1, 1, 16
        blr
        .balign 8
s_0:
        .ascii "PowerPC64 (POWER)"; .byte 0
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
b_KEYBUF: .skip 16
b_CAB: .skip 640
b_LINE: .skip 80
b_WORK: .skip 32
b_SLOTS: .skip 262144
b_HEADBUF: .skip 80
g_KEYS: .skip 8
g_KEY_AT: .skip 8
g_TM_FROM: .skip 8
g_TM_BYTES: .skip 8
g_TM_FAULTS: .skip 8
g_COUNT: .skip 8
g_MOVES: .skip 8
g_OWNER: .skip 8
boot_stack: .skip 65536
boot_stack_top: .skip 0
